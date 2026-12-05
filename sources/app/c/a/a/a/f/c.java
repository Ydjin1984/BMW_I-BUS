package c.a.a.a.f;

import c.a.a.a.c.i;

/* JADX INFO: compiled from: Highlight.java */
/* JADX INFO: loaded from: classes.dex */
public class c {
    private float f3787a;
    private float f3788b;
    private float f3789c;
    private float f3790d;
    private int f3791e;
    private int f3792f;
    private int f3793g;
    private i.a f3794h;
    private float f3795i;
    private float j;

    public c(float f2, float f3, float f4, float f5, int i2, i.a aVar) {
        this.f3787a = Float.NaN;
        this.f3788b = Float.NaN;
        this.f3791e = -1;
        this.f3793g = -1;
        this.f3787a = f2;
        this.f3788b = f3;
        this.f3789c = f4;
        this.f3790d = f5;
        this.f3792f = i2;
        this.f3794h = aVar;
    }

    public boolean a(c cVar) {
        return cVar != null && this.f3792f == cVar.f3792f && this.f3787a == cVar.f3787a && this.f3793g == cVar.f3793g && this.f3791e == cVar.f3791e;
    }

    public i.a b() {
        return this.f3794h;
    }

    public int c() {
        return this.f3792f;
    }

    public float d() {
        return this.f3795i;
    }

    public float e() {
        return this.j;
    }

    public int f() {
        return this.f3793g;
    }

    public float g() {
        return this.f3787a;
    }

    public float h() {
        return this.f3789c;
    }

    public float i() {
        return this.f3788b;
    }

    public float j() {
        return this.f3790d;
    }

    public void k(float f2, float f3) {
        this.f3795i = f2;
        this.j = f3;
    }

    public String toString() {
        return "Highlight, x: " + this.f3787a + ", y: " + this.f3788b + ", dataSetIndex: " + this.f3792f + ", stackIndex (only stacked barentry): " + this.f3793g;
    }

    public c(float f2, float f3, float f4, float f5, int i2, int i3, i.a aVar) {
        this(f2, f3, f4, f5, i2, aVar);
        this.f3793g = i3;
    }
}
