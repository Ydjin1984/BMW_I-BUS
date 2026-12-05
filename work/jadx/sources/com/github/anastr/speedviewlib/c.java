package com.github.anastr.speedviewlib;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.SweepGradient;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.util.AttributeSet;
import android.view.View;
import com.github.anastr.speedviewlib.e.c.g;
import e.h;
import e.t.c.p;
import e.t.d.i;
import e.t.d.j;
import java.util.ArrayList;
import java.util.Arrays;

/* JADX INFO: compiled from: Speedometer.kt */
/* JADX INFO: loaded from: classes.dex */
public abstract class c extends com.github.anastr.speedviewlib.a {
    private com.github.anastr.speedviewlib.e.c.c<?> S;
    private boolean T;
    private int U;
    private final Paint V;
    private final Paint W;
    private final Paint a0;
    private final Path b0;
    private int c0;
    private float d0;
    private float e0;
    private int f0;
    private int g0;
    private int h0;
    private float i0;
    private final ArrayList<com.github.anastr.speedviewlib.e.d.a<?>> j0;
    private a k0;
    private int l0;
    private ArrayList<Float> m0;
    private boolean n0;
    private float o0;
    private int p0;
    private p<? super Integer, ? super Float, ? extends CharSequence> q0;
    private float r0;

    /* JADX INFO: compiled from: Speedometer.kt */
    public enum a {
        NORMAL(0, 720, false, 1, 1),
        LEFT(90, 270, true, 2, 1),
        TOP(180, 360, true, 1, 2),
        RIGHT(270, 450, true, 2, 1),
        BOTTOM(0, 180, true, 1, 2),
        TOP_LEFT(180, 270, false, 1, 1),
        TOP_RIGHT(270, 360, false, 1, 1),
        BOTTOM_RIGHT(0, 90, false, 1, 1),
        BOTTOM_LEFT(90, 180, false, 1, 1);

        private final int l;
        private final int m;
        private final boolean n;
        private final int o;
        private final int p;

        a(int i2, int i3, boolean z, int i4, int i5) {
            this.l = i2;
            this.m = i3;
            this.n = z;
            this.o = i4;
            this.p = i5;
        }

        public final int a() {
            return this.p;
        }

        public final int c() {
            return this.o;
        }

        public final int d() {
            return this.m;
        }

        public final int f() {
            return this.l;
        }

        public final boolean g() {
            return this == BOTTOM || this == BOTTOM_LEFT || this == BOTTOM_RIGHT;
        }

        public final boolean h() {
            return this.n;
        }

        public final boolean i() {
            return this == RIGHT || this == TOP_RIGHT || this == BOTTOM_RIGHT;
        }
    }

    /* JADX INFO: compiled from: Speedometer.kt */
    static final class b extends j implements p<Integer, Float, String> {
        b() {
            super(2);
        }

        @Override // e.t.c.p
        public /* bridge */ /* synthetic */ String c(Integer num, Float f2) {
            return g(num.intValue(), f2.floatValue());
        }

        public final String g(int i2, float f2) {
            String str = String.format(c.this.getLocale(), "%.0f", Arrays.copyOf(new Object[]{Float.valueOf(f2)}, 1));
            i.b(str, "java.lang.String.format(locale, this, *args)");
            return str;
        }
    }

    /* JADX INFO: renamed from: com.github.anastr.speedviewlib.c$c, reason: collision with other inner class name */
    /* JADX INFO: compiled from: Speedometer.kt */
    static final class C0167c extends j implements p<Integer, Float, String> {
        C0167c() {
            super(2);
        }

        @Override // e.t.c.p
        public /* bridge */ /* synthetic */ String c(Integer num, Float f2) {
            return g(num.intValue(), f2.floatValue());
        }

        public final String g(int i2, float f2) {
            String str = String.format(c.this.getLocale(), "%.1f", Arrays.copyOf(new Object[]{Float.valueOf(f2)}, 1));
            i.b(str, "java.lang.String.format(locale, this, *args)");
            return str;
        }
    }

