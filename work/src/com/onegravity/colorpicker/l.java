package com.onegravity.colorpicker;

import android.annotation.SuppressLint;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.Bundle;
import android.os.Parcelable;
import android.view.MotionEvent;
import android.view.View;

/* JADX INFO: compiled from: SVBar.java */
/* JADX INFO: loaded from: classes.dex */
public class l extends View {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f7226b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f7227c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f7228d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f7229e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f7230f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f7231g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Paint f7232h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Paint f7233i;
    private Paint j;
    private final RectF k;
    private Shader l;
    private boolean m;
    private int n;
    private final float[] o;
    private float p;
    private float q;
    private ColorWheelView r;
    private boolean s;

    private void a(int i2) {
        int i3 = this.f7230f;
        int i4 = i2 - i3;
        if (i4 < 0) {
            i4 = 0;
        } else {
            int i5 = this.f7227c;
            if (i4 > i5) {
                i4 = i5;
            }
        }
        int i6 = this.f7227c;
        if (i4 > (i6 / 2) + i3 && i4 < i3 + i6) {
            this.n = Color.HSVToColor(new float[]{this.o[0], 1.0f, 1.0f - (this.p * (i4 - (i3 + (i6 / 2))))});
            return;
        }
        if (i4 > i3 && i4 < i3 + i6) {
            this.n = Color.HSVToColor(new float[]{this.o[0], this.p * (i4 - i3), 1.0f});
        } else if (i4 == i3) {
            this.n = -1;
        } else if (i4 == i3 + i6) {
            this.n = -16777216;
        }
    }

    public int getColor() {
        return this.n;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        int i2;
        int i3;
        canvas.drawRect(this.k, this.f7232h);
        if (this.s) {
            i2 = this.f7231g;
            i3 = this.f7230f;
        } else {
            i2 = this.f7230f;
            i3 = this.f7231g;
        }
        float f2 = i2;
        float f3 = i3;
        canvas.drawCircle(f2, f3, this.f7230f, this.j);
        canvas.drawCircle(f2, f3, this.f7229e, this.f7233i);
    }

    @Override // android.view.View
    protected void onMeasure(int i2, int i3) {
        int iMin = this.f7228d + (this.f7230f * 2);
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
        int i4 = this.f7230f * 2;
        int i5 = iMin - i4;
        this.f7227c = i5;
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
        if (bundle.containsKey("saturation")) {
            setSaturation(bundle.getFloat("saturation"));
        } else {
            setValue(bundle.getFloat("value"));
        }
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
        if (fArr[1] < fArr[2]) {
            bundle.putFloat("saturation", fArr[1]);
        } else {
            bundle.putFloat("value", fArr[2]);
        }
        bundle.putBoolean("orientation", true);
        return bundle;
    }

