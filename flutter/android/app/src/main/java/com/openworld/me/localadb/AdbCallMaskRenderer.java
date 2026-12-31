package com.openworld.me.localadb;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.text.TextPaint;
import android.text.TextUtils;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;

/** Render the call mask in the initialized app process; helpers only show pixels. */
public final class AdbCallMaskRenderer {
    static final String STYLE_INCOMING = "incoming";
    static final String STYLE_SERVICE = "service";
    static final String STYLE_MINIMAL = "minimal";
    static final int MAX_AVATAR_BYTES = 768 * 1024;
    static final int MAX_AVATAR_SOURCE_DIMENSION = 2048;
    static final long MAX_AVATAR_SOURCE_PIXELS = 4L * 1024 * 1024;
    static final int MAX_OUTPUT_PIXELS = 8 * 1024 * 1024;
    static final int MAX_OUTPUT_SIDE = 4096;
    static final int MAX_PNG_BYTES = 2 * 1024 * 1024;
    private static final int MAX_NAME_BYTES = 96;
    private static final int MAX_NAME_CODE_POINTS = 32;

    private AdbCallMaskRenderer() { }

    static boolean validStyle(String style) {
        return STYLE_INCOMING.equals(style) || STYLE_SERVICE.equals(style) || STYLE_MINIMAL.equals(style);
    }

    static boolean validName(String name) {
        if (name == null || name.isEmpty() || !name.equals(name.trim()) || name.length() > MAX_NAME_BYTES) return false;
        if (name.getBytes(StandardCharsets.UTF_8).length > MAX_NAME_BYTES
                || name.codePointCount(0, name.length()) > MAX_NAME_CODE_POINTS) return false;
        for (int i = 0; i < name.length();) {
            int codePoint = name.codePointAt(i);
            if (Character.isISOControl(codePoint)) return false;
            i += Character.charCount(codePoint);
        }
        return true;
    }

    static boolean validConfig(String style, String name, byte[] avatar) {
        return validStyle(style) && validName(name) && avatar != null && avatar.length <= MAX_AVATAR_BYTES;
    }

    public static Bitmap renderAccessibilityOverlay(Context context, String style, String name, byte[] avatarBytes) throws IOException {
        return renderAccessibilityOverlay(context, style, name, avatarBytes, 248);
    }

    public static Bitmap renderAccessibilityOverlay(Context context, String style, String name,
            byte[] avatarBytes, int backgroundAlpha) throws IOException {
        return renderInternal(context, style, name, avatarBytes, backgroundAlpha);
    }

    static byte[] render(Context context, String style, String name, byte[] avatarBytes) throws IOException {
        Bitmap output = renderInternal(context, style, name, avatarBytes, 0);
        try {
            ByteArrayOutputStream png = new ByteArrayOutputStream();
            if (!output.compress(Bitmap.CompressFormat.PNG, 100, png) || png.size() > MAX_PNG_BYTES) {
                throw new IOException("Call mask encode failed");
            }
            return png.toByteArray();
        } finally {
            output.recycle();
        }
    }