    public c(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0, 4, null);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(Context context, AttributeSet attributeSet, int i2) {
        super(context, attributeSet, i2);
        i.g(context, "context");
        this.S = new g(context);
        this.U = (int) 3154073378L;
        this.V = new Paint(1);
        this.W = new Paint(1);
        this.a0 = new Paint(1);
        this.b0 = new Path();
        this.e0 = p(9.0f);
        this.f0 = (int) 4294967295L;
        this.g0 = 135;
        this.h0 = 405;
        this.i0 = 135;
        this.j0 = new ArrayList<>();
        this.k0 = a.NORMAL;
        this.m0 = new ArrayList<>();
        this.n0 = true;
        this.p0 = (int) (getSpeedometerWidth() + p(3.0f));
        t();
        u(context, attributeSet);
        S();
    }

    private final void G() {
        int i2 = this.g0;
        if (!(i2 >= 0)) {
            throw new IllegalArgumentException("StartDegree can't be Negative".toString());
        }
        int i3 = this.h0;
        if (!(i3 >= 0)) {
            throw new IllegalArgumentException("EndDegree can't be Negative".toString());
        }
        if (!(i2 < i3)) {
            throw new IllegalArgumentException("EndDegree must be bigger than StartDegree !".toString());
        }
        if (!(i3 - i2 <= 360)) {
            throw new IllegalArgumentException("(EndDegree - StartDegree) must be smaller than 360 !".toString());
        }
        if (!(i2 >= this.k0.f())) {
            throw new IllegalArgumentException(("StartDegree must be bigger than " + this.k0.f() + " in " + this.k0 + " Mode !").toString());
        }
        if (this.h0 <= this.k0.d()) {
            return;
        }
        throw new IllegalArgumentException(("EndDegree must be smaller than " + this.k0.d() + " in " + this.k0 + " Mode !").toString());
    }

    private final void H() {
        for (Float f2 : this.m0) {
            if (!(f2.floatValue() >= 0.0f && f2.floatValue() <= 1.0f)) {
                throw new IllegalArgumentException("ticks must be between [0f, 1f] !!".toString());
            }
        }
    }

    private final void S() {
        this.V.setColor(this.f0);
    }

    private final void U() {
        setTranslatedDx(this.k0.i() ? ((-getSize()) * 0.5f) + this.l0 : 0.0f);
        setTranslatedDy(this.k0.g() ? ((-getSize()) * 0.5f) + this.l0 : 0.0f);
    }

    private final void t() {
        this.W.setStyle(Paint.Style.STROKE);
        this.a0.setStyle(Paint.Style.STROKE);
        setMarkColor((int) 4294967295L);
        setMarkWidth(p(3.0f));
        setMarkStyle(com.github.anastr.speedviewlib.e.b.BUTT);
        J();
    }

