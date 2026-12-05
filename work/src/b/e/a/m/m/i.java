package b.e.a.m.m;

import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: compiled from: Grouping.java */
/* JADX INFO: loaded from: classes.dex */
public class i {
    public static o a(b.e.a.m.e eVar, int i2, ArrayList<o> arrayList, o oVar) {
        int iJ1;
        int i3 = i2 == 0 ? eVar.H0 : eVar.I0;
        if (i3 != -1 && (oVar == null || i3 != oVar.f2890c)) {
            for (int i4 = 0; i4 < arrayList.size(); i4++) {
                o oVar2 = arrayList.get(i4);
                if (oVar2.c() == i3) {
                    if (oVar != null) {
                        oVar.g(i2, oVar2);
                        arrayList.remove(oVar);
                    }
                    oVar = oVar2;
                    break;
                }
            }
        } else if (i3 != -1) {
            return oVar;
        }
        if (oVar == null) {
            if ((eVar instanceof b.e.a.m.i) && (iJ1 = ((b.e.a.m.i) eVar).j1(i2)) != -1) {
                for (int i5 = 0; i5 < arrayList.size(); i5++) {
                    o oVar3 = arrayList.get(i5);
                    if (oVar3.c() == iJ1) {
                        oVar = oVar3;
                        break;
                    }
                }
            }
            if (oVar == null) {
                oVar = new o(i2);
            }
            arrayList.add(oVar);
        }
        if (oVar.a(eVar)) {
            if (eVar instanceof b.e.a.m.g) {
                b.e.a.m.g gVar = (b.e.a.m.g) eVar;
                gVar.i1().b(gVar.j1() == 0 ? 1 : 0, arrayList, oVar);
            }
            if (i2 == 0) {
                eVar.H0 = oVar.c();
                eVar.O.b(i2, arrayList, oVar);
                eVar.Q.b(i2, arrayList, oVar);
            } else {
                eVar.I0 = oVar.c();
                eVar.P.b(i2, arrayList, oVar);
                eVar.S.b(i2, arrayList, oVar);
                eVar.R.b(i2, arrayList, oVar);
            }
            eVar.V.b(i2, arrayList, oVar);
        }
        return oVar;
    }

