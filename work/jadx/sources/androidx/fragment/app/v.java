package androidx.fragment.app;

import android.app.Activity;
import android.content.res.Resources;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.Log;
import android.util.SparseArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;

/* JADX INFO: compiled from: FragmentStateManager.java */
/* JADX INFO: loaded from: classes.dex */
class v {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final m f1622a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final w f1623b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Fragment f1624c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f1625d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f1626e = -1;

    /* JADX INFO: compiled from: FragmentStateManager.java */
    class a implements View.OnAttachStateChangeListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ View f1627b;

        a(View view) {
            this.f1627b = view;
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewAttachedToWindow(View view) {
            this.f1627b.removeOnAttachStateChangeListener(this);
            b.g.l.b0.n0(this.f1627b);
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public void onViewDetachedFromWindow(View view) {
        }
    }

    /* JADX INFO: compiled from: FragmentStateManager.java */
    static /* synthetic */ class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f1629a;

        static {
            int[] iArr = new int[androidx.lifecycle.g.c.values().length];
            f1629a = iArr;
            try {
                iArr[androidx.lifecycle.g.c.RESUMED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f1629a[androidx.lifecycle.g.c.STARTED.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f1629a[androidx.lifecycle.g.c.CREATED.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f1629a[androidx.lifecycle.g.c.INITIALIZED.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    v(m mVar, w wVar, Fragment fragment) {
        this.f1622a = mVar;
        this.f1623b = wVar;
        this.f1624c = fragment;
    }

    private boolean l(View view) {
        if (view == this.f1624c.J) {
            return true;
        }
        for (ViewParent parent = view.getParent(); parent != null; parent = parent.getParent()) {
            if (parent == this.f1624c.J) {
                return true;
            }
        }
        return false;
    }

    private Bundle q() {
        Bundle bundle = new Bundle();
        this.f1624c.q1(bundle);
        this.f1622a.j(this.f1624c, bundle, false);
        if (bundle.isEmpty()) {
            bundle = null;
        }
        if (this.f1624c.J != null) {
            s();
        }
        if (this.f1624c.f1396e != null) {
            if (bundle == null) {
                bundle = new Bundle();
            }
            bundle.putSparseParcelableArray("android:view_state", this.f1624c.f1396e);
        }
        if (this.f1624c.f1397f != null) {
            if (bundle == null) {
                bundle = new Bundle();
            }
            bundle.putBundle("android:view_registry_state", this.f1624c.f1397f);
        }
        if (!this.f1624c.L) {
            if (bundle == null) {
                bundle = new Bundle();
            }
            bundle.putBoolean("android:user_visible_hint", this.f1624c.L);
        }
        return bundle;
    }

    void a() {
        if (n.E0(3)) {
            Log.d("FragmentManager", "moveto ACTIVITY_CREATED: " + this.f1624c);
        }
        Fragment fragment = this.f1624c;
        fragment.W0(fragment.f1395d);
        m mVar = this.f1622a;
        Fragment fragment2 = this.f1624c;
        mVar.a(fragment2, fragment2.f1395d, false);
    }

    void b() {
        int iJ = this.f1623b.j(this.f1624c);
        Fragment fragment = this.f1624c;
        fragment.I.addView(fragment.J, iJ);
    }

    void c() {
        if (n.E0(3)) {
            Log.d("FragmentManager", "moveto ATTACHED: " + this.f1624c);
        }
        Fragment fragment = this.f1624c;
        Fragment fragment2 = fragment.j;
        v vVarM = null;
        if (fragment2 != null) {
            v vVarM2 = this.f1623b.m(fragment2.f1399h);
            if (vVarM2 == null) {
                throw new IllegalStateException("Fragment " + this.f1624c + " declared target fragment " + this.f1624c.j + " that does not belong to this FragmentManager!");
            }
            Fragment fragment3 = this.f1624c;
            fragment3.k = fragment3.j.f1399h;
            fragment3.j = null;
            vVarM = vVarM2;
        } else {
            String str = fragment.k;
            if (str != null && (vVarM = this.f1623b.m(str)) == null) {
                throw new IllegalStateException("Fragment " + this.f1624c + " declared target fragment " + this.f1624c.k + " that does not belong to this FragmentManager!");
            }
        }
        if (vVarM != null && (n.f1563b || vVarM.k().f1394c < 1)) {
            vVarM.m();
        }
        Fragment fragment4 = this.f1624c;
        fragment4.v = fragment4.u.s0();
        Fragment fragment5 = this.f1624c;
        fragment5.x = fragment5.u.v0();
        this.f1622a.g(this.f1624c, false);
        this.f1624c.X0();
        this.f1622a.b(this.f1624c, false);
    }

    int d() {
        Fragment fragment;
        ViewGroup viewGroup;
        Fragment fragment2 = this.f1624c;
        if (fragment2.u == null) {
            return fragment2.f1394c;
        }
        int iMin = this.f1626e;
        int i2 = b.f1629a[fragment2.T.ordinal()];
        if (i2 != 1) {
            if (i2 == 2) {
                iMin = Math.min(iMin, 5);
            } else if (i2 != 3) {
                iMin = i2 != 4 ? Math.min(iMin, -1) : Math.min(iMin, 0);
            } else {
                iMin = Math.min(iMin, 1);
            }
        }
        Fragment fragment3 = this.f1624c;
        if (fragment3.p) {
            if (fragment3.q) {
                iMin = Math.max(this.f1626e, 2);
                View view = this.f1624c.J;
                if (view != null && view.getParent() == null) {
                    iMin = Math.min(iMin, 2);
                }
            } else {
                iMin = this.f1626e < 4 ? Math.min(iMin, fragment3.f1394c) : Math.min(iMin, 1);
            }
        }
        if (!this.f1624c.n) {
            iMin = Math.min(iMin, 1);
        }
        d0.e.b bVarL = null;
        if (n.f1563b && (viewGroup = (fragment = this.f1624c).I) != null) {
            bVarL = d0.n(viewGroup, fragment.L()).l(this);
        }
        if (bVarL == d0.e.b.ADDING) {
            iMin = Math.min(iMin, 6);
        } else if (bVarL == d0.e.b.REMOVING) {
            iMin = Math.max(iMin, 3);
        } else {
            Fragment fragment4 = this.f1624c;
            if (fragment4.o) {
                iMin = fragment4.i0() ? Math.min(iMin, 1) : Math.min(iMin, -1);
            }
        }
        Fragment fragment5 = this.f1624c;
        if (fragment5.K && fragment5.f1394c < 5) {
            iMin = Math.min(iMin, 4);
        }
        if (n.E0(2)) {
            Log.v("FragmentManager", "computeExpectedState() of " + iMin + " for " + this.f1624c);
        }
        return iMin;
    }

    void e() {
        if (n.E0(3)) {
            Log.d("FragmentManager", "moveto CREATED: " + this.f1624c);
        }
        Fragment fragment = this.f1624c;
        if (fragment.S) {
            fragment.x1(fragment.f1395d);
            this.f1624c.f1394c = 1;
            return;
        }
        this.f1622a.h(fragment, fragment.f1395d, false);
        Fragment fragment2 = this.f1624c;
        fragment2.a1(fragment2.f1395d);
        m mVar = this.f1622a;
        Fragment fragment3 = this.f1624c;
        mVar.c(fragment3, fragment3.f1395d, false);
    }

    void f() {
        String resourceName;
        if (this.f1624c.p) {
            return;
        }
        if (n.E0(3)) {
            Log.d("FragmentManager", "moveto CREATE_VIEW: " + this.f1624c);
        }
        Fragment fragment = this.f1624c;
        LayoutInflater layoutInflaterG1 = fragment.g1(fragment.f1395d);
        ViewGroup viewGroup = null;
        Fragment fragment2 = this.f1624c;
        ViewGroup viewGroup2 = fragment2.I;
        if (viewGroup2 != null) {
            viewGroup = viewGroup2;
        } else {
            int i2 = fragment2.z;
            if (i2 != 0) {
                if (i2 == -1) {
                    throw new IllegalArgumentException("Cannot create fragment " + this.f1624c + " for a container view with no id");
                }
                viewGroup = (ViewGroup) fragment2.u.n0().g(this.f1624c.z);
                if (viewGroup == null) {
                    Fragment fragment3 = this.f1624c;
                    if (!fragment3.r) {
                        try {
                            resourceName = fragment3.R().getResourceName(this.f1624c.z);
                        } catch (Resources.NotFoundException unused) {
                            resourceName = "unknown";
                        }
                        throw new IllegalArgumentException("No view found for id 0x" + Integer.toHexString(this.f1624c.z) + " (" + resourceName + ") for fragment " + this.f1624c);
                    }
                }
            }
        }
        Fragment fragment4 = this.f1624c;
        fragment4.I = viewGroup;
        fragment4.c1(layoutInflaterG1, viewGroup, fragment4.f1395d);
        View view = this.f1624c.J;
        if (view != null) {
            boolean z = false;
            view.setSaveFromParentEnabled(false);
            Fragment fragment5 = this.f1624c;
            fragment5.J.setTag(b.l.b.f3353a, fragment5);
            if (viewGroup != null) {
                b();
            }
            Fragment fragment6 = this.f1624c;
            if (fragment6.B) {
                fragment6.J.setVisibility(8);
            }
            if (b.g.l.b0.T(this.f1624c.J)) {
                b.g.l.b0.n0(this.f1624c.J);
            } else {
                View view2 = this.f1624c.J;
                view2.addOnAttachStateChangeListener(new a(view2));
            }
            this.f1624c.t1();
            m mVar = this.f1622a;
            Fragment fragment7 = this.f1624c;
            mVar.m(fragment7, fragment7.J, fragment7.f1395d, false);
            int visibility = this.f1624c.J.getVisibility();
            float alpha = this.f1624c.J.getAlpha();
            if (n.f1563b) {
                this.f1624c.K1(alpha);
                Fragment fragment8 = this.f1624c;
                if (fragment8.I != null && visibility == 0) {
                    View viewFindFocus = fragment8.J.findFocus();
                    if (viewFindFocus != null) {
                        this.f1624c.E1(viewFindFocus);
                        if (n.E0(2)) {
                            Log.v("FragmentManager", "requestFocus: Saved focused view " + viewFindFocus + " for Fragment " + this.f1624c);
                        }
                    }
                    this.f1624c.J.setAlpha(0.0f);
                }
            } else {
                Fragment fragment9 = this.f1624c;
                if (visibility == 0 && fragment9.I != null) {
                    z = true;
                }
                fragment9.O = z;
            }
        }
        this.f1624c.f1394c = 2;
    }

    void g() {
        Fragment fragmentF;
        if (n.E0(3)) {
            Log.d("FragmentManager", "movefrom CREATED: " + this.f1624c);
        }
        Fragment fragment = this.f1624c;
        boolean zIsChangingConfigurations = true;
        boolean z = fragment.o && !fragment.i0();
        if (!(z || this.f1623b.o().o(this.f1624c))) {
            String str = this.f1624c.k;
            if (str != null && (fragmentF = this.f1623b.f(str)) != null && fragmentF.D) {
                this.f1624c.j = fragmentF;
            }
            this.f1624c.f1394c = 0;
            return;
        }
        k<?> kVar = this.f1624c.v;
        if (kVar instanceof androidx.lifecycle.x) {
            zIsChangingConfigurations = this.f1623b.o().l();
        } else if (kVar.j() instanceof Activity) {
            zIsChangingConfigurations = true ^ ((Activity) kVar.j()).isChangingConfigurations();
        }
        if (z || zIsChangingConfigurations) {
            this.f1623b.o().f(this.f1624c);
        }
        this.f1624c.d1();
        this.f1622a.d(this.f1624c, false);
        for (v vVar : this.f1623b.k()) {
            if (vVar != null) {
                Fragment fragmentK = vVar.k();
                if (this.f1624c.f1399h.equals(fragmentK.k)) {
                    fragmentK.j = this.f1624c;
                    fragmentK.k = null;
                }
            }
        }
        Fragment fragment2 = this.f1624c;
        String str2 = fragment2.k;
        if (str2 != null) {
            fragment2.j = this.f1623b.f(str2);
        }
        this.f1623b.q(this);
    }

    void h() {
        View view;
        if (n.E0(3)) {
            Log.d("FragmentManager", "movefrom CREATE_VIEW: " + this.f1624c);
        }
        Fragment fragment = this.f1624c;
        ViewGroup viewGroup = fragment.I;
        if (viewGroup != null && (view = fragment.J) != null) {
            viewGroup.removeView(view);
        }
        this.f1624c.e1();
        this.f1622a.n(this.f1624c, false);
        Fragment fragment2 = this.f1624c;
        fragment2.I = null;
        fragment2.J = null;
        fragment2.V = null;
        fragment2.W.n(null);
        this.f1624c.q = false;
    }

    void i() {
        if (n.E0(3)) {
            Log.d("FragmentManager", "movefrom ATTACHED: " + this.f1624c);
        }
        this.f1624c.f1();
        boolean z = false;
        this.f1622a.e(this.f1624c, false);
        Fragment fragment = this.f1624c;
        fragment.f1394c = -1;
        fragment.v = null;
        fragment.x = null;
        fragment.u = null;
        if (fragment.o && !fragment.i0()) {
            z = true;
        }
        if (z || this.f1623b.o().o(this.f1624c)) {
            if (n.E0(3)) {
                Log.d("FragmentManager", "initState called for fragment: " + this.f1624c);
            }
            this.f1624c.d0();
        }
    }

    void j() {
        Fragment fragment = this.f1624c;
        if (fragment.p && fragment.q && !fragment.s) {
            if (n.E0(3)) {
                Log.d("FragmentManager", "moveto CREATE_VIEW: " + this.f1624c);
            }
            Fragment fragment2 = this.f1624c;
            fragment2.c1(fragment2.g1(fragment2.f1395d), null, this.f1624c.f1395d);
            View view = this.f1624c.J;
            if (view != null) {
                view.setSaveFromParentEnabled(false);
                Fragment fragment3 = this.f1624c;
                fragment3.J.setTag(b.l.b.f3353a, fragment3);
                Fragment fragment4 = this.f1624c;
                if (fragment4.B) {
                    fragment4.J.setVisibility(8);
                }
                this.f1624c.t1();
                m mVar = this.f1622a;
                Fragment fragment5 = this.f1624c;
                mVar.m(fragment5, fragment5.J, fragment5.f1395d, false);
                this.f1624c.f1394c = 2;
            }
        }
    }

    Fragment k() {
        return this.f1624c;
    }

    void m() {
        ViewGroup viewGroup;
        ViewGroup viewGroup2;
        ViewGroup viewGroup3;
        if (this.f1625d) {
            if (n.E0(2)) {
                Log.v("FragmentManager", "Ignoring re-entrant call to moveToExpectedState() for " + k());
                return;
            }
            return;
        }
        try {
            this.f1625d = true;
            while (true) {
                int iD = d();
                Fragment fragment = this.f1624c;
                int i2 = fragment.f1394c;
                if (iD == i2) {
                    if (n.f1563b && fragment.P) {
                        if (fragment.J != null && (viewGroup = fragment.I) != null) {
                            d0 d0VarN = d0.n(viewGroup, fragment.L());
                            if (this.f1624c.B) {
                                d0VarN.c(this);
                            } else {
                                d0VarN.e(this);
                            }
                        }
                        Fragment fragment2 = this.f1624c;
                        n nVar = fragment2.u;
                        if (nVar != null) {
                            nVar.C0(fragment2);
                        }
                        Fragment fragment3 = this.f1624c;
                        fragment3.P = false;
                        fragment3.F0(fragment3.B);
                    }
                    return;
                }
                if (iD <= i2) {
                    switch (i2 - 1) {
                        case -1:
                            i();
                            break;
                        case 0:
                            g();
                            break;
                        case 1:
                            h();
                            this.f1624c.f1394c = 1;
                            break;
                        case 2:
                            fragment.q = false;
                            fragment.f1394c = 2;
                            break;
                        case 3:
                            if (n.E0(3)) {
                                Log.d("FragmentManager", "movefrom ACTIVITY_CREATED: " + this.f1624c);
                            }
                            Fragment fragment4 = this.f1624c;
                            if (fragment4.J != null && fragment4.f1396e == null) {
                                s();
                            }
                            Fragment fragment5 = this.f1624c;
                            if (fragment5.J != null && (viewGroup3 = fragment5.I) != null) {
                                d0.n(viewGroup3, fragment5.L()).d(this);
                            }
                            this.f1624c.f1394c = 3;
                            break;
                        case 4:
                            v();
                            break;
                        case 5:
                            fragment.f1394c = 5;
                            break;
                        case 6:
                            n();
                            break;
                    }
                } else {
                    switch (i2 + 1) {
                        case 0:
                            c();
                            break;
                        case 1:
                            e();
                            break;
                        case 2:
                            j();
                            f();
                            break;
                        case 3:
                            a();
                            break;
                        case 4:
                            if (fragment.J != null && (viewGroup2 = fragment.I) != null) {
                                d0.n(viewGroup2, fragment.L()).b(d0.e.c.c(this.f1624c.J.getVisibility()), this);
                            }
                            this.f1624c.f1394c = 4;
                            break;
                        case 5:
                            u();
                            break;
                        case 6:
                            fragment.f1394c = 6;
                            break;
                        case 7:
                            p();
                            break;
                    }
                }
            }
        } finally {
            this.f1625d = false;
        }
    }

    void n() {
        if (n.E0(3)) {
            Log.d("FragmentManager", "movefrom RESUMED: " + this.f1624c);
        }
        this.f1624c.l1();
        this.f1622a.f(this.f1624c, false);
    }

    void o(ClassLoader classLoader) {
        Bundle bundle = this.f1624c.f1395d;
        if (bundle == null) {
            return;
        }
        bundle.setClassLoader(classLoader);
        Fragment fragment = this.f1624c;
        fragment.f1396e = fragment.f1395d.getSparseParcelableArray("android:view_state");
        Fragment fragment2 = this.f1624c;
        fragment2.f1397f = fragment2.f1395d.getBundle("android:view_registry_state");
        Fragment fragment3 = this.f1624c;
        fragment3.k = fragment3.f1395d.getString("android:target_state");
        Fragment fragment4 = this.f1624c;
        if (fragment4.k != null) {
            fragment4.l = fragment4.f1395d.getInt("android:target_req_state", 0);
        }
        Fragment fragment5 = this.f1624c;
        Boolean bool = fragment5.f1398g;
        if (bool != null) {
            fragment5.L = bool.booleanValue();
            this.f1624c.f1398g = null;
        } else {
            fragment5.L = fragment5.f1395d.getBoolean("android:user_visible_hint", true);
        }
        Fragment fragment6 = this.f1624c;
        if (fragment6.L) {
            return;
        }
        fragment6.K = true;
    }

    void p() {
        if (n.E0(3)) {
            Log.d("FragmentManager", "moveto RESUMED: " + this.f1624c);
        }
        View viewC = this.f1624c.C();
        if (viewC != null && l(viewC)) {
            boolean zRequestFocus = viewC.requestFocus();
            if (n.E0(2)) {
                StringBuilder sb = new StringBuilder();
                sb.append("requestFocus: Restoring focused view ");
                sb.append(viewC);
                sb.append(" ");
                sb.append(zRequestFocus ? "succeeded" : "failed");
                sb.append(" on Fragment ");
                sb.append(this.f1624c);
                sb.append(" resulting in focused view ");
                sb.append(this.f1624c.J.findFocus());
                Log.v("FragmentManager", sb.toString());
            }
        }
        this.f1624c.E1(null);
        this.f1624c.p1();
        this.f1622a.i(this.f1624c, false);
        Fragment fragment = this.f1624c;
        fragment.f1395d = null;
        fragment.f1396e = null;
        fragment.f1397f = null;
    }

    u r() {
        u uVar = new u(this.f1624c);
        Fragment fragment = this.f1624c;
        if (fragment.f1394c <= -1 || uVar.n != null) {
            uVar.n = fragment.f1395d;
        } else {
            Bundle bundleQ = q();
            uVar.n = bundleQ;
            if (this.f1624c.k != null) {
                if (bundleQ == null) {
                    uVar.n = new Bundle();
                }
                uVar.n.putString("android:target_state", this.f1624c.k);
                int i2 = this.f1624c.l;
                if (i2 != 0) {
                    uVar.n.putInt("android:target_req_state", i2);
                }
            }
        }
        return uVar;
    }

    void s() {
        if (this.f1624c.J == null) {
            return;
        }
        SparseArray<Parcelable> sparseArray = new SparseArray<>();
        this.f1624c.J.saveHierarchyState(sparseArray);
        if (sparseArray.size() > 0) {
            this.f1624c.f1396e = sparseArray;
        }
        Bundle bundle = new Bundle();
        this.f1624c.V.h(bundle);
        if (bundle.isEmpty()) {
            return;
        }
        this.f1624c.f1397f = bundle;
    }

    void t(int i2) {
        this.f1626e = i2;
    }

    void u() {
        if (n.E0(3)) {
            Log.d("FragmentManager", "moveto STARTED: " + this.f1624c);
        }
        this.f1624c.r1();
        this.f1622a.k(this.f1624c, false);
    }

    void v() {
        if (n.E0(3)) {
            Log.d("FragmentManager", "movefrom STARTED: " + this.f1624c);
        }
        this.f1624c.s1();
        this.f1622a.l(this.f1624c, false);
    }

    v(m mVar, w wVar, ClassLoader classLoader, j jVar, u uVar) {
        this.f1622a = mVar;
        this.f1623b = wVar;
        Fragment fragmentA = jVar.a(classLoader, uVar.f1614b);
        this.f1624c = fragmentA;
        Bundle bundle = uVar.k;
        if (bundle != null) {
            bundle.setClassLoader(classLoader);
        }
        fragmentA.D1(uVar.k);
        fragmentA.f1399h = uVar.f1615c;
        fragmentA.p = uVar.f1616d;
        fragmentA.r = true;
        fragmentA.y = uVar.f1617e;
        fragmentA.z = uVar.f1618f;
        fragmentA.A = uVar.f1619g;
        fragmentA.D = uVar.f1620h;
        fragmentA.o = uVar.f1621i;
        fragmentA.C = uVar.j;
        fragmentA.B = uVar.l;
        fragmentA.T = androidx.lifecycle.g.c.values()[uVar.m];
        Bundle bundle2 = uVar.n;
        if (bundle2 != null) {
            fragmentA.f1395d = bundle2;
        } else {
            fragmentA.f1395d = new Bundle();
        }
        if (n.E0(2)) {
            Log.v("FragmentManager", "Instantiated fragment " + fragmentA);
        }
    }

    v(m mVar, w wVar, Fragment fragment, u uVar) {
        this.f1622a = mVar;
        this.f1623b = wVar;
        this.f1624c = fragment;
        fragment.f1396e = null;
        fragment.f1397f = null;
        fragment.t = 0;
        fragment.q = false;
        fragment.n = false;
        Fragment fragment2 = fragment.j;
        fragment.k = fragment2 != null ? fragment2.f1399h : null;
        fragment.j = null;
        Bundle bundle = uVar.n;
        if (bundle != null) {
            fragment.f1395d = bundle;
        } else {
            fragment.f1395d = new Bundle();
        }
    }
}
