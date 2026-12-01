package com.openworld.me.identity;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;

import java.lang.ref.WeakReference;

/** Process singleton. All mutable request/UI state belongs to the main looper. */
public final class IdentityVerificationManager implements Application.ActivityLifecycleCallbacks {
    private static IdentityVerificationManager instance;
    private final Context context;
    private final Handler main = new Handler(Looper.getMainLooper());
    private WeakReference<Activity> foreground = new WeakReference<>(null);
    private WeakReference<IdentityVerificationActivity> screen = new WeakReference<>(null);
    private String token;
    private boolean launching;

    public static synchronized IdentityVerificationManager get(Context context) {
        if (instance == null) instance = new IdentityVerificationManager(context.getApplicationContext());
        return instance;
    }

    private IdentityVerificationManager(Context context) {
        this.context = context;
        ((Application) context).registerActivityLifecycleCallbacks(this);
    }

    // Rust invokes these methods on an attached worker thread. Always enqueue, never
    // synchronously call back into Rust while its bridge lock is held.
    public void startRemote(String requestToken) {
        main.post(() -> {
            if (!active(requestToken)) return;
            dismiss();
            token = requestToken;
            report("waiting_app", "");
            launch();
            main.postDelayed(watchdog, 1000);
        });
    }

    public void stopRemote(String requestToken) {
        main.post(() -> { if (requestToken.equals(token)) dismiss(); });
    }

    private boolean active(String requestToken) {
        if (requestToken == null) return false;
        try { return IdentityVerificationNative.isActive(requestToken); }
        catch (LinkageError ignored) { return false; }
    }

    private boolean report(String state, String code) {
        if (token == null) return false;
        try { return IdentityVerificationNative.report(token, state, code); }
        catch (LinkageError ignored) { return false; }
    }

    private final Runnable watchdog = new Runnable() {
        @Override public void run() {
            if (token == null) return;
            if (!active(token)) {
                report("timeout", "");
                dismiss();
            } else {
                main.postDelayed(this, 1000);
            }
        }
    };

    private void launch() {
        if (token == null || launching || screen.get() != null || !active(token)) return;
        launching = true;
        // Current app context + actual class, never a hardcoded installed package.
        Intent intent = new Intent(context, IdentityVerificationActivity.class);
        intent.putExtra(IdentityVerificationActivity.EXTRA_TOKEN, token);
        Activity activity = foreground.get();
        try {
            if (activity != null && !activity.isFinishing()) {
                activity.startActivity(intent);
            } else {
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                context.startActivity(intent);
            }
        } catch (ActivityNotFoundException ignored) {
            report("unavailable", "");
            dismiss();
        } catch (RuntimeException ignored) {
            // A denied background launch is not success. Keep waiting for the user
            // to foreground this app; no overlays, pending-intent tricks or lock bypass.
            report("waiting_app", "");
        }
        main.postDelayed(() -> launching = false, 1000);
    }

    boolean bind(IdentityVerificationActivity activity, String requestToken) {
        if (requestToken == null || !requestToken.equals(token) || !active(token)) return false;
        IdentityVerificationActivity existing = screen.get();
        if (existing != null && existing != activity) return false;
        screen = new WeakReference<>(activity);
        launching = false;
        return true;
    }

    void presented(IdentityVerificationActivity activity) {
        if (screen.get() == activity && !report("presented", "")) dismiss();
    }

    void submit(IdentityVerificationActivity activity, String code) {
        if (screen.get() != activity || !active(token) || !code.matches("[0-9]{6}")) {
            cancel(activity);
            return;
        }
        boolean sent = report("submitted", code);
        dismiss();
        if (!sent) android.widget.Toast.makeText(context,
                "连接已结束，验证码未发送。请让协助者重新发起验证。", android.widget.Toast.LENGTH_LONG).show();
    }

    void cancel(IdentityVerificationActivity activity) {
        if (screen.get() != activity) return;
        report("cancelled", "");
        dismiss();
    }

    private void dismiss() {
        token = null;
        launching = false;
        main.removeCallbacks(watchdog);
        IdentityVerificationActivity activity = screen.get();
        screen.clear();
        if (activity != null) activity.closePrompt();
    }

    @Override public void onActivityResumed(Activity activity) {
        if (activity instanceof IdentityVerificationActivity) return;
        foreground = new WeakReference<>(activity);
        // The OS may silently reject a background start. A real app resume is the
        // only retry trigger, with the original lease deadline and token intact.
        main.postDelayed(() -> {
            if (foreground.get() == activity) launch();
        }, launching ? 1100 : 0);
    }
    @Override public void onActivityPaused(Activity activity) {
        if (foreground.get() == activity) foreground.clear();
    }
    @Override public void onActivityDestroyed(Activity activity) {
        if (foreground.get() == activity) foreground.clear();
    }
    @Override public void onActivityCreated(Activity activity, Bundle state) { }
    @Override public void onActivityStarted(Activity activity) { }
    @Override public void onActivityStopped(Activity activity) { }
    @Override public void onActivitySaveInstanceState(Activity activity, Bundle state) { }
}