    private final void u(Context context, AttributeSet attributeSet) {
        if (attributeSet == null) {
            return;
        }
        TypedArray typedArrayObtainStyledAttributes = context.getTheme().obtainStyledAttributes(attributeSet, com.github.anastr.speedviewlib.b.L, 0, 0);
        int i2 = typedArrayObtainStyledAttributes.getInt(com.github.anastr.speedviewlib.b.Z, -1);
        if (i2 != -1 && i2 != 0) {
            setSpeedometerMode(a.values()[i2]);
        }
        int i3 = typedArrayObtainStyledAttributes.getInt(com.github.anastr.speedviewlib.b.P, -1);
        if (i3 != -1) {
            setIndicator(com.github.anastr.speedviewlib.e.c.c.b.values()[i3]);
        }
        setMarksNumber(typedArrayObtainStyledAttributes.getInt(com.github.anastr.speedviewlib.b.X, this.c0));
        setMarksPadding(typedArrayObtainStyledAttributes.getDimension(com.github.anastr.speedviewlib.b.Y, this.d0));
        setMarkHeight(typedArrayObtainStyledAttributes.getDimension(com.github.anastr.speedviewlib.b.U, this.e0));
        setMarkWidth(typedArrayObtainStyledAttributes.getDimension(com.github.anastr.speedviewlib.b.W, getMarkWidth()));
        setMarkColor(typedArrayObtainStyledAttributes.getColor(com.github.anastr.speedviewlib.b.T, getMarkColor()));
        int i4 = typedArrayObtainStyledAttributes.getInt(com.github.anastr.speedviewlib.b.V, -1);
        if (i4 != -1) {
            setMarkStyle(com.github.anastr.speedviewlib.e.b.values()[i4]);
        }
        setBackgroundCircleColor(typedArrayObtainStyledAttributes.getColor(com.github.anastr.speedviewlib.b.M, this.f0));
        this.g0 = typedArrayObtainStyledAttributes.getInt(com.github.anastr.speedviewlib.b.a0, this.g0);
        this.h0 = typedArrayObtainStyledAttributes.getInt(com.github.anastr.speedviewlib.b.O, this.h0);
        com.github.anastr.speedviewlib.e.c.c<?> cVar = this.S;
        cVar.o(typedArrayObtainStyledAttributes.getDimension(com.github.anastr.speedviewlib.b.S, cVar.l()));
        this.l0 = (int) typedArrayObtainStyledAttributes.getDimension(com.github.anastr.speedviewlib.b.N, this.l0);
        setTickNumber(typedArrayObtainStyledAttributes.getInteger(com.github.anastr.speedviewlib.b.b0, this.m0.size()));
        this.n0 = typedArrayObtainStyledAttributes.getBoolean(com.github.anastr.speedviewlib.b.d0, this.n0);
        setTickPadding((int) typedArrayObtainStyledAttributes.getDimension(com.github.anastr.speedviewlib.b.c0, this.p0));
        com.github.anastr.speedviewlib.e.c.c<?> cVar2 = this.S;
        cVar2.m(typedArrayObtainStyledAttributes.getColor(com.github.anastr.speedviewlib.b.Q, cVar2.f()));
        this.T = typedArrayObtainStyledAttributes.getBoolean(com.github.anastr.speedviewlib.b.f0, this.T);
        this.U = typedArrayObtainStyledAttributes.getColor(com.github.anastr.speedviewlib.b.R, this.U);
        int i5 = typedArrayObtainStyledAttributes.getInt(com.github.anastr.speedviewlib.b.e0, -1);
        if (i5 == 0) {
            setOnPrintTickLabel(new b());
        } else if (i5 == 1) {
            setOnPrintTickLabel(new C0167c());
        }
        this.i0 = this.g0;
        typedArrayObtainStyledAttributes.recycle();
        G();
    }

    protected Canvas I() {
        if (getSize() == 0) {
            return new Canvas();
        }
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(getSize(), getSize(), Bitmap.Config.ARGB_8888);
        i.b(bitmapCreateBitmap, "Bitmap.createBitmap(size… Bitmap.Config.ARGB_8888)");
        setBackgroundBitmap(bitmapCreateBitmap);
        Canvas canvas = new Canvas(getBackgroundBitmap());
        canvas.drawCircle(getSize() * 0.5f, getSize() * 0.5f, (getSize() * 0.5f) - getPadding(), this.V);
        canvas.clipRect(0, 0, getSize(), getSize());
        return canvas;
    }

    protected abstract void J();

