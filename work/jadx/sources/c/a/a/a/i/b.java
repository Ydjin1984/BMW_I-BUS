package c.a.a.a.i;

import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import com.github.mikephil.charting.charts.b;

/* JADX INFO: compiled from: ChartTouchListener.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class b<T extends com.github.mikephil.charting.charts.b<?>> extends GestureDetector.SimpleOnGestureListener implements View.OnTouchListener {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected a f3805b = a.NONE;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected int f3806c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected c.a.a.a.f.c f3807d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected GestureDetector f3808e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected T f3809f;

    /* JADX INFO: compiled from: ChartTouchListener.java */
    public enum a {
        NONE,
        DRAG,
        X_ZOOM,
        Y_ZOOM,
        PINCH_ZOOM,
        ROTATE,
        SINGLE_TAP,
        DOUBLE_TAP,
        LONG_PRESS,
        FLING
    }

    public b(T t) {
        this.f3809f = t;
        this.f3808e = new GestureDetector(t.getContext(), this);
    }

    protected static float a(float f2, float f3, float f4, float f5) {
        float f6 = f2 - f3;
        float f7 = f4 - f5;
        return (float) Math.sqrt((f6 * f6) + (f7 * f7));
    }

    public void b(MotionEvent motionEvent) {
        c onChartGestureListener = this.f3809f.getOnChartGestureListener();
        if (onChartGestureListener != null) {
            onChartGestureListener.e(motionEvent, this.f3805b);
        }
    }

    protected void c(c.a.a.a.f.c cVar, MotionEvent motionEvent) {
        if (cVar == null || cVar.a(this.f3807d)) {
            this.f3809f.o(null, true);
            this.f3807d = null;
        } else {
            this.f3809f.o(cVar, true);
            this.f3807d = cVar;
        }
    }

    public void d(c.a.a.a.f.c cVar) {
        this.f3807d = cVar;
    }

    public void e(MotionEvent motionEvent) {
        c onChartGestureListener = this.f3809f.getOnChartGestureListener();
        if (onChartGestureListener != null) {
            onChartGestureListener.a(motionEvent, this.f3805b);
        }
    }
}
