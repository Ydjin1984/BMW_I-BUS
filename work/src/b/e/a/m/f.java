package b.e.a.m;

import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Iterator;

/* JADX INFO: compiled from: ConstraintWidgetContainer.java */
/* JADX INFO: loaded from: classes.dex */
public class f extends l {
    private int M0;
    public b.e.a.e P0;
    int R0;
    int S0;
    int T0;
    int U0;
    b.e.a.m.m.b K0 = new b.e.a.m.m.b(this);
    public b.e.a.m.m.e L0 = new b.e.a.m.m.e(this);
    protected b.e.a.m.m.b.InterfaceC0047b N0 = null;
    private boolean O0 = false;
    protected b.e.a.d Q0 = new b.e.a.d();
    public int V0 = 0;
    public int W0 = 0;
    c[] X0 = new c[4];
    c[] Y0 = new c[4];
    public boolean Z0 = false;
    public boolean a1 = false;
    public boolean b1 = false;
    public int c1 = 0;
    public int d1 = 0;
    private int e1 = 257;
    public boolean f1 = false;
    private boolean g1 = false;
    private boolean h1 = false;
    int i1 = 0;
    private WeakReference<d> j1 = null;
    private WeakReference<d> k1 = null;
    private WeakReference<d> l1 = null;
    private WeakReference<d> m1 = null;
    HashSet<e> n1 = new HashSet<>();
    public b.e.a.m.m.b.a o1 = new b.e.a.m.m.b.a();

    public static boolean I1(int i2, e eVar, b.e.a.m.m.b.InterfaceC0047b interfaceC0047b, b.e.a.m.m.b.a aVar, int i3) {
        int i4;
        int i5;
        if (interfaceC0047b == null) {
            return false;
        }
        if (eVar.Q() == 8 || (eVar instanceof g) || (eVar instanceof a)) {
            aVar.f2847h = 0;
            aVar.f2848i = 0;
            return false;
        }
        aVar.f2843d = eVar.y();
        aVar.f2844e = eVar.O();
        aVar.f2845f = eVar.R();
        aVar.f2846g = eVar.v();
        aVar.l = false;
        aVar.m = i3;
        e.b bVar = aVar.f2843d;
        e.b bVar2 = e.b.MATCH_CONSTRAINT;
        boolean z = bVar == bVar2;
        boolean z2 = aVar.f2844e == bVar2;
        boolean z3 = z && eVar.d0 > 0.0f;
        boolean z4 = z2 && eVar.d0 > 0.0f;
        if (z && eVar.V(0) && eVar.w == 0 && !z3) {
            aVar.f2843d = e.b.WRAP_CONTENT;
            if (z2 && eVar.x == 0) {
                aVar.f2843d = e.b.FIXED;
            }
            z = false;
        }
        if (z2 && eVar.V(1) && eVar.x == 0 && !z4) {
            aVar.f2844e = e.b.WRAP_CONTENT;
            if (z && eVar.w == 0) {
                aVar.f2844e = e.b.FIXED;
            }
            z2 = false;
        }
        if (eVar.i0()) {
            aVar.f2843d = e.b.FIXED;
            z = false;
        }
        if (eVar.j0()) {
            aVar.f2844e = e.b.FIXED;
            z2 = false;
        }
        if (z3) {
            if (eVar.y[0] == 4) {
                aVar.f2843d = e.b.FIXED;
            } else if (!z2) {
                e.b bVar3 = aVar.f2844e;
                e.b bVar4 = e.b.FIXED;
                if (bVar3 == bVar4) {
                    i5 = aVar.f2846g;
                } else {
                    aVar.f2843d = e.b.WRAP_CONTENT;
                    interfaceC0047b.b(eVar, aVar);
                    i5 = aVar.f2848i;
                }
                aVar.f2843d = bVar4;
                aVar.f2845f = (int) (eVar.t() * i5);
            }
        }
        if (z4) {
            if (eVar.y[1] == 4) {
                aVar.f2844e = e.b.FIXED;
            } else if (!z) {
                e.b bVar5 = aVar.f2843d;
                e.b bVar6 = e.b.FIXED;
                if (bVar5 == bVar6) {
                    i4 = aVar.f2845f;
                } else {
                    aVar.f2844e = e.b.WRAP_CONTENT;
                    interfaceC0047b.b(eVar, aVar);
                    i4 = aVar.f2847h;
                }
                aVar.f2844e = bVar6;
                if (eVar.u() == -1) {
                    aVar.f2846g = (int) (i4 / eVar.t());
                } else {
                    aVar.f2846g = (int) (eVar.t() * i4);
                }
            }
        }
        interfaceC0047b.b(eVar, aVar);
        eVar.b1(aVar.f2847h);
        eVar.C0(aVar.f2848i);
        eVar.B0(aVar.k);
        eVar.r0(aVar.j);
        aVar.m = b.e.a.m.m.b.a.f2840a;
        return aVar.l;
    }

