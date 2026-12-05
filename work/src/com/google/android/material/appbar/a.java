package com.google.android.material.appbar;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.OverScroller;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import b.g.l.b0;

/* JADX INFO: compiled from: HeaderBehavior.java */
/* JADX INFO: loaded from: classes.dex */
abstract class a<V extends View> extends c<V> {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Runnable f6482d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    OverScroller f6483e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f6484f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f6485g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f6486h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f6487i;
    private VelocityTracker j;

    /* JADX INFO: renamed from: com.google.android.material.appbar.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: HeaderBehavior.java */
    private class RunnableC0171a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final CoordinatorLayout f6488b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final V f6489c;

        RunnableC0171a(CoordinatorLayout coordinatorLayout, V v) {
            this.f6488b = coordinatorLayout;
            this.f6489c = v;
        }

        @Override // java.lang.Runnable
        public void run() {
            OverScroller overScroller;
            if (this.f6489c == null || (overScroller = a.this.f6483e) == null) {
                return;
            }
            if (!overScroller.computeScrollOffset()) {
                a.this.N(this.f6488b, this.f6489c);
                return;
            }
            a aVar = a.this;
            aVar.P(this.f6488b, this.f6489c, aVar.f6483e.getCurrY());
            b0.i0(this.f6489c, this);
        }
    }

    public a() {
        this.f6485g = -1;
        this.f6487i = -1;
    }

    private void I() {
        if (this.j == null) {
            this.j = VelocityTracker.obtain();
        }
    }

    /* JADX WARN: Code duplicated, block: B:27:0x007b  */
    /* JADX WARN: Code duplicated, block: B:30:0x0085  */
    /* JADX WARN: Code duplicated, block: B:33:0x008c A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:37:? A[ADDED_TO_REGION, RETURN, SYNTHETIC] */
    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public boolean D(CoordinatorLayout coordinatorLayout, V v, MotionEvent motionEvent) {
        boolean z;
        VelocityTracker velocityTracker;
        VelocityTracker velocityTracker2;
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 1) {
            VelocityTracker velocityTracker3 = this.j;
            if (velocityTracker3 != null) {
                velocityTracker3.addMovement(motionEvent);
                this.j.computeCurrentVelocity(1000);
                J(coordinatorLayout, v, -L(v), 0, this.j.getYVelocity(this.f6485g));
                z = true;
            }
            this.f6484f = false;
            this.f6485g = -1;
            velocityTracker = this.j;
            if (velocityTracker != null) {
                velocityTracker.recycle();
                this.j = null;
            }
            velocityTracker2 = this.j;
            if (velocityTracker2 != null) {
                velocityTracker2.addMovement(motionEvent);
            }
            if (this.f6484f) {
                return true;
            }
        }
        if (actionMasked == 2) {
            int iFindPointerIndex = motionEvent.findPointerIndex(this.f6485g);
            if (iFindPointerIndex == -1) {
                return false;
            }
            int y = (int) motionEvent.getY(iFindPointerIndex);
            int i2 = this.f6486h - y;
            this.f6486h = y;
            O(coordinatorLayout, v, i2, K(v), 0);
        } else if (actionMasked != 3) {
            if (actionMasked == 6) {
                int i3 = motionEvent.getActionIndex() == 0 ? 1 : 0;
                this.f6485g = motionEvent.getPointerId(i3);
                this.f6486h = (int) (motionEvent.getY(i3) + 0.5f);
            }
        }
        z = false;
        velocityTracker2 = this.j;
        if (velocityTracker2 != null) {
            velocityTracker2.addMovement(motionEvent);
        }
        return !this.f6484f || z;
        z = false;
        this.f6484f = false;
        this.f6485g = -1;
        velocityTracker = this.j;
        if (velocityTracker != null) {
            velocityTracker.recycle();
            this.j = null;
        }
        velocityTracker2 = this.j;
        if (velocityTracker2 != null) {
            velocityTracker2.addMovement(motionEvent);
        }
        if (this.f6484f) {
            return true;
        }
    }

    abstract boolean H(V v);

    final boolean J(CoordinatorLayout coordinatorLayout, V v, int i2, int i3, float f2) {
        Runnable runnable = this.f6482d;
        if (runnable != null) {
            v.removeCallbacks(runnable);
            this.f6482d = null;
        }
        if (this.f6483e == null) {
            this.f6483e = new OverScroller(v.getContext());
        }
        this.f6483e.fling(0, E(), 0, Math.round(f2), 0, 0, i2, i3);
        if (!this.f6483e.computeScrollOffset()) {
            N(coordinatorLayout, v);
            return false;
        }
        RunnableC0171a runnableC0171a = new RunnableC0171a(coordinatorLayout, v);
        this.f6482d = runnableC0171a;
        b0.i0(v, runnableC0171a);
        return true;
    }

    abstract int K(V v);

    abstract int L(V v);

    abstract int M();

    abstract void N(CoordinatorLayout coordinatorLayout, V v);

    final int O(CoordinatorLayout coordinatorLayout, V v, int i2, int i3, int i4) {
        return Q(coordinatorLayout, v, M() - i2, i3, i4);
    }

    int P(CoordinatorLayout coordinatorLayout, V v, int i2) {
        return Q(coordinatorLayout, v, i2, Integer.MIN_VALUE, Integer.MAX_VALUE);
    }

    abstract int Q(CoordinatorLayout coordinatorLayout, V v, int i2, int i3, int i4);

    @Override // androidx.coordinatorlayout.widget.CoordinatorLayout.c
    public boolean k(CoordinatorLayout coordinatorLayout, V v, MotionEvent motionEvent) {
        int iFindPointerIndex;
        if (this.f6487i < 0) {
            this.f6487i = ViewConfiguration.get(coordinatorLayout.getContext()).getScaledTouchSlop();
        }
        if (motionEvent.getActionMasked() == 2 && this.f6484f) {
            int i2 = this.f6485g;
            if (i2 == -1 || (iFindPointerIndex = motionEvent.findPointerIndex(i2)) == -1) {
                return false;
            }
            int y = (int) motionEvent.getY(iFindPointerIndex);
            if (Math.abs(y - this.f6486h) > this.f6487i) {
                this.f6486h = y;
                return true;
            }
        }
        if (motionEvent.getActionMasked() == 0) {
            this.f6485g = -1;
            int x = (int) motionEvent.getX();
            int y2 = (int) motionEvent.getY();
            boolean z = H(v) && coordinatorLayout.B(v, x, y2);
            this.f6484f = z;
            if (z) {
                this.f6486h = y2;
                this.f6485g = motionEvent.getPointerId(0);
                I();
                OverScroller overScroller = this.f6483e;
                if (overScroller != null && !overScroller.isFinished()) {
                    this.f6483e.abortAnimation();
                    return true;
                }
            }
        }
        VelocityTracker velocityTracker = this.j;
        if (velocityTracker != null) {
            velocityTracker.addMovement(motionEvent);
        }
        return false;
    }

    public a(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f6485g = -1;
        this.f6487i = -1;
    }
}
