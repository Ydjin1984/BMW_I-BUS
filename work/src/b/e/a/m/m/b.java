package b.e.a.m.m;

import java.util.ArrayList;

/* JADX INFO: compiled from: BasicMeasure.java */
/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final ArrayList<b.e.a.m.e> f2837a = new ArrayList<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private a f2838b = new a();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private b.e.a.m.f f2839c;

    /* JADX INFO: compiled from: BasicMeasure.java */
    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static int f2840a = 0;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static int f2841b = 1;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static int f2842c = 2;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public b.e.a.m.e.b f2843d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public b.e.a.m.e.b f2844e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f2845f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f2846g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f2847h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f2848i;
        public int j;
        public boolean k;
        public boolean l;
        public int m;
    }

    /* JADX INFO: renamed from: b.e.a.m.m.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: BasicMeasure.java */
    public interface InterfaceC0047b {
        void a();

        void b(b.e.a.m.e eVar, a aVar);
    }

    public b(b.e.a.m.f fVar) {
        this.f2839c = fVar;
    }

    private boolean a(InterfaceC0047b interfaceC0047b, b.e.a.m.e eVar, int i2) {
        this.f2838b.f2843d = eVar.y();
        this.f2838b.f2844e = eVar.O();
        this.f2838b.f2845f = eVar.R();
        this.f2838b.f2846g = eVar.v();
        a aVar = this.f2838b;
        aVar.l = false;
        aVar.m = i2;
        b.e.a.m.e.b bVar = aVar.f2843d;
        b.e.a.m.e.b bVar2 = b.e.a.m.e.b.MATCH_CONSTRAINT;
        boolean z = bVar == bVar2;
        boolean z2 = aVar.f2844e == bVar2;
        boolean z3 = z && eVar.d0 > 0.0f;
        boolean z4 = z2 && eVar.d0 > 0.0f;
        if (z3 && eVar.y[0] == 4) {
            aVar.f2843d = b.e.a.m.e.b.FIXED;
        }
        if (z4 && eVar.y[1] == 4) {
            aVar.f2844e = b.e.a.m.e.b.FIXED;
        }
        interfaceC0047b.b(eVar, aVar);
        eVar.b1(this.f2838b.f2847h);
        eVar.C0(this.f2838b.f2848i);
        eVar.B0(this.f2838b.k);
        eVar.r0(this.f2838b.j);
        a aVar2 = this.f2838b;
        aVar2.m = a.f2840a;
        return aVar2.l;
    }

    /* JADX WARN: Code duplicated, block: B:56:0x0097 A[PHI: r10
  0x0097: PHI (r10v2 boolean) = (r10v1 boolean), (r10v1 boolean), (r10v1 boolean), (r10v4 boolean), (r10v4 boolean) binds: [B:32:0x0061, B:34:0x0067, B:36:0x006b, B:54:0x0094, B:52:0x008d] A[DONT_GENERATE, DONT_INLINE]] */
    private void b(b.e.a.m.f fVar) {
        boolean z;
        l lVar;
        n nVar;
        int size = fVar.J0.size();
        boolean zJ1 = fVar.J1(64);
        InterfaceC0047b interfaceC0047bZ1 = fVar.z1();
        for (int i2 = 0; i2 < size; i2++) {
            b.e.a.m.e eVar = fVar.J0.get(i2);
            if (!(eVar instanceof b.e.a.m.g) && !(eVar instanceof b.e.a.m.a) && !eVar.g0() && (!zJ1 || (lVar = eVar.f2824f) == null || (nVar = eVar.f2825g) == null || !lVar.f2907e.j || !nVar.f2907e.j)) {
                b.e.a.m.e.b bVarS = eVar.s(0);
                b.e.a.m.e.b bVarS2 = eVar.s(1);
                b.e.a.m.e.b bVar = b.e.a.m.e.b.MATCH_CONSTRAINT;
                boolean z2 = bVarS == bVar && eVar.w != 1 && bVarS2 == bVar && eVar.x != 1;
                if (!z2 && fVar.J1(1) && !(eVar instanceof b.e.a.m.k)) {
                    if (bVarS == bVar && eVar.w == 0 && bVarS2 != bVar && !eVar.d0()) {
                        z2 = true;
                    }
                    if (bVarS2 == bVar && eVar.x == 0 && bVarS != bVar && !eVar.d0()) {
                        z2 = true;
                    }
                    z = (!(bVarS == bVar || bVarS2 == bVar) || eVar.d0 <= 0.0f) ? z2 : true;
                }
                if (z) {
                    continue;
                } else {
                    a(interfaceC0047bZ1, eVar, a.f2840a);
                    if (fVar.P0 != null) {
                        throw null;
                    }
                }
            }
        }
        interfaceC0047bZ1.a();
    }

    private void c(b.e.a.m.f fVar, String str, int i2, int i3, int i4) {
        int iG = fVar.G();
        int iF = fVar.F();
        fVar.R0(0);
        fVar.Q0(0);
        fVar.b1(i3);
        fVar.C0(i4);
        fVar.R0(iG);
        fVar.Q0(iF);
        this.f2839c.N1(i2);
        this.f2839c.j1();
    }

    public long d(b.e.a.m.f fVar, int i2, int i3, int i4, int i5, int i6, int i7, int i8, int i9, int i10) {
        boolean zY1;
        int i11;
        int i12;
        boolean z;
        int i13;
        boolean z2;
        b bVar = this;
        InterfaceC0047b interfaceC0047bZ1 = fVar.z1();
        int size = fVar.J0.size();
        int iR = fVar.R();
        int iV = fVar.v();
        boolean zB = b.e.a.m.j.b(i2, 128);
        boolean z3 = zB || b.e.a.m.j.b(i2, 64);
        if (z3) {
            for (int i14 = 0; i14 < size; i14++) {
                b.e.a.m.e eVar = fVar.J0.get(i14);
                b.e.a.m.e.b bVarY = eVar.y();
                b.e.a.m.e.b bVar2 = b.e.a.m.e.b.MATCH_CONSTRAINT;
                boolean z4 = (bVarY == bVar2) && (eVar.O() == bVar2) && eVar.t() > 0.0f;
                if ((eVar.d0() && z4) || ((eVar.f0() && z4) || (eVar instanceof b.e.a.m.k) || eVar.d0() || eVar.f0())) {
                    z3 = false;
                    break;
                }
            }
        }
        if (z3 && b.e.a.d.f2722g != null) {
            throw null;
        }
        boolean z5 = z3 & ((i5 == 1073741824 && i7 == 1073741824) || zB);
        if (z5) {
            int iMin = Math.min(fVar.E(), i6);
            int iMin2 = Math.min(fVar.D(), i8);
            if (i5 == 1073741824 && fVar.R() != iMin) {
                fVar.b1(iMin);
                fVar.C1();
            }
            if (i7 == 1073741824 && fVar.v() != iMin2) {
                fVar.C0(iMin2);
                fVar.C1();
            }
            if (i5 == 1073741824 && i7 == 1073741824) {
                zY1 = fVar.w1(zB);
                i11 = 2;
            } else {
                boolean zX1 = fVar.x1(zB);
                if (i5 == 1073741824) {
                    zX1 &= fVar.y1(zB, 0);
                    i11 = 1;
                } else {
                    i11 = 0;
                }
                if (i7 == 1073741824) {
                    zY1 = fVar.y1(zB, 1) & zX1;
                    i11++;
                } else {
                    zY1 = zX1;
                }
            }
            if (zY1) {
                fVar.g1(i5 == 1073741824, i7 == 1073741824);
            }
        } else {
            zY1 = false;
            i11 = 0;
        }
        if (zY1 && i11 == 2) {
            return 0L;
        }
        int iA1 = fVar.A1();
        if (size > 0) {
            b(fVar);
        }
        e(fVar);
        int size2 = bVar.f2837a.size();
        if (size > 0) {
            c(fVar, "First pass", 0, iR, iV);
        }
        if (size2 > 0) {
            b.e.a.m.e.b bVarY2 = fVar.y();
            b.e.a.m.e.b bVar3 = b.e.a.m.e.b.WRAP_CONTENT;
            boolean z6 = bVarY2 == bVar3;
            boolean z7 = fVar.O() == bVar3;
            int iMax = Math.max(fVar.R(), bVar.f2839c.G());
            int iMax2 = Math.max(fVar.v(), bVar.f2839c.F());
            int i15 = 0;
            boolean zM1 = false;
            while (i15 < size2) {
                b.e.a.m.e eVar2 = bVar.f2837a.get(i15);
                if (eVar2 instanceof b.e.a.m.k) {
                    int iR2 = eVar2.R();
                    int iV2 = eVar2.v();
                    boolean zA = bVar.a(interfaceC0047bZ1, eVar2, a.f2841b) | zM1;
                    if (fVar.P0 != null) {
                        throw null;
                    }
                    int iR3 = eVar2.R();
                    int iV3 = eVar2.v();
                    if (iR3 != iR2) {
                        eVar2.b1(iR3);
                        if (z6 && eVar2.K() > iMax) {
                            iMax = Math.max(iMax, eVar2.K() + eVar2.m(b.e.a.m.d.b.RIGHT).e());
                        }
                        z2 = true;
                    } else {
                        z2 = zA;
                    }
                    if (iV3 != iV2) {
                        eVar2.C0(iV3);
                        if (z7 && eVar2.p() > iMax2) {
                            iMax2 = Math.max(iMax2, eVar2.p() + eVar2.m(b.e.a.m.d.b.BOTTOM).e());
                        }
                        z2 = true;
                    }
                    zM1 = z2 | ((b.e.a.m.k) eVar2).m1();
                }
                i15++;
                iA1 = iA1;
                iV = iV;
            }
            int i16 = iA1;
            int i17 = iV;
            int i18 = 0;
            int i19 = 2;
            while (i18 < i19) {
                int i20 = 0;
                while (i20 < size2) {
                    b.e.a.m.e eVar3 = bVar.f2837a.get(i20);
                    if (((eVar3 instanceof b.e.a.m.h) && !(eVar3 instanceof b.e.a.m.k)) || (eVar3 instanceof b.e.a.m.g) || eVar3.Q() == 8 || ((z5 && eVar3.f2824f.f2907e.j && eVar3.f2825g.f2907e.j) || (eVar3 instanceof b.e.a.m.k))) {
                        z = z5;
                        i13 = size2;
                    } else {
                        int iR4 = eVar3.R();
                        int iV4 = eVar3.v();
                        z = z5;
                        int iN = eVar3.n();
                        int i21 = a.f2841b;
                        i13 = size2;
                        if (i18 == 1) {
                            i21 = a.f2842c;
                        }
                        boolean zA2 = bVar.a(interfaceC0047bZ1, eVar3, i21) | zM1;
                        if (fVar.P0 != null) {
                            throw null;
                        }
                        int iR5 = eVar3.R();
                        int iV5 = eVar3.v();
                        if (iR5 != iR4) {
                            eVar3.b1(iR5);
                            if (z6 && eVar3.K() > iMax) {
                                iMax = Math.max(iMax, eVar3.K() + eVar3.m(b.e.a.m.d.b.RIGHT).e());
                            }
                            zA2 = true;
                        }
                        if (iV5 != iV4) {
                            eVar3.C0(iV5);
                            if (z7 && eVar3.p() > iMax2) {
                                iMax2 = Math.max(iMax2, eVar3.p() + eVar3.m(b.e.a.m.d.b.BOTTOM).e());
                            }
                            zA2 = true;
                        }
                        zM1 = (!eVar3.U() || iN == eVar3.n()) ? zA2 : true;
                    }
                    i20++;
                    bVar = this;
                    z5 = z;
                    size2 = i13;
                }
                boolean z8 = z5;
                int i22 = size2;
                if (!zM1) {
                    break;
                }
                i18++;
                c(fVar, "intermediate pass", i18, iR, i17);
                bVar = this;
                z5 = z8;
                size2 = i22;
                i19 = 2;
                zM1 = false;
            }
            i12 = i16;
        } else {
            i12 = iA1;
        }
        fVar.M1(i12);
        return 0L;
    }

    public void e(b.e.a.m.f fVar) {
        this.f2837a.clear();
        int size = fVar.J0.size();
        for (int i2 = 0; i2 < size; i2++) {
            b.e.a.m.e eVar = fVar.J0.get(i2);
            b.e.a.m.e.b bVarY = eVar.y();
            b.e.a.m.e.b bVar = b.e.a.m.e.b.MATCH_CONSTRAINT;
            if (bVarY == bVar || eVar.O() == bVar) {
                this.f2837a.add(eVar);
            }
        }
        fVar.C1();
    }
}
