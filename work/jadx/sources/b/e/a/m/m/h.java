package b.e.a.m.m;

import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: compiled from: Direct.java */
/* JADX INFO: loaded from: classes.dex */
public class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static b.a f2875a = new b.a();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static int f2876b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static int f2877c = 0;

    private static boolean a(int i2, b.e.a.m.e eVar) {
        b.e.a.m.e.b bVar;
        b.e.a.m.e.b bVar2;
        b.e.a.m.e.b bVarY = eVar.y();
        b.e.a.m.e.b bVarO = eVar.O();
        b.e.a.m.f fVar = eVar.I() != null ? (b.e.a.m.f) eVar.I() : null;
        if (fVar != null) {
            fVar.y();
            b.e.a.m.e.b bVar3 = b.e.a.m.e.b.FIXED;
        }
        if (fVar != null) {
            fVar.O();
            b.e.a.m.e.b bVar4 = b.e.a.m.e.b.FIXED;
        }
        b.e.a.m.e.b bVar5 = b.e.a.m.e.b.FIXED;
        boolean z = bVarY == bVar5 || eVar.i0() || bVarY == b.e.a.m.e.b.WRAP_CONTENT || (bVarY == (bVar2 = b.e.a.m.e.b.MATCH_CONSTRAINT) && eVar.w == 0 && eVar.d0 == 0.0f && eVar.V(0)) || (bVarY == bVar2 && eVar.w == 1 && eVar.Y(0, eVar.R()));
        boolean z2 = bVarO == bVar5 || eVar.j0() || bVarO == b.e.a.m.e.b.WRAP_CONTENT || (bVarO == (bVar = b.e.a.m.e.b.MATCH_CONSTRAINT) && eVar.x == 0 && eVar.d0 == 0.0f && eVar.V(1)) || (bVarY == bVar && eVar.x == 1 && eVar.Y(1, eVar.v()));
        if (eVar.d0 <= 0.0f || !(z || z2)) {
            return z && z2;
        }
        return true;
    }

    private static void b(int i2, b.e.a.m.e eVar, b.InterfaceC0047b interfaceC0047b, boolean z) {
        b.e.a.m.d dVar;
        b.e.a.m.d dVar2;
        b.e.a.m.d dVar3;
        b.e.a.m.d dVar4;
        b.e.a.m.d dVar5;
        if (eVar.b0()) {
            return;
        }
        f2876b++;
        if (!(eVar instanceof b.e.a.m.f) && eVar.h0()) {
            int i3 = i2 + 1;
            if (a(i3, eVar)) {
                b.e.a.m.f.I1(i3, eVar, interfaceC0047b, new b.a(), b.a.f2840a);
            }
        }
        b.e.a.m.d dVarM = eVar.m(b.e.a.m.d.b.LEFT);
        b.e.a.m.d dVarM2 = eVar.m(b.e.a.m.d.b.RIGHT);
        int iD = dVarM.d();
        int iD2 = dVarM2.d();
        if (dVarM.c() != null && dVarM.m()) {
            Iterator<b.e.a.m.d> it = dVarM.c().iterator();
            while (it.hasNext()) {
                b.e.a.m.d next = it.next();
                b.e.a.m.e eVar2 = next.f2804d;
                int i4 = i2 + 1;
                boolean zA = a(i4, eVar2);
                if (eVar2.h0() && zA) {
                    b.e.a.m.f.I1(i4, eVar2, interfaceC0047b, new b.a(), b.a.f2840a);
                }
                b.e.a.m.e.b bVarY = eVar2.y();
                b.e.a.m.e.b bVar = b.e.a.m.e.b.MATCH_CONSTRAINT;
                if (bVarY != bVar || zA) {
                    if (!eVar2.h0()) {
                        b.e.a.m.d dVar6 = eVar2.O;
                        if (next == dVar6 && eVar2.Q.f2806f == null) {
                            int iE = dVar6.e() + iD;
                            eVar2.w0(iE, eVar2.R() + iE);
                            b(i4, eVar2, interfaceC0047b, z);
                        } else {
                            b.e.a.m.d dVar7 = eVar2.Q;
                            if (next == dVar7 && dVar6.f2806f == null) {
                                int iE2 = iD - dVar7.e();
                                eVar2.w0(iE2 - eVar2.R(), iE2);
                                b(i4, eVar2, interfaceC0047b, z);
                            } else if (next == dVar6 && (dVar3 = dVar7.f2806f) != null && dVar3.m() && !eVar2.d0()) {
                                d(i4, interfaceC0047b, eVar2, z);
                            }
                        }
                    }
                } else if (eVar2.y() == bVar && eVar2.A >= 0 && eVar2.z >= 0 && (eVar2.Q() == 8 || (eVar2.w == 0 && eVar2.t() == 0.0f))) {
                    if (!eVar2.d0() && !eVar2.g0()) {
                        if (((next == eVar2.O && (dVar5 = eVar2.Q.f2806f) != null && dVar5.m()) || (next == eVar2.Q && (dVar4 = eVar2.O.f2806f) != null && dVar4.m())) && !eVar2.d0()) {
                            e(i4, eVar, interfaceC0047b, eVar2, z);
                        }
                    }
                }
            }
        }
        if (eVar instanceof b.e.a.m.g) {
            return;
        }
        if (dVarM2.c() != null && dVarM2.m()) {
            Iterator<b.e.a.m.d> it2 = dVarM2.c().iterator();
            while (it2.hasNext()) {
                b.e.a.m.d next2 = it2.next();
                b.e.a.m.e eVar3 = next2.f2804d;
                int i5 = i2 + 1;
                boolean zA2 = a(i5, eVar3);
                if (eVar3.h0() && zA2) {
                    b.e.a.m.f.I1(i5, eVar3, interfaceC0047b, new b.a(), b.a.f2840a);
                }
                boolean z2 = (next2 == eVar3.O && (dVar2 = eVar3.Q.f2806f) != null && dVar2.m()) || (next2 == eVar3.Q && (dVar = eVar3.O.f2806f) != null && dVar.m());
                b.e.a.m.e.b bVarY2 = eVar3.y();
                b.e.a.m.e.b bVar2 = b.e.a.m.e.b.MATCH_CONSTRAINT;
                if (bVarY2 != bVar2 || zA2) {
                    if (!eVar3.h0()) {
                        b.e.a.m.d dVar8 = eVar3.O;
                        if (next2 == dVar8 && eVar3.Q.f2806f == null) {
                            int iE3 = dVar8.e() + iD2;
                            eVar3.w0(iE3, eVar3.R() + iE3);
                            b(i5, eVar3, interfaceC0047b, z);
                        } else {
                            b.e.a.m.d dVar9 = eVar3.Q;
                            if (next2 == dVar9 && dVar8.f2806f == null) {
                                int iE4 = iD2 - dVar9.e();
                                eVar3.w0(iE4 - eVar3.R(), iE4);
                                b(i5, eVar3, interfaceC0047b, z);
                            } else if (z2 && !eVar3.d0()) {
                                d(i5, interfaceC0047b, eVar3, z);
                            }
                        }
                    }
                } else if (eVar3.y() == bVar2 && eVar3.A >= 0 && eVar3.z >= 0 && (eVar3.Q() == 8 || (eVar3.w == 0 && eVar3.t() == 0.0f))) {
                    if (!eVar3.d0() && !eVar3.g0() && z2 && !eVar3.d0()) {
                        e(i5, eVar, interfaceC0047b, eVar3, z);
                    }
                }
            }
        }
        eVar.l0();
    }

    private static void c(int i2, b.e.a.m.a aVar, b.InterfaceC0047b interfaceC0047b, int i3, boolean z) {
        if (aVar.k1()) {
            if (i3 == 0) {
                b(i2 + 1, aVar, interfaceC0047b, z);
            } else {
                i(i2 + 1, aVar, interfaceC0047b);
            }
        }
    }

    private static void d(int i2, b.InterfaceC0047b interfaceC0047b, b.e.a.m.e eVar, boolean z) {
        float fW = eVar.w();
        int iD = eVar.O.f2806f.d();
        int iD2 = eVar.Q.f2806f.d();
        int iE = eVar.O.e() + iD;
        int iE2 = iD2 - eVar.Q.e();
        if (iD == iD2) {
            fW = 0.5f;
        } else {
            iD = iE;
            iD2 = iE2;
        }
        int iR = eVar.R();
        int i3 = (iD2 - iD) - iR;
        if (iD > iD2) {
            i3 = (iD - iD2) - iR;
        }
        int i4 = ((int) (i3 > 0 ? (fW * i3) + 0.5f : fW * i3)) + iD;
        int i5 = i4 + iR;
        if (iD > iD2) {
            i5 = i4 - iR;
        }
        eVar.w0(i4, i5);
        b(i2 + 1, eVar, interfaceC0047b, z);
    }

    private static void e(int i2, b.e.a.m.e eVar, b.InterfaceC0047b interfaceC0047b, b.e.a.m.e eVar2, boolean z) {
        float fW = eVar2.w();
        int iD = eVar2.O.f2806f.d() + eVar2.O.e();
        int iD2 = eVar2.Q.f2806f.d() - eVar2.Q.e();
        if (iD2 >= iD) {
            int iR = eVar2.R();
            if (eVar2.Q() != 8) {
                int i3 = eVar2.w;
                if (i3 == 2) {
                    iR = (int) (eVar2.w() * 0.5f * (eVar instanceof b.e.a.m.f ? eVar.R() : eVar.I().R()));
                } else if (i3 == 0) {
                    iR = iD2 - iD;
                }
                iR = Math.max(eVar2.z, iR);
                int i4 = eVar2.A;
                if (i4 > 0) {
                    iR = Math.min(i4, iR);
                }
            }
            int i5 = iD + ((int) ((fW * ((iD2 - iD) - iR)) + 0.5f));
            eVar2.w0(i5, iR + i5);
            b(i2 + 1, eVar2, interfaceC0047b, z);
        }
    }

    private static void f(int i2, b.InterfaceC0047b interfaceC0047b, b.e.a.m.e eVar) {
        float fM = eVar.M();
        int iD = eVar.P.f2806f.d();
        int iD2 = eVar.R.f2806f.d();
        int iE = eVar.P.e() + iD;
        int iE2 = iD2 - eVar.R.e();
        if (iD == iD2) {
            fM = 0.5f;
        } else {
            iD = iE;
            iD2 = iE2;
        }
        int iV = eVar.v();
        int i3 = (iD2 - iD) - iV;
        if (iD > iD2) {
            i3 = (iD - iD2) - iV;
        }
        int i4 = (int) (i3 > 0 ? (fM * i3) + 0.5f : fM * i3);
        int i5 = iD + i4;
        int i6 = i5 + iV;
        if (iD > iD2) {
            i5 = iD - i4;
            i6 = i5 - iV;
        }
        eVar.z0(i5, i6);
        i(i2 + 1, eVar, interfaceC0047b);
    }

    private static void g(int i2, b.e.a.m.e eVar, b.InterfaceC0047b interfaceC0047b, b.e.a.m.e eVar2) {
        float fM = eVar2.M();
        int iD = eVar2.P.f2806f.d() + eVar2.P.e();
        int iD2 = eVar2.R.f2806f.d() - eVar2.R.e();
        if (iD2 >= iD) {
            int iV = eVar2.v();
            if (eVar2.Q() != 8) {
                int i3 = eVar2.x;
                if (i3 == 2) {
                    iV = (int) (fM * 0.5f * (eVar instanceof b.e.a.m.f ? eVar.v() : eVar.I().v()));
                } else if (i3 == 0) {
                    iV = iD2 - iD;
                }
                iV = Math.max(eVar2.C, iV);
                int i4 = eVar2.D;
                if (i4 > 0) {
                    iV = Math.min(i4, iV);
                }
            }
            int i5 = iD + ((int) ((fM * ((iD2 - iD) - iV)) + 0.5f));
            eVar2.z0(i5, iV + i5);
            i(i2 + 1, eVar2, interfaceC0047b);
        }
    }

    public static void h(b.e.a.m.f fVar, b.InterfaceC0047b interfaceC0047b) {
        b.e.a.m.e.b bVarY = fVar.y();
        b.e.a.m.e.b bVarO = fVar.O();
        f2876b = 0;
        f2877c = 0;
        fVar.p0();
        ArrayList<b.e.a.m.e> arrayListI1 = fVar.i1();
        int size = arrayListI1.size();
        for (int i2 = 0; i2 < size; i2++) {
            arrayListI1.get(i2).p0();
        }
        boolean zF1 = fVar.F1();
        if (bVarY == b.e.a.m.e.b.FIXED) {
            fVar.w0(0, fVar.R());
        } else {
            fVar.x0(0);
        }
        boolean z = false;
        boolean z2 = false;
        for (int i3 = 0; i3 < size; i3++) {
            b.e.a.m.e eVar = arrayListI1.get(i3);
            if (eVar instanceof b.e.a.m.g) {
                b.e.a.m.g gVar = (b.e.a.m.g) eVar;
                if (gVar.j1() == 1) {
                    if (gVar.k1() != -1) {
                        gVar.n1(gVar.k1());
                    } else if (gVar.l1() != -1 && fVar.i0()) {
                        gVar.n1(fVar.R() - gVar.l1());
                    } else if (fVar.i0()) {
                        gVar.n1((int) ((gVar.m1() * fVar.R()) + 0.5f));
                    }
                    z = true;
                }
            } else if ((eVar instanceof b.e.a.m.a) && ((b.e.a.m.a) eVar).o1() == 0) {
                z2 = true;
            }
        }
        if (z) {
            for (int i4 = 0; i4 < size; i4++) {
                b.e.a.m.e eVar2 = arrayListI1.get(i4);
                if (eVar2 instanceof b.e.a.m.g) {
                    b.e.a.m.g gVar2 = (b.e.a.m.g) eVar2;
                    if (gVar2.j1() == 1) {
                        b(0, gVar2, interfaceC0047b, zF1);
                    }
                }
            }
        }
        b(0, fVar, interfaceC0047b, zF1);
        if (z2) {
            for (int i5 = 0; i5 < size; i5++) {
                b.e.a.m.e eVar3 = arrayListI1.get(i5);
                if (eVar3 instanceof b.e.a.m.a) {
                    b.e.a.m.a aVar = (b.e.a.m.a) eVar3;
                    if (aVar.o1() == 0) {
                        c(0, aVar, interfaceC0047b, 0, zF1);
                    }
                }
            }
        }
        if (bVarO == b.e.a.m.e.b.FIXED) {
            fVar.z0(0, fVar.v());
        } else {
            fVar.y0(0);
        }
        boolean z3 = false;
        boolean z4 = false;
        for (int i6 = 0; i6 < size; i6++) {
            b.e.a.m.e eVar4 = arrayListI1.get(i6);
            if (eVar4 instanceof b.e.a.m.g) {
                b.e.a.m.g gVar3 = (b.e.a.m.g) eVar4;
                if (gVar3.j1() == 0) {
                    if (gVar3.k1() != -1) {
                        gVar3.n1(gVar3.k1());
                    } else if (gVar3.l1() != -1 && fVar.j0()) {
                        gVar3.n1(fVar.v() - gVar3.l1());
                    } else if (fVar.j0()) {
                        gVar3.n1((int) ((gVar3.m1() * fVar.v()) + 0.5f));
                    }
                    z3 = true;
                }
            } else if ((eVar4 instanceof b.e.a.m.a) && ((b.e.a.m.a) eVar4).o1() == 1) {
                z4 = true;
            }
        }
        if (z3) {
            for (int i7 = 0; i7 < size; i7++) {
                b.e.a.m.e eVar5 = arrayListI1.get(i7);
                if (eVar5 instanceof b.e.a.m.g) {
                    b.e.a.m.g gVar4 = (b.e.a.m.g) eVar5;
                    if (gVar4.j1() == 0) {
                        i(1, gVar4, interfaceC0047b);
                    }
                }
            }
        }
        i(0, fVar, interfaceC0047b);
        if (z4) {
            for (int i8 = 0; i8 < size; i8++) {
                b.e.a.m.e eVar6 = arrayListI1.get(i8);
                if (eVar6 instanceof b.e.a.m.a) {
                    b.e.a.m.a aVar2 = (b.e.a.m.a) eVar6;
                    if (aVar2.o1() == 1) {
                        c(0, aVar2, interfaceC0047b, 1, zF1);
                    }
                }
            }
        }
        for (int i9 = 0; i9 < size; i9++) {
            b.e.a.m.e eVar7 = arrayListI1.get(i9);
            if (eVar7.h0() && a(0, eVar7)) {
                b.e.a.m.f.I1(0, eVar7, interfaceC0047b, f2875a, b.a.f2840a);
                if (!(eVar7 instanceof b.e.a.m.g)) {
                    b(0, eVar7, interfaceC0047b, zF1);
                    i(0, eVar7, interfaceC0047b);
                } else if (((b.e.a.m.g) eVar7).j1() == 0) {
                    i(0, eVar7, interfaceC0047b);
                } else {
                    b(0, eVar7, interfaceC0047b, zF1);
                }
            }
        }
    }

    private static void i(int i2, b.e.a.m.e eVar, b.InterfaceC0047b interfaceC0047b) {
        b.e.a.m.d dVar;
        b.e.a.m.d dVar2;
        b.e.a.m.d dVar3;
        b.e.a.m.d dVar4;
        b.e.a.m.d dVar5;
        if (eVar.k0()) {
            return;
        }
        f2877c++;
        if (!(eVar instanceof b.e.a.m.f) && eVar.h0()) {
            int i3 = i2 + 1;
            if (a(i3, eVar)) {
                b.e.a.m.f.I1(i3, eVar, interfaceC0047b, new b.a(), b.a.f2840a);
            }
        }
        b.e.a.m.d dVarM = eVar.m(b.e.a.m.d.b.TOP);
        b.e.a.m.d dVarM2 = eVar.m(b.e.a.m.d.b.BOTTOM);
        int iD = dVarM.d();
        int iD2 = dVarM2.d();
        if (dVarM.c() != null && dVarM.m()) {
            Iterator<b.e.a.m.d> it = dVarM.c().iterator();
            while (it.hasNext()) {
                b.e.a.m.d next = it.next();
                b.e.a.m.e eVar2 = next.f2804d;
                int i4 = i2 + 1;
                boolean zA = a(i4, eVar2);
                if (eVar2.h0() && zA) {
                    b.e.a.m.f.I1(i4, eVar2, interfaceC0047b, new b.a(), b.a.f2840a);
                }
                b.e.a.m.e.b bVarO = eVar2.O();
                b.e.a.m.e.b bVar = b.e.a.m.e.b.MATCH_CONSTRAINT;
                if (bVarO != bVar || zA) {
                    if (!eVar2.h0()) {
                        b.e.a.m.d dVar6 = eVar2.P;
                        if (next == dVar6 && eVar2.R.f2806f == null) {
                            int iE = dVar6.e() + iD;
                            eVar2.z0(iE, eVar2.v() + iE);
                            i(i4, eVar2, interfaceC0047b);
                        } else {
                            b.e.a.m.d dVar7 = eVar2.R;
                            if (next == dVar7 && dVar7.f2806f == null) {
                                int iE2 = iD - dVar7.e();
                                eVar2.z0(iE2 - eVar2.v(), iE2);
                                i(i4, eVar2, interfaceC0047b);
                            } else if (next == dVar6 && (dVar3 = dVar7.f2806f) != null && dVar3.m()) {
                                f(i4, interfaceC0047b, eVar2);
                            }
                        }
                    }
                } else if (eVar2.O() == bVar && eVar2.D >= 0 && eVar2.C >= 0 && (eVar2.Q() == 8 || (eVar2.x == 0 && eVar2.t() == 0.0f))) {
                    if (!eVar2.f0() && !eVar2.g0()) {
                        if (((next == eVar2.P && (dVar5 = eVar2.R.f2806f) != null && dVar5.m()) || (next == eVar2.R && (dVar4 = eVar2.P.f2806f) != null && dVar4.m())) && !eVar2.f0()) {
                            g(i4, eVar, interfaceC0047b, eVar2);
                        }
                    }
                }
            }
        }
        if (eVar instanceof b.e.a.m.g) {
            return;
        }
        if (dVarM2.c() != null && dVarM2.m()) {
            Iterator<b.e.a.m.d> it2 = dVarM2.c().iterator();
            while (it2.hasNext()) {
                b.e.a.m.d next2 = it2.next();
                b.e.a.m.e eVar3 = next2.f2804d;
                int i5 = i2 + 1;
                boolean zA2 = a(i5, eVar3);
                if (eVar3.h0() && zA2) {
                    b.e.a.m.f.I1(i5, eVar3, interfaceC0047b, new b.a(), b.a.f2840a);
                }
                boolean z = (next2 == eVar3.P && (dVar2 = eVar3.R.f2806f) != null && dVar2.m()) || (next2 == eVar3.R && (dVar = eVar3.P.f2806f) != null && dVar.m());
                b.e.a.m.e.b bVarO2 = eVar3.O();
                b.e.a.m.e.b bVar2 = b.e.a.m.e.b.MATCH_CONSTRAINT;
                if (bVarO2 != bVar2 || zA2) {
                    if (!eVar3.h0()) {
                        b.e.a.m.d dVar8 = eVar3.P;
                        if (next2 == dVar8 && eVar3.R.f2806f == null) {
                            int iE3 = dVar8.e() + iD2;
                            eVar3.z0(iE3, eVar3.v() + iE3);
                            i(i5, eVar3, interfaceC0047b);
                        } else {
                            b.e.a.m.d dVar9 = eVar3.R;
                            if (next2 == dVar9 && dVar8.f2806f == null) {
                                int iE4 = iD2 - dVar9.e();
                                eVar3.z0(iE4 - eVar3.v(), iE4);
                                i(i5, eVar3, interfaceC0047b);
                            } else if (z && !eVar3.f0()) {
                                f(i5, interfaceC0047b, eVar3);
                            }
                        }
                    }
                } else if (eVar3.O() == bVar2 && eVar3.D >= 0 && eVar3.C >= 0 && (eVar3.Q() == 8 || (eVar3.x == 0 && eVar3.t() == 0.0f))) {
                    if (!eVar3.f0() && !eVar3.g0() && z && !eVar3.f0()) {
                        g(i5, eVar, interfaceC0047b, eVar3);
                    }
                }
            }
        }
        b.e.a.m.d dVarM3 = eVar.m(b.e.a.m.d.b.BASELINE);
        if (dVarM3.c() != null && dVarM3.m()) {
            int iD3 = dVarM3.d();
            for (b.e.a.m.d dVar10 : dVarM3.c()) {
                b.e.a.m.e eVar4 = dVar10.f2804d;
                int i6 = i2 + 1;
                boolean zA3 = a(i6, eVar4);
                if (eVar4.h0() && zA3) {
                    b.e.a.m.f.I1(i6, eVar4, interfaceC0047b, new b.a(), b.a.f2840a);
                }
                if (eVar4.O() != b.e.a.m.e.b.MATCH_CONSTRAINT || zA3) {
                    if (!eVar4.h0() && dVar10 == eVar4.S) {
                        eVar4.v0(dVar10.e() + iD3);
                        i(i6, eVar4, interfaceC0047b);
                    }
                }
            }
        }
        eVar.m0();
    }
}