    private void K1() {
        this.V0 = 0;
        this.W0 = 0;
    }

    private void o1(e eVar) {
        int i2 = this.V0 + 1;
        c[] cVarArr = this.Y0;
        if (i2 >= cVarArr.length) {
            this.Y0 = (c[]) Arrays.copyOf(cVarArr, cVarArr.length * 2);
        }
        this.Y0[this.V0] = new c(eVar, 0, F1());
        this.V0++;
    }

    private void r1(d dVar, b.e.a.i iVar) {
        this.Q0.h(iVar, this.Q0.q(dVar), 0, 5);
    }

    private void s1(d dVar, b.e.a.i iVar) {
        this.Q0.h(this.Q0.q(dVar), iVar, 0, 5);
    }

    private void t1(e eVar) {
        int i2 = this.W0 + 1;
        c[] cVarArr = this.X0;
        if (i2 >= cVarArr.length) {
            this.X0 = (c[]) Arrays.copyOf(cVarArr, cVarArr.length * 2);
        }
        this.X0[this.W0] = new c(eVar, 1, F1());
        this.W0++;
    }

    public int A1() {
        return this.e1;
    }

    public b.e.a.d B1() {
        return this.Q0;
    }

    public void C1() {
        this.L0.j();
    }

    public void D1() {
        this.L0.k();
    }

    public boolean E1() {
        return this.h1;
    }

    public boolean F1() {
        return this.O0;
    }

    public boolean G1() {
        return this.g1;
    }

    public long H1(int i2, int i3, int i4, int i5, int i6, int i7, int i8, int i9, int i10) {
        this.R0 = i9;
        this.S0 = i10;
        return this.K0.d(this, i2, i9, i10, i3, i4, i5, i6, i7, i8);
    }

    public boolean J1(int i2) {
        return (this.e1 & i2) == i2;
    }

    public void L1(b.e.a.m.m.b.InterfaceC0047b interfaceC0047b) {
        this.N0 = interfaceC0047b;
        this.L0.n(interfaceC0047b);
    }

    public void M1(int i2) {
        this.e1 = i2;
        b.e.a.d.f2716a = J1(512);
    }

    public void N1(int i2) {
        this.M0 = i2;
    }

    public void O1(boolean z) {
        this.O0 = z;
    }

    public boolean P1(b.e.a.d dVar, boolean[] zArr) {
        zArr[2] = false;
        boolean zJ1 = J1(64);
        h1(dVar, zJ1);
        int size = this.J0.size();
        boolean z = false;
        for (int i2 = 0; i2 < size; i2++) {
            e eVar = this.J0.get(i2);
            eVar.h1(dVar, zJ1);
            if (eVar.X()) {
                z = true;
            }
        }
        return z;
    }

    public void Q1() {
        this.K0.e(this);
    }

    @Override // b.e.a.m.e
    public void g1(boolean z, boolean z2) {
        super.g1(z, z2);
        int size = this.J0.size();
        for (int i2 = 0; i2 < size; i2++) {
            this.J0.get(i2).g1(z, z2);
        }
    }

