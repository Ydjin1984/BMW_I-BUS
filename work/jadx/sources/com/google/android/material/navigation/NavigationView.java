package com.google.android.material.navigation;

import android.R;
import android.app.Activity;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.os.Build;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import androidx.appcompat.view.menu.i;
import androidx.appcompat.widget.b1;
import b.g.l.b0;
import b.g.l.j0;
import c.b.a.b.l;
import com.google.android.material.internal.g;
import com.google.android.material.internal.h;
import com.google.android.material.internal.k;
import com.google.android.material.internal.p;

/* JADX INFO: loaded from: classes.dex */
public class NavigationView extends k {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int[] f6857g = {R.attr.state_checked};

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final int[] f6858h = {-16842910};

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final int f6859i = c.b.a.b.k.f4084h;
    private final g j;
    private final h k;
    c l;
    private final int m;
    private final int[] n;
    private MenuInflater o;
    private ViewTreeObserver.OnGlobalLayoutListener p;

    class a implements androidx.appcompat.view.menu.g.a {
        a() {
        }

        @Override // androidx.appcompat.view.menu.g.a
        public boolean a(androidx.appcompat.view.menu.g gVar, MenuItem menuItem) {
            c cVar = NavigationView.this.l;
            return cVar != null && cVar.g(menuItem);
        }

        @Override // androidx.appcompat.view.menu.g.a
        public void b(androidx.appcompat.view.menu.g gVar) {
        }
    }

    class b implements ViewTreeObserver.OnGlobalLayoutListener {
        b() {
        }

        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
        public void onGlobalLayout() {
            NavigationView navigationView = NavigationView.this;
            navigationView.getLocationOnScreen(navigationView.n);
            boolean z = NavigationView.this.n[1] == 0;
            NavigationView.this.k.y(z);
            NavigationView.this.setDrawTopInsetForeground(z);
            Activity activityA = com.google.android.material.internal.b.a(NavigationView.this.getContext());
            if (activityA == null || Build.VERSION.SDK_INT < 21) {
                return;
            }
            NavigationView.this.setDrawBottomInsetForeground((activityA.findViewById(R.id.content).getHeight() == NavigationView.this.getHeight()) && (Color.alpha(activityA.getWindow().getNavigationBarColor()) != 0));
        }
    }

    public interface c {
        boolean g(MenuItem menuItem);
    }

