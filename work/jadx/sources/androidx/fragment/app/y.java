package androidx.fragment.app;

import android.content.Context;
import android.graphics.Rect;
import android.os.Build;
import android.util.SparseArray;
import android.view.View;
import android.view.ViewGroup;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;

/* JADX INFO: compiled from: FragmentTransition.java */
/* JADX INFO: loaded from: classes.dex */
class y {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final int[] f1650a = {0, 3, 0, 1, 5, 4, 7, 6, 9, 8, 10};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    static final a0 f1651b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    static final a0 f1652c;

    /* JADX INFO: compiled from: FragmentTransition.java */
    class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f1653b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Fragment f1654c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ b.g.h.b f1655d;

        a(g gVar, Fragment fragment, b.g.h.b bVar) {
            this.f1653b = gVar;
            this.f1654c = fragment;
            this.f1655d = bVar;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f1653b.a(this.f1654c, this.f1655d);
        }
    }

    /* JADX INFO: compiled from: FragmentTransition.java */
    class b implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ArrayList f1656b;

        b(ArrayList arrayList) {
            this.f1656b = arrayList;
        }

        @Override // java.lang.Runnable
        public void run() {
            y.A(this.f1656b, 4);
        }
    }

    /* JADX INFO: compiled from: FragmentTransition.java */
    class c implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g f1657b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Fragment f1658c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ b.g.h.b f1659d;

        c(g gVar, Fragment fragment, b.g.h.b bVar) {
            this.f1657b = gVar;
            this.f1658c = fragment;
            this.f1659d = bVar;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f1657b.a(this.f1658c, this.f1659d);
        }
    }

    /* JADX INFO: compiled from: FragmentTransition.java */
    class d implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Object f1660b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ a0 f1661c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ View f1662d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        final /* synthetic */ Fragment f1663e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        final /* synthetic */ ArrayList f1664f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        final /* synthetic */ ArrayList f1665g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        final /* synthetic */ ArrayList f1666h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        final /* synthetic */ Object f1667i;

        d(Object obj, a0 a0Var, View view, Fragment fragment, ArrayList arrayList, ArrayList arrayList2, ArrayList arrayList3, Object obj2) {
            this.f1660b = obj;
            this.f1661c = a0Var;
            this.f1662d = view;
            this.f1663e = fragment;
            this.f1664f = arrayList;
            this.f1665g = arrayList2;
            this.f1666h = arrayList3;
            this.f1667i = obj2;
        }

        @Override // java.lang.Runnable
        public void run() {
            Object obj = this.f1660b;
            if (obj != null) {
                this.f1661c.p(obj, this.f1662d);
                this.f1665g.addAll(y.k(this.f1661c, this.f1660b, this.f1663e, this.f1664f, this.f1662d));
            }
            if (this.f1666h != null) {
                if (this.f1667i != null) {
                    ArrayList<View> arrayList = new ArrayList<>();
                    arrayList.add(this.f1662d);
                    this.f1661c.q(this.f1667i, this.f1666h, arrayList);
                }
                this.f1666h.clear();
                this.f1666h.add(this.f1662d);
            }
        }
    }

    /* JADX INFO: compiled from: FragmentTransition.java */
    class e implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Fragment f1668b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Fragment f1669c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ boolean f1670d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        final /* synthetic */ b.d.a f1671e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        final /* synthetic */ View f1672f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        final /* synthetic */ a0 f1673g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        final /* synthetic */ Rect f1674h;

        e(Fragment fragment, Fragment fragment2, boolean z, b.d.a aVar, View view, a0 a0Var, Rect rect) {
            this.f1668b = fragment;
            this.f1669c = fragment2;
            this.f1670d = z;
            this.f1671e = aVar;
            this.f1672f = view;
            this.f1673g = a0Var;
            this.f1674h = rect;
        }

        @Override // java.lang.Runnable
        public void run() {
            y.f(this.f1668b, this.f1669c, this.f1670d, this.f1671e, false);
            View view = this.f1672f;
            if (view != null) {
                this.f1673g.k(view, this.f1674h);
            }
        }
    }

    /* JADX INFO: compiled from: FragmentTransition.java */
    class f implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ a0 f1675b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ b.d.a f1676c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ Object f1677d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        final /* synthetic */ h f1678e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        final /* synthetic */ ArrayList f1679f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        final /* synthetic */ View f1680g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        final /* synthetic */ Fragment f1681h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        final /* synthetic */ Fragment f1682i;
        final /* synthetic */ boolean j;
        final /* synthetic */ ArrayList k;
        final /* synthetic */ Object l;
        final /* synthetic */ Rect m;

        f(a0 a0Var, b.d.a aVar, Object obj, h hVar, ArrayList arrayList, View view, Fragment fragment, Fragment fragment2, boolean z, ArrayList arrayList2, Object obj2, Rect rect) {
            this.f1675b = a0Var;
            this.f1676c = aVar;
            this.f1677d = obj;
            this.f1678e = hVar;
            this.f1679f = arrayList;
            this.f1680g = view;
            this.f1681h = fragment;
            this.f1682i = fragment2;
            this.j = z;
            this.k = arrayList2;
            this.l = obj2;
            this.m = rect;
        }

        @Override // java.lang.Runnable
        public void run() {
            b.d.a<String, View> aVarH = y.h(this.f1675b, this.f1676c, this.f1677d, this.f1678e);
            if (aVarH != null) {
                this.f1679f.addAll(aVarH.values());
                this.f1679f.add(this.f1680g);
            }
            y.f(this.f1681h, this.f1682i, this.j, aVarH, false);
            Object obj = this.f1677d;
            if (obj != null) {
                this.f1675b.A(obj, this.k, this.f1679f);
                View viewS = y.s(aVarH, this.f1678e, this.l, this.j);
                if (viewS != null) {
                    this.f1675b.k(viewS, this.m);
                }
            }
        }
    }

    /* JADX INFO: compiled from: FragmentTransition.java */
    interface g {
        void a(Fragment fragment, b.g.h.b bVar);

        void b(Fragment fragment, b.g.h.b bVar);
    }

    /* JADX INFO: compiled from: FragmentTransition.java */
    static class h {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Fragment f1683a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f1684b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public androidx.fragment.app.a f1685c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Fragment f1686d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f1687e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public androidx.fragment.app.a f1688f;

        h() {
        }
    }

    static {
        f1651b = Build.VERSION.SDK_INT >= 21 ? new z() : null;
        f1652c = w();
    }

    static void A(ArrayList<View> arrayList, int i2) {
        if (arrayList == null) {
            return;
        }
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            arrayList.get(size).setVisibility(i2);
        }
    }

    static void B(Context context, androidx.fragment.app.g gVar, ArrayList<androidx.fragment.app.a> arrayList, ArrayList<Boolean> arrayList2, int i2, int i3, boolean z, g gVar2) {
        ViewGroup viewGroup;
        SparseArray sparseArray = new SparseArray();
        for (int i4 = i2; i4 < i3; i4++) {
            androidx.fragment.app.a aVar = arrayList.get(i4);
            if (arrayList2.get(i4).booleanValue()) {
                e(aVar, sparseArray, z);
            } else {
                c(aVar, sparseArray, z);
            }
        }
        if (sparseArray.size() != 0) {
            View view = new View(context);
            int size = sparseArray.size();
            for (int i5 = 0; i5 < size; i5++) {
                int iKeyAt = sparseArray.keyAt(i5);
                b.d.a<String, String> aVarD = d(iKeyAt, arrayList, arrayList2, i2, i3);
                h hVar = (h) sparseArray.valueAt(i5);
                if (gVar.h() && (viewGroup = (ViewGroup) gVar.g(iKeyAt)) != null) {
                    if (z) {
                        o(viewGroup, hVar, view, aVarD, gVar2);
                    } else {
                        n(viewGroup, hVar, view, aVarD, gVar2);
                    }
                }
            }
        }
    }

    static boolean C() {
        return (f1651b == null && f1652c == null) ? false : true;
    }

    private static void a(ArrayList<View> arrayList, b.d.a<String, View> aVar, Collection<String> collection) {
        for (int size = aVar.size() - 1; size >= 0; size--) {
            View viewO = aVar.o(size);
            if (collection.contains(b.g.l.b0.M(viewO))) {
                arrayList.add(viewO);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:56:0x006e  */
    /* JADX WARN: Code duplicated, block: B:57:0x0070  */
    /* JADX WARN: Code duplicated, block: B:64:0x007f A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:65:0x0081  */
    /* JADX WARN: Code duplicated, block: B:66:0x0084  */
    /* JADX WARN: Code duplicated, block: B:70:0x008c  */
    /* JADX WARN: Code duplicated, block: B:71:0x008e  */
    private static void b(androidx.fragment.app.a aVar, x.a aVar2, SparseArray<h> sparseArray, boolean z, boolean z2) {
        int i2;
        boolean z3;
        boolean z4;
        boolean z5;
        View view;
        boolean z6;
        Fragment fragment = aVar2.f1643b;
        if (fragment == null || (i2 = fragment.z) == 0) {
            return;
        }
        int i3 = z ? f1650a[aVar2.f1642a] : aVar2.f1642a;
        boolean z7 = false;
        boolean z8 = true;
        if (i3 == 1) {
            if (z2) {
                z3 = fragment.O;
            } else if (!fragment.n || fragment.B) {
                z3 = false;
            } else {
                z3 = true;
            }
            z7 = z3;
            z4 = false;
            z5 = false;
        } else if (i3 == 3) {
            if (z2 ? !fragment.n || fragment.B : fragment.n || (view = fragment.J) == null || view.getVisibility() != 0 || fragment.Q < 0.0f) {
                z6 = false;
            } else {
                z6 = true;
            }
            z5 = z6;
            z4 = true;
            z8 = false;
        } else if (i3 != 4) {
            if (i3 != 5) {
                if (i3 != 6) {
                    if (i3 != 7) {
                        z4 = false;
                        z8 = false;
                    } else {
                        if (z2) {
                            z3 = fragment.O;
                        } else {
                            if (fragment.n) {
                            }
                            z3 = false;
                        }
                        z7 = z3;
                        z4 = false;
                    }
                }
                if (z2) {
                    z6 = false;
                } else {
                    z6 = false;
                }
                z5 = z6;
                z4 = true;
                z8 = false;
            } else {
                if (!z2) {
                    z3 = fragment.B;
                } else if (fragment.P && !fragment.B && fragment.n) {
                    z3 = true;
                } else {
                    z3 = false;
                }
                z7 = z3;
                z4 = false;
            }
            z5 = false;
        } else {
            if (!z2 ? !(!fragment.n || fragment.B) : fragment.P && fragment.n && fragment.B) {
                z6 = false;
            } else {
                z6 = true;
            }
            z5 = z6;
            z4 = true;
            z8 = false;
        }
        h hVarP = sparseArray.get(i2);
        if (z7) {
            hVarP = p(hVarP, sparseArray, i2);
            hVarP.f1683a = fragment;
            hVarP.f1684b = z;
            hVarP.f1685c = aVar;
        }
        if (!z2 && z8) {
            if (hVarP != null && hVarP.f1686d == fragment) {
                hVarP.f1686d = null;
            }
            if (!aVar.r) {
                n nVar = aVar.t;
                nVar.q0().p(nVar.v(fragment));
                nVar.O0(fragment);
            }
        }
        if (z5 && (hVarP == null || hVarP.f1686d == null)) {
            hVarP = p(hVarP, sparseArray, i2);
            hVarP.f1686d = fragment;
            hVarP.f1687e = z;
            hVarP.f1688f = aVar;
        }
        if (z2 || !z4 || hVarP == null || hVarP.f1683a != fragment) {
            return;
        }
        hVarP.f1683a = null;
    }

    public static void c(androidx.fragment.app.a aVar, SparseArray<h> sparseArray, boolean z) {
        int size = aVar.f1635c.size();
        for (int i2 = 0; i2 < size; i2++) {
            b(aVar, aVar.f1635c.get(i2), sparseArray, false, z);
        }
    }

    private static b.d.a<String, String> d(int i2, ArrayList<androidx.fragment.app.a> arrayList, ArrayList<Boolean> arrayList2, int i3, int i4) {
        ArrayList<String> arrayList3;
        ArrayList<String> arrayList4;
        b.d.a<String, String> aVar = new b.d.a<>();
        for (int i5 = i4 - 1; i5 >= i3; i5--) {
            androidx.fragment.app.a aVar2 = arrayList.get(i5);
            if (aVar2.E(i2)) {
                boolean zBooleanValue = arrayList2.get(i5).booleanValue();
                ArrayList<String> arrayList5 = aVar2.p;
                if (arrayList5 != null) {
                    int size = arrayList5.size();
                    if (zBooleanValue) {
                        arrayList3 = aVar2.p;
                        arrayList4 = aVar2.q;
                    } else {
                        ArrayList<String> arrayList6 = aVar2.p;
                        arrayList3 = aVar2.q;
                        arrayList4 = arrayList6;
                    }
                    for (int i6 = 0; i6 < size; i6++) {
                        String str = arrayList4.get(i6);
                        String str2 = arrayList3.get(i6);
                        String strRemove = aVar.remove(str2);
                        if (strRemove != null) {
                            aVar.put(str, strRemove);
                        } else {
                            aVar.put(str, str2);
                        }
                    }
                }
            }
        }
        return aVar;
    }

    public static void e(androidx.fragment.app.a aVar, SparseArray<h> sparseArray, boolean z) {
        if (aVar.t.n0().h()) {
            for (int size = aVar.f1635c.size() - 1; size >= 0; size--) {
                b(aVar, aVar.f1635c.get(size), sparseArray, true, z);
            }
        }
    }

    static void f(Fragment fragment, Fragment fragment2, boolean z, b.d.a<String, View> aVar, boolean z2) {
        if ((z ? fragment2.y() : fragment.y()) != null) {
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            int size = aVar == null ? 0 : aVar.size();
            for (int i2 = 0; i2 < size; i2++) {
                arrayList2.add(aVar.k(i2));
                arrayList.add(aVar.o(i2));
            }
            if (!z2) {
                throw null;
            }
            throw null;
        }
    }

    private static boolean g(a0 a0Var, List<Object> list) {
        int size = list.size();
        for (int i2 = 0; i2 < size; i2++) {
            if (!a0Var.e(list.get(i2))) {
                return false;
            }
        }
        return true;
    }

    static b.d.a<String, View> h(a0 a0Var, b.d.a<String, String> aVar, Object obj, h hVar) {
        androidx.core.app.n nVarY;
        ArrayList<String> arrayList;
        Fragment fragment = hVar.f1683a;
        View viewA0 = fragment.a0();
        if (aVar.isEmpty() || obj == null || viewA0 == null) {
            aVar.clear();
            return null;
        }
        b.d.a<String, View> aVar2 = new b.d.a<>();
        a0Var.j(aVar2, viewA0);
        androidx.fragment.app.a aVar3 = hVar.f1685c;
        if (hVar.f1684b) {
            nVarY = fragment.B();
            arrayList = aVar3.p;
        } else {
            nVarY = fragment.y();
            arrayList = aVar3.q;
        }
        if (arrayList != null) {
            aVar2.q(arrayList);
            aVar2.q(aVar.values());
        }
        if (nVarY != null) {
            throw null;
        }
        x(aVar, aVar2);
        return aVar2;
    }

    private static b.d.a<String, View> i(a0 a0Var, b.d.a<String, String> aVar, Object obj, h hVar) {
        androidx.core.app.n nVarB;
        ArrayList<String> arrayList;
        if (aVar.isEmpty() || obj == null) {
            aVar.clear();
            return null;
        }
        Fragment fragment = hVar.f1686d;
        b.d.a<String, View> aVar2 = new b.d.a<>();
        a0Var.j(aVar2, fragment.w1());
        androidx.fragment.app.a aVar3 = hVar.f1688f;
        if (hVar.f1687e) {
            nVarB = fragment.y();
            arrayList = aVar3.q;
        } else {
            nVarB = fragment.B();
            arrayList = aVar3.p;
        }
        if (arrayList != null) {
            aVar2.q(arrayList);
        }
        if (nVarB != null) {
            throw null;
        }
        aVar.q(aVar2.keySet());
        return aVar2;
    }

    private static a0 j(Fragment fragment, Fragment fragment2) {
        ArrayList arrayList = new ArrayList();
        if (fragment != null) {
            Object objA = fragment.A();
            if (objA != null) {
                arrayList.add(objA);
            }
            Object objS = fragment.S();
            if (objS != null) {
                arrayList.add(objS);
            }
            Object objU = fragment.U();
            if (objU != null) {
                arrayList.add(objU);
            }
        }
        if (fragment2 != null) {
            Object objX = fragment2.x();
            if (objX != null) {
                arrayList.add(objX);
            }
            Object objQ = fragment2.Q();
            if (objQ != null) {
                arrayList.add(objQ);
            }
            Object objT = fragment2.T();
            if (objT != null) {
                arrayList.add(objT);
            }
        }
        if (arrayList.isEmpty()) {
            return null;
        }
        a0 a0Var = f1651b;
        if (a0Var != null && g(a0Var, arrayList)) {
            return a0Var;
        }
        a0 a0Var2 = f1652c;
        if (a0Var2 != null && g(a0Var2, arrayList)) {
            return a0Var2;
        }
        if (a0Var == null && a0Var2 == null) {
            return null;
        }
        throw new IllegalArgumentException("Invalid Transition types");
    }

    static ArrayList<View> k(a0 a0Var, Object obj, Fragment fragment, ArrayList<View> arrayList, View view) {
        if (obj == null) {
            return null;
        }
        ArrayList<View> arrayList2 = new ArrayList<>();
        View viewA0 = fragment.a0();
        if (viewA0 != null) {
            a0Var.f(arrayList2, viewA0);
        }
        if (arrayList != null) {
            arrayList2.removeAll(arrayList);
        }
        if (arrayList2.isEmpty()) {
            return arrayList2;
        }
        arrayList2.add(view);
        a0Var.b(obj, arrayList2);
        return arrayList2;
    }

    private static Object l(a0 a0Var, ViewGroup viewGroup, View view, b.d.a<String, String> aVar, h hVar, ArrayList<View> arrayList, ArrayList<View> arrayList2, Object obj, Object obj2) {
        Object obj3;
        Rect rect;
        Fragment fragment = hVar.f1683a;
        Fragment fragment2 = hVar.f1686d;
        if (fragment == null || fragment2 == null) {
            return null;
        }
        boolean z = hVar.f1684b;
        Object objT = aVar.isEmpty() ? null : t(a0Var, fragment, fragment2, z);
        b.d.a<String, View> aVarI = i(a0Var, aVar, objT, hVar);
        if (aVar.isEmpty()) {
            obj3 = null;
        } else {
            arrayList.addAll(aVarI.values());
            obj3 = objT;
        }
        if (obj == null && obj2 == null && obj3 == null) {
            return null;
        }
        f(fragment, fragment2, z, aVarI, true);
        if (obj3 != null) {
            rect = new Rect();
            a0Var.z(obj3, view, arrayList);
            z(a0Var, obj3, obj2, aVarI, hVar.f1687e, hVar.f1688f);
            if (obj != null) {
                a0Var.u(obj, rect);
            }
        } else {
            rect = null;
        }
        b.g.l.y.a(viewGroup, new f(a0Var, aVar, obj3, hVar, arrayList2, view, fragment, fragment2, z, arrayList, obj, rect));
        return obj3;
    }

    private static Object m(a0 a0Var, ViewGroup viewGroup, View view, b.d.a<String, String> aVar, h hVar, ArrayList<View> arrayList, ArrayList<View> arrayList2, Object obj, Object obj2) {
        Object obj3;
        View view2;
        Rect rect;
        Fragment fragment = hVar.f1683a;
        Fragment fragment2 = hVar.f1686d;
        if (fragment != null) {
            fragment.w1().setVisibility(0);
        }
        if (fragment == null || fragment2 == null) {
            return null;
        }
        boolean z = hVar.f1684b;
        Object objT = aVar.isEmpty() ? null : t(a0Var, fragment, fragment2, z);
        b.d.a<String, View> aVarI = i(a0Var, aVar, objT, hVar);
        b.d.a<String, View> aVarH = h(a0Var, aVar, objT, hVar);
        if (aVar.isEmpty()) {
            if (aVarI != null) {
                aVarI.clear();
            }
            if (aVarH != null) {
                aVarH.clear();
            }
            obj3 = null;
        } else {
            a(arrayList, aVarI, aVar.keySet());
            a(arrayList2, aVarH, aVar.values());
            obj3 = objT;
        }
        if (obj == null && obj2 == null && obj3 == null) {
            return null;
        }
        f(fragment, fragment2, z, aVarI, true);
        if (obj3 != null) {
            arrayList2.add(view);
            a0Var.z(obj3, view, arrayList);
            z(a0Var, obj3, obj2, aVarI, hVar.f1687e, hVar.f1688f);
            Rect rect2 = new Rect();
            View viewS = s(aVarH, hVar, obj, z);
            if (viewS != null) {
                a0Var.u(obj, rect2);
            }
            rect = rect2;
            view2 = viewS;
        } else {
            view2 = null;
            rect = null;
        }
        b.g.l.y.a(viewGroup, new e(fragment, fragment2, z, aVarH, view2, a0Var, rect));
        return obj3;
    }

    private static void n(ViewGroup viewGroup, h hVar, View view, b.d.a<String, String> aVar, g gVar) {
        Object obj;
        Fragment fragment = hVar.f1683a;
        Fragment fragment2 = hVar.f1686d;
        a0 a0VarJ = j(fragment2, fragment);
        if (a0VarJ == null) {
            return;
        }
        boolean z = hVar.f1684b;
        boolean z2 = hVar.f1687e;
        Object objQ = q(a0VarJ, fragment, z);
        Object objR = r(a0VarJ, fragment2, z2);
        ArrayList arrayList = new ArrayList();
        ArrayList<View> arrayList2 = new ArrayList<>();
        Object objL = l(a0VarJ, viewGroup, view, aVar, hVar, arrayList, arrayList2, objQ, objR);
        if (objQ == null && objL == null) {
            obj = objR;
            if (obj == null) {
                return;
            }
        } else {
            obj = objR;
        }
        ArrayList<View> arrayListK = k(a0VarJ, obj, fragment2, arrayList, view);
        if (arrayListK == null || arrayListK.isEmpty()) {
            obj = null;
        }
        Object obj2 = obj;
        a0VarJ.a(objQ, view);
        Object objU = u(a0VarJ, objQ, obj2, objL, fragment, hVar.f1684b);
        if (fragment2 != null && arrayListK != null && (arrayListK.size() > 0 || arrayList.size() > 0)) {
            b.g.h.b bVar = new b.g.h.b();
            gVar.b(fragment2, bVar);
            a0VarJ.w(fragment2, objU, bVar, new c(gVar, fragment2, bVar));
        }
        if (objU != null) {
            ArrayList<View> arrayList3 = new ArrayList<>();
            a0VarJ.t(objU, objQ, arrayList3, obj2, arrayListK, objL, arrayList2);
            y(a0VarJ, viewGroup, fragment, view, arrayList2, objQ, arrayList3, obj2, arrayListK);
            a0VarJ.x(viewGroup, arrayList2, aVar);
            a0VarJ.c(viewGroup, objU);
            a0VarJ.s(viewGroup, arrayList2, aVar);
        }
    }

    private static void o(ViewGroup viewGroup, h hVar, View view, b.d.a<String, String> aVar, g gVar) {
        Object obj;
        Fragment fragment = hVar.f1683a;
        Fragment fragment2 = hVar.f1686d;
        a0 a0VarJ = j(fragment2, fragment);
        if (a0VarJ == null) {
            return;
        }
        boolean z = hVar.f1684b;
        boolean z2 = hVar.f1687e;
        ArrayList<View> arrayList = new ArrayList<>();
        ArrayList<View> arrayList2 = new ArrayList<>();
        Object objQ = q(a0VarJ, fragment, z);
        Object objR = r(a0VarJ, fragment2, z2);
        Object objM = m(a0VarJ, viewGroup, view, aVar, hVar, arrayList2, arrayList, objQ, objR);
        if (objQ == null && objM == null) {
            obj = objR;
            if (obj == null) {
                return;
            }
        } else {
            obj = objR;
        }
        ArrayList<View> arrayListK = k(a0VarJ, obj, fragment2, arrayList2, view);
        ArrayList<View> arrayListK2 = k(a0VarJ, objQ, fragment, arrayList, view);
        A(arrayListK2, 4);
        Object objU = u(a0VarJ, objQ, obj, objM, fragment, z);
        if (fragment2 != null && arrayListK != null && (arrayListK.size() > 0 || arrayList2.size() > 0)) {
            b.g.h.b bVar = new b.g.h.b();
            gVar.b(fragment2, bVar);
            a0VarJ.w(fragment2, objU, bVar, new a(gVar, fragment2, bVar));
        }
        if (objU != null) {
            v(a0VarJ, obj, fragment2, arrayListK);
            ArrayList<String> arrayListO = a0VarJ.o(arrayList);
            a0VarJ.t(objU, objQ, arrayListK2, obj, arrayListK, objM, arrayList);
            a0VarJ.c(viewGroup, objU);
            a0VarJ.y(viewGroup, arrayList2, arrayList, arrayListO, aVar);
            A(arrayListK2, 0);
            a0VarJ.A(objM, arrayList2, arrayList);
        }
    }

    private static h p(h hVar, SparseArray<h> sparseArray, int i2) {
        if (hVar != null) {
            return hVar;
        }
        h hVar2 = new h();
        sparseArray.put(i2, hVar2);
        return hVar2;
    }

    private static Object q(a0 a0Var, Fragment fragment, boolean z) {
        if (fragment == null) {
            return null;
        }
        return a0Var.g(z ? fragment.Q() : fragment.x());
    }

    private static Object r(a0 a0Var, Fragment fragment, boolean z) {
        if (fragment == null) {
            return null;
        }
        return a0Var.g(z ? fragment.S() : fragment.A());
    }

    static View s(b.d.a<String, View> aVar, h hVar, Object obj, boolean z) {
        ArrayList<String> arrayList;
        androidx.fragment.app.a aVar2 = hVar.f1685c;
        if (obj == null || aVar == null || (arrayList = aVar2.p) == null || arrayList.isEmpty()) {
            return null;
        }
        return aVar.get(z ? aVar2.p.get(0) : aVar2.q.get(0));
    }

    private static Object t(a0 a0Var, Fragment fragment, Fragment fragment2, boolean z) {
        if (fragment == null || fragment2 == null) {
            return null;
        }
        return a0Var.B(a0Var.g(z ? fragment2.U() : fragment.T()));
    }

    private static Object u(a0 a0Var, Object obj, Object obj2, Object obj3, Fragment fragment, boolean z) {
        boolean zQ;
        if (obj == null || obj2 == null || fragment == null) {
            zQ = true;
        } else {
            zQ = z ? fragment.q() : fragment.p();
        }
        return zQ ? a0Var.n(obj2, obj, obj3) : a0Var.m(obj2, obj, obj3);
    }

    private static void v(a0 a0Var, Object obj, Fragment fragment, ArrayList<View> arrayList) {
        if (fragment != null && obj != null && fragment.n && fragment.B && fragment.P) {
            fragment.F1(true);
            a0Var.r(obj, fragment.a0(), arrayList);
            b.g.l.y.a(fragment.I, new b(arrayList));
        }
    }

    private static a0 w() {
        try {
            return (a0) Class.forName("b.s.e").getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
        } catch (Exception unused) {
            return null;
        }
    }

    static void x(b.d.a<String, String> aVar, b.d.a<String, View> aVar2) {
        for (int size = aVar.size() - 1; size >= 0; size--) {
            if (!aVar2.containsKey(aVar.o(size))) {
                aVar.m(size);
            }
        }
    }

    private static void y(a0 a0Var, ViewGroup viewGroup, Fragment fragment, View view, ArrayList<View> arrayList, Object obj, ArrayList<View> arrayList2, Object obj2, ArrayList<View> arrayList3) {
        b.g.l.y.a(viewGroup, new d(obj, a0Var, view, fragment, arrayList, arrayList2, arrayList3, obj2));
    }

    private static void z(a0 a0Var, Object obj, Object obj2, b.d.a<String, View> aVar, boolean z, androidx.fragment.app.a aVar2) {
        ArrayList<String> arrayList = aVar2.p;
        if (arrayList == null || arrayList.isEmpty()) {
            return;
        }
        View view = aVar.get(z ? aVar2.q.get(0) : aVar2.p.get(0));
        a0Var.v(obj, view);
        if (obj2 != null) {
            a0Var.v(obj2, view);
        }
    }
}
