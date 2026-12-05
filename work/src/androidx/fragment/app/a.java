package androidx.fragment.app;

import android.util.Log;
import java.io.PrintWriter;
import java.util.ArrayList;

/* JADX INFO: compiled from: BackStackRecord.java */
/* JADX INFO: loaded from: classes.dex */
final class a extends x implements n.o {
    final n t;
    boolean u;
    int v;

    a(n nVar) {
        super(nVar.p0(), nVar.s0() != null ? nVar.s0().j().getClassLoader() : null);
        this.v = -1;
        this.t = nVar;
    }

    private static boolean G(x.a aVar) {
        Fragment fragment = aVar.f1643b;
        return (fragment == null || !fragment.n || fragment.J == null || fragment.C || fragment.B || !fragment.k0()) ? false : true;
    }

    void A() {
        int size = this.f1635c.size();
        for (int i2 = 0; i2 < size; i2++) {
            x.a aVar = this.f1635c.get(i2);
            Fragment fragment = aVar.f1643b;
            if (fragment != null) {
                fragment.J1(false);
                fragment.H1(this.f1640h);
                fragment.L1(this.p, this.q);
            }
            switch (aVar.f1642a) {
                case 1:
                    fragment.B1(aVar.f1644c, aVar.f1645d, aVar.f1646e, aVar.f1647f);
                    this.t.h1(fragment, false);
                    this.t.g(fragment);
                    break;
                case 2:
                default:
                    throw new IllegalArgumentException("Unknown cmd: " + aVar.f1642a);
                case 3:
                    fragment.B1(aVar.f1644c, aVar.f1645d, aVar.f1646e, aVar.f1647f);
                    this.t.a1(fragment);
                    break;
                case 4:
                    fragment.B1(aVar.f1644c, aVar.f1645d, aVar.f1646e, aVar.f1647f);
                    this.t.B0(fragment);
                    break;
                case 5:
                    fragment.B1(aVar.f1644c, aVar.f1645d, aVar.f1646e, aVar.f1647f);
                    this.t.h1(fragment, false);
                    this.t.l1(fragment);
                    break;
                case 6:
                    fragment.B1(aVar.f1644c, aVar.f1645d, aVar.f1646e, aVar.f1647f);
                    this.t.x(fragment);
                    break;
                case 7:
                    fragment.B1(aVar.f1644c, aVar.f1645d, aVar.f1646e, aVar.f1647f);
                    this.t.h1(fragment, false);
                    this.t.k(fragment);
                    break;
                case 8:
                    this.t.j1(fragment);
                    break;
                case 9:
                    this.t.j1(null);
                    break;
                case 10:
                    this.t.i1(fragment, aVar.f1649h);
                    break;
            }
            if (!this.r && aVar.f1642a != 1 && fragment != null && !n.f1563b) {
                this.t.M0(fragment);
            }
        }
        if (this.r || n.f1563b) {
            return;
        }
        n nVar = this.t;
        nVar.N0(nVar.s, true);
    }

    void B(boolean z) {
        for (int size = this.f1635c.size() - 1; size >= 0; size--) {
            x.a aVar = this.f1635c.get(size);
            Fragment fragment = aVar.f1643b;
            if (fragment != null) {
                fragment.J1(true);
                fragment.H1(n.e1(this.f1640h));
                fragment.L1(this.q, this.p);
            }
            switch (aVar.f1642a) {
                case 1:
                    fragment.B1(aVar.f1644c, aVar.f1645d, aVar.f1646e, aVar.f1647f);
                    this.t.h1(fragment, true);
                    this.t.a1(fragment);
                    break;
                case 2:
                default:
                    throw new IllegalArgumentException("Unknown cmd: " + aVar.f1642a);
                case 3:
                    fragment.B1(aVar.f1644c, aVar.f1645d, aVar.f1646e, aVar.f1647f);
                    this.t.g(fragment);
                    break;
                case 4:
                    fragment.B1(aVar.f1644c, aVar.f1645d, aVar.f1646e, aVar.f1647f);
                    this.t.l1(fragment);
                    break;
                case 5:
                    fragment.B1(aVar.f1644c, aVar.f1645d, aVar.f1646e, aVar.f1647f);
                    this.t.h1(fragment, true);
                    this.t.B0(fragment);
                    break;
                case 6:
                    fragment.B1(aVar.f1644c, aVar.f1645d, aVar.f1646e, aVar.f1647f);
                    this.t.k(fragment);
                    break;
                case 7:
                    fragment.B1(aVar.f1644c, aVar.f1645d, aVar.f1646e, aVar.f1647f);
                    this.t.h1(fragment, true);
                    this.t.x(fragment);
                    break;
                case 8:
                    this.t.j1(null);
                    break;
                case 9:
                    this.t.j1(fragment);
                    break;
                case 10:
                    this.t.i1(fragment, aVar.f1648g);
                    break;
            }
            if (!this.r && aVar.f1642a != 3 && fragment != null && !n.f1563b) {
                this.t.M0(fragment);
            }
        }
        if (this.r || !z || n.f1563b) {
            return;
        }
        n nVar = this.t;
        nVar.N0(nVar.s, true);
    }

