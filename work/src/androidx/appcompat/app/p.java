package androidx.appcompat.app;

import android.R;
import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.view.KeyCharacterMap;
import android.view.KeyEvent;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.Interpolator;
import androidx.appcompat.widget.ActionBarContainer;
import androidx.appcompat.widget.ActionBarContextView;
import androidx.appcompat.widget.ActionBarOverlayLayout;
import androidx.appcompat.widget.Toolbar;
import androidx.appcompat.widget.h0;
import androidx.appcompat.widget.u0;
import b.g.l.b0;
import b.g.l.f0;
import b.g.l.g0;
import b.g.l.i0;
import java.lang.ref.WeakReference;
import java.util.ArrayList;

/* JADX INFO: compiled from: WindowDecorActionBar.java */
/* JADX INFO: loaded from: classes.dex */
public class p extends androidx.appcompat.app.a implements ActionBarOverlayLayout.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final Interpolator f311a = new AccelerateInterpolator();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final Interpolator f312b = new DecelerateInterpolator();
    b.a.o.h A;
    private boolean B;
    boolean C;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    Context f313c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Context f314d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Activity f315e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    ActionBarOverlayLayout f316f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    ActionBarContainer f317g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    h0 f318h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    ActionBarContextView f319i;
    View j;
    u0 k;
    private boolean n;
    d o;
    b.a.o.b p;
    b.a.o.b.a q;
    private boolean r;
    private boolean t;
    boolean w;
    boolean x;
    private boolean y;
    private ArrayList<?> l = new ArrayList<>();
    private int m = -1;
    private ArrayList<androidx.appcompat.app.a.b> s = new ArrayList<>();
    private int u = 0;
    boolean v = true;
    private boolean z = true;
    final g0 D = new a();
    final g0 E = new b();
    final i0 F = new c();

    /* JADX INFO: compiled from: WindowDecorActionBar.java */
    class a extends b.g.l.h0 {
        a() {
        }

        @Override // b.g.l.g0
        public void a(View view) {
            View view2;
            p pVar = p.this;
            if (pVar.v && (view2 = pVar.j) != null) {
                view2.setTranslationY(0.0f);
                p.this.f317g.setTranslationY(0.0f);
            }
            p.this.f317g.setVisibility(8);
            p.this.f317g.setTransitioning(false);
            p pVar2 = p.this;
            pVar2.A = null;
            pVar2.E();
            ActionBarOverlayLayout actionBarOverlayLayout = p.this.f316f;
            if (actionBarOverlayLayout != null) {
                b0.n0(actionBarOverlayLayout);
            }
        }
    }

    /* JADX INFO: compiled from: WindowDecorActionBar.java */
    class b extends b.g.l.h0 {
        b() {
        }

        @Override // b.g.l.g0
        public void a(View view) {
            p pVar = p.this;
            pVar.A = null;
            pVar.f317g.requestLayout();
        }
    }

    /* JADX INFO: compiled from: WindowDecorActionBar.java */
    class c implements i0 {
        c() {
        }

        @Override // b.g.l.i0
        public void a(View view) {
            ((View) p.this.f317g.getParent()).invalidate();
        }
    }

    /* JADX INFO: compiled from: WindowDecorActionBar.java */
    public class d extends b.a.o.b implements androidx.appcompat.view.menu.g.a {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final Context f323d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final androidx.appcompat.view.menu.g f324e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private b.a.o.b.a f325f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private WeakReference<View> f326g;

        public d(Context context, b.a.o.b.a aVar) {
            this.f323d = context;
            this.f325f = aVar;
            androidx.appcompat.view.menu.g gVarW = new androidx.appcompat.view.menu.g(context).W(1);
            this.f324e = gVarW;
            gVarW.V(this);
        }

        @Override // androidx.appcompat.view.menu.g.a
        public boolean a(androidx.appcompat.view.menu.g gVar, MenuItem menuItem) {
            b.a.o.b.a aVar = this.f325f;
            if (aVar != null) {
                return aVar.b(this, menuItem);
            }
            return false;
        }

        @Override // androidx.appcompat.view.menu.g.a
        public void b(androidx.appcompat.view.menu.g gVar) {
            if (this.f325f == null) {
                return;
            }
            k();
            p.this.f319i.l();
        }

        @Override // b.a.o.b
        public void c() {
            p pVar = p.this;
            if (pVar.o != this) {
                return;
            }
            if (p.D(pVar.w, pVar.x, false)) {
                this.f325f.d(this);
            } else {
                p pVar2 = p.this;
                pVar2.p = this;
                pVar2.q = this.f325f;
            }
            this.f325f = null;
            p.this.C(false);
            p.this.f319i.g();
            p pVar3 = p.this;
            pVar3.f316f.setHideOnContentScrollEnabled(pVar3.C);
            p.this.o = null;
        }

        @Override // b.a.o.b
        public View d() {
            WeakReference<View> weakReference = this.f326g;
            if (weakReference != null) {
                return weakReference.get();
            }
            return null;
        }

        @Override // b.a.o.b
        public Menu e() {
            return this.f324e;
        }

        @Override // b.a.o.b
        public MenuInflater f() {
            return new b.a.o.g(this.f323d);
        }

        @Override // b.a.o.b
        public CharSequence g() {
            return p.this.f319i.getSubtitle();
        }

        @Override // b.a.o.b
        public CharSequence i() {
            return p.this.f319i.getTitle();
        }

        @Override // b.a.o.b
        public void k() {
            if (p.this.o != this) {
                return;
            }
            this.f324e.h0();
            try {
                this.f325f.a(this, this.f324e);
            } finally {
                this.f324e.g0();
            }
        }

        @Override // b.a.o.b
        public boolean l() {
            return p.this.f319i.j();
        }

        @Override // b.a.o.b
        public void m(View view) {
            p.this.f319i.setCustomView(view);
            this.f326g = new WeakReference<>(view);
        }

        @Override // b.a.o.b
        public void n(int i2) {
            o(p.this.f313c.getResources().getString(i2));
        }

        @Override // b.a.o.b
        public void o(CharSequence charSequence) {
            p.this.f319i.setSubtitle(charSequence);
        }

        @Override // b.a.o.b
        public void q(int i2) {
            r(p.this.f313c.getResources().getString(i2));
        }

        @Override // b.a.o.b
        public void r(CharSequence charSequence) {
            p.this.f319i.setTitle(charSequence);
        }

        @Override // b.a.o.b
        public void s(boolean z) {
            super.s(z);
            p.this.f319i.setTitleOptional(z);
        }

        public boolean t() {
            this.f324e.h0();
            try {
                return this.f325f.c(this, this.f324e);
            } finally {
                this.f324e.g0();
            }
        }
    }

    public p(Activity activity, boolean z) {
        this.f315e = activity;
        View decorView = activity.getWindow().getDecorView();
        K(decorView);
        if (z) {
            return;
        }
        this.j = decorView.findViewById(R.id.content);
    }

    static boolean D(boolean z, boolean z2, boolean z3) {
        if (z3) {
            return true;
        }
        return (z || z2) ? false : true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private h0 H(View view) {
        if (view instanceof h0) {
            return (h0) view;
        }
        if (view instanceof Toolbar) {
            return ((Toolbar) view).getWrapper();
        }
        StringBuilder sb = new StringBuilder();
        sb.append("Can't make a decor toolbar out of ");
        sb.append(view != 0 ? view.getClass().getSimpleName() : "null");
        throw new IllegalStateException(sb.toString());
    }

    private void J() {
        if (this.y) {
            this.y = false;
            ActionBarOverlayLayout actionBarOverlayLayout = this.f316f;
            if (actionBarOverlayLayout != null) {
                actionBarOverlayLayout.setShowingForActionMode(false);
            }
            S(false);
        }
    }

    private void K(View view) {
        ActionBarOverlayLayout actionBarOverlayLayout = (ActionBarOverlayLayout) view.findViewById(b.a.f.p);
        this.f316f = actionBarOverlayLayout;
        if (actionBarOverlayLayout != null) {
            actionBarOverlayLayout.setActionBarVisibilityCallback(this);
        }
        this.f318h = H(view.findViewById(b.a.f.f2467a));
        this.f319i = (ActionBarContextView) view.findViewById(b.a.f.f2472f);
        ActionBarContainer actionBarContainer = (ActionBarContainer) view.findViewById(b.a.f.f2469c);
        this.f317g = actionBarContainer;
        h0 h0Var = this.f318h;
        if (h0Var == null || this.f319i == null || actionBarContainer == null) {
            throw new IllegalStateException(p.class.getSimpleName() + " can only be used with a compatible window decor layout");
        }
        this.f313c = h0Var.t();
        boolean z = (this.f318h.k() & 4) != 0;
        if (z) {
            this.n = true;
        }
        b.a.o.a aVarB = b.a.o.a.b(this.f313c);
        P(aVarB.a() || z);
        N(aVarB.g());
        TypedArray typedArrayObtainStyledAttributes = this.f313c.obtainStyledAttributes(null, b.a.j.f2499a, b.a.a.f2433c, 0);
        if (typedArrayObtainStyledAttributes.getBoolean(b.a.j.k, false)) {
            O(true);
        }
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(b.a.j.f2507i, 0);
        if (dimensionPixelSize != 0) {
            M(dimensionPixelSize);
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    private void N(boolean z) {
        this.t = z;
        if (z) {
            this.f317g.setTabContainer(null);
            this.f318h.o(this.k);
        } else {
            this.f318h.o(null);
            this.f317g.setTabContainer(this.k);
        }
        boolean z2 = I() == 2;
        u0 u0Var = this.k;
        if (u0Var != null) {
            if (z2) {
                u0Var.setVisibility(0);
                ActionBarOverlayLayout actionBarOverlayLayout = this.f316f;
                if (actionBarOverlayLayout != null) {
                    b0.n0(actionBarOverlayLayout);
                }
            } else {
                u0Var.setVisibility(8);
            }
        }
        this.f318h.A(!this.t && z2);
        this.f316f.setHasNonEmbeddedTabs(!this.t && z2);
    }

    private boolean Q() {
        return b0.U(this.f317g);
    }

    private void R() {
        if (this.y) {
            return;
        }
        this.y = true;
        ActionBarOverlayLayout actionBarOverlayLayout = this.f316f;
        if (actionBarOverlayLayout != null) {
            actionBarOverlayLayout.setShowingForActionMode(true);
        }
        S(false);
    }

    private void S(boolean z) {
        if (D(this.w, this.x, this.y)) {
            if (this.z) {
                return;
            }
            this.z = true;
            G(z);
            return;
        }
        if (this.z) {
            this.z = false;
            F(z);
        }
    }

    @Override // androidx.appcompat.app.a
    public void A(CharSequence charSequence) {
        this.f318h.setWindowTitle(charSequence);
    }

    @Override // androidx.appcompat.app.a
    public b.a.o.b B(b.a.o.b.a aVar) {
        d dVar = this.o;
        if (dVar != null) {
            dVar.c();
        }
        this.f316f.setHideOnContentScrollEnabled(false);
        this.f319i.k();
        d dVar2 = new d(this.f319i.getContext(), aVar);
        if (!dVar2.t()) {
            return null;
        }
        this.o = dVar2;
        dVar2.k();
        this.f319i.h(dVar2);
        C(true);
        return dVar2;
    }

    public void C(boolean z) {
        f0 f0VarV;
        f0 f0VarF;
        if (z) {
            R();
        } else {
            J();
        }
        if (!Q()) {
            if (z) {
                this.f318h.l(4);
                this.f319i.setVisibility(0);
                return;
            } else {
                this.f318h.l(0);
                this.f319i.setVisibility(8);
                return;
            }
        }
        if (z) {
            f0VarF = this.f318h.v(4, 100L);
            f0VarV = this.f319i.f(0, 200L);
        } else {
            f0VarV = this.f318h.v(0, 200L);
            f0VarF = this.f319i.f(8, 100L);
        }
        b.a.o.h hVar = new b.a.o.h();
        hVar.d(f0VarF, f0VarV);
        hVar.h();
    }

    void E() {
        b.a.o.b.a aVar = this.q;
        if (aVar != null) {
            aVar.d(this.p);
            this.p = null;
            this.q = null;
        }
    }

    public void F(boolean z) {
        View view;
        b.a.o.h hVar = this.A;
        if (hVar != null) {
            hVar.a();
        }
        if (this.u != 0 || (!this.B && !z)) {
            this.D.a(null);
            return;
        }
        this.f317g.setAlpha(1.0f);
        this.f317g.setTransitioning(true);
        b.a.o.h hVar2 = new b.a.o.h();
        float f2 = -this.f317g.getHeight();
        if (z) {
            int[] iArr = {0, 0};
            this.f317g.getLocationInWindow(iArr);
            f2 -= iArr[1];
        }
        f0 f0VarL = b0.d(this.f317g).l(f2);
        f0VarL.j(this.F);
        hVar2.c(f0VarL);
        if (this.v && (view = this.j) != null) {
            hVar2.c(b0.d(view).l(f2));
        }
        hVar2.f(f311a);
        hVar2.e(250L);
        hVar2.g(this.D);
        this.A = hVar2;
        hVar2.h();
    }

    public void G(boolean z) {
        View view;
        View view2;
        b.a.o.h hVar = this.A;
        if (hVar != null) {
            hVar.a();
        }
        this.f317g.setVisibility(0);
        if (this.u == 0 && (this.B || z)) {
            this.f317g.setTranslationY(0.0f);
            float f2 = -this.f317g.getHeight();
            if (z) {
                int[] iArr = {0, 0};
                this.f317g.getLocationInWindow(iArr);
                f2 -= iArr[1];
            }
            this.f317g.setTranslationY(f2);
            b.a.o.h hVar2 = new b.a.o.h();
            f0 f0VarL = b0.d(this.f317g).l(0.0f);
            f0VarL.j(this.F);
            hVar2.c(f0VarL);
            if (this.v && (view2 = this.j) != null) {
                view2.setTranslationY(f2);
                hVar2.c(b0.d(this.j).l(0.0f));
            }
            hVar2.f(f312b);
            hVar2.e(250L);
            hVar2.g(this.E);
            this.A = hVar2;
            hVar2.h();
        } else {
            this.f317g.setAlpha(1.0f);
            this.f317g.setTranslationY(0.0f);
            if (this.v && (view = this.j) != null) {
                view.setTranslationY(0.0f);
            }
            this.E.a(null);
        }
        ActionBarOverlayLayout actionBarOverlayLayout = this.f316f;
        if (actionBarOverlayLayout != null) {
            b0.n0(actionBarOverlayLayout);
        }
    }

    public int I() {
        return this.f318h.u();
    }

    public void L(int i2, int i3) {
        int iK = this.f318h.k();
        if ((i3 & 4) != 0) {
            this.n = true;
        }
        this.f318h.B((i2 & i3) | ((i3 ^ (-1)) & iK));
    }

    public void M(float f2) {
        b0.y0(this.f317g, f2);
    }

    public void O(boolean z) {
        if (z && !this.f316f.w()) {
            throw new IllegalStateException("Action bar must be in overlay mode (Window.FEATURE_OVERLAY_ACTION_BAR) to enable hide on content scroll");
        }
        this.C = z;
        this.f316f.setHideOnContentScrollEnabled(z);
    }

    public void P(boolean z) {
        this.f318h.r(z);
    }

    @Override // androidx.appcompat.widget.ActionBarOverlayLayout.d
    public void a(boolean z) {
        this.v = z;
    }

    @Override // androidx.appcompat.widget.ActionBarOverlayLayout.d
    public void b() {
        if (this.x) {
            this.x = false;
            S(true);
        }
    }

    @Override // androidx.appcompat.widget.ActionBarOverlayLayout.d
    public void c() {
        b.a.o.h hVar = this.A;
        if (hVar != null) {
            hVar.a();
            this.A = null;
        }
    }

    @Override // androidx.appcompat.widget.ActionBarOverlayLayout.d
    public void d(int i2) {
        this.u = i2;
    }

    @Override // androidx.appcompat.widget.ActionBarOverlayLayout.d
    public void e() {
        if (this.x) {
            return;
        }
        this.x = true;
        S(true);
    }

    @Override // androidx.appcompat.widget.ActionBarOverlayLayout.d
    public void f() {
    }

    @Override // androidx.appcompat.app.a
    public boolean h() {
        h0 h0Var = this.f318h;
        if (h0Var == null || !h0Var.x()) {
            return false;
        }
        this.f318h.collapseActionView();
        return true;
    }

    @Override // androidx.appcompat.app.a
    public void i(boolean z) {
        if (z == this.r) {
            return;
        }
        this.r = z;
        int size = this.s.size();
        for (int i2 = 0; i2 < size; i2++) {
            this.s.get(i2).a(z);
        }
    }

    @Override // androidx.appcompat.app.a
    public int j() {
        return this.f318h.k();
    }

    @Override // androidx.appcompat.app.a
    public Context k() {
        if (this.f314d == null) {
            TypedValue typedValue = new TypedValue();
            this.f313c.getTheme().resolveAttribute(b.a.a.f2437g, typedValue, true);
            int i2 = typedValue.resourceId;
            if (i2 != 0) {
                this.f314d = new ContextThemeWrapper(this.f313c, i2);
            } else {
                this.f314d = this.f313c;
            }
        }
        return this.f314d;
    }

    @Override // androidx.appcompat.app.a
    public void m(Configuration configuration) {
        N(b.a.o.a.b(this.f313c).g());
    }

    @Override // androidx.appcompat.app.a
    public boolean o(int i2, KeyEvent keyEvent) {
        Menu menuE;
        d dVar = this.o;
        if (dVar == null || (menuE = dVar.e()) == null) {
            return false;
        }
        menuE.setQwertyMode(KeyCharacterMap.load(keyEvent != null ? keyEvent.getDeviceId() : -1).getKeyboardType() != 1);
        return menuE.performShortcut(i2, keyEvent, 0);
    }

    @Override // androidx.appcompat.app.a
    public void r(boolean z) {
        if (this.n) {
            return;
        }
        s(z);
    }

    @Override // androidx.appcompat.app.a
    public void s(boolean z) {
        L(z ? 4 : 0, 4);
    }

    @Override // androidx.appcompat.app.a
    public void t(boolean z) {
        L(z ? 2 : 0, 2);
    }

    @Override // androidx.appcompat.app.a
    public void u(int i2) {
        this.f318h.q(i2);
    }

    @Override // androidx.appcompat.app.a
    public void v(Drawable drawable) {
        this.f318h.z(drawable);
    }

    @Override // androidx.appcompat.app.a
    public void w(Drawable drawable) {
        this.f318h.s(drawable);
    }

    @Override // androidx.appcompat.app.a
    public void x(boolean z) {
        b.a.o.h hVar;
        this.B = z;
        if (z || (hVar = this.A) == null) {
            return;
        }
        hVar.a();
    }

    @Override // androidx.appcompat.app.a
    public void y(CharSequence charSequence) {
        this.f318h.j(charSequence);
    }

    @Override // androidx.appcompat.app.a
    public void z(CharSequence charSequence) {
        this.f318h.setTitle(charSequence);
    }

    public p(Dialog dialog) {
        K(dialog.getWindow().getDecorView());
    }
}
