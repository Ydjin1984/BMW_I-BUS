package androidx.appcompat.widget;

import android.R;
import android.content.Context;
import android.content.res.Configuration;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.Interpolator;
import android.widget.AbsListView;
import android.widget.AdapterView;
import android.widget.BaseAdapter;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TextView;

/* JADX INFO: compiled from: ScrollingTabContainerView.java */
/* JADX INFO: loaded from: classes.dex */
public class u0 extends HorizontalScrollView implements AdapterView.OnItemSelectedListener {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final Interpolator f812b = new DecelerateInterpolator();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    Runnable f813c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private c f814d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    m0 f815e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Spinner f816f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f817g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    int f818h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    int f819i;
    private int j;
    private int k;

    /* JADX INFO: compiled from: ScrollingTabContainerView.java */
    class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ View f820b;

        a(View view) {
            this.f820b = view;
        }

        @Override // java.lang.Runnable
        public void run() {
            u0.this.smoothScrollTo(this.f820b.getLeft() - ((u0.this.getWidth() - this.f820b.getWidth()) / 2), 0);
            u0.this.f813c = null;
        }
    }

    /* JADX INFO: compiled from: ScrollingTabContainerView.java */
    private class b extends BaseAdapter {
        b() {
        }

        @Override // android.widget.Adapter
        public int getCount() {
            return u0.this.f815e.getChildCount();
        }

        @Override // android.widget.Adapter
        public Object getItem(int i2) {
            return ((d) u0.this.f815e.getChildAt(i2)).b();
        }

        @Override // android.widget.Adapter
        public long getItemId(int i2) {
            return i2;
        }

        @Override // android.widget.Adapter
        public View getView(int i2, View view, ViewGroup viewGroup) {
            if (view == null) {
                return u0.this.c((androidx.appcompat.app.a.c) getItem(i2), true);
            }
            ((d) view).a((androidx.appcompat.app.a.c) getItem(i2));
            return view;
        }
    }

    /* JADX INFO: compiled from: ScrollingTabContainerView.java */
    private class c implements View.OnClickListener {
        c() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            ((d) view).b().e();
            int childCount = u0.this.f815e.getChildCount();
            for (int i2 = 0; i2 < childCount; i2++) {
                View childAt = u0.this.f815e.getChildAt(i2);
                childAt.setSelected(childAt == view);
            }
        }
    }

    /* JADX INFO: compiled from: ScrollingTabContainerView.java */
    private class d extends LinearLayout {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final int[] f824b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private androidx.appcompat.app.a.c f825c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private TextView f826d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private ImageView f827e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private View f828f;

        /* JADX WARN: Illegal instructions before constructor call */
        public d(Context context, androidx.appcompat.app.a.c cVar, boolean z) {
            int i2 = b.a.a.f2434d;
            super(context, null, i2);
            int[] iArr = {R.attr.background};
            this.f824b = iArr;
            this.f825c = cVar;
            b1 b1VarV = b1.v(context, null, iArr, i2, 0);
            if (b1VarV.s(0)) {
                setBackgroundDrawable(b1VarV.g(0));
            }
            b1VarV.w();
            if (z) {
                setGravity(8388627);
            }
            c();
        }

        public void a(androidx.appcompat.app.a.c cVar) {
            this.f825c = cVar;
            c();
        }

        public androidx.appcompat.app.a.c b() {
            return this.f825c;
        }

        public void c() {
            androidx.appcompat.app.a.c cVar = this.f825c;
            View viewB = cVar.b();
            if (viewB != null) {
                ViewParent parent = viewB.getParent();
                if (parent != this) {
                    if (parent != null) {
                        ((ViewGroup) parent).removeView(viewB);
                    }
                    addView(viewB);
                }
                this.f828f = viewB;
                TextView textView = this.f826d;
                if (textView != null) {
                    textView.setVisibility(8);
                }
                ImageView imageView = this.f827e;
                if (imageView != null) {
                    imageView.setVisibility(8);
                    this.f827e.setImageDrawable(null);
                    return;
                }
                return;
            }
            View view = this.f828f;
            if (view != null) {
                removeView(view);
                this.f828f = null;
            }
            Drawable drawableC = cVar.c();
            CharSequence charSequenceD = cVar.d();
            if (drawableC != null) {
                if (this.f827e == null) {
                    r rVar = new r(getContext());
                    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
                    layoutParams.gravity = 16;
                    rVar.setLayoutParams(layoutParams);
                    addView(rVar, 0);
                    this.f827e = rVar;
                }
                this.f827e.setImageDrawable(drawableC);
                this.f827e.setVisibility(0);
            } else {
                ImageView imageView2 = this.f827e;
                if (imageView2 != null) {
                    imageView2.setVisibility(8);
                    this.f827e.setImageDrawable(null);
                }
            }
            boolean z = !TextUtils.isEmpty(charSequenceD);
            if (z) {
                if (this.f826d == null) {
                    d0 d0Var = new d0(getContext(), null, b.a.a.f2435e);
                    d0Var.setEllipsize(TextUtils.TruncateAt.END);
                    LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
                    layoutParams2.gravity = 16;
                    d0Var.setLayoutParams(layoutParams2);
                    addView(d0Var);
                    this.f826d = d0Var;
                }
                this.f826d.setText(charSequenceD);
                this.f826d.setVisibility(0);
            } else {
                TextView textView2 = this.f826d;
                if (textView2 != null) {
                    textView2.setVisibility(8);
                    this.f826d.setText((CharSequence) null);
                }
            }
            ImageView imageView3 = this.f827e;
            if (imageView3 != null) {
                imageView3.setContentDescription(cVar.a());
            }
            d1.a(this, z ? null : cVar.a());
        }

        @Override // android.view.View
        public void onInitializeAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
            super.onInitializeAccessibilityEvent(accessibilityEvent);
            accessibilityEvent.setClassName("androidx.appcompat.app.ActionBar$Tab");
        }

        @Override // android.view.View
        public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
            super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
            accessibilityNodeInfo.setClassName("androidx.appcompat.app.ActionBar$Tab");
        }

        @Override // android.widget.LinearLayout, android.view.View
        public void onMeasure(int i2, int i3) {
            super.onMeasure(i2, i3);
            if (u0.this.f818h > 0) {
                int measuredWidth = getMeasuredWidth();
                int i4 = u0.this.f818h;
                if (measuredWidth > i4) {
                    super.onMeasure(View.MeasureSpec.makeMeasureSpec(i4, 1073741824), i3);
                }
            }
        }

        @Override // android.view.View
        public void setSelected(boolean z) {
            boolean z2 = isSelected() != z;
            super.setSelected(z);
            if (z2 && z) {
                sendAccessibilityEvent(4);
            }
        }
    }

    private Spinner b() {
        a0 a0Var = new a0(getContext(), null, b.a.a.f2438h);
        a0Var.setLayoutParams(new m0.a(-2, -1));
        a0Var.setOnItemSelectedListener(this);
        return a0Var;
    }

    private boolean d() {
        Spinner spinner = this.f816f;
        return spinner != null && spinner.getParent() == this;
    }

    private void e() {
        if (d()) {
            return;
        }
        if (this.f816f == null) {
            this.f816f = b();
        }
        removeView(this.f815e);
        addView(this.f816f, new ViewGroup.LayoutParams(-2, -1));
        if (this.f816f.getAdapter() == null) {
            this.f816f.setAdapter((SpinnerAdapter) new b());
        }
        Runnable runnable = this.f813c;
        if (runnable != null) {
            removeCallbacks(runnable);
            this.f813c = null;
        }
        this.f816f.setSelection(this.k);
    }

    private boolean f() {
        if (!d()) {
            return false;
        }
        removeView(this.f816f);
        addView(this.f815e, new ViewGroup.LayoutParams(-2, -1));
        setTabSelected(this.f816f.getSelectedItemPosition());
        return false;
    }

    public void a(int i2) {
        View childAt = this.f815e.getChildAt(i2);
        Runnable runnable = this.f813c;
        if (runnable != null) {
            removeCallbacks(runnable);
        }
        a aVar = new a(childAt);
        this.f813c = aVar;
        post(aVar);
    }

    d c(androidx.appcompat.app.a.c cVar, boolean z) {
        d dVar = new d(getContext(), cVar, z);
        if (z) {
            dVar.setBackgroundDrawable(null);
            dVar.setLayoutParams(new AbsListView.LayoutParams(-1, this.j));
        } else {
            dVar.setFocusable(true);
            if (this.f814d == null) {
                this.f814d = new c();
            }
            dVar.setOnClickListener(this.f814d);
        }
        return dVar;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        Runnable runnable = this.f813c;
        if (runnable != null) {
            post(runnable);
        }
    }

    @Override // android.view.View
    protected void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        b.a.o.a aVarB = b.a.o.a.b(getContext());
        setContentHeight(aVarB.f());
        this.f819i = aVarB.e();
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        Runnable runnable = this.f813c;
        if (runnable != null) {
            removeCallbacks(runnable);
        }
    }

    @Override // android.widget.AdapterView.OnItemSelectedListener
    public void onItemSelected(AdapterView<?> adapterView, View view, int i2, long j) {
        ((d) view).b().e();
    }

    @Override // android.widget.HorizontalScrollView, android.widget.FrameLayout, android.view.View
    public void onMeasure(int i2, int i3) {
        int mode = View.MeasureSpec.getMode(i2);
        boolean z = mode == 1073741824;
        setFillViewport(z);
        int childCount = this.f815e.getChildCount();
        if (childCount <= 1 || !(mode == 1073741824 || mode == Integer.MIN_VALUE)) {
            this.f818h = -1;
        } else {
            if (childCount > 2) {
                this.f818h = (int) (View.MeasureSpec.getSize(i2) * 0.4f);
            } else {
                this.f818h = View.MeasureSpec.getSize(i2) / 2;
            }
            this.f818h = Math.min(this.f818h, this.f819i);
        }
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(this.j, 1073741824);
        if (!z && this.f817g) {
            this.f815e.measure(0, iMakeMeasureSpec);
            if (this.f815e.getMeasuredWidth() > View.MeasureSpec.getSize(i2)) {
                e();
            } else {
                f();
            }
        } else {
            f();
        }
        int measuredWidth = getMeasuredWidth();
        super.onMeasure(i2, iMakeMeasureSpec);
        int measuredWidth2 = getMeasuredWidth();
        if (!z || measuredWidth == measuredWidth2) {
            return;
        }
        setTabSelected(this.k);
    }

    @Override // android.widget.AdapterView.OnItemSelectedListener
    public void onNothingSelected(AdapterView<?> adapterView) {
    }

    public void setAllowCollapse(boolean z) {
        this.f817g = z;
    }

    public void setContentHeight(int i2) {
        this.j = i2;
        requestLayout();
    }

    public void setTabSelected(int i2) {
        this.k = i2;
        int childCount = this.f815e.getChildCount();
        int i3 = 0;
        while (i3 < childCount) {
            View childAt = this.f815e.getChildAt(i3);
            boolean z = i3 == i2;
            childAt.setSelected(z);
            if (z) {
                a(i2);
            }
            i3++;
        }
        Spinner spinner = this.f816f;
        if (spinner == null || i2 < 0) {
            return;
        }
        spinner.setSelection(i2);
    }
}
