package com.google.android.material.chip;

import android.R;
import android.annotation.TargetApi;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.graphics.drawable.ShapeDrawable;
import android.graphics.drawable.shapes.OvalShape;
import android.text.TextUtils;
import android.util.AttributeSet;
import androidx.core.graphics.drawable.b;
import c.b.a.b.c0.g;
import c.b.a.b.l;
import c.b.a.b.m.h;
import c.b.a.b.z.c;
import c.b.a.b.z.d;
import com.google.android.material.internal.n;
import com.google.android.material.internal.p;
import com.google.android.material.internal.r;
import java.lang.ref.WeakReference;
import java.util.Arrays;

/* JADX INFO: compiled from: ChipDrawable.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends g implements b, Drawable.Callback, n.b {
    private PorterDuffColorFilter A0;
    private ColorStateList B;
    private ColorStateList B0;
    private ColorStateList C;
    private PorterDuff.Mode C0;
    private float D;
    private int[] D0;
    private float E;
    private boolean E0;
    private ColorStateList F;
    private ColorStateList F0;
    private float G;
    private WeakReference<InterfaceC0172a> G0;
    private ColorStateList H;
    private TextUtils.TruncateAt H0;
    private CharSequence I;
    private boolean I0;
    private boolean J;
    private int J0;
    private Drawable K;
    private boolean K0;
    private ColorStateList L;
    private float M;
    private boolean N;
    private boolean O;
    private Drawable P;
    private Drawable Q;
    private ColorStateList R;
    private float S;
    private CharSequence T;
    private boolean U;
    private boolean V;
    private Drawable W;
    private ColorStateList X;
    private h Y;
    private h Z;
    private float a0;
    private float b0;
    private float c0;
    private float d0;
    private float e0;
    private float f0;
    private float g0;
    private float h0;
    private final Context i0;
    private final Paint j0;
    private final Paint k0;
    private final Paint.FontMetrics l0;
    private final RectF m0;
    private final PointF n0;
    private final Path o0;
    private final n p0;
    private int q0;
    private int r0;
    private int s0;
    private int t0;
    private int u0;
    private int v0;
    private boolean w0;
    private int x0;
    private int y0;
    private ColorFilter z0;
    private static final int[] z = {R.attr.state_enabled};
    private static final ShapeDrawable A = new ShapeDrawable(new OvalShape());

    /* JADX INFO: renamed from: com.google.android.material.chip.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: ChipDrawable.java */
    public interface InterfaceC0172a {
        void a();
    }

    private a(Context context, AttributeSet attributeSet, int i2, int i3) {
        super(context, attributeSet, i2, i3);
        this.E = -1.0f;
        this.j0 = new Paint(1);
        this.l0 = new Paint.FontMetrics();
        this.m0 = new RectF();
        this.n0 = new PointF();
        this.o0 = new Path();
        this.y0 = 255;
        this.C0 = PorterDuff.Mode.SRC_IN;
        this.G0 = new WeakReference<>(null);
        M(context);
        this.i0 = context;
        n nVar = new n(this);
        this.p0 = nVar;
        this.I = "";
        nVar.e().density = context.getResources().getDisplayMetrics().density;
        this.k0 = null;
        int[] iArr = z;
        setState(iArr);
        l2(iArr);
        this.I0 = true;
        if (c.b.a.b.a0.b.f3908a) {
            A.setTint(-1);
        }
    }

    private void A0(Canvas canvas, Rect rect) {
        if (this.K0) {
            return;
        }
        this.j0.setColor(this.q0);
        this.j0.setStyle(Paint.Style.FILL);
        this.m0.set(rect);
        canvas.drawRoundRect(this.m0, I0(), I0(), this.j0);
    }

    private void B0(Canvas canvas, Rect rect) {
        if (O2()) {
            o0(rect, this.m0);
            RectF rectF = this.m0;
            float f2 = rectF.left;
            float f3 = rectF.top;
            canvas.translate(f2, f3);
            this.P.setBounds(0, 0, (int) this.m0.width(), (int) this.m0.height());
            if (c.b.a.b.a0.b.f3908a) {
                this.Q.setBounds(this.P.getBounds());
                this.Q.jumpToCurrentState();
                this.Q.draw(canvas);
            } else {
                this.P.draw(canvas);
            }
            canvas.translate(-f2, -f3);
        }
    }

    private void C0(Canvas canvas, Rect rect) {
        this.j0.setColor(this.u0);
        this.j0.setStyle(Paint.Style.FILL);
        this.m0.set(rect);
        if (!this.K0) {
            canvas.drawRoundRect(this.m0, I0(), I0(), this.j0);
        } else {
            h(new RectF(rect), this.o0);
            super.p(canvas, this.j0, this.o0, u());
        }
    }

    private void D0(Canvas canvas, Rect rect) {
        Paint paint = this.k0;
        if (paint != null) {
            paint.setColor(b.g.e.a.f(-16777216, 127));
            canvas.drawRect(rect, this.k0);
            if (N2() || M2()) {
                l0(rect, this.m0);
                canvas.drawRect(this.m0, this.k0);
            }
            if (this.I != null) {
                canvas.drawLine(rect.left, rect.exactCenterY(), rect.right, rect.exactCenterY(), this.k0);
            }
            if (O2()) {
                o0(rect, this.m0);
                canvas.drawRect(this.m0, this.k0);
            }
            this.k0.setColor(b.g.e.a.f(-65536, 127));
            n0(rect, this.m0);
            canvas.drawRect(this.m0, this.k0);
            this.k0.setColor(b.g.e.a.f(-16711936, 127));
            p0(rect, this.m0);
            canvas.drawRect(this.m0, this.k0);
        }
    }

    private void E0(Canvas canvas, Rect rect) {
        if (this.I != null) {
            Paint.Align alignT0 = t0(rect, this.n0);
            r0(rect, this.m0);
            if (this.p0.d() != null) {
                this.p0.e().drawableState = getState();
                this.p0.j(this.i0);
            }
            this.p0.e().setTextAlign(alignT0);
            int iSave = 0;
            boolean z2 = Math.round(this.p0.f(h1().toString())) > Math.round(this.m0.width());
            if (z2) {
                iSave = canvas.save();
                canvas.clipRect(this.m0);
            }
            CharSequence charSequenceEllipsize = this.I;
            if (z2 && this.H0 != null) {
                charSequenceEllipsize = TextUtils.ellipsize(charSequenceEllipsize, this.p0.e(), this.m0.width(), this.H0);
            }
            CharSequence charSequence = charSequenceEllipsize;
            int length = charSequence.length();
            PointF pointF = this.n0;
            canvas.drawText(charSequence, 0, length, pointF.x, pointF.y, this.p0.e());
            if (z2) {
                canvas.restoreToCount(iSave);
            }
        }
    }

    private boolean M2() {
        return this.V && this.W != null && this.w0;
    }

    private boolean N2() {
        return this.J && this.K != null;
    }

    private boolean O2() {
        return this.O && this.P != null;
    }

    private void P2(Drawable drawable) {
        if (drawable != null) {
            drawable.setCallback(null);
        }
    }

    private void Q2() {
        this.F0 = this.E0 ? c.b.a.b.a0.b.d(this.H) : null;
    }

    @TargetApi(21)
    private void R2() {
        this.Q = new RippleDrawable(c.b.a.b.a0.b.d(f1()), this.P, A);
    }

    private float Z0() {
        Drawable drawable = this.w0 ? this.W : this.K;
        float fCeil = this.M;
        if (fCeil <= 0.0f && drawable != null) {
            fCeil = (float) Math.ceil(r.b(this.i0, 24));
            if (drawable.getIntrinsicHeight() <= fCeil) {
                return drawable.getIntrinsicHeight();
            }
        }
        return fCeil;
    }

    private float a1() {
        Drawable drawable = this.w0 ? this.W : this.K;
        float f2 = this.M;
        return (f2 > 0.0f || drawable == null) ? f2 : drawable.getIntrinsicWidth();
    }

    private void b2(ColorStateList colorStateList) {
        if (this.B != colorStateList) {
            this.B = colorStateList;
            onStateChange(getState());
        }
    }

    private void k0(Drawable drawable) {
        if (drawable == null) {
            return;
        }
        drawable.setCallback(this);
        androidx.core.graphics.drawable.a.m(drawable, androidx.core.graphics.drawable.a.f(this));
        drawable.setLevel(getLevel());
        drawable.setVisible(isVisible(), false);
        if (drawable == this.P) {
            if (drawable.isStateful()) {
                drawable.setState(W0());
            }
            androidx.core.graphics.drawable.a.o(drawable, this.R);
            return;
        }
        if (drawable.isStateful()) {
            drawable.setState(getState());
        }
        Drawable drawable2 = this.K;
        if (drawable == drawable2 && this.N) {
            androidx.core.graphics.drawable.a.o(drawable2, this.L);
        }
    }

    private void l0(Rect rect, RectF rectF) {
        rectF.setEmpty();
        if (N2() || M2()) {
            float f2 = this.a0 + this.b0;
            float fA1 = a1();
            if (androidx.core.graphics.drawable.a.f(this) == 0) {
                float f3 = rect.left + f2;
                rectF.left = f3;
                rectF.right = f3 + fA1;
            } else {
                float f4 = rect.right - f2;
                rectF.right = f4;
                rectF.left = f4 - fA1;
            }
            float fZ0 = Z0();
            float fExactCenterY = rect.exactCenterY() - (fZ0 / 2.0f);
            rectF.top = fExactCenterY;
            rectF.bottom = fExactCenterY + fZ0;
        }
    }

    private ColorFilter l1() {
        ColorFilter colorFilter = this.z0;
        return colorFilter != null ? colorFilter : this.A0;
    }

    private void n0(Rect rect, RectF rectF) {
        rectF.set(rect);
        if (O2()) {
            float f2 = this.h0 + this.g0 + this.S + this.f0 + this.e0;
            if (androidx.core.graphics.drawable.a.f(this) == 0) {
                rectF.right = rect.right - f2;
            } else {
                rectF.left = rect.left + f2;
            }
        }
    }

    private static boolean n1(int[] iArr, int i2) {
        if (iArr == null) {
            return false;
        }
        for (int i3 : iArr) {
            if (i3 == i2) {
                return true;
            }
        }
        return false;
    }

    private void o0(Rect rect, RectF rectF) {
        rectF.setEmpty();
        if (O2()) {
            float f2 = this.h0 + this.g0;
            if (androidx.core.graphics.drawable.a.f(this) == 0) {
                float f3 = rect.right - f2;
                rectF.right = f3;
                rectF.left = f3 - this.S;
            } else {
                float f4 = rect.left + f2;
                rectF.left = f4;
                rectF.right = f4 + this.S;
            }
            float fExactCenterY = rect.exactCenterY();
            float f5 = this.S;
            float f6 = fExactCenterY - (f5 / 2.0f);
            rectF.top = f6;
            rectF.bottom = f6 + f5;
        }
    }

    private void p0(Rect rect, RectF rectF) {
        rectF.setEmpty();
        if (O2()) {
            float f2 = this.h0 + this.g0 + this.S + this.f0 + this.e0;
            if (androidx.core.graphics.drawable.a.f(this) == 0) {
                float f3 = rect.right;
                rectF.right = f3;
                rectF.left = f3 - f2;
            } else {
                int i2 = rect.left;
                rectF.left = i2;
                rectF.right = i2 + f2;
            }
            rectF.top = rect.top;
            rectF.bottom = rect.bottom;
        }
    }

    private void r0(Rect rect, RectF rectF) {
        rectF.setEmpty();
        if (this.I != null) {
            float fM0 = this.a0 + m0() + this.d0;
            float fQ0 = this.h0 + q0() + this.e0;
            if (androidx.core.graphics.drawable.a.f(this) == 0) {
                rectF.left = rect.left + fM0;
                rectF.right = rect.right - fQ0;
            } else {
                rectF.left = rect.left + fQ0;
                rectF.right = rect.right - fM0;
            }
            rectF.top = rect.top;
            rectF.bottom = rect.bottom;
        }
    }

    private static boolean r1(ColorStateList colorStateList) {
        return colorStateList != null && colorStateList.isStateful();
    }

    private float s0() {
        this.p0.e().getFontMetrics(this.l0);
        Paint.FontMetrics fontMetrics = this.l0;
        return (fontMetrics.descent + fontMetrics.ascent) / 2.0f;
    }

    private static boolean s1(Drawable drawable) {
        return drawable != null && drawable.isStateful();
    }

    private static boolean t1(d dVar) {
        ColorStateList colorStateList;
        return (dVar == null || (colorStateList = dVar.f4170a) == null || !colorStateList.isStateful()) ? false : true;
    }

    private boolean u0() {
        return this.V && this.W != null && this.U;
    }

    private void u1(AttributeSet attributeSet, int i2, int i3) {
        TypedArray typedArrayH = p.h(this.i0, attributeSet, l.h0, i2, i3, new int[0]);
        this.K0 = typedArrayH.hasValue(l.T0);
        b2(c.a(this.i0, typedArrayH, l.G0));
        F1(c.a(this.i0, typedArrayH, l.t0));
        T1(typedArrayH.getDimension(l.B0, 0.0f));
        int i4 = l.u0;
        if (typedArrayH.hasValue(i4)) {
            H1(typedArrayH.getDimension(i4, 0.0f));
        }
        X1(c.a(this.i0, typedArrayH, l.E0));
        Z1(typedArrayH.getDimension(l.F0, 0.0f));
        y2(c.a(this.i0, typedArrayH, l.S0));
        D2(typedArrayH.getText(l.n0));
        d dVarF = c.f(this.i0, typedArrayH, l.i0);
        dVarF.n = typedArrayH.getDimension(l.j0, dVarF.n);
        E2(dVarF);
        int i5 = typedArrayH.getInt(l.l0, 0);
        if (i5 == 1) {
            q2(TextUtils.TruncateAt.START);
        } else if (i5 == 2) {
            q2(TextUtils.TruncateAt.MIDDLE);
        } else if (i5 == 3) {
            q2(TextUtils.TruncateAt.END);
        }
        S1(typedArrayH.getBoolean(l.A0, false));
        if (attributeSet != null && attributeSet.getAttributeValue("http://schemas.android.com/apk/res-auto", "chipIconEnabled") != null && attributeSet.getAttributeValue("http://schemas.android.com/apk/res-auto", "chipIconVisible") == null) {
            S1(typedArrayH.getBoolean(l.x0, false));
        }
        L1(c.d(this.i0, typedArrayH, l.w0));
        int i6 = l.z0;
        if (typedArrayH.hasValue(i6)) {
            P1(c.a(this.i0, typedArrayH, i6));
        }
        N1(typedArrayH.getDimension(l.y0, -1.0f));
        o2(typedArrayH.getBoolean(l.N0, false));
        if (attributeSet != null && attributeSet.getAttributeValue("http://schemas.android.com/apk/res-auto", "closeIconEnabled") != null && attributeSet.getAttributeValue("http://schemas.android.com/apk/res-auto", "closeIconVisible") == null) {
            o2(typedArrayH.getBoolean(l.I0, false));
        }
        c2(c.d(this.i0, typedArrayH, l.H0));
        m2(c.a(this.i0, typedArrayH, l.M0));
        h2(typedArrayH.getDimension(l.K0, 0.0f));
        x1(typedArrayH.getBoolean(l.o0, false));
        E1(typedArrayH.getBoolean(l.s0, false));
        if (attributeSet != null && attributeSet.getAttributeValue("http://schemas.android.com/apk/res-auto", "checkedIconEnabled") != null && attributeSet.getAttributeValue("http://schemas.android.com/apk/res-auto", "checkedIconVisible") == null) {
            E1(typedArrayH.getBoolean(l.q0, false));
        }
        z1(c.d(this.i0, typedArrayH, l.p0));
        int i7 = l.r0;
        if (typedArrayH.hasValue(i7)) {
            B1(c.a(this.i0, typedArrayH, i7));
        }
        B2(h.b(this.i0, typedArrayH, l.U0));
        r2(h.b(this.i0, typedArrayH, l.P0));
        V1(typedArrayH.getDimension(l.D0, 0.0f));
        v2(typedArrayH.getDimension(l.R0, 0.0f));
        t2(typedArrayH.getDimension(l.Q0, 0.0f));
        I2(typedArrayH.getDimension(l.W0, 0.0f));
        G2(typedArrayH.getDimension(l.V0, 0.0f));
        j2(typedArrayH.getDimension(l.L0, 0.0f));
        e2(typedArrayH.getDimension(l.J0, 0.0f));
        J1(typedArrayH.getDimension(l.v0, 0.0f));
        x2(typedArrayH.getDimensionPixelSize(l.m0, Integer.MAX_VALUE));
        typedArrayH.recycle();
    }

    public static a v0(Context context, AttributeSet attributeSet, int i2, int i3) {
        a aVar = new a(context, attributeSet, i2, i3);
        aVar.u1(attributeSet, i2, i3);
        return aVar;
    }

    private void w0(Canvas canvas, Rect rect) {
        if (M2()) {
            l0(rect, this.m0);
            RectF rectF = this.m0;
            float f2 = rectF.left;
            float f3 = rectF.top;
            canvas.translate(f2, f3);
            this.W.setBounds(0, 0, (int) this.m0.width(), (int) this.m0.height());
            this.W.draw(canvas);
            canvas.translate(-f2, -f3);
        }
    }

    private boolean w1(int[] iArr, int[] iArr2) {
        boolean z2;
        boolean zOnStateChange = super.onStateChange(iArr);
        ColorStateList colorStateList = this.B;
        int iL = l(colorStateList != null ? colorStateList.getColorForState(iArr, this.q0) : 0);
        boolean state = true;
        if (this.q0 != iL) {
            this.q0 = iL;
            zOnStateChange = true;
        }
        ColorStateList colorStateList2 = this.C;
        int iL2 = l(colorStateList2 != null ? colorStateList2.getColorForState(iArr, this.r0) : 0);
        if (this.r0 != iL2) {
            this.r0 = iL2;
            zOnStateChange = true;
        }
        int iE = c.b.a.b.s.a.e(iL, iL2);
        if ((this.s0 != iE) | (x() == null)) {
            this.s0 = iE;
            X(ColorStateList.valueOf(iE));
            zOnStateChange = true;
        }
        ColorStateList colorStateList3 = this.F;
        int colorForState = colorStateList3 != null ? colorStateList3.getColorForState(iArr, this.t0) : 0;
        if (this.t0 != colorForState) {
            this.t0 = colorForState;
            zOnStateChange = true;
        }
        int colorForState2 = (this.F0 == null || !c.b.a.b.a0.b.e(iArr)) ? 0 : this.F0.getColorForState(iArr, this.u0);
        if (this.u0 != colorForState2) {
            this.u0 = colorForState2;
            if (this.E0) {
                zOnStateChange = true;
            }
        }
        int colorForState3 = (this.p0.d() == null || this.p0.d().f4170a == null) ? 0 : this.p0.d().f4170a.getColorForState(iArr, this.v0);
        if (this.v0 != colorForState3) {
            this.v0 = colorForState3;
            zOnStateChange = true;
        }
        boolean z3 = n1(getState(), R.attr.state_checked) && this.U;
        if (this.w0 == z3 || this.W == null) {
            z2 = false;
        } else {
            float fM0 = m0();
            this.w0 = z3;
            if (fM0 != m0()) {
                zOnStateChange = true;
                z2 = true;
            } else {
                zOnStateChange = true;
                z2 = false;
            }
        }
        ColorStateList colorStateList4 = this.B0;
        int colorForState4 = colorStateList4 != null ? colorStateList4.getColorForState(iArr, this.x0) : 0;
        if (this.x0 != colorForState4) {
            this.x0 = colorForState4;
            this.A0 = c.b.a.b.u.a.a(this, this.B0, this.C0);
        } else {
            state = zOnStateChange;
        }
        if (s1(this.K)) {
            state |= this.K.setState(iArr);
        }
        if (s1(this.W)) {
            state |= this.W.setState(iArr);
        }
        if (s1(this.P)) {
            int[] iArr3 = new int[iArr.length + iArr2.length];
            System.arraycopy(iArr, 0, iArr3, 0, iArr.length);
            System.arraycopy(iArr2, 0, iArr3, iArr.length, iArr2.length);
            state |= this.P.setState(iArr3);
        }
        if (c.b.a.b.a0.b.f3908a && s1(this.Q)) {
            state |= this.Q.setState(iArr2);
        }
        if (state) {
            invalidateSelf();
        }
        if (z2) {
            v1();
        }
        return state;
    }

    private void x0(Canvas canvas, Rect rect) {
        if (this.K0) {
            return;
        }
        this.j0.setColor(this.r0);
        this.j0.setStyle(Paint.Style.FILL);
        this.j0.setColorFilter(l1());
        this.m0.set(rect);
        canvas.drawRoundRect(this.m0, I0(), I0(), this.j0);
    }

    private void y0(Canvas canvas, Rect rect) {
        if (N2()) {
            l0(rect, this.m0);
            RectF rectF = this.m0;
            float f2 = rectF.left;
            float f3 = rectF.top;
            canvas.translate(f2, f3);
            this.K.setBounds(0, 0, (int) this.m0.width(), (int) this.m0.height());
            this.K.draw(canvas);
            canvas.translate(-f2, -f3);
        }
    }

    private void z0(Canvas canvas, Rect rect) {
        if (this.G <= 0.0f || this.K0) {
            return;
        }
        this.j0.setColor(this.t0);
        this.j0.setStyle(Paint.Style.STROKE);
        if (!this.K0) {
            this.j0.setColorFilter(l1());
        }
        RectF rectF = this.m0;
        float f2 = rect.left;
        float f3 = this.G;
        rectF.set(f2 + (f3 / 2.0f), rect.top + (f3 / 2.0f), rect.right - (f3 / 2.0f), rect.bottom - (f3 / 2.0f));
        float f4 = this.E - (this.G / 2.0f);
        canvas.drawRoundRect(this.m0, f4, f4, this.j0);
    }

    public void A1(int i2) {
        z1(b.a.k.a.a.b(this.i0, i2));
    }

    void A2(boolean z2) {
        this.I0 = z2;
    }

    public void B1(ColorStateList colorStateList) {
        if (this.X != colorStateList) {
            this.X = colorStateList;
            if (u0()) {
                androidx.core.graphics.drawable.a.o(this.W, colorStateList);
            }
            onStateChange(getState());
        }
    }

    public void B2(h hVar) {
        this.Y = hVar;
    }

    public void C1(int i2) {
        B1(b.a.k.a.a.a(this.i0, i2));
    }

    public void C2(int i2) {
        B2(h.c(this.i0, i2));
    }

    public void D1(int i2) {
        E1(this.i0.getResources().getBoolean(i2));
    }

    public void D2(CharSequence charSequence) {
        if (charSequence == null) {
            charSequence = "";
        }
        if (TextUtils.equals(this.I, charSequence)) {
            return;
        }
        this.I = charSequence;
        this.p0.i(true);
        invalidateSelf();
        v1();
    }

    public void E1(boolean z2) {
        if (this.V != z2) {
            boolean zM2 = M2();
            this.V = z2;
            boolean zM3 = M2();
            if (zM2 != zM3) {
                if (zM3) {
                    k0(this.W);
                } else {
                    P2(this.W);
                }
                invalidateSelf();
                v1();
            }
        }
    }

    public void E2(d dVar) {
        this.p0.h(dVar, this.i0);
    }

    public Drawable F0() {
        return this.W;
    }

    public void F1(ColorStateList colorStateList) {
        if (this.C != colorStateList) {
            this.C = colorStateList;
            onStateChange(getState());
        }
    }

    public void F2(int i2) {
        E2(new d(this.i0, i2));
    }

    public ColorStateList G0() {
        return this.X;
    }

    public void G1(int i2) {
        F1(b.a.k.a.a.a(this.i0, i2));
    }

    public void G2(float f2) {
        if (this.e0 != f2) {
            this.e0 = f2;
            invalidateSelf();
            v1();
        }
    }

    public ColorStateList H0() {
        return this.C;
    }

    @Deprecated
    public void H1(float f2) {
        if (this.E != f2) {
            this.E = f2;
            setShapeAppearanceModel(C().w(f2));
        }
    }

    public void H2(int i2) {
        G2(this.i0.getResources().getDimension(i2));
    }

    public float I0() {
        return this.K0 ? F() : this.E;
    }

    @Deprecated
    public void I1(int i2) {
        H1(this.i0.getResources().getDimension(i2));
    }

    public void I2(float f2) {
        if (this.d0 != f2) {
            this.d0 = f2;
            invalidateSelf();
            v1();
        }
    }

    public float J0() {
        return this.h0;
    }

    public void J1(float f2) {
        if (this.h0 != f2) {
            this.h0 = f2;
            invalidateSelf();
            v1();
        }
    }

    public void J2(int i2) {
        I2(this.i0.getResources().getDimension(i2));
    }

    public Drawable K0() {
        Drawable drawable = this.K;
        if (drawable != null) {
            return androidx.core.graphics.drawable.a.q(drawable);
        }
        return null;
    }

    public void K1(int i2) {
        J1(this.i0.getResources().getDimension(i2));
    }

    public void K2(boolean z2) {
        if (this.E0 != z2) {
            this.E0 = z2;
            Q2();
            onStateChange(getState());
        }
    }

    public float L0() {
        return this.M;
    }

    public void L1(Drawable drawable) {
        Drawable drawableK0 = K0();
        if (drawableK0 != drawable) {
            float fM0 = m0();
            this.K = drawable != null ? androidx.core.graphics.drawable.a.r(drawable).mutate() : null;
            float fM1 = m0();
            P2(drawableK0);
            if (N2()) {
                k0(this.K);
            }
            invalidateSelf();
            if (fM0 != fM1) {
                v1();
            }
        }
    }

    boolean L2() {
        return this.I0;
    }

    public ColorStateList M0() {
        return this.L;
    }

    public void M1(int i2) {
        L1(b.a.k.a.a.b(this.i0, i2));
    }

    public float N0() {
        return this.D;
    }

    public void N1(float f2) {
        if (this.M != f2) {
            float fM0 = m0();
            this.M = f2;
            float fM1 = m0();
            invalidateSelf();
            if (fM0 != fM1) {
                v1();
            }
        }
    }

    public float O0() {
        return this.a0;
    }

    public void O1(int i2) {
        N1(this.i0.getResources().getDimension(i2));
    }

    public ColorStateList P0() {
        return this.F;
    }

    public void P1(ColorStateList colorStateList) {
        this.N = true;
        if (this.L != colorStateList) {
            this.L = colorStateList;
            if (N2()) {
                androidx.core.graphics.drawable.a.o(this.K, colorStateList);
            }
            onStateChange(getState());
        }
    }

    public float Q0() {
        return this.G;
    }

    public void Q1(int i2) {
        P1(b.a.k.a.a.a(this.i0, i2));
    }

    public Drawable R0() {
        Drawable drawable = this.P;
        if (drawable != null) {
            return androidx.core.graphics.drawable.a.q(drawable);
        }
        return null;
    }

    public void R1(int i2) {
        S1(this.i0.getResources().getBoolean(i2));
    }

    public CharSequence S0() {
        return this.T;
    }

    public void S1(boolean z2) {
        if (this.J != z2) {
            boolean zN2 = N2();
            this.J = z2;
            boolean zN3 = N2();
            if (zN2 != zN3) {
                if (zN3) {
                    k0(this.K);
                } else {
                    P2(this.K);
                }
                invalidateSelf();
                v1();
            }
        }
    }

    public float T0() {
        return this.g0;
    }

    public void T1(float f2) {
        if (this.D != f2) {
            this.D = f2;
            invalidateSelf();
            v1();
        }
    }

    public float U0() {
        return this.S;
    }

    public void U1(int i2) {
        T1(this.i0.getResources().getDimension(i2));
    }

    public float V0() {
        return this.f0;
    }

    public void V1(float f2) {
        if (this.a0 != f2) {
            this.a0 = f2;
            invalidateSelf();
            v1();
        }
    }

    public int[] W0() {
        return this.D0;
    }

    public void W1(int i2) {
        V1(this.i0.getResources().getDimension(i2));
    }

    public ColorStateList X0() {
        return this.R;
    }

    public void X1(ColorStateList colorStateList) {
        if (this.F != colorStateList) {
            this.F = colorStateList;
            if (this.K0) {
                f0(colorStateList);
            }
            onStateChange(getState());
        }
    }

    public void Y0(RectF rectF) {
        p0(getBounds(), rectF);
    }

    public void Y1(int i2) {
        X1(b.a.k.a.a.a(this.i0, i2));
    }

    public void Z1(float f2) {
        if (this.G != f2) {
            this.G = f2;
            this.j0.setStrokeWidth(f2);
            if (this.K0) {
                super.g0(f2);
            }
            invalidateSelf();
        }
    }

    @Override // com.google.android.material.internal.n.b
    public void a() {
        v1();
        invalidateSelf();
    }

    public void a2(int i2) {
        Z1(this.i0.getResources().getDimension(i2));
    }

    public TextUtils.TruncateAt b1() {
        return this.H0;
    }

    public h c1() {
        return this.Z;
    }

    public void c2(Drawable drawable) {
        Drawable drawableR0 = R0();
        if (drawableR0 != drawable) {
            float fQ0 = q0();
            this.P = drawable != null ? androidx.core.graphics.drawable.a.r(drawable).mutate() : null;
            if (c.b.a.b.a0.b.f3908a) {
                R2();
            }
            float fQ1 = q0();
            P2(drawableR0);
            if (O2()) {
                k0(this.P);
            }
            invalidateSelf();
            if (fQ0 != fQ1) {
                v1();
            }
        }
    }

    public float d1() {
        return this.c0;
    }

    public void d2(CharSequence charSequence) {
        if (this.T != charSequence) {
            this.T = b.g.j.a.c().h(charSequence);
            invalidateSelf();
        }
    }

    @Override // c.b.a.b.c0.g, android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        Rect bounds = getBounds();
        if (bounds.isEmpty() || getAlpha() == 0) {
            return;
        }
        int i2 = this.y0;
        int iA = i2 < 255 ? c.b.a.b.o.a.a(canvas, bounds.left, bounds.top, bounds.right, bounds.bottom, i2) : 0;
        A0(canvas, bounds);
        x0(canvas, bounds);
        if (this.K0) {
            super.draw(canvas);
        }
        z0(canvas, bounds);
        C0(canvas, bounds);
        y0(canvas, bounds);
        w0(canvas, bounds);
        if (this.I0) {
            E0(canvas, bounds);
        }
        B0(canvas, bounds);
        D0(canvas, bounds);
        if (this.y0 < 255) {
            canvas.restoreToCount(iA);
        }
    }

    public float e1() {
        return this.b0;
    }

    public void e2(float f2) {
        if (this.g0 != f2) {
            this.g0 = f2;
            invalidateSelf();
            if (O2()) {
                v1();
            }
        }
    }

    public ColorStateList f1() {
        return this.H;
    }

    public void f2(int i2) {
        e2(this.i0.getResources().getDimension(i2));
    }

    public h g1() {
        return this.Y;
    }

    public void g2(int i2) {
        c2(b.a.k.a.a.b(this.i0, i2));
    }

    @Override // android.graphics.drawable.Drawable
    public int getAlpha() {
        return this.y0;
    }

    @Override // android.graphics.drawable.Drawable
    public ColorFilter getColorFilter() {
        return this.z0;
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicHeight() {
        return (int) this.D;
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicWidth() {
        return Math.min(Math.round(this.a0 + m0() + this.d0 + this.p0.f(h1().toString()) + this.e0 + q0() + this.h0), this.J0);
    }

    @Override // c.b.a.b.c0.g, android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    @Override // c.b.a.b.c0.g, android.graphics.drawable.Drawable
    @TargetApi(21)
    public void getOutline(Outline outline) {
        if (this.K0) {
            super.getOutline(outline);
            return;
        }
        Rect bounds = getBounds();
        if (bounds.isEmpty()) {
            outline.setRoundRect(0, 0, getIntrinsicWidth(), getIntrinsicHeight(), this.E);
        } else {
            outline.setRoundRect(bounds, this.E);
        }
        outline.setAlpha(getAlpha() / 255.0f);
    }

    public CharSequence h1() {
        return this.I;
    }

    public void h2(float f2) {
        if (this.S != f2) {
            this.S = f2;
            invalidateSelf();
            if (O2()) {
                v1();
            }
        }
    }

    public d i1() {
        return this.p0.d();
    }

    public void i2(int i2) {
        h2(this.i0.getResources().getDimension(i2));
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public void invalidateDrawable(Drawable drawable) {
        Drawable.Callback callback = getCallback();
        if (callback != null) {
            callback.invalidateDrawable(this);
        }
    }

    @Override // c.b.a.b.c0.g, android.graphics.drawable.Drawable
    public boolean isStateful() {
        return r1(this.B) || r1(this.C) || r1(this.F) || (this.E0 && r1(this.F0)) || t1(this.p0.d()) || u0() || s1(this.K) || s1(this.W) || r1(this.B0);
    }

    public float j1() {
        return this.e0;
    }

    public void j2(float f2) {
        if (this.f0 != f2) {
            this.f0 = f2;
            invalidateSelf();
            if (O2()) {
                v1();
            }
        }
    }

    public float k1() {
        return this.d0;
    }

    public void k2(int i2) {
        j2(this.i0.getResources().getDimension(i2));
    }

    public boolean l2(int[] iArr) {
        if (Arrays.equals(this.D0, iArr)) {
            return false;
        }
        this.D0 = iArr;
        if (O2()) {
            return w1(getState(), iArr);
        }
        return false;
    }

    float m0() {
        if (N2() || M2()) {
            return this.b0 + a1() + this.c0;
        }
        return 0.0f;
    }

    public boolean m1() {
        return this.E0;
    }

    public void m2(ColorStateList colorStateList) {
        if (this.R != colorStateList) {
            this.R = colorStateList;
            if (O2()) {
                androidx.core.graphics.drawable.a.o(this.P, colorStateList);
            }
            onStateChange(getState());
        }
    }

    public void n2(int i2) {
        m2(b.a.k.a.a.a(this.i0, i2));
    }

    public boolean o1() {
        return this.U;
    }

    public void o2(boolean z2) {
        if (this.O != z2) {
            boolean zO2 = O2();
            this.O = z2;
            boolean zO3 = O2();
            if (zO2 != zO3) {
                if (zO3) {
                    k0(this.P);
                } else {
                    P2(this.P);
                }
                invalidateSelf();
                v1();
            }
        }
    }

    @Override // android.graphics.drawable.Drawable
    public boolean onLayoutDirectionChanged(int i2) {
        boolean zOnLayoutDirectionChanged = super.onLayoutDirectionChanged(i2);
        if (N2()) {
            zOnLayoutDirectionChanged |= androidx.core.graphics.drawable.a.m(this.K, i2);
        }
        if (M2()) {
            zOnLayoutDirectionChanged |= androidx.core.graphics.drawable.a.m(this.W, i2);
        }
        if (O2()) {
            zOnLayoutDirectionChanged |= androidx.core.graphics.drawable.a.m(this.P, i2);
        }
        if (!zOnLayoutDirectionChanged) {
            return true;
        }
        invalidateSelf();
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    protected boolean onLevelChange(int i2) {
        boolean zOnLevelChange = super.onLevelChange(i2);
        if (N2()) {
            zOnLevelChange |= this.K.setLevel(i2);
        }
        if (M2()) {
            zOnLevelChange |= this.W.setLevel(i2);
        }
        if (O2()) {
            zOnLevelChange |= this.P.setLevel(i2);
        }
        if (zOnLevelChange) {
            invalidateSelf();
        }
        return zOnLevelChange;
    }

    @Override // c.b.a.b.c0.g, android.graphics.drawable.Drawable
    public boolean onStateChange(int[] iArr) {
        if (this.K0) {
            super.onStateChange(iArr);
        }
        return w1(iArr, W0());
    }

    public boolean p1() {
        return s1(this.P);
    }

    public void p2(InterfaceC0172a interfaceC0172a) {
        this.G0 = new WeakReference<>(interfaceC0172a);
    }

    float q0() {
        if (O2()) {
            return this.f0 + this.S + this.g0;
        }
        return 0.0f;
    }

    public boolean q1() {
        return this.O;
    }

    public void q2(TextUtils.TruncateAt truncateAt) {
        this.H0 = truncateAt;
    }

    public void r2(h hVar) {
        this.Z = hVar;
    }

    public void s2(int i2) {
        r2(h.c(this.i0, i2));
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public void scheduleDrawable(Drawable drawable, Runnable runnable, long j) {
        Drawable.Callback callback = getCallback();
        if (callback != null) {
            callback.scheduleDrawable(this, runnable, j);
        }
    }

    @Override // c.b.a.b.c0.g, android.graphics.drawable.Drawable
    public void setAlpha(int i2) {
        if (this.y0 != i2) {
            this.y0 = i2;
            invalidateSelf();
        }
    }

    @Override // c.b.a.b.c0.g, android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        if (this.z0 != colorFilter) {
            this.z0 = colorFilter;
            invalidateSelf();
        }
    }

    @Override // c.b.a.b.c0.g, android.graphics.drawable.Drawable, androidx.core.graphics.drawable.b
    public void setTintList(ColorStateList colorStateList) {
        if (this.B0 != colorStateList) {
            this.B0 = colorStateList;
            onStateChange(getState());
        }
    }

    @Override // c.b.a.b.c0.g, android.graphics.drawable.Drawable, androidx.core.graphics.drawable.b
    public void setTintMode(PorterDuff.Mode mode) {
        if (this.C0 != mode) {
            this.C0 = mode;
            this.A0 = c.b.a.b.u.a.a(this, this.B0, mode);
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public boolean setVisible(boolean z2, boolean z3) {
        boolean visible = super.setVisible(z2, z3);
        if (N2()) {
            visible |= this.K.setVisible(z2, z3);
        }
        if (M2()) {
            visible |= this.W.setVisible(z2, z3);
        }
        if (O2()) {
            visible |= this.P.setVisible(z2, z3);
        }
        if (visible) {
            invalidateSelf();
        }
        return visible;
    }

    Paint.Align t0(Rect rect, PointF pointF) {
        pointF.set(0.0f, 0.0f);
        Paint.Align align = Paint.Align.LEFT;
        if (this.I != null) {
            float fM0 = this.a0 + m0() + this.d0;
            if (androidx.core.graphics.drawable.a.f(this) == 0) {
                pointF.x = rect.left + fM0;
                align = Paint.Align.LEFT;
            } else {
                pointF.x = rect.right - fM0;
                align = Paint.Align.RIGHT;
            }
            pointF.y = rect.centerY() - s0();
        }
        return align;
    }

    public void t2(float f2) {
        if (this.c0 != f2) {
            float fM0 = m0();
            this.c0 = f2;
            float fM1 = m0();
            invalidateSelf();
            if (fM0 != fM1) {
                v1();
            }
        }
    }

    public void u2(int i2) {
        t2(this.i0.getResources().getDimension(i2));
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public void unscheduleDrawable(Drawable drawable, Runnable runnable) {
        Drawable.Callback callback = getCallback();
        if (callback != null) {
            callback.unscheduleDrawable(this, runnable);
        }
    }

    protected void v1() {
        InterfaceC0172a interfaceC0172a = this.G0.get();
        if (interfaceC0172a != null) {
            interfaceC0172a.a();
        }
    }

    public void v2(float f2) {
        if (this.b0 != f2) {
            float fM0 = m0();
            this.b0 = f2;
            float fM1 = m0();
            invalidateSelf();
            if (fM0 != fM1) {
                v1();
            }
        }
    }

    public void w2(int i2) {
        v2(this.i0.getResources().getDimension(i2));
    }

    public void x1(boolean z2) {
        if (this.U != z2) {
            this.U = z2;
            float fM0 = m0();
            if (!z2 && this.w0) {
                this.w0 = false;
            }
            float fM1 = m0();
            invalidateSelf();
            if (fM0 != fM1) {
                v1();
            }
        }
    }

    public void x2(int i2) {
        this.J0 = i2;
    }

    public void y1(int i2) {
        x1(this.i0.getResources().getBoolean(i2));
    }

    public void y2(ColorStateList colorStateList) {
        if (this.H != colorStateList) {
            this.H = colorStateList;
            Q2();
            onStateChange(getState());
        }
    }

    public void z1(Drawable drawable) {
        if (this.W != drawable) {
            float fM0 = m0();
            this.W = drawable;
            float fM1 = m0();
            P2(this.W);
            k0(this.W);
            invalidateSelf();
            if (fM0 != fM1) {
                v1();
            }
        }
    }

    public void z2(int i2) {
        y2(b.a.k.a.a.a(this.i0, i2));
    }
}