    /* JADX WARN: Code duplicated, block: B:154:0x030e A[PHI: r6 r16
  0x030e: PHI (r6v12 boolean) = (r6v11 boolean), (r6v16 boolean), (r6v16 boolean), (r6v16 boolean) binds: [B:141:0x02cf, B:149:0x02f4, B:150:0x02f6, B:152:0x02fc] A[DONT_GENERATE, DONT_INLINE]
  0x030e: PHI (r16v4 boolean) = (r16v3 boolean), (r16v5 boolean), (r16v5 boolean), (r16v5 boolean) binds: [B:141:0x02cf, B:149:0x02f4, B:150:0x02f6, B:152:0x02fc] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Type inference failed for: r8v5 */
    /* JADX WARN: Type inference failed for: r8v6, types: [boolean] */
    /* JADX WARN: Type inference failed for: r8v8 */
    @Override // b.e.a.m.l
    public void j1() {
        int i2;
        int i3;
        boolean z;
        boolean zP1;
        boolean z2;
        ?? r8;
        boolean z3;
        boolean z4;
        int i4;
        e.b bVar;
        this.f0 = 0;
        this.g0 = 0;
        this.g1 = false;
        this.h1 = false;
        int size = this.J0.size();
        int iMax = Math.max(0, R());
        int iMax2 = Math.max(0, v());
        e.b[] bVarArr = this.Z;
        e.b bVar2 = bVarArr[1];
        e.b bVar3 = bVarArr[0];
        WeakReference<d> weakReference = null;
        if (this.P0 != null) {
            throw null;
        }
        if (this.M0 == 0 && j.b(this.e1, 1)) {
            b.e.a.m.m.h.h(this, z1());
            for (int i5 = 0; i5 < size; i5++) {
                e eVar = this.J0.get(i5);
                if (eVar.h0() && !(eVar instanceof g) && !(eVar instanceof a) && !(eVar instanceof k) && !eVar.g0()) {
                    e.b bVarS = eVar.s(0);
                    e.b bVarS2 = eVar.s(1);
                    e.b bVar4 = e.b.MATCH_CONSTRAINT;
                    if (!(bVarS == bVar4 && eVar.w != 1 && bVarS2 == bVar4 && eVar.x != 1)) {
                        I1(0, eVar, this.N0, new b.e.a.m.m.b.a(), b.e.a.m.m.b.a.f2840a);
                    }
                }
            }
        }
        if (size <= 2 || !((bVar3 == (bVar = e.b.WRAP_CONTENT) || bVar2 == bVar) && j.b(this.e1, 1024) && b.e.a.m.m.i.c(this, z1()))) {
            i2 = iMax2;
            i3 = iMax;
            z = false;
        } else {
            if (bVar3 == bVar) {
                if (iMax >= R() || iMax <= 0) {
                    iMax = R();
                } else {
                    b1(iMax);
                    this.g1 = true;
                }
            }
            if (bVar2 == bVar) {
                if (iMax2 >= v() || iMax2 <= 0) {
                    iMax2 = v();
                } else {
                    C0(iMax2);
                    this.h1 = true;
                }
            }
            i2 = iMax2;
            i3 = iMax;
            z = true;
        }
        boolean z5 = J1(64) || J1(128);
        b.e.a.d dVar = this.Q0;
        dVar.q = false;
        dVar.r = false;
        if (this.e1 != 0 && z5) {
            dVar.r = true;
        }
        ArrayList<e> arrayList = this.J0;
        e.b bVarY = y();
        e.b bVar5 = e.b.WRAP_CONTENT;
        boolean z6 = bVarY == bVar5 || O() == bVar5;
        K1();
        for (int i6 = 0; i6 < size; i6++) {
            e eVar2 = this.J0.get(i6);
            if (eVar2 instanceof l) {
                ((l) eVar2).j1();
            }
        }
        boolean zJ1 = J1(64);
        boolean z7 = z;
        int i7 = 0;
        boolean zN1 = true;
        while (zN1) {
            int i8 = i7 + 1;
            try {
                this.Q0.D();
                K1();
                k(this.Q0);
                for (int i9 = 0; i9 < size; i9++) {
                    this.J0.get(i9).k(this.Q0);
                }
                zN1 = n1(this.Q0);
                WeakReference<d> weakReference2 = this.j1;
                if (weakReference2 != null && weakReference2.get() != null) {
                    s1(this.j1.get(), this.Q0.q(this.P));
                    this.j1 = weakReference;
                }
                WeakReference<d> weakReference3 = this.l1;
                if (weakReference3 != null && weakReference3.get() != null) {
                    r1(this.l1.get(), this.Q0.q(this.R));
                    this.l1 = weakReference;
                }
                WeakReference<d> weakReference4 = this.k1;
                if (weakReference4 != null && weakReference4.get() != null) {
                    s1(this.k1.get(), this.Q0.q(this.O));
                    this.k1 = weakReference;
                }
                WeakReference<d> weakReference5 = this.m1;
                if (weakReference5 != null && weakReference5.get() != null) {
                    r1(this.m1.get(), this.Q0.q(this.Q));
                    this.m1 = weakReference;
                }
                if (zN1) {
                    this.Q0.z();
                }
            } catch (Exception e2) {
                e2.printStackTrace();
                System.out.println("EXCEPTION : " + e2);
            }
            if (zN1) {
                zP1 = P1(this.Q0, j.f2836a);
            } else {
                h1(this.Q0, zJ1);
                for (int i10 = 0; i10 < size; i10++) {
                    this.J0.get(i10).h1(this.Q0, zJ1);
                }
                zP1 = false;
            }
            if (z6 && i8 < 8 && j.f2836a[2]) {
                int i11 = 0;
                int iMax3 = 0;
                int iMax4 = 0;
                while (i11 < size) {
                    e eVar3 = this.J0.get(i11);
                    iMax4 = Math.max(iMax4, eVar3.f0 + eVar3.R());
                    iMax3 = Math.max(iMax3, eVar3.g0 + eVar3.v());
                    i11++;
                    zP1 = zP1;
                }
                z2 = zP1;
                int iMax5 = Math.max(this.m0, iMax4);
                int iMax6 = Math.max(this.n0, iMax3);
                e.b bVar6 = e.b.WRAP_CONTENT;
                if (bVar3 == bVar6 && R() < iMax5) {
                    b1(iMax5);
                    this.Z[0] = bVar6;
                    z7 = true;
                    z2 = true;
                }
                if (bVar2 == bVar6 && v() < iMax6) {
                    C0(iMax6);
                    this.Z[1] = bVar6;
                    z7 = true;
                    z2 = true;
                }
            } else {
                z2 = zP1;
            }
            int iMax7 = Math.max(this.m0, R());
            if (iMax7 > R()) {
                b1(iMax7);
                this.Z[0] = e.b.FIXED;
                z7 = true;
                z2 = true;
            }
            int iMax8 = Math.max(this.n0, v());
            if (iMax8 > v()) {
                C0(iMax8);
                r8 = 1;
                this.Z[1] = e.b.FIXED;
                z3 = true;
                z2 = true;
            } else {
                r8 = 1;
                z3 = z7;
            }
            if (z3) {
                z7 = z3;
                z4 = z2;
                i4 = 8;
            } else {
                e.b bVar7 = this.Z[0];
                e.b bVar8 = e.b.WRAP_CONTENT;
                if (bVar7 == bVar8 && i3 > 0 && R() > i3) {
                    this.g1 = r8;
                    this.Z[0] = e.b.FIXED;
                    b1(i3);
                    z3 = true;
                    z2 = true;
                }
                if (this.Z[r8] != bVar8 || i2 <= 0 || v() <= i2) {
                    z7 = z3;
                    z4 = z2;
                    i4 = 8;
                } else {
                    this.h1 = r8;
                    this.Z[r8] = e.b.FIXED;
                    C0(i2);
                    i4 = 8;
                    z4 = true;
                    z7 = true;
                }
            }
            zN1 = i8 > i4 ? false : z4;
            i7 = i8;
            weakReference = null;
        }
        this.J0 = arrayList;
        if (z7) {
            e.b[] bVarArr2 = this.Z;
            bVarArr2[0] = bVar3;
            bVarArr2[1] = bVar2;
        }
        q0(this.Q0.v());
    }

