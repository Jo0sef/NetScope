package com.jo0sef.netscope;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.jo0sef.netscope.UI;
import java.util.Locale;
/* loaded from: classes.dex */
public class UI {
    static final int[] ACCENTS = {-16087809, -4236558, -13577896, -24822, -53931, -47814, -10742, -16718337, -7434605};
    static final String[] ACCENT_NAMES = {"Ocean", "Violet", "Mint", "Sunset", "Rose", "Crimson", "Gold", "Cyber", "Graphite"};
    static int accent = -16087809;
    static boolean dark = true;
    static float dens = 3.0f;

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int dp(float f) {
        return Math.round(f * dens);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int bg() {
        return dark ? -16777216 : -1;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int fg() {
        return dark ? -1 : -16777216;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int fg2() {
        return dark ? -1711276033 : -1728053248;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static int fg3() {
        return dark ? 1728053247 : 1711276032;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static GradientDrawable round(int i, int i2, float f) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(f));
        if (i2 != 0) {
            gradientDrawable.setStroke(dp(1.0f), i2);
        }
        return gradientDrawable;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static LinearLayout card(Context context) {
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        boolean z = dark;
        linearLayout.setBackground(round(z ? 486539263 : 218103808, z ? 788529151 : 570425344, 22.0f));
        linearLayout.setPadding(dp(16.0f), dp(14.0f), dp(16.0f), dp(14.0f));
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static LinearLayout.LayoutParams lp(int i, int i2, int i3, int i4, int i5, int i6) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(i, i2);
        layoutParams.setMargins(dp(i3), dp(i4), dp(i5), dp(i6));
        return layoutParams;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static TextView text(Context context, String str, float f, boolean z, int i) {
        TextView textView = new TextView(context);
        textView.setText(I18n.t(str));
        textView.setTextSize(f);
        textView.setTextColor(i);
        if (z) {
            textView.setTypeface(Typeface.DEFAULT_BOLD);
        }
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    public static TextView button(Context context, String str, View.OnClickListener onClickListener) {
        TextView textView = new TextView(context);
        textView.setText(I18n.t(str));
        textView.setTextSize(16.0f);
        textView.setTextColor(-1);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        textView.setGravity(17);
        textView.setBackground(round(accent, 0, 16.0f));
        textView.setPadding(dp(12.0f), 0, dp(12.0f), 0);
        textView.setOnClickListener(onClickListener);
        return textView;
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* loaded from: classes.dex */
    public static class Seg extends LinearLayout {
        OnSel cb;
        int sel;
        TextView[] tabs;

        /* loaded from: classes.dex */
        interface OnSel {
            void sel(int i);
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public Seg(Context context, String[] strArr, int i, boolean z, OnSel onSel) {
            super(context);
            this.cb = onSel;
            setOrientation(0);
            setBackground(UI.round(UI.dark ? 587202559 : 335544320, 0, 10.0f));
            setPadding(UI.dp(2.0f), UI.dp(2.0f), UI.dp(2.0f), UI.dp(2.0f));
            this.tabs = new TextView[strArr.length];
            for (final int i2 = 0; i2 < strArr.length; i2++) {
                TextView textView = new TextView(context);
                textView.setText(z ? I18n.t(strArr[i2]) : strArr[i2]);
                textView.setGravity(17);
                textView.setTextSize(14.0f);
                textView.setTypeface(Typeface.DEFAULT_BOLD);
                textView.setPadding(0, UI.dp(8.0f), 0, UI.dp(8.0f));
                textView.setOnClickListener(new View.OnClickListener() { // from class: com.jo0sef.netscope.UI$Seg$$ExternalSyntheticLambda0
                    @Override // android.view.View.OnClickListener
                    public final void onClick(View view) {
                        UI.Seg.this.m38lambda$new$0$comjo0sefnetscopeUI$Seg(i2, view);
                    }
                });
                addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
                this.tabs[i2] = textView;
            }
            select(i);
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* renamed from: lambda$new$0$com-jo0sef-netscope-UI$Seg  reason: not valid java name */
        public /* synthetic */ void m38lambda$new$0$comjo0sefnetscopeUI$Seg(int i, View view) {
            select(i);
            OnSel onSel = this.cb;
            if (onSel != null) {
                onSel.sel(i);
            }
        }

        void select(int i) {
            GradientDrawable gradientDrawable;
            this.sel = i;
            int i2 = 0;
            while (true) {
                TextView[] textViewArr = this.tabs;
                if (i2 >= textViewArr.length) {
                    return;
                }
                textViewArr[i2].setTextColor(i2 == i ? UI.dark ? -1 : -16777216 : UI.fg2());
                TextView textView = this.tabs[i2];
                if (i2 == i) {
                    gradientDrawable = UI.round(UI.dark ? 1157627903 : 872415231, 0, 8.0f);
                } else {
                    gradientDrawable = null;
                }
                textView.setBackground(gradientDrawable);
                if (i2 == i && !UI.dark) {
                    this.tabs[i2].setBackground(UI.round(-1, 570425344, 8.0f));
                }
                i2++;
            }
        }
    }

    /* loaded from: classes.dex */
    static class Gauge extends View {
        String main;
        Paint p;
        String sub;
        double value;

        /* JADX INFO: Access modifiers changed from: package-private */
        public Gauge(Context context) {
            super(context);
            this.main = "0";
            this.sub = "";
            this.p = new Paint(1);
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        public void set(double d, String str) {
            String format;
            this.value = d;
            if (d < 10.0d) {
                format = String.format(Locale.US, "%.2f", Double.valueOf(d));
            } else {
                format = d < 100.0d ? String.format(Locale.US, "%.1f", Double.valueOf(d)) : String.format(Locale.US, "%.0f", Double.valueOf(d));
            }
            this.main = format;
            this.sub = I18n.t(str);
            invalidate();
        }

        void setSub(String str) {
            this.sub = I18n.t(str);
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float min = (Math.min(width, height) / 2.0f) - UI.dp(14.0f);
            float f = width / 2.0f;
            float f2 = height / 2.0f;
            RectF rectF = new RectF(f - min, f2 - min, f + min, min + f2);
            this.p.setStyle(Paint.Style.STROKE);
            this.p.setStrokeWidth(UI.dp(14.0f));
            this.p.setStrokeCap(Paint.Cap.ROUND);
            this.p.setColor(UI.dark ? 587202559 : 436207616);
            canvas.drawArc(rectF, 135.0f, 270.0f, false, this.p);
            double min2 = Math.min(1.0d, Math.log10(this.value + 1.0d) / Math.log10(1001.0d));
            if (min2 > 0.003d) {
                this.p.setColor(UI.accent);
                canvas.drawArc(rectF, 135.0f, (float) (min2 * 270.0d), false, this.p);
            }
            this.p.setStyle(Paint.Style.FILL);
            this.p.setTextAlign(Paint.Align.CENTER);
            this.p.setColor(UI.fg());
            this.p.setTypeface(Typeface.DEFAULT_BOLD);
            this.p.setTextSize(UI.dp(48.0f));
            canvas.drawText(this.main, f, UI.dp(8.0f) + f2, this.p);
            this.p.setColor(UI.fg2());
            this.p.setTypeface(Typeface.DEFAULT);
            this.p.setTextSize(UI.dp(15.0f));
            canvas.drawText(this.sub, f, f2 + UI.dp(34.0f), this.p);
        }
    }
}
