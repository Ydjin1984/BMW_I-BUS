package com.github.anastr.speedviewlib;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.graphics.Typeface;
import android.util.AttributeSet;
import com.github.anastr.speedviewlib.e.c.j;
import e.t.d.g;
import e.t.d.i;

/* JADX INFO: compiled from: PointerSpeedometer.kt */
/* JADX INFO: loaded from: classes.dex */
public class PointerSpeedometer extends c {
    private float A0;
    private final Paint s0;
    private final Paint t0;
    private final Paint u0;
    private final Paint v0;
    private final RectF w0;
    private int x0;
    private int y0;
    private boolean z0;

    public PointerSpeedometer(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0, 4, null);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public PointerSpeedometer(Context context, AttributeSet attributeSet, int i2) {
        super(context, attributeSet, i2);
        i.g(context, "context");
        this.s0 = new Paint(1);
        this.t0 = new Paint(1);
        this.u0 = new Paint(1);
        this.v0 = new Paint(1);
        this.w0 = new RectF();
        this.x0 = (int) 4293848814L;
        this.y0 = (int) 4294967295L;
        this.z0 = true;
        this.A0 = p(12.0f);
        t();
        u(context, attributeSet);
    }

    private final void S() {
        this.t0.setColor(this.y0);
    }

    private final void V() {
        this.s0.setStrokeWidth(getSpeedometerWidth());
        this.s0.setShader(X());
    }

    private final void W() {
        this.u0.setShader(new RadialGradient(getSize() * 0.5f, getPadding() + (getSpeedometerWidth() * 0.5f) + p(8.0f), (getSpeedometerWidth() * 0.5f) + p(8.0f), new int[]{Color.argb(160, Color.red(this.y0), Color.green(this.y0), Color.blue(this.y0)), Color.argb(10, Color.red(this.y0), Color.green(this.y0), Color.blue(this.y0))}, new float[]{0.4f, 1.0f}, Shader.TileMode.CLAMP));
    }

    private final SweepGradient X() {
        int iArgb = Color.argb(150, Color.red(this.x0), Color.green(this.x0), Color.blue(this.x0));
        int iArgb2 = Color.argb(220, Color.red(this.x0), Color.green(this.x0), Color.blue(this.x0));
        int iArgb3 = Color.argb(70, Color.red(this.x0), Color.green(this.x0), Color.blue(this.x0));
        int iArgb4 = Color.argb(15, Color.red(this.x0), Color.green(this.x0), Color.blue(this.x0));
        float offsetSpeed = (getOffsetSpeed() * (getEndDegree() - getStartDegree())) / 360.0f;
        SweepGradient sweepGradient = new SweepGradient(getSize() * 0.5f, getSize() * 0.5f, new int[]{iArgb, iArgb2, this.x0, iArgb3, iArgb4, iArgb}, new float[]{0.0f, offsetSpeed * 0.5f, offsetSpeed, offsetSpeed, 0.99f, 1.0f});
        Matrix matrix = new Matrix();
        matrix.postRotate(getStartDegree(), getSize() * 0.5f, getSize() * 0.5f);
        sweepGradient.setLocalMatrix(matrix);
        return sweepGradient;
    }

    private final void t() {
        this.s0.setStyle(Paint.Style.STROKE);
        this.s0.setStrokeCap(Paint.Cap.ROUND);
        this.v0.setColor((int) 4294967295L);
    }

    private final void u(Context context, AttributeSet attributeSet) {
        if (attributeSet == null) {
            S();
            return;
        }
        TypedArray typedArrayObtainStyledAttributes = context.getTheme().obtainStyledAttributes(attributeSet, b.D, 0, 0);
        this.x0 = typedArrayObtainStyledAttributes.getColor(b.G, this.x0);
        this.y0 = typedArrayObtainStyledAttributes.getColor(b.F, this.y0);
        Paint paint = this.v0;
        paint.setColor(typedArrayObtainStyledAttributes.getColor(b.E, paint.getColor()));
        setCenterCircleRadius(typedArrayObtainStyledAttributes.getDimension(b.K, this.A0));
        this.z0 = typedArrayObtainStyledAttributes.getBoolean(b.H, this.z0);
        typedArrayObtainStyledAttributes.recycle();
        S();
    }

    @Override // com.github.anastr.speedviewlib.a
    protected void D() {
        Canvas canvasI = I();
        V();
        N(canvasI);
        if (getTickNumber() > 0) {
            P(canvasI);
        } else {
            K(canvasI);
        }
    }

