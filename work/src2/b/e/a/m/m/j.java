package b.e.a.m.m;

/* JADX INFO: compiled from: GuidelineReference.java */
/* JADX INFO: loaded from: classes.dex */
class j extends p {
    public j(b.e.a.m.e eVar) {
        super(eVar);
        eVar.f2824f.f();
        eVar.f2825g.f();
        this.f2908f = ((b.e.a.m.g) eVar).j1();
    }

    private void q(f fVar) {
        this.f2910h.k.add(fVar);
        fVar.l.add(this.f2910h);
    }

    @Override // b.e.a.m.m.p, b.e.a.m.m.d
    public void a(d dVar) {
        f fVar = this.f2910h;
        if (fVar.f2860c && !fVar.j) {
            this.f2910h.d((int) ((fVar.l.get(0).f2864g * ((b.e.a.m.g) this.f2904b).m1()) + 0.5f));
        }
    }

    @Override // b.e.a.m.m.p
    void d() {
        b.e.a.m.g gVar = (b.e.a.m.g) this.f2904b;
        int iK1 = gVar.k1();
        int iL1 = gVar.l1();
        gVar.m1();
        if (gVar.j1() == 1) {
            if (iK1 != -1) {
                this.f2910h.l.add(this.f2904b.a0.f2824f.f2910h);
                this.f2904b.a0.f2824f.f2910h.k.add(this.f2910h);
                this.f2910h.f2863f = iK1;
            } else if (iL1 != -1) {
                this.f2910h.l.add(this.f2904b.a0.f2824f.f2911i);
                this.f2904b.a0.f2824f.f2911i.k.add(this.f2910h);
                this.f2910h.f2863f = -iL1;
            } else {
                f fVar = this.f2910h;
                fVar.f2859b = true;
                fVar.l.add(this.f2904b.a0.f2824f.f2911i);
                this.f2904b.a0.f2824f.f2911i.k.add(this.f2910h);
            }
            q(this.f2904b.f2824f.f2910h);
            q(this.f2904b.f2824f.f2911i);
            return;
        }
        if (iK1 != -1) {
            this.f2910h.l.add(this.f2904b.a0.f2825g.f2910h);
            this.f2904b.a0.f2825g.f2910h.k.add(this.f2910h);
            this.f2910h.f2863f = iK1;
        } else if (iL1 != -1) {
            this.f2910h.l.add(this.f2904b.a0.f2825g.f2911i);
            this.f2904b.a0.f2825g.f2911i.k.add(this.f2910h);
            this.f2910h.f2863f = -iL1;
        } else {
            f fVar2 = this.f2910h;
            fVar2.f2859b = true;
            fVar2.l.add(this.f2904b.a0.f2825g.f2911i);
            this.f2904b.a0.f2825g.f2911i.k.add(this.f2910h);
        }
        q(this.f2904b.f2825g.f2910h);
        q(this.f2904b.f2825g.f2911i);
    }

    @Override // b.e.a.m.m.p
    public void e() {
        if (((b.e.a.m.g) this.f2904b).j1() == 1) {
            this.f2904b.d1(this.f2910h.f2864g);
        } else {
            this.f2904b.e1(this.f2910h.f2864g);
        }
    }

    @Override // b.e.a.m.m.p
    void f() {
        this.f2910h.c();
    }

    @Override // b.e.a.m.m.p
    boolean m() {
        return false;
    }
}
