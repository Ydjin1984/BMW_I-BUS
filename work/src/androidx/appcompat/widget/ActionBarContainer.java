package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.util.AttributeSet;
import android.view.ActionMode;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;

/* JADX INFO: loaded from: classes.dex */
public class ActionBarContainer extends FrameLayout {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private boolean f450b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private View f451c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private View f452d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private View f453e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    Drawable f454f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    Drawable f455g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    Drawable f456h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    boolean f457i;
    boolean j;
    private int k;

    public ActionBarContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        b.g.l.b0.u0(this, new c(this));
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, b.a.j.f2499a);
        this.f454f = typedArrayObtainStyledAttributes.getDrawable(b.a.j.f2500b);
        this.f455g = typedArrayObtainStyledAttributes.getDrawable(b.a.j.f2502d);
        this.k = typedArrayObtainStyledAttributes.getDimensionPixelSize(b.a.j.j, -1);
        boolean z = true;
        if (getId() == b.a.f.H) {
            this.f457i = true;
            this.f456h = typedArrayObtainStyledAttributes.getDrawable(b.a.j.f2501c);
        }
        typedArrayObtainStyledAttributes.recycle();
        if (!this.f457i ? this.f454f != null || this.f455g != null : this.f456h != null) {
            z = false;
        }
        setWillNotDraw(z);
    }

    private int a(View view) {
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) view.getLayoutParams();
        return view.getMeasuredHeight() + layoutParams.topMargin + layoutParams.bottomMargin;
    }

    private boolean b(View view) {
        return view == null || view.getVisibility() == 8 || view.getMeasuredHeight() == 0;
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void drawableStateChanged() {
        super.drawableStateChanged();
        Drawable drawable = this.f454f;
        if (drawable != null && drawable.isStateful()) {
            this.f454f.setState(getDrawableState());
        }
        Drawable drawable2 = this.f455g;
        if (drawable2 != null && drawable2.isStateful()) {
            this.f455g.setState(getDrawableState());
        }
        Drawable drawable3 = this.f456h;
        if (drawable3 == null || !drawable3.isStateful()) {
            return;
        }
        this.f456h.setState(getDrawableState());
    }

    public View getTabContainer() {
        return this.f451c;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void jumpDrawablesToCurrentState() {
        super.jumpDrawablesToCurrentState();
        Drawable drawable = this.f454f;
        if (drawable != null) {
            drawable.jumpToCurrentState();
        }
        Drawable drawable2 = this.f455g;
        if (drawable2 != null) {
            drawable2.jumpToCurrentState();
        }
        Drawable drawable3 = this.f456h;
        if (drawable3 != null) {
            drawable3.jumpToCurrentState();
        }
    }

    @Override // android.view.View
    public void onFinishInflate() {
        super.onFinishInflate();
        this.f452d = findViewById(b.a.f.f2467a);
        this.f453e = findViewById(b.a.f.f2472f);
    }

    @Override // android.view.View
    public boolean onHoverEvent(MotionEvent motionEvent) {
        super.onHoverEvent(motionEvent);
        return true;
    }

    @Override // android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        return this.f450b || super.onInterceptTouchEvent(motionEvent);
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public void onLayout(boolean z, int i2, int i3, int i4, int i5) {
        Drawable drawable;
        super.onLayout(z, i2, i3, i4, i5);
        View view = this.f451c;
        boolean z2 = true;
        boolean z3 = false;
        boolean z4 = (view == null || view.getVisibility() == 8) ? false : true;
        if (view != null && view.getVisibility() != 8) {
            int measuredHeight = getMeasuredHeight();
            FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) view.getLayoutParams();
            int measuredHeight2 = measuredHeight - view.getMeasuredHeight();
            int i6 = layoutParams.bottomMargin;
            view.layout(i2, measuredHeight2 - i6, i4, measuredHeight - i6);
        }
        if (this.f457i) {
            Drawable drawable2 = this.f456h;
            if (drawable2 != null) {
                drawable2.setBounds(0, 0, getMeasuredWidth(), getMeasuredHeight());
            } else {
                z2 = false;
            }
        } else {
            if (this.f454f != null) {
                if (this.f452d.getVisibility() == 0) {
                    this.f454f.setBounds(this.f452d.getLeft(), this.f452d.getTop(), this.f452d.getRight(), this.f452d.getBottom());
                } else {
                    View view2 = this.f453e;
                    if (view2 == null || view2.getVisibility() != 0) {
                        this.f454f.setBounds(0, 0, 0, 0);
                    } else {
                        this.f454f.setBounds(this.f453e.getLeft(), this.f453e.getTop(), this.f453e.getRight(), this.f453e.getBottom());
                    }
                }
                z3 = true;
            }
            this.j = z4;
            if (!z4 || (drawable = this.f455g) == null) {
                z2 = z3;
            } else {
                drawable.setBounds(view.getLeft(), view.getTop(), view.getRight(), view.getBottom());
            }
        }
        if (z2) {
            invalidate();
        }
    }

    @Override // android.widget.FrameLayout, android.view.View
    public void onMeasure(int i2, int i3) {
        int iA;
        int i4;
        if (this.f452d == null && View.MeasureSpec.getMode(i3) == Integer.MIN_VALUE && (i4 = this.k) >= 0) {
            i3 = View.MeasureSpec.makeMeasureSpec(Math.min(i4, View.MeasureSpec.getSize(i3)), Integer.MIN_VALUE);
        }
        super.onMeasure(i2, i3);
        if (this.f452d == null) {
            return;
        }
        int mode = View.MeasureSpec.getMode(i3);
        View view = this.f451c;
        if (view == null || view.getVisibility() == 8 || mode == 1073741824) {
            return;
        }
        if (b(this.f452d)) {
            iA = !b(this.f453e) ? a(this.f453e) : 0;
        } else {
            iA = a(this.f452d);
        }
        setMeasuredDimension(getMeasuredWidth(), Math.min(iA + a(this.f451c), mode == Integer.MIN_VALUE ? View.MeasureSpec.getSize(i3) : Integer.MAX_VALUE));
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        super.onTouchEvent(motionEvent);
        return true;
    }

    public void setPrimaryBackground(Drawable drawable) {
        Drawable drawable2 = this.f454f;
        if (drawable2 != null) {
            drawable2.setCallback(null);
            unscheduleDrawable(this.f454f);
        }
        this.f454f = drawable;
        if (drawable != null) {
            drawable.setCallback(this);
            View view = this.f452d;
            if (view != null) {
                this.f454f.setBounds(view.getLeft(), this.f452d.getTop(), this.f452d.getRight(), this.f452d.getBottom());
            }
        }
        boolean z = true;
        if (!this.f457i ? this.f454f != null || this.f455g != null : this.f456h != null) {
            z = false;
        }
        setWillNotDraw(z);
        invalidate();
        if (Build.VERSION.SDK_INT >= 21) {
            invalidateOutline();
        }
    }

    public void setSplitBackground(Drawable drawable) {
        Drawable drawable2;
        Drawable drawable3 = this.f456h;
        if (drawable3 != null) {
            drawable3.setCallback(null);
            unscheduleDrawable(this.f456h);
        }
        this.f456h = drawable;
        boolean z = false;
        if (drawable != null) {
            drawable.setCallback(this);
            if (this.f457i && (drawable2 = this.f456h) != null) {
                drawable2.setBounds(0, 0, getMeasuredWidth(), getMeasuredHeight());
            }
        }
        if (!this.f457i ? !(this.f454f != null || this.f455g != null) : this.f456h == null) {
            z = true;
        }
        setWillNotDraw(z);
        invalidate();
        if (Build.VERSION.SDK_INT >= 21) {
            invalidateOutline();
        }
    }

    public void setStackedBackground(Drawable drawable) {
        Drawable drawable2;
        Drawable drawable3 = this.f455g;
        if (drawable3 != null) {
            drawable3.setCallback(null);
            unscheduleDrawable(this.f455g);
        }
        this.f455g = drawable;
        if (drawable != null) {
            drawable.setCallback(this);
            if (this.j && (drawable2 = this.f455g) != null) {
                drawable2.setBounds(this.f451c.getLeft(), this.f451c.getTop(), this.f451c.getRight(), this.f451c.getBottom());
            }
        }
        boolean z = true;
        if (!this.f457i ? this.f454f != null || this.f455g != null : this.f456h != null) {
            z = false;
        }
        setWillNotDraw(z);
        invalidate();
        if (Build.VERSION.SDK_INT >= 21) {
            invalidateOutline();
        }
    }

    public void setTabContainer(u0 u0Var) {
        View view = this.f451c;
        if (view != null) {
            removeView(view);
        }
        this.f451c = u0Var;
        if (u0Var != null) {
            addView(u0Var);
            ViewGroup.LayoutParams layoutParams = u0Var.getLayoutParams();
            layoutParams.width = -1;
            layoutParams.height = -2;
            u0Var.setAllowCollapse(false);
        }
    }

    public void setTransitioning(boolean z) {
        this.f450b = z;
        setDescendantFocusability(z ? 393216 : 262144);
    }

    @Override // android.view.View
    public void setVisibility(int i2) {
        super.setVisibility(i2);
        boolean z = i2 == 0;
        Drawable drawable = this.f454f;
        if (drawable != null) {
            drawable.setVisible(z, false);
        }
        Drawable drawable2 = this.f455g;
        if (drawable2 != null) {
            drawable2.setVisible(z, false);
        }
        Drawable drawable3 = this.f456h;
        if (drawable3 != null) {
            drawable3.setVisible(z, false);
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public ActionMode startActionModeForChild(View view, ActionMode.Callback callback) {
        return null;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public ActionMode startActionModeForChild(View view, ActionMode.Callback callback, int i2) {
        if (i2 != 0) {
            return super.startActionModeForChild(view, callback, i2);
        }
        return null;
    }

    @Override // android.view.View
    protected boolean verifyDrawable(Drawable drawable) {
        return (drawable == this.f454f && !this.f457i) || (drawable == this.f455g && this.j) || ((drawable == this.f456h && this.f457i) || super.verifyDrawable(drawable));
    }
}
