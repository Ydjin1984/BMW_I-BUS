package androidx.core.content.d;

/* JADX INFO: compiled from: ViewingConditions.java */
/* JADX INFO: loaded from: classes.dex */
final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static final l f1197a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final float f1198b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final float f1199c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final float f1200d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final float f1201e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final float f1202f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final float f1203g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final float[] f1204h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final float f1205i;
    private final float j;
    private final float k;

    static {
        float[] fArr = d.f1167c;
        double dH = d.h(50.0f);
        Double.isNaN(dH);
        f1197a = k(fArr, (float) ((dH * 63.66197723675813d) / 100.0d), 50.0f, 2.0f, false);
    }

    private l(float f2, float f3, float f4, float f5, float f6, float f7, float[] fArr, float f8, float f9, float f10) {
        this.f1203g = f2;
        this.f1198b = f3;
        this.f1199c = f4;
        this.f1200d = f5;
        this.f1201e = f6;
        this.f1202f = f7;
        this.f1204h = fArr;
        this.f1205i = f8;
        this.j = f9;
        this.k = f10;
    }

    static l k(float[] fArr, float f2, float f3, float f4, boolean z) {
        float[][] fArr2 = d.f1165a;
        float f5 = (fArr[0] * fArr2[0][0]) + (fArr[1] * fArr2[0][1]) + (fArr[2] * fArr2[0][2]);
        float f6 = (fArr[0] * fArr2[1][0]) + (fArr[1] * fArr2[1][1]) + (fArr[2] * fArr2[1][2]);
        float f7 = (fArr[0] * fArr2[2][0]) + (fArr[1] * fArr2[2][1]) + (fArr[2] * fArr2[2][2]);
        float f8 = (f4 / 10.0f) + 0.8f;
        float fD = ((double) f8) >= 0.9d ? d.d(0.59f, 0.69f, (f8 - 0.9f) * 10.0f) : d.d(0.525f, 0.59f, (f8 - 0.8f) * 10.0f);
        float fExp = z ? 1.0f : (1.0f - (((float) Math.exp(((-f2) - 42.0f) / 92.0f)) * 0.2777778f)) * f8;
        double d2 = fExp;
        if (d2 > 1.0d) {
            fExp = 1.0f;
        } else if (d2 < 0.0d) {
            fExp = 0.0f;
        }
        float[] fArr3 = {(((100.0f / f5) * fExp) + 1.0f) - fExp, (((100.0f / f6) * fExp) + 1.0f) - fExp, (((100.0f / f7) * fExp) + 1.0f) - fExp};
        float f9 = 1.0f / ((5.0f * f2) + 1.0f);
        float f10 = f9 * f9 * f9 * f9;
        float f11 = 1.0f - f10;
        double d3 = f2;
        Double.isNaN(d3);
        float fCbrt = (f10 * f2) + (0.1f * f11 * f11 * ((float) Math.cbrt(d3 * 5.0d)));
        float fH = d.h(f3) / fArr[1];
        double d4 = fH;
        float fSqrt = ((float) Math.sqrt(d4)) + 1.48f;
        float fPow = 0.725f / ((float) Math.pow(d4, 0.2d));
        double d5 = fArr3[0] * fCbrt * f5;
        Double.isNaN(d5);
        double d6 = fArr3[1] * fCbrt * f6;
        Double.isNaN(d6);
        double d7 = fArr3[2] * fCbrt * f7;
        Double.isNaN(d7);
        float[] fArr4 = {(float) Math.pow(d5 / 100.0d, 0.42d), (float) Math.pow(d6 / 100.0d, 0.42d), (float) Math.pow(d7 / 100.0d, 0.42d)};
        float[] fArr5 = {(fArr4[0] * 400.0f) / (fArr4[0] + 27.13f), (fArr4[1] * 400.0f) / (fArr4[1] + 27.13f), (fArr4[2] * 400.0f) / (fArr4[2] + 27.13f)};
        return new l(fH, ((fArr5[0] * 2.0f) + fArr5[1] + (fArr5[2] * 0.05f)) * fPow, fPow, fPow, fD, f8, fArr3, fCbrt, (float) Math.pow(fCbrt, 0.25d), fSqrt);
    }

    float a() {
        return this.f1198b;
    }

    float b() {
        return this.f1201e;
    }

    float c() {
        return this.f1205i;
    }

    float d() {
        return this.j;
    }

    float e() {
        return this.f1203g;
    }

    float f() {
        return this.f1199c;
    }

    float g() {
        return this.f1202f;
    }

    float h() {
        return this.f1200d;
    }

    float[] i() {
        return this.f1204h;
    }

    float j() {
        return this.k;
    }
}
