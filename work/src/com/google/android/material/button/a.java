package com.google.android.material.button;

import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import b.g.l.b0;
import c.b.a.b.b;
import c.b.a.b.c0.g;
import c.b.a.b.c0.k;
import c.b.a.b.c0.n;
import c.b.a.b.l;
import c.b.a.b.z.c;
import com.google.android.material.internal.r;

/* JADX INFO: compiled from: MaterialButtonHelper.java */
/* JADX INFO: loaded from: classes.dex */
class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final boolean f6608a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final MaterialButton f6609b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private k f6610c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f6611d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f6612e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f6613f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f6614g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f6615h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f6616i;
    private PorterDuff.Mode j;
    private ColorStateList k;
    private ColorStateList l;
    private ColorStateList m;
    private Drawable n;
    private boolean o = false;
    private boolean p = false;
    private boolean q = false;
    private boolean r;
    private LayerDrawable s;
    private int t;

    static {
        f6608a = Build.VERSION.SDK_INT >= 21;
    }

    a(MaterialButton materialButton, k kVar) {
        this.f6609b = materialButton;
        this.f6610c = kVar;
    }

    private void E(int i2, int i3) {
        int I = b0.I(this.f6609b);
        int paddingTop = this.f6609b.getPaddingTop();
        int iH = b0.H(this.f6609b);
        int paddingBottom = this.f6609b.getPaddingBottom();
        int i4 = this.f6613f;
        int i5 = this.f6614g;
        this.f6614g = i3;
        this.f6613f = i2;
        if (!this.p) {
            F();
        }
        b0.D0(this.f6609b, I, (paddingTop + i2) - i4, iH, (paddingBottom + i3) - i5);
    }

    private void F() {
        this.f6609b.setInternalBackground(a());
        g gVarF = f();
        if (gVarF != null) {
            gVarF.W(this.t);
        }
    }

    private void G(k kVar) {
        if (f() != null) {
            f().setShapeAppearanceModel(kVar);
        }
        if (n() != null) {
            n().setShapeAppearanceModel(kVar);
        }
        if (e() != null) {
            e().setShapeAppearanceModel(kVar);
        }
    }

    private void I() {
        g gVarF = f();
        g gVarN = n();
        if (gVarF != null) {
            gVarF.e0(this.f6616i, this.l);
            if (gVarN != null) {
                gVarN.d0(this.f6616i, this.o ? c.b.a.b.s.a.c(this.f6609b, b.m) : 0);
            }
        }
    }

    private InsetDrawable J(Drawable drawable) {
        return new InsetDrawable(drawable, this.f6611d, this.f6613f, this.f6612e, this.f6614g);
    }

    private Drawable a() {
        g gVar = new g(this.f6610c);
        gVar.M(this.f6609b.getContext());
        androidx.core.graphics.drawable.a.o(gVar, this.k);
        PorterDuff.Mode mode = this.j;
        if (mode != null) {
            androidx.core.graphics.drawable.a.p(gVar, mode);
        }
        gVar.e0(this.f6616i, this.l);
        g gVar2 = new g(this.f6610c);
        gVar2.setTint(0);
        gVar2.d0(this.f6616i, this.o ? c.b.a.b.s.a.c(this.f6609b, b.m) : 0);
        if (f6608a) {
            g gVar3 = new g(this.f6610c);
            this.n = gVar3;
            androidx.core.graphics.drawable.a.n(gVar3, -1);
            RippleDrawable rippleDrawable = new RippleDrawable(c.b.a.b.a0.b.d(this.m), J(new LayerDrawable(new Drawable[]{gVar2, gVar})), this.n);
            this.s = rippleDrawable;
            return rippleDrawable;
        }
        c.b.a.b.a0.a aVar = new c.b.a.b.a0.a(this.f6610c);
        this.n = aVar;
        androidx.core.graphics.drawable.a.o(aVar, c.b.a.b.a0.b.d(this.m));
        LayerDrawable layerDrawable = new LayerDrawable(new Drawable[]{gVar2, gVar, this.n});
        this.s = layerDrawable;
        return J(layerDrawable);
    }

    private g g(boolean z) {
        LayerDrawable layerDrawable = this.s;
        if (layerDrawable == null || layerDrawable.getNumberOfLayers() <= 0) {
            return null;
        }
        return f6608a ? (g) ((LayerDrawable) ((InsetDrawable) this.s.getDrawable(0)).getDrawable()).getDrawable(!z ? 1 : 0) : (g) this.s.getDrawable(!z ? 1 : 0);
    }

    private g n() {
        return g(true);
    }

    void A(ColorStateList colorStateList) {
        if (this.l != colorStateList) {
            this.l = colorStateList;
            I();
        }
    }

    void B(int i2) {
        if (this.f6616i != i2) {
            this.f6616i = i2;
            I();
        }
    }

    void C(ColorStateList colorStateList) {
        if (this.k != colorStateList) {
            this.k = colorStateList;
            if (f() != null) {
                androidx.core.graphics.drawable.a.o(f(), this.k);
            }
        }
    }

    void D(PorterDuff.Mode mode) {
        if (this.j != mode) {
            this.j = mode;
            if (f() == null || this.j == null) {
                return;
            }
            androidx.core.graphics.drawable.a.p(f(), this.j);
        }
    }

    void H(int i2, int i3) {
        Drawable drawable = this.n;
        if (drawable != null) {
            drawable.setBounds(this.f6611d, this.f6613f, i3 - this.f6612e, i2 - this.f6614g);
        }
    }

    int b() {
        return this.f6615h;
    }

    public int c() {
        return this.f6614g;
    }

    public int d() {
        return this.f6613f;
    }

    public n e() {
        LayerDrawable layerDrawable = this.s;
        if (layerDrawable == null || layerDrawable.getNumberOfLayers() <= 1) {
            return null;
        }
        return this.s.getNumberOfLayers() > 2 ? (n) this.s.getDrawable(2) : (n) this.s.getDrawable(1);
    }

    g f() {
        return g(false);
    }

    ColorStateList h() {
        return this.m;
    }

    k i() {
        return this.f6610c;
    }

    ColorStateList j() {
        return this.l;
    }

    int k() {
        return this.f6616i;
    }

    ColorStateList l() {
        return this.k;
    }

    PorterDuff.Mode m() {
        return this.j;
    }

    boolean o() {
        return this.p;
    }

    boolean p() {
        return this.r;
    }

    void q(TypedArray typedArray) {
        this.f6611d = typedArray.getDimensionPixelOffset(l.y2, 0);
        this.f6612e = typedArray.getDimensionPixelOffset(l.z2, 0);
        this.f6613f = typedArray.getDimensionPixelOffset(l.A2, 0);
        this.f6614g = typedArray.getDimensionPixelOffset(l.B2, 0);
        int i2 = l.F2;
        if (typedArray.hasValue(i2)) {
            int dimensionPixelSize = typedArray.getDimensionPixelSize(i2, -1);
            this.f6615h = dimensionPixelSize;
            y(this.f6610c.w(dimensionPixelSize));
            this.q = true;
        }
        this.f6616i = typedArray.getDimensionPixelSize(l.P2, 0);
        this.j = r.e(typedArray.getInt(l.E2, -1), PorterDuff.Mode.SRC_IN);
        this.k = c.a(this.f6609b.getContext(), typedArray, l.D2);
        this.l = c.a(this.f6609b.getContext(), typedArray, l.O2);
        this.m = c.a(this.f6609b.getContext(), typedArray, l.N2);
        this.r = typedArray.getBoolean(l.C2, false);
        this.t = typedArray.getDimensionPixelSize(l.G2, 0);
        int I = b0.I(this.f6609b);
        int paddingTop = this.f6609b.getPaddingTop();
        int iH = b0.H(this.f6609b);
        int paddingBottom = this.f6609b.getPaddingBottom();
        if (typedArray.hasValue(l.x2)) {
            s();
        } else {
            F();
        }
        b0.D0(this.f6609b, I + this.f6611d, paddingTop + this.f6613f, iH + this.f6612e, paddingBottom + this.f6614g);
    }

    void r(int i2) {
        if (f() != null) {
            f().setTint(i2);
        }
    }

    void s() {
        this.p = true;
        this.f6609b.setSupportBackgroundTintList(this.k);
        this.f6609b.setSupportBackgroundTintMode(this.j);
    }

    void t(boolean z) {
        this.r = z;
    }

    void u(int i2) {
        if (this.q && this.f6615h == i2) {
            return;
        }
        this.f6615h = i2;
        this.q = true;
        y(this.f6610c.w(i2));
    }

    public void v(int i2) {
        E(this.f6613f, i2);
    }

    public void w(int i2) {
        E(i2, this.f6614g);
    }

    void x(ColorStateList colorStateList) {
        if (this.m != colorStateList) {
            this.m = colorStateList;
            boolean z = f6608a;
            if (z && (this.f6609b.getBackground() instanceof RippleDrawable)) {
                ((RippleDrawable) this.f6609b.getBackground()).setColor(c.b.a.b.a0.b.d(colorStateList));
            } else {
                if (z || !(this.f6609b.getBackground() instanceof c.b.a.b.a0.a)) {
                    return;
                }
                ((c.b.a.b.a0.a) this.f6609b.getBackground()).setTintList(c.b.a.b.a0.b.d(colorStateList));
            }
        }
    }

    void y(k kVar) {
        this.f6610c = kVar;
        G(kVar);
    }

    void z(boolean z) {
        this.o = z;
        I();
    }
}
