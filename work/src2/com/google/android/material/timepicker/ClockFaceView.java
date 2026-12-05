package com.google.android.material.timepicker;

import android.R;
import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.util.SparseArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.TextView;
import b.g.l.b0;
import b.g.l.d;
import c.b.a.b.f;
import c.b.a.b.h;
import c.b.a.b.k;
import c.b.a.b.l;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
class ClockFaceView extends com.google.android.material.timepicker.b implements ClockHandView.d {
    private final ClockHandView C;
    private final Rect D;
    private final RectF E;
    private final SparseArray<TextView> F;
    private final d G;
    private final int[] H;
    private final float[] I;
    private final int J;
    private final int K;
    private final int L;
    private final int M;
    private String[] N;
    private float O;
    private final ColorStateList P;

    class a implements ViewTreeObserver.OnPreDrawListener {
        a() {
        }

        @Override // android.view.ViewTreeObserver.OnPreDrawListener
        public boolean onPreDraw() {
            if (!ClockFaceView.this.isShown()) {
                return true;
            }
            ClockFaceView.this.getViewTreeObserver().removeOnPreDrawListener(this);
            ClockFaceView.this.D(((ClockFaceView.this.getHeight() / 2) - ClockFaceView.this.C.g()) - ClockFaceView.this.J);
            return true;
        }
    }

    class b extends d {
        b() {
        }

        @Override // b.g.l.d
        public void g(View view, b.g.l.k0.c cVar) {
            super.g(view, cVar);
            int iIntValue = ((Integer) view.getTag(f.n)).intValue();
            if (iIntValue > 0) {
                cVar.A0((View) ClockFaceView.this.F.get(iIntValue - 1));
            }
            cVar.e0(b.g.l.k0.c.C0056c.f(0, 1, iIntValue, 1, false, view.isSelected()));
        }
    }

    public ClockFaceView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, c.b.a.b.b.v);
    }

    private void K() {
        RectF rectFD = this.C.d();
        for (int i2 = 0; i2 < this.F.size(); i2++) {
            TextView textView = this.F.get(i2);
            if (textView != null) {
                textView.getDrawingRect(this.D);
                this.D.offset(textView.getPaddingLeft(), textView.getPaddingTop());
                offsetDescendantRectToMyCoords(textView, this.D);
                this.E.set(this.D);
                textView.getPaint().setShader(L(rectFD, this.E));
                textView.invalidate();
            }
        }
    }

    private RadialGradient L(RectF rectF, RectF rectF2) {
        if (RectF.intersects(rectF, rectF2)) {
            return new RadialGradient(rectF.centerX() - this.E.left, rectF.centerY() - this.E.top, rectF.width() * 0.5f, this.H, this.I, Shader.TileMode.CLAMP);
        }
        return null;
    }

    private static float M(float f2, float f3, float f4) {
        return Math.max(Math.max(f2, f3), f4);
    }

    private void O(int i2) {
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(getContext());
        int size = this.F.size();
        for (int i3 = 0; i3 < Math.max(this.N.length, size); i3++) {
            TextView textView = this.F.get(i3);
            if (i3 >= this.N.length) {
                removeView(textView);
                this.F.remove(i3);
            } else {
                if (textView == null) {
                    textView = (TextView) layoutInflaterFrom.inflate(h.k, (ViewGroup) this, false);
                    this.F.put(i3, textView);
                    addView(textView);
                }
                textView.setVisibility(0);
                textView.setText(this.N[i3]);
                textView.setTag(f.n, Integer.valueOf(i3));
                b0.q0(textView, this.G);
                textView.setTextColor(this.P);
                if (i2 != 0) {
                    textView.setContentDescription(getResources().getString(i2, this.N[i3]));
                }
            }
        }
    }

    @Override // com.google.android.material.timepicker.b
    public void D(int i2) {
        if (i2 != C()) {
            super.D(i2);
            this.C.j(C());
        }
    }

    public void N(String[] strArr, int i2) {
        this.N = strArr;
        O(i2);
    }

    @Override // com.google.android.material.timepicker.ClockHandView.d
    public void a(float f2, boolean z) {
        if (Math.abs(this.O - f2) > 0.001f) {
            this.O = f2;
            K();
        }
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        b.g.l.k0.c.D0(accessibilityNodeInfo).d0(b.g.l.k0.c.b.b(1, this.N.length, false, 1));
    }

    @Override // androidx.constraintlayout.widget.ConstraintLayout, android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i2, int i3, int i4, int i5) {
        super.onLayout(z, i2, i3, i4, i5);
        K();
    }

    @Override // androidx.constraintlayout.widget.ConstraintLayout, android.view.View
    protected void onMeasure(int i2, int i3) {
        DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
        int iM = (int) (this.M / M(this.K / displayMetrics.heightPixels, this.L / displayMetrics.widthPixels, 1.0f));
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(iM, 1073741824);
        setMeasuredDimension(iM, iM);
        super.onMeasure(iMakeMeasureSpec, iMakeMeasureSpec);
    }

    @SuppressLint({"ClickableViewAccessibility"})
    public ClockFaceView(Context context, AttributeSet attributeSet, int i2) {
        super(context, attributeSet, i2);
        this.D = new Rect();
        this.E = new RectF();
        this.F = new SparseArray<>();
        this.I = new float[]{0.0f, 0.9f, 1.0f};
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, l.g1, i2, k.x);
        Resources resources = getResources();
        ColorStateList colorStateListA = c.b.a.b.z.c.a(context, typedArrayObtainStyledAttributes, l.i1);
        this.P = colorStateListA;
        LayoutInflater.from(context).inflate(h.l, (ViewGroup) this, true);
        ClockHandView clockHandView = (ClockHandView) findViewById(f.f4054h);
        this.C = clockHandView;
        this.J = resources.getDimensionPixelSize(c.b.a.b.d.m);
        int colorForState = colorStateListA.getColorForState(new int[]{R.attr.state_selected}, colorStateListA.getDefaultColor());
        this.H = new int[]{colorForState, colorForState, colorStateListA.getDefaultColor()};
        clockHandView.b(this);
        int defaultColor = b.a.k.a.a.a(context, c.b.a.b.c.f3940f).getDefaultColor();
        ColorStateList colorStateListA2 = c.b.a.b.z.c.a(context, typedArrayObtainStyledAttributes, l.h1);
        setBackgroundColor(colorStateListA2 != null ? colorStateListA2.getDefaultColor() : defaultColor);
        getViewTreeObserver().addOnPreDrawListener(new a());
        setFocusable(true);
        typedArrayObtainStyledAttributes.recycle();
        this.G = new b();
        String[] strArr = new String[12];
        Arrays.fill(strArr, "");
        N(strArr, 0);
        this.K = resources.getDimensionPixelSize(c.b.a.b.d.z);
        this.L = resources.getDimensionPixelSize(c.b.a.b.d.A);
        this.M = resources.getDimensionPixelSize(c.b.a.b.d.o);
    }
}
