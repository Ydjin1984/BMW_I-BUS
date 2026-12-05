package androidx.fragment.app;

import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: SpecialEffectsController.java */
/* JADX INFO: loaded from: classes.dex */
abstract class d0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final ViewGroup f1494a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final ArrayList<e> f1495b = new ArrayList<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final ArrayList<e> f1496c = new ArrayList<>();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    boolean f1497d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    boolean f1498e = false;

    /* JADX INFO: compiled from: SpecialEffectsController.java */
    class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ d f1499b;

        a(d dVar) {
            this.f1499b = dVar;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (d0.this.f1495b.contains(this.f1499b)) {
                this.f1499b.e().a(this.f1499b.f().J);
            }
        }
    }

    /* JADX INFO: compiled from: SpecialEffectsController.java */
    class b implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ d f1501b;

        b(d dVar) {
            this.f1501b = dVar;
        }

        @Override // java.lang.Runnable
        public void run() {
            d0.this.f1495b.remove(this.f1501b);
            d0.this.f1496c.remove(this.f1501b);
        }
    }

    /* JADX INFO: compiled from: SpecialEffectsController.java */
    static /* synthetic */ class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f1503a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        static final /* synthetic */ int[] f1504b;

        static {
            int[] iArr = new int[e.b.values().length];
            f1504b = iArr;
            try {
                iArr[e.b.ADDING.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f1504b[e.b.REMOVING.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f1504b[e.b.NONE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            int[] iArr2 = new int[e.c.values().length];
            f1503a = iArr2;
            try {
                iArr2[e.c.REMOVED.ordinal()] = 1;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f1503a[e.c.VISIBLE.ordinal()] = 2;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f1503a[e.c.GONE.ordinal()] = 3;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f1503a[e.c.INVISIBLE.ordinal()] = 4;
            } catch (NoSuchFieldError unused7) {
            }
        }
    }

    /* JADX INFO: compiled from: SpecialEffectsController.java */
    private static class d extends e {

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private final v f1505h;

        d(e.c cVar, e.b bVar, v vVar, b.g.h.b bVar2) {
            super(cVar, bVar, vVar.k(), bVar2);
            this.f1505h = vVar;
        }

        @Override // androidx.fragment.app.d0.e
        public void c() {
            super.c();
            this.f1505h.m();
        }

        @Override // androidx.fragment.app.d0.e
        void l() {
            if (g() == e.b.ADDING) {
                Fragment fragmentK = this.f1505h.k();
                View viewFindFocus = fragmentK.J.findFocus();
                if (viewFindFocus != null) {
                    fragmentK.E1(viewFindFocus);
                    if (n.E0(2)) {
                        Log.v("FragmentManager", "requestFocus: Saved focused view " + viewFindFocus + " for Fragment " + fragmentK);
                    }
                }
                View viewW1 = f().w1();
                if (viewW1.getParent() == null) {
                    this.f1505h.b();
                    viewW1.setAlpha(0.0f);
                }
                if (viewW1.getAlpha() == 0.0f && viewW1.getVisibility() == 0) {
                    viewW1.setVisibility(4);
                }
                viewW1.setAlpha(fragmentK.P());
            }
        }
    }

    /* JADX INFO: compiled from: SpecialEffectsController.java */
    static class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private c f1506a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private b f1507b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final Fragment f1508c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final List<Runnable> f1509d = new ArrayList();

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final HashSet<b.g.h.b> f1510e = new HashSet<>();

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private boolean f1511f = false;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private boolean f1512g = false;

        /* JADX INFO: compiled from: SpecialEffectsController.java */
        class a implements b.g.h.b.InterfaceC0048b {
            a() {
            }

            @Override // b.g.h.b.InterfaceC0048b
            public void a() {
                e.this.b();
            }
        }

        /* JADX INFO: compiled from: SpecialEffectsController.java */
        enum b {
            NONE,
            ADDING,
            REMOVING
        }

        /* JADX INFO: compiled from: SpecialEffectsController.java */
        enum c {
            REMOVED,
            VISIBLE,
            GONE,
            INVISIBLE;

            static c c(int i2) {
                if (i2 == 0) {
                    return VISIBLE;
                }
                if (i2 == 4) {
                    return INVISIBLE;
                }
                if (i2 == 8) {
                    return GONE;
                }
                throw new IllegalArgumentException("Unknown visibility " + i2);
            }

            static c d(View view) {
                return (view.getAlpha() == 0.0f && view.getVisibility() == 0) ? INVISIBLE : c(view.getVisibility());
            }

            void a(View view) {
                int i2 = c.f1503a[ordinal()];
                if (i2 == 1) {
                    ViewGroup viewGroup = (ViewGroup) view.getParent();
                    if (viewGroup != null) {
                        if (n.E0(2)) {
                            Log.v("FragmentManager", "SpecialEffectsController: Removing view " + view + " from container " + viewGroup);
                        }
                        viewGroup.removeView(view);
                        return;
                    }
                    return;
                }
                if (i2 == 2) {
                    if (n.E0(2)) {
                        Log.v("FragmentManager", "SpecialEffectsController: Setting view " + view + " to VISIBLE");
                    }
                    view.setVisibility(0);
                    return;
                }
                if (i2 == 3) {
                    if (n.E0(2)) {
                        Log.v("FragmentManager", "SpecialEffectsController: Setting view " + view + " to GONE");
                    }
                    view.setVisibility(8);
                    return;
                }
                if (i2 != 4) {
                    return;
                }
                if (n.E0(2)) {
                    Log.v("FragmentManager", "SpecialEffectsController: Setting view " + view + " to INVISIBLE");
                }
                view.setVisibility(4);
            }
        }

        e(c cVar, b bVar, Fragment fragment, b.g.h.b bVar2) {
            this.f1506a = cVar;
            this.f1507b = bVar;
            this.f1508c = fragment;
            bVar2.c(new a());
        }

        final void a(Runnable runnable) {
            this.f1509d.add(runnable);
        }

        final void b() {
            if (h()) {
                return;
            }
            this.f1511f = true;
            if (this.f1510e.isEmpty()) {
                c();
                return;
            }
            Iterator it = new ArrayList(this.f1510e).iterator();
            while (it.hasNext()) {
                ((b.g.h.b) it.next()).a();
            }
        }

        public void c() {
            if (this.f1512g) {
                return;
            }
            if (n.E0(2)) {
                Log.v("FragmentManager", "SpecialEffectsController: " + this + " has called complete.");
            }
            this.f1512g = true;
            Iterator<Runnable> it = this.f1509d.iterator();
            while (it.hasNext()) {
                it.next().run();
            }
        }

        public final void d(b.g.h.b bVar) {
            if (this.f1510e.remove(bVar) && this.f1510e.isEmpty()) {
                c();
            }
        }

        public c e() {
            return this.f1506a;
        }

        public final Fragment f() {
            return this.f1508c;
        }

        b g() {
            return this.f1507b;
        }

        final boolean h() {
            return this.f1511f;
        }

        final boolean i() {
            return this.f1512g;
        }

        public final void j(b.g.h.b bVar) {
            l();
            this.f1510e.add(bVar);
        }

        final void k(c cVar, b bVar) {
            int i2 = c.f1504b[bVar.ordinal()];
            if (i2 == 1) {
                if (this.f1506a == c.REMOVED) {
                    if (n.E0(2)) {
                        Log.v("FragmentManager", "SpecialEffectsController: For fragment " + this.f1508c + " mFinalState = REMOVED -> VISIBLE. mLifecycleImpact = " + this.f1507b + " to ADDING.");
                    }
                    this.f1506a = c.VISIBLE;
                    this.f1507b = b.ADDING;
                    return;
                }
                return;
            }
            if (i2 == 2) {
                if (n.E0(2)) {
                    Log.v("FragmentManager", "SpecialEffectsController: For fragment " + this.f1508c + " mFinalState = " + this.f1506a + " -> REMOVED. mLifecycleImpact  = " + this.f1507b + " to REMOVING.");
                }
                this.f1506a = c.REMOVED;
                this.f1507b = b.REMOVING;
                return;
            }
            if (i2 == 3 && this.f1506a != c.REMOVED) {
                if (n.E0(2)) {
                    Log.v("FragmentManager", "SpecialEffectsController: For fragment " + this.f1508c + " mFinalState = " + this.f1506a + " -> " + cVar + ". ");
                }
                this.f1506a = cVar;
            }
        }

        void l() {
        }

        public String toString() {
            return "Operation {" + Integer.toHexString(System.identityHashCode(this)) + "} {mFinalState = " + this.f1506a + "} {mLifecycleImpact = " + this.f1507b + "} {mFragment = " + this.f1508c + "}";
        }
    }

    d0(ViewGroup viewGroup) {
        this.f1494a = viewGroup;
    }

    private void a(e.c cVar, e.b bVar, v vVar) {
        synchronized (this.f1495b) {
            b.g.h.b bVar2 = new b.g.h.b();
            e eVarH = h(vVar.k());
            if (eVarH != null) {
                eVarH.k(cVar, bVar);
                return;
            }
            d dVar = new d(cVar, bVar, vVar, bVar2);
            this.f1495b.add(dVar);
            dVar.a(new a(dVar));
            dVar.a(new b(dVar));
        }
    }

    private e h(Fragment fragment) {
        for (e eVar : this.f1495b) {
            if (eVar.f().equals(fragment) && !eVar.h()) {
                return eVar;
            }
        }
        return null;
    }

    private e i(Fragment fragment) {
        for (e eVar : this.f1496c) {
            if (eVar.f().equals(fragment) && !eVar.h()) {
                return eVar;
            }
        }
        return null;
    }

    static d0 n(ViewGroup viewGroup, n nVar) {
        return o(viewGroup, nVar.x0());
    }

    static d0 o(ViewGroup viewGroup, e0 e0Var) {
        int i2 = b.l.b.f3354b;
        Object tag = viewGroup.getTag(i2);
        if (tag instanceof d0) {
            return (d0) tag;
        }
        d0 d0VarA = e0Var.a(viewGroup);
        viewGroup.setTag(i2, d0VarA);
        return d0VarA;
    }

    private void q() {
        for (e eVar : this.f1495b) {
            if (eVar.g() == e.b.ADDING) {
                eVar.k(e.c.c(eVar.f().w1().getVisibility()), e.b.NONE);
            }
        }
    }

    void b(e.c cVar, v vVar) {
        if (n.E0(2)) {
            Log.v("FragmentManager", "SpecialEffectsController: Enqueuing add operation for fragment " + vVar.k());
        }
        a(cVar, e.b.ADDING, vVar);
    }

    void c(v vVar) {
        if (n.E0(2)) {
            Log.v("FragmentManager", "SpecialEffectsController: Enqueuing hide operation for fragment " + vVar.k());
        }
        a(e.c.GONE, e.b.NONE, vVar);
    }

    void d(v vVar) {
        if (n.E0(2)) {
            Log.v("FragmentManager", "SpecialEffectsController: Enqueuing remove operation for fragment " + vVar.k());
        }
        a(e.c.REMOVED, e.b.REMOVING, vVar);
    }

    void e(v vVar) {
        if (n.E0(2)) {
            Log.v("FragmentManager", "SpecialEffectsController: Enqueuing show operation for fragment " + vVar.k());
        }
        a(e.c.VISIBLE, e.b.NONE, vVar);
    }

    abstract void f(List<e> list, boolean z);

    void g() {
        if (this.f1498e) {
            return;
        }
        if (!b.g.l.b0.T(this.f1494a)) {
            j();
            this.f1497d = false;
            return;
        }
        synchronized (this.f1495b) {
            if (!this.f1495b.isEmpty()) {
                ArrayList<e> arrayList = new ArrayList(this.f1496c);
                this.f1496c.clear();
                for (e eVar : arrayList) {
                    if (n.E0(2)) {
                        Log.v("FragmentManager", "SpecialEffectsController: Cancelling operation " + eVar);
                    }
                    eVar.b();
                    if (!eVar.i()) {
                        this.f1496c.add(eVar);
                    }
                }
                q();
                ArrayList arrayList2 = new ArrayList(this.f1495b);
                this.f1495b.clear();
                this.f1496c.addAll(arrayList2);
                Iterator it = arrayList2.iterator();
                while (it.hasNext()) {
                    ((e) it.next()).l();
                }
                f(arrayList2, this.f1497d);
                this.f1497d = false;
            }
        }
    }

    void j() {
        boolean zT = b.g.l.b0.T(this.f1494a);
        synchronized (this.f1495b) {
            q();
            Iterator<e> it = this.f1495b.iterator();
            while (it.hasNext()) {
                it.next().l();
            }
            for (e eVar : new ArrayList(this.f1496c)) {
                if (n.E0(2)) {
                    StringBuilder sb = new StringBuilder();
                    sb.append("SpecialEffectsController: ");
                    sb.append(zT ? "" : "Container " + this.f1494a + " is not attached to window. ");
                    sb.append("Cancelling running operation ");
                    sb.append(eVar);
                    Log.v("FragmentManager", sb.toString());
                }
                eVar.b();
            }
            for (e eVar2 : new ArrayList(this.f1495b)) {
                if (n.E0(2)) {
                    StringBuilder sb2 = new StringBuilder();
                    sb2.append("SpecialEffectsController: ");
                    sb2.append(zT ? "" : "Container " + this.f1494a + " is not attached to window. ");
                    sb2.append("Cancelling pending operation ");
                    sb2.append(eVar2);
                    Log.v("FragmentManager", sb2.toString());
                }
                eVar2.b();
            }
        }
    }

    void k() {
        if (this.f1498e) {
            this.f1498e = false;
            g();
        }
    }

    e.b l(v vVar) {
        e eVarH = h(vVar.k());
        e.b bVarG = eVarH != null ? eVarH.g() : null;
        e eVarI = i(vVar.k());
        return (eVarI == null || !(bVarG == null || bVarG == e.b.NONE)) ? bVarG : eVarI.g();
    }

    public ViewGroup m() {
        return this.f1494a;
    }

    void p() {
        synchronized (this.f1495b) {
            q();
            this.f1498e = false;
            for (int size = this.f1495b.size() - 1; size >= 0; size--) {
                e eVar = this.f1495b.get(size);
                e.c cVarD = e.c.d(eVar.f().J);
                e.c cVarE = eVar.e();
                e.c cVar = e.c.VISIBLE;
                if (cVarE == cVar && cVarD != cVar) {
                    this.f1498e = eVar.f().k0();
                    break;
                }
            }
        }
    }

    void r(boolean z) {
        this.f1497d = z;
    }
}
