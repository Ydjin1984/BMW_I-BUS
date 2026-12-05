package com.github.mikephil.charting.charts;

import android.annotation.SuppressLint;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.util.Log;
import android.view.MotionEvent;
import c.a.a.a.c.i;
import c.a.a.a.d.d;
import c.a.a.a.d.j;
import c.a.a.a.i.e;
import c.a.a.a.k.h;
import c.a.a.a.l.f;

/* JADX INFO: compiled from: BarLineChartBase.java */
/* JADX INFO: loaded from: classes.dex */
@SuppressLint({"RtlHardcoded"})
public abstract class a<T extends d<? extends c.a.a.a.g.b.b<? extends j>>> extends b<T> implements c.a.a.a.g.a.b {
    protected int H;
    protected boolean I;
    protected boolean J;
    protected boolean K;
    protected boolean L;
    private boolean M;
    private boolean N;
    private boolean O;
    private boolean P;
    protected Paint Q;
    protected Paint R;
    protected boolean S;
    protected boolean T;
    protected boolean U;
    protected float V;
    protected boolean W;
    protected e a0;
    protected i b0;
    protected i c0;
    protected c.a.a.a.k.j d0;
    protected c.a.a.a.k.j e0;
    protected f f0;
    protected f g0;
    protected h h0;
    private long i0;
    private long j0;
    private RectF k0;
    protected Matrix l0;
    protected Matrix m0;
    private boolean n0;
    protected float[] o0;
    protected c.a.a.a.l.c p0;
    protected c.a.a.a.l.c q0;
    protected float[] r0;

    /* JADX INFO: renamed from: com.github.mikephil.charting.charts.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: BarLineChartBase.java */
    static /* synthetic */ class C0170a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f6430a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        static final /* synthetic */ int[] f6431b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        static final /* synthetic */ int[] f6432c;

