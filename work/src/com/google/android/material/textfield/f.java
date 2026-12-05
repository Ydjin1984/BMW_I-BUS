package com.google.android.material.textfield;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Typeface;
import android.os.Build;
import android.text.TextUtils;
import android.util.Property;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.d0;
import androidx.core.widget.j;
import b.g.l.b0;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: IndicatorViewController.java */
/* JADX INFO: loaded from: classes.dex */
final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f6994a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final TextInputLayout f6995b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private LinearLayout f6996c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f6997d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private FrameLayout f6998e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Animator f6999f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final float f7000g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f7001h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f7002i;
    private CharSequence j;
    private boolean k;
    private TextView l;
    private CharSequence m;
    private int n;
    private ColorStateList o;
    private CharSequence p;
    private boolean q;
    private TextView r;
    private int s;
    private ColorStateList t;
    private Typeface u;

    /* JADX INFO: compiled from: IndicatorViewController.java */
    class a extends AnimatorListenerAdapter {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ int f7003a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ TextView f7004b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ int f7005c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ TextView f7006d;

        a(int i2, TextView textView, int i3, TextView textView2) {
            this.f7003a = i2;
            this.f7004b = textView;
            this.f7005c = i3;
            this.f7006d = textView2;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            f.this.f7001h = this.f7003a;
            f.this.f6999f = null;
            TextView textView = this.f7004b;
            if (textView != null) {
                textView.setVisibility(4);
                if (this.f7005c == 1 && f.this.l != null) {
                    f.this.l.setText((CharSequence) null);
                }
            }
            TextView textView2 = this.f7006d;
            if (textView2 != null) {
                textView2.setTranslationY(0.0f);
                this.f7006d.setAlpha(1.0f);
            }
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationStart(Animator animator) {
            TextView textView = this.f7006d;
            if (textView != null) {
                textView.setVisibility(0);
            }
        }
    }

    public f(TextInputLayout textInputLayout) {
        Context context = textInputLayout.getContext();
        this.f6994a = context;
        this.f6995b = textInputLayout;
        this.f7000g = context.getResources().getDimensionPixelSize(c.b.a.b.d.k);
    }

    private void A(int i2, int i3) {
        TextView textViewL;
        TextView textViewL2;
        if (i2 == i3) {
            return;
        }
        if (i3 != 0 && (textViewL2 = l(i3)) != null) {
            textViewL2.setVisibility(0);
            textViewL2.setAlpha(1.0f);
        }
        if (i2 != 0 && (textViewL = l(i2)) != null) {
            textViewL.setVisibility(4);
            if (i2 == 1) {
                textViewL.setText((CharSequence) null);
            }
        }
        this.f7001h = i3;
    }

    private void I(TextView textView, Typeface typeface) {
        if (textView != null) {
            textView.setTypeface(typeface);
        }
    }

    private void K(ViewGroup viewGroup, int i2) {
        if (i2 == 0) {
            viewGroup.setVisibility(8);
        }
    }

    private boolean L(TextView textView, CharSequence charSequence) {
        return b0.U(this.f6995b) && this.f6995b.isEnabled() && !(this.f7002i == this.f7001h && textView != null && TextUtils.equals(textView.getText(), charSequence));
    }

    private void O(int i2, int i3, boolean z) {
        if (i2 == i3) {
            return;
        }
        if (z) {
            AnimatorSet animatorSet = new AnimatorSet();
            this.f6999f = animatorSet;
            ArrayList arrayList = new ArrayList();
            h(arrayList, this.q, this.r, 2, i2, i3);
            h(arrayList, this.k, this.l, 1, i2, i3);
            c.b.a.b.m.b.a(animatorSet, arrayList);
            animatorSet.addListener(new a(i3, l(i2), i2, l(i3)));
            animatorSet.start();
        } else {
            A(i2, i3);
        }
        this.f6995b.s0();
        this.f6995b.v0(z);
        this.f6995b.F0();
    }

    private boolean f() {
        return (this.f6996c == null || this.f6995b.getEditText() == null) ? false : true;
    }

    private void h(List<Animator> list, boolean z, TextView textView, int i2, int i3, int i4) {
        if (textView == null || !z) {
            return;
        }
        if (i2 == i4 || i2 == i3) {
            list.add(i(textView, i4 == i2));
            if (i4 == i2) {
                list.add(j(textView));
            }
        }
    }

    private ObjectAnimator i(TextView textView, boolean z) {
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(textView, (Property<TextView, Float>) View.ALPHA, z ? 1.0f : 0.0f);
        objectAnimatorOfFloat.setDuration(167L);
        objectAnimatorOfFloat.setInterpolator(c.b.a.b.m.a.f4095a);
        return objectAnimatorOfFloat;
    }

    private ObjectAnimator j(TextView textView) {
        ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(textView, (Property<TextView, Float>) View.TRANSLATION_Y, -this.f7000g, 0.0f);
        objectAnimatorOfFloat.setDuration(217L);
        objectAnimatorOfFloat.setInterpolator(c.b.a.b.m.a.f4098d);
        return objectAnimatorOfFloat;
    }

    private TextView l(int i2) {
        if (i2 == 1) {
            return this.l;
        }
        if (i2 != 2) {
            return null;
        }
        return this.r;
    }

    private int s(boolean z, int i2, int i3) {
        return z ? this.f6994a.getResources().getDimensionPixelSize(i2) : i3;
    }

    private boolean v(int i2) {
        return (i2 != 1 || this.l == null || TextUtils.isEmpty(this.j)) ? false : true;
    }

    void B(CharSequence charSequence) {
        this.m = charSequence;
        TextView textView = this.l;
        if (textView != null) {
            textView.setContentDescription(charSequence);
        }
    }

    void C(boolean z) {
        if (this.k == z) {
            return;
        }
        g();
        if (z) {
            d0 d0Var = new d0(this.f6994a);
            this.l = d0Var;
            d0Var.setId(c.b.a.b.f.L);
            if (Build.VERSION.SDK_INT >= 17) {
                this.l.setTextAlignment(5);
            }
            Typeface typeface = this.u;
            if (typeface != null) {
                this.l.setTypeface(typeface);
            }
            D(this.n);
            E(this.o);
            B(this.m);
            this.l.setVisibility(4);
            b0.s0(this.l, 1);
            d(this.l, 0);
        } else {
            t();
            z(this.l, 0);
            this.l = null;
            this.f6995b.s0();
            this.f6995b.F0();
        }
        this.k = z;
    }

    void D(int i2) {
        this.n = i2;
        TextView textView = this.l;
        if (textView != null) {
            this.f6995b.e0(textView, i2);
        }
    }

    void E(ColorStateList colorStateList) {
        this.o = colorStateList;
        TextView textView = this.l;
        if (textView == null || colorStateList == null) {
            return;
        }
        textView.setTextColor(colorStateList);
    }

    void F(int i2) {
        this.s = i2;
        TextView textView = this.r;
        if (textView != null) {
            j.q(textView, i2);
        }
    }

    void G(boolean z) {
        if (this.q == z) {
            return;
        }
        g();
        if (z) {
            d0 d0Var = new d0(this.f6994a);
            this.r = d0Var;
            d0Var.setId(c.b.a.b.f.M);
            if (Build.VERSION.SDK_INT >= 17) {
                this.r.setTextAlignment(5);
            }
            Typeface typeface = this.u;
            if (typeface != null) {
                this.r.setTypeface(typeface);
            }
            this.r.setVisibility(4);
            b0.s0(this.r, 1);
            F(this.s);
            H(this.t);
            d(this.r, 1);
        } else {
            u();
            z(this.r, 1);
            this.r = null;
            this.f6995b.s0();
            this.f6995b.F0();
        }
        this.q = z;
    }

    void H(ColorStateList colorStateList) {
        this.t = colorStateList;
        TextView textView = this.r;
        if (textView == null || colorStateList == null) {
            return;
        }
        textView.setTextColor(colorStateList);
    }

    void J(Typeface typeface) {
        if (typeface != this.u) {
            this.u = typeface;
            I(this.l, typeface);
            I(this.r, typeface);
        }
    }

    void M(CharSequence charSequence) {
        g();
        this.j = charSequence;
        this.l.setText(charSequence);
        int i2 = this.f7001h;
        if (i2 != 1) {
            this.f7002i = 1;
        }
        O(i2, this.f7002i, L(this.l, charSequence));
    }

    void N(CharSequence charSequence) {
        g();
        this.p = charSequence;
        this.r.setText(charSequence);
        int i2 = this.f7001h;
        if (i2 != 2) {
            this.f7002i = 2;
        }
        O(i2, this.f7002i, L(this.r, charSequence));
    }

    void d(TextView textView, int i2) {
        if (this.f6996c == null && this.f6998e == null) {
            LinearLayout linearLayout = new LinearLayout(this.f6994a);
            this.f6996c = linearLayout;
            linearLayout.setOrientation(0);
            this.f6995b.addView(this.f6996c, -1, -2);
            this.f6998e = new FrameLayout(this.f6994a);
            this.f6996c.addView(this.f6998e, new LinearLayout.LayoutParams(0, -2, 1.0f));
            if (this.f6995b.getEditText() != null) {
                e();
            }
        }
        if (w(i2)) {
            this.f6998e.setVisibility(0);
            this.f6998e.addView(textView);
        } else {
            this.f6996c.addView(textView, new LinearLayout.LayoutParams(-2, -2));
        }
        this.f6996c.setVisibility(0);
        this.f6997d++;
    }

    void e() {
        if (f()) {
            EditText editText = this.f6995b.getEditText();
            boolean zG = c.b.a.b.z.c.g(this.f6994a);
            LinearLayout linearLayout = this.f6996c;
            int i2 = c.b.a.b.d.w;
            b0.D0(linearLayout, s(zG, i2, b0.I(editText)), s(zG, c.b.a.b.d.x, this.f6994a.getResources().getDimensionPixelSize(c.b.a.b.d.v)), s(zG, i2, b0.H(editText)), 0);
        }
    }

    void g() {
        Animator animator = this.f6999f;
        if (animator != null) {
            animator.cancel();
        }
    }

    boolean k() {
        return v(this.f7002i);
    }

    CharSequence m() {
        return this.m;
    }

    CharSequence n() {
        return this.j;
    }

    int o() {
        TextView textView = this.l;
        if (textView != null) {
            return textView.getCurrentTextColor();
        }
        return -1;
    }

    ColorStateList p() {
        TextView textView = this.l;
        if (textView != null) {
            return textView.getTextColors();
        }
        return null;
    }

    CharSequence q() {
        return this.p;
    }

    int r() {
        TextView textView = this.r;
        if (textView != null) {
            return textView.getCurrentTextColor();
        }
        return -1;
    }

    void t() {
        this.j = null;
        g();
        if (this.f7001h == 1) {
            if (!this.q || TextUtils.isEmpty(this.p)) {
                this.f7002i = 0;
            } else {
                this.f7002i = 2;
            }
        }
        O(this.f7001h, this.f7002i, L(this.l, null));
    }

    void u() {
        g();
        int i2 = this.f7001h;
        if (i2 == 2) {
            this.f7002i = 0;
        }
        O(i2, this.f7002i, L(this.r, null));
    }

    boolean w(int i2) {
        return i2 == 0 || i2 == 1;
    }

    boolean x() {
        return this.k;
    }

    boolean y() {
        return this.q;
    }

    void z(TextView textView, int i2) {
        FrameLayout frameLayout;
        if (this.f6996c == null) {
            return;
        }
        if (!w(i2) || (frameLayout = this.f6998e) == null) {
            this.f6996c.removeView(textView);
        } else {
            frameLayout.removeView(textView);
        }
        int i3 = this.f6997d - 1;
        this.f6997d = i3;
        K(this.f6996c, i3);
    }
}
