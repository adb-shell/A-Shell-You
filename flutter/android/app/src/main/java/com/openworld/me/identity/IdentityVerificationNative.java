package com.openworld.me.identity;

import android.content.Context;

/** Independent JNI contract; no ADB activation or capture service command. */
public final class IdentityVerificationNative {
    private IdentityVerificationNative() { }

    public static void attach(Context context) {
        try {
            System.loadLibrary("openworld");
            register(IdentityVerificationManager.get(context));
        } catch (LinkageError ignored) {
            // Mixed/older native builds must fail closed; never display an unbound prompt.
        }
    }

    private static native void register(IdentityVerificationManager manager);
    static native boolean isActive(String token);
    static native boolean report(String token, String state, String code);
}
