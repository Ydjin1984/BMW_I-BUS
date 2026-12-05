package b.e.a.m.m;

/* JADX INFO: compiled from: HorizontalWidgetRun.java */
/* JADX INFO: loaded from: classes.dex */
public class l extends p {
    private static int[] k = new int[2];

    /* JADX INFO: compiled from: HorizontalWidgetRun.java */
    static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f2878a;

        static {
            int[] iArr = new int[p.b.values().length];
            f2878a = iArr;
            try {
                iArr[p.b.START.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f2878a[p.b.END.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f2878a[p.b.CENTER.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    public l(b.e.a.m.e eVar) {
        super(eVar);
        this.f2910h.f2862e = f.a.LEFT;
        this.f2911i.f2862e = f.a.RIGHT;
        this.f2908f = 0;
    }

    private void q(int[] iArr, int i2, int i3, int i4, int i5, float f2, int i6) {
        int i7 = i3 - i2;
        int i8 = i5 - i4;
        if (i6 != -1) {
            if (i6 == 0) {
                iArr[0] = (int) ((i8 * f2) + 0.5f);
                iArr[1] = i8;
                return;
            } else {
                if (i6 != 1) {
                    return;
                }
                iArr[0] = i7;
                iArr[1] = (int) ((i7 * f2) + 0.5f);
                return;
            }
        }
        int i9 = (int) ((i8 * f2) + 0.5f);
        int i10 = (int) ((i7 / f2) + 0.5f);
        if (i9 <= i7 && i8 <= i8) {
            iArr[0] = i9;
            iArr[1] = i8;
        } else {
            if (i7 > i7 || i10 > i8) {
                return;
            }
            iArr[0] = i7;
            iArr[1] = i10;
        }
    }

    /* JADX WARN: Code duplicated, block: B:125:0x02e2  */
    /* JADX WARN: Code duplicated, block: B:127:0x02f1  */
    @Override // b.e.a.m.m.p, b.e.a.m.m.d
    public void a(d dVar) {
        int iG;
        int i2;
        int iG2;
        float f2;
        float fT;
        float fT2;
        int i3;
        int i4 = a.f2878a[this.j.ordinal()];
        if (i4 == 1) {
            p(dVar);
        } else if (i4 == 2) {
            o(dVar);
        } else if (i4 == 3) {
            b.e.a.m.e eVar = this.f2904b;
            n(dVar, eVar.O, eVar.Q, 0);
            return;
        }
        if (!this.f2907e.j && this.f2906d == b.e.a.m.e.b.MATCH_CONSTRAINT) {
            b.e.a.m.e eVar2 = this.f2904b;
            int i5 = eVar2.w;
            if (i5 == 2) {
                b.e.a.m.e eVarI = eVar2.I();
                if (eVarI != null) {
                    g gVar = eVarI.f2824f.f2907e;
                    if (gVar.j) {
                        this.f2907e.d((int) ((gVar.f2864g * this.f2904b.B) + 0.5f));
                    }
                }
            } else if (i5 == 3) {
                int i6 = eVar2.x;
                if (i6 == 0 || i6 == 3) {
                    n nVar = eVar2.f2825g;
                    f fVar = nVar.f2910h;
                    f fVar2 = nVar.f2911i;
                    boolean z = eVar2.O.f2806f != null;
                    boolean z2 = eVar2.P.f2806f != null;
                    boolean z3 = eVar2.Q.f2806f != null;
                    boolean z4 = eVar2.R.f2806f != null;
                    int iU = eVar2.u();
                    if (z && z2 && z3 && z4) {
                        float fT3 = this.f2904b.t();
                        if (fVar.j && fVar2.j) {
                            f fVar3 = this.f2910h;
                            if (fVar3.f2860c && this.f2911i.f2860c) {
                                q(k, fVar3.l.get(0).f2864g + this.f2910h.f2863f, this.f2911i.l.get(0).f2864g - this.f2911i.f2863f, fVar.f2864g + fVar.f2863f, fVar2.f2864g - fVar2.f2863f, fT3, iU);
                                this.f2907e.d(k[0]);
                                this.f2904b.f2825g.f2907e.d(k[1]);
                                return;
                            }
                            return;
                        }
                        f fVar4 = this.f2910h;
                        if (fVar4.j) {
                            f fVar5 = this.f2911i;
                            if (fVar5.j) {
                                if (!fVar.f2860c || !fVar2.f2860c) {
                                    return;
                                }
                                q(k, fVar4.f2864g + fVar4.f2863f, fVar5.f2864g - fVar5.f2863f, fVar.l.get(0).f2864g + fVar.f2863f, fVar2.l.get(0).f2864g - fVar2.f2863f, fT3, iU);
                                this.f2907e.d(k[0]);
                                this.f2904b.f2825g.f2907e.d(k[1]);
                            }
                        }
                        f fVar6 = this.f2910h;
                        if (!fVar6.f2860c || !this.f2911i.f2860c || !fVar.f2860c || !fVar2.f2860c) {
                            return;
                        }
                        q(k, fVar6.l.get(0).f2864g + this.f2910h.f2863f, this.f2911i.l.get(0).f2864g - this.f2911i.f2863f, fVar.l.get(0).f2864g + fVar.f2863f, fVar2.l.get(0).f2864g - fVar2.f2863f, fT3, iU);
                        this.f2907e.d(k[0]);
                        this.f2904b.f2825g.f2907e.d(k[1]);
                    } else if (z && z3) {
                        if (!this.f2910h.f2860c || !this.f2911i.f2860c) {
                            return;
                        }
                        float fT4 = this.f2904b.t();
                        int i7 = this.f2910h.l.get(0).f2864g + this.f2910h.f2863f;
                        int i8 = this.f2911i.l.get(0).f2864g - this.f2911i.f2863f;
                        if (iU == -1 || iU == 0) {
                            int iG3 = g(i8 - i7, 0);
                            int i9 = (int) ((iG3 * fT4) + 0.5f);
                            int iG4 = g(i9, 1);
                            if (i9 != iG4) {
                                iG3 = (int) ((iG4 / fT4) + 0.5f);
                            }
                            this.f2907e.d(iG3);
                            this.f2904b.f2825g.f2907e.d(iG4);
                        } else if (iU == 1) {
                            int iG5 = g(i8 - i7, 0);
                            int i10 = (int) ((iG5 / fT4) + 0.5f);
                            int iG6 = g(i10, 1);
                            if (i10 != iG6) {
                                iG5 = (int) ((iG6 * fT4) + 0.5f);
                            }
                            this.f2907e.d(iG5);
                            this.f2904b.f2825g.f2907e.d(iG6);
                        }
                    } else if (z2 && z4) {
                        if (!fVar.f2860c || !fVar2.f2860c) {
                            return;
                        }
                        float fT5 = this.f2904b.t();
                        int i11 = fVar.l.get(0).f2864g + fVar.f2863f;
                        int i12 = fVar2.l.get(0).f2864g - fVar2.f2863f;
                        if (iU == -1) {
                            iG = g(i12 - i11, 1);
                            i2 = (int) ((iG / fT5) + 0.5f);
                            iG2 = g(i2, 0);
                            if (i2 != iG2) {
                                iG = (int) ((iG2 * fT5) + 0.5f);
                            }
                            this.f2907e.d(iG2);
                            this.f2904b.f2825g.f2907e.d(iG);
                        } else if (iU == 0) {
                            int iG7 = g(i12 - i11, 1);
                            int i13 = (int) ((iG7 * fT5) + 0.5f);
                            int iG8 = g(i13, 0);
                            if (i13 != iG8) {
                                iG7 = (int) ((iG8 / fT5) + 0.5f);
                            }
                            this.f2907e.d(iG8);
                            this.f2904b.f2825g.f2907e.d(iG7);
                        } else if (iU == 1) {
                            iG = g(i12 - i11, 1);
                            i2 = (int) ((iG / fT5) + 0.5f);
                            iG2 = g(i2, 0);
                            if (i2 != iG2) {
                                iG = (int) ((iG2 * fT5) + 0.5f);
                            }
                            this.f2907e.d(iG2);
                            this.f2904b.f2825g.f2907e.d(iG);
                        }
                    }
                } else {
                    int iU2 = eVar2.u();
                    if (iU2 != -1) {
                        if (iU2 == 0) {
                            b.e.a.m.e eVar3 = this.f2904b;
                            fT2 = eVar3.f2825g.f2907e.f2864g / eVar3.t();
                            i3 = (int) (fT2 + 0.5f);
                        } else if (iU2 != 1) {
                            i3 = 0;
                        } else {
                            b.e.a.m.e eVar4 = this.f2904b;
                            f2 = eVar4.f2825g.f2907e.f2864g;
                            fT = eVar4.t();
                        }
                        this.f2907e.d(i3);
                    } else {
                        b.e.a.m.e eVar5 = this.f2904b;
                        f2 = eVar5.f2825g.f2907e.f2864g;
                        fT = eVar5.t();
                    }
                    fT2 = f2 * fT;
                    i3 = (int) (fT2 + 0.5f);
                    this.f2907e.d(i3);
                }
            }
        }
        f fVar7 = this.f2910h;
        if (fVar7.f2860c) {
            f fVar8 = this.f2911i;
            if (fVar8.f2860c) {
                if (fVar7.j && fVar8.j && this.f2907e.j) {
                    return;
                }
                if (!this.f2907e.j && this.f2906d == b.e.a.m.e.b.MATCH_CONSTRAINT) {
                    b.e.a.m.e eVar6 = this.f2904b;
                    if (eVar6.w == 0 && !eVar6.d0()) {
                        f fVar9 = this.f2910h.l.get(0);
                        f fVar10 = this.f2911i.l.get(0);
                        int i14 = fVar9.f2864g;
                        f fVar11 = this.f2910h;
                        int i15 = i14 + fVar11.f2863f;
                        int i16 = fVar10.f2864g + this.f2911i.f2863f;
                        fVar11.d(i15);
                        this.f2911i.d(i16);
                        this.f2907e.d(i16 - i15);
                        return;
                    }
                }
                if (!this.f2907e.j && this.f2906d == b.e.a.m.e.b.MATCH_CONSTRAINT && this.f2903a == 1 && this.f2910h.l.size() > 0 && this.f2911i.l.size() > 0) {
                    int iMin = Math.min((this.f2911i.l.get(0).f2864g + this.f2911i.f2863f) - (this.f2910h.l.get(0).f2864g + this.f2910h.f2863f), this.f2907e.m);
                    b.e.a.m.e eVar7 = this.f2904b;
                    int i17 = eVar7.A;
                    int iMax = Math.max(eVar7.z, iMin);
                    if (i17 > 0) {
                        iMax = Math.min(i17, iMax);
                    }
                    this.f2907e.d(iMax);
                }
                if (this.f2907e.j) {
                    f fVar12 = this.f2910h.l.get(0);
                    f fVar13 = this.f2911i.l.get(0);
                    int i18 = fVar12.f2864g + this.f2910h.f2863f;
                    int i19 = fVar13.f2864g + this.f2911i.f2863f;
                    float fW = this.f2904b.w();
                    if (fVar12 == fVar13) {
                        i18 = fVar12.f2864g;
                        i19 = fVar13.f2864g;
                        fW = 0.5f;
                    }
                    this.f2910h.d((int) (i18 + 0.5f + (((i19 - i18) - this.f2907e.f2864g) * fW)));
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
            this.f2907e.d(eVar.R());
        }
        if (this.f2907e.j) {
            b.e.a.m.e.b bVar = this.f2906d;
            b.e.a.m.e.b bVar2 = b.e.a.m.e.b.MATCH_PARENT;
            if (bVar == bVar2 && (eVarI = this.f2904b.I()) != null && (eVarI.y() == b.e.a.m.e.b.FIXED || eVarI.y() == bVar2)) {
                b(this.f2910h, eVarI.f2824f.f2910h, this.f2904b.O.e());
                b(this.f2911i, eVarI.f2824f.f2911i, -this.f2904b.Q.e());
                return;
            }
        } else {
            b.e.a.m.e.b bVarY = this.f2904b.y();
            this.f2906d = bVarY;
            if (bVarY != b.e.a.m.e.b.MATCH_CONSTRAINT) {
                b.e.a.m.e.b bVar3 = b.e.a.m.e.b.MATCH_PARENT;
                if (bVarY == bVar3 && (eVarI2 = this.f2904b.I()) != null && (eVarI2.y() == b.e.a.m.e.b.FIXED || eVarI2.y() == bVar3)) {
                    int iR = (eVarI2.R() - this.f2904b.O.e()) - this.f2904b.Q.e();
                    b(this.f2910h, eVarI2.f2824f.f2910h, this.f2904b.O.e());
                    b(this.f2911i, eVarI2.f2824f.f2911i, -this.f2904b.Q.e());
                    this.f2907e.d(iR);
                    return;
                }
                if (this.f2906d == b.e.a.m.e.b.FIXED) {
                    this.f2907e.d(this.f2904b.R());
                }
            }
        }
        g gVar = this.f2907e;
        if (gVar.j) {
            b.e.a.m.e eVar2 = this.f2904b;
            if (eVar2.f2820b) {
                b.e.a.m.d[] dVarArr = eVar2.W;
                if (dVarArr[0].f2806f != null && dVarArr[1].f2806f != null) {
                    if (eVar2.d0()) {
                        this.f2910h.f2863f = this.f2904b.W[0].e();
                        this.f2911i.f2863f = -this.f2904b.W[1].e();
                        return;
                    }
                    f fVarH = h(this.f2904b.W[0]);
                    if (fVarH != null) {
                        b(this.f2910h, fVarH, this.f2904b.W[0].e());
                    }
                    f fVarH2 = h(this.f2904b.W[1]);
                    if (fVarH2 != null) {
                        b(this.f2911i, fVarH2, -this.f2904b.W[1].e());
                    }
                    this.f2910h.f2859b = true;
                    this.f2911i.f2859b = true;
                    return;
                }
                if (dVarArr[0].f2806f != null) {
                    f fVarH3 = h(dVarArr[0]);
                    if (fVarH3 != null) {
                        b(this.f2910h, fVarH3, this.f2904b.W[0].e());
                        b(this.f2911i, this.f2910h, this.f2907e.f2864g);
                        return;
                    }
                    return;
                }
                if (dVarArr[1].f2806f != null) {
                    f fVarH4 = h(dVarArr[1]);
                    if (fVarH4 != null) {
                        b(this.f2911i, fVarH4, -this.f2904b.W[1].e());
                        b(this.f2910h, this.f2911i, -this.f2907e.f2864g);
                        return;
                    }
                    return;
                }
                if ((eVar2 instanceof b.e.a.m.h) || eVar2.I() == null || this.f2904b.m(b.e.a.m.d.b.CENTER).f2806f != null) {
                    return;
                }
                b(this.f2910h, this.f2904b.I().f2824f.f2910h, this.f2904b.S());
                b(this.f2911i, this.f2910h, this.f2907e.f2864g);
                return;
            }
        }
        if (this.f2906d == b.e.a.m.e.b.MATCH_CONSTRAINT) {
            b.e.a.m.e eVar3 = this.f2904b;
            int i2 = eVar3.w;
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
            } else if (i2 == 3) {
                if (eVar3.x == 3) {
                    this.f2910h.f2858a = this;
                    this.f2911i.f2858a = this;
                    n nVar = eVar3.f2825g;
                    nVar.f2910h.f2858a = this;
                    nVar.f2911i.f2858a = this;
                    gVar.f2858a = this;
                    if (eVar3.f0()) {
                        this.f2907e.l.add(this.f2904b.f2825g.f2907e);
                        this.f2904b.f2825g.f2907e.k.add(this.f2907e);
                        n nVar2 = this.f2904b.f2825g;
                        nVar2.f2907e.f2858a = this;
                        this.f2907e.l.add(nVar2.f2910h);
                        this.f2907e.l.add(this.f2904b.f2825g.f2911i);
                        this.f2904b.f2825g.f2910h.k.add(this.f2907e);
                        this.f2904b.f2825g.f2911i.k.add(this.f2907e);
                    } else if (this.f2904b.d0()) {
                        this.f2904b.f2825g.f2907e.l.add(this.f2907e);
                        this.f2907e.k.add(this.f2904b.f2825g.f2907e);
                    } else {
                        this.f2904b.f2825g.f2907e.l.add(this.f2907e);
                    }
                } else {
                    g gVar4 = eVar3.f2825g.f2907e;
                    gVar.l.add(gVar4);
                    gVar4.k.add(this.f2907e);
                    this.f2904b.f2825g.f2910h.k.add(this.f2907e);
                    this.f2904b.f2825g.f2911i.k.add(this.f2907e);
                    g gVar5 = this.f2907e;
                    gVar5.f2859b = true;
                    gVar5.k.add(this.f2910h);
                    this.f2907e.k.add(this.f2911i);
                    this.f2910h.l.add(this.f2907e);
                    this.f2911i.l.add(this.f2907e);
                }
            }
        }
        b.e.a.m.e eVar4 = this.f2904b;
        b.e.a.m.d[] dVarArr2 = eVar4.W;
        if (dVarArr2[0].f2806f != null && dVarArr2[1].f2806f != null) {
            if (eVar4.d0()) {
                this.f2910h.f2863f = this.f2904b.W[0].e();
                this.f2911i.f2863f = -this.f2904b.W[1].e();
                return;
            }
            f fVarH5 = h(this.f2904b.W[0]);
            f fVarH6 = h(this.f2904b.W[1]);
            if (fVarH5 != null) {
                fVarH5.b(this);
            }
            if (fVarH6 != null) {
                fVarH6.b(this);
            }
            this.j = p.b.CENTER;
            return;
        }
        if (dVarArr2[0].f2806f != null) {
            f fVarH7 = h(dVarArr2[0]);
            if (fVarH7 != null) {
                b(this.f2910h, fVarH7, this.f2904b.W[0].e());
                c(this.f2911i, this.f2910h, 1, this.f2907e);
                return;
            }
            return;
        }
        if (dVarArr2[1].f2806f != null) {
            f fVarH8 = h(dVarArr2[1]);
            if (fVarH8 != null) {
                b(this.f2911i, fVarH8, -this.f2904b.W[1].e());
                c(this.f2910h, this.f2911i, -1, this.f2907e);
                return;
            }
            return;
        }
        if ((eVar4 instanceof b.e.a.m.h) || eVar4.I() == null) {
            return;
        }
        b(this.f2910h, this.f2904b.I().f2824f.f2910h, this.f2904b.S());
        c(this.f2911i, this.f2910h, 1, this.f2907e);
    }

    @Override // b.e.a.m.m.p
    public void e() {
        f fVar = this.f2910h;
        if (fVar.j) {
            this.f2904b.d1(fVar.f2864g);
        }
    }

    @Override // b.e.a.m.m.p
    void f() {
        this.f2905c = null;
        this.f2910h.c();
        this.f2911i.c();
        this.f2907e.c();
        this.f2909g = false;
    }

    @Override // b.e.a.m.m.p
    boolean m() {
        return this.f2906d != b.e.a.m.e.b.MATCH_CONSTRAINT || this.f2904b.w == 0;
    }

    void r() {
        this.f2909g = false;
        this.f2910h.c();
        this.f2910h.j = false;
        this.f2911i.c();
        this.f2911i.j = false;
        this.f2907e.j = false;
    }

    public String toString() {
        return "HorizontalRun " + this.f2904b.r();
    }
}
