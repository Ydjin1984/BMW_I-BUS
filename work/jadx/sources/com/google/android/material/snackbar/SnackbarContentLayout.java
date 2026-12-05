package com.google.android.material.snackbar;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import b.g.l.b0;
import c.b.a.b.f;
import c.b.a.b.l;

/* JADX INFO: loaded from: classes.dex */
public class SnackbarContentLayout extends LinearLayout {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private TextView f6863b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Button f6864c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f6865d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f6866e;

    public SnackbarContentLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, l.V4);
        this.f6865d = typedArrayObtainStyledAttributes.getDimensionPixelSize(l.W4, -1);
        this.f6866e = typedArrayObtainStyledAttributes.getDimensionPixelSize(l.d5, -1);
        typedArrayObtainStyledAttributes.recycle();
    }

    private static void a(View view, int i2, int i3) {
        if (b0.W(view)) {
            b0.D0(view, b0.I(view), i2, b0.H(view), i3);
        } else {
            view.setPadding(view.getPaddingLeft(), i2, view.getPaddingRight(), i3);
        }
    }

    private boolean b(int i2, int i3, int i4) {
        boolean z;
        if (i2 != getOrientation()) {
            setOrientation(i2);
            z = true;
        } else {
            z = false;
        }
        if (this.f6863b.getPaddingTop() == i3 && this.f6863b.getPaddingBottom() == i4) {
            return z;
        }
        a(this.f6863b, i3, i4);
        return true;
    }

    public Button getActionView() {
        return this.f6864c;
    }

    public TextView getMessageView() {
        return this.f6863b;
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.f6863b = (TextView) findViewById(f.I);
        this.f6864c = (Button) findViewById(f.H);
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0060  */
    @Override // android.widget.LinearLayout, android.view.View
    protected void onMeasure(int i2, int i3) {
        super.onMeasure(i2, i3);
        if (this.f6865d > 0) {
            int measuredWidth = getMeasuredWidth();
            int i4 = this.f6865d;
            if (measuredWidth > i4) {
                i2 = View.MeasureSpec.makeMeasureSpec(i4, 1073741824);
                super.onMeasure(i2, i3);
            }
        }
        int dimensionPixelSize = getResources().getDimensionPixelSize(c.b.a.b.d.f4037h);
        int dimensionPixelSize2 = getResources().getDimensionPixelSize(c.b.a.b.d.f4036g);
        boolean z = false;
        boolean z2 = this.f6863b.getLayout().getLineCount() > 1;
        if (!z2 || this.f6866e <= 0 || this.f6864c.getMeasuredWidth() <= this.f6866e) {
            if (!z2) {
                dimensionPixelSize = dimensionPixelSize2;
            }
            if (b(0, dimensionPixelSize, dimensionPixelSize)) {
                z = true;
            }
        } else if (b(1, dimensionPixelSize, dimensionPixelSize - dimensionPixelSize2)) {
            z = true;
        }
        if (z) {
            super.onMeasure(i2, i3);
        }
    }

    public void setMaxInlineActionWidth(int i2) {
        this.f6866e = i2;
    }
}