    @Override // com.github.anastr.speedviewlib.c
    protected void J() {
        super.setMarksNumber(8);
        super.setMarksPadding(getSpeedometerWidth() + p(12.0f));
        super.setMarkStyle(com.github.anastr.speedviewlib.e.b.ROUND);
        super.setMarkHeight(p(5.0f));
        super.setMarkWidth(p(2.0f));
        Context context = getContext();
        i.b(context, "context");
        setIndicator(new j(context));
        com.github.anastr.speedviewlib.e.c.c<?> indicator = getIndicator();
        indicator.o(indicator.a(16.0f));
        indicator.m((int) 4294967295L);
        super.setBackgroundCircleColor((int) 4282961129L);
    }

    public final int getCenterCircleColor() {
        return this.v0.getColor();
    }

    public final float getCenterCircleRadius() {
        return this.A0;
    }

    public final int getPointerColor() {
        return this.y0;
    }

    public final int getSpeedometerColor() {
        return this.x0;
    }

    @Override // com.github.anastr.speedviewlib.a
    protected void o() {
        super.setSpeedometerWidth(p(10.0f));
        int i2 = (int) 4294967295L;
        super.setTextColor(i2);
        super.setSpeedTextColor(i2);
        super.setUnitTextColor(i2);
        super.setSpeedTextSize(p(24.0f));
        super.setUnitTextSize(p(11.0f));
        super.setSpeedTextTypeface(Typeface.create(Typeface.DEFAULT, 1));
    }

    @Override // com.github.anastr.speedviewlib.c, com.github.anastr.speedviewlib.a, android.view.View
    protected void onDraw(Canvas canvas) {
        i.g(canvas, "canvas");
        super.onDraw(canvas);
        V();
        float fB = com.github.anastr.speedviewlib.f.a.b(getSpeedometerWidth(), this.w0.width());
        canvas.drawArc(this.w0, getStartDegree() + fB, (getEndDegree() - getStartDegree()) - (fB * 2.0f), false, this.s0);
        if (this.z0) {
            canvas.save();
            canvas.rotate(90 + getDegree(), getSize() * 0.5f, getSize() * 0.5f);
            canvas.drawCircle(getSize() * 0.5f, (getSpeedometerWidth() * 0.5f) + p(8.0f) + getPadding(), (getSpeedometerWidth() * 0.5f) + p(8.0f), this.u0);
            canvas.drawCircle(getSize() * 0.5f, (getSpeedometerWidth() * 0.5f) + p(8.0f) + getPadding(), (getSpeedometerWidth() * 0.5f) + p(1.0f), this.t0);
            canvas.restore();
        }
        q(canvas);
        L(canvas);
        int centerCircleColor = getCenterCircleColor();
        this.v0.setColor(Color.argb((int) (Color.alpha(centerCircleColor) * 0.5f), Color.red(centerCircleColor), Color.green(centerCircleColor), Color.blue(centerCircleColor)));
        canvas.drawCircle(getSize() * 0.5f, getSize() * 0.5f, this.A0 + p(6.0f), this.v0);
        this.v0.setColor(centerCircleColor);
        canvas.drawCircle(getSize() * 0.5f, getSize() * 0.5f, this.A0, this.v0);
        O(canvas);
    }

    @Override // com.github.anastr.speedviewlib.c, com.github.anastr.speedviewlib.a, android.view.View
    protected void onSizeChanged(int i2, int i3, int i4, int i5) {
        super.onSizeChanged(i2, i3, i4, i5);
        float speedometerWidth = (getSpeedometerWidth() * 0.5f) + p(8.0f) + getPadding();
        this.w0.set(speedometerWidth, speedometerWidth, getSize() - speedometerWidth, getSize() - speedometerWidth);
        W();
        D();
    }

    public final void setCenterCircleColor(int i2) {
        this.v0.setColor(i2);
        if (isAttachedToWindow()) {
            invalidate();
        }
    }

    public final void setCenterCircleRadius(float f2) {
        this.A0 = f2;
        if (isAttachedToWindow()) {
            invalidate();
        }
    }

    public final void setPointerColor(int i2) {
        this.y0 = i2;
        this.t0.setColor(i2);
        W();
        if (isAttachedToWindow()) {
            invalidate();
        }
    }

    public final void setSpeedometerColor(int i2) {
        this.x0 = i2;
        if (isAttachedToWindow()) {
            invalidate();
        }
    }

    public final void setWithPointer(boolean z) {
        this.z0 = z;
        if (isAttachedToWindow()) {
            invalidate();
        }
    }

    public /* synthetic */ PointerSpeedometer(Context context, AttributeSet attributeSet, int i2, int i3, g gVar) {
        this(context, (i3 & 2) != 0 ? null : attributeSet, (i3 & 4) != 0 ? 0 : i2);
    }
}