    void m1(e eVar, int i2) {
        if (i2 == 0) {
            o1(eVar);
        } else if (i2 == 1) {
            t1(eVar);
        }
    }

    public boolean n1(b.e.a.d dVar) {
        boolean zJ1 = J1(64);
        g(dVar, zJ1);
        int size = this.J0.size();
        boolean z = false;
        for (int i2 = 0; i2 < size; i2++) {
            e eVar = this.J0.get(i2);
            eVar.J0(0, false);
            eVar.J0(1, false);
            if (eVar instanceof a) {
                z = true;
            }
        }
        if (z) {
            for (int i3 = 0; i3 < size; i3++) {
                e eVar2 = this.J0.get(i3);
                if (eVar2 instanceof a) {
                    ((a) eVar2).p1();
                }
            }
        }
        this.n1.clear();
        for (int i4 = 0; i4 < size; i4++) {
            e eVar3 = this.J0.get(i4);
            if (eVar3.f()) {
                if (eVar3 instanceof k) {
                    this.n1.add(eVar3);
                } else {
                    eVar3.g(dVar, zJ1);
                }
            }
        }
        while (this.n1.size() > 0) {
            int size2 = this.n1.size();
            Iterator<e> it = this.n1.iterator();
            while (it.hasNext()) {
                k kVar = (k) it.next();
                if (kVar.l1(this.n1)) {
                    kVar.g(dVar, zJ1);
                    this.n1.remove(kVar);
                    break;
                }
            }
            if (size2 == this.n1.size()) {
                Iterator<e> it2 = this.n1.iterator();
                while (it2.hasNext()) {
                    it2.next().g(dVar, zJ1);
                }
                this.n1.clear();
            }
        }
        if (b.e.a.d.f2716a) {
            HashSet<e> hashSet = new HashSet<>();
            for (int i5 = 0; i5 < size; i5++) {
                e eVar4 = this.J0.get(i5);
                if (!eVar4.f()) {
                    hashSet.add(eVar4);
                }
            }
            e(this, dVar, hashSet, y() == e.b.WRAP_CONTENT ? 0 : 1, false);
            for (e eVar5 : hashSet) {
                j.a(this, dVar, eVar5);
                eVar5.g(dVar, zJ1);
            }
        } else {
            for (int i6 = 0; i6 < size; i6++) {
                e eVar6 = this.J0.get(i6);
                if (eVar6 instanceof f) {
                    e.b[] bVarArr = eVar6.Z;
                    e.b bVar = bVarArr[0];
                    e.b bVar2 = bVarArr[1];
                    e.b bVar3 = e.b.WRAP_CONTENT;
                    if (bVar == bVar3) {
                        eVar6.G0(e.b.FIXED);
                    }
                    if (bVar2 == bVar3) {
                        eVar6.X0(e.b.FIXED);
                    }
                    eVar6.g(dVar, zJ1);
                    if (bVar == bVar3) {
                        eVar6.G0(bVar);
                    }
                    if (bVar2 == bVar3) {
                        eVar6.X0(bVar2);
                    }
                } else {
                    j.a(this, dVar, eVar6);
                    if (!eVar6.f()) {
                        eVar6.g(dVar, zJ1);
                    }
                }
            }
        }
        if (this.V0 > 0) {
            b.b(this, dVar, null, 0);
        }
        if (this.W0 > 0) {
            b.b(this, dVar, null, 1);
        }
        return true;
    }

