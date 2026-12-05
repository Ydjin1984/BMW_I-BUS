package b.e.a.m.m;

import java.util.Iterator;

/* JADX INFO: compiled from: HelperReferences.java */
/* JADX INFO: loaded from: classes.dex */
class k extends p {
    public k(b.e.a.m.e eVar) {
        super(eVar);
    }

    private void q(f fVar) {
        this.f2910h.k.add(fVar);
        fVar.l.add(this.f2910h);
    }

    @Override // b.e.a.m.m.p, b.e.a.m.m.d
    public void a(d dVar) {
        b.e.a.m.a aVar = (b.e.a.m.a) this.f2904b;
        int iM1 = aVar.m1();
        Iterator<f> it = this.f2910h.l.iterator();
        int i2 = 0;
        int i3 = -1;
        while (it.hasNext()) {
            int i4 = it.next().f2864g;
            if (i3 == -1 || i4 < i3) {
                i3 = i4;
            }
            if (i2 < i4) {
                i2 = i4;
            }
        }
        if (iM1 == 0 || iM1 == 2) {
            this.f2910h.d(i3 + aVar.n1());
        } else {
            this.f2910h.d(i2 + aVar.n1());
        }
    }

    @Override // b.e.a.m.m.p
    void d() {
        b.e.a.m.e eVar = this.f2904b;
        if (eVar instanceof b.e.a.m.a) {
            this.f2910h.f2859b = true;
            b.e.a.m.a aVar = (b.e.a.m.a) eVar;
            int iM1 = aVar.m1();
            boolean zL1 = aVar.l1();
            int i2 = 0;
            if (iM1 == 0) {
                this.f2910h.f2862e = f.a.LEFT;
                while (i2 < aVar.K0) {
                    b.e.a.m.e eVar2 = aVar.J0[i2];
                    if (zL1 || eVar2.Q() != 8) {
                        f fVar = eVar2.f2824f.f2910h;
                        fVar.k.add(this.f2910h);
                        this.f2910h.l.add(fVar);
                    }
                    i2++;
                }
                q(this.f2904b.f2824f.f2910h);
                q(this.f2904b.f2824f.f2911i);
                return;
            }
            if (iM1 == 1) {
                this.f2910h.f2862e = f.a.RIGHT;
                while (i2 < aVar.K0) {
                    b.e.a.m.e eVar3 = aVar.J0[i2];
                    if (zL1 || eVar3.Q() != 8) {
                        f fVar2 = eVar3.f2824f.f2911i;
                        fVar2.k.add(this.f2910h);
                        this.f2910h.l.add(fVar2);
                    }
                    i2++;
                }
                q(this.f2904b.f2824f.f2910h);
                q(this.f2904b.f2824f.f2911i);
                return;
            }
            if (iM1 == 2) {
                this.f2910h.f2862e = f.a.TOP;
                while (i2 < aVar.K0) {
                    b.e.a.m.e eVar4 = aVar.J0[i2];
                    if (zL1 || eVar4.Q() != 8) {
                        f fVar3 = eVar4.f2825g.f2910h;
                        fVar3.k.add(this.f2910h);
                        this.f2910h.l.add(fVar3);
                    }
                    i2++;
                }
                q(this.f2904b.f2825g.f2910h);
                q(this.f2904b.f2825g.f2911i);
                return;
            }
            if (iM1 != 3) {
                return;
            }
            this.f2910h.f2862e = f.a.BOTTOM;
            while (i2 < aVar.K0) {
                b.e.a.m.e eVar5 = aVar.J0[i2];
                if (zL1 || eVar5.Q() != 8) {
                    f fVar4 = eVar5.f2825g.f2911i;
                    fVar4.k.add(this.f2910h);
                    this.f2910h.l.add(fVar4);
                }
                i2++;
            }
            q(this.f2904b.f2825g.f2910h);
            q(this.f2904b.f2825g.f2911i);
        }
    }

    @Override // b.e.a.m.m.p
    public void e() {
        b.e.a.m.e eVar = this.f2904b;
        if (eVar instanceof b.e.a.m.a) {
            int iM1 = ((b.e.a.m.a) eVar).m1();
            if (iM1 == 0 || iM1 == 1) {
                this.f2904b.d1(this.f2910h.f2864g);
            } else {
                this.f2904b.e1(this.f2910h.f2864g);
            }
        }
    }

    @Override // b.e.a.m.m.p
    void f() {
        this.f2905c = null;
        this.f2910h.c();
    }

    @Override // b.e.a.m.m.p
    boolean m() {
        return false;
    }
}
