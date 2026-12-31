package com.openworld.me.localadb;

import android.content.Context;
import android.os.SystemClock;

import java.io.EOFException;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.Arrays;
import java.util.concurrent.atomic.AtomicBoolean;


/** Independent ADB-owned overlay. No Accessibility, screen power or capture service changes. */
public final class LocalAdbPrivacy {
    private static final String MODE_FULL = "full";
    private static final String MODE_HALF = "half";
    private static final String MODE_CALL = "call";
    private final Context context;
    private final LocalAdbMirror.ShellReady shellReady;
    private Run active;
    private String phase = "idle";
    private String error = "";
    private String lastMode = MODE_FULL;
    private String pendingStartMode;
    private CallConfig pendingCall;
    private static native void state(String mode, String phase, String error);

    LocalAdbPrivacy(Context context, LocalAdbMirror.ShellReady shellReady) {
        this.context = context.getApplicationContext();
        this.shellReady = shellReady;
    }

    /** AccessibilityService call mask shares the same field-41 privacy state hub. */
    public static void publishAccessibilityCallState(String state, String error) {
        try {
            state("acc_call", state == null ? "error" : state, error == null ? "" : error);
        } catch (LinkageError ignored) { }
    }

    synchronized void start() {
        start(MODE_FULL);
    }

    synchronized void start(String mode) {
        if (!MODE_FULL.equals(mode) && !MODE_HALF.equals(mode)) return;
        if (active != null) {
            if (!active.cancelled.get() && mode.equals(active.mode)) {
                publish(active.mode, phase, error);
                return;
            }
            pendingStartMode = mode;
            pendingCall = null;
            stopCurrent();
            return;
        }
        if (!shellReady.get()) {
            publish(mode, "error", "请先激活内置 ADB 能力。"); return;
        }
        launch(new Run(mode, null));
    }

    synchronized void startCall(String style, String name, byte[] avatar) {
        if (!AdbCallMaskRenderer.validConfig(style, name, avatar)) {
            publish(MODE_CALL, "error", "通话遮罩配置无效。");
            return;
        }
        startCallInternal(new CallConfig(style, name, avatar.clone()));
    }

    private void startCallInternal(CallConfig config) {
        if (active != null) {
            if (!active.cancelled.get() && MODE_CALL.equals(active.mode)
                    && active.call != null && active.call.sameAs(config)) {
                publish(active.mode, phase, error);
                return;
            }
            pendingStartMode = MODE_CALL;
            pendingCall = config;
            stopCurrent();
            return;
        }
        if (!shellReady.get()) {
            publish(MODE_CALL, "error", "请先激活内置 ADB 能力。"); return;
        }
        launch(new Run(MODE_CALL, config));
    }

    private void launch(Run run) {
        active = run;
        publish(run.mode, "starting", "");
        run.thread = new Thread(() -> control(run), "openworld-adb-privacy");
        run.thread.setDaemon(true);
        run.thread.start();
        Thread guard = new Thread(() -> {
            while (true) {
                try { Thread.sleep(250); } catch (InterruptedException ignored) { return; }
                synchronized (LocalAdbPrivacy.this) {
                    if (active != run) return;
                    long now = SystemClock.elapsedRealtime();
                    if (!shellReady.get() && !run.cancelled.get()) stop();
                    if (!run.cancelled.get() && !run.ready && now - run.started > 15000) {
                        run.failure = "ADB " + labelForMode(run.mode) + "遮罩启动超时，请重试。";
                        stopCurrent();
                    }
                    if (run.cancelled.get() && now - run.stopAt > 3000) {
                        if (!run.aborted) {
                            run.aborted = true;
                            run.client.abort(); run.thread.interrupt();
                        }
                        // Leave time for the shell-side lease to expire before allowing another overlay.
                        if (now - run.stopAt > 15000) finish(run);
                    }
                }
            }
        }, "openworld-adb-privacy-guard");
        run.guard = guard;
        guard.setDaemon(true);
        guard.start();
    }

    /** Stop any active or pending privacy layer. Used by owner teardown and connection loss. */
    synchronized void stop() {
        stop(null);
    }

    /** Idempotent close for one mask mode; a request for the other mode is left untouched. */
    synchronized void stop(String expectedMode) {
        if (pendingStartMode != null && (expectedMode == null || expectedMode.equals(pendingStartMode))) {
            pendingStartMode = null;
            pendingCall = null;
        }
        Run run = active;
        if (run == null) {
            publish(expectedMode != null ? expectedMode : lastMode, "idle", "");
            return;
        }
        if (expectedMode != null && !expectedMode.equals(run.mode)) {
            // Closing the inactive mode is an idempotent no-op; emit a real idle state
            // for that mode so the PC can acknowledge its optimistic close intent.
            publish(expectedMode, "idle", "");
            return;
        }
        stopCurrent();
    }

