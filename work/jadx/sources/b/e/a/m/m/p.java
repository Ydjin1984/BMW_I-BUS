package b.e.a.m.m;

/* JADX INFO: compiled from: WidgetRun.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class p implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f2903a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    b.e.a.m.e f2904b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    m f2905c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected b.e.a.m.e.b f2906d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    g f2907e = new g(this);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f2908f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    boolean f2909g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public f f2910h = new f(this);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public f f2911i = new f(this);
    protected b j = b.NONE;

    /* JADX INFO: compiled from: WidgetRun.java */
    static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f2912a;

        static {
            int[] iArr = new int[b.e.a.m.d.b.values().length];
            f2912a = iArr;
            try {
                iArr[b.e.a.m.d.b.LEFT.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f2912a[b.e.a.m.d.b.RIGHT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f2912a[b.e.a.m.d.b.TOP.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f2912a[b.e.a.m.d.b.BASELINE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f2912a[b.e.a.m.d.b.BOTTOM.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
        }
    }

    /* JADX INFO: compiled from: WidgetRun.java */
    enum b {
        NONE,
        START,
        END,
        CENTER
    }

    public p(b.e.a.m.e eVar) {
        this.f2904b = eVar;
    }

    private void l(int i2, int i3) {
        int i4 = this.f2903a;
        if (i4 == 0) {
            this.f2907e.d(g(i3, i2));
            return;
        }
        if (i4 == 1) {
            this.f2907e.d(Math.min(g(this.f2907e.m, i2), i3));
            return;
        }
        if (i4 == 2) {
            b.e.a.m.e eVarI = this.f2904b.I();
            if (eVarI != null) {
                g gVar = (i2 == 0 ? eVarI.f2824f : eVarI.f2825g).f2907e;
                if (gVar.j) {
                    b.e.a.m.e eVar = this.f2904b;
                    this.f2907e.d(g((int) ((gVar.f2864g * (i2 == 0 ? eVar.B : eVar.E)) + 0.5f), i2));
                    return;
                }
                return;
            }
            return;
        }
        if (i4 != 3) {
            return;
        }
        b.e.a.m.e eVar2 = this.f2904b;
        p pVar = eVar2.f2824f;
        b.e.a.m.e.b bVar = pVar.f2906d;
        b.e.a.m.e.b bVar2 = b.e.a.m.e.b.MATCH_CONSTRAINT;
        if (bVar == bVar2 && pVar.f2903a == 3) {
            n nVar = eVar2.f2825g;
            if (nVar.f2906d == bVar2 && nVar.f2903a == 3) {
                return;
            }
        }
        if (i2 == 0) {
            pVar = eVar2.f2825g;
        }
        if (pVar.f2907e.j) {
            float fT = eVar2.t();
            this.f2907e.d(i2 == 1 ? (int) ((pVar.f2907e.f2864g / fT) + 0.5f) : (int) ((fT * pVar.f2907e.f2864g) + 0.5f));
        }
    }

    @Override // b.e.a.m.m.d
    public void a(d dVar) {
    }

    protected final void b(f fVar, f fVar2, int i2) {
        fVar.l.add(fVar2);
        fVar.f2863f = i2;
        fVar2.k.add(fVar);
    }

    protected final void c(f fVar, f fVar2, int i2, g gVar) {
        fVar.l.add(fVar2);
        fVar.l.add(this.f2907e);
        fVar.f2865h = i2;
        fVar.f2866i = gVar;
        fVar2.k.add(fVar);
        gVar.k.add(fVar);
    }

    abstract void d();

    abstract void e();

    abstract void f();

    protected final int g(int i2, int i3) {
        int iMax;
        if (i3 == 0) {
            b.e.a.m.e eVar = this.f2904b;
            int i4 = eVar.A;
            iMax = Math.max(eVar.z, i2);
            if (i4 > 0) {
                iMax = Math.min(i4, i2);
            }
            if (iMax == i2) {
                return i2;
            }
        } else {
            b.e.a.m.e eVar2 = this.f2904b;
            int i5 = eVar2.D;
            iMax = Math.max(eVar2.C, i2);
            if (i5 > 0) {
                iMax = Math.min(i5, i2);
            }
            if (iMax == i2) {
                return i2;
            }
        }
        return iMax;
    }

    protected final f h(b.e.a.m.d dVar) {
        b.e.a.m.d dVar2 = dVar.f2806f;
        if (dVar2 == null) {
            return null;
        }
        b.e.a.m.e eVar = dVar2.f2804d;
        int i2 = a.f2912a[dVar2.f2805e.ordinal()];
        if (i2 == 1) {
            return eVar.f2824f.f2910h;
        }
        if (i2 == 2) {
            return eVar.f2824f.f2911i;
        }
        if (i2 == 3) {
            return eVar.f2825g.f2910h;
        }
        if (i2 == 4) {
            return eVar.f2825g.k;
        }
        if (i2 != 5) {
            return null;
        }
        return eVar.f2825g.f2911i;
    }

    protected final f i(b.e.a.m.d dVar, int i2) {
        b.e.a.m.d dVar2 = dVar.f2806f;
        if (dVar2 == null) {
            return null;
        }
        b.e.a.m.e eVar = dVar2.f2804d;
        p pVar = i2 == 0 ? eVar.f2824f : eVar.f2825g;
        int i3 = a.f2912a[dVar2.f2805e.ordinal()];
        if (i3 != 1) {
            if (i3 != 2) {
                if (i3 != 3) {
                    if (i3 != 5) {
                        return null;
                    }
                }
            }
            return pVar.f2911i;
        }
        return pVar.f2910h;
    }

    public long j() {
        g gVar = this.f2907e;
        if (gVar.j) {
            return gVar.f2864g;
        }
        return 0L;
    }

    public boolean k() {
        return this.f2909g;
    }

    abstract boolean m();

    protected void n(d dVar, b.e.a.m.d dVar2, b.e.a.m.d dVar3, int i2) {
        f fVarH = h(dVar2);
        f fVarH2 = h(dVar3);
        if (fVarH.j && fVarH2.j) {
            int iE = fVarH.f2864g + dVar2.e();
            int iE2 = fVarH2.f2864g - dVar3.e();
            int i3 = iE2 - iE;
            if (!this.f2907e.j && this.f2906d == b.e.a.m.e.b.MATCH_CONSTRAINT) {
                l(i2, i3);
            }
            g gVar = this.f2907e;
            if (gVar.j) {
                if (gVar.f2864g == i3) {
                    this.f2910h.d(iE);
                    this.f2911i.d(iE2);
                    return;
                }
                b.e.a.m.e eVar = this.f2904b;
                float fW = i2 == 0 ? eVar.w() : eVar.M();
                if (fVarH == fVarH2) {
                    iE = fVarH.f2864g;
                    iE2 = fVarH2.f2864g;
                    fW = 0.5f;
                }
                this.f2910h.d((int) (iE + 0.5f + (((iE2 - iE) - this.f2907e.f2864g) * fW)));
                this.f2911i.d(this.f2910h.f2864g + this.f2907e.f2864g);
            }
        }
    }

    protected void o(d dVar) {
    }

    protected void p(d dVar) {
    }
}
