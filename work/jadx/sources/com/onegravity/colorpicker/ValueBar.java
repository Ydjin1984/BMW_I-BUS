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
public class ValueBar extends View {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f7156b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f7157c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f7158d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f7159e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f7160f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f7161g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Paint f7162h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Paint f7163i;
    private Paint j;
    private RectF k;
    private Shader l;
    private boolean m;
    private int n;
    private float[] o;
    private float p;
    private float q;
    private ColorWheelView r;
    private boolean s;
    private a t;
    private int u;

    public interface a {
        void a(int i2);
    }

    public ValueBar(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.k = new RectF();
        this.o = new float[3];
        this.r = null;
        b(attributeSet, 0);
    }

    private void a(int i2) {
        int i3 = i2 - this.f7160f;
        if (i3 < 0) {
            i3 = 0;
        } else {
            int i4 = this.f7157c;
            if (i3 > i4) {
                i3 = i4;
            }
        }
        float[] fArr = this.o;
        this.n = Color.HSVToColor(new float[]{fArr[0], fArr[1], 1.0f - (this.p * i3)});
    }

    private void b(AttributeSet attributeSet, int i2) {
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, k.v, i2, 0);
        Resources resources = getContext().getResources();
        this.f7156b = typedArrayObtainStyledAttributes.getDimensionPixelSize(k.A, resources.getDimensionPixelSize(g.f7195d));
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(k.w, resources.getDimensionPixelSize(g.f7192a));
        this.f7157c = dimensionPixelSize;
        this.f7158d = dimensionPixelSize;
        this.f7159e = typedArrayObtainStyledAttributes.getDimensionPixelSize(k.z, resources.getDimensionPixelSize(g.f7194c));
        this.f7160f = typedArrayObtainStyledAttributes.getDimensionPixelSize(k.y, resources.getDimensionPixelSize(g.f7193b));
        this.s = typedArrayObtainStyledAttributes.getBoolean(k.x, true);
        typedArrayObtainStyledAttributes.recycle();
        Paint paint = new Paint(1);
        this.f7162h = paint;
        paint.setShader(this.l);
        this.f7161g = this.f7160f;
        Paint paint2 = new Paint(1);
        this.j = paint2;
        paint2.setColor(-16777216);
        this.j.setAlpha(80);
        Paint paint3 = new Paint(1);
        this.f7163i = paint3;
        paint3.setColor(-8257792);
        int i3 = this.f7157c;
        this.p = 1.0f / i3;
        this.q = i3 / 1.0f;
    }

    public int getColor() {
        return this.n;
    }

    public a getOnValueChangedListener() {
        return this.t;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        int i2;
        int i3;
        canvas.drawRect(this.k, this.f7162h);
        if (this.s) {
            i2 = this.f7161g;
            i3 = this.f7160f;
        } else {
            i2 = this.f7160f;
            i3 = this.f7161g;
        }
        float f2 = i2;
        float f3 = i3;
        canvas.drawCircle(f2, f3, this.f7160f, this.j);
        canvas.drawCircle(f2, f3, this.f7159e, this.f7163i);
    }

    @Override // android.view.View
    protected void onMeasure(int i2, int i3) {
        int iMin = this.f7158d + (this.f7160f * 2);
        if (!this.s) {
            i2 = i3;
        }
        int mode = View.MeasureSpec.getMode(i2);
        int size = View.MeasureSpec.getSize(i2);
        if (mode == 1073741824) {
            iMin = size;
        } else if (mode == Integer.MIN_VALUE) {
            iMin = Math.min(iMin, size);
        }
        int i4 = this.f7160f * 2;
        int i5 = iMin - i4;
        this.f7157c = i5;
        if (this.s) {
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
        setValue(bundle.getFloat("value"));
        this.s = bundle.getBoolean("orientation", true);
    }

    @Override // android.view.View
    protected Parcelable onSaveInstanceState() {
        Parcelable parcelableOnSaveInstanceState = super.onSaveInstanceState();
        Bundle bundle = new Bundle();
        bundle.putParcelable("parent", parcelableOnSaveInstanceState);
        bundle.putFloatArray("color", this.o);
        float[] fArr = new float[3];
        Color.colorToHSV(this.n, fArr);
        bundle.putFloat("value", fArr[2]);
        bundle.putBoolean("orientation", true);
        return bundle;
    }

    @Override // android.view.View
    protected void onSizeChanged(int i2, int i3, int i4, int i5) {
        int i6;
        int i7;
        super.onSizeChanged(i2, i3, i4, i5);
        if (this.s) {
            int i8 = this.f7157c;
            int i9 = this.f7160f;
            i6 = i8 + i9;
            i7 = this.f7156b;
            int i10 = i2 - (i9 * 2);
            this.f7157c = i10;
            this.k.set(i9, i9 - (i7 / 2), i10 + i9, i9 + (i7 / 2));
        } else {
            i6 = this.f7156b;
            int i11 = this.f7157c;
            int i12 = this.f7160f;
            int i13 = i3 - (i12 * 2);
            this.f7157c = i13;
            this.k.set(i12, i12 - (i6 / 2), (i6 / 2) + i12, i13 + i12);
            i7 = i11 + i12;
        }
        if (isInEditMode()) {
            this.l = new LinearGradient(this.f7160f, 0.0f, i6, i7, new int[]{-8257792, -16777216}, (float[]) null, Shader.TileMode.CLAMP);
            Color.colorToHSV(-8257792, this.o);
        } else {
            this.l = new LinearGradient(this.f7160f, 0.0f, i6, i7, new int[]{Color.HSVToColor(255, this.o), -16777216}, (float[]) null, Shader.TileMode.CLAMP);
        }
        this.f7162h.setShader(this.l);
        int i14 = this.f7157c;
        this.p = 1.0f / i14;
        this.q = i14 / 1.0f;
        float[] fArr = new float[3];
        Color.colorToHSV(this.n, fArr);
        if (isInEditMode()) {
            this.f7161g = this.f7160f;
        } else {
            this.f7161g = Math.round((this.f7157c - (this.q * fArr[2])) + this.f7160f);
        }
    }

    @Override // android.view.View
    @SuppressLint({"ClickableViewAccessibility"})
    public boolean onTouchEvent(MotionEvent motionEvent) {
        getParent().requestDisallowInterceptTouchEvent(true);
        float x = this.s ? motionEvent.getX() : motionEvent.getY();
        int action = motionEvent.getAction();
        if (action == 0) {
            this.m = true;
            int i2 = this.f7160f;
            if (x >= i2 && x <= i2 + this.f7157c) {
                this.f7161g = Math.round(x);
                a(Math.round(x));
                this.f7163i.setColor(this.n);
                invalidate();
            }
        } else if (action == 1) {
            ColorWheelView colorWheelView = this.r;
            if (colorWheelView != null) {
                colorWheelView.setNewCenterColor(this.n);
                this.r.g(this.n);
            }
            this.m = false;
        } else if (action == 2) {
            if (this.m) {
                int i3 = this.f7160f;
                if (x >= i3 && x <= this.f7157c + i3) {
                    this.f7161g = Math.round(x);
                    a(Math.round(x));
                    this.f7163i.setColor(this.n);
                    ColorWheelView colorWheelView2 = this.r;
                    if (colorWheelView2 != null) {
                        colorWheelView2.setNewCenterColor(this.n);
                        this.r.g(this.n);
                    }
                    invalidate();
                } else if (x < i3) {
                    this.f7161g = i3;
                    int iHSVToColor = Color.HSVToColor(this.o);
                    this.n = iHSVToColor;
                    this.f7163i.setColor(iHSVToColor);
                    ColorWheelView colorWheelView3 = this.r;
                    if (colorWheelView3 != null) {
                        colorWheelView3.setNewCenterColor(this.n);
                        this.r.g(this.n);
                    }
                    invalidate();
                } else {
                    int i4 = this.f7157c;
                    if (x > i3 + i4) {
                        this.f7161g = i3 + i4;
                        this.n = -16777216;
                        this.f7163i.setColor(-16777216);
                        ColorWheelView colorWheelView4 = this.r;
                        if (colorWheelView4 != null) {
                            colorWheelView4.setNewCenterColor(this.n);
                            this.r.g(this.n);
                        }
                        invalidate();
                    }
                }
            }
            a aVar = this.t;
            if (aVar != null) {
                int i5 = this.u;
                int i6 = this.n;
                if (i5 != i6) {
                    aVar.a(i6);
                    this.u = this.n;
                }
            }
        }
        return true;
    }

    public void setColor(int i2) {
        int i3;
        int i4;
        if (this.s) {
            i3 = this.f7157c + this.f7160f;
            i4 = this.f7156b;
        } else {
            i3 = this.f7156b;
            i4 = this.f7157c + this.f7160f;
        }
        Color.colorToHSV(i2, this.o);
        LinearGradient linearGradient = new LinearGradient(this.f7160f, 0.0f, i3, i4, new int[]{i2, -16777216}, (float[]) null, Shader.TileMode.CLAMP);
        this.l = linearGradient;
        this.f7162h.setShader(linearGradient);
        a(this.f7161g);
        this.f7163i.setColor(this.n);
        ColorWheelView colorWheelView = this.r;
        if (colorWheelView != null) {
            colorWheelView.setNewCenterColor(this.n);
            if (this.r.k()) {
                this.r.g(this.n);
            }
        }
        invalidate();
    }

    public void setColorPicker(ColorWheelView colorWheelView) {
        this.r = colorWheelView;
    }

    public void setOnValueChangedListener(a aVar) {
        this.t = aVar;
    }

    public void setValue(float f2) {
        int iRound = Math.round((this.f7157c - (this.q * f2)) + this.f7160f);
        this.f7161g = iRound;
        a(iRound);
        this.f7163i.setColor(this.n);
        ColorWheelView colorWheelView = this.r;
        if (colorWheelView != null) {
            colorWheelView.setNewCenterColor(this.n);
            this.r.g(this.n);
        }
        invalidate();
    }
}
