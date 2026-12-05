package c.a.a.a.i;

import android.annotation.SuppressLint;
import android.graphics.Matrix;
import android.util.Log;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.animation.AnimationUtils;
import c.a.a.a.d.j;
import c.a.a.a.l.h;
import c.a.a.a.l.i;

/* JADX INFO: compiled from: BarLineChartTouchListener.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends b<com.github.mikephil.charting.charts.a<? extends c.a.a.a.d.d<? extends c.a.a.a.g.b.b<? extends j>>>> {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Matrix f3802g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Matrix f3803h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private c.a.a.a.l.d f3804i;
    private c.a.a.a.l.d j;
    private float k;
    private float l;
    private float m;
    private c.a.a.a.g.b.d n;
    private VelocityTracker o;
    private long p;
    private c.a.a.a.l.d q;
    private c.a.a.a.l.d r;
    private float s;
    private float t;

    public a(com.github.mikephil.charting.charts.a<? extends c.a.a.a.d.d<? extends c.a.a.a.g.b.b<? extends j>>> aVar, Matrix matrix, float f2) {
        super(aVar);
        this.f3802g = new Matrix();
        this.f3803h = new Matrix();
        this.f3804i = c.a.a.a.l.d.c(0.0f, 0.0f);
        this.j = c.a.a.a.l.d.c(0.0f, 0.0f);
        this.k = 1.0f;
        this.l = 1.0f;
        this.m = 1.0f;
        this.p = 0L;
        this.q = c.a.a.a.l.d.c(0.0f, 0.0f);
        this.r = c.a.a.a.l.d.c(0.0f, 0.0f);
        this.f3802g = matrix;
        this.s = h.e(f2);
        this.t = h.e(3.5f);
    }

    private static float h(MotionEvent motionEvent) {
        return Math.abs(motionEvent.getX(0) - motionEvent.getX(1));
    }

    private static float i(MotionEvent motionEvent) {
        return Math.abs(motionEvent.getY(0) - motionEvent.getY(1));
    }

    private boolean j() {
        c.a.a.a.g.b.d dVar;
        return (this.n == null && ((com.github.mikephil.charting.charts.a) this.f3809f).F()) || ((dVar = this.n) != null && ((com.github.mikephil.charting.charts.a) this.f3809f).a(dVar.r()));
    }

    private static void k(c.a.a.a.l.d dVar, MotionEvent motionEvent) {
        float x = motionEvent.getX(0) + motionEvent.getX(1);
        float y = motionEvent.getY(0) + motionEvent.getY(1);
        dVar.f3858f = x / 2.0f;
        dVar.f3859g = y / 2.0f;
    }

    private void l(MotionEvent motionEvent, float f2, float f3) {
        this.f3805b = b.a.DRAG;
        this.f3802g.set(this.f3803h);
        c onChartGestureListener = ((com.github.mikephil.charting.charts.a) this.f3809f).getOnChartGestureListener();
        if (j()) {
            if (this.f3809f instanceof com.github.mikephil.charting.charts.c) {
                f2 = -f2;
            } else {
                f3 = -f3;
            }
        }
        this.f3802g.postTranslate(f2, f3);
        if (onChartGestureListener != null) {
            onChartGestureListener.h(motionEvent, f2, f3);
        }
    }

    private void m(MotionEvent motionEvent) {
        c.a.a.a.f.c cVarM = ((com.github.mikephil.charting.charts.a) this.f3809f).m(motionEvent.getX(), motionEvent.getY());
        if (cVarM == null || cVarM.a(this.f3807d)) {
            return;
        }
        this.f3807d = cVarM;
        ((com.github.mikephil.charting.charts.a) this.f3809f).o(cVarM, true);
    }

    private void n(MotionEvent motionEvent) {
        if (motionEvent.getPointerCount() >= 2) {
            c onChartGestureListener = ((com.github.mikephil.charting.charts.a) this.f3809f).getOnChartGestureListener();
            float fP = p(motionEvent);
            if (fP > this.t) {
                c.a.a.a.l.d dVar = this.j;
                c.a.a.a.l.d dVarG = g(dVar.f3858f, dVar.f3859g);
                i viewPortHandler = ((com.github.mikephil.charting.charts.a) this.f3809f).getViewPortHandler();
                int i2 = this.f3806c;
                if (i2 == 4) {
                    this.f3805b = b.a.PINCH_ZOOM;
                    float f2 = fP / this.m;
                    boolean z = f2 < 1.0f;
                    boolean zC = z ? viewPortHandler.c() : viewPortHandler.a();
                    boolean zD = z ? viewPortHandler.d() : viewPortHandler.b();
                    float f3 = ((com.github.mikephil.charting.charts.a) this.f3809f).O() ? f2 : 1.0f;
                    float f4 = ((com.github.mikephil.charting.charts.a) this.f3809f).P() ? f2 : 1.0f;
                    if (zD || zC) {
                        this.f3802g.set(this.f3803h);
                        this.f3802g.postScale(f3, f4, dVarG.f3858f, dVarG.f3859g);
                        if (onChartGestureListener != null) {
                            onChartGestureListener.g(motionEvent, f3, f4);
                        }
                    }
                } else if (i2 == 2 && ((com.github.mikephil.charting.charts.a) this.f3809f).O()) {
                    this.f3805b = b.a.X_ZOOM;
                    float fH = h(motionEvent) / this.k;
                    if (fH < 1.0f ? viewPortHandler.c() : viewPortHandler.a()) {
                        this.f3802g.set(this.f3803h);
                        this.f3802g.postScale(fH, 1.0f, dVarG.f3858f, dVarG.f3859g);
                        if (onChartGestureListener != null) {
                            onChartGestureListener.g(motionEvent, fH, 1.0f);
                        }
                    }
                } else if (this.f3806c == 3 && ((com.github.mikephil.charting.charts.a) this.f3809f).P()) {
                    this.f3805b = b.a.Y_ZOOM;
                    float fI = i(motionEvent) / this.l;
                    if (fI < 1.0f ? viewPortHandler.d() : viewPortHandler.b()) {
                        this.f3802g.set(this.f3803h);
                        this.f3802g.postScale(1.0f, fI, dVarG.f3858f, dVarG.f3859g);
                        if (onChartGestureListener != null) {
                            onChartGestureListener.g(motionEvent, 1.0f, fI);
                        }
                    }
                }
                c.a.a.a.l.d.f(dVarG);
            }
        }
    }

    private void o(MotionEvent motionEvent) {
        this.f3803h.set(this.f3802g);
        this.f3804i.f3858f = motionEvent.getX();
        this.f3804i.f3859g = motionEvent.getY();
        this.n = ((com.github.mikephil.charting.charts.a) this.f3809f).D(motionEvent.getX(), motionEvent.getY());
    }

    private static float p(MotionEvent motionEvent) {
        float x = motionEvent.getX(0) - motionEvent.getX(1);
        float y = motionEvent.getY(0) - motionEvent.getY(1);
        return (float) Math.sqrt((x * x) + (y * y));
    }

    public void f() {
        c.a.a.a.l.d dVar = this.r;
        if (dVar.f3858f == 0.0f && dVar.f3859g == 0.0f) {
            return;
        }
        long jCurrentAnimationTimeMillis = AnimationUtils.currentAnimationTimeMillis();
        this.r.f3858f *= ((com.github.mikephil.charting.charts.a) this.f3809f).getDragDecelerationFrictionCoef();
        this.r.f3859g *= ((com.github.mikephil.charting.charts.a) this.f3809f).getDragDecelerationFrictionCoef();
        float f2 = (jCurrentAnimationTimeMillis - this.p) / 1000.0f;
        c.a.a.a.l.d dVar2 = this.r;
        float f3 = dVar2.f3858f * f2;
        float f4 = dVar2.f3859g * f2;
        c.a.a.a.l.d dVar3 = this.q;
        float f5 = dVar3.f3858f + f3;
        dVar3.f3858f = f5;
        float f6 = dVar3.f3859g + f4;
        dVar3.f3859g = f6;
        MotionEvent motionEventObtain = MotionEvent.obtain(jCurrentAnimationTimeMillis, jCurrentAnimationTimeMillis, 2, f5, f6, 0);
        l(motionEventObtain, ((com.github.mikephil.charting.charts.a) this.f3809f).J() ? this.q.f3858f - this.f3804i.f3858f : 0.0f, ((com.github.mikephil.charting.charts.a) this.f3809f).K() ? this.q.f3859g - this.f3804i.f3859g : 0.0f);
        motionEventObtain.recycle();
        this.f3802g = ((com.github.mikephil.charting.charts.a) this.f3809f).getViewPortHandler().J(this.f3802g, this.f3809f, false);
        this.p = jCurrentAnimationTimeMillis;
        if (Math.abs(this.r.f3858f) >= 0.01d || Math.abs(this.r.f3859g) >= 0.01d) {
            h.u(this.f3809f);
            return;
        }
        ((com.github.mikephil.charting.charts.a) this.f3809f).h();
        ((com.github.mikephil.charting.charts.a) this.f3809f).postInvalidate();
        q();
    }

    public c.a.a.a.l.d g(float f2, float f3) {
        i viewPortHandler = ((com.github.mikephil.charting.charts.a) this.f3809f).getViewPortHandler();
        return c.a.a.a.l.d.c(f2 - viewPortHandler.G(), j() ? -(f3 - viewPortHandler.I()) : -((((com.github.mikephil.charting.charts.a) this.f3809f).getMeasuredHeight() - f3) - viewPortHandler.F()));
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
    public boolean onDoubleTap(MotionEvent motionEvent) {
        this.f3805b = b.a.DOUBLE_TAP;
        c onChartGestureListener = ((com.github.mikephil.charting.charts.a) this.f3809f).getOnChartGestureListener();
        if (onChartGestureListener != null) {
            onChartGestureListener.c(motionEvent);
        }
        if (((com.github.mikephil.charting.charts.a) this.f3809f).H() && ((c.a.a.a.d.d) ((com.github.mikephil.charting.charts.a) this.f3809f).getData()).h() > 0) {
            c.a.a.a.l.d dVarG = g(motionEvent.getX(), motionEvent.getY());
            T t = this.f3809f;
            ((com.github.mikephil.charting.charts.a) t).T(((com.github.mikephil.charting.charts.a) t).O() ? 1.4f : 1.0f, ((com.github.mikephil.charting.charts.a) this.f3809f).P() ? 1.4f : 1.0f, dVarG.f3858f, dVarG.f3859g);
            if (((com.github.mikephil.charting.charts.a) this.f3809f).t()) {
                Log.i("BarlineChartTouch", "Double-Tap, Zooming In, x: " + dVarG.f3858f + ", y: " + dVarG.f3859g);
            }
            c.a.a.a.l.d.f(dVarG);
        }
        return super.onDoubleTap(motionEvent);
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public boolean onFling(MotionEvent motionEvent, MotionEvent motionEvent2, float f2, float f3) {
        this.f3805b = b.a.FLING;
        c onChartGestureListener = ((com.github.mikephil.charting.charts.a) this.f3809f).getOnChartGestureListener();
        if (onChartGestureListener != null) {
            onChartGestureListener.b(motionEvent, motionEvent2, f2, f3);
        }
        return super.onFling(motionEvent, motionEvent2, f2, f3);
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public void onLongPress(MotionEvent motionEvent) {
        this.f3805b = b.a.LONG_PRESS;
        c onChartGestureListener = ((com.github.mikephil.charting.charts.a) this.f3809f).getOnChartGestureListener();
        if (onChartGestureListener != null) {
            onChartGestureListener.f(motionEvent);
        }
    }

    @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
    public boolean onSingleTapUp(MotionEvent motionEvent) {
        this.f3805b = b.a.SINGLE_TAP;
        c onChartGestureListener = ((com.github.mikephil.charting.charts.a) this.f3809f).getOnChartGestureListener();
        if (onChartGestureListener != null) {
            onChartGestureListener.d(motionEvent);
        }
        if (!((com.github.mikephil.charting.charts.a) this.f3809f).s()) {
            return false;
        }
        c(((com.github.mikephil.charting.charts.a) this.f3809f).m(motionEvent.getX(), motionEvent.getY()), motionEvent);
        return super.onSingleTapUp(motionEvent);
    }

    @Override // android.view.View.OnTouchListener
    @SuppressLint({"ClickableViewAccessibility"})
    public boolean onTouch(View view, MotionEvent motionEvent) {
        VelocityTracker velocityTracker;
        if (this.o == null) {
            this.o = VelocityTracker.obtain();
        }
        this.o.addMovement(motionEvent);
        if (motionEvent.getActionMasked() == 3 && (velocityTracker = this.o) != null) {
            velocityTracker.recycle();
            this.o = null;
        }
        if (this.f3806c == 0) {
            this.f3808e.onTouchEvent(motionEvent);
        }
        if (!((com.github.mikephil.charting.charts.a) this.f3809f).I() && !((com.github.mikephil.charting.charts.a) this.f3809f).O() && !((com.github.mikephil.charting.charts.a) this.f3809f).P()) {
            return true;
        }
        int action = motionEvent.getAction() & 255;
        if (action != 0) {
            if (action == 1) {
                VelocityTracker velocityTracker2 = this.o;
                int pointerId = motionEvent.getPointerId(0);
                velocityTracker2.computeCurrentVelocity(1000, h.o());
                float yVelocity = velocityTracker2.getYVelocity(pointerId);
                float xVelocity = velocityTracker2.getXVelocity(pointerId);
                if ((Math.abs(xVelocity) > h.p() || Math.abs(yVelocity) > h.p()) && this.f3806c == 1 && ((com.github.mikephil.charting.charts.a) this.f3809f).q()) {
                    q();
                    this.p = AnimationUtils.currentAnimationTimeMillis();
                    this.q.f3858f = motionEvent.getX();
                    this.q.f3859g = motionEvent.getY();
                    c.a.a.a.l.d dVar = this.r;
                    dVar.f3858f = xVelocity;
                    dVar.f3859g = yVelocity;
                    h.u(this.f3809f);
                }
                int i2 = this.f3806c;
                if (i2 == 2 || i2 == 3 || i2 == 4 || i2 == 5) {
                    ((com.github.mikephil.charting.charts.a) this.f3809f).h();
                    ((com.github.mikephil.charting.charts.a) this.f3809f).postInvalidate();
                }
                this.f3806c = 0;
                ((com.github.mikephil.charting.charts.a) this.f3809f).l();
                VelocityTracker velocityTracker3 = this.o;
                if (velocityTracker3 != null) {
                    velocityTracker3.recycle();
                    this.o = null;
                }
                b(motionEvent);
            } else if (action == 2) {
                int i3 = this.f3806c;
                if (i3 == 1) {
                    ((com.github.mikephil.charting.charts.a) this.f3809f).i();
                    l(motionEvent, ((com.github.mikephil.charting.charts.a) this.f3809f).J() ? motionEvent.getX() - this.f3804i.f3858f : 0.0f, ((com.github.mikephil.charting.charts.a) this.f3809f).K() ? motionEvent.getY() - this.f3804i.f3859g : 0.0f);
                } else if (i3 == 2 || i3 == 3 || i3 == 4) {
                    ((com.github.mikephil.charting.charts.a) this.f3809f).i();
                    if (((com.github.mikephil.charting.charts.a) this.f3809f).O() || ((com.github.mikephil.charting.charts.a) this.f3809f).P()) {
                        n(motionEvent);
                    }
                } else if (i3 == 0 && Math.abs(b.a(motionEvent.getX(), this.f3804i.f3858f, motionEvent.getY(), this.f3804i.f3859g)) > this.s && ((com.github.mikephil.charting.charts.a) this.f3809f).I()) {
                    if ((((com.github.mikephil.charting.charts.a) this.f3809f).L() && ((com.github.mikephil.charting.charts.a) this.f3809f).E()) ? false : true) {
                        float fAbs = Math.abs(motionEvent.getX() - this.f3804i.f3858f);
                        float fAbs2 = Math.abs(motionEvent.getY() - this.f3804i.f3859g);
                        if ((((com.github.mikephil.charting.charts.a) this.f3809f).J() || fAbs2 >= fAbs) && (((com.github.mikephil.charting.charts.a) this.f3809f).K() || fAbs2 <= fAbs)) {
                            this.f3805b = b.a.DRAG;
                            this.f3806c = 1;
                        }
                    } else if (((com.github.mikephil.charting.charts.a) this.f3809f).M()) {
                        this.f3805b = b.a.DRAG;
                        if (((com.github.mikephil.charting.charts.a) this.f3809f).M()) {
                            m(motionEvent);
                        }
                    }
                }
            } else if (action == 3) {
                this.f3806c = 0;
                b(motionEvent);
            } else if (action != 5) {
                if (action == 6) {
                    h.w(motionEvent, this.o);
                    this.f3806c = 5;
                }
            } else if (motionEvent.getPointerCount() >= 2) {
                ((com.github.mikephil.charting.charts.a) this.f3809f).i();
                o(motionEvent);
                this.k = h(motionEvent);
                this.l = i(motionEvent);
                float fP = p(motionEvent);
                this.m = fP;
                if (fP > 10.0f) {
                    if (((com.github.mikephil.charting.charts.a) this.f3809f).N()) {
                        this.f3806c = 4;
                    } else if (((com.github.mikephil.charting.charts.a) this.f3809f).O() != ((com.github.mikephil.charting.charts.a) this.f3809f).P()) {
                        this.f3806c = ((com.github.mikephil.charting.charts.a) this.f3809f).O() ? 2 : 3;
                    } else {
                        this.f3806c = this.k > this.l ? 2 : 3;
                    }
                }
                k(this.j, motionEvent);
            }
        } else {
            e(motionEvent);
            q();
            o(motionEvent);
        }
        this.f3802g = ((com.github.mikephil.charting.charts.a) this.f3809f).getViewPortHandler().J(this.f3802g, this.f3809f, true);
        return true;
    }

    public void q() {
        c.a.a.a.l.d dVar = this.r;
        dVar.f3858f = 0.0f;
        dVar.f3859g = 0.0f;
    }
}
