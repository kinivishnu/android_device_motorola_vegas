/*
 * SPDX-FileCopyrightText: The LineageOS Project
 * SPDX-License-Identifier: Apache-2.0
 */

package com.motorola.android.telephony;

import android.content.Context;
import android.telephony.SubscriptionManager;

import java.util.concurrent.ConcurrentHashMap;

/**
 * Minimal shim providing the Motorola telephony extension hooks used by
 * Motorola's MediaTek ImsService.
 */
public class MotoExtTelephonyManager {
    private static final int VOICE_DOMAIN_PS_PREFERRED = 3;
    private static final ConcurrentHashMap<Integer, Integer> sVoiceDomainSettings =
            new ConcurrentHashMap<>();

    private final int mSubId;

    public MotoExtTelephonyManager(Context context) {
        this(context, SubscriptionManager.getDefaultSubscriptionId());
    }

    public MotoExtTelephonyManager(Context context, int subId) {
        mSubId = subId;
    }

    public int getVoiceDomainSetting() {
        return sVoiceDomainSettings.getOrDefault(mSubId, VOICE_DOMAIN_PS_PREFERRED);
    }

    public boolean setVoiceDomainSetting(int setting) {
        sVoiceDomainSettings.put(mSubId, setting);
        return true;
    }

    public boolean getAndResetInTestEmergencyCall(int phoneId) {
        return false;
    }

    public void listen(MotoExtPhoneStateListener listener, int events) {
    }
}
