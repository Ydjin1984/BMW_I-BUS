package b.e.b.b;

import android.view.View;
import java.util.Arrays;
import java.util.LinkedHashMap;

/* JADX INFO: compiled from: MotionPaths.java */
/* JADX INFO: loaded from: classes.dex */
class k implements Comparable<k> {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    static String[] f2962b = {"position", "x", "y", "width", "height", "pathRotate"};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    b.e.a.k.a.b f2963c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    float f2965e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    float f2966f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    float f2967g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    float f2968h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    float f2969i;
    float j;
    int m;
    int n;
    float o;
    g p;
    LinkedHashMap<String, androidx.constraintlayout.widget.a> q;
    int r;
    double[] s;
    double[] t;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    int f2964d = 0;
    float k = Float.NaN;
    float l = Float.NaN;

    public k() {
        int i2 = d.f2925a;
        this.m = i2;
        this.n = i2;
        this.o = Float.NaN;
        this.p = null;
        this.q = new LinkedHashMap<>();
        this.r = 0;
        this.s = new double[18];
        this.t = new double[18];
    }

    @Override // java.lang.Comparable
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public int compareTo(k kVar) {
        return Float.compare(this.f2966f, kVar.f2966f);
    }

    void b(double d2, int[] iArr, double[] dArr, float[] fArr, double[] dArr2, float[] fArr2) {
        float f2 = this.f2967g;
        float f3 = this.f2968h;
        float f4 = this.f2969i;
        float f5 = this.j;
        float f6 = 0.0f;
        float f7 = 0.0f;
        float f8 = 0.0f;
        float f9 = 0.0f;
        for (int i2 = 0; i2 < iArr.length; i2++) {
            float f10 = (float) dArr[i2];
            float f11 = (float) dArr2[i2];
            int i3 = iArr[i2];
            if (i3 == 1) {
                f2 = f10;
                f6 = f11;
            } else if (i3 == 2) {
                f3 = f10;
                f8 = f11;
            } else if (i3 == 3) {
                f4 = f10;
                f7 = f11;
            } else if (i3 == 4) {
                f5 = f10;
                f9 = f11;
            }
        }
        float f12 = 2.0f;
        float f13 = (f7 / 2.0f) + f6;
        float f14 = (f9 / 2.0f) + f8;
        g gVar = this.p;
        if (gVar != null) {
            float[] fArr3 = new float[2];
            float[] fArr4 = new float[2];
            gVar.b(d2, fArr3, fArr4);
            float f15 = fArr3[0];
            float f16 = fArr3[1];
            float f17 = fArr4[0];
            float f18 = fArr4[1];
            double d3 = f15;
            double d4 = f2;
            double d5 = f3;
            double dSin = Math.sin(d5);
            Double.isNaN(d4);
            Double.isNaN(d3);
            double d6 = f4 / 2.0f;
            Double.isNaN(d6);
            float f19 = (float) ((d3 + (dSin * d4)) - d6);
            double d7 = f16;
            double dCos = Math.cos(d5);
            Double.isNaN(d4);
            Double.isNaN(d7);
            double d8 = d7 - (d4 * dCos);
            double d9 = f5 / 2.0f;
            Double.isNaN(d9);
            double d10 = f17;
            double d11 = f6;
            double dSin2 = Math.sin(d5);
            Double.isNaN(d11);
            Double.isNaN(d10);
            double d12 = d10 + (dSin2 * d11);
            double dCos2 = Math.cos(d5);
            double d13 = f8;
            Double.isNaN(d13);
            float f20 = (float) (d12 + (dCos2 * d13));
            double d14 = f18;
            double dCos3 = Math.cos(d5);
            Double.isNaN(d11);
            Double.isNaN(d14);
            double dSin3 = Math.sin(d5);
            Double.isNaN(d13);
            f14 = (float) ((d14 - (d11 * dCos3)) + (dSin3 * d13));
            f13 = f20;
            f2 = f19;
            f3 = (float) (d8 - d9);
            f12 = 2.0f;
        }
        fArr[0] = f2 + (f4 / f12) + 0.0f;
        fArr[1] = f3 + (f5 / f12) + 0.0f;
        fArr2[0] = f13;
        fArr2[1] = f14;
    }

