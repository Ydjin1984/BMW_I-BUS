package c.a.a.a.c;

import android.graphics.Typeface;

/* JADX INFO: compiled from: ComponentBase.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected boolean f3690a = true;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected float f3691b = 5.0f;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected float f3692c = 5.0f;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected Typeface f3693d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected float f3694e = c.a.a.a.l.h.e(10.0f);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected int f3695f = -16777216;

    public int a() {
        return this.f3695f;
    }

    public float b() {
        return this.f3694e;
    }

    public Typeface c() {
        return this.f3693d;
    }

    public float d() {
        return this.f3691b;
    }

    public float e() {
        return this.f3692c;
    }

    public boolean f() {
        return this.f3690a;
    }

    public void g(int i2) {
        this.f3695f = i2;
    }

    public void h(float f2) {
        if (f2 > 24.0f) {
            f2 = 24.0f;
        }
        if (f2 < 6.0f) {
            f2 = 6.0f;
        }
        this.f3694e = c.a.a.a.l.h.e(f2);
    }
}
