package c.a.a.a.l;

import android.graphics.Matrix;
import android.graphics.RectF;

/* JADX INFO: compiled from: Transformer.java */
/* JADX INFO: loaded from: classes.dex */
public class f {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected i f3871c;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected Matrix f3869a = new Matrix();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected Matrix f3870b = new Matrix();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected float[] f3872d = new float[1];

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected float[] f3873e = new float[1];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected float[] f3874f = new float[1];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected float[] f3875g = new float[1];

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected Matrix f3876h = new Matrix();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    float[] f3877i = new float[2];
    private Matrix j = new Matrix();
    private Matrix k = new Matrix();

    public f(i iVar) {
        this.f3871c = iVar;
    }

    public c a(float f2, float f3) {
        float[] fArr = this.f3877i;
        fArr[0] = f2;
        fArr[1] = f3;
        e(fArr);
        float[] fArr2 = this.f3877i;
        return c.b(fArr2[0], fArr2[1]);
    }

    public c b(float f2, float f3) {
        c cVarB = c.b(0.0d, 0.0d);
        c(f2, f3, cVarB);
        return cVarB;
    }

    public void c(float f2, float f3, c cVar) {
        float[] fArr = this.f3877i;
        fArr[0] = f2;
        fArr[1] = f3;
        d(fArr);
        float[] fArr2 = this.f3877i;
        cVar.f3854e = fArr2[0];
        cVar.f3855f = fArr2[1];
    }

    public void d(float[] fArr) {
        Matrix matrix = this.f3876h;
        matrix.reset();
        this.f3870b.invert(matrix);
        matrix.mapPoints(fArr);
        this.f3871c.p().invert(matrix);
        matrix.mapPoints(fArr);
        this.f3869a.invert(matrix);
        matrix.mapPoints(fArr);
    }

    public void e(float[] fArr) {
        this.f3869a.mapPoints(fArr);
        this.f3871c.p().mapPoints(fArr);
        this.f3870b.mapPoints(fArr);
    }

    public void f(boolean z) {
        this.f3870b.reset();
        if (!z) {
            this.f3870b.postTranslate(this.f3871c.G(), this.f3871c.l() - this.f3871c.F());
        } else {
            this.f3870b.setTranslate(this.f3871c.G(), -this.f3871c.I());
            this.f3870b.postScale(1.0f, -1.0f);
        }
    }

    public void g(float f2, float f3, float f4, float f5) {
        float fK = this.f3871c.k() / f3;
        float fG = this.f3871c.g() / f4;
        if (Float.isInfinite(fK)) {
            fK = 0.0f;
        }
        if (Float.isInfinite(fG)) {
            fG = 0.0f;
        }
        this.f3869a.reset();
        this.f3869a.postTranslate(-f2, -f5);
        this.f3869a.postScale(fK, -fG);
    }

    public void h(RectF rectF, float f2) {
        rectF.top *= f2;
        rectF.bottom *= f2;
        this.f3869a.mapRect(rectF);
        this.f3871c.p().mapRect(rectF);
        this.f3870b.mapRect(rectF);
    }

    public void i(RectF rectF, float f2) {
        rectF.left *= f2;
        rectF.right *= f2;
        this.f3869a.mapRect(rectF);
        this.f3871c.p().mapRect(rectF);
        this.f3870b.mapRect(rectF);
    }

    public void j(RectF rectF) {
        this.f3869a.mapRect(rectF);
        this.f3871c.p().mapRect(rectF);
        this.f3870b.mapRect(rectF);
    }
}
