/*
 * SPDX-FileCopyrightText: The LineageOS Project
 * SPDX-License-Identifier: Apache-2.0
 */

package com.motorola.android.telephony;

/**
 * Minimal stub matching the MotoExtPhoneStateListener interface expected by
 * Motorola's MediaTek ImsService (com.mediatek.ims.ImsPhoneStateListener).
 */
public class MotoExtPhoneStateListener {
    protected Integer mSubId;

    public MotoExtPhoneStateListener() {
    }

    public MotoExtPhoneStateListener(Integer subId) {
        mSubId = subId;
    }

    public void onOemHookRawEvent(byte[] rawData) {
    }
}
