package c.a.a.a.b;

/* JADX INFO: compiled from: HorizontalBarBuffer.java */
/* JADX INFO: loaded from: classes.dex */
public class c extends b {
    public c(int i2, int i3, boolean z) {
        super(i2, i3, z);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // c.a.a.a.b.b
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
                    d(f2, f6, fL, f5);
                } else {
                    float f9 = -cVar.p();
                    int i3 = 0;
                    float f10 = 0.0f;
                    while (i3 < fArrS.length) {
                        float f11 = fArrS[i3];
                        if (f11 >= 0.0f) {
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
                        d(f3 * f16, f13, f9 * f16, f12);
                        i3++;
                        f9 = fAbs2;
                    }
                }
            }
        }
        a();
    }
}
