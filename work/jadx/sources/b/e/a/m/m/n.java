package b.e.a.m.m;

/* JADX INFO: compiled from: VerticalWidgetRun.java */
/* JADX INFO: loaded from: classes.dex */
public class n extends p {
    public f k;
    g l;

    /* JADX INFO: compiled from: VerticalWidgetRun.java */
    static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f2887a;

        static {
            int[] iArr = new int[p.b.values().length];
            f2887a = iArr;
            try {
                iArr[p.b.START.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f2887a[p.b.END.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f2887a[p.b.CENTER.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    public n(b.e.a.m.e eVar) {
        super(eVar);
        f fVar = new f(this);
        this.k = fVar;
        this.l = null;
        this.f2910h.f2862e = f.a.TOP;
        this.f2911i.f2862e = f.a.BOTTOM;
        fVar.f2862e = f.a.BASELINE;
        this.f2908f = 1;
    }

    @Override // b.e.a.m.m.p, b.e.a.m.m.d
    public void a(d dVar) {
        float f2;
        float fT;
        float fT2;
        int i2;
        int i3 = a.f2887a[this.j.ordinal()];
        if (i3 == 1) {
            p(dVar);
        } else if (i3 == 2) {
            o(dVar);
        } else if (i3 == 3) {
            b.e.a.m.e eVar = this.f2904b;
            n(dVar, eVar.P, eVar.R, 1);
            return;
        }
        g gVar = this.f2907e;
        if (gVar.f2860c && !gVar.j && this.f2906d == b.e.a.m.e.b.MATCH_CONSTRAINT) {
            b.e.a.m.e eVar2 = this.f2904b;
            int i4 = eVar2.x;
            if (i4 == 2) {
                b.e.a.m.e eVarI = eVar2.I();
                if (eVarI != null) {
                    g gVar2 = eVarI.f2825g.f2907e;
                    if (gVar2.j) {
                        this.f2907e.d((int) ((gVar2.f2864g * this.f2904b.E) + 0.5f));
                    }
                }
            } else if (i4 == 3 && eVar2.f2824f.f2907e.j) {
                int iU = eVar2.u();
                if (iU != -1) {
                    if (iU == 0) {
                        b.e.a.m.e eVar3 = this.f2904b;
                        fT2 = eVar3.f2824f.f2907e.f2864g * eVar3.t();
                        i2 = (int) (fT2 + 0.5f);
                    } else if (iU != 1) {
                        i2 = 0;
                    } else {
                        b.e.a.m.e eVar4 = this.f2904b;
                        f2 = eVar4.f2824f.f2907e.f2864g;
                        fT = eVar4.t();
                    }
                    this.f2907e.d(i2);
                } else {
                    b.e.a.m.e eVar5 = this.f2904b;
                    f2 = eVar5.f2824f.f2907e.f2864g;
                    fT = eVar5.t();
                }
                fT2 = f2 / fT;
                i2 = (int) (fT2 + 0.5f);
                this.f2907e.d(i2);
            }
        }
        f fVar = this.f2910h;
        if (fVar.f2860c) {
            f fVar2 = this.f2911i;
            if (fVar2.f2860c) {
                if (fVar.j && fVar2.j && this.f2907e.j) {
                    return;
                }
                if (!this.f2907e.j && this.f2906d == b.e.a.m.e.b.MATCH_CONSTRAINT) {
                    b.e.a.m.e eVar6 = this.f2904b;
                    if (eVar6.w == 0 && !eVar6.f0()) {
                        f fVar3 = this.f2910h.l.get(0);
                        f fVar4 = this.f2911i.l.get(0);
                        int i5 = fVar3.f2864g;
                        f fVar5 = this.f2910h;
                        int i6 = i5 + fVar5.f2863f;
                        int i7 = fVar4.f2864g + this.f2911i.f2863f;
                        fVar5.d(i6);
                        this.f2911i.d(i7);
                        this.f2907e.d(i7 - i6);
                        return;
                    }
                }
                if (!this.f2907e.j && this.f2906d == b.e.a.m.e.b.MATCH_CONSTRAINT && this.f2903a == 1 && this.f2910h.l.size() > 0 && this.f2911i.l.size() > 0) {
                    f fVar6 = this.f2910h.l.get(0);
                    int i8 = (this.f2911i.l.get(0).f2864g + this.f2911i.f2863f) - (fVar6.f2864g + this.f2910h.f2863f);
                    g gVar3 = this.f2907e;
                    int i9 = gVar3.m;
                    if (i8 < i9) {
                        gVar3.d(i8);
                    } else {
                        gVar3.d(i9);
                    }
                }
                if (this.f2907e.j && this.f2910h.l.size() > 0 && this.f2911i.l.size() > 0) {
                    f fVar7 = this.f2910h.l.get(0);
                    f fVar8 = this.f2911i.l.get(0);
                    int i10 = fVar7.f2864g + this.f2910h.f2863f;
                    int i11 = fVar8.f2864g + this.f2911i.f2863f;
                    float fM = this.f2904b.M();
                    if (fVar7 == fVar8) {
                        i10 = fVar7.f2864g;
                        i11 = fVar8.f2864g;
                        fM = 0.5f;
                    }
                    this.f2910h.d((int) (i10 + 0.5f + (((i11 - i10) - this.f2907e.f2864g) * fM)));
                    this.f2911i.d(this.f2910h.f2864g + this.f2907e.f2864g);
                }
            }
        }
    }

    @Override // b.e.a.m.m.p
    void d() {
        b.e.a.m.e eVarI;
        b.e.a.m.e eVarI2;
        b.e.a.m.e eVar = this.f2904b;
        if (eVar.f2820b) {
            this.f2907e.d(eVar.v());
        }
        if (!this.f2907e.j) {
            this.f2906d = this.f2904b.O();
            if (this.f2904b.U()) {
                this.l = new b.e.a.m.m.a(this);
            }
            b.e.a.m.e.b bVar = this.f2906d;
            if (bVar != b.e.a.m.e.b.MATCH_CONSTRAINT) {
                if (bVar == b.e.a.m.e.b.MATCH_PARENT && (eVarI2 = this.f2904b.I()) != null && eVarI2.O() == b.e.a.m.e.b.FIXED) {
                    int iV = (eVarI2.v() - this.f2904b.P.e()) - this.f2904b.R.e();
                    b(this.f2910h, eVarI2.f2825g.f2910h, this.f2904b.P.e());
                    b(this.f2911i, eVarI2.f2825g.f2911i, -this.f2904b.R.e());
                    this.f2907e.d(iV);
                    return;
                }
                if (this.f2906d == b.e.a.m.e.b.FIXED) {
                    this.f2907e.d(this.f2904b.v());
                }
            }
        } else if (this.f2906d == b.e.a.m.e.b.MATCH_PARENT && (eVarI = this.f2904b.I()) != null && eVarI.O() == b.e.a.m.e.b.FIXED) {
            b(this.f2910h, eVarI.f2825g.f2910h, this.f2904b.P.e());
            b(this.f2911i, eVarI.f2825g.f2911i, -this.f2904b.R.e());
            return;
        }
        g gVar = this.f2907e;
        boolean z = gVar.j;
        if (z) {
            b.e.a.m.e eVar2 = this.f2904b;
            if (eVar2.f2820b) {
                b.e.a.m.d[] dVarArr = eVar2.W;
                if (dVarArr[2].f2806f != null && dVarArr[3].f2806f != null) {
                    if (eVar2.f0()) {
                        this.f2910h.f2863f = this.f2904b.W[2].e();
                        this.f2911i.f2863f = -this.f2904b.W[3].e();
                    } else {
                        f fVarH = h(this.f2904b.W[2]);
                        if (fVarH != null) {
                            b(this.f2910h, fVarH, this.f2904b.W[2].e());
                        }
                        f fVarH2 = h(this.f2904b.W[3]);
                        if (fVarH2 != null) {
                            b(this.f2911i, fVarH2, -this.f2904b.W[3].e());
                        }
                        this.f2910h.f2859b = true;
                        this.f2911i.f2859b = true;
                    }
                    if (this.f2904b.U()) {
                        b(this.k, this.f2910h, this.f2904b.n());
                        return;
                    }
                    return;
                }
                if (dVarArr[2].f2806f != null) {
                    f fVarH3 = h(dVarArr[2]);
                    if (fVarH3 != null) {
                        b(this.f2910h, fVarH3, this.f2904b.W[2].e());
                        b(this.f2911i, this.f2910h, this.f2907e.f2864g);
                        if (this.f2904b.U()) {
                            b(this.k, this.f2910h, this.f2904b.n());
                            return;
                        }
                        return;
                    }
                    return;
                }
                if (dVarArr[3].f2806f != null) {
                    f fVarH4 = h(dVarArr[3]);
                    if (fVarH4 != null) {
                        b(this.f2911i, fVarH4, -this.f2904b.W[3].e());
                        b(this.f2910h, this.f2911i, -this.f2907e.f2864g);
                    }
                    if (this.f2904b.U()) {
                        b(this.k, this.f2910h, this.f2904b.n());
                        return;
                    }
                    return;
                }
                if (dVarArr[4].f2806f != null) {
                    f fVarH5 = h(dVarArr[4]);
                    if (fVarH5 != null) {
                        b(this.k, fVarH5, 0);
                        b(this.f2910h, this.k, -this.f2904b.n());
                        b(this.f2911i, this.f2910h, this.f2907e.f2864g);
                        return;
                    }
                    return;
                }
                if ((eVar2 instanceof b.e.a.m.h) || eVar2.I() == null || this.f2904b.m(b.e.a.m.d.b.CENTER).f2806f != null) {
                    return;
                }
                b(this.f2910h, this.f2904b.I().f2825g.f2910h, this.f2904b.T());
                b(this.f2911i, this.f2910h, this.f2907e.f2864g);
                if (this.f2904b.U()) {
                    b(this.k, this.f2910h, this.f2904b.n());
                    return;
                }
                return;
            }
        }
        if (z || this.f2906d != b.e.a.m.e.b.MATCH_CONSTRAINT) {
            gVar.b(this);
        } else {
            b.e.a.m.e eVar3 = this.f2904b;
            int i2 = eVar3.x;
            if (i2 == 2) {
                b.e.a.m.e eVarI3 = eVar3.I();
                if (eVarI3 != null) {
                    g gVar2 = eVarI3.f2825g.f2907e;
                    this.f2907e.l.add(gVar2);
                    gVar2.k.add(this.f2907e);
                    g gVar3 = this.f2907e;
                    gVar3.f2859b = true;
                    gVar3.k.add(this.f2910h);
                    this.f2907e.k.add(this.f2911i);
                }
            } else if (i2 == 3 && !eVar3.f0()) {
                b.e.a.m.e eVar4 = this.f2904b;
                if (eVar4.w != 3) {
                    g gVar4 = eVar4.f2824f.f2907e;
                    this.f2907e.l.add(gVar4);
                    gVar4.k.add(this.f2907e);
                    g gVar5 = this.f2907e;
                    gVar5.f2859b = true;
                    gVar5.k.add(this.f2910h);
                    this.f2907e.k.add(this.f2911i);
                }
            }
        }
        b.e.a.m.e eVar5 = this.f2904b;
        b.e.a.m.d[] dVarArr2 = eVar5.W;
        if (dVarArr2[2].f2806f != null && dVarArr2[3].f2806f != null) {
            if (eVar5.f0()) {
                this.f2910h.f2863f = this.f2904b.W[2].e();
                this.f2911i.f2863f = -this.f2904b.W[3].e();
            } else {
                f fVarH6 = h(this.f2904b.W[2]);
                f fVarH7 = h(this.f2904b.W[3]);
                if (fVarH6 != null) {
                    fVarH6.b(this);
                }
                if (fVarH7 != null) {
                    fVarH7.b(this);
                }
                this.j = p.b.CENTER;
            }
            if (this.f2904b.U()) {
                c(this.k, this.f2910h, 1, this.l);
            }
        } else if (dVarArr2[2].f2806f != null) {
            f fVarH8 = h(dVarArr2[2]);
            if (fVarH8 != null) {
                b(this.f2910h, fVarH8, this.f2904b.W[2].e());
                c(this.f2911i, this.f2910h, 1, this.f2907e);
                if (this.f2904b.U()) {
                    c(this.k, this.f2910h, 1, this.l);
                }
                b.e.a.m.e.b bVar2 = this.f2906d;
                b.e.a.m.e.b bVar3 = b.e.a.m.e.b.MATCH_CONSTRAINT;
                if (bVar2 == bVar3 && this.f2904b.t() > 0.0f) {
                    l lVar = this.f2904b.f2824f;
                    if (lVar.f2906d == bVar3) {
                        lVar.f2907e.k.add(this.f2907e);
                        this.f2907e.l.add(this.f2904b.f2824f.f2907e);
                        this.f2907e.f2858a = this;
                    }
                }
            }
        } else if (dVarArr2[3].f2806f != null) {
            f fVarH9 = h(dVarArr2[3]);
            if (fVarH9 != null) {
                b(this.f2911i, fVarH9, -this.f2904b.W[3].e());
                c(this.f2910h, this.f2911i, -1, this.f2907e);
                if (this.f2904b.U()) {
                    c(this.k, this.f2910h, 1, this.l);
                }
            }
        } else if (dVarArr2[4].f2806f != null) {
            f fVarH10 = h(dVarArr2[4]);
            if (fVarH10 != null) {
                b(this.k, fVarH10, 0);
                c(this.f2910h, this.k, -1, this.l);
                c(this.f2911i, this.f2910h, 1, this.f2907e);
            }
        } else if (!(eVar5 instanceof b.e.a.m.h) && eVar5.I() != null) {
            b(this.f2910h, this.f2904b.I().f2825g.f2910h, this.f2904b.T());
            c(this.f2911i, this.f2910h, 1, this.f2907e);
            if (this.f2904b.U()) {
                c(this.k, this.f2910h, 1, this.l);
            }
            b.e.a.m.e.b bVar4 = this.f2906d;
            b.e.a.m.e.b bVar5 = b.e.a.m.e.b.MATCH_CONSTRAINT;
            if (bVar4 == bVar5 && this.f2904b.t() > 0.0f) {
                l lVar2 = this.f2904b.f2824f;
                if (lVar2.f2906d == bVar5) {
                    lVar2.f2907e.k.add(this.f2907e);
                    this.f2907e.l.add(this.f2904b.f2824f.f2907e);
                    this.f2907e.f2858a = this;
                }
            }
        }
        if (this.f2907e.l.size() == 0) {
            this.f2907e.f2860c = true;
        }
    }

    @Override // b.e.a.m.m.p
    public void e() {
        f fVar = this.f2910h;
        if (fVar.j) {
            this.f2904b.e1(fVar.f2864g);
        }
    }

    @Override // b.e.a.m.m.p
    void f() {
        this.f2905c = null;
        this.f2910h.c();
        this.f2911i.c();
        this.k.c();
        this.f2907e.c();
        this.f2909g = false;
    }

    @Override // b.e.a.m.m.p
    boolean m() {
        return this.f2906d != b.e.a.m.e.b.MATCH_CONSTRAINT || this.f2904b.x == 0;
    }

    void q() {
        this.f2909g = false;
        this.f2910h.c();
        this.f2910h.j = false;
        this.f2911i.c();
        this.f2911i.j = false;
        this.k.c();
        this.k.j = false;
        this.f2907e.j = false;
    }

    public String toString() {
        return "VerticalRun " + this.f2904b.r();
    }
}
