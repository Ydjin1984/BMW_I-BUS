package com.onegravity.colorpicker;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.SweepGradient;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public class ColorWheelView extends View {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int[] f7132b = {-65536, -65281, -16776961, -16711681, -16711936, -256, -65536};
    private float A;
    private Paint B;
    private Paint C;
    private Paint D;
    private final float[] E;
    private l F;
    private OpacityBar G;
    private SaturationBar H;
    private ValueBar I;
    private e J;
    private a K;
    private int L;
    private int M;
    private c.d.a.a N;
    private boolean O;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Paint f7133c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Paint f7134d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Paint f7135e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f7136f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f7137g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f7138h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f7139i;
    private int j;
    private int k;
    private int l;
    private int m;
    private int n;
    private final RectF o;
    private final RectF p;
    private final Rect q;
    private final Path r;
    private boolean s;
    private int t;
    private int u;
    private boolean v;
    private int w;
    private float x;
    private float y;
    private float z;

    public interface a {
        void a(int i2);
    }

    public ColorWheelView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.o = new RectF();
        this.p = new RectF();
        this.q = new Rect();
        this.r = new Path();
        this.s = false;
        this.E = new float[3];
        this.F = null;
        this.G = null;
        this.H = null;
        this.I = null;
        m(context, attributeSet, 0);
    }

    private int d(int i2, int i3, float f2) {
        return i2 + Math.round(f2 * (i3 - i2));
    }

    private int e(float f2) {
        double d2 = f2;
        Double.isNaN(d2);
        float f3 = (float) (d2 / 6.283185307179586d);
        if (f3 < 0.0f) {
            f3 += 1.0f;
        }
        if (f3 <= 0.0f) {
            int[] iArr = f7132b;
            this.t = iArr[0];
            return iArr[0];
        }
        if (f3 >= 1.0f) {
            int[] iArr2 = f7132b;
            this.t = iArr2[iArr2.length - 1];
            return iArr2[iArr2.length - 1];
        }
        int[] iArr3 = f7132b;
        float length = f3 * (iArr3.length - 1);
        int i2 = (int) length;
        float f4 = length - i2;
        int i3 = iArr3[i2];
        int i4 = iArr3[i2 + 1];
        int iD = d(Color.alpha(i3), Color.alpha(i4), f4);
        int iD2 = d(Color.red(i3), Color.red(i4), f4);
        int iD3 = d(Color.green(i3), Color.green(i4), f4);
        int iD4 = d(Color.blue(i3), Color.blue(i4), f4);
        this.t = Color.argb(iD, iD2, iD3, iD4);
        return Color.argb(iD, iD2, iD3, iD4);
    }

    private float[] f(float f2) {
        double d2 = this.f7137g;
        double d3 = f2;
        double dCos = Math.cos(d3);
        Double.isNaN(d2);
        float f3 = (float) (d2 * dCos);
        double d4 = this.f7137g;
        double dSin = Math.sin(d3);
        Double.isNaN(d4);
        return new float[]{f3, (float) (d4 * dSin)};
    }

    private float i(int i2) {
        float[] fArr = new float[3];
        Color.colorToHSV(i2, fArr);
        return (float) Math.toRadians(-fArr[0]);
    }

    private void j() {
        setLayerType(1, null);
    }

    private void m(Context context, AttributeSet attributeSet, int i2) {
        j();
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, k.J, i2, 0);
        Resources resources = getContext().getResources();
        this.O = typedArrayObtainStyledAttributes.getBoolean(k.O, true);
        this.f7136f = typedArrayObtainStyledAttributes.getDimensionPixelSize(k.Q, resources.getDimensionPixelSize(g.k));
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(k.P, resources.getDimensionPixelSize(g.j));
        this.f7137g = dimensionPixelSize;
        this.f7138h = dimensionPixelSize;
        int dimensionPixelSize2 = typedArrayObtainStyledAttributes.getDimensionPixelSize(k.L, resources.getDimensionPixelSize(g.f7197f));
        this.f7139i = dimensionPixelSize2;
        this.j = dimensionPixelSize2;
        int dimensionPixelSize3 = typedArrayObtainStyledAttributes.getDimensionPixelSize(k.K, resources.getDimensionPixelSize(g.f7196e));
        this.k = dimensionPixelSize3;
        this.l = dimensionPixelSize3;
        this.m = typedArrayObtainStyledAttributes.getDimensionPixelSize(k.N, resources.getDimensionPixelSize(g.f7200i));
        this.n = typedArrayObtainStyledAttributes.getDimensionPixelSize(k.M, resources.getDimensionPixelSize(g.f7199h));
        typedArrayObtainStyledAttributes.recycle();
        this.A = -1.5707964f;
        SweepGradient sweepGradient = new SweepGradient(0.0f, 0.0f, f7132b, (float[]) null);
        Paint paint = new Paint(1);
        this.f7133c = paint;
        paint.setShader(sweepGradient);
        this.f7133c.setStyle(Paint.Style.STROKE);
        this.f7133c.setStrokeWidth(this.f7136f);
        Paint paint2 = new Paint(1);
        this.f7134d = paint2;
        paint2.setColor(-16777216);
        this.f7134d.setAlpha(80);
        Paint paint3 = new Paint(1);
        this.f7135e = paint3;
        paint3.setColor(e(this.A));
        Paint paint4 = new Paint(1);
        this.C = paint4;
        paint4.setColor(e(this.A));
        this.C.setStyle(Paint.Style.FILL);
        Paint paint5 = new Paint(1);
        this.B = paint5;
        paint5.setColor(e(this.A));
        this.B.setStyle(Paint.Style.FILL);
        Paint paint6 = new Paint(1);
        this.D = paint6;
        paint6.setColor(-16777216);
        this.D.setAlpha(0);
        this.w = e(this.A);
        this.u = e(this.A);
        this.v = true;
        this.N = new c.d.a.a(context);
    }

    public void a(OpacityBar opacityBar) {
        this.G = opacityBar;
        opacityBar.setColorPicker(this);
        this.G.setColor(this.t);
    }

    public void b(SaturationBar saturationBar) {
        this.H = saturationBar;
        saturationBar.setColorPicker(this);
        this.H.setColor(this.t);
    }

    public void c(ValueBar valueBar) {
        this.I = valueBar;
        valueBar.setColorPicker(this);
        this.I.setColor(this.t);
    }

    public void g(int i2) {
        OpacityBar opacityBar = this.G;
        if (opacityBar != null) {
            opacityBar.setColor(i2);
        }
    }

    public int getColor() {
        return this.w;
    }

    public int getOldCenterColor() {
        return this.u;
    }

    public e getOnColorChangedListener() {
        return this.J;
    }

    public a getOnColorSelectedListener() {
        return this.K;
    }

    public boolean getShowOldCenterColor() {
        return this.v;
    }

    public void h(int i2) {
        ValueBar valueBar = this.I;
        if (valueBar != null) {
            valueBar.setColor(i2);
        }
    }

    public boolean k() {
        return this.G != null;
    }

    public boolean l() {
        return this.I != null;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        float f2 = this.x;
        canvas.translate(f2, f2);
        if (this.O) {
            canvas.drawOval(this.o, this.f7133c);
            float[] fArrF = f(this.A);
            canvas.drawCircle(fArrF[0], fArrF[1], this.n, this.f7134d);
            canvas.drawCircle(fArrF[0], fArrF[1], this.m, this.f7135e);
            canvas.drawCircle(0.0f, 0.0f, this.k, this.D);
        }
        if (this.N != null) {
            canvas.save();
            canvas.clipPath(this.r);
            this.N.setBounds(this.q);
            this.N.draw(canvas);
            canvas.restore();
        }
        if (!this.v) {
            canvas.drawArc(this.p, 0.0f, 360.0f, true, this.C);
        } else {
            canvas.drawArc(this.p, 90.0f, 180.0f, true, this.B);
            canvas.drawArc(this.p, 270.0f, 180.0f, true, this.C);
        }
    }

    @Override // android.view.View
    protected void onMeasure(int i2, int i3) {
        int iMin = (this.f7138h + this.n) * 2;
        int mode = View.MeasureSpec.getMode(i2);
        int size = View.MeasureSpec.getSize(i2);
        int mode2 = View.MeasureSpec.getMode(i3);
        int size2 = View.MeasureSpec.getSize(i3);
        if (mode != 1073741824) {
            size = mode == Integer.MIN_VALUE ? Math.min(iMin, size) : iMin;
        }
        if (mode2 == 1073741824) {
            iMin = size2;
        } else if (mode2 == Integer.MIN_VALUE) {
            iMin = Math.min(iMin, size2);
        }
        int iMin2 = Math.min(size, iMin);
        int i4 = ((iMin2 / 2) - this.f7136f) - this.n;
        this.f7137g = i4;
        this.o.set(-i4, -i4, i4, i4);
        float f2 = this.j;
        int i5 = this.f7137g;
        int i6 = this.f7138h;
        int i7 = (int) (f2 * (i5 / i6));
        this.f7139i = i7;
        this.k = (int) (this.l * (i5 / i6));
        this.p.set(-i7, -i7, i7, i7);
        Rect rect = this.q;
        int i8 = this.f7139i;
        rect.set(-i8, -i8, i8, i8);
        this.r.reset();
        this.r.addCircle(0.0f, 0.0f, this.f7139i - 0.5f, Path.Direction.CW);
        if (!this.O) {
            iMin2 = this.f7139i * 2;
        }
        setMeasuredDimension(iMin2, iMin2);
        this.x = iMin2 * 0.5f;
    }

    @Override // android.view.View
    protected void onRestoreInstanceState(Parcelable parcelable) {
        Bundle bundle = (Bundle) parcelable;
        super.onRestoreInstanceState(bundle.getParcelable("parent"));
        this.A = bundle.getFloat("angle");
        setOldCenterColor(bundle.getInt("color"));
        this.v = bundle.getBoolean("showColor");
        int iE = e(this.A);
        this.f7135e.setColor(iE);
        setNewCenterColor(iE);
    }

    @Override // android.view.View
    protected Parcelable onSaveInstanceState() {
        Parcelable parcelableOnSaveInstanceState = super.onSaveInstanceState();
        Bundle bundle = new Bundle();
        bundle.putParcelable("parent", parcelableOnSaveInstanceState);
        bundle.putFloat("angle", this.A);
        bundle.putInt("color", this.u);
        bundle.putBoolean("showColor", this.v);
        return bundle;
    }

    @Override // android.view.View
    @SuppressLint({"ClickableViewAccessibility"})
    public boolean onTouchEvent(MotionEvent motionEvent) {
        int i2;
        a aVar;
        int i3;
        if (!this.O) {
            return super.onTouchEvent(motionEvent);
        }
        getParent().requestDisallowInterceptTouchEvent(true);
        float x = motionEvent.getX() - this.x;
        float y = motionEvent.getY() - this.x;
        int action = motionEvent.getAction();
        if (action == 0) {
            float[] fArrF = f(this.A);
            float f2 = fArrF[0];
            int i4 = this.n;
            if (x < f2 - i4 || x > fArrF[0] + i4 || y < fArrF[1] - i4 || y > fArrF[1] + i4) {
                int i5 = this.f7139i;
                if (x < (-i5) || x > i5 || y < (-i5) || y > i5 || !this.v) {
                    getParent().requestDisallowInterceptTouchEvent(false);
                    return false;
                }
                this.D.setAlpha(80);
                setColor(getOldCenterColor());
                invalidate();
            } else {
                this.y = x - fArrF[0];
                this.z = y - fArrF[1];
                this.s = true;
                invalidate();
            }
        } else if (action == 1) {
            this.s = false;
            this.D.setAlpha(0);
            a aVar2 = this.K;
            if (aVar2 != null && (i2 = this.w) != this.M) {
                aVar2.a(i2);
                this.M = this.w;
            }
            invalidate();
        } else if (action != 2) {
            if (action == 3 && (aVar = this.K) != null && (i3 = this.w) != this.M) {
                aVar.a(i3);
                this.M = this.w;
            }
        } else {
            if (!this.s) {
                getParent().requestDisallowInterceptTouchEvent(false);
                return false;
            }
            float fAtan2 = (float) Math.atan2(y - this.z, x - this.y);
            this.A = fAtan2;
            this.f7135e.setColor(e(fAtan2));
            int iE = e(this.A);
            this.w = iE;
            setNewCenterColor(iE);
            OpacityBar opacityBar = this.G;
            if (opacityBar != null) {
                opacityBar.setColor(this.t);
            }
            ValueBar valueBar = this.I;
            if (valueBar != null) {
                valueBar.setColor(this.t);
            }
            SaturationBar saturationBar = this.H;
            if (saturationBar != null) {
                saturationBar.setColor(this.t);
            }
            l lVar = this.F;
            if (lVar != null) {
                lVar.setColor(this.t);
            }
            invalidate();
        }
        return true;
    }

    public void setColor(int i2) {
        float fI = i(i2);
        this.A = fI;
        this.f7135e.setColor(e(fI));
        this.C.setColor(e(this.A));
        OpacityBar opacityBar = this.G;
        if (opacityBar != null) {
            opacityBar.setColor(this.t);
            this.G.setOpacity(Color.alpha(i2));
        }
        if (this.F != null) {
            Color.colorToHSV(i2, this.E);
            this.F.setColor(this.t);
            float[] fArr = this.E;
            if (fArr[1] < fArr[2]) {
                this.F.setSaturation(fArr[1]);
            } else {
                this.F.setValue(fArr[2]);
            }
        }
        if (this.H != null) {
            Color.colorToHSV(i2, this.E);
            this.H.setColor(this.t);
            this.H.setSaturation(this.E[1]);
        }
        ValueBar valueBar = this.I;
        if (valueBar != null && this.H == null) {
            Color.colorToHSV(i2, this.E);
            this.I.setColor(this.t);
            this.I.setValue(this.E[2]);
        } else if (valueBar != null) {
            Color.colorToHSV(i2, this.E);
            this.I.setValue(this.E[2]);
        }
        setNewCenterColor(i2);
        invalidate();
    }

    public void setNewCenterColor(int i2) {
        this.w = i2;
        this.C.setColor(i2);
        if (this.u == 0) {
            this.u = i2;
            this.B.setColor(i2);
        }
        e eVar = this.J;
        if (eVar != null && i2 != this.L) {
            eVar.b(i2);
            this.L = i2;
        }
        invalidate();
    }

    public void setOldCenterColor(int i2) {
        this.u = i2;
        this.B.setColor(i2);
        invalidate();
    }

    public void setOnColorChangedListener(e eVar) {
        this.J = eVar;
    }

    public void setOnColorSelectedListener(a aVar) {
        this.K = aVar;
    }

    public void setShowOldCenterColor(boolean z) {
        this.v = z;
        invalidate();
    }
}
