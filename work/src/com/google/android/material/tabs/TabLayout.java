package com.google.android.material.tabs;

import android.R;
import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.database.DataSetObserver;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.text.Layout;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.d1;
import androidx.viewpager.widget.ViewPager;
import b.g.l.b0;
import b.g.l.z;
import c.b.a.b.k;
import c.b.a.b.l;
import com.google.android.material.internal.p;
import com.google.android.material.internal.r;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
@ViewPager.e
public class TabLayout extends HorizontalScrollView {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f6885b = k.j;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final b.g.k.e<g> f6886c = new b.g.k.g(16);
    int A;
    int B;
    int C;
    boolean D;
    boolean E;
    int F;
    boolean G;
    private com.google.android.material.tabs.b H;
    private c I;
    private final ArrayList<c> J;
    private c K;
    private ValueAnimator L;
    ViewPager M;
    private androidx.viewpager.widget.a N;
    private DataSetObserver O;
    private h P;
    private b Q;
    private boolean R;
    private final b.g.k.e<i> S;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final ArrayList<g> f6887d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private g f6888e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    final f f6889f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    int f6890g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    int f6891h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    int f6892i;
    int j;
    int k;
    ColorStateList l;
    ColorStateList m;
    ColorStateList n;
    Drawable o;
    private int p;
    PorterDuff.Mode q;
    float r;
    float s;
    final int t;
    int u;
    private final int v;
    private final int w;
    private final int x;
    private int y;
    int z;

    class a implements ValueAnimator.AnimatorUpdateListener {
        a() {
        }

        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
        public void onAnimationUpdate(ValueAnimator valueAnimator) {
            TabLayout.this.scrollTo(((Integer) valueAnimator.getAnimatedValue()).intValue(), 0);
        }
    }

    private class b implements ViewPager.i {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private boolean f6894a;

        b() {
        }

        @Override // androidx.viewpager.widget.ViewPager.i
        public void a(ViewPager viewPager, androidx.viewpager.widget.a aVar, androidx.viewpager.widget.a aVar2) {
            TabLayout tabLayout = TabLayout.this;
            if (tabLayout.M == viewPager) {
                tabLayout.G(aVar2, this.f6894a);
            }
        }

        void b(boolean z) {
            this.f6894a = z;
        }
    }

    @Deprecated
    public interface c<T extends g> {
        void a(T t);

        void b(T t);

        void c(T t);
    }

    public interface d extends c<g> {
    }

    private class e extends DataSetObserver {
        e() {
        }

        @Override // android.database.DataSetObserver
        public void onChanged() {
            TabLayout.this.z();
        }

        @Override // android.database.DataSetObserver
        public void onInvalidated() {
            TabLayout.this.z();
        }
    }

    class f extends LinearLayout {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        ValueAnimator f6897b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f6898c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        float f6899d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private int f6900e;

        class a implements ValueAnimator.AnimatorUpdateListener {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            final /* synthetic */ View f6902a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ View f6903b;

            a(View view, View view2) {
                this.f6902a = view;
                this.f6903b = view2;
            }

            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                f.this.g(this.f6902a, this.f6903b, valueAnimator.getAnimatedFraction());
            }
        }

        class b extends AnimatorListenerAdapter {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            final /* synthetic */ int f6905a;

            b(int i2) {
                this.f6905a = i2;
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                f.this.f6898c = this.f6905a;
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                f.this.f6898c = this.f6905a;
            }
        }

        f(Context context) {
            super(context);
            this.f6898c = -1;
            this.f6900e = -1;
            setWillNotDraw(false);
        }

        private void d() {
            View childAt = getChildAt(this.f6898c);
            com.google.android.material.tabs.b bVar = TabLayout.this.H;
            TabLayout tabLayout = TabLayout.this;
            bVar.d(tabLayout, childAt, tabLayout.o);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void g(View view, View view2, float f2) {
            if (view != null && view.getWidth() > 0) {
                com.google.android.material.tabs.b bVar = TabLayout.this.H;
                TabLayout tabLayout = TabLayout.this;
                bVar.c(tabLayout, view, view2, f2, tabLayout.o);
            } else {
                Drawable drawable = TabLayout.this.o;
                drawable.setBounds(-1, drawable.getBounds().top, -1, TabLayout.this.o.getBounds().bottom);
            }
            b0.h0(this);
        }

        private void h(boolean z, int i2, int i3) {
            View childAt = getChildAt(this.f6898c);
            View childAt2 = getChildAt(i2);
            if (childAt2 == null) {
                d();
                return;
            }
            a aVar = new a(childAt, childAt2);
            if (!z) {
                this.f6897b.removeAllUpdateListeners();
                this.f6897b.addUpdateListener(aVar);
                return;
            }
            ValueAnimator valueAnimator = new ValueAnimator();
            this.f6897b = valueAnimator;
            valueAnimator.setInterpolator(c.b.a.b.m.a.f4096b);
            valueAnimator.setDuration(i3);
            valueAnimator.setFloatValues(0.0f, 1.0f);
            valueAnimator.addUpdateListener(aVar);
            valueAnimator.addListener(new b(i2));
            valueAnimator.start();
        }

        void b(int i2, int i3) {
            ValueAnimator valueAnimator = this.f6897b;
            if (valueAnimator != null && valueAnimator.isRunning()) {
                this.f6897b.cancel();
            }
            h(true, i2, i3);
        }

        boolean c() {
            int childCount = getChildCount();
            for (int i2 = 0; i2 < childCount; i2++) {
                if (getChildAt(i2).getWidth() <= 0) {
                    return true;
                }
            }
            return false;
        }

        @Override // android.view.View
        public void draw(Canvas canvas) {
            int iHeight = TabLayout.this.o.getBounds().height();
            if (iHeight < 0) {
                iHeight = TabLayout.this.o.getIntrinsicHeight();
            }
            int i2 = TabLayout.this.B;
            int height = 0;
            if (i2 == 0) {
                height = getHeight() - iHeight;
                iHeight = getHeight();
            } else if (i2 == 1) {
                height = (getHeight() - iHeight) / 2;
                iHeight = (getHeight() + iHeight) / 2;
            } else if (i2 != 2) {
                iHeight = i2 != 3 ? 0 : getHeight();
            }
            if (TabLayout.this.o.getBounds().width() > 0) {
                Rect bounds = TabLayout.this.o.getBounds();
                TabLayout.this.o.setBounds(bounds.left, height, bounds.right, iHeight);
                TabLayout tabLayout = TabLayout.this;
                Drawable drawableR = tabLayout.o;
                if (tabLayout.p != 0) {
                    drawableR = androidx.core.graphics.drawable.a.r(drawableR);
                    if (Build.VERSION.SDK_INT == 21) {
                        drawableR.setColorFilter(TabLayout.this.p, PorterDuff.Mode.SRC_IN);
                    } else {
                        androidx.core.graphics.drawable.a.n(drawableR, TabLayout.this.p);
                    }
                }
                drawableR.draw(canvas);
            }
            super.draw(canvas);
        }

        void e(int i2, float f2) {
            ValueAnimator valueAnimator = this.f6897b;
            if (valueAnimator != null && valueAnimator.isRunning()) {
                this.f6897b.cancel();
            }
            this.f6898c = i2;
            this.f6899d = f2;
            g(getChildAt(i2), getChildAt(this.f6898c + 1), this.f6899d);
        }

        void f(int i2) {
            Rect bounds = TabLayout.this.o.getBounds();
            TabLayout.this.o.setBounds(bounds.left, 0, bounds.right, i2);
            requestLayout();
        }

        @Override // android.widget.LinearLayout, android.view.ViewGroup, android.view.View
        protected void onLayout(boolean z, int i2, int i3, int i4, int i5) {
            super.onLayout(z, i2, i3, i4, i5);
            ValueAnimator valueAnimator = this.f6897b;
            if (valueAnimator == null || !valueAnimator.isRunning()) {
                d();
            } else {
                h(false, this.f6898c, -1);
            }
        }

        @Override // android.widget.LinearLayout, android.view.View
        protected void onMeasure(int i2, int i3) {
            super.onMeasure(i2, i3);
            if (View.MeasureSpec.getMode(i2) != 1073741824) {
                return;
            }
            TabLayout tabLayout = TabLayout.this;
            boolean z = true;
            if (tabLayout.z == 1 || tabLayout.C == 2) {
                int childCount = getChildCount();
                int iMax = 0;
                for (int i4 = 0; i4 < childCount; i4++) {
                    View childAt = getChildAt(i4);
                    if (childAt.getVisibility() == 0) {
                        iMax = Math.max(iMax, childAt.getMeasuredWidth());
                    }
                }
                if (iMax <= 0) {
                    return;
                }
                if (iMax * childCount <= getMeasuredWidth() - (((int) r.b(getContext(), 16)) * 2)) {
                    boolean z2 = false;
                    for (int i5 = 0; i5 < childCount; i5++) {
                        LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) getChildAt(i5).getLayoutParams();
                        if (layoutParams.width != iMax || layoutParams.weight != 0.0f) {
                            layoutParams.width = iMax;
                            layoutParams.weight = 0.0f;
                            z2 = true;
                        }
                    }
                    z = z2;
                } else {
                    TabLayout tabLayout2 = TabLayout.this;
                    tabLayout2.z = 0;
                    tabLayout2.O(false);
                }
                if (z) {
                    super.onMeasure(i2, i3);
                }
            }
        }

