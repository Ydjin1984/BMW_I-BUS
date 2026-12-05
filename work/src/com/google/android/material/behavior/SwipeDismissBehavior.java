package com.google.android.material.behavior;

import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import b.g.l.b0;
import b.g.l.k0.f;

/* JADX INFO: loaded from: classes.dex */
public class SwipeDismissBehavior<V extends View> extends CoordinatorLayout.c<V> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    b.i.b.c f6511a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    c f6512b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f6513c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f6515e;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private float f6514d = 0.0f;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    int f6516f = 2;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    float f6517g = 0.5f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    float f6518h = 0.0f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    float f6519i = 0.5f;
    private final b.i.b.c.AbstractC0063c j = new a();

    class a extends b.i.b.c.AbstractC0063c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private int f6520a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f6521b = -1;

        a() {
        }

        private boolean n(View view, float f2) {
            if (f2 == 0.0f) {
                return Math.abs(view.getLeft() - this.f6520a) >= Math.round(((float) view.getWidth()) * SwipeDismissBehavior.this.f6517g);
            }
            boolean z = b0.D(view) == 1;
            int i2 = SwipeDismissBehavior.this.f6516f;
            if (i2 == 2) {
                return true;
            }
            if (i2 == 0) {
                if (z) {
                    if (f2 >= 0.0f) {
                        return false;
                    }
                } else if (f2 <= 0.0f) {
                    return false;
                }
                return true;
            }
            if (i2 != 1) {
                return false;
            }
            if (z) {
                if (f2 <= 0.0f) {
                    return false;
                }
            } else if (f2 >= 0.0f) {
                return false;
            }
            return true;
        }

        @Override // b.i.b.c.AbstractC0063c
        public int a(View view, int i2, int i3) {
            int width;
            int width2;
            int width3;
            boolean z = b0.D(view) == 1;
            int i4 = SwipeDismissBehavior.this.f6516f;
            if (i4 == 0) {
                if (z) {
                    width = this.f6520a - view.getWidth();
                    width2 = this.f6520a;
                } else {
                    width = this.f6520a;
                    width3 = view.getWidth();
                    width2 = width3 + width;
                }
            } else if (i4 != 1) {
                width = this.f6520a - view.getWidth();
                width2 = view.getWidth() + this.f6520a;
            } else if (z) {
                width = this.f6520a;
                width3 = view.getWidth();
                width2 = width3 + width;
            } else {
                width = this.f6520a - view.getWidth();
                width2 = this.f6520a;
            }
            return SwipeDismissBehavior.G(width, i2, width2);
        }

        @Override // b.i.b.c.AbstractC0063c
        public int b(View view, int i2, int i3) {
            return view.getTop();
        }

        @Override // b.i.b.c.AbstractC0063c
        public int d(View view) {
            return view.getWidth();
        }

        @Override // b.i.b.c.AbstractC0063c
        public void i(View view, int i2) {
            this.f6521b = i2;
            this.f6520a = view.getLeft();
            ViewParent parent = view.getParent();
            if (parent != null) {
                parent.requestDisallowInterceptTouchEvent(true);
            }
        }

        @Override // b.i.b.c.AbstractC0063c
        public void j(int i2) {
            c cVar = SwipeDismissBehavior.this.f6512b;
            if (cVar != null) {
                cVar.b(i2);
            }
        }

        @Override // b.i.b.c.AbstractC0063c
        public void k(View view, int i2, int i3, int i4, int i5) {
            float width = this.f6520a + (view.getWidth() * SwipeDismissBehavior.this.f6518h);
            float width2 = this.f6520a + (view.getWidth() * SwipeDismissBehavior.this.f6519i);
            float f2 = i2;
            if (f2 <= width) {
                view.setAlpha(1.0f);
            } else if (f2 >= width2) {
                view.setAlpha(0.0f);
            } else {
                view.setAlpha(SwipeDismissBehavior.F(0.0f, 1.0f - SwipeDismissBehavior.I(width, width2, f2), 1.0f));
            }
        }

        @Override // b.i.b.c.AbstractC0063c
        public void l(View view, float f2, float f3) {
            int i2;
            boolean z;
            c cVar;
            this.f6521b = -1;
            int width = view.getWidth();
            if (n(view, f2)) {
                int left = view.getLeft();
                int i3 = this.f6520a;
                i2 = left < i3 ? i3 - width : i3 + width;
                z = true;
            } else {
                i2 = this.f6520a;
                z = false;
            }
            if (SwipeDismissBehavior.this.f6511a.O(i2, view.getTop())) {
                b0.i0(view, new d(view, z));
            } else {
                if (!z || (cVar = SwipeDismissBehavior.this.f6512b) == null) {
                    return;
                }
                cVar.a(view);
            }
        }

        @Override // b.i.b.c.AbstractC0063c
        public boolean m(View view, int i2) {
            int i3 = this.f6521b;
            return (i3 == -1 || i3 == i2) && SwipeDismissBehavior.this.E(view);
        }
    }

    class b implements f {
        b() {
        }

        @Override // b.g.l.k0.f
        public boolean a(View view, f.a aVar) {
            boolean z = false;
            if (!SwipeDismissBehavior.this.E(view)) {
                return false;
            }
            boolean z2 = b0.D(view) == 1;
            int i2 = SwipeDismissBehavior.this.f6516f;
            if ((i2 == 0 && z2) || (i2 == 1 && !z2)) {
                z = true;
            }
            int width = view.getWidth();
            if (z) {
                width = -width;
            }
            b0.a0(view, width);
            view.setAlpha(0.0f);
            c cVar = SwipeDismissBehavior.this.f6512b;
            if (cVar != null) {
                cVar.a(view);
            }
            return true;
        }
    }

    public interface c {
        void a(View view);

        void b(int i2);
    }

    private class d implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final View f6524b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final boolean f6525c;

        d(View view, boolean z) {
            this.f6524b = view;
            this.f6525c = z;
        }

        @Override // java.lang.Runnable
        public void run() {
            c cVar;
            b.i.b.c cVar2 = SwipeDismissBehavior.this.f6511a;
            if (cVar2 != null && cVar2.m(true)) {
                b0.i0(this.f6524b, this);
            } else {
                if (!this.f6525c || (cVar = SwipeDismissBehavior.this.f6512b) == null) {
                    return;
                }
                cVar.a(this.f6524b);
            }
        }
    }

    static float F(float f2, float f3, float f4) {
        return Math.min(Math.max(f2, f3), f4);
    }

    static int G(int i2, int i3, int i4) {
        return Math.min(Math.max(i2, i3), i4);
    }

    private void H(ViewGroup viewGroup) {
        if (this.f6511a == null) {
            this.f6511a = this.f6515e ? b.i.b.c.n(viewGroup, this.f6514d, this.j) : b.i.b.c.o(viewGroup, this.j);
        }
    }

    static float I(float f2, float f3, float f4) {
        return (f4 - f2) / (f3 - f2);
    }

    private void M(View view) {
        b0.k0(view, 1048576);
        if (E(view)) {
            b0.m0(view, b.g.l.k0.c.a.u, null, new b());
        }
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public boolean D(CoordinatorLayout coordinatorLayout, V v, MotionEvent motionEvent) {
        b.i.b.c cVar = this.f6511a;
        if (cVar == null) {
            return false;
        }
        cVar.F(motionEvent);
        return true;
    }

    public boolean E(View view) {
        return true;
    }

    public void J(float f2) {
        this.f6519i = F(0.0f, f2, 1.0f);
    }

    public void K(float f2) {
        this.f6518h = F(0.0f, f2, 1.0f);
    }

    public void L(int i2) {
        this.f6516f = i2;
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public boolean k(CoordinatorLayout coordinatorLayout, V v, MotionEvent motionEvent) {
        boolean zB = this.f6513c;
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            zB = coordinatorLayout.B(v, (int) motionEvent.getX(), (int) motionEvent.getY());
            this.f6513c = zB;
        } else if (actionMasked == 1 || actionMasked == 3) {
            this.f6513c = false;
        }
        if (!zB) {
            return false;
        }
        H(coordinatorLayout);
        return this.f6511a.P(motionEvent);
    }

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public boolean l(CoordinatorLayout coordinatorLayout, V v, int i2) {
        boolean zL = super.l(coordinatorLayout, v, i2);
        if (b0.B(v) == 0) {
            b0.A0(v, 1);
            M(v);
        }
        return zL;
    }
}