    public NavigationView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, c.b.a.b.b.x);
    }

    private ColorStateList d(int i2) {
        TypedValue typedValue = new TypedValue();
        if (!getContext().getTheme().resolveAttribute(i2, typedValue, true)) {
            return null;
        }
        ColorStateList colorStateListA = b.a.k.a.a.a(getContext(), typedValue.resourceId);
        if (!getContext().getTheme().resolveAttribute(b.a.a.y, typedValue, true)) {
            return null;
        }
        int i3 = typedValue.data;
        int defaultColor = colorStateListA.getDefaultColor();
        int[] iArr = f6858h;
        return new ColorStateList(new int[][]{iArr, f6857g, FrameLayout.EMPTY_STATE_SET}, new int[]{colorStateListA.getColorForState(iArr, defaultColor), i3, defaultColor});
    }

    private final Drawable e(b1 b1Var) {
        c.b.a.b.c0.g gVar = new c.b.a.b.c0.g(c.b.a.b.c0.k.b(getContext(), b1Var.n(l.i4, 0), b1Var.n(l.j4, 0)).m());
        gVar.X(c.b.a.b.z.c.b(getContext(), b1Var, l.k4));
        return new InsetDrawable((Drawable) gVar, b1Var.f(l.n4, 0), b1Var.f(l.o4, 0), b1Var.f(l.m4, 0), b1Var.f(l.l4, 0));
    }

    private boolean f(b1 b1Var) {
        return b1Var.s(l.i4) || b1Var.s(l.j4);
    }

    private MenuInflater getMenuInflater() {
        if (this.o == null) {
            this.o = new b.a.o.g(getContext());
        }
        return this.o;
    }

    private void i() {
        this.p = new b();
        getViewTreeObserver().addOnGlobalLayoutListener(this.p);
    }

    @Override // com.google.android.material.internal.k
    protected void a(j0 j0Var) {
        this.k.l(j0Var);
    }

    public View g(int i2) {
        return this.k.x(i2);
    }

    public MenuItem getCheckedItem() {
        return this.k.o();
    }

    public int getHeaderCount() {
        return this.k.p();
    }

    public Drawable getItemBackground() {
        return this.k.q();
    }

    public int getItemHorizontalPadding() {
        return this.k.r();
    }

    public int getItemIconPadding() {
        return this.k.s();
    }

    public ColorStateList getItemIconTintList() {
        return this.k.v();
    }

    public int getItemMaxLines() {
        return this.k.t();
    }

    public ColorStateList getItemTextColor() {
        return this.k.u();
    }

    public Menu getMenu() {
        return this.j;
    }

    public void h(int i2) {
        this.k.K(true);
        getMenuInflater().inflate(i2, this.j);
        this.k.K(false);
        this.k.n(false);
    }

    @Override // com.google.android.material.internal.k, android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        c.b.a.b.c0.h.e(this);
    }

    @Override // com.google.android.material.internal.k, android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        if (Build.VERSION.SDK_INT < 16) {
            getViewTreeObserver().removeGlobalOnLayoutListener(this.p);
        } else {
            getViewTreeObserver().removeOnGlobalLayoutListener(this.p);
        }
    }

    @Override // android.widget.FrameLayout, android.view.View
    protected void onMeasure(int i2, int i3) {
        int mode = View.MeasureSpec.getMode(i2);
        if (mode == Integer.MIN_VALUE) {
            i2 = View.MeasureSpec.makeMeasureSpec(Math.min(View.MeasureSpec.getSize(i2), this.m), 1073741824);
        } else if (mode == 0) {
            i2 = View.MeasureSpec.makeMeasureSpec(this.m, 1073741824);
        }
        super.onMeasure(i2, i3);
    }

    @Override // android.view.View
    protected void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof d)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        d dVar = (d) parcelable;
        super.onRestoreInstanceState(dVar.j());
        this.j.S(dVar.f6862d);
    }

    @Override // android.view.View
    protected Parcelable onSaveInstanceState() {
        d dVar = new d(super.onSaveInstanceState());
        Bundle bundle = new Bundle();
        dVar.f6862d = bundle;
        this.j.U(bundle);
        return dVar;
    }

    public void setCheckedItem(int i2) {
        MenuItem menuItemFindItem = this.j.findItem(i2);
        if (menuItemFindItem != null) {
            this.k.z((i) menuItemFindItem);
        }
    }

    @Override // android.view.View
    public void setElevation(float f2) {
        if (Build.VERSION.SDK_INT >= 21) {
            super.setElevation(f2);
        }
        c.b.a.b.c0.h.d(this, f2);
    }

    public void setItemBackground(Drawable drawable) {
        this.k.B(drawable);
    }

    public void setItemBackgroundResource(int i2) {
        setItemBackground(androidx.core.content.a.e(getContext(), i2));
    }

    public void setItemHorizontalPadding(int i2) {
        this.k.C(i2);
    }

    public void setItemHorizontalPaddingResource(int i2) {
        this.k.C(getResources().getDimensionPixelSize(i2));
    }

    public void setItemIconPadding(int i2) {
        this.k.D(i2);
    }

    public void setItemIconPaddingResource(int i2) {
        this.k.D(getResources().getDimensionPixelSize(i2));
    }

    public void setItemIconSize(int i2) {
        this.k.E(i2);
    }

    public void setItemIconTintList(ColorStateList colorStateList) {
        this.k.F(colorStateList);
    }

    public void setItemMaxLines(int i2) {
        this.k.G(i2);
    }

    public void setItemTextAppearance(int i2) {
        this.k.H(i2);
    }

    public void setItemTextColor(ColorStateList colorStateList) {
        this.k.I(colorStateList);
    }

    public void setNavigationItemSelectedListener(c cVar) {
        this.l = cVar;
    }

    @Override // android.view.View
    public void setOverScrollMode(int i2) {
        super.setOverScrollMode(i2);
        h hVar = this.k;
        if (hVar != null) {
            hVar.J(i2);
        }
    }

    public static class d extends b.i.a.a {
        public static final Parcelable.Creator<d> CREATOR = new a();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Bundle f6862d;

        static class a implements Parcelable.ClassLoaderCreator<d> {
            a() {
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public d createFromParcel(Parcel parcel) {
                return new d(parcel, null);
            }

            @Override // android.os.Parcelable.ClassLoaderCreator
            /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
            public d createFromParcel(Parcel parcel, ClassLoader classLoader) {
                return new d(parcel, classLoader);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
            public d[] newArray(int i2) {
                return new d[i2];
            }
        }

        public d(Parcel parcel, ClassLoader classLoader) {
            super(parcel, classLoader);
            this.f6862d = parcel.readBundle(classLoader);
        }

        @Override // b.i.a.a, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i2) {
            super.writeToParcel(parcel, i2);
            parcel.writeBundle(this.f6862d);
        }

        public d(Parcelable parcelable) {
            super(parcelable);
        }
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public NavigationView(Context context, AttributeSet attributeSet, int i2) {
        int iN;
        boolean z;
        int i3 = f6859i;
        super(com.google.android.material.theme.a.a.c(context, attributeSet, i2, i3), attributeSet, i2);
        h hVar = new h();
        this.k = hVar;
        this.n = new int[2];
        Context context2 = getContext();
        g gVar = new g(context2);
        this.j = gVar;
        b1 b1VarI = p.i(context2, attributeSet, l.W3, i2, i3, new int[0]);
        int i4 = l.X3;
        if (b1VarI.s(i4)) {
            b0.u0(this, b1VarI.g(i4));
        }
        if (getBackground() == null || (getBackground() instanceof ColorDrawable)) {
            c.b.a.b.c0.k kVarM = c.b.a.b.c0.k.e(context2, attributeSet, i2, i3).m();
            Drawable background = getBackground();
            c.b.a.b.c0.g gVar2 = new c.b.a.b.c0.g(kVarM);
            if (background instanceof ColorDrawable) {
                gVar2.X(ColorStateList.valueOf(((ColorDrawable) background).getColor()));
            }
            gVar2.M(context2);
            b0.u0(this, gVar2);
        }
        int i5 = l.a4;
        if (b1VarI.s(i5)) {
            setElevation(b1VarI.f(i5, 0));
        }
        setFitsSystemWindows(b1VarI.a(l.Y3, false));
        this.m = b1VarI.f(l.Z3, 0);
        int i6 = l.g4;
        ColorStateList colorStateListC = b1VarI.s(i6) ? b1VarI.c(i6) : d(R.attr.textColorSecondary);
        int i7 = l.p4;
        if (b1VarI.s(i7)) {
            iN = b1VarI.n(i7, 0);
            z = true;
        } else {
            iN = 0;
            z = false;
        }
        int i8 = l.f4;
        if (b1VarI.s(i8)) {
            setItemIconSize(b1VarI.f(i8, 0));
        }
        int i9 = l.q4;
        ColorStateList colorStateListC2 = b1VarI.s(i9) ? b1VarI.c(i9) : null;
        if (!z && colorStateListC2 == null) {
            colorStateListC2 = d(R.attr.textColorPrimary);
        }
        Drawable drawableG = b1VarI.g(l.c4);
        if (drawableG == null && f(b1VarI)) {
            drawableG = e(b1VarI);
        }
        int i10 = l.d4;
        if (b1VarI.s(i10)) {
            hVar.C(b1VarI.f(i10, 0));
        }
        int iF = b1VarI.f(l.e4, 0);
        setItemMaxLines(b1VarI.k(l.h4, 1));
        gVar.V(new a());
        hVar.A(1);
        hVar.f(context2, gVar);
        hVar.F(colorStateListC);
        hVar.J(getOverScrollMode());
        if (z) {
            hVar.H(iN);
        }
        hVar.I(colorStateListC2);
        hVar.B(drawableG);
        hVar.D(iF);
        gVar.b(hVar);
        addView((View) hVar.w(this));
        int i11 = l.r4;
        if (b1VarI.s(i11)) {
            h(b1VarI.n(i11, 0));
        }
        int i12 = l.b4;
        if (b1VarI.s(i12)) {
            g(b1VarI.n(i12, 0));
        }
        b1VarI.w();
        i();
    }

    public void setCheckedItem(MenuItem menuItem) {
        MenuItem menuItemFindItem = this.j.findItem(menuItem.getItemId());
        if (menuItemFindItem != null) {
            this.k.z((i) menuItemFindItem);
            return;
        }
        throw new IllegalArgumentException("Called setCheckedItem(MenuItem) with an item that is not in the current menu.");
    }
}
