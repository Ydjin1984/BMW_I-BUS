package com.google.android.material.textfield;

import android.R;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.annotation.TargetApi;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseArray;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStructure;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.b1;
import androidx.appcompat.widget.d0;
import androidx.appcompat.widget.i0;
import b.g.l.b0;
import c.b.a.b.j;
import c.b.a.b.k;
import c.b.a.b.l;
import com.google.android.material.internal.CheckableImageButton;
import com.google.android.material.internal.p;
import com.google.android.material.internal.r;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashSet;

/* JADX INFO: loaded from: classes.dex */
public class TextInputLayout extends LinearLayout {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f6935b = k.l;
    private CharSequence A;
    private int A0;
    private final TextView B;
    private ColorStateList B0;
    private boolean C;
    private int C0;
    private CharSequence D;
    private int D0;
    private boolean E;
    private int E0;
    private c.b.a.b.c0.g F;
    private int F0;
    private c.b.a.b.c0.g G;
    private int G0;
    private c.b.a.b.c0.k H;
    private boolean H0;
    private final int I;
    final com.google.android.material.internal.a I0;
    private int J;
    private boolean J0;
    private int K;
    private boolean K0;
    private int L;
    private ValueAnimator L0;
    private int M;
    private boolean M0;
    private int N;
    private boolean N0;
    private int O;
    private int P;
    private int Q;
    private final Rect R;
    private final Rect S;
    private final RectF T;
    private Typeface U;
    private final CheckableImageButton V;
    private ColorStateList W;
    private boolean a0;
    private PorterDuff.Mode b0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final FrameLayout f6936c;
    private boolean c0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final LinearLayout f6937d;
    private Drawable d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final LinearLayout f6938e;
    private int e0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final FrameLayout f6939f;
    private View.OnLongClickListener f0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    EditText f6940g;
    private final LinkedHashSet<f> g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private CharSequence f6941h;
    private int h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f6942i;
    private final SparseArray<com.google.android.material.textfield.e> i0;
    private int j;
    private final CheckableImageButton j0;
    private final com.google.android.material.textfield.f k;
    private final LinkedHashSet<g> k0;
    boolean l;
    private ColorStateList l0;
    private int m;
    private boolean m0;
    private boolean n;
    private PorterDuff.Mode n0;
    private TextView o;
    private boolean o0;
    private int p;
    private Drawable p0;
    private int q;
    private int q0;
    private CharSequence r;
    private Drawable r0;
    private boolean s;
    private View.OnLongClickListener s0;
    private TextView t;
    private View.OnLongClickListener t0;
    private ColorStateList u;
    private final CheckableImageButton u0;
    private int v;
    private ColorStateList v0;
    private ColorStateList w;
    private ColorStateList w0;
    private ColorStateList x;
    private ColorStateList x0;
    private CharSequence y;
    private int y0;
    private final TextView z;
    private int z0;

    class a implements TextWatcher {
        a() {
        }

        @Override // android.text.TextWatcher
        public void afterTextChanged(Editable editable) {
            TextInputLayout textInputLayout = TextInputLayout.this;
            textInputLayout.v0(!textInputLayout.N0);
            TextInputLayout textInputLayout2 = TextInputLayout.this;
            if (textInputLayout2.l) {
                textInputLayout2.n0(editable.length());
            }
            if (TextInputLayout.this.s) {
                TextInputLayout.this.z0(editable.length());
            }
        }