    protected final void K(Canvas canvas) {
        Paint.Align align;
        CharSequence charSequenceC;
        Paint.Align align2;
        CharSequence charSequenceC2;
        i.g(canvas, "c");
        TextPaint textPaint = getTextPaint();
        int i2 = this.g0;
        if (i2 % 360 <= 90) {
            align = Paint.Align.RIGHT;
        } else if (i2 % 360 <= 180) {
            align = Paint.Align.LEFT;
        } else {
            align = i2 % 360 <= 270 ? Paint.Align.CENTER : Paint.Align.RIGHT;
        }
        textPaint.setTextAlign(align);
        p<? super Integer, ? super Float, ? extends CharSequence> pVar = this.q0;
        if (pVar != null) {
            if (pVar == null) {
                i.n();
            }
            charSequenceC = pVar.c(0, Float.valueOf(getMinSpeed()));
        } else {
            charSequenceC = null;
        }
        if (charSequenceC == null) {
            charSequenceC = String.format(getLocale(), "%.0f", Arrays.copyOf(new Object[]{Float.valueOf(getMinSpeed())}, 1));
            i.b(charSequenceC, "java.lang.String.format(locale, this, *args)");
        }
        canvas.save();
        canvas.rotate(this.g0 + 90.0f, getSize() * 0.5f, getSize() * 0.5f);
        canvas.rotate(-(this.g0 + 90.0f), ((getSizePa() * 0.5f) - getTextPaint().getTextSize()) + getPadding(), getTextPaint().getTextSize() + getPadding());
        canvas.drawText(charSequenceC.toString(), ((getSizePa() * 0.5f) - getTextPaint().getTextSize()) + getPadding(), getTextPaint().getTextSize() + getPadding(), getTextPaint());
        canvas.restore();
        TextPaint textPaint2 = getTextPaint();
        int i3 = this.h0;
        if (i3 % 360 <= 90) {
            align2 = Paint.Align.RIGHT;
        } else if (i3 % 360 <= 180) {
            align2 = Paint.Align.LEFT;
        } else {
            align2 = i3 % 360 <= 270 ? Paint.Align.CENTER : Paint.Align.RIGHT;
        }
        textPaint2.setTextAlign(align2);
        p<? super Integer, ? super Float, ? extends CharSequence> pVar2 = this.q0;
        if (pVar2 != null) {
            if (pVar2 == null) {
                i.n();
            }
            charSequenceC2 = pVar2.c(1, Float.valueOf(getMaxSpeed()));
        } else {
            charSequenceC2 = null;
        }
        if (charSequenceC2 == null) {
            charSequenceC2 = String.format(getLocale(), "%.0f", Arrays.copyOf(new Object[]{Float.valueOf(getMaxSpeed())}, 1));
            i.b(charSequenceC2, "java.lang.String.format(locale, this, *args)");
        }
        canvas.save();
        canvas.rotate(this.h0 + 90.0f, getSize() * 0.5f, getSize() * 0.5f);
        canvas.rotate(-(this.h0 + 90.0f), (getSizePa() * 0.5f) + getTextPaint().getTextSize() + getPadding(), getTextPaint().getTextSize() + getPadding());
        canvas.drawText(charSequenceC2.toString(), (getSizePa() * 0.5f) + getTextPaint().getTextSize() + getPadding(), getTextPaint().getTextSize() + getPadding(), getTextPaint());
        canvas.restore();
    }

    protected final void L(Canvas canvas) {
        i.g(canvas, "canvas");
        if (this.T) {
            M(canvas);
        }
        this.S.b(canvas, this.i0);
    }

    protected final void M(Canvas canvas) {
        i.g(canvas, "canvas");
        float fAbs = Math.abs(getPercentSpeed() - this.r0) * 30.0f;
        this.r0 = getPercentSpeed();
        float f2 = fAbs > 30.0f ? 30.0f : fAbs;
        this.W.setShader(new SweepGradient(getSize() * 0.5f, getSize() * 0.5f, new int[]{this.U, 16777215}, new float[]{0.0f, f2 / 360.0f}));
        this.W.setStrokeWidth(this.S.h() - this.S.j());
        float fJ = this.S.j() + (this.W.getStrokeWidth() * 0.5f);
        RectF rectF = new RectF(fJ, fJ, getSize() - fJ, getSize() - fJ);
        canvas.save();
        canvas.rotate(this.i0, getSize() * 0.5f, getSize() * 0.5f);
        if (w()) {
            canvas.scale(1.0f, -1.0f, getSize() * 0.5f, getSize() * 0.5f);
        }
        canvas.drawArc(rectF, 0.0f, f2, false, this.W);
        canvas.restore();
    }

    protected final void N(Canvas canvas) {
        i.g(canvas, "canvas");
        this.b0.reset();
        this.b0.moveTo(getSize() * 0.5f, this.d0 + getPadding());
        this.b0.lineTo(getSize() * 0.5f, this.d0 + this.e0 + getPadding());
        canvas.save();
        canvas.rotate(getStartDegree() + 90.0f, getSize() * 0.5f, getSize() * 0.5f);
        float endDegree = getEndDegree() - getStartDegree();
        int i2 = this.c0;
        float f2 = endDegree / (i2 + 1.0f);
        int i3 = 1;
        if (1 <= i2) {
            while (true) {
                canvas.rotate(f2, getSize() * 0.5f, getSize() * 0.5f);
                canvas.drawPath(this.b0, this.a0);
                if (i3 == i2) {
                    break;
                } else {
                    i3++;
                }
            }
        }
        canvas.restore();
    }

