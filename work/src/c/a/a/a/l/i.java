package c.a.a.a.l;

import android.graphics.Matrix;
import android.graphics.RectF;
import android.view.View;

/* JADX INFO: compiled from: ViewPortHandler.java */
/* JADX INFO: loaded from: classes.dex */
public class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected final Matrix f3887a = new Matrix();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected RectF f3888b = new RectF();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected float f3889c = 0.0f;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected float f3890d = 0.0f;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private float f3891e = 1.0f;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private float f3892f = Float.MAX_VALUE;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private float f3893g = 1.0f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private float f3894h = Float.MAX_VALUE;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private float f3895i = 1.0f;
    private float j = 1.0f;
    private float k = 0.0f;
    private float l = 0.0f;
    private float m = 0.0f;
    private float n = 0.0f;
    protected float[] o = new float[9];
    protected Matrix p = new Matrix();
    protected final float[] q = new float[9];

    public boolean A(float f2) {
        return this.f3888b.right >= (((float) ((int) (f2 * 100.0f))) / 100.0f) - 1.0f;
    }

    public boolean B(float f2) {
        return this.f3888b.top <= f2;
    }

    public boolean C(float f2) {
        return z(f2) && A(f2);
    }

    public boolean D(float f2) {
        return B(f2) && y(f2);
    }

    public void E(Matrix matrix, RectF rectF) {
        float fHeight;
        matrix.getValues(this.q);
        float[] fArr = this.q;
        float f2 = fArr[2];
        float f3 = fArr[0];
        float f4 = fArr[5];
        float f5 = fArr[4];
        this.f3895i = Math.min(Math.max(this.f3893g, f3), this.f3894h);
        this.j = Math.min(Math.max(this.f3891e, f5), this.f3892f);
        float fWidth = 0.0f;
        if (rectF != null) {
            fWidth = rectF.width();
            fHeight = rectF.height();
        } else {
            fHeight = 0.0f;
        }
        this.k = Math.min(Math.max(f2, ((-fWidth) * (this.f3895i - 1.0f)) - this.m), this.m);
        float fMax = Math.max(Math.min(f4, (fHeight * (this.j - 1.0f)) + this.n), -this.n);
        this.l = fMax;
        float[] fArr2 = this.q;
        fArr2[2] = this.k;
        fArr2[0] = this.f3895i;
        fArr2[5] = fMax;
        fArr2[4] = this.j;
        matrix.setValues(fArr2);
    }

    public float F() {
        return this.f3890d - this.f3888b.bottom;
    }

    public float G() {
        return this.f3888b.left;
    }

    public float H() {
        return this.f3889c - this.f3888b.right;
    }

    public float I() {
        return this.f3888b.top;
    }

    public Matrix J(Matrix matrix, View view, boolean z) {
        this.f3887a.set(matrix);
        E(this.f3887a, this.f3888b);
        if (z) {
            view.invalidate();
        }
        matrix.set(this.f3887a);
        return matrix;
    }

    public void K(float f2, float f3, float f4, float f5) {
        this.f3888b.set(f2, f3, this.f3889c - f4, this.f3890d - f5);
    }

    public void L(float f2, float f3) {
        float fG = G();
        float fI = I();
        float fH = H();
        float F = F();
        this.f3890d = f3;
        this.f3889c = f2;
        K(fG, fI, fH, F);
    }

    public void M(float f2) {
        this.m = h.e(f2);
    }

    public void N(float f2) {
        this.n = h.e(f2);
    }

    public void O(float f2) {
        if (f2 == 0.0f) {
            f2 = Float.MAX_VALUE;
        }
        this.f3894h = f2;
        E(this.f3887a, this.f3888b);
    }

    public void P(float f2) {
        if (f2 == 0.0f) {
            f2 = Float.MAX_VALUE;
        }
        this.f3892f = f2;
        E(this.f3887a, this.f3888b);
    }

    public void Q(float f2) {
        if (f2 < 1.0f) {
            f2 = 1.0f;
        }
        this.f3893g = f2;
        E(this.f3887a, this.f3888b);
    }

    public void R(float f2) {
        if (f2 < 1.0f) {
            f2 = 1.0f;
        }
        this.f3891e = f2;
        E(this.f3887a, this.f3888b);
    }

    public void S(float f2, float f3, float f4, float f5, Matrix matrix) {
        matrix.reset();
        matrix.set(this.f3887a);
        matrix.postScale(f2, f3, f4, f5);
    }

    public boolean a() {
        return this.f3895i < this.f3894h;
    }

    public boolean b() {
        return this.j < this.f3892f;
    }

    public boolean c() {
        return this.f3895i > this.f3893g;
    }

    public boolean d() {
        return this.j > this.f3891e;
    }

    public void e(float[] fArr, View view) {
        Matrix matrix = this.p;
        matrix.reset();
        matrix.set(this.f3887a);
        matrix.postTranslate(-(fArr[0] - G()), -(fArr[1] - I()));
        J(matrix, view, true);
    }

    public float f() {
        return this.f3888b.bottom;
    }

    public float g() {
        return this.f3888b.height();
    }

    public float h() {
        return this.f3888b.left;
    }

    public float i() {
        return this.f3888b.right;
    }

    public float j() {
        return this.f3888b.top;
    }

    public float k() {
        return this.f3888b.width();
    }

    public float l() {
        return this.f3890d;
    }

    public float m() {
        return this.f3889c;
    }

    public d n() {
        return d.c(this.f3888b.centerX(), this.f3888b.centerY());
    }

    public RectF o() {
        return this.f3888b;
    }

    public Matrix p() {
        return this.f3887a;
    }

    public float q() {
        return this.f3895i;
    }

    public float r() {
        return this.j;
    }

    public boolean s() {
        return this.f3890d > 0.0f && this.f3889c > 0.0f;
    }

    public boolean t() {
        return this.m <= 0.0f && this.n <= 0.0f;
    }

    public boolean u() {
        return v() && w();
    }

    public boolean v() {
        float f2 = this.f3895i;
        float f3 = this.f3893g;
        return f2 <= f3 && f3 <= 1.0f;
    }

    public boolean w() {
        float f2 = this.j;
        float f3 = this.f3891e;
        return f2 <= f3 && f3 <= 1.0f;
    }

    public boolean x(float f2, float f3) {
        return C(f2) && D(f3);
    }

    public boolean y(float f2) {
        return this.f3888b.bottom >= ((float) ((int) (f2 * 100.0f))) / 100.0f;
    }

    public boolean z(float f2) {
        return this.f3888b.left <= f2 + 1.0f;
    }
}