    @Override // android.view.View
    protected void onSizeChanged(int i2, int i3, int i4, int i5) {
        int i6;
        int i7;
        super.onSizeChanged(i2, i3, i4, i5);
        if (this.s) {
            int i8 = this.f7227c;
            int i9 = this.f7230f;
            i6 = i8 + i9;
            i7 = this.f7226b;
            int i10 = i2 - (i9 * 2);
            this.f7227c = i10;
            this.k.set(i9, i9 - (i7 / 2), i10 + i9, i9 + (i7 / 2));
        } else {
            i6 = this.f7226b;
            int i11 = this.f7227c;
            int i12 = this.f7230f;
            int i13 = i3 - (i12 * 2);
            this.f7227c = i13;
            this.k.set(i12, i12 - (i6 / 2), (i6 / 2) + i12, i13 + i12);
            i7 = i11 + i12;
        }
        if (isInEditMode()) {
            this.l = new LinearGradient(this.f7230f, 0.0f, i6, i7, new int[]{-1, -8257792, -16777216}, (float[]) null, Shader.TileMode.CLAMP);
            Color.colorToHSV(-8257792, this.o);
        } else {
            this.l = new LinearGradient(this.f7230f, 0.0f, i6, i7, new int[]{-1, Color.HSVToColor(this.o), -16777216}, (float[]) null, Shader.TileMode.CLAMP);
        }
        this.f7232h.setShader(this.l);
        int i14 = this.f7227c;
        this.p = 1.0f / (i14 / 2.0f);
        this.q = (i14 / 2.0f) / 1.0f;
        float[] fArr = new float[3];
        Color.colorToHSV(this.n, fArr);
        if (fArr[1] < fArr[2]) {
            this.f7231g = Math.round((this.q * fArr[1]) + this.f7230f);
        } else {
            this.f7231g = Math.round((this.q * (1.0f - fArr[2])) + this.f7230f + (this.f7227c / 2));
        }
        if (isInEditMode()) {
            this.f7231g = (this.f7227c / 2) + this.f7230f;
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
            int i2 = this.f7230f;
            if (x >= i2 && x <= i2 + this.f7227c) {
                this.f7231g = Math.round(x);
                a(Math.round(x));
                this.f7233i.setColor(this.n);
                invalidate();
            }
        } else if (action == 1) {
            ColorWheelView colorWheelView = this.r;
            if (colorWheelView != null) {
                colorWheelView.setNewCenterColor(this.n);
                this.r.g(this.n);
            }
            this.m = false;
        } else if (action == 2 && this.m) {
            int i3 = this.f7230f;
            if (x >= i3 && x <= this.f7227c + i3) {
                this.f7231g = Math.round(x);
                a(Math.round(x));
                this.f7233i.setColor(this.n);
                ColorWheelView colorWheelView2 = this.r;
                if (colorWheelView2 != null) {
                    colorWheelView2.setNewCenterColor(this.n);
                    this.r.g(this.n);
                }
                invalidate();
            } else if (x < i3) {
                this.f7231g = i3;
                this.n = -1;
                this.f7233i.setColor(-1);
                ColorWheelView colorWheelView3 = this.r;
                if (colorWheelView3 != null) {
                    colorWheelView3.setNewCenterColor(this.n);
                    this.r.g(this.n);
                }
                invalidate();
            } else {
                int i4 = this.f7227c;
                if (x > i3 + i4) {
                    this.f7231g = i3 + i4;
                    this.n = -16777216;
                    this.f7233i.setColor(-16777216);
                    ColorWheelView colorWheelView4 = this.r;
                    if (colorWheelView4 != null) {
                        colorWheelView4.setNewCenterColor(this.n);
                        this.r.g(this.n);
                    }
                    invalidate();
                }
            }
        }
        return true;
    }

    public void setColor(int i2) {
        int i3;
        int i4;
        if (this.s) {
            i3 = this.f7227c + this.f7230f;
            i4 = this.f7226b;
        } else {
            i3 = this.f7226b;
            i4 = this.f7227c + this.f7230f;
        }
        Color.colorToHSV(i2, this.o);
        LinearGradient linearGradient = new LinearGradient(this.f7230f, 0.0f, i3, i4, new int[]{-1, i2, -16777216}, (float[]) null, Shader.TileMode.CLAMP);
        this.l = linearGradient;
        this.f7232h.setShader(linearGradient);
        a(this.f7231g);
        this.f7233i.setColor(this.n);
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

    public void setSaturation(float f2) {
        int iRound = Math.round((this.q * f2) + this.f7230f);
        this.f7231g = iRound;
        a(iRound);
        this.f7233i.setColor(this.n);
        ColorWheelView colorWheelView = this.r;
        if (colorWheelView != null) {
            colorWheelView.setNewCenterColor(this.n);
            this.r.g(this.n);
        }
        invalidate();
    }

    public void setValue(float f2) {
        int iRound = Math.round((this.q * (1.0f - f2)) + this.f7230f + (this.f7227c / 2));
        this.f7231g = iRound;
        a(iRound);
        this.f7233i.setColor(this.n);
        ColorWheelView colorWheelView = this.r;
        if (colorWheelView != null) {
            colorWheelView.setNewCenterColor(this.n);
            this.r.g(this.n);
        }
        invalidate();
    }
}