    protected final void O(Canvas canvas) {
        float fJ;
        i.g(canvas, "canvas");
        for (com.github.anastr.speedviewlib.e.d.a<?> aVar : this.j0) {
            if (aVar.c() == com.github.anastr.speedviewlib.e.d.a.c.CenterSpeedometer) {
                aVar.a(canvas, getWidth() * 0.5f, getHeight() * 0.5f);
            } else {
                switch (d.f6364c[aVar.c().ordinal()]) {
                    case 1:
                        fJ = this.S.j();
                        break;
                    case 2:
                        fJ = (this.S.j() + this.S.c()) * 0.5f;
                        break;
                    case 3:
                        fJ = this.S.c();
                        break;
                    case 4:
                        fJ = getPadding();
                        break;
                    case 5:
                        fJ = (getHeightPa() * 0.25f) + getPadding();
                        break;
                    case 6:
                        fJ = getViewCenterY();
                        break;
                    default:
                        throw new h();
                }
                canvas.save();
                canvas.rotate(this.i0 + 90.0f, getWidth() * 0.5f, getHeight() * 0.5f);
                canvas.rotate(-(this.i0 + 90.0f), getWidth() * 0.5f, fJ);
                aVar.a(canvas, getWidth() * 0.5f, fJ);
                canvas.restore();
            }
        }
    }

    protected final void P(Canvas canvas) {
        i.g(canvas, "c");
        if (this.m0.size() == 0) {
            return;
        }
        getTextPaint().setTextAlign(Paint.Align.LEFT);
        int i2 = this.h0 - this.g0;
        int i3 = 0;
        for (Object obj : this.m0) {
            int i4 = i3 + 1;
            if (i3 < 0) {
                e.p.j.h();
            }
            float fFloatValue = this.g0 + (i2 * ((Number) obj).floatValue());
            canvas.save();
            float f2 = 90.0f + fFloatValue;
            canvas.rotate(f2, getSize() * 0.5f, getSize() * 0.5f);
            if (!this.n0) {
                canvas.rotate(-f2, getSize() * 0.5f, this.o0 + getTextPaint().getTextSize() + getPadding() + this.p0);
            }
            CharSequence charSequenceC = null;
            p<? super Integer, ? super Float, ? extends CharSequence> pVar = this.q0;
            if (pVar != null) {
                if (pVar == null) {
                    i.n();
                }
                charSequenceC = pVar.c(Integer.valueOf(i3), Float.valueOf(R(fFloatValue)));
            }
            if (charSequenceC == null) {
                charSequenceC = String.format(getLocale(), "%.0f", Arrays.copyOf(new Object[]{Float.valueOf(R(fFloatValue))}, 1));
                i.b(charSequenceC, "java.lang.String.format(locale, this, *args)");
            }
            canvas.translate(0.0f, this.o0 + getPadding() + this.p0);
            new StaticLayout(charSequenceC, getTextPaint(), getSize(), Layout.Alignment.ALIGN_CENTER, 1.0f, 0.0f, false).draw(canvas);
            canvas.restore();
            i3 = i4;
        }
    }

    protected final float Q(float f2) {
        return (((f2 - getMinSpeed()) * (this.h0 - this.g0)) / (getMaxSpeed() - getMinSpeed())) + this.g0;
    }

    protected final float R(float f2) {
        return (((f2 - this.g0) * (getMaxSpeed() - getMinSpeed())) / (this.h0 - this.g0)) + getMinSpeed();
    }

    public final void T(int i2, int i3) {
        this.g0 = i2;
        this.h0 = i3;
        G();
        g();
        this.i0 = Q(getSpeed());
        if (isAttachedToWindow()) {
            v();
            C();
        }
    }

    public final int getBackgroundCircleColor() {
        return this.f0;
    }

    protected final float getDegree() {
        return this.i0;
    }

    protected final int getEndDegree() {
        return this.h0;
    }

    public final com.github.anastr.speedviewlib.e.c.c<?> getIndicator() {
        return this.S;
    }

    public final int getIndicatorLightColor() {
        return this.U;
    }

    protected final float getInitTickPadding() {
        return this.o0;
    }

    public final int getMarkColor() {
        return this.a0.getColor();
    }

    public final float getMarkHeight() {
        return this.e0;
    }

    protected final Paint getMarkPaint() {
        return this.a0;
    }

