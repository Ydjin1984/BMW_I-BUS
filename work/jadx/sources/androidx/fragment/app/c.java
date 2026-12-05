package androidx.fragment.app;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.content.Context;
import android.graphics.Rect;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: DefaultSpecialEffectsController.java */
/* JADX INFO: loaded from: classes.dex */
class c extends d0 {

    /* JADX INFO: compiled from: DefaultSpecialEffectsController.java */
    static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f1444a;

        static {
            int[] iArr = new int[d0.e.c.values().length];
            f1444a = iArr;
            try {
                iArr[d0.e.c.GONE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f1444a[d0.e.c.INVISIBLE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f1444a[d0.e.c.REMOVED.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f1444a[d0.e.c.VISIBLE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    /* JADX INFO: compiled from: DefaultSpecialEffectsController.java */
    class b implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ List f1445b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ d0.e f1446c;

        b(List list, d0.e eVar) {
            this.f1445b = list;
            this.f1446c = eVar;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (this.f1445b.contains(this.f1446c)) {
                this.f1445b.remove(this.f1446c);
                c.this.s(this.f1446c);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.fragment.app.c$c, reason: collision with other inner class name */
    /* JADX INFO: compiled from: DefaultSpecialEffectsController.java */
    class C0027c extends AnimatorListenerAdapter {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ ViewGroup f1448a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ View f1449b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ boolean f1450c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ d0.e f1451d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        final /* synthetic */ k f1452e;

        C0027c(ViewGroup viewGroup, View view, boolean z, d0.e eVar, k kVar) {
            this.f1448a = viewGroup;
            this.f1449b = view;
            this.f1450c = z;
            this.f1451d = eVar;
            this.f1452e = kVar;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            this.f1448a.endViewTransition(this.f1449b);
            if (this.f1450c) {
                this.f1451d.e().a(this.f1449b);
            }
            this.f1452e.a();
        }
    }

    /* JADX INFO: compiled from: DefaultSpecialEffectsController.java */
    class d implements b.g.h.b.InterfaceC0048b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ Animator f1454a;

        d(Animator animator) {
            this.f1454a = animator;
        }

        @Override // b.g.h.b.InterfaceC0048b
        public void a() {
            this.f1454a.end();
        }
    }

    /* JADX INFO: compiled from: DefaultSpecialEffectsController.java */
    class e implements Animation.AnimationListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ ViewGroup f1456a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ View f1457b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ k f1458c;

        /* JADX INFO: compiled from: DefaultSpecialEffectsController.java */
        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                e eVar = e.this;
                eVar.f1456a.endViewTransition(eVar.f1457b);
                e.this.f1458c.a();
            }
        }

        e(ViewGroup viewGroup, View view, k kVar) {
            this.f1456a = viewGroup;
            this.f1457b = view;
            this.f1458c = kVar;
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationEnd(Animation animation) {
            this.f1456a.post(new a());
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationRepeat(Animation animation) {
        }

        @Override // android.view.animation.Animation.AnimationListener
        public void onAnimationStart(Animation animation) {
        }
    }

    /* JADX INFO: compiled from: DefaultSpecialEffectsController.java */
    class f implements b.g.h.b.InterfaceC0048b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ View f1461a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ViewGroup f1462b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ k f1463c;

        f(View view, ViewGroup viewGroup, k kVar) {
            this.f1461a = view;
            this.f1462b = viewGroup;
            this.f1463c = kVar;
        }

        @Override // b.g.h.b.InterfaceC0048b
        public void a() {
            this.f1461a.clearAnimation();
            this.f1462b.endViewTransition(this.f1461a);
            this.f1463c.a();
        }
    }

    /* JADX INFO: compiled from: DefaultSpecialEffectsController.java */
    class g implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ d0.e f1465b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ d0.e f1466c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ boolean f1467d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        final /* synthetic */ b.d.a f1468e;

        g(d0.e eVar, d0.e eVar2, boolean z, b.d.a aVar) {
            this.f1465b = eVar;
            this.f1466c = eVar2;
            this.f1467d = z;
            this.f1468e = aVar;
        }

        @Override // java.lang.Runnable
        public void run() {
            y.f(this.f1465b.f(), this.f1466c.f(), this.f1467d, this.f1468e, false);
        }
    }

    /* JADX INFO: compiled from: DefaultSpecialEffectsController.java */
    class h implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ a0 f1470b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ View f1471c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ Rect f1472d;

        h(a0 a0Var, View view, Rect rect) {
            this.f1470b = a0Var;
            this.f1471c = view;
            this.f1472d = rect;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f1470b.k(this.f1471c, this.f1472d);
        }
    }

    /* JADX INFO: compiled from: DefaultSpecialEffectsController.java */
    class i implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ArrayList f1474b;

        i(ArrayList arrayList) {
            this.f1474b = arrayList;
        }

        @Override // java.lang.Runnable
        public void run() {
            y.A(this.f1474b, 4);
        }
    }

    /* JADX INFO: compiled from: DefaultSpecialEffectsController.java */
    class j implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ m f1476b;

        j(m mVar) {
            this.f1476b = mVar;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f1476b.a();
        }
    }

    /* JADX INFO: compiled from: DefaultSpecialEffectsController.java */
    private static class k extends l {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private boolean f1478c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private boolean f1479d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private androidx.fragment.app.f.d f1480e;

        k(d0.e eVar, b.g.h.b bVar, boolean z) {
            super(eVar, bVar);
            this.f1479d = false;
            this.f1478c = z;
        }

        androidx.fragment.app.f.d e(Context context) {
            if (this.f1479d) {
                return this.f1480e;
            }
            androidx.fragment.app.f.d dVarC = androidx.fragment.app.f.c(context, b().f(), b().e() == d0.e.c.VISIBLE, this.f1478c);
            this.f1480e = dVarC;
            this.f1479d = true;
            return dVarC;
        }
    }

    /* JADX INFO: compiled from: DefaultSpecialEffectsController.java */
    private static class l {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final d0.e f1481a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final b.g.h.b f1482b;

        l(d0.e eVar, b.g.h.b bVar) {
            this.f1481a = eVar;
            this.f1482b = bVar;
        }

        void a() {
            this.f1481a.d(this.f1482b);
        }

        d0.e b() {
            return this.f1481a;
        }

        b.g.h.b c() {
            return this.f1482b;
        }

        boolean d() {
            d0.e.c cVar;
            d0.e.c cVarD = d0.e.c.d(this.f1481a.f().J);
            d0.e.c cVarE = this.f1481a.e();
            return cVarD == cVarE || !(cVarD == (cVar = d0.e.c.VISIBLE) || cVarE == cVar);
        }
    }

    /* JADX INFO: compiled from: DefaultSpecialEffectsController.java */
    private static class m extends l {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final Object f1483c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final boolean f1484d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final Object f1485e;

        m(d0.e eVar, b.g.h.b bVar, boolean z, boolean z2) {
            super(eVar, bVar);
            if (eVar.e() == d0.e.c.VISIBLE) {
                this.f1483c = z ? eVar.f().Q() : eVar.f().x();
                this.f1484d = z ? eVar.f().q() : eVar.f().p();
            } else {
                this.f1483c = z ? eVar.f().S() : eVar.f().A();
                this.f1484d = true;
            }
            if (!z2) {
                this.f1485e = null;
            } else if (z) {
                this.f1485e = eVar.f().U();
            } else {
                this.f1485e = eVar.f().T();
            }
        }

        private a0 f(Object obj) {
            if (obj == null) {
                return null;
            }
            a0 a0Var = y.f1651b;
            if (a0Var != null && a0Var.e(obj)) {
                return a0Var;
            }
            a0 a0Var2 = y.f1652c;
            if (a0Var2 != null && a0Var2.e(obj)) {
                return a0Var2;
            }
            throw new IllegalArgumentException("Transition " + obj + " for fragment " + b().f() + " is not a valid framework Transition or AndroidX Transition");
        }

        a0 e() {
            a0 a0VarF = f(this.f1483c);
            a0 a0VarF2 = f(this.f1485e);
            if (a0VarF == null || a0VarF2 == null || a0VarF == a0VarF2) {
                return a0VarF != null ? a0VarF : a0VarF2;
            }
            throw new IllegalArgumentException("Mixing framework transitions and AndroidX transitions is not allowed. Fragment " + b().f() + " returned Transition " + this.f1483c + " which uses a different Transition  type than its shared element transition " + this.f1485e);
        }

        public Object g() {
            return this.f1485e;
        }

        Object h() {
            return this.f1483c;
        }

        public boolean i() {
            return this.f1485e != null;
        }

        boolean j() {
            return this.f1484d;
        }
    }

    c(ViewGroup viewGroup) {
        super(viewGroup);
    }

    private void w(List<k> list, List<d0.e> list2, boolean z, Map<d0.e, Boolean> map) {
        ViewGroup viewGroupM = m();
        Context context = viewGroupM.getContext();
        ArrayList<k> arrayList = new ArrayList();
        boolean z2 = false;
        for (k kVar : list) {
            if (kVar.d()) {
                kVar.a();
            } else {
                androidx.fragment.app.f.d dVarE = kVar.e(context);
                if (dVarE == null) {
                    kVar.a();
                } else {
                    Animator animator = dVarE.f1538b;
                    if (animator == null) {
                        arrayList.add(kVar);
                    } else {
                        d0.e eVarB = kVar.b();
                        Fragment fragmentF = eVarB.f();
                        if (Boolean.TRUE.equals(map.get(eVarB))) {
                            if (n.E0(2)) {
                                Log.v("FragmentManager", "Ignoring Animator set on " + fragmentF + " as this Fragment was involved in a Transition.");
                            }
                            kVar.a();
                        } else {
                            boolean z3 = eVarB.e() == d0.e.c.GONE;
                            if (z3) {
                                list2.remove(eVarB);
                            }
                            View view = fragmentF.J;
                            viewGroupM.startViewTransition(view);
                            animator.addListener(new C0027c(viewGroupM, view, z3, eVarB, kVar));
                            animator.setTarget(view);
                            animator.start();
                            kVar.c().c(new d(animator));
                            z2 = true;
                        }
                    }
                }
            }
        }
        for (k kVar2 : arrayList) {
            d0.e eVarB2 = kVar2.b();
            Fragment fragmentF2 = eVarB2.f();
            if (z) {
                if (n.E0(2)) {
                    Log.v("FragmentManager", "Ignoring Animation set on " + fragmentF2 + " as Animations cannot run alongside Transitions.");
                }
                kVar2.a();
            } else if (z2) {
                if (n.E0(2)) {
                    Log.v("FragmentManager", "Ignoring Animation set on " + fragmentF2 + " as Animations cannot run alongside Animators.");
                }
                kVar2.a();
            } else {
                View view2 = fragmentF2.J;
                Animation animation = (Animation) b.g.k.h.f(((androidx.fragment.app.f.d) b.g.k.h.f(kVar2.e(context))).f1537a);
                if (eVarB2.e() != d0.e.c.REMOVED) {
                    view2.startAnimation(animation);
                    kVar2.a();
                } else {
                    viewGroupM.startViewTransition(view2);
                    androidx.fragment.app.f.e eVar = new androidx.fragment.app.f.e(animation, viewGroupM, view2);
                    eVar.setAnimationListener(new e(viewGroupM, view2, kVar2));
                    view2.startAnimation(eVar);
                }
                kVar2.c().c(new f(view2, viewGroupM, kVar2));
            }
        }
    }

    private Map<d0.e, Boolean> x(List<m> list, List<d0.e> list2, boolean z, d0.e eVar, d0.e eVar2) {
        Iterator<m> it;
        View view;
        Object obj;
        ArrayList<View> arrayList;
        Object obj2;
        ArrayList<View> arrayList2;
        d0.e eVar3;
        d0.e eVar4;
        View view2;
        Object objN;
        ArrayList<View> arrayList3;
        c cVar;
        d0.e eVar5;
        d0.e eVar6;
        View view3;
        androidx.core.app.n nVarY;
        androidx.core.app.n nVarB;
        View view4;
        c cVar2 = this;
        d0.e eVar7 = eVar;
        d0.e eVar8 = eVar2;
        HashMap map = new HashMap();
        a0 a0Var = null;
        for (m mVar : list) {
            if (!mVar.d()) {
                a0 a0VarE = mVar.e();
                if (a0Var == null) {
                    a0Var = a0VarE;
                } else if (a0VarE != null && a0Var != a0VarE) {
                    throw new IllegalArgumentException("Mixing framework transitions and AndroidX transitions is not allowed. Fragment " + mVar.b().f() + " returned Transition " + mVar.h() + " which uses a different Transition  type than other Fragments.");
                }
            }
        }
        if (a0Var == null) {
            for (m mVar2 : list) {
                map.put(mVar2.b(), Boolean.FALSE);
                mVar2.a();
            }
            return map;
        }
        View view5 = new View(m().getContext());
        Rect rect = new Rect();
        ArrayList<View> arrayList4 = new ArrayList<>();
        ArrayList<View> arrayList5 = new ArrayList<>();
        b.d.a aVar = new b.d.a();
        Object obj3 = null;
        View view6 = null;
        boolean z2 = false;
        for (m mVar3 : list) {
            if (!mVar3.i() || eVar7 == null || eVar8 == null) {
                arrayList3 = arrayList5;
                cVar = cVar2;
                eVar5 = eVar7;
                eVar6 = eVar8;
                view3 = view5;
                view6 = view6;
            } else {
                Object objB = a0Var.B(a0Var.g(mVar3.g()));
                ArrayList<String> arrayListV = eVar2.f().V();
                ArrayList<String> arrayListV2 = eVar.f().V();
                ArrayList<String> arrayListW = eVar.f().W();
                View view7 = view6;
                int i2 = 0;
                while (i2 < arrayListW.size()) {
                    int iIndexOf = arrayListV.indexOf(arrayListW.get(i2));
                    ArrayList<String> arrayList6 = arrayListW;
                    if (iIndexOf != -1) {
                        arrayListV.set(iIndexOf, arrayListV2.get(i2));
                    }
                    i2++;
                    arrayListW = arrayList6;
                }
                ArrayList<String> arrayListW2 = eVar2.f().W();
                if (z == 0) {
                    nVarY = eVar.f().B();
                    nVarB = eVar2.f().y();
                } else {
                    nVarY = eVar.f().y();
                    nVarB = eVar2.f().B();
                }
                int i3 = 0;
                for (int size = arrayListV.size(); i3 < size; size = size) {
                    aVar.put(arrayListV.get(i3), arrayListW2.get(i3));
                    i3++;
                }
                b.d.a<String, View> aVar2 = new b.d.a<>();
                cVar2.u(aVar2, eVar.f().J);
                aVar2.q(arrayListV);
                if (nVarY != null) {
                    throw null;
                }
                aVar.q(aVar2.keySet());
                b.d.a<String, View> aVar3 = new b.d.a<>();
                cVar2.u(aVar3, eVar2.f().J);
                aVar3.q(arrayListW2);
                aVar3.q(aVar.values());
                if (nVarB != null) {
                    throw null;
                }
                y.x(aVar, aVar3);
                cVar2.v(aVar2, aVar.keySet());
                cVar2.v(aVar3, aVar.values());
                if (aVar.isEmpty()) {
                    arrayList4.clear();
                    arrayList5.clear();
                    eVar5 = eVar;
                    arrayList3 = arrayList5;
                    cVar = cVar2;
                    view3 = view5;
                    view6 = view7;
                    obj3 = null;
                    eVar6 = eVar2;
                } else {
                    y.f(eVar2.f(), eVar.f(), z, aVar2, true);
                    HashMap map2 = map;
                    View view8 = view5;
                    ArrayList<View> arrayList7 = arrayList5;
                    b.g.l.y.a(m(), new g(eVar2, eVar, z, aVar3));
                    arrayList4.addAll(aVar2.values());
                    if (arrayListV.isEmpty()) {
                        view6 = view7;
                    } else {
                        View view9 = aVar2.get(arrayListV.get(0));
                        a0Var.v(objB, view9);
                        view6 = view9;
                    }
                    arrayList3 = arrayList7;
                    arrayList3.addAll(aVar3.values());
                    if (arrayListW2.isEmpty() || (view4 = aVar3.get(arrayListW2.get(0))) == null) {
                        cVar = this;
                    } else {
                        cVar = this;
                        b.g.l.y.a(m(), cVar.new h(a0Var, view4, rect));
                        z2 = true;
                    }
                    a0Var.z(objB, view8, arrayList4);
                    view3 = view8;
                    a0Var.t(objB, null, null, null, null, objB, arrayList3);
                    Boolean bool = Boolean.TRUE;
                    eVar5 = eVar;
                    map = map2;
                    map.put(eVar5, bool);
                    eVar6 = eVar2;
                    map.put(eVar6, bool);
                    obj3 = objB;
                }
            }
            arrayList4 = arrayList4;
            cVar2 = cVar;
            rect = rect;
            view5 = view3;
            eVar8 = eVar6;
            aVar = aVar;
            arrayList5 = arrayList3;
            eVar7 = eVar5;
            a0Var = a0Var;
        }
        View view10 = view6;
        b.d.a aVar4 = aVar;
        ArrayList<View> arrayList8 = arrayList5;
        c cVar3 = cVar2;
        d0.e eVar9 = eVar7;
        ArrayList<View> arrayList9 = arrayList4;
        Rect rect2 = rect;
        a0 a0Var2 = a0Var;
        d0.e eVar10 = eVar8;
        View view11 = view5;
        ArrayList arrayList10 = new ArrayList();
        Iterator<m> it2 = list.iterator();
        Object obj4 = null;
        Object objN2 = null;
        while (it2.hasNext()) {
            m next = it2.next();
            if (next.d()) {
                map.put(next.b(), Boolean.FALSE);
                next.a();
            } else {
                Object objG = a0Var2.g(next.h());
                d0.e eVarB = next.b();
                boolean z3 = obj3 != null && (eVarB == eVar9 || eVarB == eVar10);
                if (objG == null) {
                    if (!z3) {
                        map.put(eVarB, Boolean.FALSE);
                        next.a();
                    }
                    arrayList2 = arrayList8;
                    arrayList = arrayList9;
                    it = it2;
                    view = view11;
                    objN = obj4;
                    eVar3 = eVar10;
                    view2 = view10;
                } else {
                    it = it2;
                    ArrayList<View> arrayList11 = new ArrayList<>();
                    Object obj5 = obj4;
                    cVar3.t(arrayList11, eVarB.f().J);
                    if (z3) {
                        if (eVarB == eVar9) {
                            arrayList11.removeAll(arrayList9);
                        } else {
                            arrayList11.removeAll(arrayList8);
                        }
                    }
                    if (arrayList11.isEmpty()) {
                        a0Var2.a(objG, view11);
                        arrayList2 = arrayList8;
                        arrayList = arrayList9;
                        view = view11;
                        eVar4 = eVarB;
                        obj2 = objN2;
                        eVar3 = eVar10;
                        obj = obj5;
                    } else {
                        a0Var2.b(objG, arrayList11);
                        view = view11;
                        obj = obj5;
                        arrayList = arrayList9;
                        obj2 = objN2;
                        arrayList2 = arrayList8;
                        eVar3 = eVar10;
                        a0Var2.t(objG, objG, arrayList11, null, null, null, null);
                        if (eVarB.e() == d0.e.c.GONE) {
                            eVar4 = eVarB;
                            list2.remove(eVar4);
                            ArrayList<View> arrayList12 = new ArrayList<>(arrayList11);
                            arrayList12.remove(eVar4.f().J);
                            a0Var2.r(objG, eVar4.f().J, arrayList12);
                            b.g.l.y.a(m(), cVar3.new i(arrayList11));
                        } else {
                            eVar4 = eVarB;
                        }
                    }
                    if (eVar4.e() == d0.e.c.VISIBLE) {
                        arrayList10.addAll(arrayList11);
                        if (z2) {
                            a0Var2.u(objG, rect2);
                        }
                        view2 = view10;
                    } else {
                        view2 = view10;
                        a0Var2.v(objG, view2);
                    }
                    map.put(eVar4, Boolean.TRUE);
                    if (next.j()) {
                        objN2 = a0Var2.n(obj2, objG, null);
                        objN = obj;
                    } else {
                        objN = a0Var2.n(obj, objG, null);
                        objN2 = obj2;
                    }
                }
                eVar10 = eVar3;
                obj4 = objN;
                view10 = view2;
                view11 = view;
                arrayList9 = arrayList;
                arrayList8 = arrayList2;
                it2 = it;
            }
        }
        ArrayList<View> arrayList13 = arrayList8;
        ArrayList<View> arrayList14 = arrayList9;
        d0.e eVar11 = eVar10;
        Object objM = a0Var2.m(objN2, obj4, obj3);
        for (m mVar4 : list) {
            if (!mVar4.d()) {
                Object objH = mVar4.h();
                d0.e eVarB2 = mVar4.b();
                boolean z4 = obj3 != null && (eVarB2 == eVar9 || eVarB2 == eVar11);
                if (objH != null || z4) {
                    if (b.g.l.b0.U(m())) {
                        a0Var2.w(mVar4.b().f(), objM, mVar4.c(), cVar3.new j(mVar4));
                    } else {
                        if (n.E0(2)) {
                            Log.v("FragmentManager", "SpecialEffectsController: Container " + m() + " has not been laid out. Completing operation " + eVarB2);
                        }
                        mVar4.a();
                    }
                }
            }
        }
        if (!b.g.l.b0.U(m())) {
            return map;
        }
        y.A(arrayList10, 4);
        ArrayList<String> arrayListO = a0Var2.o(arrayList13);
        a0Var2.c(m(), objM);
        a0Var2.y(m(), arrayList14, arrayList13, arrayListO, aVar4);
        y.A(arrayList10, 0);
        a0Var2.A(obj3, arrayList14, arrayList13);
        return map;
    }

    /* JADX WARN: Code duplicated, block: B:29:0x0085  */
    @Override // androidx.fragment.app.d0
    void f(List<d0.e> list, boolean z) {
        d0.e eVar = null;
        d0.e eVar2 = null;
        for (d0.e eVar3 : list) {
            d0.e.c cVarD = d0.e.c.d(eVar3.f().J);
            int i2 = a.f1444a[eVar3.e().ordinal()];
            if (i2 == 1 || i2 == 2 || i2 == 3) {
                if (cVarD == d0.e.c.VISIBLE && eVar == null) {
                    eVar = eVar3;
                }
            } else if (i2 == 4 && cVarD != d0.e.c.VISIBLE) {
                eVar2 = eVar3;
            }
        }
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        ArrayList arrayList3 = new ArrayList(list);
        for (d0.e eVar4 : list) {
            b.g.h.b bVar = new b.g.h.b();
            eVar4.j(bVar);
            arrayList.add(new k(eVar4, bVar, z));
            b.g.h.b bVar2 = new b.g.h.b();
            eVar4.j(bVar2);
            boolean z2 = false;
            if (z) {
                if (eVar4 == eVar) {
                    z2 = true;
                }
            } else if (eVar4 == eVar2) {
                z2 = true;
            }
            arrayList2.add(new m(eVar4, bVar2, z, z2));
            eVar4.a(new b(arrayList3, eVar4));
        }
        Map<d0.e, Boolean> mapX = x(arrayList2, arrayList3, z, eVar, eVar2);
        w(arrayList, arrayList3, mapX.containsValue(Boolean.TRUE), mapX);
        Iterator<d0.e> it = arrayList3.iterator();
        while (it.hasNext()) {
            s(it.next());
        }
        arrayList3.clear();
    }

    void s(d0.e eVar) {
        eVar.e().a(eVar.f().J);
    }

    void t(ArrayList<View> arrayList, View view) {
        if (!(view instanceof ViewGroup)) {
            if (arrayList.contains(view)) {
                return;
            }
            arrayList.add(view);
            return;
        }
        ViewGroup viewGroup = (ViewGroup) view;
        if (b.g.l.d0.a(viewGroup)) {
            if (arrayList.contains(view)) {
                return;
            }
            arrayList.add(viewGroup);
            return;
        }
        int childCount = viewGroup.getChildCount();
        for (int i2 = 0; i2 < childCount; i2++) {
            View childAt = viewGroup.getChildAt(i2);
            if (childAt.getVisibility() == 0) {
                t(arrayList, childAt);
            }
        }
    }

    void u(Map<String, View> map, View view) {
        String strM = b.g.l.b0.M(view);
        if (strM != null) {
            map.put(strM, view);
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            int childCount = viewGroup.getChildCount();
            for (int i2 = 0; i2 < childCount; i2++) {
                View childAt = viewGroup.getChildAt(i2);
                if (childAt.getVisibility() == 0) {
                    u(map, childAt);
                }
            }
        }
    }

    void v(b.d.a<String, View> aVar, Collection<String> collection) {
        Iterator<Map.Entry<String, View>> it = aVar.entrySet().iterator();
        while (it.hasNext()) {
            if (!collection.contains(b.g.l.b0.M(it.next().getValue()))) {
                it.remove();
            }
        }
    }
}
