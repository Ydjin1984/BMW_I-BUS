package b.e.a.m;

/* JADX INFO: compiled from: Guideline.java */
/* JADX INFO: loaded from: classes.dex */
public class g extends e {
    protected float J0 = -1.0f;
    protected int K0 = -1;
    protected int L0 = -1;
    private d M0 = this.P;
    private int N0 = 0;
    private int O0 = 0;
    private boolean P0;

    /* JADX INFO: compiled from: Guideline.java */
    static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f2835a;

        static {
            int[] iArr = new int[d.b.values().length];
            f2835a = iArr;
            try {
                iArr[d.b.LEFT.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f2835a[d.b.RIGHT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f2835a[d.b.TOP.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f2835a[d.b.BOTTOM.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f2835a[d.b.BASELINE.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f2835a[d.b.CENTER.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f2835a[d.b.CENTER_X.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f2835a[d.b.CENTER_Y.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                f2835a[d.b.NONE.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
        }
    }

    public g() {
        this.X.clear();
        this.X.add(this.M0);
        int length = this.W.length;
        for (int i2 = 0; i2 < length; i2++) {
            this.W[i2] = this.M0;
        }
    }

    @Override // b.e.a.m.e
    public void g(b.e.a.d dVar, boolean z) {
        f fVar = (f) I();
        if (fVar == null) {
            return;
        }
        d dVarM = fVar.m(d.b.LEFT);
        d dVarM2 = fVar.m(d.b.RIGHT);
        e eVar = this.a0;
        boolean z2 = eVar != null && eVar.Z[0] == e.b.WRAP_CONTENT;
        if (this.N0 == 0) {
            dVarM = fVar.m(d.b.TOP);
            dVarM2 = fVar.m(d.b.BOTTOM);
            e eVar2 = this.a0;
            z2 = eVar2 != null && eVar2.Z[1] == e.b.WRAP_CONTENT;
        }
        if (this.P0 && this.M0.m()) {
            b.e.a.i iVarQ = dVar.q(this.M0);
            dVar.f(iVarQ, this.M0.d());
            if (this.K0 != -1) {
                if (z2) {
                    dVar.h(dVar.q(dVarM2), iVarQ, 0, 5);
                }
            } else if (this.L0 != -1 && z2) {
                b.e.a.i iVarQ2 = dVar.q(dVarM2);
                dVar.h(iVarQ, dVar.q(dVarM), 0, 5);
                dVar.h(iVarQ2, iVarQ, 0, 5);
            }
            this.P0 = false;
            return;
        }
        if (this.K0 != -1) {
            b.e.a.i iVarQ3 = dVar.q(this.M0);
            dVar.e(iVarQ3, dVar.q(dVarM), this.K0, 8);
            if (z2) {
                dVar.h(dVar.q(dVarM2), iVarQ3, 0, 5);
                return;
            }
            return;
        }
        if (this.L0 == -1) {
            if (this.J0 != -1.0f) {
                dVar.d(b.e.a.d.s(dVar, dVar.q(this.M0), dVar.q(dVarM2), this.J0));
                return;
            }
            return;
        }
        b.e.a.i iVarQ4 = dVar.q(this.M0);
        b.e.a.i iVarQ5 = dVar.q(dVarM2);
        dVar.e(iVarQ4, iVarQ5, -this.L0, 8);
        if (z2) {
            dVar.h(iVarQ4, dVar.q(dVarM), 0, 5);
            dVar.h(iVarQ5, iVarQ4, 0, 5);
        }
    }

    @Override // b.e.a.m.e
    public boolean h() {
        return true;
    }

    @Override // b.e.a.m.e
    public void h1(b.e.a.d dVar, boolean z) {
        if (I() == null) {
            return;
        }
        int iX = dVar.x(this.M0);
        if (this.N0 == 1) {
            d1(iX);
            e1(0);
            C0(I().v());
            b1(0);
            return;
        }
        d1(0);
        e1(iX);
        b1(I().R());
        C0(0);
    }

    @Override // b.e.a.m.e
    public boolean i0() {
        return this.P0;
    }

    public d i1() {
        return this.M0;
    }

    @Override // b.e.a.m.e
    public boolean j0() {
        return this.P0;
    }

    public int j1() {
        return this.N0;
    }

    public int k1() {
        return this.K0;
    }

    public int l1() {
        return this.L0;
    }

    @Override // b.e.a.m.e
    public d m(d.b bVar) {
        int i2 = a.f2835a[bVar.ordinal()];
        if (i2 == 1 || i2 == 2) {
            if (this.N0 == 1) {
                return this.M0;
            }
            return null;
        }
        if ((i2 == 3 || i2 == 4) && this.N0 == 0) {
            return this.M0;
        }
        return null;
    }

    public float m1() {
        return this.J0;
    }

    public void n1(int i2) {
        this.M0.s(i2);
        this.P0 = true;
    }

    public void o1(int i2) {
        if (i2 > -1) {
            this.J0 = -1.0f;
            this.K0 = i2;
            this.L0 = -1;
        }
    }

    public void p1(int i2) {
        if (i2 > -1) {
            this.J0 = -1.0f;
            this.K0 = -1;
            this.L0 = i2;
        }
    }

    public void q1(float f2) {
        if (f2 > -1.0f) {
            this.J0 = f2;
            this.K0 = -1;
            this.L0 = -1;
        }
    }

    public void r1(int i2) {
        if (this.N0 == i2) {
            return;
        }
        this.N0 = i2;
        this.X.clear();
        if (this.N0 == 1) {
            this.M0 = this.O;
        } else {
            this.M0 = this.P;
        }
        this.X.add(this.M0);
        int length = this.W.length;
        for (int i3 = 0; i3 < length; i3++) {
            this.W[i3] = this.M0;
        }
    }
}
