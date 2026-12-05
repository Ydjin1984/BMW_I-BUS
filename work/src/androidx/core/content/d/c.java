package androidx.core.content.d;

/* JADX INFO: compiled from: CamColor.java */
/* JADX INFO: loaded from: classes.dex */
class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final float f1156a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final float f1157b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final float f1158c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final float f1159d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final float f1160e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final float f1161f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final float f1162g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final float f1163h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final float f1164i;

    c(float f2, float f3, float f4, float f5, float f6, float f7, float f8, float f9, float f10) {
        this.f1156a = f2;
        this.f1157b = f3;
        this.f1158c = f4;
        this.f1159d = f5;
        this.f1160e = f6;
        this.f1161f = f7;
        this.f1162g = f8;
        this.f1163h = f9;
        this.f1164i = f10;
    }

    private static c b(float f2, float f3, float f4) {
        float f5 = 1000.0f;
        c cVar = null;
        float f6 = 1000.0f;
        float f7 = 100.0f;
        float f8 = 0.0f;
        while (Math.abs(f8 - f7) > 0.01f) {
            float f9 = ((f7 - f8) / 2.0f) + f8;
            int iP = e(f9, f3, f2).p();
            float fB = d.b(iP);
            float fAbs = Math.abs(f4 - fB);
            if (fAbs < 0.2f) {
                c cVarC = c(iP);
                float fA = cVarC.a(e(cVarC.k(), cVarC.i(), f2));
                if (fA <= 1.0f) {
                    cVar = cVarC;
                    f5 = fAbs;
                    f6 = fA;
                }
            }
            if (f5 == 0.0f && f6 == 0.0f) {
                break;
            }
            if (fB < f4) {
                f8 = f9;
            } else {
                f7 = f9;
            }
        }
        return cVar;
    }

    static c c(int i2) {
        return d(i2, l.f1197a);
    }

    static c d(int i2, l lVar) {
        float[] fArrF = d.f(i2);
        float[][] fArr = d.f1165a;
        float f2 = (fArrF[0] * fArr[0][0]) + (fArrF[1] * fArr[0][1]) + (fArrF[2] * fArr[0][2]);
        float f3 = (fArrF[0] * fArr[1][0]) + (fArrF[1] * fArr[1][1]) + (fArrF[2] * fArr[1][2]);
        float f4 = (fArrF[0] * fArr[2][0]) + (fArrF[1] * fArr[2][1]) + (fArrF[2] * fArr[2][2]);
        float f5 = lVar.i()[0] * f2;
        float f6 = lVar.i()[1] * f3;
        float f7 = lVar.i()[2] * f4;
        double dC = lVar.c() * Math.abs(f5);
        Double.isNaN(dC);
        float fPow = (float) Math.pow(dC / 100.0d, 0.42d);
        double dC2 = lVar.c() * Math.abs(f6);
        Double.isNaN(dC2);
        float fPow2 = (float) Math.pow(dC2 / 100.0d, 0.42d);
        double dC3 = lVar.c() * Math.abs(f7);
        Double.isNaN(dC3);
        float fPow3 = (float) Math.pow(dC3 / 100.0d, 0.42d);
        float fSignum = ((Math.signum(f5) * 400.0f) * fPow) / (fPow + 27.13f);
        float fSignum2 = ((Math.signum(f6) * 400.0f) * fPow2) / (fPow2 + 27.13f);
        float fSignum3 = ((Math.signum(f7) * 400.0f) * fPow3) / (fPow3 + 27.13f);
        double d2 = fSignum;
        Double.isNaN(d2);
        double d3 = fSignum2;
        Double.isNaN(d3);
        double d4 = (d2 * 11.0d) + (d3 * (-12.0d));
        double d5 = fSignum3;
        Double.isNaN(d5);
        float f8 = ((float) (d4 + d5)) / 11.0f;
        double d6 = fSignum + fSignum2;
        Double.isNaN(d5);
        Double.isNaN(d6);
        float f9 = ((float) (d6 - (d5 * 2.0d))) / 9.0f;
        float f10 = fSignum2 * 20.0f;
        float f11 = (((fSignum * 20.0f) + f10) + (21.0f * fSignum3)) / 20.0f;
        float f12 = (((fSignum * 40.0f) + f10) + fSignum3) / 20.0f;
        float fAtan2 = (((float) Math.atan2(f9, f8)) * 180.0f) / 3.1415927f;
        if (fAtan2 < 0.0f) {
            fAtan2 += 360.0f;
        } else if (fAtan2 >= 360.0f) {
            fAtan2 -= 360.0f;
        }
        float f13 = fAtan2;
        float f14 = (3.1415927f * f13) / 180.0f;
        float fPow4 = ((float) Math.pow((f12 * lVar.f()) / lVar.a(), lVar.b() * lVar.j())) * 100.0f;
        float fD = lVar.d() * (4.0f / lVar.b()) * ((float) Math.sqrt(fPow4 / 100.0f)) * (lVar.a() + 4.0f);
        double d7 = ((double) f13) < 20.14d ? 360.0f + f13 : f13;
        Double.isNaN(d7);
        float fPow5 = ((float) Math.pow(1.64d - Math.pow(0.29d, lVar.e()), 0.73d)) * ((float) Math.pow((((((((float) (Math.cos(((d7 * 3.141592653589793d) / 180.0d) + 2.0d) + 3.8d)) * 0.25f) * 3846.1538f) * lVar.g()) * lVar.h()) * ((float) Math.sqrt((f8 * f8) + (f9 * f9)))) / (f11 + 0.305f), 0.9d));
        double d8 = fPow4;
        Double.isNaN(d8);
        float fSqrt = fPow5 * ((float) Math.sqrt(d8 / 100.0d));
        float fD2 = fSqrt * lVar.d();
        float fSqrt2 = ((float) Math.sqrt((fPow5 * lVar.b()) / (lVar.a() + 4.0f))) * 50.0f;
        float f15 = (1.7f * fPow4) / ((0.007f * fPow4) + 1.0f);
        float fLog = ((float) Math.log((0.0228f * fD2) + 1.0f)) * 43.85965f;
        double d9 = f14;
        return new c(f13, fSqrt, fPow4, fD, fD2, fSqrt2, f15, fLog * ((float) Math.cos(d9)), fLog * ((float) Math.sin(d9)));
    }

    private static c e(float f2, float f3, float f4) {
        return f(f2, f3, f4, l.f1197a);
    }

    private static c f(float f2, float f3, float f4, l lVar) {
        float fB = 4.0f / lVar.b();
        double d2 = f2;
        Double.isNaN(d2);
        double d3 = d2 / 100.0d;
        float fSqrt = fB * ((float) Math.sqrt(d3)) * (lVar.a() + 4.0f) * lVar.d();
        float fD = f3 * lVar.d();
        float fSqrt2 = ((float) Math.sqrt(((f3 / ((float) Math.sqrt(d3))) * lVar.b()) / (lVar.a() + 4.0f))) * 50.0f;
        float f5 = (1.7f * f2) / ((0.007f * f2) + 1.0f);
        double d4 = fD;
        Double.isNaN(d4);
        float fLog = ((float) Math.log((d4 * 0.0228d) + 1.0d)) * 43.85965f;
        double d5 = (3.1415927f * f4) / 180.0f;
        return new c(f4, f3, f2, fSqrt, fD, fSqrt2, f5, fLog * ((float) Math.cos(d5)), fLog * ((float) Math.sin(d5)));
    }

    static int m(float f2, float f3, float f4) {
        return n(f2, f3, f4, l.f1197a);
    }

    static int n(float f2, float f3, float f4, l lVar) {
        if (f3 < 1.0d || Math.round(f4) <= 0.0d || Math.round(f4) >= 100.0d) {
            return d.a(f4);
        }
        float fMin = f2 < 0.0f ? 0.0f : Math.min(360.0f, f2);
        float f5 = f3;
        c cVar = null;
        float f6 = 0.0f;
        boolean z = true;
        while (Math.abs(f6 - f3) >= 0.4f) {
            c cVarB = b(fMin, f5, f4);
            if (z) {
                if (cVarB != null) {
                    return cVarB.o(lVar);
                }
                z = false;
            } else if (cVarB == null) {
                f3 = f5;
            } else {
                f6 = f5;
                cVar = cVarB;
            }
            f5 = ((f3 - f6) / 2.0f) + f6;
        }
        return cVar == null ? d.a(f4) : cVar.o(lVar);
    }

    float a(c cVar) {
        float fL = l() - cVar.l();
        float fG = g() - cVar.g();
        float fH = h() - cVar.h();
        return (float) (Math.pow(Math.sqrt((fL * fL) + (fG * fG) + (fH * fH)), 0.63d) * 1.41d);
    }

    float g() {
        return this.f1163h;
    }

    float h() {
        return this.f1164i;
    }

    float i() {
        return this.f1157b;
    }

    float j() {
        return this.f1156a;
    }

    float k() {
        return this.f1158c;
    }

    float l() {
        return this.f1162g;
    }

    int o(l lVar) {
        float fSqrt;
        if (i() == 0.0d || k() == 0.0d) {
            fSqrt = 0.0f;
        } else {
            float fI = i();
            double dK = k();
            Double.isNaN(dK);
            fSqrt = fI / ((float) Math.sqrt(dK / 100.0d));
        }
        double d2 = fSqrt;
        double dPow = Math.pow(1.64d - Math.pow(0.29d, lVar.e()), 0.73d);
        Double.isNaN(d2);
        float fPow = (float) Math.pow(d2 / dPow, 1.1111111111111112d);
        double dJ = (j() * 3.1415927f) / 180.0f;
        Double.isNaN(dJ);
        float fCos = ((float) (Math.cos(2.0d + dJ) + 3.8d)) * 0.25f;
        float fA = lVar.a();
        double dK2 = k();
        Double.isNaN(dK2);
        double dB = lVar.b();
        Double.isNaN(dB);
        double d3 = 1.0d / dB;
        double dJ2 = lVar.j();
        Double.isNaN(dJ2);
        float fPow2 = fA * ((float) Math.pow(dK2 / 100.0d, d3 / dJ2));
        float fG = fCos * 3846.1538f * lVar.g() * lVar.h();
        float f2 = fPow2 / lVar.f();
        float fSin = (float) Math.sin(dJ);
        float fCos2 = (float) Math.cos(dJ);
        float f3 = (((0.305f + f2) * 23.0f) * fPow) / (((fG * 23.0f) + ((11.0f * fPow) * fCos2)) + ((fPow * 108.0f) * fSin));
        float f4 = fCos2 * f3;
        float f5 = f3 * fSin;
        float f6 = f2 * 460.0f;
        float f7 = (((451.0f * f4) + f6) + (288.0f * f5)) / 1403.0f;
        float f8 = ((f6 - (891.0f * f4)) - (261.0f * f5)) / 1403.0f;
        float f9 = ((f6 - (f4 * 220.0f)) - (f5 * 6300.0f)) / 1403.0f;
        double dAbs = Math.abs(f7);
        Double.isNaN(dAbs);
        double dAbs2 = Math.abs(f7);
        Double.isNaN(dAbs2);
        float fSignum = Math.signum(f7) * (100.0f / lVar.c()) * ((float) Math.pow((float) Math.max(0.0d, (dAbs * 27.13d) / (400.0d - dAbs2)), 2.380952380952381d));
        double dAbs3 = Math.abs(f8);
        Double.isNaN(dAbs3);
        double dAbs4 = Math.abs(f8);
        Double.isNaN(dAbs4);
        float fSignum2 = Math.signum(f8) * (100.0f / lVar.c()) * ((float) Math.pow((float) Math.max(0.0d, (dAbs3 * 27.13d) / (400.0d - dAbs4)), 2.380952380952381d));
        double dAbs5 = Math.abs(f9);
        Double.isNaN(dAbs5);
        double dAbs6 = Math.abs(f9);
        Double.isNaN(dAbs6);
        float fSignum3 = Math.signum(f9) * (100.0f / lVar.c()) * ((float) Math.pow((float) Math.max(0.0d, (dAbs5 * 27.13d) / (400.0d - dAbs6)), 2.380952380952381d));
        float f10 = fSignum / lVar.i()[0];
        float f11 = fSignum2 / lVar.i()[1];
        float f12 = fSignum3 / lVar.i()[2];
        float[][] fArr = d.f1166b;
        return b.g.e.a.a((fArr[0][0] * f10) + (fArr[0][1] * f11) + (fArr[0][2] * f12), (fArr[1][0] * f10) + (fArr[1][1] * f11) + (fArr[1][2] * f12), (f10 * fArr[2][0]) + (f11 * fArr[2][1]) + (f12 * fArr[2][2]));
    }

    int p() {
        return o(l.f1197a);
    }
}
