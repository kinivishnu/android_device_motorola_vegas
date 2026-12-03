//
// SPDX-FileCopyrightText: The LineageOS Project
// SPDX-License-Identifier: Apache-2.0
//

#define _GNU_SOURCE
#include <android/log.h>
#include <dlfcn.h>
#include <fcntl.h>
#include <signal.h>
#include <stdio.h>
#include <ucontext.h>
#include <unistd.h>

static void pq_segv_handler(int sig, siginfo_t* info, void* ucontext) {
    ucontext_t* uc = static_cast<ucontext_t*>(ucontext);
    uintptr_t pc = uc ? static_cast<uintptr_t>(uc->uc_mcontext.pc) : 0;
    uintptr_t lr = uc ? static_cast<uintptr_t>(uc->uc_mcontext.regs[30]) : 0;
    uintptr_t addr = info ? reinterpret_cast<uintptr_t>(info->si_addr) : 0;

    Dl_info pc_info = {};
    Dl_info lr_info = {};
    dladdr(reinterpret_cast<void*>(pc), &pc_info);
    dladdr(reinterpret_cast<void*>(lr), &lr_info);

    uintptr_t pc_off = pc_info.dli_fbase ? (pc - reinterpret_cast<uintptr_t>(pc_info.dli_fbase)) : 0;
    uintptr_t lr_off = lr_info.dli_fbase ? (lr - reinterpret_cast<uintptr_t>(lr_info.dli_fbase)) : 0;

    char buf[512];
    int len = snprintf(
        buf, sizeof(buf),
        "PQ_BT: SIGSEGV addr=0x%lx pc=0x%lx (%s +0x%lx %s) lr=0x%lx (%s +0x%lx %s)\n",
        static_cast<unsigned long>(addr),
        static_cast<unsigned long>(pc),
        pc_info.dli_fname ? pc_info.dli_fname : "?",
        static_cast<unsigned long>(pc_off),
        pc_info.dli_sname ? pc_info.dli_sname : "?",
        static_cast<unsigned long>(lr),
        lr_info.dli_fname ? lr_info.dli_fname : "?",
        static_cast<unsigned long>(lr_off),
        lr_info.dli_sname ? lr_info.dli_sname : "?");

    __android_log_print(ANDROID_LOG_ERROR, "PQ_BT", "%s", buf);
    int kfd = open("/dev/kmsg", O_WRONLY | O_CLOEXEC);
    if (kfd >= 0) {
        if (len > 0) write(kfd, buf, len);
        close(kfd);
    }

    signal(sig, SIG_DFL);
    raise(sig);
}

__attribute__((constructor))
static void pq_bt_init(void) {
    struct sigaction sa = {};
    sa.sa_sigaction = pq_segv_handler;
    sa.sa_flags = SA_SIGINFO | SA_RESETHAND;
    sigemptyset(&sa.sa_mask);
    sigaction(SIGSEGV, &sa, nullptr);
}