        static {
            int[] iArr = new int[c.a.a.a.c.e.EnumC0080e.values().length];
            f6432c = iArr;
            try {
                iArr[c.a.a.a.c.e.EnumC0080e.VERTICAL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f6432c[c.a.a.a.c.e.EnumC0080e.HORIZONTAL.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            int[] iArr2 = new int[c.a.a.a.c.e.d.values().length];
            f6431b = iArr2;
            try {
                iArr2[c.a.a.a.c.e.d.LEFT.ordinal()] = 1;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f6431b[c.a.a.a.c.e.d.RIGHT.ordinal()] = 2;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f6431b[c.a.a.a.c.e.d.CENTER.ordinal()] = 3;
            } catch (NoSuchFieldError unused5) {
            }
            int[] iArr3 = new int[c.a.a.a.c.e.f.values().length];
            f6430a = iArr3;
            try {
                iArr3[c.a.a.a.c.e.f.TOP.ordinal()] = 1;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f6430a[c.a.a.a.c.e.f.BOTTOM.ordinal()] = 2;
            } catch (NoSuchFieldError unused7) {
            }
        }
    }

    public a(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.H = 100;
        this.I = false;
        this.J = false;
        this.K = true;
        this.L = true;
        this.M = true;
        this.N = true;
        this.O = true;
        this.P = true;
        this.S = false;
        this.T = false;
        this.U = false;
        this.V = 15.0f;
        this.W = false;
        this.i0 = 0L;
        this.j0 = 0L;
        this.k0 = new RectF();
        this.l0 = new Matrix();
        this.m0 = new Matrix();
        this.n0 = false;
        this.o0 = new float[2];
        this.p0 = c.a.a.a.l.c.b(0.0d, 0.0d);
        this.q0 = c.a.a.a.l.c.b(0.0d, 0.0d);
        this.r0 = new float[2];
    }

    protected void A(RectF rectF) {
        rectF.left = 0.0f;
        rectF.right = 0.0f;
        rectF.top = 0.0f;
        rectF.bottom = 0.0f;
        c.a.a.a.c.e eVar = this.m;
        if (eVar == null || !eVar.f() || this.m.D()) {
            return;
        }
        int i2 = C0170a.f6432c[this.m.y().ordinal()];
        if (i2 != 1) {
            if (i2 != 2) {
                return;
            }
            int i3 = C0170a.f6430a[this.m.A().ordinal()];
            if (i3 == 1) {
                rectF.top += Math.min(this.m.y, this.u.l() * this.m.v()) + this.m.e();
                return;
            } else {
                if (i3 != 2) {
                    return;
                }
                rectF.bottom += Math.min(this.m.y, this.u.l() * this.m.v()) + this.m.e();
                return;
            }
        }
        int i4 = C0170a.f6431b[this.m.u().ordinal()];
        if (i4 == 1) {
            rectF.left += Math.min(this.m.x, this.u.m() * this.m.v()) + this.m.d();
            return;
        }
        if (i4 == 2) {
            rectF.right += Math.min(this.m.x, this.u.m() * this.m.v()) + this.m.d();
            return;
        }
        if (i4 != 3) {
            return;
        }
        int i5 = C0170a.f6430a[this.m.A().ordinal()];
        if (i5 == 1) {
            rectF.top += Math.min(this.m.y, this.u.l() * this.m.v()) + this.m.e();
        } else {
            if (i5 != 2) {
                return;
            }
            rectF.bottom += Math.min(this.m.y, this.u.l() * this.m.v()) + this.m.e();
        }
    }

    protected void B(Canvas canvas) {
        if (this.S) {
            canvas.drawRect(this.u.o(), this.Q);
        }
        if (this.T) {
            canvas.drawRect(this.u.o(), this.R);
        }
    }

    public i C(i.a aVar) {
        return aVar == i.a.LEFT ? this.b0 : this.c0;
    }

    public c.a.a.a.g.b.b D(float f2, float f3) {
        c.a.a.a.f.c cVarM = m(f2, f3);
        if (cVarM != null) {
            return (c.a.a.a.g.b.b) ((d) this.f6434c).e(cVarM.c());
        }
        return null;
    }

    public boolean E() {
        return this.u.t();
    }

    public boolean F() {
        return this.b0.V() || this.c0.V();
    }

    public boolean G() {
        return this.U;
    }

    public boolean H() {
        return this.K;
    }

    public boolean I() {
        return this.M || this.N;
    }

    public boolean J() {
        return this.M;
    }

    public boolean K() {
        return this.N;
    }

    public boolean L() {
        return this.u.u();
    }

    public boolean M() {
        return this.L;
    }

    public boolean N() {
        return this.J;
    }

    public boolean O() {
        return this.O;
    }

    public boolean P() {
        return this.P;
    }

    public void Q(float f2) {
        f(c.a.a.a.h.a.b(this.u, f2, 0.0f, c(i.a.LEFT), this));
    }

    protected void R() {
        this.g0.f(this.c0.V());
        this.f0.f(this.b0.V());
    }

    protected void S() {
        if (this.f6433b) {
            Log.i("MPAndroidChart", "Preparing Value-Px Matrix, xmin: " + this.j.H + ", xmax: " + this.j.G + ", xdelta: " + this.j.I);
        }
        f fVar = this.g0;
        c.a.a.a.c.h hVar = this.j;
        float f2 = hVar.H;
        float f3 = hVar.I;
        i iVar = this.c0;
        fVar.g(f2, f3, iVar.I, iVar.H);
        f fVar2 = this.f0;
        c.a.a.a.c.h hVar2 = this.j;
        float f4 = hVar2.H;
        float f5 = hVar2.I;
        i iVar2 = this.b0;
        fVar2.g(f4, f5, iVar2.I, iVar2.H);
    }

    public void T(float f2, float f3, float f4, float f5) {
        this.u.S(f2, f3, f4, -f5, this.l0);
        this.u.J(this.l0, this, false);
        h();
        postInvalidate();
    }

    @Override // c.a.a.a.g.a.b
    public boolean a(i.a aVar) {
        return C(aVar).V();
    }

    @Override // c.a.a.a.g.a.b
    public f c(i.a aVar) {
        return aVar == i.a.LEFT ? this.f0 : this.g0;
    }

    @Override // android.view.View
    public void computeScroll() {
        c.a.a.a.i.b bVar = this.o;
        if (bVar instanceof c.a.a.a.i.a) {
            ((c.a.a.a.i.a) bVar).f();
        }
    }

    public i getAxisLeft() {
        return this.b0;
    }

    public i getAxisRight() {
        return this.c0;
    }

    @Override // com.github.mikephil.charting.charts.b, c.a.a.a.g.a.c
    public /* bridge */ /* synthetic */ d getData() {
        return (d) super.getData();
    }

    public e getDrawListener() {
        return this.a0;
    }

    public float getHighestVisibleX() {
        c(i.a.LEFT).c(this.u.i(), this.u.f(), this.q0);
        return (float) Math.min(this.j.G, this.q0.f3854e);
    }

    public float getLowestVisibleX() {
        c(i.a.LEFT).c(this.u.h(), this.u.f(), this.p0);
        return (float) Math.max(this.j.H, this.p0.f3854e);
    }

    @Override // com.github.mikephil.charting.charts.b, c.a.a.a.g.a.c
    public int getMaxVisibleCount() {
        return this.H;
    }

    public float getMinOffset() {
        return this.V;
    }

    public c.a.a.a.k.j getRendererLeftYAxis() {
        return this.d0;
    }

    public c.a.a.a.k.j getRendererRightYAxis() {
        return this.e0;
    }

    public h getRendererXAxis() {
        return this.h0;
    }

    @Override // android.view.View
    public float getScaleX() {
        c.a.a.a.l.i iVar = this.u;
        if (iVar == null) {
            return 1.0f;
        }
        return iVar.q();
    }

    @Override // android.view.View
    public float getScaleY() {
        c.a.a.a.l.i iVar = this.u;
        if (iVar == null) {
            return 1.0f;
        }
        return iVar.r();
    }

    public float getVisibleXRange() {
        return Math.abs(getHighestVisibleX() - getLowestVisibleX());
    }

    @Override // com.github.mikephil.charting.charts.b
    public float getYChartMax() {
        return Math.max(this.b0.G, this.c0.G);
    }

    @Override // com.github.mikephil.charting.charts.b
    public float getYChartMin() {
        return Math.min(this.b0.H, this.c0.H);
    }

    @Override // com.github.mikephil.charting.charts.b
    public void h() {
        if (!this.n0) {
            A(this.k0);
            RectF rectF = this.k0;
            float fN = rectF.left + 0.0f;
            float f2 = rectF.top + 0.0f;
            float fN2 = rectF.right + 0.0f;
            float f3 = rectF.bottom + 0.0f;
            if (this.b0.W()) {
                fN += this.b0.N(this.d0.c());
            }
            if (this.c0.W()) {
                fN2 += this.c0.N(this.e0.c());
            }
            if (this.j.f() && this.j.A()) {
                c.a.a.a.c.h hVar = this.j;
                float fE = hVar.M + hVar.e();
                if (this.j.J() == c.a.a.a.c.h.a.BOTTOM) {
                    f3 += fE;
                } else if (this.j.J() == c.a.a.a.c.h.a.TOP) {
                    f2 += fE;
                } else if (this.j.J() == c.a.a.a.c.h.a.BOTH_SIDED) {
                    f3 += fE;
                    f2 += fE;
                }
            }
            float extraTopOffset = f2 + getExtraTopOffset();
            float extraRightOffset = fN2 + getExtraRightOffset();
            float extraBottomOffset = f3 + getExtraBottomOffset();
            float extraLeftOffset = fN + getExtraLeftOffset();
            float fE2 = c.a.a.a.l.h.e(this.V);
            this.u.K(Math.max(fE2, extraLeftOffset), Math.max(fE2, extraTopOffset), Math.max(fE2, extraRightOffset), Math.max(fE2, extraBottomOffset));
            if (this.f6433b) {
                Log.i("MPAndroidChart", "offsetLeft: " + extraLeftOffset + ", offsetTop: " + extraTopOffset + ", offsetRight: " + extraRightOffset + ", offsetBottom: " + extraBottomOffset);
                StringBuilder sb = new StringBuilder();
                sb.append("Content: ");
                sb.append(this.u.o().toString());
                Log.i("MPAndroidChart", sb.toString());
            }
        }
        R();
        S();
    }

    @Override // com.github.mikephil.charting.charts.b, android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (this.f6434c == 0) {
            return;
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        B(canvas);
        if (this.I) {
            y();
        }
        if (this.b0.f()) {
            c.a.a.a.k.j jVar = this.d0;
            i iVar = this.b0;
            jVar.a(iVar.H, iVar.G, iVar.V());
        }
        if (this.c0.f()) {
            c.a.a.a.k.j jVar2 = this.e0;
            i iVar2 = this.c0;
            jVar2.a(iVar2.H, iVar2.G, iVar2.V());
        }
        if (this.j.f()) {
            h hVar = this.h0;
            c.a.a.a.c.h hVar2 = this.j;
            hVar.a(hVar2.H, hVar2.G, false);
        }
        this.h0.j(canvas);
        this.d0.j(canvas);
        this.e0.j(canvas);
        if (this.j.y()) {
            this.h0.k(canvas);
        }
        if (this.b0.y()) {
            this.d0.k(canvas);
        }
        if (this.c0.y()) {
            this.e0.k(canvas);
        }
        if (this.j.f() && this.j.B()) {
            this.h0.n(canvas);
        }
        if (this.b0.f() && this.b0.B()) {
            this.d0.l(canvas);
        }
        if (this.c0.f() && this.c0.B()) {
            this.e0.l(canvas);
        }
        int iSave = canvas.save();
        canvas.clipRect(this.u.o());
        this.s.b(canvas);
        if (!this.j.y()) {
            this.h0.k(canvas);
        }
        if (!this.b0.y()) {
            this.d0.k(canvas);
        }
        if (!this.c0.y()) {
            this.e0.k(canvas);
        }
        if (x()) {
            this.s.d(canvas, this.B);
        }
        canvas.restoreToCount(iSave);
        this.s.c(canvas);
        if (this.j.f() && !this.j.B()) {
            this.h0.n(canvas);
        }
        if (this.b0.f() && !this.b0.B()) {
            this.d0.l(canvas);
        }
        if (this.c0.f() && !this.c0.B()) {
            this.e0.l(canvas);
        }
        this.h0.i(canvas);
        this.d0.i(canvas);
        this.e0.i(canvas);
        if (G()) {
            int iSave2 = canvas.save();
            canvas.clipRect(this.u.o());
            this.s.e(canvas);
            canvas.restoreToCount(iSave2);
        } else {
            this.s.e(canvas);
        }
        this.r.d(canvas);
        j(canvas);
        k(canvas);
        if (this.f6433b) {
            long jCurrentTimeMillis2 = System.currentTimeMillis() - jCurrentTimeMillis;
            long j = this.i0 + jCurrentTimeMillis2;
            this.i0 = j;
            long j2 = this.j0 + 1;
            this.j0 = j2;
            Log.i("MPAndroidChart", "Drawtime: " + jCurrentTimeMillis2 + " ms, average: " + (j / j2) + " ms, cycles: " + this.j0);
        }
    }

    @Override // com.github.mikephil.charting.charts.b, android.view.View
    protected void onSizeChanged(int i2, int i3, int i4, int i5) {
        float[] fArr = this.r0;
        fArr[1] = 0.0f;
        fArr[0] = 0.0f;
        if (this.W) {
            fArr[0] = this.u.h();
            this.r0[1] = this.u.j();
            c(i.a.LEFT).d(this.r0);
        }
        super.onSizeChanged(i2, i3, i4, i5);
        if (this.W) {
            c(i.a.LEFT).e(this.r0);
            this.u.e(this.r0, this);
        } else {
            c.a.a.a.l.i iVar = this.u;
            iVar.J(iVar.p(), this, true);
        }
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        super.onTouchEvent(motionEvent);
        c.a.a.a.i.b bVar = this.o;
        if (bVar == null || this.f6434c == 0 || !this.k) {
            return false;
        }
        return bVar.onTouch(this, motionEvent);
    }

    @Override // com.github.mikephil.charting.charts.b
    protected void p() {
        super.p();
        this.b0 = new i(i.a.LEFT);
        this.c0 = new i(i.a.RIGHT);
        this.f0 = new f(this.u);
        this.g0 = new f(this.u);
        this.d0 = new c.a.a.a.k.j(this.u, this.b0, this.f0);
        this.e0 = new c.a.a.a.k.j(this.u, this.c0, this.g0);
        this.h0 = new h(this.u, this.j, this.f0);
        setHighlighter(new c.a.a.a.f.b(this));
        this.o = new c.a.a.a.i.a(this, this.u.p(), 3.0f);
        Paint paint = new Paint();
        this.Q = paint;
        paint.setStyle(Paint.Style.FILL);
        this.Q.setColor(Color.rgb(240, 240, 240));
        Paint paint2 = new Paint();
        this.R = paint2;
        paint2.setStyle(Paint.Style.STROKE);
        this.R.setColor(-16777216);
        this.R.setStrokeWidth(c.a.a.a.l.h.e(1.0f));
    }

    public void setAutoScaleMinMaxEnabled(boolean z) {
        this.I = z;
    }

    public void setBorderColor(int i2) {
        this.R.setColor(i2);
    }

    public void setBorderWidth(float f2) {
        this.R.setStrokeWidth(c.a.a.a.l.h.e(f2));
    }

    public void setClipValuesToContent(boolean z) {
        this.U = z;
    }

    public void setDoubleTapToZoomEnabled(boolean z) {
        this.K = z;
    }

    public void setDragEnabled(boolean z) {
        this.M = z;
        this.N = z;
    }

    public void setDragOffsetX(float f2) {
        this.u.M(f2);
    }

    public void setDragOffsetY(float f2) {
        this.u.N(f2);
    }

    public void setDragXEnabled(boolean z) {
        this.M = z;
    }

    public void setDragYEnabled(boolean z) {
        this.N = z;
    }

    public void setDrawBorders(boolean z) {
        this.T = z;
    }

    public void setDrawGridBackground(boolean z) {
        this.S = z;
    }

    public void setGridBackgroundColor(int i2) {
        this.Q.setColor(i2);
    }

    public void setHighlightPerDragEnabled(boolean z) {
        this.L = z;
    }

    public void setKeepPositionOnRotation(boolean z) {
        this.W = z;
    }

    public void setMaxVisibleValueCount(int i2) {
        this.H = i2;
    }

    public void setMinOffset(float f2) {
        this.V = f2;
    }

    public void setOnDrawListener(e eVar) {
        this.a0 = eVar;
    }

    public void setPinchZoom(boolean z) {
        this.J = z;
    }

    public void setRendererLeftYAxis(c.a.a.a.k.j jVar) {
        this.d0 = jVar;
    }

    public void setRendererRightYAxis(c.a.a.a.k.j jVar) {
        this.e0 = jVar;
    }

    public void setScaleEnabled(boolean z) {
        this.O = z;
        this.P = z;
    }

    public void setScaleXEnabled(boolean z) {
        this.O = z;
    }

    public void setScaleYEnabled(boolean z) {
        this.P = z;
    }

    public void setVisibleXRangeMaximum(float f2) {
        this.u.Q(this.j.I / f2);
    }

    public void setVisibleXRangeMinimum(float f2) {
        this.u.O(this.j.I / f2);
    }

    public void setXAxisRenderer(h hVar) {
        this.h0 = hVar;
    }

    @Override // com.github.mikephil.charting.charts.b
    public void u() {
        if (this.f6434c == 0) {
            if (this.f6433b) {
                Log.i("MPAndroidChart", "Preparing... DATA NOT SET.");
                return;
            }
            return;
        }
        if (this.f6433b) {
            Log.i("MPAndroidChart", "Preparing...");
        }
        c.a.a.a.k.d dVar = this.s;
        if (dVar != null) {
            dVar.f();
        }
        z();
        c.a.a.a.k.j jVar = this.d0;
        i iVar = this.b0;
        jVar.a(iVar.H, iVar.G, iVar.V());
        c.a.a.a.k.j jVar2 = this.e0;
        i iVar2 = this.c0;
        jVar2.a(iVar2.H, iVar2.G, iVar2.V());
        h hVar = this.h0;
        c.a.a.a.c.h hVar2 = this.j;
        hVar.a(hVar2.H, hVar2.G, false);
        if (this.m != null) {
            this.r.a(this.f6434c);
        }
        h();
    }

    protected void y() {
        ((d) this.f6434c).d(getLowestVisibleX(), getHighestVisibleX());
        this.j.i(((d) this.f6434c).m(), ((d) this.f6434c).l());
        if (this.b0.f()) {
            i iVar = this.b0;
            d dVar = (d) this.f6434c;
            i.a aVar = i.a.LEFT;
            iVar.i(dVar.q(aVar), ((d) this.f6434c).o(aVar));
        }
        if (this.c0.f()) {
            i iVar2 = this.c0;
            d dVar2 = (d) this.f6434c;
            i.a aVar2 = i.a.RIGHT;
            iVar2.i(dVar2.q(aVar2), ((d) this.f6434c).o(aVar2));
        }
        h();
    }

    protected void z() {
        this.j.i(((d) this.f6434c).m(), ((d) this.f6434c).l());
        i iVar = this.b0;
        d dVar = (d) this.f6434c;
        i.a aVar = i.a.LEFT;
        iVar.i(dVar.q(aVar), ((d) this.f6434c).o(aVar));
        i iVar2 = this.c0;
        d dVar2 = (d) this.f6434c;
        i.a aVar2 = i.a.RIGHT;
        iVar2.i(dVar2.q(aVar2), ((d) this.f6434c).o(aVar2));
    }

    public a(Context context) {
        super(context);
        this.H = 100;
        this.I = false;
        this.J = false;
        this.K = true;
        this.L = true;
        this.M = true;
        this.N = true;
        this.O = true;
        this.P = true;
        this.S = false;
        this.T = false;
        this.U = false;
        this.V = 15.0f;
        this.W = false;
        this.i0 = 0L;
        this.j0 = 0L;
        this.k0 = new RectF();
        this.l0 = new Matrix();
        this.m0 = new Matrix();
        this.n0 = false;
        this.o0 = new float[2];
        this.p0 = c.a.a.a.l.c.b(0.0d, 0.0d);
        this.q0 = c.a.a.a.l.c.b(0.0d, 0.0d);
        this.r0 = new float[2];
    }
}
