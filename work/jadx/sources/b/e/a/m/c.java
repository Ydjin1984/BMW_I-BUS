package b.e.a.m;

import java.util.ArrayList;

/* JADX INFO: compiled from: ChainHead.java */
/* JADX INFO: loaded from: classes.dex */
public class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected e f2792a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected e f2793b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected e f2794c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected e f2795d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected e f2796e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected e f2797f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected e f2798g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected ArrayList<e> f2799h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected int f2800i;
    protected int j;
    protected float k = 0.0f;
    int l;
    int m;
    int n;
    boolean o;
    private int p;
    private boolean q;
    protected boolean r;
    protected boolean s;
    protected boolean t;
    protected boolean u;
    private boolean v;

    public c(e eVar, int i2, boolean z) {
        this.q = false;
        this.f2792a = eVar;
        this.p = i2;
        this.q = z;
    }

    private void b() {
        int i2 = this.p * 2;
        e eVar = this.f2792a;
        this.o = true;
        e eVar2 = eVar;
        boolean z = false;
        while (!z) {
            this.f2800i++;
            e[] eVarArr = eVar.E0;
            int i3 = this.p;
            e eVar3 = null;
            eVarArr[i3] = null;
            eVar.D0[i3] = null;
            if (eVar.Q() != 8) {
                this.l++;
                e.b bVarS = eVar.s(this.p);
                e.b bVar = e.b.MATCH_CONSTRAINT;
                if (bVarS != bVar) {
                    this.m += eVar.C(this.p);
                }
                int iE = this.m + eVar.W[i2].e();
                this.m = iE;
                int i4 = i2 + 1;
                this.m = iE + eVar.W[i4].e();
                int iE2 = this.n + eVar.W[i2].e();
                this.n = iE2;
                this.n = iE2 + eVar.W[i4].e();
                if (this.f2793b == null) {
                    this.f2793b = eVar;
                }
                this.f2795d = eVar;
                e.b[] bVarArr = eVar.Z;
                int i5 = this.p;
                if (bVarArr[i5] == bVar) {
                    int[] iArr = eVar.y;
                    if (iArr[i5] == 0 || iArr[i5] == 3 || iArr[i5] == 2) {
                        this.j++;
                        float[] fArr = eVar.C0;
                        float f2 = fArr[i5];
                        if (f2 > 0.0f) {
                            this.k += fArr[i5];
                        }
                        if (c(eVar, i5)) {
                            if (f2 < 0.0f) {
                                this.r = true;
                            } else {
                                this.s = true;
                            }
                            if (this.f2799h == null) {
                                this.f2799h = new ArrayList<>();
                            }
                            this.f2799h.add(eVar);
                        }
                        if (this.f2797f == null) {
                            this.f2797f = eVar;
                        }
                        e eVar4 = this.f2798g;
                        if (eVar4 != null) {
                            eVar4.D0[this.p] = eVar;
                        }
                        this.f2798g = eVar;
                    }
                    if (this.p == 0) {
                        if (eVar.w != 0 || eVar.z != 0 || eVar.A != 0) {
                            this.o = false;
                        }
                    } else if (eVar.x != 0 || eVar.C != 0 || eVar.D != 0) {
                        this.o = false;
                    }
                    if (eVar.d0 != 0.0f) {
                        this.o = false;
                        this.u = true;
                    }
                }
            }
            if (eVar2 != eVar) {
                eVar2.E0[this.p] = eVar;
            }
            d dVar = eVar.W[i2 + 1].f2806f;
            if (dVar != null) {
                e eVar5 = dVar.f2804d;
                d[] dVarArr = eVar5.W;
                if (dVarArr[i2].f2806f != null && dVarArr[i2].f2806f.f2804d == eVar) {
                    eVar3 = eVar5;
                }
            }
            if (eVar3 == null) {
                eVar3 = eVar;
                z = true;
            }
            eVar2 = eVar;
            eVar = eVar3;
        }
        e eVar6 = this.f2793b;
        if (eVar6 != null) {
            this.m -= eVar6.W[i2].e();
        }
        e eVar7 = this.f2795d;
        if (eVar7 != null) {
            this.m -= eVar7.W[i2 + 1].e();
        }
        this.f2794c = eVar;
        if (this.p == 0 && this.q) {
            this.f2796e = eVar;
        } else {
            this.f2796e = this.f2792a;
        }
        this.t = this.s && this.r;
    }

    private static boolean c(e eVar, int i2) {
        if (eVar.Q() != 8 && eVar.Z[i2] == e.b.MATCH_CONSTRAINT) {
            int[] iArr = eVar.y;
            if (iArr[i2] == 0 || iArr[i2] == 3) {
                return true;
            }
        }
        return false;
    }

    public void a() {
        if (!this.v) {
            b();
        }
        this.v = true;
    }
}