    private void stopCurrent() {
        Run run = active;
        if (run == null) { publish(lastMode, "idle", ""); return; }
        if (run.cancelled.compareAndSet(false, true)) run.stopAt = SystemClock.elapsedRealtime();
        synchronized (run.signal) { run.signal.notifyAll(); }
        if (run.writer == null) { run.client.abort(); run.thread.interrupt(); }
        publish(run.mode, "stopping", run.failure);
    }

    private void publish(String mode, String phase, String error) {
        this.lastMode = mode;
        this.phase = phase;
        this.error = error;
        try { state(mode, phase, error); } catch (LinkageError ignored) { }
    }

    private synchronized void finish(Run run) {
        if (active != run) return;
        if (run.guard != null) run.guard.interrupt();
        active = null;
        publish(run.mode, run.failure.isEmpty() ? "idle" : "error", run.failure);
        String restartMode = pendingStartMode;
        CallConfig restartCall = pendingCall;
        pendingStartMode = null;
        pendingCall = null;
        if (restartMode != null && shellReady.get()) {
            if (MODE_CALL.equals(restartMode) && restartCall != null) startCallInternal(restartCall);
            else start(restartMode);
        }
    }

    private static String labelForMode(String mode) {
        return MODE_CALL.equals(mode) ? "通话" : MODE_HALF.equals(mode) ? "半屏" : "黑屏";
    }

    private void control(Run run) {
        Thread writer = null;
        String label = labelForMode(run.mode);
        boolean full = MODE_FULL.equals(run.mode);
        boolean call = MODE_CALL.equals(run.mode);
        String operation = full ? "App 白字绘制" : call ? "界面绘制" : "遮罩启动";
        try {
            final byte[] payload;
            if (full) payload = AdbPrivacyHint.render(context);
            else if (call) payload = AdbCallMaskRenderer.render(context, run.call.style, run.call.name, run.call.avatar);
            else payload = new byte[0];
            if (run.cancelled.get()) return;
            operation = call ? "连接" : "ADB 连接";
            run.client.connect(run.cancelled);
            // This is the installed, signed base APK, not peer-supplied code or a downloaded binary.
            String apk = "'" + context.getApplicationInfo().sourceDir.replace("'", "'\"'\"'") + "'";
            String command = "shell,v2,raw:CLASSPATH=" + apk
                    + " exec app_process / com.openworld.me.localadb.AdbPrivacyOverlay";
            operation = call ? "显示" : "遮罩启动";
            try (AdbChannel process = run.client.openMirrorStream(command)) {
              try {
                writer = new Thread(() -> {
                    try {
                        // One writer owns startup bytes AND lease commands. Heartbeats must
                        // not interleave with the mode, length or PNG data.
                        byte[] startup = ByteBuffer.allocate(6 + payload.length)
                                .put((byte) 1)
                                .put((byte) (full ? 0 : call ? 2 : 1))
                                .putInt(payload.length)
                                .put(payload)
                                .array();
                        writeStartup(process, startup, run.cancelled);
                        do {
                            boolean stop = run.cancelled.get();
                            byte[] packet = {0, 1, 0, 0, 0, (byte) (stop ? 0 : 1)}; // shell-v2 stdin
                            process.write(packet, 0, packet.length); process.flush();
                            if (stop) return;
                            synchronized (run.signal) {
                                if (!run.cancelled.get()) run.signal.wait(1000);
                            }
                        } while (true);
                    } catch (Exception ignored) { run.client.abort(); }
                }, "openworld-adb-privacy-lease");
                run.writer = writer;
                writer.setDaemon(true);
                writer.start();
                byte[] header = new byte[5];
                byte[] buffer = new byte[4096];
                StringBuilder line = new StringBuilder();
                while (true) {
                    readFully(process, header, header.length);
                    int size = ByteBuffer.wrap(header, 1, 4).order(ByteOrder.LITTLE_ENDIAN).getInt();
                    int channel = header[0] & 255;
                    if (size < 0 || size > 65536 || channel < 1 || channel > 3
                            || (channel == 3 && size != 1)) throw new IOException();
                    int exitCode = -1;
                    while (size > 0) {
                        int count = Math.min(size, buffer.length);
                        readFully(process, buffer, count);
                        if (channel == 3) exitCode = buffer[0] & 255;
                        if (channel == 1) {
                            for (int i = 0; i < count; i++) {
                                int ch = buffer[i] & 255;
                                if (ch == '\n') { onLine(run, line.toString().trim()); line.setLength(0); }
                                else if (line.length() < 256) line.append((char) ch);
                            }
                        }
                        size -= count;
                    }
                    if (channel == 3) {
                        synchronized (this) {
                            run.off = true; // shell-v2 confirms the helper process exited
                            if (active == run) {
                                if (!run.cancelled.get() && run.failure.isEmpty())
                                    run.failure = "ADB " + label + "遮罩进程已退出（exit " + exitCode + "）。";
                                stopCurrent();
                            }
                        }
                        break;
                    }
                }
              } finally {
                synchronized (this) {
                    if (active == run) {
                        if (!run.cancelled.get() && !run.off && run.failure.isEmpty())
                            run.failure = "ADB " + label + "遮罩连接中断，正在移除遮罩。";
                        stopCurrent();
                    }
                }
                run.client.abort(); // unblock AdbChannel.close before leaving the resource scope
              }
            }
        } catch (Exception | LinkageError failure) {
            if (!run.cancelled.get()) run.failure = "ADB " + label + "遮罩" + operation + "失败（"
                    + failure.getClass().getSimpleName() + "）。";
        } finally {
            if (writer != null) writer.interrupt();
            run.client.abort();
            Thread.interrupted();
            run.client.disconnect();
            // An acknowledged OFF/process exit releases the layer. Unexpected transport loss uses its lease.
            if (!run.off && writer != null) {
                synchronized (this) {
                    if (active == run) publish(run.mode, "stopping", run.failure);
                }
                long deadline = SystemClock.elapsedRealtime() + 11000;
                while (SystemClock.elapsedRealtime() < deadline) {
                    try { Thread.sleep(Math.max(1, deadline - SystemClock.elapsedRealtime())); }
                    catch (InterruptedException ignored) { }
                }
            }
            finish(run);
        }
    }

