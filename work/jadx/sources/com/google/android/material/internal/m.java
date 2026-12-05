package com.google.android.material.internal;

import android.os.Build;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextDirectionHeuristic;
import android.text.TextDirectionHeuristics;
import android.text.TextPaint;
import android.text.TextUtils;
import java.lang.reflect.Constructor;

/* JADX INFO: compiled from: StaticLayoutBuilderCompat.java */
/* JADX INFO: loaded from: classes.dex */
final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static final int f6832a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static boolean f6833b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static Constructor<StaticLayout> f6834c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static Object f6835d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private CharSequence f6836e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final TextPaint f6837f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final int f6838g;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f6840i;
    private boolean p;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f6839h = 0;
    private Layout.Alignment j = Layout.Alignment.ALIGN_NORMAL;
    private int k = Integer.MAX_VALUE;
    private float l = 0.0f;
    private float m = 1.0f;
    private int n = f6832a;
    private boolean o = true;
    private TextUtils.TruncateAt q = null;

    /* JADX INFO: compiled from: StaticLayoutBuilderCompat.java */
    static class a extends Exception {
        a(Throwable th) {
            super("Error thrown initializing StaticLayout " + th.getMessage(), th);
        }
    }

    static {
        f6832a = Build.VERSION.SDK_INT >= 23 ? 1 : 0;
    }

    private m(CharSequence charSequence, TextPaint textPaint, int i2) {
        this.f6836e = charSequence;
        this.f6837f = textPaint;
        this.f6838g = i2;
        this.f6840i = charSequence.length();
    }

    private void b() throws a {
        Class<?> cls;
        if (f6833b) {
            return;
        }
        try {
            boolean z = this.p && Build.VERSION.SDK_INT >= 23;
            if (Build.VERSION.SDK_INT >= 18) {
                cls = TextDirectionHeuristic.class;
                f6835d = z ? TextDirectionHeuristics.RTL : TextDirectionHeuristics.LTR;
            } else {
                ClassLoader classLoader = m.class.getClassLoader();
                String str = this.p ? "RTL" : "LTR";
                Class<?> clsLoadClass = classLoader.loadClass("android.text.TextDirectionHeuristic");
                Class<?> clsLoadClass2 = classLoader.loadClass("android.text.TextDirectionHeuristics");
                f6835d = clsLoadClass2.getField(str).get(clsLoadClass2);
                cls = clsLoadClass;
            }
            Class cls2 = Integer.TYPE;
            Class cls3 = Float.TYPE;
            Constructor<StaticLayout> declaredConstructor = StaticLayout.class.getDeclaredConstructor(CharSequence.class, cls2, cls2, TextPaint.class, cls2, Layout.Alignment.class, cls, cls3, cls3, Boolean.TYPE, TextUtils.TruncateAt.class, cls2, cls2);
            f6834c = declaredConstructor;
            declaredConstructor.setAccessible(true);
            f6833b = true;
        } catch (Exception e2) {
            throw new a(e2);
        }
    }

    public static m c(CharSequence charSequence, TextPaint textPaint, int i2) {
        return new m(charSequence, textPaint, i2);
    }

    public StaticLayout a() throws a {
        if (this.f6836e == null) {
            this.f6836e = "";
        }
        int iMax = Math.max(0, this.f6838g);
        CharSequence charSequenceEllipsize = this.f6836e;
        if (this.k == 1) {
            charSequenceEllipsize = TextUtils.ellipsize(charSequenceEllipsize, this.f6837f, iMax, this.q);
        }
        int iMin = Math.min(charSequenceEllipsize.length(), this.f6840i);
        this.f6840i = iMin;
        if (Build.VERSION.SDK_INT < 23) {
            b();
            try {
                return (StaticLayout) ((Constructor) b.g.k.h.f(f6834c)).newInstance(charSequenceEllipsize, Integer.valueOf(this.f6839h), Integer.valueOf(this.f6840i), this.f6837f, Integer.valueOf(iMax), this.j, b.g.k.h.f(f6835d), Float.valueOf(1.0f), Float.valueOf(0.0f), Boolean.valueOf(this.o), null, Integer.valueOf(iMax), Integer.valueOf(this.k));
            } catch (Exception e2) {
                throw new a(e2);
            }
        }
        if (this.p && this.k == 1) {
            this.j = Layout.Alignment.ALIGN_OPPOSITE;
        }
        StaticLayout.Builder builderObtain = StaticLayout.Builder.obtain(charSequenceEllipsize, this.f6839h, iMin, this.f6837f, iMax);
        builderObtain.setAlignment(this.j);
        builderObtain.setIncludePad(this.o);
        builderObtain.setTextDirection(this.p ? TextDirectionHeuristics.RTL : TextDirectionHeuristics.LTR);
        TextUtils.TruncateAt truncateAt = this.q;
        if (truncateAt != null) {
            builderObtain.setEllipsize(truncateAt);
        }
        builderObtain.setMaxLines(this.k);
        float f2 = this.l;
        if (f2 != 0.0f || this.m != 1.0f) {
            builderObtain.setLineSpacing(f2, this.m);
        }
        if (this.k > 1) {
            builderObtain.setHyphenationFrequency(this.n);
        }
        return builderObtain.build();
    }

    public m d(Layout.Alignment alignment) {
        this.j = alignment;
        return this;
    }

    public m e(TextUtils.TruncateAt truncateAt) {
        this.q = truncateAt;
        return this;
    }

    public m f(int i2) {
        this.n = i2;
        return this;
    }

    public m g(boolean z) {
        this.o = z;
        return this;
    }

    public m h(boolean z) {
        this.p = z;
        return this;
    }

    public m i(float f2, float f3) {
        this.l = f2;
        this.m = f3;
        return this;
    }

    public m j(int i2) {
        this.k = i2;
        return this;
    }
}
