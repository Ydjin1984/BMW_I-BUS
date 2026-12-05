package c.b.a.b.v;

import android.content.Context;
import android.graphics.Color;
import c.b.a.b.z.b;

/* JADX INFO: compiled from: ElevationOverlayProvider.java */
/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final boolean f4156a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final int f4157b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final int f4158c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final float f4159d;

    public a(Context context) {
        this.f4156a = b.b(context, c.b.a.b.b.p, false);
        this.f4157b = c.b.a.b.s.a.a(context, c.b.a.b.b.o, 0);
        this.f4158c = c.b.a.b.s.a.a(context, c.b.a.b.b.m, 0);
        this.f4159d = context.getResources().getDisplayMetrics().density;
    }

    private boolean e(int i2) {
        return b.g.e.a.f(i2, 255) == this.f4158c;
    }

    public float a(float f2) {
        float f3 = this.f4159d;
        if (f3 <= 0.0f || f2 <= 0.0f) {
            return 0.0f;
        }
        return Math.min(((((float) Math.log1p(f2 / f3)) * 4.5f) + 2.0f) / 100.0f, 1.0f);
    }

    public int b(int i2, float f2) {
        float fA = a(f2);
        return b.g.e.a.f(c.b.a.b.s.a.f(b.g.e.a.f(i2, 255), this.f4157b, fA), Color.alpha(i2));
    }

    public int c(int i2, float f2) {
        return (this.f4156a && e(i2)) ? b(i2, f2) : i2;
    }

    public boolean d() {
        return this.f4156a;
    }
}