        @Override // android.widget.LinearLayout, android.view.View
        public void onRtlPropertiesChanged(int i2) {
            super.onRtlPropertiesChanged(i2);
            if (Build.VERSION.SDK_INT >= 23 || this.f6900e == i2) {
                return;
            }
            requestLayout();
            this.f6900e = i2;
        }
    }

    public static class g {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private Object f6907a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private Drawable f6908b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private CharSequence f6909c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private CharSequence f6910d;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private View f6912f;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public TabLayout f6914h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public i f6915i;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private int f6911e = -1;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private int f6913g = 1;
        private int j = -1;

        public View e() {
            return this.f6912f;
        }

        public Drawable f() {
            return this.f6908b;
        }

        public int g() {
            return this.f6911e;
        }

        public int h() {
            return this.f6913g;
        }

        public CharSequence i() {
            return this.f6909c;
        }

        public boolean j() {
            TabLayout tabLayout = this.f6914h;
            if (tabLayout != null) {
                return tabLayout.getSelectedTabPosition() == this.f6911e;
            }
            throw new IllegalArgumentException("Tab not attached to a TabLayout");
        }

        void k() {
            this.f6914h = null;
            this.f6915i = null;
            this.f6907a = null;
            this.f6908b = null;
            this.j = -1;
            this.f6909c = null;
            this.f6910d = null;
            this.f6911e = -1;
            this.f6912f = null;
        }

        public void l() {
            TabLayout tabLayout = this.f6914h;
            if (tabLayout == null) {
                throw new IllegalArgumentException("Tab not attached to a TabLayout");
            }
            tabLayout.E(this);
        }

        public g m(CharSequence charSequence) {
            this.f6910d = charSequence;
            s();
            return this;
        }

        public g n(int i2) {
            return o(LayoutInflater.from(this.f6915i.getContext()).inflate(i2, (ViewGroup) this.f6915i, false));
        }

        public g o(View view) {
            this.f6912f = view;
            s();
            return this;
        }

        public g p(Drawable drawable) {
            this.f6908b = drawable;
            TabLayout tabLayout = this.f6914h;
            if (tabLayout.z == 1 || tabLayout.C == 2) {
                tabLayout.O(true);
            }
            s();
            if (c.b.a.b.n.b.f4137a && this.f6915i.l() && this.f6915i.f6923f.isVisible()) {
                this.f6915i.invalidate();
            }
            return this;
        }

        void q(int i2) {
            this.f6911e = i2;
        }

        public g r(CharSequence charSequence) {
            if (TextUtils.isEmpty(this.f6910d) && !TextUtils.isEmpty(charSequence)) {
                this.f6915i.setContentDescription(charSequence);
            }
            this.f6909c = charSequence;
            s();
            return this;
        }

        void s() {
            i iVar = this.f6915i;
            if (iVar != null) {
                iVar.t();
            }
        }
    }

    public static class h implements ViewPager.j {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final WeakReference<TabLayout> f6916a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f6917b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private int f6918c;

        public h(TabLayout tabLayout) {
            this.f6916a = new WeakReference<>(tabLayout);
        }

        @Override // androidx.viewpager.widget.ViewPager.j
        public void a(int i2, float f2, int i3) {
            TabLayout tabLayout = this.f6916a.get();
            if (tabLayout != null) {
                int i4 = this.f6918c;
                tabLayout.I(i2, f2, i4 != 2 || this.f6917b == 1, (i4 == 2 && this.f6917b == 0) ? false : true);
            }
        }

        @Override // androidx.viewpager.widget.ViewPager.j
        public void b(int i2) {
            this.f6917b = this.f6918c;
            this.f6918c = i2;
        }

        @Override // androidx.viewpager.widget.ViewPager.j
        public void c(int i2) {
            TabLayout tabLayout = this.f6916a.get();
            if (tabLayout == null || tabLayout.getSelectedTabPosition() == i2 || i2 >= tabLayout.getTabCount()) {
                return;
            }
            int i3 = this.f6918c;
            tabLayout.F(tabLayout.w(i2), i3 == 0 || (i3 == 2 && this.f6917b == 0));
        }

        void d() {
            this.f6918c = 0;
            this.f6917b = 0;
        }
    }

    public final class i extends LinearLayout {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private g f6919b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private TextView f6920c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private ImageView f6921d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private View f6922e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private c.b.a.b.n.a f6923f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private View f6924g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private TextView f6925h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private ImageView f6926i;
        private Drawable j;
        private int k;

        class a implements View.OnLayoutChangeListener {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            final /* synthetic */ View f6927a;

            a(View view) {
                this.f6927a = view;
            }

            @Override // android.view.View.OnLayoutChangeListener
            public void onLayoutChange(View view, int i2, int i3, int i4, int i5, int i6, int i7, int i8, int i9) {
                if (this.f6927a.getVisibility() == 0) {
                    i.this.s(this.f6927a);
                }
            }
        }

        public i(Context context) {
            super(context);
            this.k = 2;
            u(context);
            b0.D0(this, TabLayout.this.f6890g, TabLayout.this.f6891h, TabLayout.this.f6892i, TabLayout.this.j);
            setGravity(17);
            setOrientation(!TabLayout.this.D ? 1 : 0);
            setClickable(true);
            b0.E0(this, z.b(getContext(), 1002));
        }

        private void f(View view) {
            if (view == null) {
                return;
            }
            view.addOnLayoutChangeListener(new a(view));
        }

        private float g(Layout layout, int i2, float f2) {
            return layout.getLineWidth(i2) * (f2 / layout.getPaint().getTextSize());
        }

        private c.b.a.b.n.a getBadge() {
            return this.f6923f;
        }

        private c.b.a.b.n.a getOrCreateBadge() {
            if (this.f6923f == null) {
                this.f6923f = c.b.a.b.n.a.c(getContext());
            }
            r();
            c.b.a.b.n.a aVar = this.f6923f;
            if (aVar != null) {
                return aVar;
            }
            throw new IllegalStateException("Unable to create badge");
        }

        private void h(boolean z) {
            setClipChildren(z);
            setClipToPadding(z);
            ViewGroup viewGroup = (ViewGroup) getParent();
            if (viewGroup != null) {
                viewGroup.setClipChildren(z);
                viewGroup.setClipToPadding(z);
            }
        }

        private FrameLayout i() {
            FrameLayout frameLayout = new FrameLayout(getContext());
            frameLayout.setLayoutParams(new FrameLayout.LayoutParams(-2, -2));
            return frameLayout;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void j(Canvas canvas) {
            Drawable drawable = this.j;
            if (drawable != null) {
                drawable.setBounds(getLeft(), getTop(), getRight(), getBottom());
                this.j.draw(canvas);
            }
        }

        private FrameLayout k(View view) {
            if ((view == this.f6921d || view == this.f6920c) && c.b.a.b.n.b.f4137a) {
                return (FrameLayout) view.getParent();
            }
            return null;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public boolean l() {
            return this.f6923f != null;
        }

        private void m() {
            ViewGroup viewGroup;
            if (c.b.a.b.n.b.f4137a) {
                FrameLayout frameLayoutI = i();
                addView(frameLayoutI, 0);
                viewGroup = frameLayoutI;
            } else {
                viewGroup = this;
            }
            ImageView imageView = (ImageView) LayoutInflater.from(getContext()).inflate(c.b.a.b.h.f4058a, viewGroup, false);
            this.f6921d = imageView;
            viewGroup.addView(imageView, 0);
        }

        private void n() {
            ViewGroup viewGroup;
            if (c.b.a.b.n.b.f4137a) {
                FrameLayout frameLayoutI = i();
                addView(frameLayoutI);
                viewGroup = frameLayoutI;
            } else {
                viewGroup = this;
            }
            TextView textView = (TextView) LayoutInflater.from(getContext()).inflate(c.b.a.b.h.f4059b, viewGroup, false);
            this.f6920c = textView;
            viewGroup.addView(textView);
        }

        private void p(View view) {
            if (l() && view != null) {
                h(false);
                c.b.a.b.n.b.a(this.f6923f, view, k(view));
                this.f6922e = view;
            }
        }

        private void q() {
            if (l()) {
                h(true);
                View view = this.f6922e;
                if (view != null) {
                    c.b.a.b.n.b.b(this.f6923f, view);
                    this.f6922e = null;
                }
            }
        }

        private void r() {
            g gVar;
            g gVar2;
            if (l()) {
                if (this.f6924g != null) {
                    q();
                    return;
                }
                if (this.f6921d != null && (gVar2 = this.f6919b) != null && gVar2.f() != null) {
                    View view = this.f6922e;
                    ImageView imageView = this.f6921d;
                    if (view == imageView) {
                        s(imageView);
                        return;
                    } else {
                        q();
                        p(this.f6921d);
                        return;
                    }
                }
                if (this.f6920c == null || (gVar = this.f6919b) == null || gVar.h() != 1) {
                    q();
                    return;
                }
                View view2 = this.f6922e;
                TextView textView = this.f6920c;
                if (view2 == textView) {
                    s(textView);
                } else {
                    q();
                    p(this.f6920c);
                }
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void s(View view) {
            if (l() && view == this.f6922e) {
                c.b.a.b.n.b.c(this.f6923f, view, k(view));
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void u(Context context) {
            GradientDrawable gradientDrawable;
            int i2 = TabLayout.this.t;
            if (i2 != 0) {
                Drawable drawableB = b.a.k.a.a.b(context, i2);
                this.j = drawableB;
                if (drawableB != null && drawableB.isStateful()) {
                    this.j.setState(getDrawableState());
                }
            } else {
                this.j = null;
            }
            GradientDrawable gradientDrawable2 = new GradientDrawable();
            gradientDrawable2.setColor(0);
            Drawable layerDrawable = gradientDrawable2;
            if (TabLayout.this.n != null) {
                GradientDrawable gradientDrawable3 = new GradientDrawable();
                gradientDrawable3.setCornerRadius(1.0E-5f);
                gradientDrawable3.setColor(-1);
                ColorStateList colorStateListA = c.b.a.b.a0.b.a(TabLayout.this.n);
                if (Build.VERSION.SDK_INT >= 21) {
                    boolean z = TabLayout.this.G;
                    if (z) {
                        gradientDrawable = gradientDrawable2;
                        gradientDrawable = null;
                    }
                    layerDrawable = new RippleDrawable(colorStateListA, gradientDrawable, z ? null : gradientDrawable3);
                } else {
                    Drawable drawableR = androidx.core.graphics.drawable.a.r(gradientDrawable3);
                    androidx.core.graphics.drawable.a.o(drawableR, colorStateListA);
                    layerDrawable = new LayerDrawable(new Drawable[]{gradientDrawable2, drawableR});
                }
            }
            b0.u0(this, layerDrawable);
            TabLayout.this.invalidate();
        }

        private void w(TextView textView, ImageView imageView) {
            g gVar = this.f6919b;
            Drawable drawableMutate = (gVar == null || gVar.f() == null) ? null : androidx.core.graphics.drawable.a.r(this.f6919b.f()).mutate();
            g gVar2 = this.f6919b;
            CharSequence charSequenceI = gVar2 != null ? gVar2.i() : null;
            if (imageView != null) {
                if (drawableMutate != null) {
                    imageView.setImageDrawable(drawableMutate);
                    imageView.setVisibility(0);
                    setVisibility(0);
                } else {
                    imageView.setVisibility(8);
                    imageView.setImageDrawable(null);
                }
            }
            boolean z = !TextUtils.isEmpty(charSequenceI);
            if (textView != null) {
                if (z) {
                    textView.setText(charSequenceI);
                    if (this.f6919b.f6913g == 1) {
                        textView.setVisibility(0);
                    } else {
                        textView.setVisibility(8);
                    }
                    setVisibility(0);
                } else {
                    textView.setVisibility(8);
                    textView.setText((CharSequence) null);
                }
            }
            if (imageView != null) {
                ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) imageView.getLayoutParams();
                int iB = (z && imageView.getVisibility() == 0) ? (int) r.b(getContext(), 8) : 0;
                if (TabLayout.this.D) {
                    if (iB != b.g.l.k.a(marginLayoutParams)) {
                        b.g.l.k.c(marginLayoutParams, iB);
                        marginLayoutParams.bottomMargin = 0;
                        imageView.setLayoutParams(marginLayoutParams);
                        imageView.requestLayout();
                    }
                } else if (iB != marginLayoutParams.bottomMargin) {
                    marginLayoutParams.bottomMargin = iB;
                    b.g.l.k.c(marginLayoutParams, 0);
                    imageView.setLayoutParams(marginLayoutParams);
                    imageView.requestLayout();
                }
            }
            g gVar3 = this.f6919b;
            CharSequence charSequence = gVar3 != null ? gVar3.f6910d : null;
            int i2 = Build.VERSION.SDK_INT;
            if (i2 < 21 || i2 > 23) {
                if (!z) {
                    charSequenceI = charSequence;
                }
                d1.a(this, charSequenceI);
            }
        }

        @Override // android.view.ViewGroup, android.view.View
        protected void drawableStateChanged() {
            super.drawableStateChanged();
            int[] drawableState = getDrawableState();
            Drawable drawable = this.j;
            boolean state = false;
            if (drawable != null && drawable.isStateful()) {
                state = false | this.j.setState(drawableState);
            }
            if (state) {
                invalidate();
                TabLayout.this.invalidate();
            }
        }

        int getContentHeight() {
            View[] viewArr = {this.f6920c, this.f6921d, this.f6924g};
            int iMax = 0;
            int iMin = 0;
            boolean z = false;
            for (int i2 = 0; i2 < 3; i2++) {
                View view = viewArr[i2];
                if (view != null && view.getVisibility() == 0) {
                    iMin = z ? Math.min(iMin, view.getTop()) : view.getTop();
                    iMax = z ? Math.max(iMax, view.getBottom()) : view.getBottom();
                    z = true;
                }
            }
            return iMax - iMin;
        }

        int getContentWidth() {
            View[] viewArr = {this.f6920c, this.f6921d, this.f6924g};
            int iMax = 0;
            int iMin = 0;
            boolean z = false;
            for (int i2 = 0; i2 < 3; i2++) {
                View view = viewArr[i2];
                if (view != null && view.getVisibility() == 0) {
                    iMin = z ? Math.min(iMin, view.getLeft()) : view.getLeft();
                    iMax = z ? Math.max(iMax, view.getRight()) : view.getRight();
                    z = true;
                }
            }
            return iMax - iMin;
        }

        public g getTab() {
            return this.f6919b;
        }

        void o() {
            setTab(null);
            setSelected(false);
        }

        @Override // android.view.View
        public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
            super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
            c.b.a.b.n.a aVar = this.f6923f;
            if (aVar != null && aVar.isVisible()) {
                accessibilityNodeInfo.setContentDescription(((Object) getContentDescription()) + ", " + ((Object) this.f6923f.g()));
            }
            b.g.l.k0.c cVarD0 = b.g.l.k0.c.D0(accessibilityNodeInfo);
            cVarD0.e0(b.g.l.k0.c.C0056c.f(0, 1, this.f6919b.g(), 1, false, isSelected()));
            if (isSelected()) {
                cVarD0.c0(false);
                cVarD0.T(b.g.l.k0.c.a.f3242e);
            }
            cVarD0.r0(getResources().getString(c.b.a.b.j.f4075h));
        }

        @Override // android.widget.LinearLayout, android.view.View
        public void onMeasure(int i2, int i3) {
            Layout layout;
            int size = View.MeasureSpec.getSize(i2);
            int mode = View.MeasureSpec.getMode(i2);
            int tabMaxWidth = TabLayout.this.getTabMaxWidth();
            if (tabMaxWidth > 0 && (mode == 0 || size > tabMaxWidth)) {
                i2 = View.MeasureSpec.makeMeasureSpec(TabLayout.this.u, Integer.MIN_VALUE);
            }
            super.onMeasure(i2, i3);
            if (this.f6920c != null) {
                float f2 = TabLayout.this.r;
                int i4 = this.k;
                ImageView imageView = this.f6921d;
                boolean z = true;
                if (imageView == null || imageView.getVisibility() != 0) {
                    TextView textView = this.f6920c;
                    if (textView != null && textView.getLineCount() > 1) {
                        f2 = TabLayout.this.s;
                    }
                } else {
                    i4 = 1;
                }
                float textSize = this.f6920c.getTextSize();
                int lineCount = this.f6920c.getLineCount();
                int iD = androidx.core.widget.j.d(this.f6920c);
                if (f2 != textSize || (iD >= 0 && i4 != iD)) {
                    if (TabLayout.this.C == 1 && f2 > textSize && lineCount == 1 && ((layout = this.f6920c.getLayout()) == null || g(layout, 0, f2) > (getMeasuredWidth() - getPaddingLeft()) - getPaddingRight())) {
                        z = false;
                    }
                    if (z) {
                        this.f6920c.setTextSize(0, f2);
                        this.f6920c.setMaxLines(i4);
                        super.onMeasure(i2, i3);
                    }
                }
            }
        }

        @Override // android.view.View
        public boolean performClick() {
            boolean zPerformClick = super.performClick();
            if (this.f6919b == null) {
                return zPerformClick;
            }
            if (!zPerformClick) {
                playSoundEffect(0);
            }
            this.f6919b.l();
            return true;
        }

        @Override // android.view.View
        public void setSelected(boolean z) {
            boolean z2 = isSelected() != z;
            super.setSelected(z);
            if (z2 && z && Build.VERSION.SDK_INT < 16) {
                sendAccessibilityEvent(4);
            }
            TextView textView = this.f6920c;
            if (textView != null) {
                textView.setSelected(z);
            }
            ImageView imageView = this.f6921d;
            if (imageView != null) {
                imageView.setSelected(z);
            }
            View view = this.f6924g;
            if (view != null) {
                view.setSelected(z);
            }
        }

        void setTab(g gVar) {
            if (gVar != this.f6919b) {
                this.f6919b = gVar;
                t();
            }
        }

        final void t() {
            g gVar = this.f6919b;
            Drawable drawableMutate = null;
            View viewE = gVar != null ? gVar.e() : null;
            if (viewE != null) {
                ViewParent parent = viewE.getParent();
                if (parent != this) {
                    if (parent != null) {
                        ((ViewGroup) parent).removeView(viewE);
                    }
                    addView(viewE);
                }
                this.f6924g = viewE;
                TextView textView = this.f6920c;
                if (textView != null) {
                    textView.setVisibility(8);
                }
                ImageView imageView = this.f6921d;
                if (imageView != null) {
                    imageView.setVisibility(8);
                    this.f6921d.setImageDrawable(null);
                }
                TextView textView2 = (TextView) viewE.findViewById(R.id.text1);
                this.f6925h = textView2;
                if (textView2 != null) {
                    this.k = androidx.core.widget.j.d(textView2);
                }
                this.f6926i = (ImageView) viewE.findViewById(R.id.icon);
            } else {
                View view = this.f6924g;
                if (view != null) {
                    removeView(view);
                    this.f6924g = null;
                }
                this.f6925h = null;
                this.f6926i = null;
            }
            if (this.f6924g == null) {
                if (this.f6921d == null) {
                    m();
                }
                if (gVar != null && gVar.f() != null) {
                    drawableMutate = androidx.core.graphics.drawable.a.r(gVar.f()).mutate();
                }
                if (drawableMutate != null) {
                    androidx.core.graphics.drawable.a.o(drawableMutate, TabLayout.this.m);
                    PorterDuff.Mode mode = TabLayout.this.q;
                    if (mode != null) {
                        androidx.core.graphics.drawable.a.p(drawableMutate, mode);
                    }
                }
                if (this.f6920c == null) {
                    n();
                    this.k = androidx.core.widget.j.d(this.f6920c);
                }
                androidx.core.widget.j.q(this.f6920c, TabLayout.this.k);
                ColorStateList colorStateList = TabLayout.this.l;
                if (colorStateList != null) {
                    this.f6920c.setTextColor(colorStateList);
                }
                w(this.f6920c, this.f6921d);
                r();
                f(this.f6921d);
                f(this.f6920c);
            } else {
                TextView textView3 = this.f6925h;
                if (textView3 != null || this.f6926i != null) {
                    w(textView3, this.f6926i);
                }
            }
            if (gVar != null && !TextUtils.isEmpty(gVar.f6910d)) {
                setContentDescription(gVar.f6910d);
            }
            setSelected(gVar != null && gVar.j());
        }

        final void v() {
            setOrientation(!TabLayout.this.D ? 1 : 0);
            TextView textView = this.f6925h;
            if (textView == null && this.f6926i == null) {
                w(this.f6920c, this.f6921d);
            } else {
                w(textView, this.f6926i);
            }
        }
    }

    public static class j implements d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final ViewPager f6929a;

        public j(ViewPager viewPager) {
            this.f6929a = viewPager;
        }

        @Override // com.google.android.material.tabs.TabLayout.c
        public void a(g gVar) {
        }

        @Override // com.google.android.material.tabs.TabLayout.c
        public void b(g gVar) {
            this.f6929a.setCurrentItem(gVar.g());
        }

        @Override // com.google.android.material.tabs.TabLayout.c
        public void c(g gVar) {
        }
    }

    public TabLayout(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, c.b.a.b.b.F);
    }

    private void D(int i2) {
        i iVar = (i) this.f6889f.getChildAt(i2);
        this.f6889f.removeViewAt(i2);
        if (iVar != null) {
            iVar.o();
            this.S.a(iVar);
        }
        requestLayout();
    }

    private void L(ViewPager viewPager, boolean z, boolean z2) {
        ViewPager viewPager2 = this.M;
        if (viewPager2 != null) {
            h hVar = this.P;
            if (hVar != null) {
                viewPager2.J(hVar);
            }
            b bVar = this.Q;
            if (bVar != null) {
                this.M.I(bVar);
            }
        }
        c cVar = this.K;
        if (cVar != null) {
            C(cVar);
            this.K = null;
        }
        if (viewPager != null) {
            this.M = viewPager;
            if (this.P == null) {
                this.P = new h(this);
            }
            this.P.d();
            viewPager.c(this.P);
            j jVar = new j(viewPager);
            this.K = jVar;
            c(jVar);
            androidx.viewpager.widget.a adapter = viewPager.getAdapter();
            if (adapter != null) {
                G(adapter, z);
            }
            if (this.Q == null) {
                this.Q = new b();
            }
            this.Q.b(z);
            viewPager.b(this.Q);
            H(viewPager.getCurrentItem(), 0.0f, true);
        } else {
            this.M = null;
            G(null, false);
        }
        this.R = z2;
    }

    private void M() {
        int size = this.f6887d.size();
        for (int i2 = 0; i2 < size; i2++) {
            this.f6887d.get(i2).s();
        }
    }

    private void N(LinearLayout.LayoutParams layoutParams) {
        if (this.C == 1 && this.z == 0) {
            layoutParams.width = 0;
            layoutParams.weight = 1.0f;
        } else {
            layoutParams.width = -2;
            layoutParams.weight = 0.0f;
        }
    }

    private void g(com.google.android.material.tabs.c cVar) {
        g gVarY = y();
        CharSequence charSequence = cVar.f6930b;
        if (charSequence != null) {
            gVarY.r(charSequence);
        }
        Drawable drawable = cVar.f6931c;
        if (drawable != null) {
            gVarY.p(drawable);
        }
        int i2 = cVar.f6932d;
        if (i2 != 0) {
            gVarY.n(i2);
        }
        if (!TextUtils.isEmpty(cVar.getContentDescription())) {
            gVarY.m(cVar.getContentDescription());
        }
        d(gVarY);
    }

    private int getDefaultHeight() {
        int size = this.f6887d.size();
        boolean z = false;
        for (int i2 = 0; i2 < size; i2++) {
            g gVar = this.f6887d.get(i2);
            if (gVar != null && gVar.f() != null && !TextUtils.isEmpty(gVar.i())) {
                z = true;
                break;
            }
        }
        return (!z || this.D) ? 48 : 72;
    }

    private int getTabMinWidth() {
        int i2 = this.v;
        if (i2 != -1) {
            return i2;
        }
        int i3 = this.C;
        if (i3 == 0 || i3 == 2) {
            return this.x;
        }
        return 0;
    }

    private int getTabScrollRange() {
        return Math.max(0, ((this.f6889f.getWidth() - getWidth()) - getPaddingLeft()) - getPaddingRight());
    }

    private void h(g gVar) {
        i iVar = gVar.f6915i;
        iVar.setSelected(false);
        iVar.setActivated(false);
        this.f6889f.addView(iVar, gVar.g(), p());
    }

    private void i(View view) {
        if (!(view instanceof com.google.android.material.tabs.c)) {
            throw new IllegalArgumentException("Only TabItem instances can be added to TabLayout");
        }
        g((com.google.android.material.tabs.c) view);
    }

    private void j(int i2) {
        if (i2 == -1) {
            return;
        }
        if (getWindowToken() == null || !b0.U(this) || this.f6889f.c()) {
            H(i2, 0.0f, true);
            return;
        }
        int scrollX = getScrollX();
        int iM = m(i2, 0.0f);
        if (scrollX != iM) {
            v();
            this.L.setIntValues(scrollX, iM);
            this.L.start();
        }
        this.f6889f.b(i2, this.A);
    }

    private void k(int i2) {
        if (i2 == 0) {
            Log.w("TabLayout", "MODE_SCROLLABLE + GRAVITY_FILL is not supported, GRAVITY_START will be used instead");
        } else if (i2 == 1) {
            this.f6889f.setGravity(1);
            return;
        } else if (i2 != 2) {
            return;
        }
        this.f6889f.setGravity(8388611);
    }

    private void l() {
        int i2 = this.C;
        b0.D0(this.f6889f, (i2 == 0 || i2 == 2) ? Math.max(0, this.y - this.f6890g) : 0, 0, 0, 0);
        int i3 = this.C;
        if (i3 == 0) {
            k(this.z);
        } else if (i3 == 1 || i3 == 2) {
            if (this.z == 2) {
                Log.w("TabLayout", "GRAVITY_START is not supported with the current tab mode, GRAVITY_CENTER will be used instead");
            }
            this.f6889f.setGravity(1);
        }
        O(true);
    }

    private int m(int i2, float f2) {
        int i3 = this.C;
        if (i3 != 0 && i3 != 2) {
            return 0;
        }
        View childAt = this.f6889f.getChildAt(i2);
        int i4 = i2 + 1;
        View childAt2 = i4 < this.f6889f.getChildCount() ? this.f6889f.getChildAt(i4) : null;
        int width = childAt != null ? childAt.getWidth() : 0;
        int width2 = childAt2 != null ? childAt2.getWidth() : 0;
        int left = (childAt.getLeft() + (width / 2)) - (getWidth() / 2);
        int i5 = (int) ((width + width2) * 0.5f * f2);
        return b0.D(this) == 0 ? left + i5 : left - i5;
    }

    private void n(g gVar, int i2) {
        gVar.q(i2);
        this.f6887d.add(i2, gVar);
        int size = this.f6887d.size();
        while (true) {
            i2++;
            if (i2 >= size) {
                return;
            } else {
                this.f6887d.get(i2).q(i2);
            }
        }
    }

    private static ColorStateList o(int i2, int i3) {
        return new ColorStateList(new int[][]{HorizontalScrollView.SELECTED_STATE_SET, HorizontalScrollView.EMPTY_STATE_SET}, new int[]{i3, i2});
    }

    private LinearLayout.LayoutParams p() {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -1);
        N(layoutParams);
        return layoutParams;
    }

    private i r(g gVar) {
        b.g.k.e<i> eVar = this.S;
        i iVarB = eVar != null ? eVar.b() : null;
        if (iVarB == null) {
            iVarB = new i(getContext());
        }
        iVarB.setTab(gVar);
        iVarB.setFocusable(true);
        iVarB.setMinimumWidth(getTabMinWidth());
        if (TextUtils.isEmpty(gVar.f6910d)) {
            iVarB.setContentDescription(gVar.f6909c);
        } else {
            iVarB.setContentDescription(gVar.f6910d);
        }
        return iVarB;
    }

    private void s(g gVar) {
        for (int size = this.J.size() - 1; size >= 0; size--) {
            this.J.get(size).c(gVar);
        }
    }

    private void setSelectedTabView(int i2) {
        int childCount = this.f6889f.getChildCount();
        if (i2 < childCount) {
            int i3 = 0;
            while (i3 < childCount) {
                View childAt = this.f6889f.getChildAt(i3);
                boolean z = true;
                childAt.setSelected(i3 == i2);
                if (i3 != i2) {
                    z = false;
                }
                childAt.setActivated(z);
                i3++;
            }
        }
    }

    private void t(g gVar) {
        for (int size = this.J.size() - 1; size >= 0; size--) {
            this.J.get(size).b(gVar);
        }
    }

    private void u(g gVar) {
        for (int size = this.J.size() - 1; size >= 0; size--) {
            this.J.get(size).a(gVar);
        }
    }

    private void v() {
        if (this.L == null) {
            ValueAnimator valueAnimator = new ValueAnimator();
            this.L = valueAnimator;
            valueAnimator.setInterpolator(c.b.a.b.m.a.f4096b);
            this.L.setDuration(this.A);
            this.L.addUpdateListener(new a());
        }
    }

    protected boolean A(g gVar) {
        return f6886c.a(gVar);
    }

    public void B() {
        for (int childCount = this.f6889f.getChildCount() - 1; childCount >= 0; childCount--) {
            D(childCount);
        }
        Iterator<g> it = this.f6887d.iterator();
        while (it.hasNext()) {
            g next = it.next();
            it.remove();
            next.k();
            A(next);
        }
        this.f6888e = null;
    }

    @Deprecated
    public void C(c cVar) {
        this.J.remove(cVar);
    }

    public void E(g gVar) {
        F(gVar, true);
    }

    public void F(g gVar, boolean z) {
        g gVar2 = this.f6888e;
        if (gVar2 == gVar) {
            if (gVar2 != null) {
                s(gVar);
                j(gVar.g());
                return;
            }
            return;
        }
        int iG = gVar != null ? gVar.g() : -1;
        if (z) {
            if ((gVar2 == null || gVar2.g() == -1) && iG != -1) {
                H(iG, 0.0f, true);
            } else {
                j(iG);
            }
            if (iG != -1) {
                setSelectedTabView(iG);
            }
        }
        this.f6888e = gVar;
        if (gVar2 != null) {
            u(gVar2);
        }
        if (gVar != null) {
            t(gVar);
        }
    }

    void G(androidx.viewpager.widget.a aVar, boolean z) {
        DataSetObserver dataSetObserver;
        androidx.viewpager.widget.a aVar2 = this.N;
        if (aVar2 != null && (dataSetObserver = this.O) != null) {
            aVar2.o(dataSetObserver);
        }
        this.N = aVar;
        if (z && aVar != null) {
            if (this.O == null) {
                this.O = new e();
            }
            aVar.i(this.O);
        }
        z();
    }

    public void H(int i2, float f2, boolean z) {
        I(i2, f2, z, true);
    }

    public void I(int i2, float f2, boolean z, boolean z2) {
        int iRound = Math.round(i2 + f2);
        if (iRound < 0 || iRound >= this.f6889f.getChildCount()) {
            return;
        }
        if (z2) {
            this.f6889f.e(i2, f2);
        }
        ValueAnimator valueAnimator = this.L;
        if (valueAnimator != null && valueAnimator.isRunning()) {
            this.L.cancel();
        }
        scrollTo(m(i2, f2), 0);
        if (z) {
            setSelectedTabView(iRound);
        }
    }

    public void J(int i2, int i3) {
        setTabTextColors(o(i2, i3));
    }

    public void K(ViewPager viewPager, boolean z) {
        L(viewPager, z, false);
    }

    void O(boolean z) {
        for (int i2 = 0; i2 < this.f6889f.getChildCount(); i2++) {
            View childAt = this.f6889f.getChildAt(i2);
            childAt.setMinimumWidth(getTabMinWidth());
            N((LinearLayout.LayoutParams) childAt.getLayoutParams());
            if (z) {
                childAt.requestLayout();
            }
        }
    }

    @Override // android.widget.HorizontalScrollView, android.view.ViewGroup
    public void addView(View view) {
        i(view);
    }

    @Deprecated
    public void c(c cVar) {
        if (this.J.contains(cVar)) {
            return;
        }
        this.J.add(cVar);
    }

    public void d(g gVar) {
        f(gVar, this.f6887d.isEmpty());
    }

    public void e(g gVar, int i2, boolean z) {
        if (gVar.f6914h != this) {
            throw new IllegalArgumentException("Tab belongs to a different TabLayout.");
        }
        n(gVar, i2);
        h(gVar);
        if (z) {
            gVar.l();
        }
    }

    public void f(g gVar, boolean z) {
        e(gVar, this.f6887d.size(), z);
    }

    public int getSelectedTabPosition() {
        g gVar = this.f6888e;
        if (gVar != null) {
            return gVar.g();
        }
        return -1;
    }

    public int getTabCount() {
        return this.f6887d.size();
    }

    public int getTabGravity() {
        return this.z;
    }

    public ColorStateList getTabIconTint() {
        return this.m;
    }

    public int getTabIndicatorAnimationMode() {
        return this.F;
    }

    public int getTabIndicatorGravity() {
        return this.B;
    }

    int getTabMaxWidth() {
        return this.u;
    }

    public int getTabMode() {
        return this.C;
    }

    public ColorStateList getTabRippleColor() {
        return this.n;
    }

    public Drawable getTabSelectedIndicator() {
        return this.o;
    }

    public ColorStateList getTabTextColors() {
        return this.l;
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        c.b.a.b.c0.h.e(this);
        if (this.M == null) {
            ViewParent parent = getParent();
            if (parent instanceof ViewPager) {
                L((ViewPager) parent, true, true);
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        if (this.R) {
            setupWithViewPager(null);
            this.R = false;
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        for (int i2 = 0; i2 < this.f6889f.getChildCount(); i2++) {
            View childAt = this.f6889f.getChildAt(i2);
            if (childAt instanceof i) {
                ((i) childAt).j(canvas);
            }
        }
        super.onDraw(canvas);
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        b.g.l.k0.c.D0(accessibilityNodeInfo).d0(b.g.l.k0.c.b.b(1, getTabCount(), false, 1));
    }

    /* JADX WARN: Code duplicated, block: B:29:0x0080  */
    /* JADX WARN: Code duplicated, block: B:30:0x0082  */
    @Override // android.widget.HorizontalScrollView, android.widget.FrameLayout, android.view.View
    protected void onMeasure(int i2, int i3) {
        int iRound = Math.round(r.b(getContext(), getDefaultHeight()));
        int mode = View.MeasureSpec.getMode(i3);
        boolean z = false;
        if (mode != Integer.MIN_VALUE) {
            if (mode == 0) {
                i3 = View.MeasureSpec.makeMeasureSpec(iRound + getPaddingTop() + getPaddingBottom(), 1073741824);
            }
        } else if (getChildCount() == 1 && View.MeasureSpec.getSize(i3) >= iRound) {
            getChildAt(0).setMinimumHeight(iRound);
        }
        int size = View.MeasureSpec.getSize(i2);
        if (View.MeasureSpec.getMode(i2) != 0) {
            int iB = this.w;
            if (iB <= 0) {
                iB = (int) (size - r.b(getContext(), 56));
            }
            this.u = iB;
        }
        super.onMeasure(i2, i3);
        if (getChildCount() == 1) {
            View childAt = getChildAt(0);
            int i4 = this.C;
            if (i4 == 0) {
                if (childAt.getMeasuredWidth() < getMeasuredWidth()) {
                    z = true;
                }
            } else if (i4 != 1) {
                if (i4 == 2) {
                    if (childAt.getMeasuredWidth() < getMeasuredWidth()) {
                        z = true;
                    }
                }
            } else if (childAt.getMeasuredWidth() != getMeasuredWidth()) {
                z = true;
            }
            if (z) {
                childAt.measure(View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 1073741824), HorizontalScrollView.getChildMeasureSpec(i3, getPaddingTop() + getPaddingBottom(), childAt.getLayoutParams().height));
            }
        }
    }

    protected g q() {
        g gVarB = f6886c.b();
        return gVarB == null ? new g() : gVarB;
    }

    @Override // android.view.View
    public void setElevation(float f2) {
        super.setElevation(f2);
        c.b.a.b.c0.h.d(this, f2);
    }

    public void setInlineLabel(boolean z) {
        if (this.D != z) {
            this.D = z;
            for (int i2 = 0; i2 < this.f6889f.getChildCount(); i2++) {
                View childAt = this.f6889f.getChildAt(i2);
                if (childAt instanceof i) {
                    ((i) childAt).v();
                }
            }
            l();
        }
    }

    public void setInlineLabelResource(int i2) {
        setInlineLabel(getResources().getBoolean(i2));
    }

    @Deprecated
    public void setOnTabSelectedListener(d dVar) {
        setOnTabSelectedListener((c) dVar);
    }

    void setScrollAnimatorListener(Animator.AnimatorListener animatorListener) {
        v();
        this.L.addListener(animatorListener);
    }

    public void setSelectedTabIndicator(Drawable drawable) {
        if (this.o != drawable) {
            if (drawable == null) {
                drawable = new GradientDrawable();
            }
            this.o = drawable;
        }
    }

    public void setSelectedTabIndicatorColor(int i2) {
        this.p = i2;
    }

    public void setSelectedTabIndicatorGravity(int i2) {
        if (this.B != i2) {
            this.B = i2;
            b0.h0(this.f6889f);
        }
    }

    @Deprecated
    public void setSelectedTabIndicatorHeight(int i2) {
        this.f6889f.f(i2);
    }

    public void setTabGravity(int i2) {
        if (this.z != i2) {
            this.z = i2;
            l();
        }
    }

    public void setTabIconTint(ColorStateList colorStateList) {
        if (this.m != colorStateList) {
            this.m = colorStateList;
            M();
        }
    }

    public void setTabIconTintResource(int i2) {
        setTabIconTint(b.a.k.a.a.a(getContext(), i2));
    }

    public void setTabIndicatorAnimationMode(int i2) {
        this.F = i2;
        if (i2 == 0) {
            this.H = new com.google.android.material.tabs.b();
        } else {
            if (i2 == 1) {
                this.H = new com.google.android.material.tabs.a();
                return;
            }
            throw new IllegalArgumentException(i2 + " is not a valid TabIndicatorAnimationMode");
        }
    }

    public void setTabIndicatorFullWidth(boolean z) {
        this.E = z;
        b0.h0(this.f6889f);
    }

    public void setTabMode(int i2) {
        if (i2 != this.C) {
            this.C = i2;
            l();
        }
    }

    public void setTabRippleColor(ColorStateList colorStateList) {
        if (this.n != colorStateList) {
            this.n = colorStateList;
            for (int i2 = 0; i2 < this.f6889f.getChildCount(); i2++) {
                View childAt = this.f6889f.getChildAt(i2);
                if (childAt instanceof i) {
                    ((i) childAt).u(getContext());
                }
            }
        }
    }

    public void setTabRippleColorResource(int i2) {
        setTabRippleColor(b.a.k.a.a.a(getContext(), i2));
    }

    public void setTabTextColors(ColorStateList colorStateList) {
        if (this.l != colorStateList) {
            this.l = colorStateList;
            M();
        }
    }

    @Deprecated
    public void setTabsFromPagerAdapter(androidx.viewpager.widget.a aVar) {
        G(aVar, false);
    }

    public void setUnboundedRipple(boolean z) {
        if (this.G != z) {
            this.G = z;
            for (int i2 = 0; i2 < this.f6889f.getChildCount(); i2++) {
                View childAt = this.f6889f.getChildAt(i2);
                if (childAt instanceof i) {
                    ((i) childAt).u(getContext());
                }
            }
        }
    }

    public void setUnboundedRippleResource(int i2) {
        setUnboundedRipple(getResources().getBoolean(i2));
    }

    public void setupWithViewPager(ViewPager viewPager) {
        K(viewPager, true);
    }

    @Override // android.widget.HorizontalScrollView, android.widget.FrameLayout, android.view.ViewGroup
    public boolean shouldDelayChildPressedState() {
        return getTabScrollRange() > 0;
    }

    public g w(int i2) {
        if (i2 < 0 || i2 >= getTabCount()) {
            return null;
        }
        return this.f6887d.get(i2);
    }

    public boolean x() {
        return this.E;
    }

    public g y() {
        g gVarQ = q();
        gVarQ.f6914h = this;
        gVarQ.f6915i = r(gVarQ);
        if (gVarQ.j != -1) {
            gVarQ.f6915i.setId(gVarQ.j);
        }
        return gVarQ;
    }

    void z() {
        int currentItem;
        B();
        androidx.viewpager.widget.a aVar = this.N;
        if (aVar != null) {
            int iC = aVar.c();
            for (int i2 = 0; i2 < iC; i2++) {
                f(y().r(this.N.e(i2)), false);
            }
            ViewPager viewPager = this.M;
            if (viewPager == null || iC <= 0 || (currentItem = viewPager.getCurrentItem()) == getSelectedTabPosition() || currentItem >= getTabCount()) {
                return;
            }
            E(w(currentItem));
        }
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public TabLayout(Context context, AttributeSet attributeSet, int i2) {
        int i3 = f6885b;
        super(com.google.android.material.theme.a.a.c(context, attributeSet, i2, i3), attributeSet, i2);
        this.f6887d = new ArrayList<>();
        this.o = new GradientDrawable();
        this.p = 0;
        this.u = Integer.MAX_VALUE;
        this.J = new ArrayList<>();
        this.S = new b.g.k.f(12);
        Context context2 = getContext();
        setHorizontalScrollBarEnabled(false);
        f fVar = new f(context2);
        this.f6889f = fVar;
        super.addView(fVar, 0, new FrameLayout.LayoutParams(-2, -1));
        int[] iArr = l.m5;
        int i4 = l.K5;
        TypedArray typedArrayH = p.h(context2, attributeSet, iArr, i2, i3, i4);
        if (getBackground() instanceof ColorDrawable) {
            ColorDrawable colorDrawable = (ColorDrawable) getBackground();
            c.b.a.b.c0.g gVar = new c.b.a.b.c0.g();
            gVar.X(ColorStateList.valueOf(colorDrawable.getColor()));
            gVar.M(context2);
            gVar.W(b0.x(this));
            b0.u0(this, gVar);
        }
        setSelectedTabIndicator(c.b.a.b.z.c.d(context2, typedArrayH, l.s5));
        setSelectedTabIndicatorColor(typedArrayH.getColor(l.v5, 0));
        fVar.f(typedArrayH.getDimensionPixelSize(l.y5, -1));
        setSelectedTabIndicatorGravity(typedArrayH.getInt(l.x5, 0));
        setTabIndicatorFullWidth(typedArrayH.getBoolean(l.w5, true));
        setTabIndicatorAnimationMode(typedArrayH.getInt(l.u5, 0));
        int dimensionPixelSize = typedArrayH.getDimensionPixelSize(l.D5, 0);
        this.j = dimensionPixelSize;
        this.f6892i = dimensionPixelSize;
        this.f6891h = dimensionPixelSize;
        this.f6890g = dimensionPixelSize;
        this.f6890g = typedArrayH.getDimensionPixelSize(l.G5, dimensionPixelSize);
        this.f6891h = typedArrayH.getDimensionPixelSize(l.H5, this.f6891h);
        this.f6892i = typedArrayH.getDimensionPixelSize(l.F5, this.f6892i);
        this.j = typedArrayH.getDimensionPixelSize(l.E5, this.j);
        int resourceId = typedArrayH.getResourceId(i4, k.f4078b);
        this.k = resourceId;
        TypedArray typedArrayObtainStyledAttributes = context2.obtainStyledAttributes(resourceId, b.a.j.a3);
        try {
            this.r = typedArrayObtainStyledAttributes.getDimensionPixelSize(b.a.j.b3, 0);
            this.l = c.b.a.b.z.c.a(context2, typedArrayObtainStyledAttributes, b.a.j.e3);
            typedArrayObtainStyledAttributes.recycle();
            int i5 = l.L5;
            if (typedArrayH.hasValue(i5)) {
                this.l = c.b.a.b.z.c.a(context2, typedArrayH, i5);
            }
            int i6 = l.J5;
            if (typedArrayH.hasValue(i6)) {
                this.l = o(this.l.getDefaultColor(), typedArrayH.getColor(i6, 0));
            }
            this.m = c.b.a.b.z.c.a(context2, typedArrayH, l.q5);
            this.q = r.e(typedArrayH.getInt(l.r5, -1), null);
            this.n = c.b.a.b.z.c.a(context2, typedArrayH, l.I5);
            this.A = typedArrayH.getInt(l.t5, 300);
            this.v = typedArrayH.getDimensionPixelSize(l.B5, -1);
            this.w = typedArrayH.getDimensionPixelSize(l.A5, -1);
            this.t = typedArrayH.getResourceId(l.n5, 0);
            this.y = typedArrayH.getDimensionPixelSize(l.o5, 0);
            this.C = typedArrayH.getInt(l.C5, 1);
            this.z = typedArrayH.getInt(l.p5, 0);
            this.D = typedArrayH.getBoolean(l.z5, false);
            this.G = typedArrayH.getBoolean(l.M5, false);
            typedArrayH.recycle();
            Resources resources = getResources();
            this.s = resources.getDimensionPixelSize(c.b.a.b.d.j);
            this.x = resources.getDimensionPixelSize(c.b.a.b.d.f4038i);
            l();
        } catch (Throwable th) {
            typedArrayObtainStyledAttributes.recycle();
            throw th;
        }
    }

    @Override // android.widget.HorizontalScrollView, android.view.ViewGroup
    public void addView(View view, int i2) {
        i(view);
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    public FrameLayout.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return generateDefaultLayoutParams();
    }

    @Deprecated
    public void setOnTabSelectedListener(c cVar) {
        c cVar2 = this.I;
        if (cVar2 != null) {
            C(cVar2);
        }
        this.I = cVar;
        if (cVar != null) {
            c(cVar);
        }
    }

    @Override // android.widget.HorizontalScrollView, android.view.ViewGroup, android.view.ViewManager
    public void addView(View view, ViewGroup.LayoutParams layoutParams) {
        i(view);
    }

    public void setSelectedTabIndicator(int i2) {
        if (i2 != 0) {
            setSelectedTabIndicator(b.a.k.a.a.b(getContext(), i2));
        } else {
            setSelectedTabIndicator((Drawable) null);
        }
    }

    @Override // android.widget.HorizontalScrollView, android.view.ViewGroup
    public void addView(View view, int i2, ViewGroup.LayoutParams layoutParams) {
        i(view);
    }
}