    public final com.github.anastr.speedviewlib.e.b getMarkStyle() {
        return this.a0.getStrokeCap() == Paint.Cap.ROUND ? com.github.anastr.speedviewlib.e.b.ROUND : com.github.anastr.speedviewlib.e.b.BUTT;
    }

    public final float getMarkWidth() {
        return this.a0.getStrokeWidth();
    }

    public final int getMarksNumber() {
        return this.c0;
    }

    public final float getMarksPadding() {
        return this.d0;
    }

    public final p<Integer, Float, CharSequence> getOnPrintTickLabel() {
        return this.q0;
    }

    public final int getSize() {
        a aVar = this.k0;
        if (aVar == a.NORMAL) {
            return getWidth();
        }
        return aVar.h() ? Math.max(getWidth(), getHeight()) : (Math.max(getWidth(), getHeight()) * 2) - (this.l0 * 2);
    }

    public final int getSizePa() {
        return getSize() - (getPadding() * 2);
    }

    public final a getSpeedometerMode() {
        return this.k0;
    }

    @Override // com.github.anastr.speedviewlib.a
    public float getSpeedometerWidth() {
        return super.getSpeedometerWidth();
    }

    protected final int getStartDegree() {
        return this.g0;
    }

    public final int getTickNumber() {
        return this.m0.size();
    }

    public final int getTickPadding() {
        return this.p0;
    }

    public final ArrayList<Float> getTicks() {
        return this.m0;
    }

    protected final float getViewBottom() {
        return getViewCenterY() + (getHeight() * 0.5f);
    }

    protected final float getViewCenterX() {
        switch (d.f6362a[this.k0.ordinal()]) {
            case 1:
            case 2:
            case 3:
                return (getSize() * 0.5f) - (getWidth() * 0.5f);
            case 4:
            case 5:
            case 6:
                return (getSize() * 0.5f) + (getWidth() * 0.5f);
            default:
                return getSize() * 0.5f;
        }
    }

    protected final float getViewCenterY() {
        switch (d.f6363b[this.k0.ordinal()]) {
            case 1:
            case 2:
            case 3:
                return (getSize() * 0.5f) - (getHeight() * 0.5f);
            case 4:
            case 5:
            case 6:
                return (getSize() * 0.5f) + (getHeight() * 0.5f);
            default:
                return getSize() * 0.5f;
        }
    }

    protected final float getViewLeft() {
        return getViewCenterX() - (getWidth() * 0.5f);
    }

    protected final float getViewRight() {
        return getViewCenterX() + (getWidth() * 0.5f);
    }

    protected final float getViewTop() {
        return getViewCenterY() - (getHeight() * 0.5f);
    }

    @Override // com.github.anastr.speedviewlib.a, android.view.View
    protected void onDraw(Canvas canvas) {
        i.g(canvas, "canvas");
        super.onDraw(canvas);
        this.i0 = Q(getCurrentSpeed());
    }

    @Override // android.view.View
    protected void onMeasure(int i2, int i3) {
        int iP = (int) p(250.0f);
        int mode = View.MeasureSpec.getMode(i2);
        int mode2 = View.MeasureSpec.getMode(i3);
        int size = View.MeasureSpec.getSize(i2);
        int size2 = View.MeasureSpec.getSize(i3);
        if (mode == 1073741824 && mode2 == 1073741824) {
            size = Math.min(size, size2);
        } else if (mode != 1073741824) {
            if (mode2 == 1073741824) {
                size = size2;
            } else if ((mode == 0 && mode2 == 0) || (mode == Integer.MIN_VALUE && mode2 == Integer.MIN_VALUE)) {
                size = Math.min(iP, Math.min(size, size2));
            } else {
                size = mode == Integer.MIN_VALUE ? Math.min(iP, size) : Math.min(iP, size2);
            }
        }
        int iMax = Math.max(size, Math.max(getSuggestedMinimumWidth(), getSuggestedMinimumHeight()));
        int iC = iMax / this.k0.c();
        int iA = iMax / this.k0.a();
        if (this.k0.h()) {
            if (this.k0.c() == 2) {
                iC += this.l0;
            } else {
                iA += this.l0;
            }
        }
        setMeasuredDimension(iC, iA);
    }

