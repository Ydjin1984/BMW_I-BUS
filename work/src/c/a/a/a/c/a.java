package c.a.a.a.c;

import android.graphics.DashPathEffect;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: AxisBase.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class a extends b {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected c.a.a.a.e.c f3687g;
    public int n;
    public int o;
    protected List<g> z;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f3688h = -7829368;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private float f3689i = 1.0f;
    private int j = -7829368;
    private float k = 1.0f;
    public float[] l = new float[0];
    public float[] m = new float[0];
    private int p = 6;
    protected float q = 1.0f;
    protected boolean r = false;
    protected boolean s = false;
    protected boolean t = true;
    protected boolean u = true;
    protected boolean v = true;
    protected boolean w = false;
    private DashPathEffect x = null;
    private DashPathEffect y = null;
    protected boolean A = false;
    protected boolean B = true;
    protected float C = 0.0f;
    protected float D = 0.0f;
    protected boolean E = false;
    protected boolean F = false;
    public float G = 0.0f;
    public float H = 0.0f;
    public float I = 0.0f;

    public a() {
        this.f3694e = c.a.a.a.l.h.e(10.0f);
        this.f3691b = c.a.a.a.l.h.e(5.0f);
        this.f3692c = c.a.a.a.l.h.e(5.0f);
        this.z = new ArrayList();
    }

    public boolean A() {
        return this.v;
    }

    public boolean B() {
        return this.A;
    }

    public boolean C() {
        return this.s;
    }

    public boolean D() {
        return this.r;
    }

    public void E(boolean z) {
        this.t = z;
    }

    public void F(float f2) {
        this.D = f2;
    }

    public void G(float f2) {
        this.C = f2;
    }

    public void H(c.a.a.a.e.c cVar) {
        if (cVar == null) {
            this.f3687g = new c.a.a.a.e.a(this.o);
        } else {
            this.f3687g = cVar;
        }
    }

    public void i(float f2, float f3) {
        float f4 = this.E ? this.H : f2 - this.C;
        float f5 = this.F ? this.G : f3 + this.D;
        if (Math.abs(f5 - f4) == 0.0f) {
            f5 += 1.0f;
            f4 -= 1.0f;
        }
        this.H = f4;
        this.G = f5;
        this.I = Math.abs(f5 - f4);
    }

    public int j() {
        return this.j;
    }

    public DashPathEffect k() {
        return this.x;
    }

    public float l() {
        return this.k;
    }

    public float m() {
        return this.G;
    }

    public String n(int i2) {
        return (i2 < 0 || i2 >= this.l.length) ? "" : v().a(this.l[i2], this);
    }

    public float o() {
        return this.q;
    }

    public int p() {
        return this.f3688h;
    }

    public DashPathEffect q() {
        return this.y;
    }

    public float r() {
        return this.f3689i;
    }

    public int s() {
        return this.p;
    }

    public List<g> t() {
        return this.z;
    }

    public String u() {
        String str = "";
        for (int i2 = 0; i2 < this.l.length; i2++) {
            String strN = n(i2);
            if (strN != null && str.length() < strN.length()) {
                str = strN;
            }
        }
        return str;
    }

    public c.a.a.a.e.c v() {
        c.a.a.a.e.c cVar = this.f3687g;
        if (cVar == null || ((cVar instanceof c.a.a.a.e.a) && ((c.a.a.a.e.a) cVar).e() != this.o)) {
            this.f3687g = new c.a.a.a.e.a(this.o);
        }
        return this.f3687g;
    }

    public boolean w() {
        return this.w && this.n > 0;
    }

    public boolean x() {
        return this.u;
    }

    public boolean y() {
        return this.B;
    }

    public boolean z() {
        return this.t;
    }
}
