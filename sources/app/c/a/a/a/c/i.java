package c.a.a.a.c;

import android.graphics.Paint;

/* JADX INFO: compiled from: YAxis.java */
/* JADX INFO: loaded from: classes.dex */
public class i extends c.a.a.a.c.a {
    private a U;
    private boolean J = true;
    private boolean K = true;
    protected boolean L = false;
    protected boolean M = false;
    private boolean N = false;
    private boolean O = false;
    protected int P = -7829368;
    protected float Q = 1.0f;
    protected float R = 10.0f;
    protected float S = 10.0f;
    private b T = b.OUTSIDE_CHART;
    protected float V = 0.0f;
    protected float W = Float.POSITIVE_INFINITY;

    /* JADX INFO: compiled from: YAxis.java */
    public enum a {
        LEFT,
        RIGHT
    }

    /* JADX INFO: compiled from: YAxis.java */
    public enum b {
        OUTSIDE_CHART,
        INSIDE_CHART
    }

    public i(a aVar) {
        this.U = aVar;
        this.f3692c = 0.0f;
    }

    public a I() {
        return this.U;
    }

    public b J() {
        return this.T;
    }

    public float K() {
        return this.W;
    }

    public float L() {
        return this.V;
    }

    public float M(Paint paint) {
        paint.setTextSize(this.f3694e);
        return c.a.a.a.l.h.a(paint, u()) + (e() * 2.0f);
    }

    public float N(Paint paint) {
        paint.setTextSize(this.f3694e);
        float fD = c.a.a.a.l.h.d(paint, u()) + (d() * 2.0f);
        float fL = L();
        float fK = K();
        if (fL > 0.0f) {
            fL = c.a.a.a.l.h.e(fL);
        }
        if (fK > 0.0f && fK != Float.POSITIVE_INFINITY) {
            fK = c.a.a.a.l.h.e(fK);
        }
        if (fK <= 0.0d) {
            fK = fD;
        }
        return Math.max(fL, Math.min(fD, fK));
    }

    public float O() {
        return this.S;
    }

    public float P() {
        return this.R;
    }

    public int Q() {
        return this.P;
    }

    public float R() {
        return this.Q;
    }

    public boolean S() {
        return this.J;
    }

    public boolean T() {
        return this.K;
    }

    public boolean U() {
        return this.M;
    }

    public boolean V() {
        return this.L;
    }

    public boolean W() {
        return f() && A() && J() == b.OUTSIDE_CHART;
    }

    @Override // c.a.a.a.c.a
    public void i(float f2, float f3) {
        if (Math.abs(f3 - f2) == 0.0f) {
            f3 += 1.0f;
            f2 -= 1.0f;
        }
        float fAbs = Math.abs(f3 - f2);
        this.H = this.E ? this.H : f2 - ((fAbs / 100.0f) * O());
        float fP = this.F ? this.G : f3 + ((fAbs / 100.0f) * P());
        this.G = fP;
        this.I = Math.abs(this.H - fP);
    }
}
