package androidx.fragment.app;

import android.animation.Animator;
import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.ComponentCallbacks;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.Build;
import android.os.Bundle;
import android.os.Looper;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseArray;
import android.view.ContextMenu;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import androidx.lifecycle.LiveData;
import androidx.savedstate.SavedStateRegistry;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.UUID;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes.dex */
public class Fragment implements ComponentCallbacks, View.OnCreateContextMenuListener, androidx.lifecycle.k, androidx.lifecycle.x, androidx.savedstate.c {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    static final Object f1393b = new Object();
    String A;
    boolean B;
    boolean C;
    boolean D;
    boolean E;
    boolean F;
    private boolean H;
    ViewGroup I;
    View J;
    boolean K;
    e M;
    boolean O;
    boolean P;
    float Q;
    LayoutInflater R;
    boolean S;
    androidx.lifecycle.l U;
    b0 V;
    androidx.lifecycle.v.a X;
    androidx.savedstate.b Y;
    private int Z;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    Bundle f1395d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    SparseArray<Parcelable> f1396e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    Bundle f1397f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    Boolean f1398g;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    Bundle f1400i;
    Fragment j;
    int l;
    boolean n;
    boolean o;
    boolean p;
    boolean q;
    boolean r;
    boolean s;
    int t;
    n u;
    k<?> v;
    Fragment x;
    int y;
    int z;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    int f1394c = -1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    String f1399h = UUID.randomUUID().toString();
    String k = null;
    private Boolean m = null;
    n w = new o();
    boolean G = true;
    boolean L = true;
    Runnable N = new a();
    androidx.lifecycle.g.c T = androidx.lifecycle.g.c.RESUMED;
    androidx.lifecycle.p<androidx.lifecycle.k> W = new androidx.lifecycle.p<>();
    private final AtomicInteger a0 = new AtomicInteger();
    private final ArrayList<g> b0 = new ArrayList<>();

    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            Fragment.this.S1();
        }
    }

    class b implements Runnable {
        b() {
        }

        @Override // java.lang.Runnable
        public void run() {
            Fragment.this.i(false);
        }
    }

    class c implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ d0 f1404b;

        c(d0 d0Var) {
            this.f1404b = d0Var;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f1404b.g();
        }
    }

    class d extends androidx.fragment.app.g {
        d() {
        }

        @Override // androidx.fragment.app.g
        public View g(int i2) {
            View view = Fragment.this.J;
            if (view != null) {
                return view.findViewById(i2);
            }
            throw new IllegalStateException("Fragment " + Fragment.this + " does not have a view");
        }

        @Override // androidx.fragment.app.g
        public boolean h() {
            return Fragment.this.J != null;
        }
    }

    static class e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        View f1407a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        Animator f1408b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        boolean f1409c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f1410d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        int f1411e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        int f1412f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        int f1413g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        int f1414h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        ArrayList<String> f1415i;
        ArrayList<String> j;
        Object k = null;
        Object l;
        Object m;
        Object n;
        Object o;
        Object p;
        Boolean q;
        Boolean r;
        androidx.core.app.n s;
        androidx.core.app.n t;
        float u;
        View v;
        boolean w;
        h x;
        boolean y;

        e() {
            Object obj = Fragment.f1393b;
            this.l = obj;
            this.m = null;
            this.n = obj;
            this.o = null;
            this.p = obj;
            this.u = 1.0f;
            this.v = null;
        }
    }

    public static class f extends RuntimeException {
        public f(String str, Exception exc) {
            super(str, exc);
        }
    }

    private static abstract class g {
        private g() {
        }

        abstract void a();
    }

    interface h {
        void a();

        void b();
    }

    public Fragment() {
        c0();
    }

    private int I() {
        androidx.lifecycle.g.c cVar = this.T;
        return (cVar == androidx.lifecycle.g.c.INITIALIZED || this.x == null) ? cVar.ordinal() : Math.min(cVar.ordinal(), this.x.I());
    }

    private void c0() {
        this.U = new androidx.lifecycle.l(this);
        this.Y = androidx.savedstate.b.a(this);
        this.X = null;
    }

    @Deprecated
    public static Fragment e0(Context context, String str, Bundle bundle) {
        try {
            Fragment fragmentNewInstance = j.d(context.getClassLoader(), str).getConstructor(new Class[0]).newInstance(new Object[0]);
            if (bundle != null) {
                bundle.setClassLoader(fragmentNewInstance.getClass().getClassLoader());
                fragmentNewInstance.D1(bundle);
            }
            return fragmentNewInstance;
        } catch (IllegalAccessException e2) {
            throw new f("Unable to instantiate fragment " + str + ": make sure class name exists, is public, and has an empty constructor that is public", e2);
        } catch (InstantiationException e3) {
            throw new f("Unable to instantiate fragment " + str + ": make sure class name exists, is public, and has an empty constructor that is public", e3);
        } catch (NoSuchMethodException e4) {
            throw new f("Unable to instantiate fragment " + str + ": could not find Fragment constructor", e4);
        } catch (InvocationTargetException e5) {
            throw new f("Unable to instantiate fragment " + str + ": calling Fragment constructor caused an exception", e5);
        }
    }

    private e l() {
        if (this.M == null) {
            this.M = new e();
        }
        return this.M;
    }

    private void y1() {
        if (n.E0(3)) {
            Log.d("FragmentManager", "moveto RESTORE_VIEW_STATE: " + this);
        }
        if (this.J != null) {
            z1(this.f1395d);
        }
        this.f1395d = null;
    }

    public Object A() {
        e eVar = this.M;
        if (eVar == null) {
            return null;
        }
        return eVar.m;
    }

    public void A0() {
        this.H = true;
    }

    void A1(View view) {
        l().f1407a = view;
    }

    androidx.core.app.n B() {
        e eVar = this.M;
        if (eVar == null) {
            return null;
        }
        return eVar.t;
    }

    public void B0() {
    }

    void B1(int i2, int i3, int i4, int i5) {
        if (this.M == null && i2 == 0 && i3 == 0 && i4 == 0 && i5 == 0) {
            return;
        }
        l().f1410d = i2;
        l().f1411e = i3;
        l().f1412f = i4;
        l().f1413g = i5;
    }

    View C() {
        e eVar = this.M;
        if (eVar == null) {
            return null;
        }
        return eVar.v;
    }

    public void C0() {
        this.H = true;
    }

    void C1(Animator animator) {
        l().f1408b = animator;
    }

    @Deprecated
    public final n D() {
        return this.u;
    }

    public void D0() {
        this.H = true;
    }

    public void D1(Bundle bundle) {
        if (this.u != null && n0()) {
            throw new IllegalStateException("Fragment already added and state has been saved");
        }
        this.f1400i = bundle;
    }

    public final Object E() {
        k<?> kVar = this.v;
        if (kVar == null) {
            return null;
        }
        return kVar.l();
    }

    public LayoutInflater E0(Bundle bundle) {
        return H(bundle);
    }

    void E1(View view) {
        l().v = view;
    }

    public final int F() {
        return this.y;
    }

    public void F0(boolean z) {
    }

    void F1(boolean z) {
        l().y = z;
    }

    public final LayoutInflater G() {
        LayoutInflater layoutInflater = this.R;
        return layoutInflater == null ? g1(null) : layoutInflater;
    }

    @Deprecated
    public void G0(Activity activity, AttributeSet attributeSet, Bundle bundle) {
        this.H = true;
    }

    public void G1(boolean z) {
        if (this.G != z) {
            this.G = z;
            if (this.F && f0() && !g0()) {
                this.v.q();
            }
        }
    }

    @Deprecated
    public LayoutInflater H(Bundle bundle) {
        k<?> kVar = this.v;
        if (kVar == null) {
            throw new IllegalStateException("onGetLayoutInflater() cannot be executed until the Fragment is attached to the FragmentManager.");
        }
        LayoutInflater layoutInflaterN = kVar.n();
        b.g.l.j.b(layoutInflaterN, this.w.t0());
        return layoutInflaterN;
    }

    public void H0(Context context, AttributeSet attributeSet, Bundle bundle) {
        this.H = true;
        k<?> kVar = this.v;
        Activity activityI = kVar == null ? null : kVar.i();
        if (activityI != null) {
            this.H = false;
            G0(activityI, attributeSet, bundle);
        }
    }

    void H1(int i2) {
        if (this.M == null && i2 == 0) {
            return;
        }
        l();
        this.M.f1414h = i2;
    }

    public void I0(boolean z) {
    }

    void I1(h hVar) {
        l();
        e eVar = this.M;
        h hVar2 = eVar.x;
        if (hVar == hVar2) {
            return;
        }
        if (hVar != null && hVar2 != null) {
            throw new IllegalStateException("Trying to set a replacement startPostponedEnterTransition on " + this);
        }
        if (eVar.w) {
            eVar.x = hVar;
        }
        if (hVar != null) {
            hVar.b();
        }
    }

    int J() {
        e eVar = this.M;
        if (eVar == null) {
            return 0;
        }
        return eVar.f1414h;
    }

    public boolean J0(MenuItem menuItem) {
        return false;
    }

    void J1(boolean z) {
        if (this.M == null) {
            return;
        }
        l().f1409c = z;
    }

    public final Fragment K() {
        return this.x;
    }

    public void K0(Menu menu) {
    }

    void K1(float f2) {
        l().u = f2;
    }

    public final n L() {
        n nVar = this.u;
        if (nVar != null) {
            return nVar;
        }
        throw new IllegalStateException("Fragment " + this + " not associated with a fragment manager.");
    }

    public void L0() {
        this.H = true;
    }

    void L1(ArrayList<String> arrayList, ArrayList<String> arrayList2) {
        l();
        e eVar = this.M;
        eVar.f1415i = arrayList;
        eVar.j = arrayList2;
    }

    boolean M() {
        e eVar = this.M;
        if (eVar == null) {
            return false;
        }
        return eVar.f1409c;
    }

    public void M0(boolean z) {
    }

    @Deprecated
    public void M1(Fragment fragment, int i2) {
        n nVar = this.u;
        n nVar2 = fragment != null ? fragment.u : null;
        if (nVar != null && nVar2 != null && nVar != nVar2) {
            throw new IllegalArgumentException("Fragment " + fragment + " must share the same FragmentManager to be set as a target fragment");
        }
        for (Fragment fragmentZ = fragment; fragmentZ != null; fragmentZ = fragmentZ.Z()) {
            if (fragmentZ.equals(this)) {
                throw new IllegalArgumentException("Setting " + fragment + " as the target of " + this + " would create a target cycle");
            }
        }
        if (fragment == null) {
            this.k = null;
            this.j = null;
        } else if (this.u == null || fragment.u == null) {
            this.k = null;
            this.j = fragment;
        } else {
            this.k = fragment.f1399h;
            this.j = null;
        }
        this.l = i2;
    }

    int N() {
        e eVar = this.M;
        if (eVar == null) {
            return 0;
        }
        return eVar.f1412f;
    }

    public void N0(Menu menu) {
    }

    @Deprecated
    public void N1(boolean z) {
        if (!this.L && z && this.f1394c < 5 && this.u != null && f0() && this.S) {
            n nVar = this.u;
            nVar.S0(nVar.v(this));
        }
        this.L = z;
        this.K = this.f1394c < 5 && !z;
        if (this.f1395d != null) {
            this.f1398g = Boolean.valueOf(z);
        }
    }

    int O() {
        e eVar = this.M;
        if (eVar == null) {
            return 0;
        }
        return eVar.f1413g;
    }

    public void O0(boolean z) {
    }

    public void O1(@SuppressLint({"UnknownNullness"}) Intent intent) {
        P1(intent, null);
    }

    float P() {
        e eVar = this.M;
        if (eVar == null) {
            return 1.0f;
        }
        return eVar.u;
    }

    @Deprecated
    public void P0(int i2, String[] strArr, int[] iArr) {
    }

    public void P1(@SuppressLint({"UnknownNullness"}) Intent intent, Bundle bundle) {
        k<?> kVar = this.v;
        if (kVar != null) {
            kVar.p(this, intent, -1, bundle);
            return;
        }
        throw new IllegalStateException("Fragment " + this + " not attached to Activity");
    }

    public Object Q() {
        e eVar = this.M;
        if (eVar == null) {
            return null;
        }
        Object obj = eVar.n;
        return obj == f1393b ? A() : obj;
    }

    public void Q0() {
        this.H = true;
    }

    @Deprecated
    public void Q1(@SuppressLint({"UnknownNullness"}) Intent intent, int i2) {
        R1(intent, i2, null);
    }

    public final Resources R() {
        return v1().getResources();
    }

    public void R0(Bundle bundle) {
    }

    @Deprecated
    public void R1(@SuppressLint({"UnknownNullness"}) Intent intent, int i2, Bundle bundle) {
        if (this.v != null) {
            L().K0(this, intent, i2, bundle);
            return;
        }
        throw new IllegalStateException("Fragment " + this + " not attached to Activity");
    }

    public Object S() {
        e eVar = this.M;
        if (eVar == null) {
            return null;
        }
        Object obj = eVar.l;
        return obj == f1393b ? x() : obj;
    }

    public void S0() {
        this.H = true;
    }

    public void S1() {
        if (this.M == null || !l().w) {
            return;
        }
        if (this.v == null) {
            l().w = false;
        } else if (Looper.myLooper() != this.v.k().getLooper()) {
            this.v.k().postAtFrontOfQueue(new b());
        } else {
            i(true);
        }
    }

    public Object T() {
        e eVar = this.M;
        if (eVar == null) {
            return null;
        }
        return eVar.o;
    }

    public void T0() {
        this.H = true;
    }

    public Object U() {
        e eVar = this.M;
        if (eVar == null) {
            return null;
        }
        Object obj = eVar.p;
        return obj == f1393b ? T() : obj;
    }

    public void U0(View view, Bundle bundle) {
    }

    ArrayList<String> V() {
        ArrayList<String> arrayList;
        e eVar = this.M;
        return (eVar == null || (arrayList = eVar.f1415i) == null) ? new ArrayList<>() : arrayList;
    }

    public void V0(Bundle bundle) {
        this.H = true;
    }

    ArrayList<String> W() {
        ArrayList<String> arrayList;
        e eVar = this.M;
        return (eVar == null || (arrayList = eVar.j) == null) ? new ArrayList<>() : arrayList;
    }

    void W0(Bundle bundle) {
        this.w.Q0();
        this.f1394c = 3;
        this.H = false;
        p0(bundle);
        if (this.H) {
            y1();
            this.w.y();
        } else {
            throw new f0("Fragment " + this + " did not call through to super.onActivityCreated()");
        }
    }

    public final String X(int i2) {
        return R().getString(i2);
    }

    void X0() {
        Iterator<g> it = this.b0.iterator();
        while (it.hasNext()) {
            it.next().a();
        }
        this.b0.clear();
        this.w.j(this.v, j(), this);
        this.f1394c = 0;
        this.H = false;
        s0(this.v.j());
        if (this.H) {
            this.u.I(this);
            this.w.z();
        } else {
            throw new f0("Fragment " + this + " did not call through to super.onAttach()");
        }
    }

    public final String Y() {
        return this.A;
    }

    void Y0(Configuration configuration) {
        onConfigurationChanged(configuration);
        this.w.A(configuration);
    }

    @Deprecated
    public final Fragment Z() {
        String str;
        Fragment fragment = this.j;
        if (fragment != null) {
            return fragment;
        }
        n nVar = this.u;
        if (nVar == null || (str = this.k) == null) {
            return null;
        }
        return nVar.f0(str);
    }

    boolean Z0(MenuItem menuItem) {
        if (this.B) {
            return false;
        }
        if (u0(menuItem)) {
            return true;
        }
        return this.w.B(menuItem);
    }

    @Override // androidx.lifecycle.k
    public androidx.lifecycle.g a() {
        return this.U;
    }

    public View a0() {
        return this.J;
    }

    void a1(Bundle bundle) {
        this.w.Q0();
        this.f1394c = 1;
        this.H = false;
        if (Build.VERSION.SDK_INT >= 19) {
            this.U.a(new androidx.lifecycle.i() { // from class: androidx.fragment.app.Fragment.5
                @Override // androidx.lifecycle.i
                public void d(androidx.lifecycle.k kVar, androidx.lifecycle.g.b bVar) {
                    View view;
                    if (bVar != androidx.lifecycle.g.b.ON_STOP || (view = Fragment.this.J) == null) {
                        return;
                    }
                    view.cancelPendingInputEvents();
                }
            });
        }
        this.Y.c(bundle);
        v0(bundle);
        this.S = true;
        if (this.H) {
            this.U.h(androidx.lifecycle.g.b.ON_CREATE);
            return;
        }
        throw new f0("Fragment " + this + " did not call through to super.onCreate()");
    }

    public LiveData<androidx.lifecycle.k> b0() {
        return this.W;
    }

    boolean b1(Menu menu, MenuInflater menuInflater) {
        boolean z = false;
        if (this.B) {
            return false;
        }
        if (this.F && this.G) {
            z = true;
            y0(menu, menuInflater);
        }
        return z | this.w.D(menu, menuInflater);
    }

    void c1(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.w.Q0();
        this.s = true;
        this.V = new b0(this, m());
        View viewZ0 = z0(layoutInflater, viewGroup, bundle);
        this.J = viewZ0;
        if (viewZ0 == null) {
            if (this.V.f()) {
                throw new IllegalStateException("Called getViewLifecycleOwner() but onCreateView() returned null");
            }
            this.V = null;
        } else {
            this.V.e();
            androidx.lifecycle.y.a(this.J, this.V);
            androidx.lifecycle.z.a(this.J, this.V);
            androidx.savedstate.d.a(this.J, this.V);
            this.W.n(this.V);
        }
    }

    @Override // androidx.savedstate.c
    public final SavedStateRegistry d() {
        return this.Y.b();
    }

    void d0() {
        c0();
        this.f1399h = UUID.randomUUID().toString();
        this.n = false;
        this.o = false;
        this.p = false;
        this.q = false;
        this.r = false;
        this.t = 0;
        this.u = null;
        this.w = new o();
        this.v = null;
        this.y = 0;
        this.z = 0;
        this.A = null;
        this.B = false;
        this.C = false;
    }

    void d1() {
        this.w.E();
        this.U.h(androidx.lifecycle.g.b.ON_DESTROY);
        this.f1394c = 0;
        this.H = false;
        this.S = false;
        A0();
        if (this.H) {
            return;
        }
        throw new f0("Fragment " + this + " did not call through to super.onDestroy()");
    }

    void e1() {
        this.w.F();
        if (this.J != null && this.V.a().b().a(androidx.lifecycle.g.c.CREATED)) {
            this.V.b(androidx.lifecycle.g.b.ON_DESTROY);
        }
        this.f1394c = 1;
        this.H = false;
        C0();
        if (this.H) {
            b.n.a.a.c(this).e();
            this.s = false;
        } else {
            throw new f0("Fragment " + this + " did not call through to super.onDestroyView()");
        }
    }

    public final boolean equals(Object obj) {
        return super.equals(obj);
    }

    public final boolean f0() {
        return this.v != null && this.n;
    }

    void f1() {
        this.f1394c = -1;
        this.H = false;
        D0();
        this.R = null;
        if (this.H) {
            if (this.w.D0()) {
                return;
            }
            this.w.E();
            this.w = new o();
            return;
        }
        throw new f0("Fragment " + this + " did not call through to super.onDetach()");
    }

    public final boolean g0() {
        return this.B;
    }

    LayoutInflater g1(Bundle bundle) {
        LayoutInflater layoutInflaterE0 = E0(bundle);
        this.R = layoutInflaterE0;
        return layoutInflaterE0;
    }

    boolean h0() {
        e eVar = this.M;
        if (eVar == null) {
            return false;
        }
        return eVar.y;
    }

    void h1() {
        onLowMemory();
        this.w.G();
    }

    public final int hashCode() {
        return super.hashCode();
    }

    void i(boolean z) {
        ViewGroup viewGroup;
        n nVar;
        e eVar = this.M;
        h hVar = null;
        if (eVar != null) {
            eVar.w = false;
            h hVar2 = eVar.x;
            eVar.x = null;
            hVar = hVar2;
        }
        if (hVar != null) {
            hVar.a();
            return;
        }
        if (!n.f1563b || this.J == null || (viewGroup = this.I) == null || (nVar = this.u) == null) {
            return;
        }
        d0 d0VarN = d0.n(viewGroup, nVar);
        d0VarN.p();
        if (z) {
            this.v.k().post(new c(d0VarN));
        } else {
            d0VarN.g();
        }
    }

    final boolean i0() {
        return this.t > 0;
    }

    void i1(boolean z) {
        I0(z);
        this.w.H(z);
    }

    androidx.fragment.app.g j() {
        return new d();
    }

    public final boolean j0() {
        n nVar;
        return this.G && ((nVar = this.u) == null || nVar.G0(this.x));
    }

    boolean j1(MenuItem menuItem) {
        if (this.B) {
            return false;
        }
        if (this.F && this.G && J0(menuItem)) {
            return true;
        }
        return this.w.J(menuItem);
    }

    public void k(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        printWriter.print(str);
        printWriter.print("mFragmentId=#");
        printWriter.print(Integer.toHexString(this.y));
        printWriter.print(" mContainerId=#");
        printWriter.print(Integer.toHexString(this.z));
        printWriter.print(" mTag=");
        printWriter.println(this.A);
        printWriter.print(str);
        printWriter.print("mState=");
        printWriter.print(this.f1394c);
        printWriter.print(" mWho=");
        printWriter.print(this.f1399h);
        printWriter.print(" mBackStackNesting=");
        printWriter.println(this.t);
        printWriter.print(str);
        printWriter.print("mAdded=");
        printWriter.print(this.n);
        printWriter.print(" mRemoving=");
        printWriter.print(this.o);
        printWriter.print(" mFromLayout=");
        printWriter.print(this.p);
        printWriter.print(" mInLayout=");
        printWriter.println(this.q);
        printWriter.print(str);
        printWriter.print("mHidden=");
        printWriter.print(this.B);
        printWriter.print(" mDetached=");
        printWriter.print(this.C);
        printWriter.print(" mMenuVisible=");
        printWriter.print(this.G);
        printWriter.print(" mHasMenu=");
        printWriter.println(this.F);
        printWriter.print(str);
        printWriter.print("mRetainInstance=");
        printWriter.print(this.D);
        printWriter.print(" mUserVisibleHint=");
        printWriter.println(this.L);
        if (this.u != null) {
            printWriter.print(str);
            printWriter.print("mFragmentManager=");
            printWriter.println(this.u);
        }
        if (this.v != null) {
            printWriter.print(str);
            printWriter.print("mHost=");
            printWriter.println(this.v);
        }
        if (this.x != null) {
            printWriter.print(str);
            printWriter.print("mParentFragment=");
            printWriter.println(this.x);
        }
        if (this.f1400i != null) {
            printWriter.print(str);
            printWriter.print("mArguments=");
            printWriter.println(this.f1400i);
        }
        if (this.f1395d != null) {
            printWriter.print(str);
            printWriter.print("mSavedFragmentState=");
            printWriter.println(this.f1395d);
        }
        if (this.f1396e != null) {
            printWriter.print(str);
            printWriter.print("mSavedViewState=");
            printWriter.println(this.f1396e);
        }
        if (this.f1397f != null) {
            printWriter.print(str);
            printWriter.print("mSavedViewRegistryState=");
            printWriter.println(this.f1397f);
        }
        Fragment fragmentZ = Z();
        if (fragmentZ != null) {
            printWriter.print(str);
            printWriter.print("mTarget=");
            printWriter.print(fragmentZ);
            printWriter.print(" mTargetRequestCode=");
            printWriter.println(this.l);
        }
        printWriter.print(str);
        printWriter.print("mPopDirection=");
        printWriter.println(M());
        if (w() != 0) {
            printWriter.print(str);
            printWriter.print("getEnterAnim=");
            printWriter.println(w());
        }
        if (z() != 0) {
            printWriter.print(str);
            printWriter.print("getExitAnim=");
            printWriter.println(z());
        }
        if (N() != 0) {
            printWriter.print(str);
            printWriter.print("getPopEnterAnim=");
            printWriter.println(N());
        }
        if (O() != 0) {
            printWriter.print(str);
            printWriter.print("getPopExitAnim=");
            printWriter.println(O());
        }
        if (this.I != null) {
            printWriter.print(str);
            printWriter.print("mContainer=");
            printWriter.println(this.I);
        }
        if (this.J != null) {
            printWriter.print(str);
            printWriter.print("mView=");
            printWriter.println(this.J);
        }
        if (r() != null) {
            printWriter.print(str);
            printWriter.print("mAnimatingAway=");
            printWriter.println(r());
        }
        if (v() != null) {
            b.n.a.a.c(this).b(str, fileDescriptor, printWriter, strArr);
        }
        printWriter.print(str);
        printWriter.println("Child " + this.w + ":");
        this.w.W(str + "  ", fileDescriptor, printWriter, strArr);
    }

    boolean k0() {
        e eVar = this.M;
        if (eVar == null) {
            return false;
        }
        return eVar.w;
    }

    void k1(Menu menu) {
        if (this.B) {
            return;
        }
        if (this.F && this.G) {
            K0(menu);
        }
        this.w.K(menu);
    }

    public final boolean l0() {
        return this.o;
    }

    void l1() {
        this.w.M();
        if (this.J != null) {
            this.V.b(androidx.lifecycle.g.b.ON_PAUSE);
        }
        this.U.h(androidx.lifecycle.g.b.ON_PAUSE);
        this.f1394c = 6;
        this.H = false;
        L0();
        if (this.H) {
            return;
        }
        throw new f0("Fragment " + this + " did not call through to super.onPause()");
    }

    @Override // androidx.lifecycle.x
    public androidx.lifecycle.w m() {
        if (this.u == null) {
            throw new IllegalStateException("Can't access ViewModels from detached fragment");
        }
        if (I() != androidx.lifecycle.g.c.INITIALIZED.ordinal()) {
            return this.u.z0(this);
        }
        throw new IllegalStateException("Calling getViewModelStore() before a Fragment reaches onCreate() when using setMaxLifecycle(INITIALIZED) is not supported");
    }

    final boolean m0() {
        Fragment fragmentK = K();
        return fragmentK != null && (fragmentK.l0() || fragmentK.m0());
    }

    void m1(boolean z) {
        M0(z);
        this.w.N(z);
    }

    Fragment n(String str) {
        return str.equals(this.f1399h) ? this : this.w.i0(str);
    }

    public final boolean n0() {
        n nVar = this.u;
        if (nVar == null) {
            return false;
        }
        return nVar.J0();
    }

    boolean n1(Menu menu) {
        boolean z = false;
        if (this.B) {
            return false;
        }
        if (this.F && this.G) {
            z = true;
            N0(menu);
        }
        return z | this.w.O(menu);
    }

    public final androidx.fragment.app.e o() {
        k<?> kVar = this.v;
        if (kVar == null) {
            return null;
        }
        return (androidx.fragment.app.e) kVar.i();
    }

    void o0() {
        this.w.Q0();
    }

    void o1() {
        boolean zH0 = this.u.H0(this);
        Boolean bool = this.m;
        if (bool == null || bool.booleanValue() != zH0) {
            this.m = Boolean.valueOf(zH0);
            O0(zH0);
            this.w.P();
        }
    }

    @Override // android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        this.H = true;
    }

    @Override // android.view.View.OnCreateContextMenuListener
    public void onCreateContextMenu(ContextMenu contextMenu, View view, ContextMenu.ContextMenuInfo contextMenuInfo) {
        u1().onCreateContextMenu(contextMenu, view, contextMenuInfo);
    }

    @Override // android.content.ComponentCallbacks
    public void onLowMemory() {
        this.H = true;
    }

    public boolean p() {
        Boolean bool;
        e eVar = this.M;
        if (eVar == null || (bool = eVar.r) == null) {
            return true;
        }
        return bool.booleanValue();
    }

    @Deprecated
    public void p0(Bundle bundle) {
        this.H = true;
    }

    void p1() {
        this.w.Q0();
        this.w.a0(true);
        this.f1394c = 7;
        this.H = false;
        Q0();
        if (!this.H) {
            throw new f0("Fragment " + this + " did not call through to super.onResume()");
        }
        androidx.lifecycle.l lVar = this.U;
        androidx.lifecycle.g.b bVar = androidx.lifecycle.g.b.ON_RESUME;
        lVar.h(bVar);
        if (this.J != null) {
            this.V.b(bVar);
        }
        this.w.Q();
    }

    public boolean q() {
        Boolean bool;
        e eVar = this.M;
        if (eVar == null || (bool = eVar.q) == null) {
            return true;
        }
        return bool.booleanValue();
    }

    @Deprecated
    public void q0(int i2, int i3, Intent intent) {
        if (n.E0(2)) {
            Log.v("FragmentManager", "Fragment " + this + " received the following in onActivityResult(): requestCode: " + i2 + " resultCode: " + i3 + " data: " + intent);
        }
    }

    void q1(Bundle bundle) {
        R0(bundle);
        this.Y.d(bundle);
        Parcelable parcelableF1 = this.w.f1();
        if (parcelableF1 != null) {
            bundle.putParcelable("android:support:fragments", parcelableF1);
        }
    }

    View r() {
        e eVar = this.M;
        if (eVar == null) {
            return null;
        }
        return eVar.f1407a;
    }

    @Deprecated
    public void r0(Activity activity) {
        this.H = true;
    }

    void r1() {
        this.w.Q0();
        this.w.a0(true);
        this.f1394c = 5;
        this.H = false;
        S0();
        if (!this.H) {
            throw new f0("Fragment " + this + " did not call through to super.onStart()");
        }
        androidx.lifecycle.l lVar = this.U;
        androidx.lifecycle.g.b bVar = androidx.lifecycle.g.b.ON_START;
        lVar.h(bVar);
        if (this.J != null) {
            this.V.b(bVar);
        }
        this.w.R();
    }

    Animator s() {
        e eVar = this.M;
        if (eVar == null) {
            return null;
        }
        return eVar.f1408b;
    }

    public void s0(Context context) {
        this.H = true;
        k<?> kVar = this.v;
        Activity activityI = kVar == null ? null : kVar.i();
        if (activityI != null) {
            this.H = false;
            r0(activityI);
        }
    }

    void s1() {
        this.w.T();
        if (this.J != null) {
            this.V.b(androidx.lifecycle.g.b.ON_STOP);
        }
        this.U.h(androidx.lifecycle.g.b.ON_STOP);
        this.f1394c = 4;
        this.H = false;
        T0();
        if (this.H) {
            return;
        }
        throw new f0("Fragment " + this + " did not call through to super.onStop()");
    }

    public final Bundle t() {
        return this.f1400i;
    }

    @Deprecated
    public void t0(Fragment fragment) {
    }

    void t1() {
        U0(this.J, this.f1395d);
        this.w.U();
    }

    public String toString() {
        StringBuilder sb = new StringBuilder(128);
        sb.append(getClass().getSimpleName());
        sb.append("{");
        sb.append(Integer.toHexString(System.identityHashCode(this)));
        sb.append("}");
        sb.append(" (");
        sb.append(this.f1399h);
        if (this.y != 0) {
            sb.append(" id=0x");
            sb.append(Integer.toHexString(this.y));
        }
        if (this.A != null) {
            sb.append(" tag=");
            sb.append(this.A);
        }
        sb.append(")");
        return sb.toString();
    }

    public final n u() {
        if (this.v != null) {
            return this.w;
        }
        throw new IllegalStateException("Fragment " + this + " has not been attached yet.");
    }

    public boolean u0(MenuItem menuItem) {
        return false;
    }

    public final androidx.fragment.app.e u1() {
        androidx.fragment.app.e eVarO = o();
        if (eVarO != null) {
            return eVarO;
        }
        throw new IllegalStateException("Fragment " + this + " not attached to an activity.");
    }

    public Context v() {
        k<?> kVar = this.v;
        if (kVar == null) {
            return null;
        }
        return kVar.j();
    }

    public void v0(Bundle bundle) {
        this.H = true;
        x1(bundle);
        if (this.w.I0(1)) {
            return;
        }
        this.w.C();
    }

    public final Context v1() {
        Context contextV = v();
        if (contextV != null) {
            return contextV;
        }
        throw new IllegalStateException("Fragment " + this + " not attached to a context.");
    }

    int w() {
        e eVar = this.M;
        if (eVar == null) {
            return 0;
        }
        return eVar.f1410d;
    }

    public Animation w0(int i2, boolean z, int i3) {
        return null;
    }

    public final View w1() {
        View viewA0 = a0();
        if (viewA0 != null) {
            return viewA0;
        }
        throw new IllegalStateException("Fragment " + this + " did not return a View from onCreateView() or this was called before onCreateView().");
    }

    public Object x() {
        e eVar = this.M;
        if (eVar == null) {
            return null;
        }
        return eVar.k;
    }

    public Animator x0(int i2, boolean z, int i3) {
        return null;
    }

    void x1(Bundle bundle) {
        Parcelable parcelable;
        if (bundle == null || (parcelable = bundle.getParcelable("android:support:fragments")) == null) {
            return;
        }
        this.w.d1(parcelable);
        this.w.C();
    }

    androidx.core.app.n y() {
        e eVar = this.M;
        if (eVar == null) {
            return null;
        }
        return eVar.s;
    }

    public void y0(Menu menu, MenuInflater menuInflater) {
    }

    int z() {
        e eVar = this.M;
        if (eVar == null) {
            return 0;
        }
        return eVar.f1411e;
    }

    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        int i2 = this.Z;
        if (i2 != 0) {
            return layoutInflater.inflate(i2, viewGroup, false);
        }
        return null;
    }

    final void z1(Bundle bundle) {
        SparseArray<Parcelable> sparseArray = this.f1396e;
        if (sparseArray != null) {
            this.J.restoreHierarchyState(sparseArray);
            this.f1396e = null;
        }
        if (this.J != null) {
            this.V.g(this.f1397f);
            this.f1397f = null;
        }
        this.H = false;
        V0(bundle);
        if (this.H) {
            if (this.J != null) {
                this.V.b(androidx.lifecycle.g.b.ON_CREATE);
            }
        } else {
            throw new f0("Fragment " + this + " did not call through to super.onViewStateRestored()");
        }
    }
}