    /* JADX WARN: Multi-variable type inference failed */
    void c(float f2, View view, int[] iArr, double[] dArr, double[] dArr2, double[] dArr3, boolean z) {
        float f3;
        boolean z2;
        float f4;
        float f5 = this.f2967g;
        float f6 = this.f2968h;
        float f7 = this.f2969i;
        float f8 = this.j;
        if (iArr.length != 0 && this.s.length <= iArr[iArr.length - 1]) {
            int i2 = iArr[iArr.length - 1] + 1;
            this.s = new double[i2];
            this.t = new double[i2];
        }
        Arrays.fill(this.s, Double.NaN);
        for (int i3 = 0; i3 < iArr.length; i3++) {
            this.s[iArr[i3]] = dArr[i3];
            this.t[iArr[i3]] = dArr2[i3];
        }
        float f9 = Float.NaN;
        int i4 = 0;
        float f10 = 0.0f;
        float f11 = 0.0f;
        float f12 = 0.0f;
        float f13 = 0.0f;
        while (true) {
            double[] dArr4 = this.s;
            if (i4 >= dArr4.length) {
                break;
            }
            if (Double.isNaN(dArr4[i4]) && (dArr3 == null || dArr3[i4] == 0.0d)) {
                f4 = f9;
            } else {
                double d2 = dArr3 != null ? dArr3[i4] : 0.0d;
                if (!Double.isNaN(this.s[i4])) {
                    d2 = this.s[i4] + d2;
                }
                f4 = f9;
                float f14 = (float) d2;
                float f15 = (float) this.t[i4];
                if (i4 == 1) {
                    f9 = f4;
                    f10 = f15;
                    f5 = f14;
                } else if (i4 == 2) {
                    f9 = f4;
                    f11 = f15;
                    f6 = f14;
                } else if (i4 == 3) {
                    f9 = f4;
                    f12 = f15;
                    f7 = f14;
                } else if (i4 == 4) {
                    f9 = f4;
                    f13 = f15;
                    f8 = f14;
                } else if (i4 == 5) {
                    f9 = f14;
                }
                i4++;
            }
            f9 = f4;
            i4++;
        }
        float f16 = f9;
        g gVar = this.p;
        if (gVar != null) {
            float[] fArr = new float[2];
            float[] fArr2 = new float[2];
            gVar.b(f2, fArr, fArr2);
            float f17 = fArr[0];
            float f18 = fArr[1];
            float f19 = fArr2[0];
            float f20 = fArr2[1];
            double d3 = f17;
            double d4 = f5;
            double d5 = f6;
            double dSin = Math.sin(d5);
            Double.isNaN(d4);
            Double.isNaN(d3);
            double d6 = f7 / 2.0f;
            Double.isNaN(d6);
            float f21 = (float) ((d3 + (dSin * d4)) - d6);
            double d7 = f18;
            double dCos = Math.cos(d5);
            Double.isNaN(d4);
            Double.isNaN(d7);
            double d8 = d7 - (dCos * d4);
            f3 = f8;
            double d9 = f8 / 2.0f;
            Double.isNaN(d9);
            float f22 = (float) (d8 - d9);
            double d10 = f19;
            double d11 = f10;
            double dSin2 = Math.sin(d5);
            Double.isNaN(d11);
            Double.isNaN(d10);
            double d12 = d10 + (dSin2 * d11);
            double dCos2 = Math.cos(d5);
            Double.isNaN(d4);
            double d13 = f11;
            Double.isNaN(d13);
            float f23 = (float) (d12 + (dCos2 * d4 * d13));
            double d14 = f20;
            double dCos3 = Math.cos(d5);
            Double.isNaN(d11);
            Double.isNaN(d14);
            double dSin3 = Math.sin(d5);
            Double.isNaN(d4);
            Double.isNaN(d13);
            float f24 = (float) ((d14 - (d11 * dCos3)) + (d4 * dSin3 * d13));
            if (dArr2.length >= 2) {
                z2 = false;
                dArr2[0] = f23;
                dArr2[1] = f24;
            } else {
                z2 = false;
            }
            if (!Float.isNaN(f16)) {
                double d15 = f16;
                double degrees = Math.toDegrees(Math.atan2(f24, f23));
                Double.isNaN(d15);
                view.setRotation((float) (d15 + degrees));
            }
            f5 = f21;
            f6 = f22;
        } else {
            f3 = f8;
            z2 = false;
            if (!Float.isNaN(f16)) {
                double d16 = 0.0f;
                double d17 = f16;
                double degrees2 = Math.toDegrees(Math.atan2(f11 + (f13 / 2.0f), f10 + (f12 / 2.0f)));
                Double.isNaN(d17);
                Double.isNaN(d16);
                view.setRotation((float) (d16 + d17 + degrees2));
            }
        }
        if (view instanceof c) {
            ((c) view).a(f5, f6, f7 + f5, f6 + f3);
            return;
        }
        float f25 = f5 + 0.5f;
        int i5 = (int) f25;
        float f26 = f6 + 0.5f;
        int i6 = (int) f26;
        int i7 = (int) (f25 + f7);
        int i8 = (int) (f26 + f3);
        int i9 = i7 - i5;
        int i10 = i8 - i6;
        if (i9 != view.getMeasuredWidth() || i10 != view.getMeasuredHeight()) {
            z2 = true;
        }
        if (z2 || z) {
            view.measure(View.MeasureSpec.makeMeasureSpec(i9, 1073741824), View.MeasureSpec.makeMeasureSpec(i10, 1073741824));
        }
        view.layout(i5, i6, i7, i8);
    }
}