    private static Bitmap renderInternal(Context context, String style, String name, byte[] avatarBytes,
            int backgroundAlpha) throws IOException {
        if (!validConfig(style, name, avatarBytes)) throw new IOException("Invalid call mask config");
        AdbCaptureProfile profile = AdbCaptureProfile.current(context);
        final int sourceWidth = profile.sourceWidth;
        final int sourceHeight = profile.sourceHeight;
        if (sourceWidth <= 0 || sourceHeight <= 0) throw new IOException("Invalid display size");
        Bitmap avatar = decodeAvatar(avatarBytes);
        if (avatar == null) avatar = decodeDefaultAvatar(context);
        Bitmap output = null;
        try {
            double scale = 1.0;
            scale = Math.min(scale, (double) MAX_OUTPUT_SIDE / Math.max(sourceWidth, sourceHeight));
            scale = Math.min(scale, Math.sqrt((double) MAX_OUTPUT_PIXELS
                    / ((double) sourceWidth * (double) sourceHeight)));
            int outWidth = Math.max(1, (int) Math.floor(sourceWidth * scale));
            int outHeight = Math.max(1, (int) Math.floor(sourceHeight * scale));
            output = Bitmap.createBitmap(outWidth, outHeight, Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(output);
            if (backgroundAlpha > 0) {
                canvas.drawColor(Color.argb(Math.max(0, Math.min(255, backgroundAlpha)), 0, 0, 0));
            }
            final float width = sourceWidth;
            final float height = sourceHeight;
            canvas.scale(outWidth / width, outHeight / height);
            if (STYLE_INCOMING.equals(style)) {
                drawIncoming(canvas, width, height, name, avatar);
            } else if (STYLE_SERVICE.equals(style)) {
                drawService(canvas, width, height, name, avatar);
            } else {
                drawMinimal(canvas, width, height, name, avatar);
            }
            Bitmap rendered = output;
            output = null;
            return rendered;
        } finally {
            if (avatar != null) avatar.recycle();
            if (output != null) output.recycle();
        }
    }

    private static Bitmap decodeAvatar(byte[] bytes) throws IOException {
        if (bytes == null || bytes.length == 0) return null;
        if (bytes.length > MAX_AVATAR_BYTES) throw new IOException("Avatar too large");
        BitmapFactory.Options bounds = new BitmapFactory.Options();
        bounds.inJustDecodeBounds = true;
        BitmapFactory.decodeByteArray(bytes, 0, bytes.length, bounds);
        if (bounds.outWidth <= 0 || bounds.outHeight <= 0
                || bounds.outWidth > MAX_AVATAR_SOURCE_DIMENSION || bounds.outHeight > MAX_AVATAR_SOURCE_DIMENSION
                || (long) bounds.outWidth * (long) bounds.outHeight > MAX_AVATAR_SOURCE_PIXELS) {
            throw new IOException("Invalid avatar dimensions");
        }
        int sample = 1;
        while (bounds.outWidth / sample > 1024 || bounds.outHeight / sample > 1024) sample *= 2;
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inSampleSize = sample;
        options.inScaled = false;
        options.inPreferredConfig = Bitmap.Config.ARGB_8888;
        Bitmap decoded = BitmapFactory.decodeByteArray(bytes, 0, bytes.length, options);
        if (decoded == null) throw new IOException("Avatar decode failed");
        return decoded;
    }

    private static Bitmap decodeDefaultAvatar(Context context) throws IOException {
        try (InputStream input = context.getAssets().open("default_call_avatar.png")) {
            BitmapFactory.Options options = new BitmapFactory.Options();
            options.inScaled = false;
            options.inPreferredConfig = Bitmap.Config.ARGB_8888;
            Bitmap decoded = BitmapFactory.decodeStream(input, null, options);
            if (decoded == null) throw new IOException("Default avatar decode failed");
            return decoded;
        }
    }

    private static void drawIncoming(Canvas canvas, float width, float height, String name, Bitmap avatar) {
        final float cx = width * 0.5f;
        final float diameter = width * 0.313f;
        final float top = height * 0.310f;
        final float cy = top + diameter * 0.5f;
        final float ringWidth = Math.max(2f, width * 0.0037f);
        Paint ring = strokePaint(Color.argb(28, 255, 255, 255), ringWidth);
        canvas.drawCircle(cx, cy, diameter * 0.5f - ringWidth * 0.5f, ring);
        final float gap = Math.max(2f, width * 0.0052f);
        drawAvatar(canvas, avatar, name, cx, cy, diameter * 0.5f - ringWidth - gap);
        final float statusTop = top + diameter + height * 0.0325f;
        drawCenteredFitted(canvas, "语音来电", cx, statusTop, width * 0.0324f, width * 0.80f,
                Color.rgb(0x91, 0x9B, 0xAE), Typeface.create(Typeface.SANS_SERIF, Typeface.NORMAL), 0.22f);
        final float nameTop = statusTop + height * 0.0292f;
        drawCenteredFitted(canvas, name, cx, nameTop, width * 0.063f, width * 0.86f,
                Color.rgb(0xF8, 0xFA, 0xFD), Typeface.create(Typeface.SANS_SERIF, Typeface.BOLD), 0.015f);
    }

    private static void drawService(Canvas canvas, float width, float height, String name, Bitmap avatar) {
        final float cx = width * 0.5f;
        final float badgeHeight = width * 0.059f;
        final float badgeTop = height * 0.2433f;
        final float badgeCenterY = badgeTop + badgeHeight * 0.5f;
        TextPaint badgeText = textPaint(Color.rgb(0xA8, 0xC4, 0xFF), width * 0.0287f,
                Typeface.create(Typeface.SANS_SERIF, Typeface.NORMAL), 0.13f);
        final String badgeLabel = "客服热线";
        final float badgeTextWidth = badgeText.measureText(badgeLabel);
        final float dotSize = width * 0.011f;
        final float dotGap = width * 0.013f;
        final float padLeft = width * 0.024f;
        final float padRight = width * 0.029f;
        final float badgeWidth = padLeft + dotSize + dotGap + badgeTextWidth + padRight;
        final float badgeLeft = cx - badgeWidth * 0.5f;
        RectF badge = new RectF(badgeLeft, badgeTop, badgeLeft + badgeWidth, badgeTop + badgeHeight);
        Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        fill.setColor(Color.argb(34, 48, 105, 255));
        canvas.drawRoundRect(badge, badgeHeight * 0.5f, badgeHeight * 0.5f, fill);
        Paint border = strokePaint(Color.argb(82, 89, 143, 255), Math.max(2f, width * 0.00185f));
        canvas.drawRoundRect(badge, badgeHeight * 0.5f, badgeHeight * 0.5f, border);
        Paint dot = new Paint(Paint.ANTI_ALIAS_FLAG);
        dot.setColor(Color.rgb(0x66, 0xA0, 0xFF));
        canvas.drawCircle(badgeLeft + padLeft + dotSize * 0.5f, badgeCenterY, dotSize * 0.5f, dot);
        Paint.FontMetrics badgeMetrics = badgeText.getFontMetrics();
        canvas.drawText(badgeLabel, badgeLeft + padLeft + dotSize + dotGap,
                badgeCenterY - (badgeMetrics.ascent + badgeMetrics.descent) * 0.5f, badgeText);

        final float ringDiameter = width * 0.320f;
        final float ringTop = height * 0.2933f;
        final float ringCy = ringTop + ringDiameter * 0.5f;
        final float ringWidth = Math.max(2f, width * 0.0093f);
        Paint ring = new Paint(Paint.ANTI_ALIAS_FLAG);
        ring.setStyle(Paint.Style.STROKE);
        ring.setStrokeWidth(ringWidth);
        ring.setShader(new LinearGradient(cx - ringDiameter * 0.5f, ringTop,
                cx + ringDiameter * 0.5f, ringTop + ringDiameter,
                new int[] { 0xFF84B0FF, 0xFF3D75F0, 0xFF2356D2 }, null, Shader.TileMode.CLAMP));
        canvas.drawCircle(cx, ringCy, ringDiameter * 0.5f - ringWidth * 0.5f, ring);
        final float gap = Math.max(2f, width * 0.0074f);
        drawAvatar(canvas, avatar, name, cx, ringCy, ringDiameter * 0.5f - ringWidth - gap);
        drawCenteredFitted(canvas, name, cx, height * 0.464f, width * 0.0593f, width * 0.86f,
                Color.rgb(0xF8, 0xFA, 0xFD), Typeface.create(Typeface.SANS_SERIF, Typeface.BOLD), 0.015f);
        drawCenteredFitted(canvas, "语音通话中", cx, height * 0.508f, width * 0.0315f, width * 0.80f,
                Color.rgb(0x82, 0x8E, 0xA2), Typeface.create(Typeface.SANS_SERIF, Typeface.NORMAL), 0.04f);
    }

    private static void drawMinimal(Canvas canvas, float width, float height, String name, Bitmap avatar) {
        final float cx = width * 0.5f;
        final float diameter = width * 0.3537f;
        final float top = height * 0.3283f;
        final float cy = top + diameter * 0.5f;
        final float ringWidth = Math.max(2f, width * 0.0037f);
        Paint ring = strokePaint(Color.argb(31, 255, 255, 255), ringWidth);
        canvas.drawCircle(cx, cy, diameter * 0.5f - ringWidth * 0.5f, ring);
        final float gap = Math.max(2f, width * 0.0040f);
        drawAvatar(canvas, avatar, name, cx, cy, diameter * 0.5f - ringWidth - gap);
        drawCenteredFitted(canvas, name, cx, height * 0.516f, width * 0.0639f, width * 0.86f,
                Color.rgb(0xF7, 0xF9, 0xFC), Typeface.create("sans-serif-medium", Typeface.NORMAL), 0.025f);

        final float textSize = width * 0.0315f;
        TextPaint state = textPaint(Color.rgb(0x8A, 0x95, 0xA8), textSize,
                Typeface.create(Typeface.SANS_SERIF, Typeface.NORMAL), 0.04f);
        final String label = "正在通话";
        final float dotSize = width * 0.012f;
        final float gapX = width * 0.015f;
        final float textWidth = state.measureText(label);
        final float total = dotSize + gapX + textWidth;
        final float left = cx - total * 0.5f;
        final float stateTop = height * 0.565f;
        Paint.FontMetrics metrics = state.getFontMetrics();
        final float textHeight = metrics.bottom - metrics.top;
        final float centerY = stateTop + textHeight * 0.5f;
        Paint glow = new Paint(Paint.ANTI_ALIAS_FLAG);
        glow.setColor(Color.argb(58, 57, 217, 138));
        canvas.drawCircle(left + dotSize * 0.5f, centerY, dotSize * 0.95f, glow);
        Paint dot = new Paint(Paint.ANTI_ALIAS_FLAG);
        dot.setColor(Color.rgb(0x39, 0xD9, 0x8A));
        canvas.drawCircle(left + dotSize * 0.5f, centerY, dotSize * 0.5f, dot);
        canvas.drawText(label, left + dotSize + gapX, centerY - (metrics.ascent + metrics.descent) * 0.5f, state);
    }

    private static void drawAvatar(Canvas canvas, Bitmap avatar, String name, float cx, float cy, float radius) {
        if (avatar != null) {
            int size = Math.max(64, Math.min(512, Math.round(radius * 2f)));
            Bitmap square = squareAvatar(avatar, size);
            Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
            BitmapShader shader = new BitmapShader(square, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
            // BitmapShader coordinates start at (0, 0); place the avatar under the circle
            // instead of sampling the clamped edge far outside the bitmap.
            float scale = radius * 2f / square.getWidth();
            Matrix shaderMatrix = new Matrix();
            shaderMatrix.setScale(scale, scale);
            shaderMatrix.postTranslate(cx - radius, cy - radius);
            shader.setLocalMatrix(shaderMatrix);
            paint.setShader(shader);
            canvas.drawCircle(cx, cy, radius, paint);
            if (square != avatar) square.recycle();
            return;
        }
        Paint background = new Paint(Paint.ANTI_ALIAS_FLAG);
        background.setShader(new LinearGradient(cx - radius, cy - radius, cx + radius, cy + radius,
                Color.rgb(0x8F, 0xB7, 0xFF), Color.rgb(0x4F, 0x7F, 0xE8), Shader.TileMode.CLAMP));
        canvas.drawCircle(cx, cy, radius, background);
        String initial = new String(Character.toChars(name.codePointAt(0)));
        TextPaint paint = textPaint(Color.WHITE, radius * 0.92f,
                Typeface.create(Typeface.SANS_SERIF, Typeface.BOLD), 0f);
        float measured = paint.measureText(initial);
        if (measured > radius * 1.15f) paint.setTextSize(paint.getTextSize() * radius * 1.15f / measured);
        Paint.FontMetrics metrics = paint.getFontMetrics();
        canvas.drawText(initial, cx - paint.measureText(initial) * 0.5f,
                cy - (metrics.ascent + metrics.descent) * 0.5f, paint);
    }

    private static Bitmap squareAvatar(Bitmap source, int size) {
        final int side = Math.min(source.getWidth(), source.getHeight());
        final int left = (source.getWidth() - side) / 2;
        final int top = (source.getHeight() - side) / 2;
        Bitmap square = (side == source.getWidth() && side == source.getHeight())
                ? source : Bitmap.createBitmap(source, left, top, side, side);
        Bitmap scaled = Bitmap.createScaledBitmap(square, size, size, true);
        if (square != source && square != scaled) square.recycle();
        return scaled;
    }

    private static void drawCenteredFitted(Canvas canvas, String text, float centerX, float topY,
            float textSize, float maxWidth, int color, Typeface typeface, float letterSpacing) {
        TextPaint paint = textPaint(color, textSize, typeface, letterSpacing);
        String shown = text;
        float measured = paint.measureText(shown);
        if (measured > maxWidth) {
            final float minimum = textSize * 0.55f;
            while (paint.getTextSize() > minimum && measured > maxWidth) {
                paint.setTextSize(Math.max(minimum, paint.getTextSize() - textSize * 0.05f));
                measured = paint.measureText(shown);
            }
            if (measured > maxWidth) {
                shown = TextUtils.ellipsize(text, paint, maxWidth, TextUtils.TruncateAt.END).toString();
                measured = paint.measureText(shown);
            }
        }
        Paint.FontMetrics metrics = paint.getFontMetrics();
        canvas.drawText(shown, centerX - measured * 0.5f, topY - metrics.top, paint);
    }

    private static TextPaint textPaint(int color, float size, Typeface typeface, float letterSpacing) {
        TextPaint paint = new TextPaint(Paint.ANTI_ALIAS_FLAG | Paint.SUBPIXEL_TEXT_FLAG);
        paint.setColor(color);
        paint.setTextSize(size);
        paint.setTypeface(typeface);
        paint.setLetterSpacing(letterSpacing);
        return paint;
    }

    private static Paint strokePaint(int color, float width) {
        Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(width);
        paint.setColor(color);
        return paint;
    }
}
