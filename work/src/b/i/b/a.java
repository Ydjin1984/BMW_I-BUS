package b.i.b;

import android.graphics.Rect;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import b.d.h;
import b.g.l.b0;
import b.g.l.d;
import b.g.l.k0.e;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: ExploreByTouchHelper.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class a extends d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final Rect f3288d = new Rect(Integer.MAX_VALUE, Integer.MAX_VALUE, Integer.MIN_VALUE, Integer.MIN_VALUE);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final b.i.b.b.a<b.g.l.k0.c> f3289e = new C0061a();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final b.i.b.b.InterfaceC0062b<h<b.g.l.k0.c>, b.g.l.k0.c> f3290f = new b();
    private final AccessibilityManager k;
    private final View l;
    private c m;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Rect f3291g = new Rect();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final Rect f3292h = new Rect();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final Rect f3293i = new Rect();
    private final int[] j = new int[2];
    int n = Integer.MIN_VALUE;
    int o = Integer.MIN_VALUE;
    private int p = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: b.i.b.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: ExploreByTouchHelper.java */
    class C0061a implements b.i.b.b.a<b.g.l.k0.c> {
        C0061a() {
        }

        @Override // b.i.b.b.a
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public void a(b.g.l.k0.c cVar, Rect rect) {
            cVar.m(rect);
        }
    }

    /* JADX INFO: compiled from: ExploreByTouchHelper.java */
    class b implements b.i.b.b.InterfaceC0062b<h<b.g.l.k0.c>, b.g.l.k0.c> {
        b() {
        }

        @Override // b.i.b.b.InterfaceC0062b
        /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
        public b.g.l.k0.c b(h<b.g.l.k0.c> hVar, int i2) {
            return hVar.m(i2);
        }

        @Override // b.i.b.b.InterfaceC0062b
        /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
        public int a(h<b.g.l.k0.c> hVar) {
            return hVar.l();
        }
    }

    /* JADX INFO: compiled from: ExploreByTouchHelper.java */
    private class c extends b.g.l.k0.d {
        c() {
        }

        @Override // b.g.l.k0.d
        public b.g.l.k0.c b(int i2) {
            return b.g.l.k0.c.Q(a.this.H(i2));
        }

        @Override // b.g.l.k0.d
        public b.g.l.k0.c d(int i2) {
            int i3 = i2 == 2 ? a.this.n : a.this.o;
            if (i3 == Integer.MIN_VALUE) {
                return null;
            }
            return b(i3);
        }

        @Override // b.g.l.k0.d
        public boolean f(int i2, int i3, Bundle bundle) {
            return a.this.P(i2, i3, bundle);
        }
    }

    public a(View view) {
        if (view == null) {
            throw new IllegalArgumentException("View may not be null");
        }
        this.l = view;
        this.k = (AccessibilityManager) view.getContext().getSystemService("accessibility");
        view.setFocusable(true);
        if (b0.B(view) == 0) {
            b0.A0(view, 1);
        }
    }

    private static Rect D(View view, int i2, Rect rect) {
        int width = view.getWidth();
        int height = view.getHeight();
        if (i2 == 17) {
            rect.set(width, 0, width, height);
        } else if (i2 == 33) {
            rect.set(0, height, width, height);
        } else if (i2 == 66) {
            rect.set(-1, 0, -1, height);
        } else {
            if (i2 != 130) {
                throw new IllegalArgumentException("direction must be one of {FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
            }
            rect.set(0, -1, width, -1);
        }
        return rect;
    }

    private boolean E(Rect rect) {
        if (rect == null || rect.isEmpty() || this.l.getWindowVisibility() != 0) {
            return false;
        }
        Object parent = this.l.getParent();
        while (parent instanceof View) {
            View view = (View) parent;
            if (view.getAlpha() <= 0.0f || view.getVisibility() != 0) {
                return false;
            }
            parent = view.getParent();
        }
        return parent != null;
    }

    private static int F(int i2) {
        if (i2 == 19) {
            return 33;
        }
        if (i2 != 21) {
            return i2 != 22 ? 130 : 66;
        }
        return 17;
    }

    private boolean G(int i2, Rect rect) {
        b.g.l.k0.c cVar;
        h<b.g.l.k0.c> hVarY = y();
        int i3 = this.o;
        b.g.l.k0.c cVarE = i3 == Integer.MIN_VALUE ? null : hVarY.e(i3);
        if (i2 == 1 || i2 == 2) {
            cVar = (b.g.l.k0.c) b.i.b.b.d(hVarY, f3290f, f3289e, cVarE, i2, b0.D(this.l) == 1, false);
        } else {
            if (i2 != 17 && i2 != 33 && i2 != 66 && i2 != 130) {
                throw new IllegalArgumentException("direction must be one of {FOCUS_FORWARD, FOCUS_BACKWARD, FOCUS_UP, FOCUS_DOWN, FOCUS_LEFT, FOCUS_RIGHT}.");
            }
            Rect rect2 = new Rect();
            int i4 = this.o;
            if (i4 != Integer.MIN_VALUE) {
                z(i4, rect2);
            } else if (rect != null) {
                rect2.set(rect);
            } else {
                D(this.l, i2, rect2);
            }
            cVar = (b.g.l.k0.c) b.i.b.b.c(hVarY, f3290f, f3289e, cVarE, rect2, i2);
        }
        return T(cVar != null ? hVarY.h(hVarY.g(cVar)) : Integer.MIN_VALUE);
    }

    private boolean Q(int i2, int i3, Bundle bundle) {
        if (i3 == 1) {
            return T(i2);
        }
        if (i3 == 2) {
            return o(i2);
        }
        if (i3 != 64) {
            return i3 != 128 ? J(i2, i3, bundle) : n(i2);
        }
        return S(i2);
    }

    private boolean R(int i2, Bundle bundle) {
        return b0.f0(this.l, i2, bundle);
    }

    private boolean S(int i2) {
        int i3;
        if (!this.k.isEnabled() || !this.k.isTouchExplorationEnabled() || (i3 = this.n) == i2) {
            return false;
        }
        if (i3 != Integer.MIN_VALUE) {
            n(i3);
        }
        this.n = i2;
        this.l.invalidate();
        U(i2, 32768);
        return true;
    }

    private void V(int i2) {
        int i3 = this.p;
        if (i3 == i2) {
            return;
        }
        this.p = i2;
        U(i2, 128);
        U(i3, 256);
    }

    private boolean n(int i2) {
        if (this.n != i2) {
            return false;
        }
        this.n = Integer.MIN_VALUE;
        this.l.invalidate();
        U(i2, 65536);
        return true;
    }

    private boolean p() {
        int i2 = this.o;
        return i2 != Integer.MIN_VALUE && J(i2, 16, null);
    }

    private AccessibilityEvent q(int i2, int i3) {
        return i2 != -1 ? r(i2, i3) : s(i3);
    }

    private AccessibilityEvent r(int i2, int i3) {
        AccessibilityEvent accessibilityEventObtain = AccessibilityEvent.obtain(i3);
        b.g.l.k0.c cVarH = H(i2);
        accessibilityEventObtain.getText().add(cVarH.x());
        accessibilityEventObtain.setContentDescription(cVarH.s());
        accessibilityEventObtain.setScrollable(cVarH.K());
        accessibilityEventObtain.setPassword(cVarH.J());
        accessibilityEventObtain.setEnabled(cVarH.F());
        accessibilityEventObtain.setChecked(cVarH.D());
        L(i2, accessibilityEventObtain);
        if (accessibilityEventObtain.getText().isEmpty() && accessibilityEventObtain.getContentDescription() == null) {
            throw new RuntimeException("Callbacks must add text or a content description in populateEventForVirtualViewId()");
        }
        accessibilityEventObtain.setClassName(cVarH.p());
        e.c(accessibilityEventObtain, this.l, i2);
        accessibilityEventObtain.setPackageName(this.l.getContext().getPackageName());
        return accessibilityEventObtain;
    }

    private AccessibilityEvent s(int i2) {
        AccessibilityEvent accessibilityEventObtain = AccessibilityEvent.obtain(i2);
        this.l.onInitializeAccessibilityEvent(accessibilityEventObtain);
        return accessibilityEventObtain;
    }

    private b.g.l.k0.c t(int i2) {
        b.g.l.k0.c cVarO = b.g.l.k0.c.O();
        cVarO.g0(true);
        cVarO.i0(true);
        cVarO.b0("android.view.View");
        Rect rect = f3288d;
        cVarO.X(rect);
        cVarO.Y(rect);
        cVarO.p0(this.l);
        N(i2, cVarO);
        if (cVarO.x() == null && cVarO.s() == null) {
            throw new RuntimeException("Callbacks must add text or a content description in populateNodeForVirtualViewId()");
        }
        cVarO.m(this.f3292h);
        if (this.f3292h.equals(rect)) {
            throw new RuntimeException("Callbacks must set parent bounds in populateNodeForVirtualViewId()");
        }
        int iK = cVarO.k();
        if ((iK & 64) != 0) {
            throw new RuntimeException("Callbacks must not add ACTION_ACCESSIBILITY_FOCUS in populateNodeForVirtualViewId()");
        }
        if ((iK & 128) != 0) {
            throw new RuntimeException("Callbacks must not add ACTION_CLEAR_ACCESSIBILITY_FOCUS in populateNodeForVirtualViewId()");
        }
        cVarO.n0(this.l.getContext().getPackageName());
        cVarO.x0(this.l, i2);
        if (this.n == i2) {
            cVarO.V(true);
            cVarO.a(128);
        } else {
            cVarO.V(false);
            cVarO.a(64);
        }
        boolean z = this.o == i2;
        if (z) {
            cVarO.a(2);
        } else if (cVarO.G()) {
            cVarO.a(1);
        }
        cVarO.j0(z);
        this.l.getLocationOnScreen(this.j);
        cVarO.n(this.f3291g);
        if (this.f3291g.equals(rect)) {
            cVarO.m(this.f3291g);
            if (cVarO.f3236c != -1) {
                b.g.l.k0.c cVarO2 = b.g.l.k0.c.O();
                for (int i3 = cVarO.f3236c; i3 != -1; i3 = cVarO2.f3236c) {
                    cVarO2.q0(this.l, -1);
                    cVarO2.X(f3288d);
                    N(i3, cVarO2);
                    cVarO2.m(this.f3292h);
                    Rect rect2 = this.f3291g;
                    Rect rect3 = this.f3292h;
                    rect2.offset(rect3.left, rect3.top);
                }
                cVarO2.S();
            }
            this.f3291g.offset(this.j[0] - this.l.getScrollX(), this.j[1] - this.l.getScrollY());
        }
        if (this.l.getLocalVisibleRect(this.f3293i)) {
            this.f3293i.offset(this.j[0] - this.l.getScrollX(), this.j[1] - this.l.getScrollY());
            if (this.f3291g.intersect(this.f3293i)) {
                cVarO.Y(this.f3291g);
                if (E(this.f3291g)) {
                    cVarO.B0(true);
                }
            }
        }
        return cVarO;
    }

    private b.g.l.k0.c u() {
        b.g.l.k0.c cVarP = b.g.l.k0.c.P(this.l);
        b0.d0(this.l, cVarP);
        ArrayList arrayList = new ArrayList();
        C(arrayList);
        if (cVarP.o() > 0 && arrayList.size() > 0) {
            throw new RuntimeException("Views cannot have both real and virtual children");
        }
        int size = arrayList.size();
        for (int i2 = 0; i2 < size; i2++) {
            cVarP.d(this.l, ((Integer) arrayList.get(i2)).intValue());
        }
        return cVarP;
    }

    private h<b.g.l.k0.c> y() {
        ArrayList arrayList = new ArrayList();
        C(arrayList);
        h<b.g.l.k0.c> hVar = new h<>();
        for (int i2 = 0; i2 < arrayList.size(); i2++) {
            hVar.i(arrayList.get(i2).intValue(), t(arrayList.get(i2).intValue()));
        }
        return hVar;
    }

    private void z(int i2, Rect rect) {
        H(i2).m(rect);
    }

    public final int A() {
        return this.o;
    }

    protected abstract int B(float f2, float f3);

    protected abstract void C(List<Integer> list);

    b.g.l.k0.c H(int i2) {
        return i2 == -1 ? u() : t(i2);
    }

    public final void I(boolean z, int i2, Rect rect) {
        int i3 = this.o;
        if (i3 != Integer.MIN_VALUE) {
            o(i3);
        }
        if (z) {
            G(i2, rect);
        }
    }

    protected abstract boolean J(int i2, int i3, Bundle bundle);

    protected void K(AccessibilityEvent accessibilityEvent) {
    }

    protected void L(int i2, AccessibilityEvent accessibilityEvent) {
    }

    protected void M(b.g.l.k0.c cVar) {
    }

    protected abstract void N(int i2, b.g.l.k0.c cVar);

    protected void O(int i2, boolean z) {
    }

    boolean P(int i2, int i3, Bundle bundle) {
        return i2 != -1 ? Q(i2, i3, bundle) : R(i3, bundle);
    }

    public final boolean T(int i2) {
        int i3;
        if ((!this.l.isFocused() && !this.l.requestFocus()) || (i3 = this.o) == i2) {
            return false;
        }
        if (i3 != Integer.MIN_VALUE) {
            o(i3);
        }
        if (i2 == Integer.MIN_VALUE) {
            return false;
        }
        this.o = i2;
        O(i2, true);
        U(i2, 8);
        return true;
    }

    public final boolean U(int i2, int i3) {
        ViewParent parent;
        if (i2 == Integer.MIN_VALUE || !this.k.isEnabled() || (parent = this.l.getParent()) == null) {
            return false;
        }
        return parent.requestSendAccessibilityEvent(this.l, q(i2, i3));
    }

    @Override // b.g.l.d
    public b.g.l.k0.d b(View view) {
        if (this.m == null) {
            this.m = new c();
        }
        return this.m;
    }

    @Override // b.g.l.d
    public void f(View view, AccessibilityEvent accessibilityEvent) {
        super.f(view, accessibilityEvent);
        K(accessibilityEvent);
    }

    @Override // b.g.l.d
    public void g(View view, b.g.l.k0.c cVar) {
        super.g(view, cVar);
        M(cVar);
    }

    public final boolean o(int i2) {
        if (this.o != i2) {
            return false;
        }
        this.o = Integer.MIN_VALUE;
        O(i2, false);
        U(i2, 8);
        return true;
    }

    public final boolean v(MotionEvent motionEvent) {
        if (!this.k.isEnabled() || !this.k.isTouchExplorationEnabled()) {
            return false;
        }
        int action = motionEvent.getAction();
        if (action == 7 || action == 9) {
            int iB = B(motionEvent.getX(), motionEvent.getY());
            V(iB);
            return iB != Integer.MIN_VALUE;
        }
        if (action != 10 || this.p == Integer.MIN_VALUE) {
            return false;
        }
        V(Integer.MIN_VALUE);
        return true;
    }

    public final boolean w(KeyEvent keyEvent) {
        int i2 = 0;
        if (keyEvent.getAction() == 1) {
            return false;
        }
        int keyCode = keyEvent.getKeyCode();
        if (keyCode == 61) {
            if (keyEvent.hasNoModifiers()) {
                return G(2, null);
            }
            if (keyEvent.hasModifiers(1)) {
                return G(1, null);
            }
            return false;
        }
        if (keyCode != 66) {
            switch (keyCode) {
                case 19:
                case 20:
                case 21:
                case 22:
                    if (!keyEvent.hasNoModifiers()) {
                        return false;
                    }
                    int iF = F(keyCode);
                    int repeatCount = keyEvent.getRepeatCount() + 1;
                    boolean z = false;
                    while (i2 < repeatCount && G(iF, null)) {
                        i2++;
                        z = true;
                    }
                    return z;
                case 23:
                    break;
                default:
                    return false;
            }
        }
        if (!keyEvent.hasNoModifiers() || keyEvent.getRepeatCount() != 0) {
            return false;
        }
        p();
        return true;
    }

    public final int x() {
        return this.n;
    }
}
