package c.a.a.a.b;

/* JADX INFO: compiled from: BarBuffer.java */
/* JADX INFO: loaded from: classes.dex */
public class b extends a<c.a.a.a.g.b.a> {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected int f3684g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected int f3685h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected boolean f3686i;
    protected boolean j;
    protected float k;

    public b(int i2, int i3, boolean z) {
        super(i2);
        this.f3684g = 0;
        this.f3685h = 1;
        this.f3686i = false;
        this.j = false;
        this.k = 1.0f;
        this.f3685h = i3;
        this.f3686i = z;
    }

    protected void d(float f2, float f3, float f4, float f5) {
        float[] fArr = this.f3679b;
        int i2 = this.f3678a;
        int i3 = i2 + 1;
        this.f3678a = i3;
        fArr[i2] = f2;
        int i4 = i3 + 1;
        this.f3678a = i4;
        fArr[i3] = f3;
        int i5 = i4 + 1;
        this.f3678a = i5;
        fArr[i4] = f4;
        this.f3678a = i5 + 1;
        fArr[i5] = f5;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void e(c.a.a.a.g.b.a aVar) {
        float f2;
        float fAbs;
        float fAbs2;
        float f3;
        float fU = aVar.u() * this.f3680c;
        float f4 = this.k / 2.0f;
        for (int i2 = 0; i2 < fU; i2++) {
            c.a.a.a.d.c cVar = (c.a.a.a.d.c) aVar.E(i2);
            if (cVar != null) {
                float fO = cVar.o();
                float fL = cVar.l();
                float[] fArrS = cVar.s();
                if (!this.f3686i || fArrS == null) {
                    float f5 = fO - f4;
                    float f6 = fO + f4;
                    if (this.j) {
                        f2 = fL >= 0.0f ? fL : 0.0f;
                        if (fL > 0.0f) {
                            fL = 0.0f;
                        }
                    } else {
                        float f7 = fL >= 0.0f ? fL : 0.0f;
                        if (fL > 0.0f) {
                            fL = 0.0f;
                        }
                        float f8 = fL;
                        fL = f7;
                        f2 = f8;
                    }
                    if (fL > 0.0f) {
                        fL *= this.f3681d;
                    } else {
                        f2 *= this.f3681d;
                    }
                    d(f5, fL, f6, f2);
                } else {
                    float f9 = -cVar.p();
                    int i3 = 0;
                    float f10 = 0.0f;
                    while (i3 < fArrS.length) {
                        float f11 = fArrS[i3];
                        if (f11 == 0.0f && (f10 == 0.0f || f9 == 0.0f)) {
                            fAbs = f11;
                            fAbs2 = f9;
                            f9 = fAbs;
                        } else if (f11 >= 0.0f) {
                            fAbs = f11 + f10;
                            fAbs2 = f9;
                            f9 = f10;
                            f10 = fAbs;
                        } else {
                            fAbs = Math.abs(f11) + f9;
                            fAbs2 = Math.abs(f11) + f9;
                        }
                        float f12 = fO - f4;
                        float f13 = fO + f4;
                        if (this.j) {
                            f3 = f9 >= fAbs ? f9 : fAbs;
                            if (f9 > fAbs) {
                                f9 = fAbs;
                            }
                        } else {
                            float f14 = f9 >= fAbs ? f9 : fAbs;
                            if (f9 > fAbs) {
                                f9 = fAbs;
                            }
                            float f15 = f9;
                            f9 = f14;
                            f3 = f15;
                        }
                        float f16 = this.f3681d;
                        d(f12, f9 * f16, f13, f3 * f16);
                        i3++;
                        f9 = fAbs2;
                    }
                }
            }
        }
        a();
    }

    public void f(float f2) {
        this.k = f2;
    }

    public void g(int i2) {
        this.f3684g = i2;
    }

    public void h(boolean z) {
        this.j = z;
    }
}
