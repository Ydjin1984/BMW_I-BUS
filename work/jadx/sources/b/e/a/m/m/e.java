package b.e.a.m.m;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;

/* JADX INFO: compiled from: DependencyGraph.java */
/* JADX INFO: loaded from: classes.dex */
public class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private b.e.a.m.f f2849a;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private b.e.a.m.f f2852d;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private boolean f2850b = true;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f2851c = true;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private ArrayList<p> f2853e = new ArrayList<>();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private ArrayList<m> f2854f = new ArrayList<>();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private b.InterfaceC0047b f2855g = null;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private b.a f2856h = new b.a();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    ArrayList<m> f2857i = new ArrayList<>();

    public e(b.e.a.m.f fVar) {
        this.f2849a = fVar;
        this.f2852d = fVar;
    }

    private void a(f fVar, int i2, int i3, f fVar2, ArrayList<m> arrayList, m mVar) {
        p pVar = fVar.f2861d;
        if (pVar.f2905c == null) {
            b.e.a.m.f fVar3 = this.f2849a;
            if (pVar == fVar3.f2824f || pVar == fVar3.f2825g) {
                return;
            }
            if (mVar == null) {
                mVar = new m(pVar, i3);
                arrayList.add(mVar);
            }
            pVar.f2905c = mVar;
            mVar.a(pVar);
            for (d dVar : pVar.f2910h.k) {
                if (dVar instanceof f) {
                    a((f) dVar, i2, 0, fVar2, arrayList, mVar);
                }
            }
            for (d dVar2 : pVar.f2911i.k) {
                if (dVar2 instanceof f) {
                    a((f) dVar2, i2, 1, fVar2, arrayList, mVar);
                }
            }
            if (i2 == 1 && (pVar instanceof n)) {
                for (d dVar3 : ((n) pVar).k.k) {
                    if (dVar3 instanceof f) {
                        a((f) dVar3, i2, 2, fVar2, arrayList, mVar);
                    }
                }
            }
            for (f fVar4 : pVar.f2910h.l) {
                if (fVar4 == fVar2) {
                    mVar.f2881c = true;
                }
                a(fVar4, i2, 0, fVar2, arrayList, mVar);
            }
            for (f fVar5 : pVar.f2911i.l) {
                if (fVar5 == fVar2) {
                    mVar.f2881c = true;
                }
                a(fVar5, i2, 1, fVar2, arrayList, mVar);
            }
            if (i2 == 1 && (pVar instanceof n)) {
                Iterator<f> it = ((n) pVar).k.l.iterator();
                while (it.hasNext()) {
                    a(it.next(), i2, 2, fVar2, arrayList, mVar);
                }
            }
        }
    }

    private boolean b(b.e.a.m.f fVar) {
        int iR;
        b.e.a.m.e.b bVar;
        int iV;
        b.e.a.m.e.b bVar2;
        b.e.a.m.e.b bVar3;
        b.e.a.m.e.b bVar4;
        for (b.e.a.m.e eVar : fVar.J0) {
            b.e.a.m.e.b[] bVarArr = eVar.Z;
            b.e.a.m.e.b bVar5 = bVarArr[0];
            b.e.a.m.e.b bVar6 = bVarArr[1];
            if (eVar.Q() == 8) {
                eVar.f2820b = true;
            } else {
                if (eVar.B < 1.0f && bVar5 == b.e.a.m.e.b.MATCH_CONSTRAINT) {
                    eVar.w = 2;
                }
                if (eVar.E < 1.0f && bVar6 == b.e.a.m.e.b.MATCH_CONSTRAINT) {
                    eVar.x = 2;
                }
                if (eVar.t() > 0.0f) {
                    b.e.a.m.e.b bVar7 = b.e.a.m.e.b.MATCH_CONSTRAINT;
                    if (bVar5 == bVar7 && (bVar6 == b.e.a.m.e.b.WRAP_CONTENT || bVar6 == b.e.a.m.e.b.FIXED)) {
                        eVar.w = 3;
                    } else if (bVar6 == bVar7 && (bVar5 == b.e.a.m.e.b.WRAP_CONTENT || bVar5 == b.e.a.m.e.b.FIXED)) {
                        eVar.x = 3;
                    } else if (bVar5 == bVar7 && bVar6 == bVar7) {
                        if (eVar.w == 0) {
                            eVar.w = 3;
                        }
                        if (eVar.x == 0) {
                            eVar.x = 3;
                        }
                    }
                }
                b.e.a.m.e.b bVar8 = b.e.a.m.e.b.MATCH_CONSTRAINT;
                if (bVar5 == bVar8 && eVar.w == 1 && (eVar.O.f2806f == null || eVar.Q.f2806f == null)) {
                    bVar5 = b.e.a.m.e.b.WRAP_CONTENT;
                }
                b.e.a.m.e.b bVar9 = bVar5;
                if (bVar6 == bVar8 && eVar.x == 1 && (eVar.P.f2806f == null || eVar.R.f2806f == null)) {
                    bVar6 = b.e.a.m.e.b.WRAP_CONTENT;
                }
                b.e.a.m.e.b bVar10 = bVar6;
                l lVar = eVar.f2824f;
                lVar.f2906d = bVar9;
                int i2 = eVar.w;
                lVar.f2903a = i2;
                n nVar = eVar.f2825g;
                nVar.f2906d = bVar10;
                int i3 = eVar.x;
                nVar.f2903a = i3;
                b.e.a.m.e.b bVar11 = b.e.a.m.e.b.MATCH_PARENT;
                if ((bVar9 == bVar11 || bVar9 == b.e.a.m.e.b.FIXED || bVar9 == b.e.a.m.e.b.WRAP_CONTENT) && (bVar10 == bVar11 || bVar10 == b.e.a.m.e.b.FIXED || bVar10 == b.e.a.m.e.b.WRAP_CONTENT)) {
                    int iR2 = eVar.R();
                    if (bVar9 == bVar11) {
                        iR = (fVar.R() - eVar.O.f2807g) - eVar.Q.f2807g;
                        bVar = b.e.a.m.e.b.FIXED;
                    } else {
                        iR = iR2;
                        bVar = bVar9;
                    }
                    int iV2 = eVar.v();
                    if (bVar10 == bVar11) {
                        iV = (fVar.v() - eVar.P.f2807g) - eVar.R.f2807g;
                        bVar2 = b.e.a.m.e.b.FIXED;
                    } else {
                        iV = iV2;
                        bVar2 = bVar10;
                    }
                    l(eVar, bVar, iR, bVar2, iV);
                    eVar.f2824f.f2907e.d(eVar.R());
                    eVar.f2825g.f2907e.d(eVar.v());
                    eVar.f2820b = true;
                } else {
                    if (bVar9 == bVar8 && (bVar10 == (bVar4 = b.e.a.m.e.b.WRAP_CONTENT) || bVar10 == b.e.a.m.e.b.FIXED)) {
                        if (i2 == 3) {
                            if (bVar10 == bVar4) {
                                l(eVar, bVar4, 0, bVar4, 0);
                            }
                            int iV3 = eVar.v();
                            int i4 = (int) ((iV3 * eVar.d0) + 0.5f);
                            b.e.a.m.e.b bVar12 = b.e.a.m.e.b.FIXED;
                            l(eVar, bVar12, i4, bVar12, iV3);
                            eVar.f2824f.f2907e.d(eVar.R());
                            eVar.f2825g.f2907e.d(eVar.v());
                            eVar.f2820b = true;
                        } else if (i2 == 1) {
                            l(eVar, bVar4, 0, bVar10, 0);
                            eVar.f2824f.f2907e.m = eVar.R();
                        } else if (i2 == 2) {
                            b.e.a.m.e.b[] bVarArr2 = fVar.Z;
                            b.e.a.m.e.b bVar13 = bVarArr2[0];
                            b.e.a.m.e.b bVar14 = b.e.a.m.e.b.FIXED;
                            if (bVar13 == bVar14 || bVarArr2[0] == bVar11) {
                                l(eVar, bVar14, (int) ((eVar.B * fVar.R()) + 0.5f), bVar10, eVar.v());
                                eVar.f2824f.f2907e.d(eVar.R());
                                eVar.f2825g.f2907e.d(eVar.v());
                                eVar.f2820b = true;
                            }
                        } else {
                            b.e.a.m.d[] dVarArr = eVar.W;
                            if (dVarArr[0].f2806f == null || dVarArr[1].f2806f == null) {
                                l(eVar, bVar4, 0, bVar10, 0);
                                eVar.f2824f.f2907e.d(eVar.R());
                                eVar.f2825g.f2907e.d(eVar.v());
                                eVar.f2820b = true;
                            }
                        }
                    }
                    if (bVar10 == bVar8 && (bVar9 == (bVar3 = b.e.a.m.e.b.WRAP_CONTENT) || bVar9 == b.e.a.m.e.b.FIXED)) {
                        if (i3 == 3) {
                            if (bVar9 == bVar3) {
                                l(eVar, bVar3, 0, bVar3, 0);
                            }
                            int iR3 = eVar.R();
                            float f2 = eVar.d0;
                            if (eVar.u() == -1) {
                                f2 = 1.0f / f2;
                            }
                            b.e.a.m.e.b bVar15 = b.e.a.m.e.b.FIXED;
                            l(eVar, bVar15, iR3, bVar15, (int) ((iR3 * f2) + 0.5f));
                            eVar.f2824f.f2907e.d(eVar.R());
                            eVar.f2825g.f2907e.d(eVar.v());
                            eVar.f2820b = true;
                        } else if (i3 == 1) {
                            l(eVar, bVar9, 0, bVar3, 0);
                            eVar.f2825g.f2907e.m = eVar.v();
                        } else if (i3 == 2) {
                            b.e.a.m.e.b[] bVarArr3 = fVar.Z;
                            b.e.a.m.e.b bVar16 = bVarArr3[1];
                            b.e.a.m.e.b bVar17 = b.e.a.m.e.b.FIXED;
                            if (bVar16 == bVar17 || bVarArr3[1] == bVar11) {
                                l(eVar, bVar9, eVar.R(), bVar17, (int) ((eVar.E * fVar.v()) + 0.5f));
                                eVar.f2824f.f2907e.d(eVar.R());
                                eVar.f2825g.f2907e.d(eVar.v());
                                eVar.f2820b = true;
                            }
                        } else {
                            b.e.a.m.d[] dVarArr2 = eVar.W;
                            if (dVarArr2[2].f2806f == null || dVarArr2[3].f2806f == null) {
                                l(eVar, bVar3, 0, bVar10, 0);
                                eVar.f2824f.f2907e.d(eVar.R());
                                eVar.f2825g.f2907e.d(eVar.v());
                                eVar.f2820b = true;
                            }
                        }
                    }
                    if (bVar9 == bVar8 && bVar10 == bVar8) {
                        if (i2 == 1 || i3 == 1) {
                            b.e.a.m.e.b bVar18 = b.e.a.m.e.b.WRAP_CONTENT;
                            l(eVar, bVar18, 0, bVar18, 0);
                            eVar.f2824f.f2907e.m = eVar.R();
                            eVar.f2825g.f2907e.m = eVar.v();
                        } else if (i3 == 2 && i2 == 2) {
                            b.e.a.m.e.b[] bVarArr4 = fVar.Z;
                            b.e.a.m.e.b bVar19 = bVarArr4[0];
                            b.e.a.m.e.b bVar20 = b.e.a.m.e.b.FIXED;
                            if (bVar19 == bVar20 && bVarArr4[1] == bVar20) {
                                l(eVar, bVar20, (int) ((eVar.B * fVar.R()) + 0.5f), bVar20, (int) ((eVar.E * fVar.v()) + 0.5f));
                                eVar.f2824f.f2907e.d(eVar.R());
                                eVar.f2825g.f2907e.d(eVar.v());
                                eVar.f2820b = true;
                            }
                        }
                    }
                }
            }
        }
        return false;
    }

    private int e(b.e.a.m.f fVar, int i2) {
        int size = this.f2857i.size();
        long jMax = 0;
        for (int i3 = 0; i3 < size; i3++) {
            jMax = Math.max(jMax, this.f2857i.get(i3).b(fVar, i2));
        }
        return (int) jMax;
    }

    private void i(p pVar, int i2, ArrayList<m> arrayList) {
        for (d dVar : pVar.f2910h.k) {
            if (dVar instanceof f) {
                a((f) dVar, i2, 0, pVar.f2911i, arrayList, null);
            } else if (dVar instanceof p) {
                a(((p) dVar).f2910h, i2, 0, pVar.f2911i, arrayList, null);
            }
        }
        for (d dVar2 : pVar.f2911i.k) {
            if (dVar2 instanceof f) {
                a((f) dVar2, i2, 1, pVar.f2910h, arrayList, null);
            } else if (dVar2 instanceof p) {
                a(((p) dVar2).f2911i, i2, 1, pVar.f2910h, arrayList, null);
            }
        }
        if (i2 == 1) {
            for (d dVar3 : ((n) pVar).k.k) {
                if (dVar3 instanceof f) {
                    a((f) dVar3, i2, 2, null, arrayList, null);
                }
            }
        }
    }

    private void l(b.e.a.m.e eVar, b.e.a.m.e.b bVar, int i2, b.e.a.m.e.b bVar2, int i3) {
        b.a aVar = this.f2856h;
        aVar.f2843d = bVar;
        aVar.f2844e = bVar2;
        aVar.f2845f = i2;
        aVar.f2846g = i3;
        this.f2855g.b(eVar, aVar);
        eVar.b1(this.f2856h.f2847h);
        eVar.C0(this.f2856h.f2848i);
        eVar.B0(this.f2856h.k);
        eVar.r0(this.f2856h.j);
    }

    public void c() {
        d(this.f2853e);
        this.f2857i.clear();
        m.f2879a = 0;
        i(this.f2849a.f2824f, 0, this.f2857i);
        i(this.f2849a.f2825g, 1, this.f2857i);
        this.f2850b = false;
    }

    public void d(ArrayList<p> arrayList) {
        arrayList.clear();
        this.f2852d.f2824f.f();
        this.f2852d.f2825g.f();
        arrayList.add(this.f2852d.f2824f);
        arrayList.add(this.f2852d.f2825g);
        HashSet hashSet = null;
        for (b.e.a.m.e eVar : this.f2852d.J0) {
            if (eVar instanceof b.e.a.m.g) {
                arrayList.add(new j(eVar));
            } else {
                if (eVar.d0()) {
                    if (eVar.f2822d == null) {
                        eVar.f2822d = new c(eVar, 0);
                    }
                    if (hashSet == null) {
                        hashSet = new HashSet();
                    }
                    hashSet.add(eVar.f2822d);
                } else {
                    arrayList.add(eVar.f2824f);
                }
                if (eVar.f0()) {
                    if (eVar.f2823e == null) {
                        eVar.f2823e = new c(eVar, 1);
                    }
                    if (hashSet == null) {
                        hashSet = new HashSet();
                    }
                    hashSet.add(eVar.f2823e);
                } else {
                    arrayList.add(eVar.f2825g);
                }
                if (eVar instanceof b.e.a.m.i) {
                    arrayList.add(new k(eVar));
                }
            }
        }
        if (hashSet != null) {
            arrayList.addAll(hashSet);
        }
        Iterator<p> it = arrayList.iterator();
        while (it.hasNext()) {
            it.next().f();
        }
        for (p pVar : arrayList) {
            if (pVar.f2904b != this.f2852d) {
                pVar.d();
            }
        }
    }

    public boolean f(boolean z) {
        boolean z2;
        boolean z3 = true;
        boolean z4 = z & true;
        if (this.f2850b || this.f2851c) {
            for (b.e.a.m.e eVar : this.f2849a.J0) {
                eVar.l();
                eVar.f2820b = false;
                eVar.f2824f.r();
                eVar.f2825g.q();
            }
            this.f2849a.l();
            b.e.a.m.f fVar = this.f2849a;
            fVar.f2820b = false;
            fVar.f2824f.r();
            this.f2849a.f2825g.q();
            this.f2851c = false;
        }
        if (b(this.f2852d)) {
            return false;
        }
        this.f2849a.d1(0);
        this.f2849a.e1(0);
        b.e.a.m.e.b bVarS = this.f2849a.s(0);
        b.e.a.m.e.b bVarS2 = this.f2849a.s(1);
        if (this.f2850b) {
            c();
        }
        int iS = this.f2849a.S();
        int iT = this.f2849a.T();
        this.f2849a.f2824f.f2910h.d(iS);
        this.f2849a.f2825g.f2910h.d(iT);
        m();
        b.e.a.m.e.b bVar = b.e.a.m.e.b.WRAP_CONTENT;
        if (bVarS == bVar || bVarS2 == bVar) {
            if (z4) {
                Iterator<p> it = this.f2853e.iterator();
                while (it.hasNext()) {
                    if (!it.next().m()) {
                        z4 = false;
                        break;
                    }
                }
            }
            if (z4 && bVarS == b.e.a.m.e.b.WRAP_CONTENT) {
                this.f2849a.G0(b.e.a.m.e.b.FIXED);
                b.e.a.m.f fVar2 = this.f2849a;
                fVar2.b1(e(fVar2, 0));
                b.e.a.m.f fVar3 = this.f2849a;
                fVar3.f2824f.f2907e.d(fVar3.R());
            }
            if (z4 && bVarS2 == b.e.a.m.e.b.WRAP_CONTENT) {
                this.f2849a.X0(b.e.a.m.e.b.FIXED);
                b.e.a.m.f fVar4 = this.f2849a;
                fVar4.C0(e(fVar4, 1));
                b.e.a.m.f fVar5 = this.f2849a;
                fVar5.f2825g.f2907e.d(fVar5.v());
            }
        }
        b.e.a.m.f fVar6 = this.f2849a;
        b.e.a.m.e.b[] bVarArr = fVar6.Z;
        b.e.a.m.e.b bVar2 = bVarArr[0];
        b.e.a.m.e.b bVar3 = b.e.a.m.e.b.FIXED;
        if (bVar2 == bVar3 || bVarArr[0] == b.e.a.m.e.b.MATCH_PARENT) {
            int iR = fVar6.R() + iS;
            this.f2849a.f2824f.f2911i.d(iR);
            this.f2849a.f2824f.f2907e.d(iR - iS);
            m();
            b.e.a.m.f fVar7 = this.f2849a;
            b.e.a.m.e.b[] bVarArr2 = fVar7.Z;
            if (bVarArr2[1] == bVar3 || bVarArr2[1] == b.e.a.m.e.b.MATCH_PARENT) {
                int iV = fVar7.v() + iT;
                this.f2849a.f2825g.f2911i.d(iV);
                this.f2849a.f2825g.f2907e.d(iV - iT);
            }
            m();
            z2 = true;
        } else {
            z2 = false;
        }
        for (p pVar : this.f2853e) {
            if (pVar.f2904b != this.f2849a || pVar.f2909g) {
                pVar.e();
            }
        }
        for (p pVar2 : this.f2853e) {
            if (z2 || pVar2.f2904b != this.f2849a) {
                if (!pVar2.f2910h.j || ((!pVar2.f2911i.j && !(pVar2 instanceof j)) || (!pVar2.f2907e.j && !(pVar2 instanceof c) && !(pVar2 instanceof j)))) {
                    z3 = false;
                    break;
                }
            }
        }
        this.f2849a.G0(bVarS);
        this.f2849a.X0(bVarS2);
        return z3;
    }

    public boolean g(boolean z) {
        if (this.f2850b) {
            for (b.e.a.m.e eVar : this.f2849a.J0) {
                eVar.l();
                eVar.f2820b = false;
                l lVar = eVar.f2824f;
                lVar.f2907e.j = false;
                lVar.f2909g = false;
                lVar.r();
                n nVar = eVar.f2825g;
                nVar.f2907e.j = false;
                nVar.f2909g = false;
                nVar.q();
            }
            this.f2849a.l();
            b.e.a.m.f fVar = this.f2849a;
            fVar.f2820b = false;
            l lVar2 = fVar.f2824f;
            lVar2.f2907e.j = false;
            lVar2.f2909g = false;
            lVar2.r();
            n nVar2 = this.f2849a.f2825g;
            nVar2.f2907e.j = false;
            nVar2.f2909g = false;
            nVar2.q();
            c();
        }
        if (b(this.f2852d)) {
            return false;
        }
        this.f2849a.d1(0);
        this.f2849a.e1(0);
        this.f2849a.f2824f.f2910h.d(0);
        this.f2849a.f2825g.f2910h.d(0);
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:35:0x00c5  */
    public boolean h(boolean z, int i2) {
        boolean z2;
        b.e.a.m.e.b bVar;
        boolean z3 = true;
        boolean z4 = z & true;
        b.e.a.m.e.b bVarS = this.f2849a.s(0);
        b.e.a.m.e.b bVarS2 = this.f2849a.s(1);
        int iS = this.f2849a.S();
        int iT = this.f2849a.T();
        if (z4 && (bVarS == (bVar = b.e.a.m.e.b.WRAP_CONTENT) || bVarS2 == bVar)) {
            for (p pVar : this.f2853e) {
                if (pVar.f2908f == i2 && !pVar.m()) {
                    z4 = false;
                    break;
                }
            }
            if (i2 == 0) {
                if (z4 && bVarS == b.e.a.m.e.b.WRAP_CONTENT) {
                    this.f2849a.G0(b.e.a.m.e.b.FIXED);
                    b.e.a.m.f fVar = this.f2849a;
                    fVar.b1(e(fVar, 0));
                    b.e.a.m.f fVar2 = this.f2849a;
                    fVar2.f2824f.f2907e.d(fVar2.R());
                }
            } else if (z4 && bVarS2 == b.e.a.m.e.b.WRAP_CONTENT) {
                this.f2849a.X0(b.e.a.m.e.b.FIXED);
                b.e.a.m.f fVar3 = this.f2849a;
                fVar3.C0(e(fVar3, 1));
                b.e.a.m.f fVar4 = this.f2849a;
                fVar4.f2825g.f2907e.d(fVar4.v());
            }
        }
        if (i2 == 0) {
            b.e.a.m.f fVar5 = this.f2849a;
            b.e.a.m.e.b[] bVarArr = fVar5.Z;
            if (bVarArr[0] == b.e.a.m.e.b.FIXED || bVarArr[0] == b.e.a.m.e.b.MATCH_PARENT) {
                int iR = fVar5.R() + iS;
                this.f2849a.f2824f.f2911i.d(iR);
                this.f2849a.f2824f.f2907e.d(iR - iS);
                z2 = true;
            } else {
                z2 = false;
            }
        } else {
            b.e.a.m.f fVar6 = this.f2849a;
            b.e.a.m.e.b[] bVarArr2 = fVar6.Z;
            if (bVarArr2[1] == b.e.a.m.e.b.FIXED || bVarArr2[1] == b.e.a.m.e.b.MATCH_PARENT) {
                int iV = fVar6.v() + iT;
                this.f2849a.f2825g.f2911i.d(iV);
                this.f2849a.f2825g.f2907e.d(iV - iT);
                z2 = true;
            } else {
                z2 = false;
            }
        }
        m();
        for (p pVar2 : this.f2853e) {
            if (pVar2.f2908f == i2 && (pVar2.f2904b != this.f2849a || pVar2.f2909g)) {
                pVar2.e();
            }
        }
        for (p pVar3 : this.f2853e) {
            if (pVar3.f2908f == i2 && (z2 || pVar3.f2904b != this.f2849a)) {
                if (!pVar3.f2910h.j || !pVar3.f2911i.j || (!(pVar3 instanceof c) && !pVar3.f2907e.j)) {
                    z3 = false;
                    break;
                }
            }
        }
        this.f2849a.G0(bVarS);
        this.f2849a.X0(bVarS2);
        return z3;
    }

    public void j() {
        this.f2850b = true;
    }

    public void k() {
        this.f2851c = true;
    }

    public void m() {
        g gVar;
        for (b.e.a.m.e eVar : this.f2849a.J0) {
            if (!eVar.f2820b) {
                b.e.a.m.e.b[] bVarArr = eVar.Z;
                boolean z = false;
                b.e.a.m.e.b bVar = bVarArr[0];
                b.e.a.m.e.b bVar2 = bVarArr[1];
                int i2 = eVar.w;
                int i3 = eVar.x;
                b.e.a.m.e.b bVar3 = b.e.a.m.e.b.WRAP_CONTENT;
                boolean z2 = bVar == bVar3 || (bVar == b.e.a.m.e.b.MATCH_CONSTRAINT && i2 == 1);
                if (bVar2 == bVar3 || (bVar2 == b.e.a.m.e.b.MATCH_CONSTRAINT && i3 == 1)) {
                    z = true;
                }
                g gVar2 = eVar.f2824f.f2907e;
                boolean z3 = gVar2.j;
                g gVar3 = eVar.f2825g.f2907e;
                boolean z4 = gVar3.j;
                if (z3 && z4) {
                    b.e.a.m.e.b bVar4 = b.e.a.m.e.b.FIXED;
                    l(eVar, bVar4, gVar2.f2864g, bVar4, gVar3.f2864g);
                    eVar.f2820b = true;
                } else if (z3 && z) {
                    l(eVar, b.e.a.m.e.b.FIXED, gVar2.f2864g, bVar3, gVar3.f2864g);
                    if (bVar2 == b.e.a.m.e.b.MATCH_CONSTRAINT) {
                        eVar.f2825g.f2907e.m = eVar.v();
                    } else {
                        eVar.f2825g.f2907e.d(eVar.v());
                        eVar.f2820b = true;
                    }
                } else if (z4 && z2) {
                    l(eVar, bVar3, gVar2.f2864g, b.e.a.m.e.b.FIXED, gVar3.f2864g);
                    if (bVar == b.e.a.m.e.b.MATCH_CONSTRAINT) {
                        eVar.f2824f.f2907e.m = eVar.R();
                    } else {
                        eVar.f2824f.f2907e.d(eVar.R());
                        eVar.f2820b = true;
                    }
                }
                if (eVar.f2820b && (gVar = eVar.f2825g.l) != null) {
                    gVar.d(eVar.n());
                }
            }
        }
    }

    public void n(b.InterfaceC0047b interfaceC0047b) {
        this.f2855g = interfaceC0047b;
    }
}