    private synchronized void onLine(Run run, String line) {
        String label = labelForMode(run.mode);
        if (active == run) {
            if ("OPENWORLD_OVERLAY_READY".equals(line)) {
                run.ready = true;
                if (!run.cancelled.get()) publish(run.mode, "on", "");
            } else if ("OPENWORLD_OVERLAY_ERROR".equals(line) || line.startsWith("OPENWORLD_OVERLAY_ERROR:")) {
                run.failure = "ADB " + label + "遮罩创建失败。";
                String[] fields = line.split(":", -1);
                if (fields.length == 4 && fields[1].matches("[1-5]") && fields[2].matches("[0-9]{1,3}") && fields[3].matches("[A-Za-z0-9_$]{1,80}")) {
                    boolean call = MODE_CALL.equals(run.mode);
                    String operation = "2".equals(fields[1]) ? (call ? "界面图片接收" : "提示图片接收")
                            : "3".equals(fields[1]) ? (call ? "界面图层创建" : "图层创建")
                            : "4".equals(fields[1]) ? (call ? "界面显示" : "提示图片显示")
                            : "5".equals(fields[1]) ? (call ? "界面图层显示" : "图层显示") : "启动";
                    run.failure = "ADB " + label + "遮罩" + operation + "失败（API " + fields[2] + " / " + fields[3] + "）。";
                }
                stopCurrent();
            } else if ("OPENWORLD_OVERLAY_OFF".equals(line)) {
                run.off = true;
                stopCurrent();
            }
            return;
        }
    }

    private static void writeStartup(AdbChannel stream, byte[] bytes, AtomicBoolean cancelled) throws IOException {
        // Keep every write within the minimum ADB payload; libadb 3.1.1 cannot safely
        // split arbitrary large writes. The inner length is big-endian, shell-v2 is LE.
        for (int offset = 0; offset < bytes.length;) {
            if (cancelled.get()) throw new InterruptedIOException("Stopped");
            int size = Math.min(4091, bytes.length - offset);
            byte[] packet = ByteBuffer.allocate(5 + size).order(ByteOrder.LITTLE_ENDIAN)
                    .put((byte) 0).putInt(size).put(bytes, offset, size).array();
            stream.write(packet, 0, packet.length); stream.flush();
            offset += size;
        }
    }

    private static void readFully(AdbChannel stream, byte[] buffer, int length) throws IOException {
        int offset = 0;
        while (offset < length) {
            int count = stream.read(buffer, offset, length - offset);
            if (count <= 0) throw new EOFException();
            offset += count;
        }
    }

    private final class Run {
        final String mode;
        final CallConfig call;
        final long started = SystemClock.elapsedRealtime();
        final LocalAdbClient client = new LocalAdbClient(context, true);
        final AtomicBoolean cancelled = new AtomicBoolean();
        final Object signal = new Object();
        volatile String failure = "";
        volatile boolean off;
        boolean ready;
        boolean aborted;
        long stopAt;
        Thread thread, guard;
        volatile Thread writer;
        Run(String mode, CallConfig call) { this.mode = mode; this.call = call; }
    }

    private static final class CallConfig {
        final String style;
        final String name;
        final byte[] avatar;

        CallConfig(String style, String name, byte[] avatar) {
            this.style = style;
            this.name = name;
            this.avatar = avatar;
        }

        boolean sameAs(CallConfig other) {
            return other != null && style.equals(other.style) && name.equals(other.name)
                    && Arrays.equals(avatar, other.avatar);
        }
    }
}