    /* JADX WARN: Code duplicated, block: B:34:0x00b2  */
    Fragment C(ArrayList<Fragment> arrayList, Fragment fragment) {
        Fragment fragment2 = fragment;
        int i2 = 0;
        while (i2 < this.f1635c.size()) {
            x.a aVar = this.f1635c.get(i2);
            int i3 = aVar.f1642a;
            if (i3 == 1) {
                arrayList.add(aVar.f1643b);
            } else if (i3 == 2) {
                Fragment fragment3 = aVar.f1643b;
                int i4 = fragment3.z;
                boolean z = false;
                for (int size = arrayList.size() - 1; size >= 0; size--) {
                    Fragment fragment4 = arrayList.get(size);
                    if (fragment4.z == i4) {
                        if (fragment4 == fragment3) {
                            z = true;
                        } else {
                            if (fragment4 == fragment2) {
                                this.f1635c.add(i2, new x.a(9, fragment4));
                                i2++;
                                fragment2 = null;
                            }
                            x.a aVar2 = new x.a(3, fragment4);
                            aVar2.f1644c = aVar.f1644c;
                            aVar2.f1646e = aVar.f1646e;
                            aVar2.f1645d = aVar.f1645d;
                            aVar2.f1647f = aVar.f1647f;
                            this.f1635c.add(i2, aVar2);
                            arrayList.remove(fragment4);
                            i2++;
                        }
                    }
                }
                if (z) {
                    this.f1635c.remove(i2);
                    i2--;
                } else {
                    aVar.f1642a = 1;
                    arrayList.add(fragment3);
                }
            } else if (i3 == 3 || i3 == 6) {
                arrayList.remove(aVar.f1643b);
                Fragment fragment5 = aVar.f1643b;
                if (fragment5 == fragment2) {
                    this.f1635c.add(i2, new x.a(9, fragment5));
                    i2++;
                    fragment2 = null;
                }
            } else if (i3 == 7) {
                arrayList.add(aVar.f1643b);
            } else if (i3 == 8) {
                this.f1635c.add(i2, new x.a(9, fragment2));
                i2++;
                fragment2 = aVar.f1643b;
            }
            i2++;
        }
        return fragment2;
    }

    public String D() {
        return this.k;
    }

    boolean E(int i2) {
        int size = this.f1635c.size();
        for (int i3 = 0; i3 < size; i3++) {
            Fragment fragment = this.f1635c.get(i3).f1643b;
            int i4 = fragment != null ? fragment.z : 0;
            if (i4 != 0 && i4 == i2) {
                return true;
            }
        }
        return false;
    }

    boolean F(ArrayList<a> arrayList, int i2, int i3) {
        if (i3 == i2) {
            return false;
        }
        int size = this.f1635c.size();
        int i4 = -1;
        for (int i5 = 0; i5 < size; i5++) {
            Fragment fragment = this.f1635c.get(i5).f1643b;
            int i6 = fragment != null ? fragment.z : 0;
            if (i6 != 0 && i6 != i4) {
                for (int i7 = i2; i7 < i3; i7++) {
                    a aVar = arrayList.get(i7);
                    int size2 = aVar.f1635c.size();
                    for (int i8 = 0; i8 < size2; i8++) {
                        Fragment fragment2 = aVar.f1635c.get(i8).f1643b;
                        if ((fragment2 != null ? fragment2.z : 0) == i6) {
                            return true;
                        }
                    }
                }
                i4 = i6;
            }
        }
        return false;
    }

    boolean H() {
        for (int i2 = 0; i2 < this.f1635c.size(); i2++) {
            if (G(this.f1635c.get(i2))) {
                return true;
            }
        }
        return false;
    }

    public void I() {
        if (this.s != null) {
            for (int i2 = 0; i2 < this.s.size(); i2++) {
                this.s.get(i2).run();
            }
            this.s = null;
        }
    }

