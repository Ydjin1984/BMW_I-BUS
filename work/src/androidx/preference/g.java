package androidx.preference;

import android.R;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.util.Log;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;

/* JADX INFO: compiled from: PreferenceFragmentCompat.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class g extends Fragment implements j.c, j.a, j.b, DialogPreference.a {
    private j d0;
    RecyclerView e0;
    private boolean f0;
    private boolean g0;
    private Runnable i0;
    private final d c0 = new d();
    private int h0 = q.f2032c;
    private Handler j0 = new a();
    private final Runnable k0 = new b();

    /* JADX INFO: compiled from: PreferenceFragmentCompat.java */
    class a extends Handler {
        a() {
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            if (message.what != 1) {
                return;
            }
            g.this.U1();
        }
    }

    /* JADX INFO: compiled from: PreferenceFragmentCompat.java */
    class b implements Runnable {
        b() {
        }

        /* JADX WARN: Type inference fix 'apply assigned field type' failed
        java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
        	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
        	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
        	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
        	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
         */
        @Override // java.lang.Runnable
        public void run() {
            RecyclerView recyclerView = g.this.e0;
            recyclerView.focusableViewAvailable(recyclerView);
        }
    }

    /* JADX INFO: compiled from: PreferenceFragmentCompat.java */
    class c implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Preference f1966b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ String f1967c;

        c(Preference preference, String str) {
            this.f1966b = preference;
            this.f1967c = str;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.lang.Runnable
        public void run() {
            RecyclerView.g adapter = g.this.e0.getAdapter();
            if (!(adapter instanceof PreferenceGroup.c)) {
                if (adapter != 0) {
                    throw new IllegalStateException("Adapter must implement PreferencePositionCallback");
                }
                return;
            }
            Preference preference = this.f1966b;
            int iD = preference != null ? ((PreferenceGroup.c) adapter).d(preference) : ((PreferenceGroup.c) adapter).c(this.f1967c);
            if (iD != -1) {
                g.this.e0.j1(iD);
            } else {
                adapter.A(new h(adapter, g.this.e0, this.f1966b, this.f1967c));
            }
        }
    }

    /* JADX INFO: compiled from: PreferenceFragmentCompat.java */
    private class d extends RecyclerView.n {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private Drawable f1969a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f1970b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private boolean f1971c = true;

        d() {
        }

        private boolean m(View view, RecyclerView recyclerView) {
            RecyclerView.d0 d0VarF0 = recyclerView.f0(view);
            boolean z = false;
            if (!((d0VarF0 instanceof l) && ((l) d0VarF0).O())) {
                return false;
            }
            boolean z2 = this.f1971c;
            int iIndexOfChild = recyclerView.indexOfChild(view);
            if (iIndexOfChild >= recyclerView.getChildCount() - 1) {
                return z2;
            }
            RecyclerView.d0 d0VarF1 = recyclerView.f0(recyclerView.getChildAt(iIndexOfChild + 1));
            if ((d0VarF1 instanceof l) && ((l) d0VarF1).N()) {
                z = true;
            }
            return z;
        }

        @Override // androidx.recyclerview.widget.RecyclerView.n
        public void e(Rect rect, View view, RecyclerView recyclerView, RecyclerView.a0 a0Var) {
            if (m(view, recyclerView)) {
                rect.bottom = this.f1970b;
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.n
        public void i(Canvas canvas, RecyclerView recyclerView, RecyclerView.a0 a0Var) {
            if (this.f1969a == null) {
                return;
            }
            int childCount = recyclerView.getChildCount();
            int width = recyclerView.getWidth();
            for (int i2 = 0; i2 < childCount; i2++) {
                View childAt = recyclerView.getChildAt(i2);
                if (m(childAt, recyclerView)) {
                    int y = ((int) childAt.getY()) + childAt.getHeight();
                    this.f1969a.setBounds(0, y, width, this.f1970b + y);
                    this.f1969a.draw(canvas);
                }
            }
        }

        public void j(boolean z) {
            this.f1971c = z;
        }

        public void k(Drawable drawable) {
            if (drawable != null) {
                this.f1970b = drawable.getIntrinsicHeight();
            } else {
                this.f1970b = 0;
            }
            this.f1969a = drawable;
            g.this.e0.u0();
        }

        public void l(int i2) {
            this.f1970b = i2;
            g.this.e0.u0();
        }
    }

    /* JADX INFO: compiled from: PreferenceFragmentCompat.java */
    public interface e {
        boolean a(g gVar, Preference preference);
    }

    /* JADX INFO: compiled from: PreferenceFragmentCompat.java */
    public interface f {
        boolean a(g gVar, Preference preference);
    }

    /* JADX INFO: renamed from: androidx.preference.g$g, reason: collision with other inner class name */
    /* JADX INFO: compiled from: PreferenceFragmentCompat.java */
    public interface InterfaceC0037g {
        boolean a(g gVar, PreferenceScreen preferenceScreen);
    }

    /* JADX INFO: compiled from: PreferenceFragmentCompat.java */
    private static class h extends RecyclerView.i {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final RecyclerView.g f1973a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final RecyclerView f1974b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final Preference f1975c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final String f1976d;

        public h(RecyclerView.g gVar, RecyclerView recyclerView, Preference preference, String str) {
            this.f1973a = gVar;
            this.f1974b = recyclerView;
            this.f1975c = preference;
            this.f1976d = str;
        }

        private void g() {
            this.f1973a.C(this);
            Preference preference = this.f1975c;
            int iD = preference != null ? ((PreferenceGroup.c) this.f1973a).d(preference) : ((PreferenceGroup.c) this.f1973a).c(this.f1976d);
            if (iD != -1) {
                this.f1974b.j1(iD);
            }
        }

        @Override // androidx.recyclerview.widget.RecyclerView.i
        public void a() {
            g();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.i
        public void b(int i2, int i3) {
            g();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.i
        public void c(int i2, int i3, Object obj) {
            g();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.i
        public void d(int i2, int i3) {
            g();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.i
        public void e(int i2, int i3, int i4) {
            g();
        }

        @Override // androidx.recyclerview.widget.RecyclerView.i
        public void f(int i2, int i3) {
            g();
        }
    }

    private void e2() {
        if (this.j0.hasMessages(1)) {
            return;
        }
        this.j0.obtainMessage(1).sendToTarget();
    }

    private void f2() {
        if (this.d0 == null) {
            throw new RuntimeException("This should be called after super.onCreate.");
        }
    }

    private void h2(Preference preference, String str) {
        c cVar = new c(preference, str);
        if (this.e0 == null) {
            this.i0 = cVar;
        } else {
            cVar.run();
        }
    }

    private void m2() {
        W1().setAdapter(null);
        PreferenceScreen preferenceScreenX1 = X1();
        if (preferenceScreenX1 != null) {
            preferenceScreenX1.W();
        }
        d2();
    }

    @Override // androidx.fragment.app.Fragment
    public void C0() {
        this.j0.removeCallbacks(this.k0);
        this.j0.removeMessages(1);
        if (this.f0) {
            m2();
        }
        this.e0 = null;
        super.C0();
    }

    @Override // androidx.fragment.app.Fragment
    public void R0(Bundle bundle) {
        super.R0(bundle);
        PreferenceScreen preferenceScreenX1 = X1();
        if (preferenceScreenX1 != null) {
            Bundle bundle2 = new Bundle();
            preferenceScreenX1.o0(bundle2);
            bundle.putBundle("android:preferences", bundle2);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void S0() {
        super.S0();
        this.d0.q(this);
        this.d0.o(this);
    }

    @Override // androidx.fragment.app.Fragment
    public void T0() {
        super.T0();
        this.d0.q(null);
        this.d0.o(null);
    }

    public void T1(int i2) {
        f2();
        k2(this.d0.m(v(), i2, X1()));
    }

    @Override // androidx.fragment.app.Fragment
    public void U0(View view, Bundle bundle) {
        Bundle bundle2;
        PreferenceScreen preferenceScreenX1;
        super.U0(view, bundle);
        if (bundle != null && (bundle2 = bundle.getBundle("android:preferences")) != null && (preferenceScreenX1 = X1()) != null) {
            preferenceScreenX1.n0(bundle2);
        }
        if (this.f0) {
            U1();
            Runnable runnable = this.i0;
            if (runnable != null) {
                runnable.run();
                this.i0 = null;
            }
        }
        this.g0 = true;
    }

    void U1() {
        PreferenceScreen preferenceScreenX1 = X1();
        if (preferenceScreenX1 != null) {
            W1().setAdapter(Z1(preferenceScreenX1));
            preferenceScreenX1.Q();
        }
        Y1();
    }

    public Fragment V1() {
        return null;
    }

    public final RecyclerView W1() {
        return this.e0;
    }

    public PreferenceScreen X1() {
        return this.d0.k();
    }

    protected void Y1() {
    }

    protected RecyclerView.g Z1(PreferenceScreen preferenceScreen) {
        return new androidx.preference.h(preferenceScreen);
    }

    public RecyclerView.o a2() {
        return new LinearLayoutManager(v());
    }

    @Override // androidx.preference.j.a
    public void b(Preference preference) {
        androidx.fragment.app.d dVarP2;
        boolean zA = V1() instanceof e ? ((e) V1()).a(this, preference) : false;
        if (!zA && (o() instanceof e)) {
            zA = ((e) o()).a(this, preference);
        }
        if (!zA && L().h0("androidx.preference.PreferenceFragment.DIALOG") == null) {
            if (preference instanceof EditTextPreference) {
                dVarP2 = androidx.preference.a.p2(preference.r());
            } else if (preference instanceof ListPreference) {
                dVarP2 = androidx.preference.c.p2(preference.r());
            } else {
                if (!(preference instanceof MultiSelectListPreference)) {
                    throw new IllegalArgumentException("Cannot display dialog for an unknown Preference type: " + preference.getClass().getSimpleName() + ". Make sure to implement onPreferenceDisplayDialog() to handle displaying a custom dialog for this Preference.");
                }
                dVarP2 = androidx.preference.d.p2(preference.r());
            }
            dVarP2.M1(this, 0);
            dVarP2.g2(L(), "androidx.preference.PreferenceFragment.DIALOG");
        }
    }

    public abstract void b2(Bundle bundle, String str);

    public RecyclerView c2(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        RecyclerView recyclerView;
        if (v().getPackageManager().hasSystemFeature("android.hardware.type.automotive") && (recyclerView = (RecyclerView) viewGroup.findViewById(p.f2025b)) != null) {
            return recyclerView;
        }
        RecyclerView recyclerView2 = (RecyclerView) layoutInflater.inflate(q.f2033d, viewGroup, false);
        recyclerView2.setLayoutManager(a2());
        recyclerView2.setAccessibilityDelegateCompat(new k(recyclerView2));
        return recyclerView2;
    }

    protected void d2() {
    }

    @Override // androidx.preference.j.b
    public void f(PreferenceScreen preferenceScreen) {
        if ((V1() instanceof InterfaceC0037g ? ((InterfaceC0037g) V1()).a(this, preferenceScreen) : false) || !(o() instanceof InterfaceC0037g)) {
            return;
        }
        ((InterfaceC0037g) o()).a(this, preferenceScreen);
    }

    @Override // androidx.preference.j.c
    public boolean g(Preference preference) {
        if (preference.n() == null) {
            return false;
        }
        boolean zA = V1() instanceof f ? ((f) V1()).a(this, preference) : false;
        if (!zA && (o() instanceof f)) {
            zA = ((f) o()).a(this, preference);
        }
        if (zA) {
            return true;
        }
        Log.w("PreferenceFragment", "onPreferenceStartFragment is not implemented in the parent activity - attempting to use a fallback implementation. You should implement this method so that you can configure the new fragment that will be displayed, and set a transition between the fragments.");
        androidx.fragment.app.n nVarZ = u1().z();
        Bundle bundleL = preference.l();
        Fragment fragmentA = nVarZ.p0().a(u1().getClassLoader(), preference.n());
        fragmentA.D1(bundleL);
        fragmentA.M1(this, 0);
        nVarZ.l().q(((View) a0().getParent()).getId(), fragmentA).g(null).i();
        return true;
    }

    public void g2(Preference preference) {
        h2(preference, null);
    }

    @Override // androidx.preference.DialogPreference.a
    public <T extends Preference> T h(CharSequence charSequence) {
        j jVar = this.d0;
        if (jVar == null) {
            return null;
        }
        return (T) jVar.a(charSequence);
    }

    public void i2(Drawable drawable) {
        this.c0.k(drawable);
    }

    public void j2(int i2) {
        this.c0.l(i2);
    }

    public void k2(PreferenceScreen preferenceScreen) {
        if (!this.d0.r(preferenceScreen) || preferenceScreen == null) {
            return;
        }
        d2();
        this.f0 = true;
        if (this.g0) {
            e2();
        }
    }

    public void l2(int i2, String str) {
        Preference preferenceO0;
        f2();
        PreferenceScreen preferenceScreenM = this.d0.m(v(), i2, null);
        Preference preference = preferenceScreenM;
        if (str != null) {
            preferenceO0 = preferenceScreenM.O0(str);
            if (!(preferenceO0 instanceof PreferenceScreen)) {
                preference = preferenceO0;
                throw new IllegalArgumentException("Preference object with key " + str + " is not a PreferenceScreen");
            }
        }
        preference = preferenceO0;
        k2((PreferenceScreen) preference);
    }

    @Override // androidx.fragment.app.Fragment
    public void v0(Bundle bundle) {
        super.v0(bundle);
        TypedValue typedValue = new TypedValue();
        o().getTheme().resolveAttribute(m.j, typedValue, true);
        int i2 = typedValue.resourceId;
        if (i2 == 0) {
            i2 = s.f2039a;
        }
        o().getTheme().applyStyle(i2, false);
        j jVar = new j(v());
        this.d0 = jVar;
        jVar.p(this);
        b2(bundle, t() != null ? t().getString("androidx.preference.PreferenceFragmentCompat.PREFERENCE_ROOT") : null);
    }

    @Override // androidx.fragment.app.Fragment
    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        TypedArray typedArrayObtainStyledAttributes = v().obtainStyledAttributes(null, t.e1, m.f2019g, 0);
        this.h0 = typedArrayObtainStyledAttributes.getResourceId(t.f1, this.h0);
        Drawable drawable = typedArrayObtainStyledAttributes.getDrawable(t.g1);
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(t.h1, -1);
        boolean z = typedArrayObtainStyledAttributes.getBoolean(t.i1, true);
        typedArrayObtainStyledAttributes.recycle();
        LayoutInflater layoutInflaterCloneInContext = layoutInflater.cloneInContext(v());
        View viewInflate = layoutInflaterCloneInContext.inflate(this.h0, viewGroup, false);
        View viewFindViewById = viewInflate.findViewById(R.id.list_container);
        if (!(viewFindViewById instanceof ViewGroup)) {
            throw new IllegalStateException("Content has view with id attribute 'android.R.id.list_container' that is not a ViewGroup class");
        }
        ViewGroup viewGroup2 = (ViewGroup) viewFindViewById;
        RecyclerView recyclerViewC2 = c2(layoutInflaterCloneInContext, viewGroup2, bundle);
        if (recyclerViewC2 == null) {
            throw new RuntimeException("Could not create RecyclerView");
        }
        this.e0 = recyclerViewC2;
        recyclerViewC2.h(this.c0);
        i2(drawable);
        if (dimensionPixelSize != -1) {
            j2(dimensionPixelSize);
        }
        this.c0.j(z);
        if (this.e0.getParent() == null) {
            viewGroup2.addView(this.e0);
        }
        this.j0.post(this.k0);
        return viewInflate;
    }
}