    @Override // b.e.a.m.l, b.e.a.m.e
    public void o0() {
        this.Q0.D();
        this.R0 = 0;
        this.T0 = 0;
        this.S0 = 0;
        this.U0 = 0;
        this.f1 = false;
        super.o0();
    }

    public void p1(d dVar) {
        WeakReference<d> weakReference = this.m1;
        if (weakReference == null || weakReference.get() == null || dVar.d() > this.m1.get().d()) {
            this.m1 = new WeakReference<>(dVar);
        }
    }

    public void q1(d dVar) {
        WeakReference<d> weakReference = this.k1;
        if (weakReference == null || weakReference.get() == null || dVar.d() > this.k1.get().d()) {
            this.k1 = new WeakReference<>(dVar);
        }
    }

    void u1(d dVar) {
        WeakReference<d> weakReference = this.l1;
        if (weakReference == null || weakReference.get() == null || dVar.d() > this.l1.get().d()) {
            this.l1 = new WeakReference<>(dVar);
        }
    }

    void v1(d dVar) {
        WeakReference<d> weakReference = this.j1;
        if (weakReference == null || weakReference.get() == null || dVar.d() > this.j1.get().d()) {
            this.j1 = new WeakReference<>(dVar);
        }
    }

    public boolean w1(boolean z) {
        return this.L0.f(z);
    }

    public boolean x1(boolean z) {
        return this.L0.g(z);
    }

    public boolean y1(boolean z, int i2) {
        return this.L0.h(z, i2);
    }

    public b.e.a.m.m.b.InterfaceC0047b z1() {
        return this.N0;
    }
}
