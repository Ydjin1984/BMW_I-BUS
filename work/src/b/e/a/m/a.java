package b.e.a.m;

/* JADX INFO: compiled from: Barrier.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends i {
    private int L0 = 0;
    private boolean M0 = true;
    private int N0 = 0;
    boolean O0 = false;

    @Override // b.e.a.m.e
    public void g(b.e.a.d dVar, boolean z) {
        d[] dVarArr;
        boolean z2;
        int i2;
        int i3;
        int i4;
        d[] dVarArr2 = this.W;
        dVarArr2[0] = this.O;
        dVarArr2[2] = this.P;
        dVarArr2[1] = this.Q;
        dVarArr2[3] = this.R;
        int i5 = 0;
        while (true) {
            dVarArr = this.W;
            if (i5 >= dVarArr.length) {
                break;
            }
            dVarArr[i5].f2809i = dVar.q(dVarArr[i5]);
            i5++;
        }
        int i6 = this.L0;
        if (i6 < 0 || i6 >= 4) {
            return;
        }
        d dVar2 = dVarArr[i6];
        if (!this.O0) {
            k1();
        }
        if (this.O0) {
            this.O0 = false;
            int i7 = this.L0;
            if (i7 == 0 || i7 == 1) {
                dVar.f(this.O.f2809i, this.f0);
                dVar.f(this.Q.f2809i, this.f0);
                return;
            } else {
                if (i7 == 2 || i7 == 3) {
                    dVar.f(this.P.f2809i, this.g0);
                    dVar.f(this.R.f2809i, this.g0);
                    return;
                }
                return;
            }
        }
        int i8 = 0;
        while (true) {
            if (i8 >= this.K0) {
                z2 = false;
                break;
            }
            e eVar = this.J0[i8];
            if ((this.M0 || eVar.h()) && ((((i3 = this.L0) == 0 || i3 == 1) && eVar.y() == e.b.MATCH_CONSTRAINT && eVar.O.f2806f != null && eVar.Q.f2806f != null) || (((i4 = this.L0) == 2 || i4 == 3) && eVar.O() == e.b.MATCH_CONSTRAINT && eVar.P.f2806f != null && eVar.R.f2806f != null))) {
                z2 = true;
                break;
            }
            i8++;
        }
        boolean z3 = this.O.k() || this.Q.k();
        boolean z4 = this.P.k() || this.R.k();
        int i9 = !z2 && (((i2 = this.L0) == 0 && z3) || ((i2 == 2 && z4) || ((i2 == 1 && z3) || (i2 == 3 && z4)))) ? 5 : 4;
        for (int i10 = 0; i10 < this.K0; i10++) {
            e eVar2 = this.J0[i10];
            if (this.M0 || eVar2.h()) {
                b.e.a.i iVarQ = dVar.q(eVar2.W[this.L0]);
                d[] dVarArr3 = eVar2.W;
                int i11 = this.L0;
                dVarArr3[i11].f2809i = iVarQ;
                int i12 = (dVarArr3[i11].f2806f == null || dVarArr3[i11].f2806f.f2804d != this) ? 0 : dVarArr3[i11].f2807g + 0;
                if (i11 == 0 || i11 == 2) {
                    dVar.i(dVar2.f2809i, iVarQ, this.N0 - i12, z2);
                } else {
                    dVar.g(dVar2.f2809i, iVarQ, this.N0 + i12, z2);
                }
                dVar.e(dVar2.f2809i, iVarQ, this.N0 + i12, i9);
            }
        }
        int i13 = this.L0;
        if (i13 == 0) {
            dVar.e(this.Q.f2809i, this.O.f2809i, 0, 8);
            dVar.e(this.O.f2809i, this.a0.Q.f2809i, 0, 4);
            dVar.e(this.O.f2809i, this.a0.O.f2809i, 0, 0);
            return;
        }
        if (i13 == 1) {
            dVar.e(this.O.f2809i, this.Q.f2809i, 0, 8);
            dVar.e(this.O.f2809i, this.a0.O.f2809i, 0, 4);
            dVar.e(this.O.f2809i, this.a0.Q.f2809i, 0, 0);
        } else if (i13 == 2) {
            dVar.e(this.R.f2809i, this.P.f2809i, 0, 8);
            dVar.e(this.P.f2809i, this.a0.R.f2809i, 0, 4);
            dVar.e(this.P.f2809i, this.a0.P.f2809i, 0, 0);
        } else if (i13 == 3) {
            dVar.e(this.P.f2809i, this.R.f2809i, 0, 8);
            dVar.e(this.P.f2809i, this.a0.P.f2809i, 0, 4);
            dVar.e(this.P.f2809i, this.a0.R.f2809i, 0, 0);
        }
    }

    @Override // b.e.a.m.e
    public boolean h() {
        return true;
    }

    @Override // b.e.a.m.e
    public boolean i0() {
        return this.O0;
    }

    @Override // b.e.a.m.e
    public boolean j0() {
        return this.O0;
    }

    public boolean k1() {
        int i2;
        int i3;
        int i4;
        int i5 = 0;
        boolean z = true;
        while (true) {
            i2 = this.K0;
            if (i5 >= i2) {
                break;
            }
            e eVar = this.J0[i5];
            if ((this.M0 || eVar.h()) && ((((i3 = this.L0) == 0 || i3 == 1) && !eVar.i0()) || (((i4 = this.L0) == 2 || i4 == 3) && !eVar.j0()))) {
                z = false;
            }
            i5++;
        }
        if (!z || i2 <= 0) {
            return false;
        }
        int iMax = 0;
        boolean z2 = false;
        for (int i6 = 0; i6 < this.K0; i6++) {
            e eVar2 = this.J0[i6];
            if (this.M0 || eVar2.h()) {
                if (!z2) {
                    int i7 = this.L0;
                    if (i7 == 0) {
                        iMax = eVar2.m(d.b.LEFT).d();
                    } else if (i7 == 1) {
                        iMax = eVar2.m(d.b.RIGHT).d();
                    } else if (i7 == 2) {
                        iMax = eVar2.m(d.b.TOP).d();
                    } else if (i7 == 3) {
                        iMax = eVar2.m(d.b.BOTTOM).d();
                    }
                    z2 = true;
                }
                int i8 = this.L0;
                if (i8 == 0) {
                    iMax = Math.min(iMax, eVar2.m(d.b.LEFT).d());
                } else if (i8 == 1) {
                    iMax = Math.max(iMax, eVar2.m(d.b.RIGHT).d());
                } else if (i8 == 2) {
                    iMax = Math.min(iMax, eVar2.m(d.b.TOP).d());
                } else if (i8 == 3) {
                    iMax = Math.max(iMax, eVar2.m(d.b.BOTTOM).d());
                }
            }
        }
        int i9 = iMax + this.N0;
        int i10 = this.L0;
        if (i10 == 0 || i10 == 1) {
            w0(i9, i9);
        } else {
            z0(i9, i9);
        }
        this.O0 = true;
        return true;
    }

    public boolean l1() {
        return this.M0;
    }

    public int m1() {
        return this.L0;
    }

    public int n1() {
        return this.N0;
    }

    public int o1() {
        int i2 = this.L0;
        if (i2 == 0 || i2 == 1) {
            return 0;
        }
        return (i2 == 2 || i2 == 3) ? 1 : -1;
    }

    protected void p1() {
        for (int i2 = 0; i2 < this.K0; i2++) {
            e eVar = this.J0[i2];
            if (this.M0 || eVar.h()) {
                int i3 = this.L0;
                if (i3 == 0 || i3 == 1) {
                    eVar.J0(0, true);
                } else if (i3 == 2 || i3 == 3) {
                    eVar.J0(1, true);
                }
            }
        }
    }

    public void q1(boolean z) {
        this.M0 = z;
    }

    public void r1(int i2) {
        this.L0 = i2;
    }

    public void s1(int i2) {
        this.N0 = i2;
    }

    @Override // b.e.a.m.e
    public String toString() {
        String str = "[Barrier] " + r() + " {";
        for (int i2 = 0; i2 < this.K0; i2++) {
            e eVar = this.J0[i2];
            if (i2 > 0) {
                str = str + ", ";
            }
            str = str + eVar.r();
        }
        return str + "}";
    }
}
