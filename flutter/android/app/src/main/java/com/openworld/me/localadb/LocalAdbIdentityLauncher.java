package com.openworld.me.localadb;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.ActivityInfo;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;

import com.openworld.me.oFtTiPzsqzBHGigp;

import java.util.Locale;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;

/** One cancellable, app-only launch lane. It never pairs, activates, or stops shared ADB. */
public final class LocalAdbIdentityLauncher {
    public static final String EXTRA_REQUEST = "openworld.identity.adb_request";
    public interface Guard { boolean active(); }
    public interface Callback { void finished(String failure); }

    private final Context context;
    private final Handler main = new Handler(Looper.getMainLooper());
    private Job running;

    public LocalAdbIdentityLauncher(Context context) {
        this.context = context.getApplicationContext();
    }

    // Entry/cancellation/completion all belong to the main looper.
    public void launch(String token, Guard guard, Callback callback) {
        if (!PrivilegedBridge.get(context).ready()) { callback.finished("adb_unavailable"); return; }
        if (running != null) { callback.finished("busy"); return; }
        final String command;
        try {
            ActivityInfo info = context.getPackageManager().getActivityInfo(
                    new ComponentName(context, oFtTiPzsqzBHGigp.class), 0);
            if (!info.enabled || !info.exported || !info.applicationInfo.enabled
                    || info.applicationInfo.uid != Process.myUid()
                    || !context.getPackageName().equals(info.packageName)) {
                callback.finished("launch_failed"); return;
            }
            String component = new ComponentName(info.packageName, info.name).flattenToString();
            // The existing exported app entry hands off to a non-exported verification Activity.
            // Component comes from PackageManager, token from the local Rust lease, never peer text.
            command = "am start -W --user " + (Process.myUid() / 100000)
                    + " -f 0x30000000 -n " + quote(component)
                    + " --es " + quote(EXTRA_REQUEST) + " " + quote(token);
        } catch (Exception ignored) { callback.finished("launch_failed"); return; }
        Job job = new Job();
        running = job;
        job.timeout = () -> { if (running == job) cancel(); };
        main.postDelayed(job.timeout, 8000);
        job.thread = new Thread(() -> {
            String failure = "launch_failed";
            try {
                if (!guard.active() || job.cancelled.get()) return;
                job.client.connect(job.cancelled);
                if (!guard.active() || job.cancelled.get()) return;
                Map<String, Object> result = job.client.runShell(command, job.cancelled);
                String output = String.valueOf(result.get("output")).toLowerCase(Locale.ROOT);
                if (Integer.valueOf(0).equals(result.get("exitCode"))
                        && !Boolean.TRUE.equals(result.get("truncated"))
                        && !output.contains("error:") && !output.contains("permission denial")
                        && !output.contains("exception")) failure = "";
            } catch (Exception | LinkageError ignored) {
                // Never expose shell output or the lease token in diagnostics.
            } finally {
                job.client.abort();
                Thread.interrupted();
                job.client.disconnect();
                final String result = failure;
                main.post(() -> {
                    main.removeCallbacks(job.timeout);
                    if (running == job) running = null;
                    if (!job.cancelled.get()) callback.finished(result);
                });
            }
        }, "openworld-identity-launch");
        job.thread.setDaemon(true);
        job.thread.start();
    }

    public void cancel() {
        Job job = running;
        if (job == null || !job.cancelled.compareAndSet(false, true)) return;
        main.removeCallbacks(job.timeout);
        job.client.abort();
        if (job.thread != null) job.thread.interrupt();
        // Keep the slot until the worker actually exits; repeated requests cannot grow threads.
    }

    private static String quote(String value) { return "'" + value.replace("'", "'\\''") + "'"; }

    private final class Job {
        final AtomicBoolean cancelled = new AtomicBoolean();
        final LocalAdbClient client = new LocalAdbClient(context);
        Runnable timeout;
        Thread thread;
    }
}