    private static o b(ArrayList<o> arrayList, int i2) {
        int size = arrayList.size();
        for (int i3 = 0; i3 < size; i3++) {
            o oVar = arrayList.get(i3);
            if (i2 == oVar.f2890c) {
                return oVar;
            }
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:175:0x034a  */
    public static boolean c(b.e.a.m.f fVar, b.InterfaceC0047b interfaceC0047b) {
        o oVar;
        o oVar2;
        ArrayList<b.e.a.m.e> arrayListI1 = fVar.i1();
        int size = arrayListI1.size();
        int i2 = 0;
        for (int i3 = 0; i3 < size; i3++) {
            b.e.a.m.e eVar = arrayListI1.get(i3);
            if (!d(fVar.y(), fVar.O(), eVar.y(), eVar.O())) {
                return false;
            }
        }
        if (fVar.P0 != null) {
            throw null;
        }
        int i4 = 0;
        ArrayList arrayList = null;
        ArrayList<b.e.a.m.i> arrayList2 = null;
        ArrayList arrayList3 = null;
        ArrayList<b.e.a.m.i> arrayList4 = null;
        ArrayList arrayList5 = null;
        ArrayList arrayList6 = null;
        while (i4 < size) {
            b.e.a.m.e eVar2 = arrayListI1.get(i4);
            if (!d(fVar.y(), fVar.O(), eVar2.y(), eVar2.O())) {
                b.e.a.m.f.I1(i2, eVar2, interfaceC0047b, fVar.o1, b.a.f2840a);
            }
            boolean z = eVar2 instanceof b.e.a.m.g;
            if (z) {
                b.e.a.m.g gVar = (b.e.a.m.g) eVar2;
                if (gVar.j1() == 0) {
                    if (arrayList3 == null) {
                        arrayList3 = new ArrayList();
                    }
                    arrayList3.add(gVar);
                }
                if (gVar.j1() == 1) {
                    if (arrayList == null) {
                        arrayList = new ArrayList();
                    }
                    arrayList.add(gVar);
                }
            }
            if (eVar2 instanceof b.e.a.m.i) {
                if (eVar2 instanceof b.e.a.m.a) {
                    b.e.a.m.a aVar = (b.e.a.m.a) eVar2;
                    if (aVar.o1() == 0) {
                        if (arrayList2 == null) {
                            arrayList2 = new ArrayList();
                        }
                        arrayList2.add(aVar);
                    }
                    if (aVar.o1() == 1) {
                        if (arrayList4 == null) {
                            arrayList4 = new ArrayList();
                        }
                        arrayList4.add(aVar);
                    }
                } else {
                    b.e.a.m.i iVar = (b.e.a.m.i) eVar2;
                    if (arrayList2 == null) {
                        arrayList2 = new ArrayList();
                    }
                    arrayList2.add(iVar);
                    if (arrayList4 == null) {
                        arrayList4 = new ArrayList();
                    }
                    arrayList4.add(iVar);
                }
            }
            if (eVar2.O.f2806f == null && eVar2.Q.f2806f == null && !z && !(eVar2 instanceof b.e.a.m.a)) {
                if (arrayList5 == null) {
                    arrayList5 = new ArrayList();
                }
                arrayList5.add(eVar2);
            }
            if (eVar2.P.f2806f == null && eVar2.R.f2806f == null && eVar2.S.f2806f == null && !z && !(eVar2 instanceof b.e.a.m.a)) {
                if (arrayList6 == null) {
                    arrayList6 = new ArrayList();
                }
                arrayList6.add(eVar2);
            }
            i4++;
            i2 = 0;
        }
        ArrayList<o> arrayList7 = new ArrayList<>();
        if (arrayList != null) {
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                a((b.e.a.m.g) it.next(), 0, arrayList7, null);
            }
        }
        int i5 = 0;
        o oVar3 = null;
        if (arrayList2 != null) {
            for (b.e.a.m.i iVar2 : arrayList2) {
                o oVarA = a(iVar2, i5, arrayList7, oVar3);
                iVar2.i1(arrayList7, i5, oVarA);
                oVarA.b(arrayList7);
                i5 = 0;
                oVar3 = null;
            }
        }
        b.e.a.m.d dVarM = fVar.m(b.e.a.m.d.b.LEFT);
        if (dVarM.c() != null) {
            Iterator<b.e.a.m.d> it2 = dVarM.c().iterator();
            while (it2.hasNext()) {
                a(it2.next().f2804d, 0, arrayList7, null);
            }
        }
        b.e.a.m.d dVarM2 = fVar.m(b.e.a.m.d.b.RIGHT);
        if (dVarM2.c() != null) {
            Iterator<b.e.a.m.d> it3 = dVarM2.c().iterator();
            while (it3.hasNext()) {
                a(it3.next().f2804d, 0, arrayList7, null);
            }
        }
        b.e.a.m.d dVarM3 = fVar.m(b.e.a.m.d.b.CENTER);
        if (dVarM3.c() != null) {
            Iterator<b.e.a.m.d> it4 = dVarM3.c().iterator();
            while (it4.hasNext()) {
                a(it4.next().f2804d, 0, arrayList7, null);
            }
        }
        o oVar4 = null;
        if (arrayList5 != null) {
            Iterator it5 = arrayList5.iterator();
            while (it5.hasNext()) {
                a((b.e.a.m.e) it5.next(), 0, arrayList7, null);
            }
        }
        if (arrayList3 != null) {
            Iterator it6 = arrayList3.iterator();
            while (it6.hasNext()) {
                a((b.e.a.m.g) it6.next(), 1, arrayList7, null);
            }
        }
        int i6 = 1;
        if (arrayList4 != null) {
            for (b.e.a.m.i iVar3 : arrayList4) {
                o oVarA2 = a(iVar3, i6, arrayList7, oVar4);
                iVar3.i1(arrayList7, i6, oVarA2);
                oVarA2.b(arrayList7);
                i6 = 1;
                oVar4 = null;
            }
        }
        b.e.a.m.d dVarM4 = fVar.m(b.e.a.m.d.b.TOP);
        if (dVarM4.c() != null) {
            Iterator<b.e.a.m.d> it7 = dVarM4.c().iterator();
            while (it7.hasNext()) {
                a(it7.next().f2804d, 1, arrayList7, null);
            }
        }
        b.e.a.m.d dVarM5 = fVar.m(b.e.a.m.d.b.BASELINE);
        if (dVarM5.c() != null) {
            Iterator<b.e.a.m.d> it8 = dVarM5.c().iterator();
            while (it8.hasNext()) {
                a(it8.next().f2804d, 1, arrayList7, null);
            }
        }
        b.e.a.m.d dVarM6 = fVar.m(b.e.a.m.d.b.BOTTOM);
        if (dVarM6.c() != null) {
            Iterator<b.e.a.m.d> it9 = dVarM6.c().iterator();
            while (it9.hasNext()) {
                a(it9.next().f2804d, 1, arrayList7, null);
            }
        }
        b.e.a.m.d dVarM7 = fVar.m(b.e.a.m.d.b.CENTER);
        if (dVarM7.c() != null) {
            Iterator<b.e.a.m.d> it10 = dVarM7.c().iterator();
            while (it10.hasNext()) {
                a(it10.next().f2804d, 1, arrayList7, null);
            }
        }
        if (arrayList6 != null) {
            Iterator it11 = arrayList6.iterator();
            while (it11.hasNext()) {
                a((b.e.a.m.e) it11.next(), 1, arrayList7, null);
            }
        }
        for (int i7 = 0; i7 < size; i7++) {
            b.e.a.m.e eVar3 = arrayListI1.get(i7);
            if (eVar3.n0()) {
                o oVarB = b(arrayList7, eVar3.H0);
                o oVarB2 = b(arrayList7, eVar3.I0);
                if (oVarB != null && oVarB2 != null) {
                    oVarB.g(0, oVarB2);
                    oVarB2.i(2);
                    arrayList7.remove(oVarB);
                }
            }
        }
        if (arrayList7.size() <= 1) {
            return false;
        }
        if (fVar.y() == b.e.a.m.e.b.WRAP_CONTENT) {
            int i8 = 0;
            oVar = null;
            for (o oVar5 : arrayList7) {
                if (oVar5.d() != 1) {
                    oVar5.h(false);
                    int iF = oVar5.f(fVar.B1(), 0);
                    if (iF > i8) {
                        oVar = oVar5;
                        i8 = iF;
                    }
                }
            }
            if (oVar != null) {
                fVar.G0(b.e.a.m.e.b.FIXED);
                fVar.b1(i8);
                oVar.h(true);
            } else {
                oVar = null;
            }
        } else {
            oVar = null;
        }
        if (fVar.O() == b.e.a.m.e.b.WRAP_CONTENT) {
            o oVar6 = null;
            int i9 = 0;
            for (o oVar7 : arrayList7) {
                if (oVar7.d() != 0) {
                    oVar7.h(false);
                    int iF2 = oVar7.f(fVar.B1(), 1);
                    if (iF2 > i9) {
                        oVar6 = oVar7;
                        i9 = iF2;
                    }
                }
            }
            if (oVar6 != null) {
                fVar.X0(b.e.a.m.e.b.FIXED);
                fVar.C0(i9);
                oVar6.h(true);
                oVar2 = oVar6;
            }
            return oVar == null || oVar2 != null;
        }
        oVar2 = null;
        if (oVar == null) {
        }
    }

    public static boolean d(b.e.a.m.e.b bVar, b.e.a.m.e.b bVar2, b.e.a.m.e.b bVar3, b.e.a.m.e.b bVar4) {
        b.e.a.m.e.b bVar5;
        b.e.a.m.e.b bVar6;
        b.e.a.m.e.b bVar7 = b.e.a.m.e.b.FIXED;
        return (bVar3 == bVar7 || bVar3 == (bVar6 = b.e.a.m.e.b.WRAP_CONTENT) || (bVar3 == b.e.a.m.e.b.MATCH_PARENT && bVar != bVar6)) || (bVar4 == bVar7 || bVar4 == (bVar5 = b.e.a.m.e.b.WRAP_CONTENT) || (bVar4 == b.e.a.m.e.b.MATCH_PARENT && bVar2 != bVar5));
    }
}