        @Override // android.text.TextWatcher
        public void beforeTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
        }
    }

    class b implements Runnable {
        b() {
        }

        @Override // java.lang.Runnable
        public void run() {
            TextInputLayout.this.j0.performClick();
            TextInputLayout.this.j0.jumpDrawablesToCurrentState();
        }
    }

    class c implements Runnable {
        c() {
        }

        @Override // java.lang.Runnable
        public void run() {
            TextInputLayout.this.f6940g.requestLayout();
        }
    }

    class d implements ValueAnimator.AnimatorUpdateListener {
        d() {
        }

        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
        public void onAnimationUpdate(ValueAnimator valueAnimator) {
            TextInputLayout.this.I0.a0(((Float) valueAnimator.getAnimatedValue()).floatValue());
        }
    }

    public static class e extends b.g.l.d {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final TextInputLayout f6947d;

        public e(TextInputLayout textInputLayout) {
            this.f6947d = textInputLayout;
        }

        @Override // b.g.l.d
        public void g(View view, b.g.l.k0.c cVar) {
            super.g(view, cVar);
            EditText editText = this.f6947d.getEditText();
            CharSequence text = editText != null ? editText.getText() : null;
            CharSequence hint = this.f6947d.getHint();
            CharSequence error = this.f6947d.getError();
            CharSequence placeholderText = this.f6947d.getPlaceholderText();
            int counterMaxLength = this.f6947d.getCounterMaxLength();
            CharSequence counterOverflowDescription = this.f6947d.getCounterOverflowDescription();
            boolean z = !TextUtils.isEmpty(text);
            boolean z2 = !TextUtils.isEmpty(hint);
            boolean z3 = !this.f6947d.N();
            boolean z4 = !TextUtils.isEmpty(error);
            boolean z5 = z4 || !TextUtils.isEmpty(counterOverflowDescription);
            String string = z2 ? hint.toString() : "";
            if (z) {
                cVar.z0(text);
            } else if (!TextUtils.isEmpty(string)) {
                cVar.z0(string);
                if (z3 && placeholderText != null) {
                    cVar.z0(string + ", " + ((Object) placeholderText));
                }
            } else if (placeholderText != null) {
                cVar.z0(placeholderText);
            }
            if (!TextUtils.isEmpty(string)) {
                if (Build.VERSION.SDK_INT >= 26) {
                    cVar.l0(string);
                } else {
                    if (z) {
                        string = ((Object) text) + ", " + string;
                    }
                    cVar.z0(string);
                }
                cVar.v0(!z);
            }
            if (text == null || text.length() != counterMaxLength) {
                counterMaxLength = -1;
            }
            cVar.m0(counterMaxLength);
            if (z5) {
                if (!z4) {
                    error = counterOverflowDescription;
                }
                cVar.h0(error);
            }
            if (Build.VERSION.SDK_INT < 17 || editText == null) {
                return;
            }
            editText.setLabelFor(c.b.a.b.f.M);
        }
    }

    public interface f {
        void a(TextInputLayout textInputLayout);
    }

    public interface g {
        void a(TextInputLayout textInputLayout, int i2);
    }

    static class h extends b.i.a.a {
        public static final Parcelable.Creator<h> CREATOR = new a();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        CharSequence f6948d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        boolean f6949e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        CharSequence f6950f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        CharSequence f6951g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        CharSequence f6952h;

        static class a implements Parcelable.ClassLoaderCreator<h> {
            a() {
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public h createFromParcel(Parcel parcel) {
                return new h(parcel, null);
            }

            @Override // android.os.Parcelable.ClassLoaderCreator
            /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
            public h createFromParcel(Parcel parcel, ClassLoader classLoader) {
                return new h(parcel, classLoader);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
            public h[] newArray(int i2) {
                return new h[i2];
            }
        }

        h(Parcelable parcelable) {
            super(parcelable);
        }

        public String toString() {
            return "TextInputLayout.SavedState{" + Integer.toHexString(System.identityHashCode(this)) + " error=" + ((Object) this.f6948d) + " hint=" + ((Object) this.f6950f) + " helperText=" + ((Object) this.f6951g) + " placeholderText=" + ((Object) this.f6952h) + "}";
        }

        @Override // b.i.a.a, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i2) {
            super.writeToParcel(parcel, i2);
            TextUtils.writeToParcel(this.f6948d, parcel, i2);
            parcel.writeInt(this.f6949e ? 1 : 0);
            TextUtils.writeToParcel(this.f6950f, parcel, i2);
            TextUtils.writeToParcel(this.f6951g, parcel, i2);
            TextUtils.writeToParcel(this.f6952h, parcel, i2);
        }

        h(Parcel parcel, ClassLoader classLoader) {
            super(parcel, classLoader);
            this.f6948d = (CharSequence) TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
            this.f6949e = parcel.readInt() == 1;
            this.f6950f = (CharSequence) TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
            this.f6951g = (CharSequence) TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
            this.f6952h = (CharSequence) TextUtils.CHAR_SEQUENCE_CREATOR.createFromParcel(parcel);
        }
    }

    public TextInputLayout(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, c.b.a.b.b.H);
    }

    private boolean A() {
        return this.C && !TextUtils.isEmpty(this.D) && (this.F instanceof com.google.android.material.textfield.c);
    }

    private void A0() {
        if (this.f6940g == null) {
            return;
        }
        b0.D0(this.z, Q() ? 0 : b0.I(this.f6940g), this.f6940g.getCompoundPaddingTop(), getContext().getResources().getDimensionPixelSize(c.b.a.b.d.y), this.f6940g.getCompoundPaddingBottom());
    }

    private void B() {
        Iterator<f> it = this.g0.iterator();
        while (it.hasNext()) {
            it.next().a(this);
        }
    }

    private void B0() {
        this.z.setVisibility((this.y == null || N()) ? 8 : 0);
        r0();
    }

    private void C(int i2) {
        Iterator<g> it = this.k0.iterator();
        while (it.hasNext()) {
            it.next().a(this, i2);
        }
    }

    private void C0(boolean z, boolean z2) {
        int defaultColor = this.B0.getDefaultColor();
        int colorForState = this.B0.getColorForState(new int[]{R.attr.state_hovered, R.attr.state_enabled}, defaultColor);
        int colorForState2 = this.B0.getColorForState(new int[]{R.attr.state_activated, R.attr.state_enabled}, defaultColor);
        if (z) {
            this.P = colorForState2;
        } else if (z2) {
            this.P = colorForState;
        } else {
            this.P = defaultColor;
        }
    }

    private void D(Canvas canvas) {
        c.b.a.b.c0.g gVar = this.G;
        if (gVar != null) {
            Rect bounds = gVar.getBounds();
            bounds.top = bounds.bottom - this.M;
            this.G.draw(canvas);
        }
    }

    private void D0() {
        if (this.f6940g == null) {
            return;
        }
        b0.D0(this.B, getContext().getResources().getDimensionPixelSize(c.b.a.b.d.y), this.f6940g.getPaddingTop(), (K() || L()) ? 0 : b0.H(this.f6940g), this.f6940g.getPaddingBottom());
    }

    private void E(Canvas canvas) {
        if (this.C) {
            this.I0.m(canvas);
        }
    }

    private void E0() {
        int visibility = this.B.getVisibility();
        boolean z = (this.A == null || N()) ? false : true;
        this.B.setVisibility(z ? 0 : 8);
        if (visibility != this.B.getVisibility()) {
            getEndIconDelegate().c(z);
        }
        r0();
    }

    private void F(boolean z) {
        ValueAnimator valueAnimator = this.L0;
        if (valueAnimator != null && valueAnimator.isRunning()) {
            this.L0.cancel();
        }
        if (z && this.K0) {
            i(0.0f);
        } else {
            this.I0.a0(0.0f);
        }
        if (A() && ((com.google.android.material.textfield.c) this.F).k0()) {
            y();
        }
        this.H0 = true;
        J();
        B0();
        E0();
    }

    private int G(int i2, boolean z) {
        int compoundPaddingLeft = i2 + this.f6940g.getCompoundPaddingLeft();
        return (this.y == null || z) ? compoundPaddingLeft : (compoundPaddingLeft - this.z.getMeasuredWidth()) + this.z.getPaddingLeft();
    }

    private int H(int i2, boolean z) {
        int compoundPaddingRight = i2 - this.f6940g.getCompoundPaddingRight();
        return (this.y == null || !z) ? compoundPaddingRight : compoundPaddingRight + (this.z.getMeasuredWidth() - this.z.getPaddingRight());
    }

    private boolean I() {
        return this.h0 != 0;
    }

    private void J() {
        TextView textView = this.t;
        if (textView == null || !this.s) {
            return;
        }
        textView.setText((CharSequence) null);
        this.t.setVisibility(4);
    }

    private boolean L() {
        return this.u0.getVisibility() == 0;
    }

    private boolean P() {
        return this.K == 1 && (Build.VERSION.SDK_INT < 16 || this.f6940g.getMinLines() <= 1);
    }

    private int[] R(CheckableImageButton checkableImageButton) {
        int[] drawableState = getDrawableState();
        int[] drawableState2 = checkableImageButton.getDrawableState();
        int length = drawableState.length;
        int[] iArrCopyOf = Arrays.copyOf(drawableState, drawableState.length + drawableState2.length);
        System.arraycopy(drawableState2, 0, iArrCopyOf, length, drawableState2.length);
        return iArrCopyOf;
    }

    private void S() {
        p();
        a0();
        F0();
        k0();
        h();
        if (this.K != 0) {
            u0();
        }
    }

    private void T() {
        if (A()) {
            RectF rectF = this.T;
            this.I0.p(rectF, this.f6940g.getWidth(), this.f6940g.getGravity());
            l(rectF);
            int i2 = this.M;
            this.J = i2;
            rectF.top = 0.0f;
            rectF.bottom = i2;
            rectF.offset(-getPaddingLeft(), 0.0f);
            ((com.google.android.material.textfield.c) this.F).q0(rectF);
        }
    }

    private static void U(ViewGroup viewGroup, boolean z) {
        int childCount = viewGroup.getChildCount();
        for (int i2 = 0; i2 < childCount; i2++) {
            View childAt = viewGroup.getChildAt(i2);
            childAt.setEnabled(z);
            if (childAt instanceof ViewGroup) {
                U((ViewGroup) childAt, z);
            }
        }
    }

    private void X(CheckableImageButton checkableImageButton, ColorStateList colorStateList) {
        Drawable drawable = checkableImageButton.getDrawable();
        if (checkableImageButton.getDrawable() == null || colorStateList == null || !colorStateList.isStateful()) {
            return;
        }
        int colorForState = colorStateList.getColorForState(R(checkableImageButton), colorStateList.getDefaultColor());
        Drawable drawableMutate = androidx.core.graphics.drawable.a.r(drawable).mutate();
        androidx.core.graphics.drawable.a.o(drawableMutate, ColorStateList.valueOf(colorForState));
        checkableImageButton.setImageDrawable(drawableMutate);
    }

    private void Z() {
        TextView textView = this.t;
        if (textView != null) {
            textView.setVisibility(8);
        }
    }

    private void a0() {
        if (h0()) {
            b0.u0(this.f6940g, this.F);
        }
    }

    private static void b0(CheckableImageButton checkableImageButton, View.OnLongClickListener onLongClickListener) {
        boolean zP = b0.P(checkableImageButton);
        boolean z = onLongClickListener != null;
        boolean z2 = zP || z;
        checkableImageButton.setFocusable(z2);
        checkableImageButton.setClickable(zP);
        checkableImageButton.setPressable(zP);
        checkableImageButton.setLongClickable(z);
        b0.A0(checkableImageButton, z2 ? 1 : 2);
    }

    private static void c0(CheckableImageButton checkableImageButton, View.OnClickListener onClickListener, View.OnLongClickListener onLongClickListener) {
        checkableImageButton.setOnClickListener(onClickListener);
        b0(checkableImageButton, onLongClickListener);
    }

    private static void d0(CheckableImageButton checkableImageButton, View.OnLongClickListener onLongClickListener) {
        checkableImageButton.setOnLongClickListener(onLongClickListener);
        b0(checkableImageButton, onLongClickListener);
    }

    private boolean f0() {
        return (this.u0.getVisibility() == 0 || ((I() && K()) || this.A != null)) && this.f6938e.getMeasuredWidth() > 0;
    }

    private void g() {
        TextView textView = this.t;
        if (textView != null) {
            this.f6936c.addView(textView);
            this.t.setVisibility(0);
        }
    }

    private boolean g0() {
        return !(getStartIconDrawable() == null && this.y == null) && this.f6937d.getMeasuredWidth() > 0;
    }

    private com.google.android.material.textfield.e getEndIconDelegate() {
        com.google.android.material.textfield.e eVar = this.i0.get(this.h0);
        return eVar != null ? eVar : this.i0.get(0);
    }

    private CheckableImageButton getEndIconToUpdateDummyDrawable() {
        if (this.u0.getVisibility() == 0) {
            return this.u0;
        }
        if (I() && K()) {
            return this.j0;
        }
        return null;
    }

    private void h() {
        if (this.f6940g == null || this.K != 1) {
            return;
        }
        if (c.b.a.b.z.c.h(getContext())) {
            EditText editText = this.f6940g;
            b0.D0(editText, b0.I(editText), getResources().getDimensionPixelSize(c.b.a.b.d.s), b0.H(this.f6940g), getResources().getDimensionPixelSize(c.b.a.b.d.r));
        } else if (c.b.a.b.z.c.g(getContext())) {
            EditText editText2 = this.f6940g;
            b0.D0(editText2, b0.I(editText2), getResources().getDimensionPixelSize(c.b.a.b.d.q), b0.H(this.f6940g), getResources().getDimensionPixelSize(c.b.a.b.d.p));
        }
    }

    private boolean h0() {
        EditText editText = this.f6940g;
        return (editText == null || this.F == null || editText.getBackground() != null || this.K == 0) ? false : true;
    }

    private void i0() {
        TextView textView = this.t;
        if (textView == null || !this.s) {
            return;
        }
        textView.setText(this.r);
        this.t.setVisibility(0);
        this.t.bringToFront();
    }

    private void j() {
        c.b.a.b.c0.g gVar = this.F;
        if (gVar == null) {
            return;
        }
        gVar.setShapeAppearanceModel(this.H);
        if (w()) {
            this.F.d0(this.M, this.P);
        }
        int iQ = q();
        this.Q = iQ;
        this.F.X(ColorStateList.valueOf(iQ));
        if (this.h0 == 3) {
            this.f6940g.getBackground().invalidateSelf();
        }
        k();
        invalidate();
    }

    private void j0(boolean z) {
        if (!z || getEndIconDrawable() == null) {
            m();
            return;
        }
        Drawable drawableMutate = androidx.core.graphics.drawable.a.r(getEndIconDrawable()).mutate();
        androidx.core.graphics.drawable.a.n(drawableMutate, this.k.o());
        this.j0.setImageDrawable(drawableMutate);
    }

    private void k() {
        if (this.G == null) {
            return;
        }
        if (x()) {
            this.G.X(ColorStateList.valueOf(this.P));
        }
        invalidate();
    }

    private void k0() {
        if (this.K == 1) {
            if (c.b.a.b.z.c.h(getContext())) {
                this.L = getResources().getDimensionPixelSize(c.b.a.b.d.u);
            } else if (c.b.a.b.z.c.g(getContext())) {
                this.L = getResources().getDimensionPixelSize(c.b.a.b.d.t);
            }
        }
    }

    private void l(RectF rectF) {
        float f2 = rectF.left;
        int i2 = this.I;
        rectF.left = f2 - i2;
        rectF.right += i2;
    }

    private void l0(Rect rect) {
        c.b.a.b.c0.g gVar = this.G;
        if (gVar != null) {
            int i2 = rect.bottom;
            gVar.setBounds(rect.left, i2 - this.O, rect.right, i2);
        }
    }

    private void m() {
        n(this.j0, this.m0, this.l0, this.o0, this.n0);
    }

    private void m0() {
        if (this.o != null) {
            EditText editText = this.f6940g;
            n0(editText == null ? 0 : editText.getText().length());
        }
    }

    private void n(CheckableImageButton checkableImageButton, boolean z, ColorStateList colorStateList, boolean z2, PorterDuff.Mode mode) {
        Drawable drawable = checkableImageButton.getDrawable();
        if (drawable != null && (z || z2)) {
            drawable = androidx.core.graphics.drawable.a.r(drawable).mutate();
            if (z) {
                androidx.core.graphics.drawable.a.o(drawable, colorStateList);
            }
            if (z2) {
                androidx.core.graphics.drawable.a.p(drawable, mode);
            }
        }
        if (checkableImageButton.getDrawable() != drawable) {
            checkableImageButton.setImageDrawable(drawable);
        }
    }

    private void o() {
        n(this.V, this.a0, this.W, this.c0, this.b0);
    }

    private static void o0(Context context, TextView textView, int i2, int i3, boolean z) {
        textView.setContentDescription(context.getString(z ? j.f4070c : j.f4069b, Integer.valueOf(i2), Integer.valueOf(i3)));
    }

    private void p() {
        int i2 = this.K;
        if (i2 == 0) {
            this.F = null;
            this.G = null;
            return;
        }
        if (i2 == 1) {
            this.F = new c.b.a.b.c0.g(this.H);
            this.G = new c.b.a.b.c0.g();
        } else {
            if (i2 != 2) {
                throw new IllegalArgumentException(this.K + " is illegal; only @BoxBackgroundMode constants are supported.");
            }
            if (!this.C || (this.F instanceof com.google.android.material.textfield.c)) {
                this.F = new c.b.a.b.c0.g(this.H);
            } else {
                this.F = new com.google.android.material.textfield.c(this.H);
            }
            this.G = null;
        }
    }

    private void p0() {
        ColorStateList colorStateList;
        ColorStateList colorStateList2;
        TextView textView = this.o;
        if (textView != null) {
            e0(textView, this.n ? this.p : this.q);
            if (!this.n && (colorStateList2 = this.w) != null) {
                this.o.setTextColor(colorStateList2);
            }
            if (!this.n || (colorStateList = this.x) == null) {
                return;
            }
            this.o.setTextColor(colorStateList);
        }
    }

    private int q() {
        return this.K == 1 ? c.b.a.b.s.a.e(c.b.a.b.s.a.d(this, c.b.a.b.b.m, 0), this.Q) : this.Q;
    }

    private void q0() {
        if (!A() || this.H0 || this.J == this.M) {
            return;
        }
        y();
        T();
    }

    private Rect r(Rect rect) {
        if (this.f6940g == null) {
            throw new IllegalStateException();
        }
        Rect rect2 = this.S;
        boolean z = b0.D(this) == 1;
        rect2.bottom = rect.bottom;
        int i2 = this.K;
        if (i2 == 1) {
            rect2.left = G(rect.left, z);
            rect2.top = rect.top + this.L;
            rect2.right = H(rect.right, z);
            return rect2;
        }
        if (i2 != 2) {
            rect2.left = G(rect.left, z);
            rect2.top = getPaddingTop();
            rect2.right = H(rect.right, z);
            return rect2;
        }
        rect2.left = rect.left + this.f6940g.getPaddingLeft();
        rect2.top = rect.top - v();
        rect2.right = rect.right - this.f6940g.getPaddingRight();
        return rect2;
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0062  */
    private boolean r0() {
        boolean z;
        if (this.f6940g == null) {
            return false;
        }
        boolean z2 = true;
        if (g0()) {
            int measuredWidth = this.f6937d.getMeasuredWidth() - this.f6940g.getPaddingLeft();
            if (this.d0 == null || this.e0 != measuredWidth) {
                ColorDrawable colorDrawable = new ColorDrawable();
                this.d0 = colorDrawable;
                this.e0 = measuredWidth;
                colorDrawable.setBounds(0, 0, measuredWidth, 1);
            }
            Drawable[] drawableArrA = androidx.core.widget.j.a(this.f6940g);
            Drawable drawable = drawableArrA[0];
            Drawable drawable2 = this.d0;
            if (drawable != drawable2) {
                androidx.core.widget.j.l(this.f6940g, drawable2, drawableArrA[1], drawableArrA[2], drawableArrA[3]);
                z = true;
            } else {
                z = false;
            }
        } else if (this.d0 != null) {
            Drawable[] drawableArrA2 = androidx.core.widget.j.a(this.f6940g);
            androidx.core.widget.j.l(this.f6940g, null, drawableArrA2[1], drawableArrA2[2], drawableArrA2[3]);
            this.d0 = null;
            z = true;
        } else {
            z = false;
        }
        if (f0()) {
            int measuredWidth2 = this.B.getMeasuredWidth() - this.f6940g.getPaddingRight();
            CheckableImageButton endIconToUpdateDummyDrawable = getEndIconToUpdateDummyDrawable();
            if (endIconToUpdateDummyDrawable != null) {
                measuredWidth2 = measuredWidth2 + endIconToUpdateDummyDrawable.getMeasuredWidth() + b.g.l.k.b((ViewGroup.MarginLayoutParams) endIconToUpdateDummyDrawable.getLayoutParams());
            }
            Drawable[] drawableArrA3 = androidx.core.widget.j.a(this.f6940g);
            Drawable drawable3 = this.p0;
            if (drawable3 == null || this.q0 == measuredWidth2) {
                if (drawable3 == null) {
                    ColorDrawable colorDrawable2 = new ColorDrawable();
                    this.p0 = colorDrawable2;
                    this.q0 = measuredWidth2;
                    colorDrawable2.setBounds(0, 0, measuredWidth2, 1);
                }
                Drawable drawable4 = drawableArrA3[2];
                Drawable drawable5 = this.p0;
                if (drawable4 != drawable5) {
                    this.r0 = drawableArrA3[2];
                    androidx.core.widget.j.l(this.f6940g, drawableArrA3[0], drawableArrA3[1], drawable5, drawableArrA3[3]);
                } else {
                    z2 = z;
                }
            } else {
                this.q0 = measuredWidth2;
                drawable3.setBounds(0, 0, measuredWidth2, 1);
                androidx.core.widget.j.l(this.f6940g, drawableArrA3[0], drawableArrA3[1], this.p0, drawableArrA3[3]);
            }
        } else {
            if (this.p0 == null) {
                return z;
            }
            Drawable[] drawableArrA4 = androidx.core.widget.j.a(this.f6940g);
            if (drawableArrA4[2] == this.p0) {
                androidx.core.widget.j.l(this.f6940g, drawableArrA4[0], drawableArrA4[1], this.r0, drawableArrA4[3]);
            } else {
                z2 = z;
            }
            this.p0 = null;
        }
        return z2;
    }

    private int s(Rect rect, Rect rect2, float f2) {
        return P() ? (int) (rect2.top + f2) : rect.bottom - this.f6940g.getCompoundPaddingBottom();
    }

    private void setEditText(EditText editText) {
        if (this.f6940g != null) {
            throw new IllegalArgumentException("We already have an EditText, can only have one");
        }
        if (this.h0 != 3 && !(editText instanceof TextInputEditText)) {
            Log.i("TextInputLayout", "EditText added is not a TextInputEditText. Please switch to using that class instead.");
        }
        this.f6940g = editText;
        setMinWidth(this.f6942i);
        setMaxWidth(this.j);
        S();
        setTextInputAccessibilityDelegate(new e(this));
        this.I0.g0(this.f6940g.getTypeface());
        this.I0.Y(this.f6940g.getTextSize());
        int gravity = this.f6940g.getGravity();
        this.I0.Q((gravity & (-113)) | 48);
        this.I0.X(gravity);
        this.f6940g.addTextChangedListener(new a());
        if (this.w0 == null) {
            this.w0 = this.f6940g.getHintTextColors();
        }
        if (this.C) {
            if (TextUtils.isEmpty(this.D)) {
                CharSequence hint = this.f6940g.getHint();
                this.f6941h = hint;
                setHint(hint);
                this.f6940g.setHint((CharSequence) null);
            }
            this.E = true;
        }
        if (this.o != null) {
            n0(this.f6940g.getText().length());
        }
        s0();
        this.k.e();
        this.f6937d.bringToFront();
        this.f6938e.bringToFront();
        this.f6939f.bringToFront();
        this.u0.bringToFront();
        B();
        A0();
        D0();
        if (!isEnabled()) {
            editText.setEnabled(false);
        }
        w0(false, true);
    }

    private void setErrorIconVisible(boolean z) {
        this.u0.setVisibility(z ? 0 : 8);
        this.f6939f.setVisibility(z ? 8 : 0);
        D0();
        if (I()) {
            return;
        }
        r0();
    }

    private void setHintInternal(CharSequence charSequence) {
        if (TextUtils.equals(charSequence, this.D)) {
            return;
        }
        this.D = charSequence;
        this.I0.e0(charSequence);
        if (this.H0) {
            return;
        }
        T();
    }

    private void setPlaceholderTextEnabled(boolean z) {
        if (this.s == z) {
            return;
        }
        if (z) {
            d0 d0Var = new d0(getContext());
            this.t = d0Var;
            d0Var.setId(c.b.a.b.f.N);
            b0.s0(this.t, 1);
            setPlaceholderTextAppearance(this.v);
            setPlaceholderTextColor(this.u);
            g();
        } else {
            Z();
            this.t = null;
        }
        this.s = z;
    }

    private int t(Rect rect, float f2) {
        return P() ? (int) (rect.centerY() - (f2 / 2.0f)) : rect.top + this.f6940g.getCompoundPaddingTop();
    }

    private boolean t0() {
        int iMax;
        if (this.f6940g == null || this.f6940g.getMeasuredHeight() >= (iMax = Math.max(this.f6938e.getMeasuredHeight(), this.f6937d.getMeasuredHeight()))) {
            return false;
        }
        this.f6940g.setMinimumHeight(iMax);
        return true;
    }

    private Rect u(Rect rect) {
        if (this.f6940g == null) {
            throw new IllegalStateException();
        }
        Rect rect2 = this.S;
        float fX = this.I0.x();
        rect2.left = rect.left + this.f6940g.getCompoundPaddingLeft();
        rect2.top = t(rect, fX);
        rect2.right = rect.right - this.f6940g.getCompoundPaddingRight();
        rect2.bottom = s(rect, rect2, fX);
        return rect2;
    }

    private void u0() {
        if (this.K != 1) {
            LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) this.f6936c.getLayoutParams();
            int iV = v();
            if (iV != layoutParams.topMargin) {
                layoutParams.topMargin = iV;
                this.f6936c.requestLayout();
            }
        }
    }

    private int v() {
        float fR;
        if (!this.C) {
            return 0;
        }
        int i2 = this.K;
        if (i2 == 0 || i2 == 1) {
            fR = this.I0.r();
        } else {
            if (i2 != 2) {
                return 0;
            }
            fR = this.I0.r() / 2.0f;
        }
        return (int) fR;
    }

    private boolean w() {
        return this.K == 2 && x();
    }

    private void w0(boolean z, boolean z2) {
        ColorStateList colorStateList;
        TextView textView;
        boolean zIsEnabled = isEnabled();
        EditText editText = this.f6940g;
        boolean z3 = (editText == null || TextUtils.isEmpty(editText.getText())) ? false : true;
        EditText editText2 = this.f6940g;
        boolean z4 = editText2 != null && editText2.hasFocus();
        boolean zK = this.k.k();
        ColorStateList colorStateList2 = this.w0;
        if (colorStateList2 != null) {
            this.I0.P(colorStateList2);
            this.I0.W(this.w0);
        }
        if (!zIsEnabled) {
            ColorStateList colorStateList3 = this.w0;
            int colorForState = colorStateList3 != null ? colorStateList3.getColorForState(new int[]{-16842910}, this.G0) : this.G0;
            this.I0.P(ColorStateList.valueOf(colorForState));
            this.I0.W(ColorStateList.valueOf(colorForState));
        } else if (zK) {
            this.I0.P(this.k.p());
        } else if (this.n && (textView = this.o) != null) {
            this.I0.P(textView.getTextColors());
        } else if (z4 && (colorStateList = this.x0) != null) {
            this.I0.P(colorStateList);
        }
        if (z3 || !this.J0 || (isEnabled() && z4)) {
            if (z2 || this.H0) {
                z(z);
                return;
            }
            return;
        }
        if (z2 || !this.H0) {
            F(z);
        }
    }

    private boolean x() {
        return this.M > -1 && this.P != 0;
    }

    private void x0() {
        EditText editText;
        if (this.t == null || (editText = this.f6940g) == null) {
            return;
        }
        this.t.setGravity(editText.getGravity());
        this.t.setPadding(this.f6940g.getCompoundPaddingLeft(), this.f6940g.getCompoundPaddingTop(), this.f6940g.getCompoundPaddingRight(), this.f6940g.getCompoundPaddingBottom());
    }

    private void y() {
        if (A()) {
            ((com.google.android.material.textfield.c) this.F).n0();
        }
    }

    private void y0() {
        EditText editText = this.f6940g;
        z0(editText == null ? 0 : editText.getText().length());
    }

    private void z(boolean z) {
        ValueAnimator valueAnimator = this.L0;
        if (valueAnimator != null && valueAnimator.isRunning()) {
            this.L0.cancel();
        }
        if (z && this.K0) {
            i(1.0f);
        } else {
            this.I0.a0(1.0f);
        }
        this.H0 = false;
        if (A()) {
            T();
        }
        y0();
        B0();
        E0();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void z0(int i2) {
        if (i2 != 0 || this.H0) {
            J();
        } else {
            i0();
        }
    }

    void F0() {
        TextView textView;
        EditText editText;
        EditText editText2;
        if (this.F == null || this.K == 0) {
            return;
        }
        boolean z = false;
        boolean z2 = isFocused() || ((editText2 = this.f6940g) != null && editText2.hasFocus());
        boolean z3 = isHovered() || ((editText = this.f6940g) != null && editText.isHovered());
        if (!isEnabled()) {
            this.P = this.G0;
        } else if (this.k.k()) {
            if (this.B0 != null) {
                C0(z2, z3);
            } else {
                this.P = this.k.o();
            }
        } else if (!this.n || (textView = this.o) == null) {
            if (z2) {
                this.P = this.A0;
            } else if (z3) {
                this.P = this.z0;
            } else {
                this.P = this.y0;
            }
        } else if (this.B0 != null) {
            C0(z2, z3);
        } else {
            this.P = textView.getCurrentTextColor();
        }
        if (getErrorIconDrawable() != null && this.k.x() && this.k.k()) {
            z = true;
        }
        setErrorIconVisible(z);
        W();
        Y();
        V();
        if (getEndIconDelegate().d()) {
            j0(this.k.k());
        }
        if (z2 && isEnabled()) {
            this.M = this.O;
        } else {
            this.M = this.N;
        }
        if (this.K == 2) {
            q0();
        }
        if (this.K == 1) {
            if (!isEnabled()) {
                this.Q = this.D0;
            } else if (z3 && !z2) {
                this.Q = this.F0;
            } else if (z2) {
                this.Q = this.E0;
            } else {
                this.Q = this.C0;
            }
        }
        j();
    }

    public boolean K() {
        return this.f6939f.getVisibility() == 0 && this.j0.getVisibility() == 0;
    }

    public boolean M() {
        return this.k.y();
    }

    final boolean N() {
        return this.H0;
    }

    public boolean O() {
        return this.E;
    }

    public boolean Q() {
        return this.V.getVisibility() == 0;
    }

    public void V() {
        X(this.j0, this.l0);
    }

    public void W() {
        X(this.u0, this.v0);
    }

    public void Y() {
        X(this.V, this.W);
    }

    @Override // android.view.ViewGroup
    public void addView(View view, int i2, ViewGroup.LayoutParams layoutParams) {
        if (!(view instanceof EditText)) {
            super.addView(view, i2, layoutParams);
            return;
        }
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(layoutParams);
        layoutParams2.gravity = (layoutParams2.gravity & (-113)) | 16;
        this.f6936c.addView(view, layoutParams2);
        this.f6936c.setLayoutParams(layoutParams);
        u0();
        setEditText((EditText) view);
    }

    @Override // android.view.ViewGroup, android.view.View
    @TargetApi(26)
    public void dispatchProvideAutofillStructure(ViewStructure viewStructure, int i2) {
        EditText editText = this.f6940g;
        if (editText == null) {
            super.dispatchProvideAutofillStructure(viewStructure, i2);
            return;
        }
        if (this.f6941h != null) {
            boolean z = this.E;
            this.E = false;
            CharSequence hint = editText.getHint();
            this.f6940g.setHint(this.f6941h);
            try {
                super.dispatchProvideAutofillStructure(viewStructure, i2);
                return;
            } finally {
                this.f6940g.setHint(hint);
                this.E = z;
            }
        }
        viewStructure.setAutofillId(getAutofillId());
        onProvideAutofillStructure(viewStructure, i2);
        onProvideAutofillVirtualStructure(viewStructure, i2);
        viewStructure.setChildCount(this.f6936c.getChildCount());
        for (int i3 = 0; i3 < this.f6936c.getChildCount(); i3++) {
            View childAt = this.f6936c.getChildAt(i3);
            ViewStructure viewStructureNewChild = viewStructure.newChild(i3);
            childAt.dispatchProvideAutofillStructure(viewStructureNewChild, i2);
            if (childAt == this.f6940g) {
                viewStructureNewChild.setHint(getHint());
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchRestoreInstanceState(SparseArray<Parcelable> sparseArray) {
        this.N0 = true;
        super.dispatchRestoreInstanceState(sparseArray);
        this.N0 = false;
    }

    @Override // android.view.View
    public void draw(Canvas canvas) {
        super.draw(canvas);
        E(canvas);
        D(canvas);
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void drawableStateChanged() {
        if (this.M0) {
            return;
        }
        this.M0 = true;
        super.drawableStateChanged();
        int[] drawableState = getDrawableState();
        com.google.android.material.internal.a aVar = this.I0;
        boolean zD0 = aVar != null ? aVar.d0(drawableState) | false : false;
        if (this.f6940g != null) {
            v0(b0.U(this) && isEnabled());
        }
        s0();
        F0();
        if (zD0) {
            invalidate();
        }
        this.M0 = false;
    }

    public void e(f fVar) {
        this.g0.add(fVar);
        if (this.f6940g != null) {
            fVar.a(this);
        }
    }

    void e0(TextView textView, int i2) {
        boolean z = true;
        try {
            androidx.core.widget.j.q(textView, i2);
            if (Build.VERSION.SDK_INT < 23 || textView.getTextColors().getDefaultColor() != -65281) {
                z = false;
            }
        } catch (Exception unused) {
        }
        if (z) {
            androidx.core.widget.j.q(textView, k.f4077a);
            textView.setTextColor(androidx.core.content.a.c(getContext(), c.b.a.b.c.f3935a));
        }
    }

    public void f(g gVar) {
        this.k0.add(gVar);
    }

    @Override // android.widget.LinearLayout, android.view.View
    public int getBaseline() {
        EditText editText = this.f6940g;
        return editText != null ? editText.getBaseline() + getPaddingTop() + v() : super.getBaseline();
    }

    c.b.a.b.c0.g getBoxBackground() {
        int i2 = this.K;
        if (i2 == 1 || i2 == 2) {
            return this.F;
        }
        throw new IllegalStateException();
    }

    public int getBoxBackgroundColor() {
        return this.Q;
    }

    public int getBoxBackgroundMode() {
        return this.K;
    }

    public float getBoxCornerRadiusBottomEnd() {
        return this.F.s();
    }

    public float getBoxCornerRadiusBottomStart() {
        return this.F.t();
    }

    public float getBoxCornerRadiusTopEnd() {
        return this.F.G();
    }

    public float getBoxCornerRadiusTopStart() {
        return this.F.F();
    }

    public int getBoxStrokeColor() {
        return this.A0;
    }

    public ColorStateList getBoxStrokeErrorColor() {
        return this.B0;
    }

    public int getBoxStrokeWidth() {
        return this.N;
    }

    public int getBoxStrokeWidthFocused() {
        return this.O;
    }

    public int getCounterMaxLength() {
        return this.m;
    }

    CharSequence getCounterOverflowDescription() {
        TextView textView;
        if (this.l && this.n && (textView = this.o) != null) {
            return textView.getContentDescription();
        }
        return null;
    }

    public ColorStateList getCounterOverflowTextColor() {
        return this.w;
    }

    public ColorStateList getCounterTextColor() {
        return this.w;
    }

    public ColorStateList getDefaultHintTextColor() {
        return this.w0;
    }

    public EditText getEditText() {
        return this.f6940g;
    }

    public CharSequence getEndIconContentDescription() {
        return this.j0.getContentDescription();
    }

    public Drawable getEndIconDrawable() {
        return this.j0.getDrawable();
    }

    public int getEndIconMode() {
        return this.h0;
    }

    CheckableImageButton getEndIconView() {
        return this.j0;
    }

    public CharSequence getError() {
        if (this.k.x()) {
            return this.k.n();
        }
        return null;
    }

    public CharSequence getErrorContentDescription() {
        return this.k.m();
    }

    public int getErrorCurrentTextColors() {
        return this.k.o();
    }

    public Drawable getErrorIconDrawable() {
        return this.u0.getDrawable();
    }

    final int getErrorTextCurrentColor() {
        return this.k.o();
    }

    public CharSequence getHelperText() {
        if (this.k.y()) {
            return this.k.q();
        }
        return null;
    }

    public int getHelperTextCurrentTextColor() {
        return this.k.r();
    }

    public CharSequence getHint() {
        if (this.C) {
            return this.D;
        }
        return null;
    }

    final float getHintCollapsedTextHeight() {
        return this.I0.r();
    }

    final int getHintCurrentCollapsedTextColor() {
        return this.I0.u();
    }

    public ColorStateList getHintTextColor() {
        return this.x0;
    }

    public int getMaxWidth() {
        return this.j;
    }

    public int getMinWidth() {
        return this.f6942i;
    }

    @Deprecated
    public CharSequence getPasswordVisibilityToggleContentDescription() {
        return this.j0.getContentDescription();
    }

    @Deprecated
    public Drawable getPasswordVisibilityToggleDrawable() {
        return this.j0.getDrawable();
    }

    public CharSequence getPlaceholderText() {
        if (this.s) {
            return this.r;
        }
        return null;
    }

    public int getPlaceholderTextAppearance() {
        return this.v;
    }

    public ColorStateList getPlaceholderTextColor() {
        return this.u;
    }

    public CharSequence getPrefixText() {
        return this.y;
    }

    public ColorStateList getPrefixTextColor() {
        return this.z.getTextColors();
    }

    public TextView getPrefixTextView() {
        return this.z;
    }

    public CharSequence getStartIconContentDescription() {
        return this.V.getContentDescription();
    }

    public Drawable getStartIconDrawable() {
        return this.V.getDrawable();
    }

    public CharSequence getSuffixText() {
        return this.A;
    }

    public ColorStateList getSuffixTextColor() {
        return this.B.getTextColors();
    }

    public TextView getSuffixTextView() {
        return this.B;
    }

    public Typeface getTypeface() {
        return this.U;
    }

    void i(float f2) {
        if (this.I0.y() == f2) {
            return;
        }
        if (this.L0 == null) {
            ValueAnimator valueAnimator = new ValueAnimator();
            this.L0 = valueAnimator;
            valueAnimator.setInterpolator(c.b.a.b.m.a.f4096b);
            this.L0.setDuration(167L);
            this.L0.addUpdateListener(new d());
        }
        this.L0.setFloatValues(this.I0.y(), f2);
        this.L0.start();
    }

    void n0(int i2) {
        boolean z = this.n;
        int i3 = this.m;
        if (i3 == -1) {
            this.o.setText(String.valueOf(i2));
            this.o.setContentDescription(null);
            this.n = false;
        } else {
            this.n = i2 > i3;
            o0(getContext(), this.o, i2, this.m, this.n);
            if (z != this.n) {
                p0();
            }
            this.o.setText(b.g.j.a.c().j(getContext().getString(j.f4071d, Integer.valueOf(i2), Integer.valueOf(this.m))));
        }
        if (this.f6940g == null || z == this.n) {
            return;
        }
        v0(false);
        F0();
        s0();
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i2, int i3, int i4, int i5) {
        super.onLayout(z, i2, i3, i4, i5);
        EditText editText = this.f6940g;
        if (editText != null) {
            Rect rect = this.R;
            com.google.android.material.internal.c.a(this, editText, rect);
            l0(rect);
            if (this.C) {
                this.I0.Y(this.f6940g.getTextSize());
                int gravity = this.f6940g.getGravity();
                this.I0.Q((gravity & (-113)) | 48);
                this.I0.X(gravity);
                this.I0.M(r(rect));
                this.I0.U(u(rect));
                this.I0.I();
                if (!A() || this.H0) {
                    return;
                }
                T();
            }
        }
    }

    @Override // android.widget.LinearLayout, android.view.View
    protected void onMeasure(int i2, int i3) {
        super.onMeasure(i2, i3);
        boolean zT0 = t0();
        boolean zR0 = r0();
        if (zT0 || zR0) {
            this.f6940g.post(new c());
        }
        x0();
        A0();
        D0();
    }

    @Override // android.view.View
    protected void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof h)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        h hVar = (h) parcelable;
        super.onRestoreInstanceState(hVar.j());
        setError(hVar.f6948d);
        if (hVar.f6949e) {
            this.j0.post(new b());
        }
        setHint(hVar.f6950f);
        setHelperText(hVar.f6951g);
        setPlaceholderText(hVar.f6952h);
        requestLayout();
    }

    @Override // android.view.View
    public Parcelable onSaveInstanceState() {
        h hVar = new h(super.onSaveInstanceState());
        if (this.k.k()) {
            hVar.f6948d = getError();
        }
        hVar.f6949e = I() && this.j0.isChecked();
        hVar.f6950f = getHint();
        hVar.f6951g = getHelperText();
        hVar.f6952h = getPlaceholderText();
        return hVar;
    }

    void s0() {
        Drawable background;
        TextView textView;
        EditText editText = this.f6940g;
        if (editText == null || this.K != 0 || (background = editText.getBackground()) == null) {
            return;
        }
        if (i0.a(background)) {
            background = background.mutate();
        }
        if (this.k.k()) {
            background.setColorFilter(androidx.appcompat.widget.k.e(this.k.o(), PorterDuff.Mode.SRC_IN));
        } else if (this.n && (textView = this.o) != null) {
            background.setColorFilter(androidx.appcompat.widget.k.e(textView.getCurrentTextColor(), PorterDuff.Mode.SRC_IN));
        } else {
            androidx.core.graphics.drawable.a.c(background);
            this.f6940g.refreshDrawableState();
        }
    }

    public void setBoxBackgroundColor(int i2) {
        if (this.Q != i2) {
            this.Q = i2;
            this.C0 = i2;
            this.E0 = i2;
            this.F0 = i2;
            j();
        }
    }

    public void setBoxBackgroundColorResource(int i2) {
        setBoxBackgroundColor(androidx.core.content.a.c(getContext(), i2));
    }

    public void setBoxBackgroundColorStateList(ColorStateList colorStateList) {
        int defaultColor = colorStateList.getDefaultColor();
        this.C0 = defaultColor;
        this.Q = defaultColor;
        this.D0 = colorStateList.getColorForState(new int[]{-16842910}, -1);
        this.E0 = colorStateList.getColorForState(new int[]{R.attr.state_focused, R.attr.state_enabled}, -1);
        this.F0 = colorStateList.getColorForState(new int[]{R.attr.state_hovered, R.attr.state_enabled}, -1);
        j();
    }

    public void setBoxBackgroundMode(int i2) {
        if (i2 == this.K) {
            return;
        }
        this.K = i2;
        if (this.f6940g != null) {
            S();
        }
    }

    public void setBoxStrokeColor(int i2) {
        if (this.A0 != i2) {
            this.A0 = i2;
            F0();
        }
    }

    public void setBoxStrokeColorStateList(ColorStateList colorStateList) {
        if (colorStateList.isStateful()) {
            this.y0 = colorStateList.getDefaultColor();
            this.G0 = colorStateList.getColorForState(new int[]{-16842910}, -1);
            this.z0 = colorStateList.getColorForState(new int[]{R.attr.state_hovered, R.attr.state_enabled}, -1);
            this.A0 = colorStateList.getColorForState(new int[]{R.attr.state_focused, R.attr.state_enabled}, -1);
        } else if (this.A0 != colorStateList.getDefaultColor()) {
            this.A0 = colorStateList.getDefaultColor();
        }
        F0();
    }

    public void setBoxStrokeErrorColor(ColorStateList colorStateList) {
        if (this.B0 != colorStateList) {
            this.B0 = colorStateList;
            F0();
        }
    }

    public void setBoxStrokeWidth(int i2) {
        this.N = i2;
        F0();
    }

    public void setBoxStrokeWidthFocused(int i2) {
        this.O = i2;
        F0();
    }

    public void setBoxStrokeWidthFocusedResource(int i2) {
        setBoxStrokeWidthFocused(getResources().getDimensionPixelSize(i2));
    }

    public void setBoxStrokeWidthResource(int i2) {
        setBoxStrokeWidth(getResources().getDimensionPixelSize(i2));
    }

    public void setCounterEnabled(boolean z) {
        if (this.l != z) {
            if (z) {
                d0 d0Var = new d0(getContext());
                this.o = d0Var;
                d0Var.setId(c.b.a.b.f.K);
                Typeface typeface = this.U;
                if (typeface != null) {
                    this.o.setTypeface(typeface);
                }
                this.o.setMaxLines(1);
                this.k.d(this.o, 2);
                b.g.l.k.d((ViewGroup.MarginLayoutParams) this.o.getLayoutParams(), getResources().getDimensionPixelOffset(c.b.a.b.d.c0));
                p0();
                m0();
            } else {
                this.k.z(this.o, 2);
                this.o = null;
            }
            this.l = z;
        }
    }

    public void setCounterMaxLength(int i2) {
        if (this.m != i2) {
            if (i2 > 0) {
                this.m = i2;
            } else {
                this.m = -1;
            }
            if (this.l) {
                m0();
            }
        }
    }

    public void setCounterOverflowTextAppearance(int i2) {
        if (this.p != i2) {
            this.p = i2;
            p0();
        }
    }

    public void setCounterOverflowTextColor(ColorStateList colorStateList) {
        if (this.x != colorStateList) {
            this.x = colorStateList;
            p0();
        }
    }

    public void setCounterTextAppearance(int i2) {
        if (this.q != i2) {
            this.q = i2;
            p0();
        }
    }

    public void setCounterTextColor(ColorStateList colorStateList) {
        if (this.w != colorStateList) {
            this.w = colorStateList;
            p0();
        }
    }

    public void setDefaultHintTextColor(ColorStateList colorStateList) {
        this.w0 = colorStateList;
        this.x0 = colorStateList;
        if (this.f6940g != null) {
            v0(false);
        }
    }

    @Override // android.view.View
    public void setEnabled(boolean z) {
        U(this, z);
        super.setEnabled(z);
    }

    public void setEndIconActivated(boolean z) {
        this.j0.setActivated(z);
    }

    public void setEndIconCheckable(boolean z) {
        this.j0.setCheckable(z);
    }

    public void setEndIconContentDescription(int i2) {
        setEndIconContentDescription(i2 != 0 ? getResources().getText(i2) : null);
    }

    public void setEndIconDrawable(int i2) {
        setEndIconDrawable(i2 != 0 ? b.a.k.a.a.b(getContext(), i2) : null);
    }

    public void setEndIconMode(int i2) {
        int i3 = this.h0;
        this.h0 = i2;
        C(i3);
        setEndIconVisible(i2 != 0);
        if (getEndIconDelegate().b(this.K)) {
            getEndIconDelegate().a();
            m();
            return;
        }
        throw new IllegalStateException("The current box background mode " + this.K + " is not supported by the end icon mode " + i2);
    }

    public void setEndIconOnClickListener(View.OnClickListener onClickListener) {
        c0(this.j0, onClickListener, this.s0);
    }

    public void setEndIconOnLongClickListener(View.OnLongClickListener onLongClickListener) {
        this.s0 = onLongClickListener;
        d0(this.j0, onLongClickListener);
    }

    public void setEndIconTintList(ColorStateList colorStateList) {
        if (this.l0 != colorStateList) {
            this.l0 = colorStateList;
            this.m0 = true;
            m();
        }
    }

    public void setEndIconTintMode(PorterDuff.Mode mode) {
        if (this.n0 != mode) {
            this.n0 = mode;
            this.o0 = true;
            m();
        }
    }

    public void setEndIconVisible(boolean z) {
        if (K() != z) {
            this.j0.setVisibility(z ? 0 : 8);
            D0();
            r0();
        }
    }

    public void setError(CharSequence charSequence) {
        if (!this.k.x()) {
            if (TextUtils.isEmpty(charSequence)) {
                return;
            } else {
                setErrorEnabled(true);
            }
        }
        if (TextUtils.isEmpty(charSequence)) {
            this.k.t();
        } else {
            this.k.M(charSequence);
        }
    }

    public void setErrorContentDescription(CharSequence charSequence) {
        this.k.B(charSequence);
    }

    public void setErrorEnabled(boolean z) {
        this.k.C(z);
    }

    public void setErrorIconDrawable(int i2) {
        setErrorIconDrawable(i2 != 0 ? b.a.k.a.a.b(getContext(), i2) : null);
        W();
    }

    public void setErrorIconOnClickListener(View.OnClickListener onClickListener) {
        c0(this.u0, onClickListener, this.t0);
    }

    public void setErrorIconOnLongClickListener(View.OnLongClickListener onLongClickListener) {
        this.t0 = onLongClickListener;
        d0(this.u0, onLongClickListener);
    }

    public void setErrorIconTintList(ColorStateList colorStateList) {
        this.v0 = colorStateList;
        Drawable drawable = this.u0.getDrawable();
        if (drawable != null) {
            drawable = androidx.core.graphics.drawable.a.r(drawable).mutate();
            androidx.core.graphics.drawable.a.o(drawable, colorStateList);
        }
        if (this.u0.getDrawable() != drawable) {
            this.u0.setImageDrawable(drawable);
        }
    }

    public void setErrorIconTintMode(PorterDuff.Mode mode) {
        Drawable drawable = this.u0.getDrawable();
        if (drawable != null) {
            drawable = androidx.core.graphics.drawable.a.r(drawable).mutate();
            androidx.core.graphics.drawable.a.p(drawable, mode);
        }
        if (this.u0.getDrawable() != drawable) {
            this.u0.setImageDrawable(drawable);
        }
    }

    public void setErrorTextAppearance(int i2) {
        this.k.D(i2);
    }

    public void setErrorTextColor(ColorStateList colorStateList) {
        this.k.E(colorStateList);
    }

    public void setExpandedHintEnabled(boolean z) {
        if (this.J0 != z) {
            this.J0 = z;
            v0(false);
        }
    }

    public void setHelperText(CharSequence charSequence) {
        if (TextUtils.isEmpty(charSequence)) {
            if (M()) {
                setHelperTextEnabled(false);
            }
        } else {
            if (!M()) {
                setHelperTextEnabled(true);
            }
            this.k.N(charSequence);
        }
    }

    public void setHelperTextColor(ColorStateList colorStateList) {
        this.k.H(colorStateList);
    }

    public void setHelperTextEnabled(boolean z) {
        this.k.G(z);
    }

    public void setHelperTextTextAppearance(int i2) {
        this.k.F(i2);
    }

    public void setHint(CharSequence charSequence) {
        if (this.C) {
            setHintInternal(charSequence);
            sendAccessibilityEvent(2048);
        }
    }

    public void setHintAnimationEnabled(boolean z) {
        this.K0 = z;
    }

    public void setHintEnabled(boolean z) {
        if (z != this.C) {
            this.C = z;
            if (z) {
                CharSequence hint = this.f6940g.getHint();
                if (!TextUtils.isEmpty(hint)) {
                    if (TextUtils.isEmpty(this.D)) {
                        setHint(hint);
                    }
                    this.f6940g.setHint((CharSequence) null);
                }
                this.E = true;
            } else {
                this.E = false;
                if (!TextUtils.isEmpty(this.D) && TextUtils.isEmpty(this.f6940g.getHint())) {
                    this.f6940g.setHint(this.D);
                }
                setHintInternal(null);
            }
            if (this.f6940g != null) {
                u0();
            }
        }
    }

    public void setHintTextAppearance(int i2) {
        this.I0.N(i2);
        this.x0 = this.I0.q();
        if (this.f6940g != null) {
            v0(false);
            u0();
        }
    }

    public void setHintTextColor(ColorStateList colorStateList) {
        if (this.x0 != colorStateList) {
            if (this.w0 == null) {
                this.I0.P(colorStateList);
            }
            this.x0 = colorStateList;
            if (this.f6940g != null) {
                v0(false);
            }
        }
    }

    public void setMaxWidth(int i2) {
        this.j = i2;
        EditText editText = this.f6940g;
        if (editText == null || i2 == -1) {
            return;
        }
        editText.setMaxWidth(i2);
    }

    public void setMaxWidthResource(int i2) {
        setMaxWidth(getContext().getResources().getDimensionPixelSize(i2));
    }

    public void setMinWidth(int i2) {
        this.f6942i = i2;
        EditText editText = this.f6940g;
        if (editText == null || i2 == -1) {
            return;
        }
        editText.setMinWidth(i2);
    }

    public void setMinWidthResource(int i2) {
        setMinWidth(getContext().getResources().getDimensionPixelSize(i2));
    }

    @Deprecated
    public void setPasswordVisibilityToggleContentDescription(int i2) {
        setPasswordVisibilityToggleContentDescription(i2 != 0 ? getResources().getText(i2) : null);
    }

    @Deprecated
    public void setPasswordVisibilityToggleDrawable(int i2) {
        setPasswordVisibilityToggleDrawable(i2 != 0 ? b.a.k.a.a.b(getContext(), i2) : null);
    }

    @Deprecated
    public void setPasswordVisibilityToggleEnabled(boolean z) {
        if (z && this.h0 != 1) {
            setEndIconMode(1);
        } else {
            if (z) {
                return;
            }
            setEndIconMode(0);
        }
    }

    @Deprecated
    public void setPasswordVisibilityToggleTintList(ColorStateList colorStateList) {
        this.l0 = colorStateList;
        this.m0 = true;
        m();
    }

    @Deprecated
    public void setPasswordVisibilityToggleTintMode(PorterDuff.Mode mode) {
        this.n0 = mode;
        this.o0 = true;
        m();
    }

    public void setPlaceholderText(CharSequence charSequence) {
        if (this.s && TextUtils.isEmpty(charSequence)) {
            setPlaceholderTextEnabled(false);
        } else {
            if (!this.s) {
                setPlaceholderTextEnabled(true);
            }
            this.r = charSequence;
        }
        y0();
    }

    public void setPlaceholderTextAppearance(int i2) {
        this.v = i2;
        TextView textView = this.t;
        if (textView != null) {
            androidx.core.widget.j.q(textView, i2);
        }
    }

    public void setPlaceholderTextColor(ColorStateList colorStateList) {
        if (this.u != colorStateList) {
            this.u = colorStateList;
            TextView textView = this.t;
            if (textView == null || colorStateList == null) {
                return;
            }
            textView.setTextColor(colorStateList);
        }
    }

    public void setPrefixText(CharSequence charSequence) {
        this.y = TextUtils.isEmpty(charSequence) ? null : charSequence;
        this.z.setText(charSequence);
        B0();
    }

    public void setPrefixTextAppearance(int i2) {
        androidx.core.widget.j.q(this.z, i2);
    }

    public void setPrefixTextColor(ColorStateList colorStateList) {
        this.z.setTextColor(colorStateList);
    }

    public void setStartIconCheckable(boolean z) {
        this.V.setCheckable(z);
    }

    public void setStartIconContentDescription(int i2) {
        setStartIconContentDescription(i2 != 0 ? getResources().getText(i2) : null);
    }

    public void setStartIconDrawable(int i2) {
        setStartIconDrawable(i2 != 0 ? b.a.k.a.a.b(getContext(), i2) : null);
    }

    public void setStartIconOnClickListener(View.OnClickListener onClickListener) {
        c0(this.V, onClickListener, this.f0);
    }

    public void setStartIconOnLongClickListener(View.OnLongClickListener onLongClickListener) {
        this.f0 = onLongClickListener;
        d0(this.V, onLongClickListener);
    }

    public void setStartIconTintList(ColorStateList colorStateList) {
        if (this.W != colorStateList) {
            this.W = colorStateList;
            this.a0 = true;
            o();
        }
    }

    public void setStartIconTintMode(PorterDuff.Mode mode) {
        if (this.b0 != mode) {
            this.b0 = mode;
            this.c0 = true;
            o();
        }
    }

    public void setStartIconVisible(boolean z) {
        if (Q() != z) {
            this.V.setVisibility(z ? 0 : 8);
            A0();
            r0();
        }
    }

    public void setSuffixText(CharSequence charSequence) {
        this.A = TextUtils.isEmpty(charSequence) ? null : charSequence;
        this.B.setText(charSequence);
        E0();
    }

    public void setSuffixTextAppearance(int i2) {
        androidx.core.widget.j.q(this.B, i2);
    }

    public void setSuffixTextColor(ColorStateList colorStateList) {
        this.B.setTextColor(colorStateList);
    }

    public void setTextInputAccessibilityDelegate(e eVar) {
        EditText editText = this.f6940g;
        if (editText != null) {
            b0.q0(editText, eVar);
        }
    }

    public void setTypeface(Typeface typeface) {
        if (typeface != this.U) {
            this.U = typeface;
            this.I0.g0(typeface);
            this.k.J(typeface);
            TextView textView = this.o;
            if (textView != null) {
                textView.setTypeface(typeface);
            }
        }
    }

    void v0(boolean z) {
        w0(z, false);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v158 */
    /* JADX WARN: Type inference failed for: r2v46 */
    /* JADX WARN: Type inference failed for: r2v47, types: [boolean, int] */
    public TextInputLayout(Context context, AttributeSet attributeSet, int i2) {
        int i3;
        ?? r2;
        int i4;
        int i5 = f6935b;
        super(com.google.android.material.theme.a.a.c(context, attributeSet, i2, i5), attributeSet, i2);
        this.f6942i = -1;
        this.j = -1;
        this.k = new com.google.android.material.textfield.f(this);
        this.R = new Rect();
        this.S = new Rect();
        this.T = new RectF();
        this.g0 = new LinkedHashSet<>();
        this.h0 = 0;
        this.i0 = new SparseArray<>();
        this.k0 = new LinkedHashSet<>();
        com.google.android.material.internal.a aVar = new com.google.android.material.internal.a(this);
        this.I0 = aVar;
        Context context2 = getContext();
        setOrientation(1);
        setWillNotDraw(false);
        setAddStatesFromChildren(true);
        FrameLayout frameLayout = new FrameLayout(context2);
        this.f6936c = frameLayout;
        frameLayout.setAddStatesFromChildren(true);
        addView(frameLayout);
        LinearLayout linearLayout = new LinearLayout(context2);
        this.f6937d = linearLayout;
        linearLayout.setOrientation(0);
        linearLayout.setLayoutParams(new FrameLayout.LayoutParams(-2, -1, 8388611));
        frameLayout.addView(linearLayout);
        LinearLayout linearLayout2 = new LinearLayout(context2);
        this.f6938e = linearLayout2;
        linearLayout2.setOrientation(0);
        linearLayout2.setLayoutParams(new FrameLayout.LayoutParams(-2, -1, 8388613));
        frameLayout.addView(linearLayout2);
        FrameLayout frameLayout2 = new FrameLayout(context2);
        this.f6939f = frameLayout2;
        frameLayout2.setLayoutParams(new FrameLayout.LayoutParams(-2, -1));
        TimeInterpolator timeInterpolator = c.b.a.b.m.a.f4095a;
        aVar.f0(timeInterpolator);
        aVar.c0(timeInterpolator);
        aVar.Q(8388659);
        int[] iArr = l.d6;
        int i6 = l.y6;
        int i7 = l.w6;
        int i8 = l.L6;
        int i9 = l.Q6;
        int i10 = l.U6;
        b1 b1VarI = p.i(context2, attributeSet, iArr, i2, i5, i6, i7, i8, i9, i10);
        this.C = b1VarI.a(l.T6, true);
        setHint(b1VarI.p(l.i6));
        this.K0 = b1VarI.a(l.S6, true);
        this.J0 = b1VarI.a(l.N6, true);
        int i11 = l.h6;
        if (b1VarI.s(i11)) {
            setMinWidth(b1VarI.f(i11, -1));
        }
        int i12 = l.g6;
        if (b1VarI.s(i12)) {
            setMaxWidth(b1VarI.f(i12, -1));
        }
        this.H = c.b.a.b.c0.k.e(context2, attributeSet, i2, i5).m();
        this.I = context2.getResources().getDimensionPixelOffset(c.b.a.b.d.Z);
        this.L = b1VarI.e(l.l6, 0);
        this.N = b1VarI.f(l.s6, context2.getResources().getDimensionPixelSize(c.b.a.b.d.a0));
        this.O = b1VarI.f(l.t6, context2.getResources().getDimensionPixelSize(c.b.a.b.d.b0));
        this.M = this.N;
        float fD = b1VarI.d(l.p6, -1.0f);
        float fD2 = b1VarI.d(l.o6, -1.0f);
        float fD3 = b1VarI.d(l.m6, -1.0f);
        float fD4 = b1VarI.d(l.n6, -1.0f);
        c.b.a.b.c0.k.b bVarV = this.H.v();
        if (fD >= 0.0f) {
            bVarV.A(fD);
        }
        if (fD2 >= 0.0f) {
            bVarV.E(fD2);
        }
        if (fD3 >= 0.0f) {
            bVarV.w(fD3);
        }
        if (fD4 >= 0.0f) {
            bVarV.s(fD4);
        }
        this.H = bVarV.m();
        ColorStateList colorStateListB = c.b.a.b.z.c.b(context2, b1VarI, l.j6);
        if (colorStateListB != null) {
            int defaultColor = colorStateListB.getDefaultColor();
            this.C0 = defaultColor;
            this.Q = defaultColor;
            if (colorStateListB.isStateful()) {
                this.D0 = colorStateListB.getColorForState(new int[]{-16842910}, -1);
                i3 = 2;
                this.E0 = colorStateListB.getColorForState(new int[]{R.attr.state_focused, R.attr.state_enabled}, -1);
                this.F0 = colorStateListB.getColorForState(new int[]{R.attr.state_hovered, R.attr.state_enabled}, -1);
            } else {
                i3 = 2;
                this.E0 = this.C0;
                ColorStateList colorStateListA = b.a.k.a.a.a(context2, c.b.a.b.c.f3941g);
                this.D0 = colorStateListA.getColorForState(new int[]{-16842910}, -1);
                this.F0 = colorStateListA.getColorForState(new int[]{R.attr.state_hovered}, -1);
            }
        } else {
            i3 = 2;
            this.Q = 0;
            this.C0 = 0;
            this.D0 = 0;
            this.E0 = 0;
            this.F0 = 0;
        }
        int i13 = l.f6;
        if (b1VarI.s(i13)) {
            ColorStateList colorStateListC = b1VarI.c(i13);
            this.x0 = colorStateListC;
            this.w0 = colorStateListC;
        }
        int i14 = l.q6;
        ColorStateList colorStateListB2 = c.b.a.b.z.c.b(context2, b1VarI, i14);
        this.A0 = b1VarI.b(i14, 0);
        this.y0 = androidx.core.content.a.c(context2, c.b.a.b.c.f3942h);
        this.G0 = androidx.core.content.a.c(context2, c.b.a.b.c.f3943i);
        this.z0 = androidx.core.content.a.c(context2, c.b.a.b.c.j);
        if (colorStateListB2 != null) {
            setBoxStrokeColorStateList(colorStateListB2);
        }
        int i15 = l.r6;
        if (b1VarI.s(i15)) {
            setBoxStrokeErrorColor(c.b.a.b.z.c.b(context2, b1VarI, i15));
        }
        if (b1VarI.n(i10, -1) != -1) {
            r2 = 0;
            setHintTextAppearance(b1VarI.n(i10, 0));
        } else {
            r2 = 0;
        }
        int iN = b1VarI.n(i8, r2);
        CharSequence charSequenceP = b1VarI.p(l.G6);
        boolean zA = b1VarI.a(l.H6, r2);
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(getContext());
        int i16 = c.b.a.b.h.f4066i;
        CheckableImageButton checkableImageButton = (CheckableImageButton) layoutInflaterFrom.inflate(i16, linearLayout2, (boolean) r2);
        this.u0 = checkableImageButton;
        checkableImageButton.setId(c.b.a.b.f.J);
        checkableImageButton.setVisibility(8);
        if (c.b.a.b.z.c.g(context2)) {
            b.g.l.k.d((ViewGroup.MarginLayoutParams) checkableImageButton.getLayoutParams(), r2);
        }
        int i17 = l.I6;
        if (b1VarI.s(i17)) {
            setErrorIconDrawable(b1VarI.g(i17));
        }
        int i18 = l.J6;
        if (b1VarI.s(i18)) {
            setErrorIconTintList(c.b.a.b.z.c.b(context2, b1VarI, i18));
        }
        int i19 = l.K6;
        if (b1VarI.s(i19)) {
            setErrorIconTintMode(r.e(b1VarI.k(i19, -1), null));
        }
        checkableImageButton.setContentDescription(getResources().getText(j.f4073f));
        b0.A0(checkableImageButton, i3);
        checkableImageButton.setClickable(false);
        checkableImageButton.setPressable(false);
        checkableImageButton.setFocusable(false);
        int iN2 = b1VarI.n(i9, 0);
        boolean zA2 = b1VarI.a(l.P6, false);
        CharSequence charSequenceP2 = b1VarI.p(l.O6);
        int iN3 = b1VarI.n(l.c7, 0);
        CharSequence charSequenceP3 = b1VarI.p(l.b7);
        int iN4 = b1VarI.n(l.f7, 0);
        CharSequence charSequenceP4 = b1VarI.p(l.e7);
        int iN5 = b1VarI.n(l.n7, 0);
        CharSequence charSequenceP5 = b1VarI.p(l.m7);
        boolean zA3 = b1VarI.a(l.u6, false);
        setCounterMaxLength(b1VarI.k(l.v6, -1));
        this.q = b1VarI.n(i6, 0);
        this.p = b1VarI.n(i7, 0);
        CheckableImageButton checkableImageButton2 = (CheckableImageButton) LayoutInflater.from(getContext()).inflate(c.b.a.b.h.j, (ViewGroup) this.f6937d, false);
        this.V = checkableImageButton2;
        checkableImageButton2.setVisibility(8);
        if (c.b.a.b.z.c.g(context2)) {
            b.g.l.k.c((ViewGroup.MarginLayoutParams) checkableImageButton2.getLayoutParams(), 0);
        }
        setStartIconOnClickListener(null);
        setStartIconOnLongClickListener(null);
        int i20 = l.j7;
        if (b1VarI.s(i20)) {
            setStartIconDrawable(b1VarI.g(i20));
            int i21 = l.i7;
            if (b1VarI.s(i21)) {
                setStartIconContentDescription(b1VarI.p(i21));
            }
            setStartIconCheckable(b1VarI.a(l.h7, true));
        }
        int i22 = l.k7;
        if (b1VarI.s(i22)) {
            setStartIconTintList(c.b.a.b.z.c.b(context2, b1VarI, i22));
        }
        int i23 = l.l7;
        if (b1VarI.s(i23)) {
            setStartIconTintMode(r.e(b1VarI.k(i23, -1), null));
        }
        setBoxBackgroundMode(b1VarI.k(l.k6, 0));
        this.j0 = (CheckableImageButton) LayoutInflater.from(getContext()).inflate(i16, (ViewGroup) this.f6939f, false);
        this.f6939f.addView(this.j0);
        this.j0.setVisibility(8);
        if (c.b.a.b.z.c.g(context2)) {
            i4 = 0;
            b.g.l.k.d((ViewGroup.MarginLayoutParams) this.j0.getLayoutParams(), 0);
        } else {
            i4 = 0;
        }
        this.i0.append(-1, new com.google.android.material.textfield.b(this));
        this.i0.append(i4, new com.google.android.material.textfield.h(this));
        this.i0.append(1, new i(this));
        this.i0.append(2, new com.google.android.material.textfield.a(this));
        this.i0.append(3, new com.google.android.material.textfield.d(this));
        int i24 = l.D6;
        if (b1VarI.s(i24)) {
            setEndIconMode(b1VarI.k(i24, 0));
            int i25 = l.C6;
            if (b1VarI.s(i25)) {
                setEndIconDrawable(b1VarI.g(i25));
            }
            int i26 = l.B6;
            if (b1VarI.s(i26)) {
                setEndIconContentDescription(b1VarI.p(i26));
            }
            setEndIconCheckable(b1VarI.a(l.A6, true));
        } else {
            int i27 = l.Y6;
            if (b1VarI.s(i27)) {
                setEndIconMode(b1VarI.a(i27, false) ? 1 : 0);
                setEndIconDrawable(b1VarI.g(l.X6));
                setEndIconContentDescription(b1VarI.p(l.W6));
                int i28 = l.Z6;
                if (b1VarI.s(i28)) {
                    setEndIconTintList(c.b.a.b.z.c.b(context2, b1VarI, i28));
                }
                int i29 = l.a7;
                if (b1VarI.s(i29)) {
                    setEndIconTintMode(r.e(b1VarI.k(i29, -1), null));
                }
            }
        }
        if (!b1VarI.s(l.Y6)) {
            int i30 = l.E6;
            if (b1VarI.s(i30)) {
                setEndIconTintList(c.b.a.b.z.c.b(context2, b1VarI, i30));
            }
            int i31 = l.F6;
            if (b1VarI.s(i31)) {
                setEndIconTintMode(r.e(b1VarI.k(i31, -1), null));
            }
        }
        d0 d0Var = new d0(context2);
        this.z = d0Var;
        d0Var.setId(c.b.a.b.f.O);
        d0Var.setLayoutParams(new FrameLayout.LayoutParams(-2, -2));
        b0.s0(d0Var, 1);
        this.f6937d.addView(this.V);
        this.f6937d.addView(d0Var);
        d0 d0Var2 = new d0(context2);
        this.B = d0Var2;
        d0Var2.setId(c.b.a.b.f.P);
        d0Var2.setLayoutParams(new FrameLayout.LayoutParams(-2, -2, 80));
        b0.s0(d0Var2, 1);
        this.f6938e.addView(d0Var2);
        this.f6938e.addView(this.u0);
        this.f6938e.addView(this.f6939f);
        setHelperTextEnabled(zA2);
        setHelperText(charSequenceP2);
        setHelperTextTextAppearance(iN2);
        setErrorEnabled(zA);
        setErrorTextAppearance(iN);
        setErrorContentDescription(charSequenceP);
        setCounterTextAppearance(this.q);
        setCounterOverflowTextAppearance(this.p);
        setPlaceholderText(charSequenceP3);
        setPlaceholderTextAppearance(iN3);
        setPrefixText(charSequenceP4);
        setPrefixTextAppearance(iN4);
        setSuffixText(charSequenceP5);
        setSuffixTextAppearance(iN5);
        int i32 = l.M6;
        if (b1VarI.s(i32)) {
            setErrorTextColor(b1VarI.c(i32));
        }
        int i33 = l.R6;
        if (b1VarI.s(i33)) {
            setHelperTextColor(b1VarI.c(i33));
        }
        int i34 = l.V6;
        if (b1VarI.s(i34)) {
            setHintTextColor(b1VarI.c(i34));
        }
        int i35 = l.z6;
        if (b1VarI.s(i35)) {
            setCounterTextColor(b1VarI.c(i35));
        }
        int i36 = l.x6;
        if (b1VarI.s(i36)) {
            setCounterOverflowTextColor(b1VarI.c(i36));
        }
        int i37 = l.d7;
        if (b1VarI.s(i37)) {
            setPlaceholderTextColor(b1VarI.c(i37));
        }
        int i38 = l.g7;
        if (b1VarI.s(i38)) {
            setPrefixTextColor(b1VarI.c(i38));
        }
        int i39 = l.o7;
        if (b1VarI.s(i39)) {
            setSuffixTextColor(b1VarI.c(i39));
        }
        setCounterEnabled(zA3);
        setEnabled(b1VarI.a(l.e6, true));
        b1VarI.w();
        b0.A0(this, 2);
        if (Build.VERSION.SDK_INT >= 26) {
            b0.B0(this, 1);
        }
    }

    public void setEndIconContentDescription(CharSequence charSequence) {
        if (getEndIconContentDescription() != charSequence) {
            this.j0.setContentDescription(charSequence);
        }
    }

    public void setEndIconDrawable(Drawable drawable) {
        this.j0.setImageDrawable(drawable);
        V();
    }

    public void setStartIconContentDescription(CharSequence charSequence) {
        if (getStartIconContentDescription() != charSequence) {
            this.V.setContentDescription(charSequence);
        }
    }

    public void setStartIconDrawable(Drawable drawable) {
        this.V.setImageDrawable(drawable);
        if (drawable != null) {
            setStartIconVisible(true);
            Y();
        } else {
            setStartIconVisible(false);
            setStartIconOnClickListener(null);
            setStartIconOnLongClickListener(null);
            setStartIconContentDescription((CharSequence) null);
        }
    }

    public void setErrorIconDrawable(Drawable drawable) {
        this.u0.setImageDrawable(drawable);
        setErrorIconVisible(drawable != null && this.k.x());
    }

    @Deprecated
    public void setPasswordVisibilityToggleContentDescription(CharSequence charSequence) {
        this.j0.setContentDescription(charSequence);
    }

    @Deprecated
    public void setPasswordVisibilityToggleDrawable(Drawable drawable) {
        this.j0.setImageDrawable(drawable);
    }

    public void setHint(int i2) {
        setHint(i2 != 0 ? getResources().getText(i2) : null);
    }
}
