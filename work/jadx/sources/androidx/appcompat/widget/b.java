package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;

/* JADX INFO: compiled from: AbsActionBarView.java */
/* JADX INFO: loaded from: classes.dex */
abstract class b extends ViewGroup {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected final a f575b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected final Context f576c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected ActionMenuView f577d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected d f578e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected int f579f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected b.g.l.f0 f580g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f581h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f582i;

    /* JADX INFO: compiled from: AbsActionBarView.java */
    protected class a implements b.g.l.g0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private boolean f583a = false;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f584b;

        protected a() {
        }

        @Override // b.g.l.g0
        public void a(View view) {
            if (this.f583a) {
                return;
            }
            b bVar = b.this;
            bVar.f580g = null;
            b.super.setVisibility(this.f584b);
        }

        @Override // b.g.l.g0
        public void b(View view) {
            b.super.setVisibility(0);
            this.f583a = false;
        }

        @Override // b.g.l.g0
        public void c(View view) {
            this.f583a = true;
        }

        public a d(b.g.l.f0 f0Var, int i2) {
            b.this.f580g = f0Var;
            this.f584b = i2;
            return this;
        }
    }

    b(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    protected static int d(int i2, int i3, boolean z) {
        return z ? i2 - i3 : i2 + i3;
    }

    protected int c(View view, int i2, int i3, int i4) {
        view.measure(View.MeasureSpec.makeMeasureSpec(i2, Integer.MIN_VALUE), i3);
        return Math.max(0, (i2 - view.getMeasuredWidth()) - i4);
    }

    protected int e(View view, int i2, int i3, int i4, boolean z) {
        int measuredWidth = view.getMeasuredWidth();
        int measuredHeight = view.getMeasuredHeight();
        int i5 = i3 + ((i4 - measuredHeight) / 2);
        if (z) {
            view.layout(i2 - measuredWidth, i5, i2, measuredHeight + i5);
        } else {
            view.layout(i2, i5, i2 + measuredWidth, measuredHeight + i5);
        }
        return z ? -measuredWidth : measuredWidth;
    }

    public b.g.l.f0 f(int i2, long j) {
        b.g.l.f0 f0Var = this.f580g;
        if (f0Var != null) {
            f0Var.b();
        }
        if (i2 != 0) {
            b.g.l.f0 f0VarA = b.g.l.b0.d(this).a(0.0f);
            f0VarA.e(j);
            f0VarA.g(this.f575b.d(f0VarA, i2));
            return f0VarA;
        }
        if (getVisibility() != 0) {
            setAlpha(0.0f);
        }
        b.g.l.f0 f0VarA2 = b.g.l.b0.d(this).a(1.0f);
        f0VarA2.e(j);
        f0VarA2.g(this.f575b.d(f0VarA2, i2));
        return f0VarA2;
    }

    public int getAnimatedVisibility() {
        return this.f580g != null ? this.f575b.f584b : getVisibility();
    }

    public int getContentHeight() {
        return this.f579f;
    }

    @Override // android.view.View
    protected void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(null, b.a.j.f2499a, b.a.a.f2433c, 0);
        setContentHeight(typedArrayObtainStyledAttributes.getLayoutDimension(b.a.j.j, 0));
        typedArrayObtainStyledAttributes.recycle();
        d dVar = this.f578e;
        if (dVar != null) {
            dVar.I(configuration);
        }
    }

    @Override // android.view.View
    public boolean onHoverEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 9) {
            this.f582i = false;
        }
        if (!this.f582i) {
            boolean zOnHoverEvent = super.onHoverEvent(motionEvent);
            if (actionMasked == 9 && !zOnHoverEvent) {
                this.f582i = true;
            }
        }
        if (actionMasked == 10 || actionMasked == 3) {
            this.f582i = false;
        }
        return true;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.f581h = false;
        }
        if (!this.f581h) {
            boolean zOnTouchEvent = super.onTouchEvent(motionEvent);
            if (actionMasked == 0 && !zOnTouchEvent) {
                this.f581h = true;
            }
        }
        if (actionMasked == 1 || actionMasked == 3) {
            this.f581h = false;
        }
        return true;
    }

    public abstract void setContentHeight(int i2);

    @Override // android.view.View
    public void setVisibility(int i2) {
        if (i2 != getVisibility()) {
            b.g.l.f0 f0Var = this.f580g;
            if (f0Var != null) {
                f0Var.b();
            }
            super.setVisibility(i2);
        }
    }

    b(Context context, AttributeSet attributeSet, int i2) {
        super(context, attributeSet, i2);
        this.f575b = new a();
        TypedValue typedValue = new TypedValue();
        if (!context.getTheme().resolveAttribute(b.a.a.f2431a, typedValue, true) || typedValue.resourceId == 0) {
            this.f576c = context;
        } else {
            this.f576c = new ContextThemeWrapper(context, typedValue.resourceId);
        }
    }
}
