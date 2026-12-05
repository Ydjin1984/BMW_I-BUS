package com.google.android.material.bottomappbar;

import c.b.a.b.c0.f;
import c.b.a.b.c0.m;

/* JADX INFO: compiled from: BottomAppBarTopEdgeTreatment.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends f implements Cloneable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private float f6549b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private float f6550c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private float f6551d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private float f6552e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private float f6553f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private float f6554g;

    @Override // c.b.a.b.c0.f
    public void b(float f2, float f3, float f4, m mVar) {
        float f5;
        float f6;
        float f7 = this.f6551d;
        if (f7 == 0.0f) {
            mVar.m(f2, 0.0f);
            return;
        }
        float f8 = ((this.f6550c * 2.0f) + f7) / 2.0f;
        float f9 = f4 * this.f6549b;
        float f10 = f3 + this.f6553f;
        float f11 = (this.f6552e * f4) + ((1.0f - f4) * f8);
        if (f11 / f8 >= 1.0f) {
            mVar.m(f2, 0.0f);
            return;
        }
        float f12 = this.f6554g;
        float f13 = f12 * f4;
        boolean z = f12 == -1.0f || Math.abs((f12 * 2.0f) - f7) < 0.1f;
        if (z) {
            f5 = f11;
            f6 = 0.0f;
        } else {
            f6 = 1.75f;
            f5 = 0.0f;
        }
        float f14 = f8 + f9;
        float f15 = f5 + f9;
        float fSqrt = (float) Math.sqrt((f14 * f14) - (f15 * f15));
        float f16 = f10 - fSqrt;
        float f17 = f10 + fSqrt;
        float degrees = (float) Math.toDegrees(Math.atan(fSqrt / f15));
        float f18 = (90.0f - degrees) + f6;
        mVar.m(f16, 0.0f);
        float f19 = f9 * 2.0f;
        mVar.a(f16 - f9, 0.0f, f16 + f9, f19, 270.0f, degrees);
        if (z) {
            mVar.a(f10 - f8, (-f8) - f5, f10 + f8, f8 - f5, 180.0f - f18, (f18 * 2.0f) - 180.0f);
        } else {
            float f20 = this.f6550c;
            float f21 = f13 * 2.0f;
            float f22 = f10 - f8;
            mVar.a(f22, -(f13 + f20), f22 + f20 + f21, f20 + f13, 180.0f - f18, ((f18 * 2.0f) - 180.0f) / 2.0f);
            float f23 = f10 + f8;
            float f24 = this.f6550c;
            mVar.m(f23 - ((f24 / 2.0f) + f13), f24 + f13);
            float f25 = this.f6550c;
            mVar.a(f23 - (f21 + f25), -(f13 + f25), f23, f25 + f13, 90.0f, f18 - 90.0f);
        }
        mVar.a(f17 - f9, 0.0f, f17 + f9, f19, 270.0f - degrees, degrees);
        mVar.m(f2, 0.0f);
    }

    float c() {
        return this.f6552e;
    }

    public float d() {
        return this.f6554g;
    }

    float e() {
        return this.f6550c;
    }

    float f() {
        return this.f6549b;
    }

    public float g() {
        return this.f6551d;
    }

    void h(float f2) {
        if (f2 < 0.0f) {
            throw new IllegalArgumentException("cradleVerticalOffset must be positive.");
        }
        this.f6552e = f2;
    }

    public void i(float f2) {
        this.f6554g = f2;
    }

    void j(float f2) {
        this.f6550c = f2;
    }

    void k(float f2) {
        this.f6549b = f2;
    }

    public void l(float f2) {
        this.f6551d = f2;
    }

    void m(float f2) {
        this.f6553f = f2;
    }
}
