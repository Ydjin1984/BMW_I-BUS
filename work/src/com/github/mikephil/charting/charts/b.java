package com.github.mikephil.charting.charts;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import c.a.a.a.c.e;
import c.a.a.a.d.h;
import c.a.a.a.d.j;
import c.a.a.a.g.b.d;
import c.a.a.a.k.f;
import c.a.a.a.l.i;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: compiled from: Chart.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class b<T extends h<? extends d<? extends j>>> extends ViewGroup implements c.a.a.a.g.a.c {
    private boolean A;
    protected c.a.a.a.f.c[] B;
    protected float C;
    protected boolean D;
    protected c.a.a.a.c.d E;
    protected ArrayList<Runnable> F;
    private boolean G;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected boolean f6433b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected T f6434c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected boolean f6435d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f6436e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private float f6437f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected c.a.a.a.e.b f6438g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected Paint f6439h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected Paint f6440i;
    protected c.a.a.a.c.h j;
    protected boolean k;
    protected c.a.a.a.c.c l;
    protected e m;
    protected c.a.a.a.i.d n;
    protected c.a.a.a.i.b o;
    private String p;
    private c.a.a.a.i.c q;
    protected f r;
    protected c.a.a.a.k.d s;
    protected c.a.a.a.f.e t;
    protected i u;
    protected c.a.a.a.a.a v;
    private float w;
    private float x;
    private float y;
    private float z;

    /* JADX INFO: compiled from: Chart.java */
    class a implements ValueAnimator.AnimatorUpdateListener {
        a() {
        }

        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
        public void onAnimationUpdate(ValueAnimator valueAnimator) {
            b.this.postInvalidate();
        }
    }

    public b(Context context) {
        super(context);
        this.f6433b = false;
        this.f6434c = null;
        this.f6435d = true;
        this.f6436e = true;
        this.f6437f = 0.9f;
        this.f6438g = new c.a.a.a.e.b(0);
        this.k = true;
        this.p = "No chart data available.";
        this.u = new i();
        this.w = 0.0f;
        this.x = 0.0f;
        this.y = 0.0f;
        this.z = 0.0f;
        this.A = false;
        this.C = 0.0f;
        this.D = true;
        this.F = new ArrayList<>();
        this.G = false;
        p();
    }

    private void w(View view) {
        if (view.getBackground() != null) {
            view.getBackground().setCallback(null);
        }
        if (!(view instanceof ViewGroup)) {
            return;
        }
        int i2 = 0;
        while (true) {
            ViewGroup viewGroup = (ViewGroup) view;
            if (i2 >= viewGroup.getChildCount()) {
                viewGroup.removeAllViews();
                return;
            } else {
                w(viewGroup.getChildAt(i2));
                i2++;
            }
        }
    }

    public void f(Runnable runnable) {
        if (this.u.s()) {
            post(runnable);
        } else {
            this.F.add(runnable);
        }
    }

    public void g(int i2) {
        this.v.a(i2);
    }

    public c.a.a.a.a.a getAnimator() {
        return this.v;
    }

    public c.a.a.a.l.d getCenter() {
        return c.a.a.a.l.d.c(getWidth() / 2.0f, getHeight() / 2.0f);
    }

    public c.a.a.a.l.d getCenterOfView() {
        return getCenter();
    }

    public c.a.a.a.l.d getCenterOffsets() {
        return this.u.n();
    }

    public Bitmap getChartBitmap() {
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(getWidth(), getHeight(), Bitmap.Config.RGB_565);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        Drawable background = getBackground();
        if (background != null) {
            background.draw(canvas);
        } else {
            canvas.drawColor(-1);
        }
        draw(canvas);
        return bitmapCreateBitmap;
    }

    public RectF getContentRect() {
        return this.u.o();
    }

    public T getData() {
        return this.f6434c;
    }

    public c.a.a.a.e.c getDefaultValueFormatter() {
        return this.f6438g;
    }

    public c.a.a.a.c.c getDescription() {
        return this.l;
    }

    public float getDragDecelerationFrictionCoef() {
        return this.f6437f;
    }

    public float getExtraBottomOffset() {
        return this.y;
    }

    public float getExtraLeftOffset() {
        return this.z;
    }

    public float getExtraRightOffset() {
        return this.x;
    }

    public float getExtraTopOffset() {
        return this.w;
    }

    public c.a.a.a.f.c[] getHighlighted() {
        return this.B;
    }

    public c.a.a.a.f.e getHighlighter() {
        return this.t;
    }

    public ArrayList<Runnable> getJobs() {
        return this.F;
    }

    public e getLegend() {
        return this.m;
    }

    public f getLegendRenderer() {
        return this.r;
    }

    public c.a.a.a.c.d getMarker() {
        return this.E;
    }

    @Deprecated
    public c.a.a.a.c.d getMarkerView() {
        return getMarker();
    }

    @Override // c.a.a.a.g.a.c
    public float getMaxHighlightDistance() {
        return this.C;
    }

    public abstract /* synthetic */ int getMaxVisibleCount();

    public c.a.a.a.i.c getOnChartGestureListener() {
        return this.q;
    }

    public c.a.a.a.i.b getOnTouchListener() {
        return this.o;
    }

    public c.a.a.a.k.d getRenderer() {
        return this.s;
    }

    public i getViewPortHandler() {
        return this.u;
    }

    public c.a.a.a.c.h getXAxis() {
        return this.j;
    }

    public float getXChartMax() {
        return this.j.G;
    }

    public float getXChartMin() {
        return this.j.H;
    }

    public float getXRange() {
        return this.j.I;
    }

    public abstract /* synthetic */ float getYChartMax();

    public abstract /* synthetic */ float getYChartMin();

    public float getYMax() {
        return this.f6434c.n();
    }

    public float getYMin() {
        return this.f6434c.p();
    }

    protected abstract void h();

    public void i() {
        ViewParent parent = getParent();
        if (parent != null) {
            parent.requestDisallowInterceptTouchEvent(true);
        }
    }

    protected void j(Canvas canvas) {
        float height;
        float width;
        c.a.a.a.c.c cVar = this.l;
        if (cVar == null || !cVar.f()) {
            return;
        }
        c.a.a.a.l.d dVarI = this.l.i();
        this.f6439h.setTypeface(this.l.c());
        this.f6439h.setTextSize(this.l.b());
        this.f6439h.setColor(this.l.a());
        this.f6439h.setTextAlign(this.l.k());
        if (dVarI == null) {
            width = (getWidth() - this.u.H()) - this.l.d();
            height = (getHeight() - this.u.F()) - this.l.e();
        } else {
            float f2 = dVarI.f3858f;
            height = dVarI.f3859g;
            width = f2;
        }
        canvas.drawText(this.l.j(), width, height, this.f6439h);
    }

    protected void k(Canvas canvas) {
        if (this.E == null || !r() || !x()) {
            return;
        }
        int i2 = 0;
        while (true) {
            c.a.a.a.f.c[] cVarArr = this.B;
            if (i2 >= cVarArr.length) {
                return;
            }
            c.a.a.a.f.c cVar = cVarArr[i2];
            d dVarE = this.f6434c.e(cVar.c());
            j jVarI = this.f6434c.i(this.B[i2]);
            int iF = dVarE.F(jVarI);
            if (jVarI != null && iF <= dVarE.u() * this.v.c()) {
                float[] fArrN = n(cVar);
                if (this.u.x(fArrN[0], fArrN[1])) {
                    this.E.a(jVarI, cVar);
                    this.E.b(canvas, fArrN[0], fArrN[1]);
                }
            }
            i2++;
        }
    }

    public void l() {
        ViewParent parent = getParent();
        if (parent != null) {
            parent.requestDisallowInterceptTouchEvent(false);
        }
    }

    public c.a.a.a.f.c m(float f2, float f3) {
        if (this.f6434c != null) {
            return getHighlighter().a(f2, f3);
        }
        Log.e("MPAndroidChart", "Can't select by touch. No data set.");
        return null;
    }

    protected float[] n(c.a.a.a.f.c cVar) {
        return new float[]{cVar.d(), cVar.e()};
    }

    public void o(c.a.a.a.f.c cVar, boolean z) {
        j jVar = null;
        if (cVar == null) {
            this.B = null;
        } else {
            if (this.f6433b) {
                Log.i("MPAndroidChart", "Highlighted: " + cVar.toString());
            }
            j jVarI = this.f6434c.i(cVar);
            if (jVarI == null) {
                this.B = null;
                cVar = null;
            } else {
                this.B = new c.a.a.a.f.c[]{cVar};
            }
            jVar = jVarI;
        }
        setLastHighlighted(this.B);
        if (z && this.n != null) {
            if (x()) {
                this.n.a(jVar, cVar);
            } else {
                this.n.b();
            }
        }
        invalidate();
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        if (this.G) {
            w(this);
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        if (this.f6434c == null) {
            if (!TextUtils.isEmpty(this.p)) {
                c.a.a.a.l.d center = getCenter();
                canvas.drawText(this.p, center.f3858f, center.f3859g, this.f6440i);
                return;
            }
            return;
        }
        if (this.A) {
            return;
        }
        h();
        this.A = true;
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i2, int i3, int i4, int i5) {
        for (int i6 = 0; i6 < getChildCount(); i6++) {
            getChildAt(i6).layout(i2, i3, i4, i5);
        }
    }

    @Override // android.view.View
    protected void onMeasure(int i2, int i3) {
        super.onMeasure(i2, i3);
        int iE = (int) c.a.a.a.l.h.e(50.0f);
        setMeasuredDimension(Math.max(getSuggestedMinimumWidth(), ViewGroup.resolveSize(iE, i2)), Math.max(getSuggestedMinimumHeight(), ViewGroup.resolveSize(iE, i3)));
    }

    @Override // android.view.View
    protected void onSizeChanged(int i2, int i3, int i4, int i5) {
        if (this.f6433b) {
            Log.i("MPAndroidChart", "OnSizeChanged()");
        }
        if (i2 > 0 && i3 > 0 && i2 < 10000 && i3 < 10000) {
            if (this.f6433b) {
                Log.i("MPAndroidChart", "Setting chart dimens, width: " + i2 + ", height: " + i3);
            }
            this.u.L(i2, i3);
        } else if (this.f6433b) {
            Log.w("MPAndroidChart", "*Avoiding* setting chart dimens! width: " + i2 + ", height: " + i3);
        }
        u();
        Iterator<Runnable> it = this.F.iterator();
        while (it.hasNext()) {
            post(it.next());
        }
        this.F.clear();
        super.onSizeChanged(i2, i3, i4, i5);
    }

    protected void p() {
        setWillNotDraw(false);
        this.v = new c.a.a.a.a.a(new a());
        c.a.a.a.l.h.s(getContext());
        this.C = c.a.a.a.l.h.e(500.0f);
        this.l = new c.a.a.a.c.c();
        e eVar = new e();
        this.m = eVar;
        this.r = new f(this.u, eVar);
        this.j = new c.a.a.a.c.h();
        this.f6439h = new Paint(1);
        Paint paint = new Paint(1);
        this.f6440i = paint;
        paint.setColor(Color.rgb(247, 189, 51));
        this.f6440i.setTextAlign(Paint.Align.CENTER);
        this.f6440i.setTextSize(c.a.a.a.l.h.e(12.0f));
        if (this.f6433b) {
            Log.i("", "Chart.init()");
        }
    }

    public boolean q() {
        return this.f6436e;
    }

    public boolean r() {
        return this.D;
    }

    public boolean s() {
        return this.f6435d;
    }

    public void setData(T t) {
        this.f6434c = t;
        this.A = false;
        if (t == null) {
            return;
        }
        v(t.p(), t.n());
        for (d dVar : this.f6434c.g()) {
            if (dVar.h() || dVar.t() == this.f6438g) {
                dVar.x(this.f6438g);
            }
        }
        u();
        if (this.f6433b) {
            Log.i("MPAndroidChart", "Data is set.");
        }
    }

    public void setDescription(c.a.a.a.c.c cVar) {
        this.l = cVar;
    }

    public void setDragDecelerationEnabled(boolean z) {
        this.f6436e = z;
    }

    public void setDragDecelerationFrictionCoef(float f2) {
        if (f2 < 0.0f) {
            f2 = 0.0f;
        }
        if (f2 >= 1.0f) {
            f2 = 0.999f;
        }
        this.f6437f = f2;
    }

    @Deprecated
    public void setDrawMarkerViews(boolean z) {
        setDrawMarkers(z);
    }

    public void setDrawMarkers(boolean z) {
        this.D = z;
    }

    public void setExtraBottomOffset(float f2) {
        this.y = c.a.a.a.l.h.e(f2);
    }

    public void setExtraLeftOffset(float f2) {
        this.z = c.a.a.a.l.h.e(f2);
    }

    public void setExtraRightOffset(float f2) {
        this.x = c.a.a.a.l.h.e(f2);
    }

    public void setExtraTopOffset(float f2) {
        this.w = c.a.a.a.l.h.e(f2);
    }

    public void setHardwareAccelerationEnabled(boolean z) {
        if (z) {
            setLayerType(2, null);
        } else {
            setLayerType(1, null);
        }
    }

    public void setHighlightPerTapEnabled(boolean z) {
        this.f6435d = z;
    }

    public void setHighlighter(c.a.a.a.f.b bVar) {
        this.t = bVar;
    }

    protected void setLastHighlighted(c.a.a.a.f.c[] cVarArr) {
        if (cVarArr == null || cVarArr.length <= 0 || cVarArr[0] == null) {
            this.o.d(null);
        } else {
            this.o.d(cVarArr[0]);
        }
    }

    public void setLogEnabled(boolean z) {
        this.f6433b = z;
    }

    public void setMarker(c.a.a.a.c.d dVar) {
        this.E = dVar;
    }

    @Deprecated
    public void setMarkerView(c.a.a.a.c.d dVar) {
        setMarker(dVar);
    }

    public void setMaxHighlightDistance(float f2) {
        this.C = c.a.a.a.l.h.e(f2);
    }

    public void setNoDataText(String str) {
        this.p = str;
    }

    public void setNoDataTextColor(int i2) {
        this.f6440i.setColor(i2);
    }

    public void setNoDataTextTypeface(Typeface typeface) {
        this.f6440i.setTypeface(typeface);
    }

    public void setOnChartGestureListener(c.a.a.a.i.c cVar) {
        this.q = cVar;
    }

    public void setOnChartValueSelectedListener(c.a.a.a.i.d dVar) {
        this.n = dVar;
    }

    public void setOnTouchListener(c.a.a.a.i.b bVar) {
        this.o = bVar;
    }

    public void setRenderer(c.a.a.a.k.d dVar) {
        if (dVar != null) {
            this.s = dVar;
        }
    }

    public void setTouchEnabled(boolean z) {
        this.k = z;
    }

    public void setUnbindEnabled(boolean z) {
        this.G = z;
    }

    public boolean t() {
        return this.f6433b;
    }

    public abstract void u();

    protected void v(float f2, float f3) {
        T t = this.f6434c;
        this.f6438g.e(c.a.a.a.l.h.i((t == null || t.h() < 2) ? Math.max(Math.abs(f2), Math.abs(f3)) : Math.abs(f3 - f2)));
    }

    public boolean x() {
        c.a.a.a.f.c[] cVarArr = this.B;
        return (cVarArr == null || cVarArr.length <= 0 || cVarArr[0] == null) ? false : true;
    }

    public b(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f6433b = false;
        this.f6434c = null;
        this.f6435d = true;
        this.f6436e = true;
        this.f6437f = 0.9f;
        this.f6438g = new c.a.a.a.e.b(0);
        this.k = true;
        this.p = "No chart data available.";
        this.u = new i();
        this.w = 0.0f;
        this.x = 0.0f;
        this.y = 0.0f;
        this.z = 0.0f;
        this.A = false;
        this.C = 0.0f;
        this.D = true;
        this.F = new ArrayList<>();
        this.G = false;
        p();
    }
}
