package com.onegravity.colorpicker;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public class OpacityBar extends View {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f7140b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f7141c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f7142d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f7143e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f7144f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f7145g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Paint f7146h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Paint f7147i;
    private Paint j;
    private RectF k;
    private Shader l;
    private boolean m;
    private int n;
    private float[] o;
    private float p;
    private float q;
    private a r;
    private int s;
    private ColorWheelView t;
    private boolean u;

    public interface a {
        void a(int i2);
    }

    public OpacityBar(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.k = new RectF();
        this.o = new float[3];
        this.t = null;
        b(attributeSet, 0);
    }

    private void a(int i2) {
        int i3 = i2 - this.f7144f;
        if (i3 < 0) {
            i3 = 0;
        } else {
            int i4 = this.f7141c;
            if (i3 > i4) {
                i3 = i4;
            }
        }
        int iHSVToColor = Color.HSVToColor(Math.round(this.p * i3), this.o);
        this.n = iHSVToColor;
        if (Color.alpha(iHSVToColor) > 250) {
            this.n = Color.HSVToColor(this.o);
        } else if (Color.alpha(this.n) < 5) {
            this.n = 0;
        }
    }

    private void b(AttributeSet attributeSet, int i2) {
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, k.v, i2, 0);
        Resources resources = getContext().getResources();
        this.f7140b = typedArrayObtainStyledAttributes.getDimensionPixelSize(k.A, resources.getDimensionPixelSize(g.f7195d));
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(k.w, resources.getDimensionPixelSize(g.f7192a));
        this.f7141c = dimensionPixelSize;
        this.f7142d = dimensionPixelSize;
        this.f7143e = typedArrayObtainStyledAttributes.getDimensionPixelSize(k.z, resources.getDimensionPixelSize(g.f7194c));
        this.f7144f = typedArrayObtainStyledAttributes.getDimensionPixelSize(k.y, resources.getDimensionPixelSize(g.f7193b));
        this.u = typedArrayObtainStyledAttributes.getBoolean(k.x, true);
        typedArrayObtainStyledAttributes.recycle();
        Paint paint = new Paint(1);
        this.f7146h = paint;
        paint.setShader(this.l);
        this.f7145g = this.f7141c + this.f7144f;
        Paint paint2 = new Paint(1);
        this.j = paint2;
        paint2.setColor(-16777216);
        this.j.setAlpha(80);
        Paint paint3 = new Paint(1);
        this.f7147i = paint3;
        paint3.setColor(-8257792);
        int i3 = this.f7141c;
        this.p = 255.0f / i3;
        this.q = i3 / 255.0f;
    }

    public int getColor() {
        return this.n;
    }

    public a getOnOpacityChangedListener() {
        return this.r;
    }

    public int getOpacity() {
        int iRound = Math.round(this.p * (this.f7145g - this.f7144f));
        if (iRound < 5) {
            return 0;
        }
        if (iRound > 250) {
            return 255;
        }
        return iRound;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        int i2;
        int i3;
        canvas.drawRect(this.k, this.f7146h);
        if (this.u) {
            i2 = this.f7145g;
            i3 = this.f7144f;
        } else {
            i2 = this.f7144f;
            i3 = this.f7145g;
        }
        float f2 = i2;
        float f3 = i3;
        canvas.drawCircle(f2, f3, this.f7144f, this.j);
        canvas.drawCircle(f2, f3, this.f7143e, this.f7147i);
    }

    @Override // android.view.View
    protected void onMeasure(int i2, int i3) {
        int iMin = this.f7142d + (this.f7144f * 2);
        if (!this.u) {
            i2 = i3;
        }
        int mode = View.MeasureSpec.getMode(i2);
        int size = View.MeasureSpec.getSize(i2);
        if (mode == 1073741824) {
            iMin = size;
        } else if (mode == Integer.MIN_VALUE) {
            iMin = Math.min(iMin, size);
        }
        int i4 = this.f7144f * 2;
        int i5 = iMin - i4;
        this.f7141c = i5;
        if (this.u) {
            setMeasuredDimension(i5 + i4, i4);
        } else {
            setMeasuredDimension(i4, i5 + i4);
        }
    }

    @Override // android.view.View
    protected void onRestoreInstanceState(Parcelable parcelable) {
        Bundle bundle = (Bundle) parcelable;
        super.onRestoreInstanceState(bundle.getParcelable("parent"));
        setColor(Color.HSVToColor(bundle.getFloatArray("color")));
        setOpacity(bundle.getInt("opacity"));
        this.u = bundle.getBoolean("orientation", true);
    }

    @Override // android.view.View
    protected Parcelable onSaveInstanceState() {
        Parcelable parcelableOnSaveInstanceState = super.onSaveInstanceState();
        Bundle bundle = new Bundle();
        bundle.putParcelable("parent", parcelableOnSaveInstanceState);
        bundle.putFloatArray("color", this.o);
        bundle.putInt("opacity", getOpacity());
        bundle.putBoolean("orientation", true);
        return bundle;
    }

    @Override // android.view.View
    protected void onSizeChanged(int i2, int i3, int i4, int i5) {
        int i6;
        int i7;
        super.onSizeChanged(i2, i3, i4, i5);
        if (this.u) {
            int i8 = this.f7141c;
            int i9 = this.f7144f;
            i6 = i8 + i9;
            i7 = this.f7140b;
            int i10 = i2 - (i9 * 2);
            this.f7141c = i10;
            this.k.set(i9, i9 - (i7 / 2), i10 + i9, i9 + (i7 / 2));
        } else {
            i6 = this.f7140b;
            int i11 = this.f7141c;
            int i12 = this.f7144f;
            int i13 = i3 - (i12 * 2);
            this.f7141c = i13;
            this.k.set(i12, i12 - (i6 / 2), (i6 / 2) + i12, i13 + i12);
            i7 = i11 + i12;
        }
        if (isInEditMode()) {
            this.l = new LinearGradient(this.f7144f, 0.0f, i6, i7, new int[]{8519424, -8257792}, (float[]) null, Shader.TileMode.CLAMP);
            Color.colorToHSV(-8257792, this.o);
        } else {
            this.l = new LinearGradient(this.f7144f, 0.0f, i6, i7, new int[]{Color.HSVToColor(0, this.o), Color.HSVToColor(255, this.o)}, (float[]) null, Shader.TileMode.CLAMP);
        }
        this.f7146h.setShader(this.l);
        int i14 = this.f7141c;
        this.p = 255.0f / i14;
        this.q = i14 / 255.0f;
        Color.colorToHSV(this.n, new float[3]);
        if (isInEditMode()) {
            this.f7145g = this.f7141c + this.f7144f;
        } else {
            this.f7145g = Math.round((this.q * Color.alpha(this.n)) + this.f7144f);
        }
    }

    @Override // android.view.View
    @SuppressLint({"ClickableViewAccessibility"})
    public boolean onTouchEvent(MotionEvent motionEvent) {
        getParent().requestDisallowInterceptTouchEvent(true);
        float x = this.u ? motionEvent.getX() : motionEvent.getY();
        int action = motionEvent.getAction();
        if (action == 0) {
            this.m = true;
            int i2 = this.f7144f;
            if (x >= i2 && x <= i2 + this.f7141c) {
                this.f7145g = Math.round(x);
                a(Math.round(x));
                this.f7147i.setColor(this.n);
                invalidate();
            }
        } else if (action == 1) {
            ColorWheelView colorWheelView = this.t;
            if (colorWheelView != null) {
                colorWheelView.setNewCenterColor(this.n);
            }
            this.m = false;
        } else if (action == 2) {
            if (this.m) {
                int i3 = this.f7144f;
                if (x >= i3 && x <= this.f7141c + i3) {
                    this.f7145g = Math.round(x);
                    a(Math.round(x));
                    this.f7147i.setColor(this.n);
                    ColorWheelView colorWheelView2 = this.t;
                    if (colorWheelView2 != null) {
                        colorWheelView2.setNewCenterColor(this.n);
                    }
                    invalidate();
                } else if (x < i3) {
                    this.f7145g = i3;
                    this.n = 0;
                    this.f7147i.setColor(0);
                    ColorWheelView colorWheelView3 = this.t;
                    if (colorWheelView3 != null) {
                        colorWheelView3.setNewCenterColor(this.n);
                    }
                    invalidate();
                } else {
                    int i4 = this.f7141c;
                    if (x > i3 + i4) {
                        this.f7145g = i3 + i4;
                        int iHSVToColor = Color.HSVToColor(this.o);
                        this.n = iHSVToColor;
                        this.f7147i.setColor(iHSVToColor);
                        ColorWheelView colorWheelView4 = this.t;
                        if (colorWheelView4 != null) {
                            colorWheelView4.setNewCenterColor(this.n);
                        }
                        invalidate();
                    }
                }
            }
            if (this.r != null && this.s != getOpacity()) {
                this.r.a(getOpacity());
                this.s = getOpacity();
            }
        }
        return true;
    }

    public void setColor(int i2) {
        int i3;
        int i4;
        if (this.u) {
            i3 = this.f7141c + this.f7144f;
            i4 = this.f7140b;
        } else {
            i3 = this.f7140b;
            i4 = this.f7141c + this.f7144f;
        }
        Color.colorToHSV(i2, this.o);
        LinearGradient linearGradient = new LinearGradient(this.f7144f, 0.0f, i3, i4, new int[]{Color.HSVToColor(0, this.o), i2}, (float[]) null, Shader.TileMode.CLAMP);
        this.l = linearGradient;
        this.f7146h.setShader(linearGradient);
        a(this.f7145g);
        this.f7147i.setColor(this.n);
        ColorWheelView colorWheelView = this.t;
        if (colorWheelView != null) {
            colorWheelView.setNewCenterColor(this.n);
        }
        invalidate();
    }

    public void setColorPicker(ColorWheelView colorWheelView) {
        this.t = colorWheelView;
    }

    public void setOnOpacityChangedListener(a aVar) {
        this.r = aVar;
    }

    public void setOpacity(int i2) {
        int iRound = Math.round(this.q * i2) + this.f7144f;
        this.f7145g = iRound;
        a(iRound);
        this.f7147i.setColor(this.n);
        ColorWheelView colorWheelView = this.t;
        if (colorWheelView != null) {
            colorWheelView.setNewCenterColor(this.n);
        }
        invalidate();
    }
}
