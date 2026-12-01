package com.openworld.me.identity;

import android.app.Activity;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Build;
import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

/** Visible app-owned verification page; intentionally not a system/payment dialog. */
public final class IdentityVerificationActivity extends Activity {
    static final String EXTRA_TOKEN = "identity_request_token";
    private IdentityVerificationManager manager;
    private final StringBuilder digits = new StringBuilder(6);
    private final TextView[] cells = new TextView[6];
    private boolean closing;

    @Override protected void onCreate(Bundle state) {
        super.onCreate(null); // Never restore input from a saved instance or recent task.
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        getWindow().setStatusBarColor(Color.WHITE);
        getWindow().setNavigationBarColor(Build.VERSION.SDK_INT >= 26 ? Color.WHITE : Color.BLACK);
        int flags = 0;
        if (Build.VERSION.SDK_INT >= 23) flags |= View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
        if (Build.VERSION.SDK_INT >= 26) flags |= View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR;
        getWindow().getDecorView().setSystemUiVisibility(flags);
        manager = IdentityVerificationManager.get(this);
        if (!manager.bind(this, getIntent().getStringExtra(EXTRA_TOKEN))) {
            closing = true;
            finish();
            return;
        }
        buildPage();
    }

    private int dp(float value) { return Math.round(value * getResources().getDisplayMetrics().density); }

    private TextView text(String value, int size) {
        TextView view = new TextView(this);
        view.setText(value);
        view.setTextSize(size);
        view.setTextColor(Color.rgb(28, 28, 28));
        view.setGravity(Gravity.CENTER);
        view.setSaveEnabled(false);
        return view;
    }

    private GradientDrawable background(int color, int radius) {
        GradientDrawable shape = new GradientDrawable();
        shape.setColor(color);
        shape.setCornerRadius(dp(radius));
        return shape;
    }

    private void buildPage() {
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(Color.WHITE);
        root.setSaveFromParentEnabled(false);
        setContentView(root);

        FrameLayout header = new FrameLayout(this);
        TextView title = text("验证身份", 22);
        title.setTypeface(Typeface.DEFAULT, Typeface.BOLD);
        FrameLayout.LayoutParams titleParams = new FrameLayout.LayoutParams(-1, -1);
        titleParams.setMargins(dp(56), 0, dp(56), 0);
        header.addView(title, titleParams);
        TextView close = text("×", 36);
        close.setContentDescription("关闭身份验证");
        close.setOnClickListener(v -> cancel());
        header.addView(close, new FrameLayout.LayoutParams(dp(56), -1, Gravity.START));
        root.addView(header, new LinearLayout.LayoutParams(-1, dp(64)));

        // Scroll the explanatory area on small/landscape/font-scaled screens; keep
        // the dismiss button and the keypad reachable without an IME.
        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        LinearLayout content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setGravity(Gravity.TOP | Gravity.CENTER_HORIZONTAL);
        content.setPadding(dp(24), dp(30), dp(24), dp(20));
        TextView subtitle = text("请输入验证码，以验证身份。", 21);
        content.addView(subtitle, new LinearLayout.LayoutParams(-1, -2));
        LinearLayout boxes = new LinearLayout(this);
        boxes.setGravity(Gravity.CENTER);
        boxes.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_YES);
        boxes.setContentDescription("验证码，已输入0位，共6位");
        LinearLayout.LayoutParams boxRow = new LinearLayout.LayoutParams(-1, dp(46));
        boxRow.topMargin = dp(32);
        content.addView(boxes, boxRow);
        for (int i = 0; i < cells.length; i++) {
            TextView cell = text("", 26);
            cell.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
            cell.setBackground(background(Color.rgb(244, 244, 244), 5));
            LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(0, -1, 1);
            p.setMargins(dp(4), 0, dp(4), 0);
            boxes.addView(cell, p);
            cells[i] = cell;
        }
        TextView disclosure = text("开放世界 · 应用身份验证\n请输入双方约定的本次验证码\n输入满6位后将发送给当前协助者", 13);
        disclosure.setTextColor(Color.rgb(110, 110, 110));
        disclosure.setLineSpacing(dp(4), 1);
        LinearLayout.LayoutParams hintParams = new LinearLayout.LayoutParams(-1, -2);
        hintParams.topMargin = dp(22);
        content.addView(disclosure, hintParams);
        scroll.addView(content);
        root.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1));

        int height = getResources().getConfiguration().screenHeightDp;
        int keyHeight = Math.max(44, Math.min(64, (int) (height * 0.31f / 4)));
        String[] keys = {"1", "2", "3", "4", "5", "6", "7", "8", "9", "", "0", "⌫"};
        for (int row = 0; row < 4; row++) {
            LinearLayout line = new LinearLayout(this);
            line.setBackgroundColor(Color.rgb(231, 231, 231));
            for (int col = 0; col < 3; col++) {
                String key = keys[row * 3 + col];
                TextView button = text(key, key.equals("⌫") ? 28 : 36);
                boolean alternate = key.isEmpty() || key.equals("⌫");
                StateListDrawable states = new StateListDrawable();
                states.addState(new int[]{android.R.attr.state_pressed}, background(Color.rgb(220, 220, 220), 0));
                states.addState(new int[]{}, background(alternate ? Color.rgb(244, 244, 244) : Color.WHITE, 0));
                button.setBackground(states);
                if (!key.isEmpty()) {
                    button.setContentDescription(key.equals("⌫") ? "删除上一位" : key);
                    button.setOnClickListener(v -> {
                        if (closing) return;
                        if (key.equals("⌫")) {
                            if (digits.length() > 0) digits.deleteCharAt(digits.length() - 1);
                        } else if (digits.length() < 6) {
                            digits.append(key);
                        }
                        for (int i = 0; i < cells.length; i++) cells[i].setText(i < digits.length() ? "●" : "");
                        boxes.setContentDescription("验证码，已输入" + digits.length() + "位，共6位");
                        if (digits.length() == 6) manager.submit(this, digits.toString());
                    });
                }
                LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(0, -1, 1);
                p.setMargins(col == 0 ? 0 : 1, 1, 0, 0);
                line.addView(button, p);
            }
            root.addView(line, new LinearLayout.LayoutParams(-1, dp(keyHeight)));
        }
    }

    @Override protected void onResume() {
        super.onResume();
        if (!closing) manager.presented(this);
    }

    private void cancel() {
        if (!closing && manager != null) manager.cancel(this);
        closePrompt();
    }

    @Override public void onBackPressed() { cancel(); }

    @Override protected void onStop() {
        super.onStop();
        if (!closing && !isChangingConfigurations()) cancel();
    }

    void closePrompt() {
        closing = true;
        digits.setLength(0);
        for (TextView cell : cells) if (cell != null) cell.setText("");
        finish();
    }

    @Override protected void onDestroy() {
        if (!closing && manager != null) manager.cancel(this);
        digits.setLength(0);
        super.onDestroy();
    }
}