    void J(Fragment.h hVar) {
        for (int i2 = 0; i2 < this.f1635c.size(); i2++) {
            x.a aVar = this.f1635c.get(i2);
            if (G(aVar)) {
                aVar.f1643b.I1(hVar);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0027  */
    /* JADX WARN: Code duplicated, block: B:14:0x002d  */
    Fragment K(ArrayList<Fragment> arrayList, Fragment fragment) {
        for (int size = this.f1635c.size() - 1; size >= 0; size--) {
            x.a aVar = this.f1635c.get(size);
            int i2 = aVar.f1642a;
            if (i2 == 1) {
                arrayList.remove(aVar.f1643b);
            } else if (i2 != 3) {
                switch (i2) {
                    case 6:
                        arrayList.add(aVar.f1643b);
                        break;
                    case 7:
                        arrayList.remove(aVar.f1643b);
                        break;
                    case 8:
                        fragment = null;
                        break;
                    case 9:
                        fragment = aVar.f1643b;
                        break;
                    case 10:
                        aVar.f1649h = aVar.f1648g;
                        break;
                }
            } else {
                arrayList.add(aVar.f1643b);
            }
        }
        return fragment;
    }

    @Override // androidx.fragment.app.n.o
    public boolean a(ArrayList<a> arrayList, ArrayList<Boolean> arrayList2) {
        if (n.E0(2)) {
            Log.v("FragmentManager", "Run: " + this);
        }
        arrayList.add(this);
        arrayList2.add(Boolean.FALSE);
        if (!this.f1641i) {
            return true;
        }
        this.t.e(this);
        return true;
    }

    @Override // androidx.fragment.app.x
    public int i() {
        return x(false);
    }

    @Override // androidx.fragment.app.x
    public int j() {
        return x(true);
    }

    @Override // androidx.fragment.app.x
    public void k() {
        n();
        this.t.b0(this, false);
    }

    @Override // androidx.fragment.app.x
    public void l() {
        n();
        this.t.b0(this, true);
    }

    @Override // androidx.fragment.app.x
    public x m(Fragment fragment) {
        n nVar = fragment.u;
        if (nVar == null || nVar == this.t) {
            return super.m(fragment);
        }
        throw new IllegalStateException("Cannot detach Fragment attached to a different FragmentManager. Fragment " + fragment.toString() + " is already attached to a FragmentManager.");
    }

    @Override // androidx.fragment.app.x
    void o(int i2, Fragment fragment, String str, int i3) {
        super.o(i2, fragment, str, i3);
        fragment.u = this.t;
    }

    @Override // androidx.fragment.app.x
    public x p(Fragment fragment) {
        n nVar = fragment.u;
        if (nVar == null || nVar == this.t) {
            return super.p(fragment);
        }
        throw new IllegalStateException("Cannot remove Fragment attached to a different FragmentManager. Fragment " + fragment.toString() + " is already attached to a FragmentManager.");
    }

    @Override // androidx.fragment.app.x
    public x t(Fragment fragment, androidx.lifecycle.g.c cVar) {
        if (fragment.u != this.t) {
            throw new IllegalArgumentException("Cannot setMaxLifecycle for Fragment not attached to FragmentManager " + this.t);
        }
        if (cVar == androidx.lifecycle.g.c.INITIALIZED && fragment.f1394c > -1) {
            throw new IllegalArgumentException("Cannot set maximum Lifecycle to " + cVar + " after the Fragment has been created");
        }
        if (cVar != androidx.lifecycle.g.c.DESTROYED) {
            return super.t(fragment, cVar);
        }
        throw new IllegalArgumentException("Cannot set maximum Lifecycle to " + cVar + ". Use remove() to remove the fragment from the FragmentManager and trigger its destruction.");
    }

    public String toString() {
        StringBuilder sb = new StringBuilder(128);
        sb.append("BackStackEntry{");
        sb.append(Integer.toHexString(System.identityHashCode(this)));
        if (this.v >= 0) {
            sb.append(" #");
            sb.append(this.v);
        }
        if (this.k != null) {
            sb.append(" ");
            sb.append(this.k);
        }
        sb.append("}");
        return sb.toString();
    }

    @Override // androidx.fragment.app.x
    public x u(Fragment fragment) {
        n nVar;
        if (fragment == null || (nVar = fragment.u) == null || nVar == this.t) {
            return super.u(fragment);
        }
        throw new IllegalStateException("Cannot setPrimaryNavigation for Fragment attached to a different FragmentManager. Fragment " + fragment.toString() + " is already attached to a FragmentManager.");
    }

    void w(int i2) {
        if (this.f1641i) {
            if (n.E0(2)) {
                Log.v("FragmentManager", "Bump nesting in " + this + " by " + i2);
            }
            int size = this.f1635c.size();
            for (int i3 = 0; i3 < size; i3++) {
                x.a aVar = this.f1635c.get(i3);
                Fragment fragment = aVar.f1643b;
                if (fragment != null) {
                    fragment.t += i2;
                    if (n.E0(2)) {
                        Log.v("FragmentManager", "Bump nesting of " + aVar.f1643b + " to " + aVar.f1643b.t);
                    }
                }
            }
        }
    }

    int x(boolean z) {
        if (this.u) {
            throw new IllegalStateException("commit already called");
        }
        if (n.E0(2)) {
            Log.v("FragmentManager", "Commit: " + this);
            PrintWriter printWriter = new PrintWriter(new c0("FragmentManager"));
            y("  ", printWriter);
            printWriter.close();
        }
        this.u = true;
        if (this.f1641i) {
            this.v = this.t.i();
        } else {
            this.v = -1;
        }
        this.t.Y(this, z);
        return this.v;
    }

    public void y(String str, PrintWriter printWriter) {
        z(str, printWriter, true);
    }

    public void z(String str, PrintWriter printWriter, boolean z) {
        String str2;
        if (z) {
            printWriter.print(str);
            printWriter.print("mName=");
            printWriter.print(this.k);
            printWriter.print(" mIndex=");
            printWriter.print(this.v);
            printWriter.print(" mCommitted=");
            printWriter.println(this.u);
            if (this.f1640h != 0) {
                printWriter.print(str);
                printWriter.print("mTransition=#");
                printWriter.print(Integer.toHexString(this.f1640h));
            }
            if (this.f1636d != 0 || this.f1637e != 0) {
                printWriter.print(str);
                printWriter.print("mEnterAnim=#");
                printWriter.print(Integer.toHexString(this.f1636d));
                printWriter.print(" mExitAnim=#");
                printWriter.println(Integer.toHexString(this.f1637e));
            }
            if (this.f1638f != 0 || this.f1639g != 0) {
                printWriter.print(str);
                printWriter.print("mPopEnterAnim=#");
                printWriter.print(Integer.toHexString(this.f1638f));
                printWriter.print(" mPopExitAnim=#");
                printWriter.println(Integer.toHexString(this.f1639g));
            }
            if (this.l != 0 || this.m != null) {
                printWriter.print(str);
                printWriter.print("mBreadCrumbTitleRes=#");
                printWriter.print(Integer.toHexString(this.l));
                printWriter.print(" mBreadCrumbTitleText=");
                printWriter.println(this.m);
            }
            if (this.n != 0 || this.o != null) {
                printWriter.print(str);
                printWriter.print("mBreadCrumbShortTitleRes=#");
                printWriter.print(Integer.toHexString(this.n));
                printWriter.print(" mBreadCrumbShortTitleText=");
                printWriter.println(this.o);
            }
        }
        if (this.f1635c.isEmpty()) {
            return;
        }
        printWriter.print(str);
        printWriter.println("Operations:");
        int size = this.f1635c.size();
        for (int i2 = 0; i2 < size; i2++) {
            x.a aVar = this.f1635c.get(i2);
            switch (aVar.f1642a) {
                case 0:
                    str2 = "NULL";
                    break;
                case 1:
                    str2 = "ADD";
                    break;
                case 2:
                    str2 = "REPLACE";
                    break;
                case 3:
                    str2 = "REMOVE";
                    break;
                case 4:
                    str2 = "HIDE";
                    break;
                case 5:
                    str2 = "SHOW";
                    break;
                case 6:
                    str2 = "DETACH";
                    break;
                case 7:
                    str2 = "ATTACH";
                    break;
                case 8:
                    str2 = "SET_PRIMARY_NAV";
                    break;
                case 9:
                    str2 = "UNSET_PRIMARY_NAV";
                    break;
                case 10:
                    str2 = "OP_SET_MAX_LIFECYCLE";
                    break;
                default:
                    str2 = "cmd=" + aVar.f1642a;
                    break;
            }
            printWriter.print(str);
            printWriter.print("  Op #");
            printWriter.print(i2);
            printWriter.print(": ");
            printWriter.print(str2);
            printWriter.print(" ");
            printWriter.println(aVar.f1643b);
            if (z) {
                if (aVar.f1644c != 0 || aVar.f1645d != 0) {
                    printWriter.print(str);
                    printWriter.print("enterAnim=#");
                    printWriter.print(Integer.toHexString(aVar.f1644c));
                    printWriter.print(" exitAnim=#");
                    printWriter.println(Integer.toHexString(aVar.f1645d));
                }
                if (aVar.f1646e != 0 || aVar.f1647f != 0) {
                    printWriter.print(str);
                    printWriter.print("popEnterAnim=#");
                    printWriter.print(Integer.toHexString(aVar.f1646e));
                    printWriter.print(" popExitAnim=#");
                    printWriter.println(Integer.toHexString(aVar.f1647f));
                }
            }
        }
    }
}
