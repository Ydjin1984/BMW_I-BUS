package c.a.a.a.l;

import android.annotation.SuppressLint;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;

/* JADX INFO: compiled from: Utils.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static DisplayMetrics f3878a = null;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static int f3879b = 50;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static int f3880c = 8000;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final double f3881d = Double.longBitsToDouble(1);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final float f3882e = Float.intBitsToFloat(1);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static Rect f3883f = new Rect();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static Paint.FontMetrics f3884g = new Paint.FontMetrics();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static Rect f3885h = new Rect();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final int[] f3886i = {1, 10, 100, 1000, 10000, 100000, 1000000, 10000000, 100000000, 1000000000};
    private static c.a.a.a.e.c j = h();
    private static Rect k = new Rect();
    private static Rect l = new Rect();
    private static Paint.FontMetrics m = new Paint.FontMetrics();

    public static int a(Paint paint, String str) {
        Rect rect = f3883f;
        rect.set(0, 0, 0, 0);
        paint.getTextBounds(str, 0, str.length(), rect);
        return rect.height();
    }

    public static a b(Paint paint, String str) {
        a aVarB = a.b(0.0f, 0.0f);
        c(paint, str, aVarB);
        return aVarB;
    }

    public static void c(Paint paint, String str, a aVar) {
        Rect rect = f3885h;
        rect.set(0, 0, 0, 0);
        paint.getTextBounds(str, 0, str.length(), rect);
        aVar.f3851e = rect.width();
        aVar.f3852f = rect.height();
    }

    public static int d(Paint paint, String str) {
        return (int) paint.measureText(str);
    }

    public static float e(float f2) {
        DisplayMetrics displayMetrics = f3878a;
        if (displayMetrics != null) {
            return f2 * displayMetrics.density;
        }
        Log.e("MPChartLib-Utils", "Utils NOT INITIALIZED. You need to call Utils.init(...) at least once before calling Utils.convertDpToPixel(...). Otherwise conversion does not take place.");
        return f2;
    }

    public static void f(Canvas canvas, Drawable drawable, int i2, int i3, int i4, int i5) {
        d dVarB = d.b();
        dVarB.f3858f = i2 - (i4 / 2);
        dVarB.f3859g = i3 - (i5 / 2);
        drawable.copyBounds(k);
        Rect rect = k;
        int i6 = rect.left;
        int i7 = rect.top;
        drawable.setBounds(i6, i7, i6 + i4, i4 + i7);
        int iSave = canvas.save();
        canvas.translate(dVarB.f3858f, dVarB.f3859g);
        drawable.draw(canvas);
        canvas.restoreToCount(iSave);
    }

    public static void g(Canvas canvas, String str, float f2, float f3, Paint paint, d dVar, float f4) {
        float fontMetrics = paint.getFontMetrics(m);
        paint.getTextBounds(str, 0, str.length(), l);
        float fWidth = 0.0f - l.left;
        float f5 = (-m.ascent) + 0.0f;
        Paint.Align textAlign = paint.getTextAlign();
        paint.setTextAlign(Paint.Align.LEFT);
        if (f4 != 0.0f) {
            float fWidth2 = fWidth - (l.width() * 0.5f);
            float f6 = f5 - (fontMetrics * 0.5f);
            if (dVar.f3858f != 0.5f || dVar.f3859g != 0.5f) {
                a aVarQ = q(l.width(), fontMetrics, f4);
                f2 -= aVarQ.f3851e * (dVar.f3858f - 0.5f);
                f3 -= aVarQ.f3852f * (dVar.f3859g - 0.5f);
                a.c(aVarQ);
            }
            canvas.save();
            canvas.translate(f2, f3);
            canvas.rotate(f4);
            canvas.drawText(str, fWidth2, f6, paint);
            canvas.restore();
        } else {
            if (dVar.f3858f != 0.0f || dVar.f3859g != 0.0f) {
                fWidth -= l.width() * dVar.f3858f;
                f5 -= fontMetrics * dVar.f3859g;
            }
            canvas.drawText(str, fWidth + f2, f5 + f3, paint);
        }
        paint.setTextAlign(textAlign);
    }

    private static c.a.a.a.e.c h() {
        return new c.a.a.a.e.b(1);
    }

    public static int i(float f2) {
        float fV = v(f2);
        if (Float.isInfinite(fV)) {
            return 0;
        }
        return ((int) Math.ceil(-Math.log10(fV))) + 2;
    }

    public static c.a.a.a.e.c j() {
        return j;
    }

    public static float k(Paint paint) {
        return l(paint, f3884g);
    }

    public static float l(Paint paint, Paint.FontMetrics fontMetrics) {
        paint.getFontMetrics(fontMetrics);
        return fontMetrics.descent - fontMetrics.ascent;
    }

    public static float m(Paint paint) {
        return n(paint, f3884g);
    }

    public static float n(Paint paint, Paint.FontMetrics fontMetrics) {
        paint.getFontMetrics(fontMetrics);
        return (fontMetrics.ascent - fontMetrics.top) + fontMetrics.bottom;
    }

    public static int o() {
        return f3880c;
    }

    public static int p() {
        return f3879b;
    }

    public static a q(float f2, float f3, float f4) {
        return r(f2, f3, f4 * 0.017453292f);
    }

    public static a r(float f2, float f3, float f4) {
        double d2 = f4;
        return a.b(Math.abs(((float) Math.cos(d2)) * f2) + Math.abs(((float) Math.sin(d2)) * f3), Math.abs(f2 * ((float) Math.sin(d2))) + Math.abs(f3 * ((float) Math.cos(d2))));
    }

    public static void s(Context context) {
        if (context == null) {
            f3879b = ViewConfiguration.getMinimumFlingVelocity();
            f3880c = ViewConfiguration.getMaximumFlingVelocity();
            Log.e("MPChartLib-Utils", "Utils.init(...) PROVIDED CONTEXT OBJECT IS NULL");
        } else {
            ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
            f3879b = viewConfiguration.getScaledMinimumFlingVelocity();
            f3880c = viewConfiguration.getScaledMaximumFlingVelocity();
            f3878a = context.getResources().getDisplayMetrics();
        }
    }

    public static double t(double d2) {
        if (d2 == Double.POSITIVE_INFINITY) {
            return d2;
        }
        double d3 = d2 + 0.0d;
        return Double.longBitsToDouble(Double.doubleToRawLongBits(d3) + (d3 >= 0.0d ? 1L : -1L));
    }

    @SuppressLint({"NewApi"})
    public static void u(View view) {
        if (Build.VERSION.SDK_INT >= 16) {
            view.postInvalidateOnAnimation();
        } else {
            view.postInvalidateDelayed(10L);
        }
    }

    public static float v(double d2) {
        if (Double.isInfinite(d2) || Double.isNaN(d2) || d2 == 0.0d) {
            return 0.0f;
        }
        float fPow = (float) Math.pow(10.0d, 1 - ((int) Math.ceil((float) Math.log10(d2 < 0.0d ? -d2 : d2))));
        double d3 = fPow;
        Double.isNaN(d3);
        return Math.round(d2 * d3) / fPow;
    }

    public static void w(MotionEvent motionEvent, VelocityTracker velocityTracker) {
        velocityTracker.computeCurrentVelocity(1000, f3880c);
        int actionIndex = motionEvent.getActionIndex();
        int pointerId = motionEvent.getPointerId(actionIndex);
        float xVelocity = velocityTracker.getXVelocity(pointerId);
        float yVelocity = velocityTracker.getYVelocity(pointerId);
        int pointerCount = motionEvent.getPointerCount();
        for (int i2 = 0; i2 < pointerCount; i2++) {
            if (i2 != actionIndex) {
                int pointerId2 = motionEvent.getPointerId(i2);
                if ((velocityTracker.getXVelocity(pointerId2) * xVelocity) + (velocityTracker.getYVelocity(pointerId2) * yVelocity) < 0.0f) {
                    velocityTracker.clear();
                    return;
                }
            }
        }
    }
}