    @Override // com.github.anastr.speedviewlib.a, android.view.View
    protected void onSizeChanged(int i2, int i3, int i4, int i5) {
        super.onSizeChanged(i2, i3, i4, i5);
        this.S.p();
        U();
    }

    public final void setBackgroundCircleColor(int i2) {
        this.f0 = i2;
        this.V.setColor(i2);
        v();
    }

    public final void setEndDegree(int i2) {
        T(this.g0, i2);
    }

    public final void setIndicator(com.github.anastr.speedviewlib.e.c.c<?> cVar) {
        i.g(cVar, "indicator");
        this.S.deleteObservers();
        cVar.n(this);
        this.S = cVar;
        if (isAttachedToWindow()) {
            this.S.n(this);
            invalidate();
        }
    }

    public final void setIndicatorLightColor(int i2) {
        this.U = i2;
    }

    protected final void setInitTickPadding(float f2) {
        this.o0 = f2;
    }

    public final void setMarkColor(int i2) {
        this.a0.setColor(i2);
    }

    public final void setMarkHeight(float f2) {
        this.e0 = f2;
        v();
    }

    public final void setMarkStyle(com.github.anastr.speedviewlib.e.b bVar) {
        i.g(bVar, "markStyle");
        if (bVar == com.github.anastr.speedviewlib.e.b.ROUND) {
            this.a0.setStrokeCap(Paint.Cap.ROUND);
        } else {
            this.a0.setStrokeCap(Paint.Cap.BUTT);
        }
        v();
    }

    public final void setMarkWidth(float f2) {
        this.a0.setStrokeWidth(f2);
        v();
    }

    public final void setMarksNumber(int i2) {
        this.c0 = i2;
        v();
    }

    public final void setMarksPadding(float f2) {
        this.d0 = f2;
        v();
    }

    public final void setOnPrintTickLabel(p<? super Integer, ? super Float, ? extends CharSequence> pVar) {
        this.q0 = pVar;
        v();
    }

    public final void setSpeedometerMode(a aVar) {
        i.g(aVar, "speedometerMode");
        this.k0 = aVar;
        if (aVar != a.NORMAL) {
            this.g0 = aVar.f();
            this.h0 = aVar.d();
        }
        U();
        g();
        this.i0 = Q(getSpeed());
        this.S.p();
        if (isAttachedToWindow()) {
            requestLayout();
            v();
            C();
        }
    }

    @Override // com.github.anastr.speedviewlib.a
    public void setSpeedometerWidth(float f2) {
        super.setSpeedometerWidth(f2);
        if (isAttachedToWindow()) {
            this.S.p();
        }
    }

    public final void setStartDegree(int i2) {
        T(i2, this.h0);
    }

    public final void setTickNumber(int i2) {
        if (!(i2 >= 0)) {
            throw new IllegalArgumentException("tickNumber mustn't be negative".toString());
        }
        ArrayList<Float> arrayList = new ArrayList<>();
        float f2 = i2 == 1 ? 0.0f : 1.0f / (i2 - 1);
        for (int i3 = 0; i3 < i2; i3++) {
            arrayList.add(Float.valueOf(i3 * f2));
        }
        setTicks(arrayList);
    }

    public final void setTickPadding(int i2) {
        this.p0 = i2;
        v();
    }

    public final void setTickRotation(boolean z) {
        this.n0 = z;
        v();
    }

    public final void setTicks(ArrayList<Float> arrayList) {
        i.g(arrayList, "ticks");
        this.m0.clear();
        this.m0.addAll(arrayList);
        H();
        v();
    }

    public final void setWithIndicatorLight(boolean z) {
        this.T = z;
    }

    public void setIndicator(com.github.anastr.speedviewlib.e.c.c.b bVar) {
        i.g(bVar, "indicator");
        com.github.anastr.speedviewlib.e.c.c.a aVar = com.github.anastr.speedviewlib.e.c.c.f6378a;
        Context context = getContext();
        i.b(context, "context");
        setIndicator(aVar.a(context, this, bVar));
    }

    public /* synthetic */ c(Context context, AttributeSet attributeSet, int i2, int i3, e.t.d.g gVar) {
        this(context, (i3 & 2) != 0 ? null : attributeSet, (i3 & 4) != 0 ? 0 : i2);
    }
}
