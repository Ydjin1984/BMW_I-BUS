package androidx.appcompat.widget;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.PorterDuff;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.LocaleList;
import android.text.method.PasswordTransformationMethod;
import android.util.AttributeSet;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.util.Locale;

/* JADX INFO: compiled from: AppCompatTextHelper.java */
/* JADX INFO: loaded from: classes.dex */
class c0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final TextView f592a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private z0 f593b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private z0 f594c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private z0 f595d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private z0 f596e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private z0 f597f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private z0 f598g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private z0 f599h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final e0 f600i;
    private int j = 0;
    private int k = -1;
    private Typeface l;
    private boolean m;

    /* JADX INFO: compiled from: AppCompatTextHelper.java */
    class a extends androidx.core.content.d.j.f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ int f601a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ int f602b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ WeakReference f603c;

        a(int i2, int i3, WeakReference weakReference) {
            this.f601a = i2;
            this.f602b = i3;
            this.f603c = weakReference;
        }

        @Override // androidx.core.content.d.j.f
        /* JADX INFO: renamed from: h */
        public void e(int i2) {
        }

        @Override // androidx.core.content.d.j.f
        /* JADX INFO: renamed from: i */
        public void g(Typeface typeface) {
            int i2;
            if (Build.VERSION.SDK_INT >= 28 && (i2 = this.f601a) != -1) {
                typeface = Typeface.create(typeface, i2, (this.f602b & 2) != 0);
            }
            c0.this.n(this.f603c, typeface);
        }
    }

    /* JADX INFO: compiled from: AppCompatTextHelper.java */
    class b implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ TextView f605b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Typeface f606c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ int f607d;

        b(TextView textView, Typeface typeface, int i2) {
            this.f605b = textView;
            this.f606c = typeface;
            this.f607d = i2;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f605b.setTypeface(this.f606c, this.f607d);
        }
    }

    c0(TextView textView) {
        this.f592a = textView;
        this.f600i = new e0(textView);
    }

    private void B(int i2, float f2) {
        this.f600i.y(i2, f2);
    }

    private void C(Context context, b1 b1Var) {
        String strO;
        this.j = b1Var.k(b.a.j.d3, this.j);
        int i2 = Build.VERSION.SDK_INT;
        if (i2 >= 28) {
            int iK = b1Var.k(b.a.j.i3, -1);
            this.k = iK;
            if (iK != -1) {
                this.j = (this.j & 2) | 0;
            }
        }
        int i3 = b.a.j.h3;
        if (!b1Var.s(i3) && !b1Var.s(b.a.j.j3)) {
            int i4 = b.a.j.c3;
            if (b1Var.s(i4)) {
                this.m = false;
                int iK2 = b1Var.k(i4, 1);
                if (iK2 == 1) {
                    this.l = Typeface.SANS_SERIF;
                    return;
                } else if (iK2 == 2) {
                    this.l = Typeface.SERIF;
                    return;
                } else {
                    if (iK2 != 3) {
                        return;
                    }
                    this.l = Typeface.MONOSPACE;
                    return;
                }
            }
            return;
        }
        this.l = null;
        int i5 = b.a.j.j3;
        if (b1Var.s(i5)) {
            i3 = i5;
        }
        int i6 = this.k;
        int i7 = this.j;
        if (!context.isRestricted()) {
            try {
                Typeface typefaceJ = b1Var.j(i3, this.j, new a(i6, i7, new WeakReference(this.f592a)));
                if (typefaceJ != null) {
                    if (i2 < 28 || this.k == -1) {
                        this.l = typefaceJ;
                    } else {
                        this.l = Typeface.create(Typeface.create(typefaceJ, 0), this.k, (this.j & 2) != 0);
                    }
                }
                this.m = this.l == null;
            } catch (Resources.NotFoundException | UnsupportedOperationException unused) {
            }
        }
        if (this.l != null || (strO = b1Var.o(i3)) == null) {
            return;
        }
        if (Build.VERSION.SDK_INT < 28 || this.k == -1) {
            this.l = Typeface.create(strO, this.j);
        } else {
            this.l = Typeface.create(Typeface.create(strO, 0), this.k, (this.j & 2) != 0);
        }
    }

    private void a(Drawable drawable, z0 z0Var) {
        if (drawable == null || z0Var == null) {
            return;
        }
        k.i(drawable, z0Var, this.f592a.getDrawableState());
    }

    private static z0 d(Context context, k kVar, int i2) {
        ColorStateList colorStateListF = kVar.f(context, i2);
        if (colorStateListF == null) {
            return null;
        }
        z0 z0Var = new z0();
        z0Var.f863d = true;
        z0Var.f860a = colorStateListF;
        return z0Var;
    }

    private void y(Drawable drawable, Drawable drawable2, Drawable drawable3, Drawable drawable4, Drawable drawable5, Drawable drawable6) {
        int i2 = Build.VERSION.SDK_INT;
        if (i2 >= 17 && (drawable5 != null || drawable6 != null)) {
            Drawable[] compoundDrawablesRelative = this.f592a.getCompoundDrawablesRelative();
            TextView textView = this.f592a;
            if (drawable5 == null) {
                drawable5 = compoundDrawablesRelative[0];
            }
            if (drawable2 == null) {
                drawable2 = compoundDrawablesRelative[1];
            }
            if (drawable6 == null) {
                drawable6 = compoundDrawablesRelative[2];
            }
            if (drawable4 == null) {
                drawable4 = compoundDrawablesRelative[3];
            }
            textView.setCompoundDrawablesRelativeWithIntrinsicBounds(drawable5, drawable2, drawable6, drawable4);
            return;
        }
        if (drawable == null && drawable2 == null && drawable3 == null && drawable4 == null) {
            return;
        }
        if (i2 >= 17) {
            Drawable[] compoundDrawablesRelative2 = this.f592a.getCompoundDrawablesRelative();
            if (compoundDrawablesRelative2[0] != null || compoundDrawablesRelative2[2] != null) {
                TextView textView2 = this.f592a;
                Drawable drawable7 = compoundDrawablesRelative2[0];
                if (drawable2 == null) {
                    drawable2 = compoundDrawablesRelative2[1];
                }
                Drawable drawable8 = compoundDrawablesRelative2[2];
                if (drawable4 == null) {
                    drawable4 = compoundDrawablesRelative2[3];
                }
                textView2.setCompoundDrawablesRelativeWithIntrinsicBounds(drawable7, drawable2, drawable8, drawable4);
                return;
            }
        }
        Drawable[] compoundDrawables = this.f592a.getCompoundDrawables();
        TextView textView3 = this.f592a;
        if (drawable == null) {
            drawable = compoundDrawables[0];
        }
        if (drawable2 == null) {
            drawable2 = compoundDrawables[1];
        }
        if (drawable3 == null) {
            drawable3 = compoundDrawables[2];
        }
        if (drawable4 == null) {
            drawable4 = compoundDrawables[3];
        }
        textView3.setCompoundDrawablesWithIntrinsicBounds(drawable, drawable2, drawable3, drawable4);
    }

    private void z() {
        z0 z0Var = this.f599h;
        this.f593b = z0Var;
        this.f594c = z0Var;
        this.f595d = z0Var;
        this.f596e = z0Var;
        this.f597f = z0Var;
        this.f598g = z0Var;
    }

    void A(int i2, float f2) {
        if (androidx.core.widget.b.f1258a || l()) {
            return;
        }
        B(i2, f2);
    }

    void b() {
        if (this.f593b != null || this.f594c != null || this.f595d != null || this.f596e != null) {
            Drawable[] compoundDrawables = this.f592a.getCompoundDrawables();
            a(compoundDrawables[0], this.f593b);
            a(compoundDrawables[1], this.f594c);
            a(compoundDrawables[2], this.f595d);
            a(compoundDrawables[3], this.f596e);
        }
        if (Build.VERSION.SDK_INT >= 17) {
            if (this.f597f == null && this.f598g == null) {
                return;
            }
            Drawable[] compoundDrawablesRelative = this.f592a.getCompoundDrawablesRelative();
            a(compoundDrawablesRelative[0], this.f597f);
            a(compoundDrawablesRelative[2], this.f598g);
        }
    }

    void c() {
        this.f600i.b();
    }

    int e() {
        return this.f600i.j();
    }

    int f() {
        return this.f600i.k();
    }

    int g() {
        return this.f600i.l();
    }

    int[] h() {
        return this.f600i.m();
    }

    int i() {
        return this.f600i.n();
    }

    ColorStateList j() {
        z0 z0Var = this.f599h;
        if (z0Var != null) {
            return z0Var.f860a;
        }
        return null;
    }

    PorterDuff.Mode k() {
        z0 z0Var = this.f599h;
        if (z0Var != null) {
            return z0Var.f861b;
        }
        return null;
    }

    boolean l() {
        return this.f600i.s();
    }

    /* JADX WARN: Code duplicated, block: B:29:0x00c9  */
    /* JADX WARN: Code duplicated, block: B:47:0x0104  */
    /* JADX WARN: Code duplicated, block: B:48:0x0109  */
    /* JADX WARN: Code duplicated, block: B:50:0x010c  */
    /* JADX WARN: Code duplicated, block: B:52:0x0114  */
    /* JADX WARN: Code duplicated, block: B:53:0x0119  */
    /* JADX WARN: Code duplicated, block: B:61:0x0140  */
    /* JADX WARN: Code duplicated, block: B:80:0x0187  */
    /* JADX WARN: Code duplicated, block: B:88:0x01a6  */
    @SuppressLint({"NewApi"})
    void m(AttributeSet attributeSet, int i2) {
        String strO;
        ColorStateList colorStateListC;
        String strO2;
        boolean zA;
        ColorStateList colorStateListC2;
        ColorStateList colorStateListC3;
        boolean z;
        int i3;
        String strO3;
        k kVar;
        int i4;
        int i5;
        int i6;
        Context context = this.f592a.getContext();
        k kVarB = k.b();
        int[] iArr = b.a.j.Y;
        b1 b1VarV = b1.v(context, attributeSet, iArr, i2, 0);
        TextView textView = this.f592a;
        b.g.l.b0.o0(textView, textView.getContext(), iArr, attributeSet, b1VarV.r(), i2, 0);
        int iN = b1VarV.n(b.a.j.Z, -1);
        int i7 = b.a.j.c0;
        if (b1VarV.s(i7)) {
            this.f593b = d(context, kVarB, b1VarV.n(i7, 0));
        }
        int i8 = b.a.j.a0;
        if (b1VarV.s(i8)) {
            this.f594c = d(context, kVarB, b1VarV.n(i8, 0));
        }
        int i9 = b.a.j.d0;
        if (b1VarV.s(i9)) {
            this.f595d = d(context, kVarB, b1VarV.n(i9, 0));
        }
        int i10 = b.a.j.b0;
        if (b1VarV.s(i10)) {
            this.f596e = d(context, kVarB, b1VarV.n(i10, 0));
        }
        int i11 = Build.VERSION.SDK_INT;
        if (i11 >= 17) {
            int i12 = b.a.j.e0;
            if (b1VarV.s(i12)) {
                this.f597f = d(context, kVarB, b1VarV.n(i12, 0));
            }
            int i13 = b.a.j.f0;
            if (b1VarV.s(i13)) {
                this.f598g = d(context, kVarB, b1VarV.n(i13, 0));
            }
        }
        b1VarV.w();
        boolean z2 = this.f592a.getTransformationMethod() instanceof PasswordTransformationMethod;
        if (iN != -1) {
            b1 b1VarT = b1.t(context, iN, b.a.j.a3);
            if (z2) {
                zA = false;
                z = false;
            } else {
                int i14 = b.a.j.l3;
                if (b1VarT.s(i14)) {
                    zA = b1VarT.a(i14, false);
                    z = true;
                } else {
                    zA = false;
                    z = false;
                }
            }
            C(context, b1VarT);
            if (i11 < 23) {
                int i15 = b.a.j.e3;
                colorStateListC = b1VarT.s(i15) ? b1VarT.c(i15) : null;
                int i16 = b.a.j.f3;
                colorStateListC2 = b1VarT.s(i16) ? b1VarT.c(i16) : null;
                int i17 = b.a.j.g3;
                colorStateListC3 = b1VarT.s(i17) ? b1VarT.c(i17) : null;
                i5 = b.a.j.m3;
                if (b1VarT.s(i5)) {
                    strO2 = b1VarT.o(i5);
                } else {
                    strO2 = null;
                }
                if (i11 >= 26) {
                    i6 = b.a.j.k3;
                    if (b1VarT.s(i6)) {
                        strO = b1VarT.o(i6);
                    } else {
                        strO = null;
                    }
                } else {
                    strO = null;
                }
                b1VarT.w();
            } else {
                colorStateListC = null;
                colorStateListC2 = null;
            }
            i5 = b.a.j.m3;
            if (b1VarT.s(i5)) {
                strO2 = b1VarT.o(i5);
            } else {
                strO2 = null;
            }
            if (i11 >= 26) {
                i6 = b.a.j.k3;
                if (b1VarT.s(i6)) {
                    strO = b1VarT.o(i6);
                } else {
                    strO = null;
                }
            } else {
                strO = null;
            }
            b1VarT.w();
        } else {
            strO = null;
            colorStateListC = null;
            strO2 = null;
            zA = false;
            colorStateListC2 = null;
            colorStateListC3 = null;
            z = false;
        }
        b1 b1VarV2 = b1.v(context, attributeSet, b.a.j.a3, i2, 0);
        if (z2) {
            i3 = 23;
        } else {
            int i18 = b.a.j.l3;
            if (b1VarV2.s(i18)) {
                zA = b1VarV2.a(i18, false);
                i3 = 23;
                z = true;
            } else {
                i3 = 23;
            }
        }
        if (i11 < i3) {
            int i19 = b.a.j.e3;
            if (b1VarV2.s(i19)) {
                colorStateListC = b1VarV2.c(i19);
            }
            int i20 = b.a.j.f3;
            if (b1VarV2.s(i20)) {
                colorStateListC2 = b1VarV2.c(i20);
            }
            int i21 = b.a.j.g3;
            if (b1VarV2.s(i21)) {
                colorStateListC3 = b1VarV2.c(i21);
            }
        }
        int i22 = b.a.j.m3;
        if (b1VarV2.s(i22)) {
            strO2 = b1VarV2.o(i22);
        }
        if (i11 >= 26) {
            int i23 = b.a.j.k3;
            if (b1VarV2.s(i23)) {
                strO3 = b1VarV2.o(i23);
            } else {
                strO3 = strO;
            }
        } else {
            strO3 = strO;
        }
        if (i11 >= 28) {
            int i24 = b.a.j.b3;
            if (b1VarV2.s(i24)) {
                kVar = kVarB;
                if (b1VarV2.f(i24, -1) == 0) {
                    this.f592a.setTextSize(0, 0.0f);
                }
            } else {
                kVar = kVarB;
            }
        } else {
            kVar = kVarB;
        }
        C(context, b1VarV2);
        b1VarV2.w();
        if (colorStateListC != null) {
            this.f592a.setTextColor(colorStateListC);
        }
        if (colorStateListC2 != null) {
            this.f592a.setHintTextColor(colorStateListC2);
        }
        if (colorStateListC3 != null) {
            this.f592a.setLinkTextColor(colorStateListC3);
        }
        if (!z2 && z) {
            s(zA);
        }
        Typeface typeface = this.l;
        if (typeface != null) {
            if (this.k == -1) {
                this.f592a.setTypeface(typeface, this.j);
            } else {
                this.f592a.setTypeface(typeface);
            }
        }
        if (strO3 != null) {
            this.f592a.setFontVariationSettings(strO3);
        }
        if (strO2 != null) {
            if (i11 >= 24) {
                this.f592a.setTextLocales(LocaleList.forLanguageTags(strO2));
            } else if (i11 >= 21) {
                this.f592a.setTextLocale(Locale.forLanguageTag(strO2.substring(0, strO2.indexOf(44))));
            }
        }
        this.f600i.t(attributeSet, i2);
        if (androidx.core.widget.b.f1258a && this.f600i.n() != 0) {
            int[] iArrM = this.f600i.m();
            if (iArrM.length > 0) {
                if (this.f592a.getAutoSizeStepGranularity() != -1.0f) {
                    this.f592a.setAutoSizeTextTypeUniformWithConfiguration(this.f600i.k(), this.f600i.j(), this.f600i.l(), 0);
                } else {
                    this.f592a.setAutoSizeTextTypeUniformWithPresetSizes(iArrM, 0);
                }
            }
        }
        b1 b1VarU = b1.u(context, attributeSet, b.a.j.g0);
        int iN2 = b1VarU.n(b.a.j.o0, -1);
        k kVar2 = kVar;
        Drawable drawableC = iN2 != -1 ? kVar2.c(context, iN2) : null;
        int iN3 = b1VarU.n(b.a.j.t0, -1);
        Drawable drawableC2 = iN3 != -1 ? kVar2.c(context, iN3) : null;
        int iN4 = b1VarU.n(b.a.j.p0, -1);
        Drawable drawableC3 = iN4 != -1 ? kVar2.c(context, iN4) : null;
        int iN5 = b1VarU.n(b.a.j.m0, -1);
        Drawable drawableC4 = iN5 != -1 ? kVar2.c(context, iN5) : null;
        int iN6 = b1VarU.n(b.a.j.q0, -1);
        Drawable drawableC5 = iN6 != -1 ? kVar2.c(context, iN6) : null;
        int iN7 = b1VarU.n(b.a.j.n0, -1);
        y(drawableC, drawableC2, drawableC3, drawableC4, drawableC5, iN7 != -1 ? kVar2.c(context, iN7) : null);
        int i25 = b.a.j.r0;
        if (b1VarU.s(i25)) {
            androidx.core.widget.j.j(this.f592a, b1VarU.c(i25));
        }
        int i26 = b.a.j.s0;
        if (b1VarU.s(i26)) {
            i4 = -1;
            androidx.core.widget.j.k(this.f592a, i0.e(b1VarU.k(i26, -1), null));
        } else {
            i4 = -1;
        }
        int iF = b1VarU.f(b.a.j.v0, i4);
        int iF2 = b1VarU.f(b.a.j.w0, i4);
        int iF3 = b1VarU.f(b.a.j.x0, i4);
        b1VarU.w();
        if (iF != i4) {
            androidx.core.widget.j.m(this.f592a, iF);
        }
        if (iF2 != i4) {
            androidx.core.widget.j.n(this.f592a, iF2);
        }
        if (iF3 != i4) {
            androidx.core.widget.j.o(this.f592a, iF3);
        }
    }

    void n(WeakReference<TextView> weakReference, Typeface typeface) {
        if (this.m) {
            this.l = typeface;
            TextView textView = weakReference.get();
            if (textView != null) {
                if (b.g.l.b0.T(textView)) {
                    textView.post(new b(textView, typeface, this.j));
                } else {
                    textView.setTypeface(typeface, this.j);
                }
            }
        }
    }

    void o(boolean z, int i2, int i3, int i4, int i5) {
        if (androidx.core.widget.b.f1258a) {
            return;
        }
        c();
    }

    void p() {
        b();
    }

    void q(Context context, int i2) {
        String strO;
        ColorStateList colorStateListC;
        ColorStateList colorStateListC2;
        ColorStateList colorStateListC3;
        b1 b1VarT = b1.t(context, i2, b.a.j.a3);
        int i3 = b.a.j.l3;
        if (b1VarT.s(i3)) {
            s(b1VarT.a(i3, false));
        }
        int i4 = Build.VERSION.SDK_INT;
        if (i4 < 23) {
            int i5 = b.a.j.e3;
            if (b1VarT.s(i5) && (colorStateListC3 = b1VarT.c(i5)) != null) {
                this.f592a.setTextColor(colorStateListC3);
            }
            int i6 = b.a.j.g3;
            if (b1VarT.s(i6) && (colorStateListC2 = b1VarT.c(i6)) != null) {
                this.f592a.setLinkTextColor(colorStateListC2);
            }
            int i7 = b.a.j.f3;
            if (b1VarT.s(i7) && (colorStateListC = b1VarT.c(i7)) != null) {
                this.f592a.setHintTextColor(colorStateListC);
            }
        }
        int i8 = b.a.j.b3;
        if (b1VarT.s(i8) && b1VarT.f(i8, -1) == 0) {
            this.f592a.setTextSize(0, 0.0f);
        }
        C(context, b1VarT);
        if (i4 >= 26) {
            int i9 = b.a.j.k3;
            if (b1VarT.s(i9) && (strO = b1VarT.o(i9)) != null) {
                this.f592a.setFontVariationSettings(strO);
            }
        }
        b1VarT.w();
        Typeface typeface = this.l;
        if (typeface != null) {
            this.f592a.setTypeface(typeface, this.j);
        }
    }

    void r(TextView textView, InputConnection inputConnection, EditorInfo editorInfo) {
        if (Build.VERSION.SDK_INT >= 30 || inputConnection == null) {
            return;
        }
        b.g.l.l0.b.f(editorInfo, textView.getText());
    }

    void s(boolean z) {
        this.f592a.setAllCaps(z);
    }

    void t(int i2, int i3, int i4, int i5) {
        this.f600i.u(i2, i3, i4, i5);
    }

    void u(int[] iArr, int i2) {
        this.f600i.v(iArr, i2);
    }

    void v(int i2) {
        this.f600i.w(i2);
    }

    void w(ColorStateList colorStateList) {
        if (this.f599h == null) {
            this.f599h = new z0();
        }
        z0 z0Var = this.f599h;
        z0Var.f860a = colorStateList;
        z0Var.f863d = colorStateList != null;
        z();
    }

    void x(PorterDuff.Mode mode) {
        if (this.f599h == null) {
            this.f599h = new z0();
        }
        z0 z0Var = this.f599h;
        z0Var.f861b = mode;
        z0Var.f862c = mode != null;
        z();
    }
}
