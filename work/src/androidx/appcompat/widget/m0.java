package androidx.appcompat.widget;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.LinearLayout;

/* JADX INFO: compiled from: LinearLayoutCompat.java */
/* JADX INFO: loaded from: classes.dex */
public class m0 extends ViewGroup {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private boolean f741b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f742c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f743d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f744e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f745f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f746g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private float f747h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f748i;
    private int[] j;
    private int[] k;
    private Drawable l;
    private int m;
    private int n;
    private int o;
    private int p;

    /* JADX INFO: compiled from: LinearLayoutCompat.java */
    public static class a extends LinearLayout.LayoutParams {
        public a(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
        }

        public a(int i2, int i3) {
            super(i2, i3);
        }

        public a(ViewGroup.LayoutParams layoutParams) {
            super(layoutParams);
        }
    }

    public m0(Context context) {
        this(context, null);
    }

    private void A(View view, int i2, int i3, int i4, int i5) {
        view.layout(i2, i3, i4 + i2, i5 + i3);
    }

    private void k(int i2, int i3) {
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(getMeasuredHeight(), 1073741824);
        for (int i4 = 0; i4 < i2; i4++) {
            View viewS = s(i4);
            if (viewS.getVisibility() != 8) {
                a aVar = (a) viewS.getLayoutParams();
                if (((LinearLayout.LayoutParams) aVar).height == -1) {
                    int i5 = ((LinearLayout.LayoutParams) aVar).width;
                    ((LinearLayout.LayoutParams) aVar).width = viewS.getMeasuredWidth();
                    measureChildWithMargins(viewS, i3, 0, iMakeMeasureSpec, 0);
                    ((LinearLayout.LayoutParams) aVar).width = i5;
                }
            }
        }
    }

    private void l(int i2, int i3) {
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 1073741824);
        for (int i4 = 0; i4 < i2; i4++) {
            View viewS = s(i4);
            if (viewS.getVisibility() != 8) {
                a aVar = (a) viewS.getLayoutParams();
                if (((LinearLayout.LayoutParams) aVar).width == -1) {
                    int i5 = ((LinearLayout.LayoutParams) aVar).height;
                    ((LinearLayout.LayoutParams) aVar).height = viewS.getMeasuredHeight();
                    measureChildWithMargins(viewS, iMakeMeasureSpec, 0, i3, 0);
                    ((LinearLayout.LayoutParams) aVar).height = i5;
                }
            }
        }
    }

    @Override // android.view.ViewGroup
    protected boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof a;
    }

    void g(Canvas canvas) {
        int right;
        int left;
        int i2;
        int virtualChildCount = getVirtualChildCount();
        boolean zB = h1.b(this);
        for (int i3 = 0; i3 < virtualChildCount; i3++) {
            View viewS = s(i3);
            if (viewS != null && viewS.getVisibility() != 8 && t(i3)) {
                a aVar = (a) viewS.getLayoutParams();
                j(canvas, zB ? viewS.getRight() + ((LinearLayout.LayoutParams) aVar).rightMargin : (viewS.getLeft() - ((LinearLayout.LayoutParams) aVar).leftMargin) - this.m);
            }
        }
        if (t(virtualChildCount)) {
            View viewS2 = s(virtualChildCount - 1);
            if (viewS2 != null) {
                a aVar2 = (a) viewS2.getLayoutParams();
                if (zB) {
                    left = viewS2.getLeft() - ((LinearLayout.LayoutParams) aVar2).leftMargin;
                    i2 = this.m;
                    right = left - i2;
                } else {
                    right = viewS2.getRight() + ((LinearLayout.LayoutParams) aVar2).rightMargin;
                }
            } else if (zB) {
                right = getPaddingLeft();
            } else {
                left = getWidth() - getPaddingRight();
                i2 = this.m;
                right = left - i2;
            }
            j(canvas, right);
        }
    }

    @Override // android.view.View
    public int getBaseline() {
        int i2;
        if (this.f742c < 0) {
            return super.getBaseline();
        }
        int childCount = getChildCount();
        int i3 = this.f742c;
        if (childCount <= i3) {
            throw new RuntimeException("mBaselineAlignedChildIndex of LinearLayout set to an index that is out of bounds.");
        }
        View childAt = getChildAt(i3);
        int baseline = childAt.getBaseline();
        if (baseline == -1) {
            if (this.f742c == 0) {
                return -1;
            }
            throw new RuntimeException("mBaselineAlignedChildIndex of LinearLayout points to a View that doesn't know how to get its baseline.");
        }
        int bottom = this.f743d;
        if (this.f744e == 1 && (i2 = this.f745f & 112) != 48) {
            if (i2 == 16) {
                bottom += ((((getBottom() - getTop()) - getPaddingTop()) - getPaddingBottom()) - this.f746g) / 2;
            } else if (i2 == 80) {
                bottom = ((getBottom() - getTop()) - getPaddingBottom()) - this.f746g;
            }
        }
        return bottom + ((LinearLayout.LayoutParams) ((a) childAt.getLayoutParams())).topMargin + baseline;
    }

    public int getBaselineAlignedChildIndex() {
        return this.f742c;
    }

    public Drawable getDividerDrawable() {
        return this.l;
    }

    public int getDividerPadding() {
        return this.p;
    }

    public int getDividerWidth() {
        return this.m;
    }

    public int getGravity() {
        return this.f745f;
    }

    public int getOrientation() {
        return this.f744e;
    }

    public int getShowDividers() {
        return this.o;
    }

    int getVirtualChildCount() {
        return getChildCount();
    }

    public float getWeightSum() {
        return this.f747h;
    }

    void h(Canvas canvas) {
        int virtualChildCount = getVirtualChildCount();
        for (int i2 = 0; i2 < virtualChildCount; i2++) {
            View viewS = s(i2);
            if (viewS != null && viewS.getVisibility() != 8 && t(i2)) {
                i(canvas, (viewS.getTop() - ((LinearLayout.LayoutParams) ((a) viewS.getLayoutParams())).topMargin) - this.n);
            }
        }
        if (t(virtualChildCount)) {
            View viewS2 = s(virtualChildCount - 1);
            i(canvas, viewS2 == null ? (getHeight() - getPaddingBottom()) - this.n : viewS2.getBottom() + ((LinearLayout.LayoutParams) ((a) viewS2.getLayoutParams())).bottomMargin);
        }
    }

    void i(Canvas canvas, int i2) {
        this.l.setBounds(getPaddingLeft() + this.p, i2, (getWidth() - getPaddingRight()) - this.p, this.n + i2);
        this.l.draw(canvas);
    }

    void j(Canvas canvas, int i2) {
        this.l.setBounds(i2, getPaddingTop() + this.p, this.m + i2, (getHeight() - getPaddingBottom()) - this.p);
        this.l.draw(canvas);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: m, reason: merged with bridge method [inline-methods] */
    public a generateDefaultLayoutParams() {
        int i2 = this.f744e;
        if (i2 == 0) {
            return new a(-2, -2);
        }
        if (i2 == 1) {
            return new a(-1, -2);
        }
        return null;
    }

    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: n, reason: merged with bridge method [inline-methods] */
    public a generateLayoutParams(AttributeSet attributeSet) {
        return new a(getContext(), attributeSet);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.view.ViewGroup
    /* JADX INFO: renamed from: o, reason: merged with bridge method [inline-methods] */
    public a generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return new a(layoutParams);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        if (this.l == null) {
            return;
        }
        if (this.f744e == 1) {
            h(canvas);
        } else {
            g(canvas);
        }
    }

    @Override // android.view.View
    public void onInitializeAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        accessibilityEvent.setClassName("androidx.appcompat.widget.LinearLayoutCompat");
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName("androidx.appcompat.widget.LinearLayoutCompat");
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onLayout(boolean z, int i2, int i3, int i4, int i5) {
        if (this.f744e == 1) {
            v(i2, i3, i4, i5);
        } else {
            u(i2, i3, i4, i5);
        }
    }

    @Override // android.view.View
    protected void onMeasure(int i2, int i3) {
        if (this.f744e == 1) {
            z(i2, i3);
        } else {
            x(i2, i3);
        }
    }

    int p(View view, int i2) {
        return 0;
    }

    int q(View view) {
        return 0;
    }

    int r(View view) {
        return 0;
    }

    View s(int i2) {
        return getChildAt(i2);
    }

    public void setBaselineAligned(boolean z) {
        this.f741b = z;
    }

    public void setBaselineAlignedChildIndex(int i2) {
        if (i2 >= 0 && i2 < getChildCount()) {
            this.f742c = i2;
            return;
        }
        throw new IllegalArgumentException("base aligned child index out of range (0, " + getChildCount() + ")");
    }

    public void setDividerDrawable(Drawable drawable) {
        if (drawable == this.l) {
            return;
        }
        this.l = drawable;
        if (drawable != null) {
            this.m = drawable.getIntrinsicWidth();
            this.n = drawable.getIntrinsicHeight();
        } else {
            this.m = 0;
            this.n = 0;
        }
        setWillNotDraw(drawable == null);
        requestLayout();
    }

    public void setDividerPadding(int i2) {
        this.p = i2;
    }

    public void setGravity(int i2) {
        if (this.f745f != i2) {
            if ((8388615 & i2) == 0) {
                i2 |= 8388611;
            }
            if ((i2 & 112) == 0) {
                i2 |= 48;
            }
            this.f745f = i2;
            requestLayout();
        }
    }

    public void setHorizontalGravity(int i2) {
        int i3 = i2 & 8388615;
        int i4 = this.f745f;
        if ((8388615 & i4) != i3) {
            this.f745f = i3 | ((-8388616) & i4);
            requestLayout();
        }
    }

    public void setMeasureWithLargestChildEnabled(boolean z) {
        this.f748i = z;
    }

    public void setOrientation(int i2) {
        if (this.f744e != i2) {
            this.f744e = i2;
            requestLayout();
        }
    }

    public void setShowDividers(int i2) {
        if (i2 != this.o) {
            requestLayout();
        }
        this.o = i2;
    }

    public void setVerticalGravity(int i2) {
        int i3 = i2 & 112;
        int i4 = this.f745f;
        if ((i4 & 112) != i3) {
            this.f745f = i3 | (i4 & (-113));
            requestLayout();
        }
    }

    public void setWeightSum(float f2) {
        this.f747h = Math.max(0.0f, f2);
    }

    @Override // android.view.ViewGroup
    public boolean shouldDelayChildPressedState() {
        return false;
    }

    protected boolean t(int i2) {
        if (i2 == 0) {
            return (this.o & 1) != 0;
        }
        if (i2 == getChildCount()) {
            return (this.o & 4) != 0;
        }
        if ((this.o & 2) == 0) {
            return false;
        }
        for (int i3 = i2 - 1; i3 >= 0; i3--) {
            if (getChildAt(i3).getVisibility() != 8) {
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:29:0x00a7  */
    /* JADX WARN: Code duplicated, block: B:32:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:34:0x00b4  */
    /* JADX WARN: Code duplicated, block: B:36:0x00b8  */
    /* JADX WARN: Code duplicated, block: B:37:0x00bb  */
    /* JADX WARN: Code duplicated, block: B:39:0x00c3  */
    /* JADX WARN: Code duplicated, block: B:40:0x00d1  */
    /* JADX WARN: Code duplicated, block: B:42:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:44:0x00e3  */
    /* JADX WARN: Code duplicated, block: B:47:0x00f7  */
    void u(int i2, int i3, int i4, int i5) {
        int paddingLeft;
        int i6;
        int i7;
        int i8;
        int baseline;
        int i9;
        int i10;
        int measuredHeight;
        boolean zB = h1.b(this);
        int paddingTop = getPaddingTop();
        int i11 = i5 - i3;
        int paddingBottom = i11 - getPaddingBottom();
        int paddingBottom2 = (i11 - paddingTop) - getPaddingBottom();
        int virtualChildCount = getVirtualChildCount();
        int i12 = this.f745f;
        int i13 = i12 & 112;
        boolean z = this.f741b;
        int[] iArr = this.j;
        int[] iArr2 = this.k;
        int iB = b.g.l.h.b(8388615 & i12, b.g.l.b0.D(this));
        if (iB != 1) {
            paddingLeft = iB != 5 ? getPaddingLeft() : ((getPaddingLeft() + i4) - i2) - this.f746g;
        } else {
            paddingLeft = getPaddingLeft() + (((i4 - i2) - this.f746g) / 2);
        }
        if (zB) {
            i6 = virtualChildCount - 1;
            i7 = -1;
        } else {
            i6 = 0;
            i7 = 1;
        }
        int iP = 0;
        while (iP < virtualChildCount) {
            int i14 = i6 + (i7 * iP);
            View viewS = s(i14);
            if (viewS == null) {
                paddingLeft += y(i14);
            } else {
                if (viewS.getVisibility() != 8) {
                    int measuredWidth = viewS.getMeasuredWidth();
                    int measuredHeight2 = viewS.getMeasuredHeight();
                    a aVar = (a) viewS.getLayoutParams();
                    int i15 = iP;
                    if (z) {
                        i8 = virtualChildCount;
                        baseline = ((LinearLayout.LayoutParams) aVar).height != -1 ? viewS.getBaseline() : -1;
                        i9 = ((LinearLayout.LayoutParams) aVar).gravity;
                        if (i9 < 0) {
                            i9 = i13;
                        }
                        i10 = i9 & 112;
                        if (i10 != 16) {
                            measuredHeight = ((((paddingBottom2 - measuredHeight2) / 2) + paddingTop) + ((LinearLayout.LayoutParams) aVar).topMargin) - ((LinearLayout.LayoutParams) aVar).bottomMargin;
                        } else if (i10 != 48) {
                            measuredHeight = ((LinearLayout.LayoutParams) aVar).topMargin + paddingTop;
                            if (baseline != -1) {
                                measuredHeight += iArr[1] - baseline;
                            }
                        } else if (i10 != 80) {
                            measuredHeight = paddingTop;
                        } else {
                            measuredHeight = (paddingBottom - measuredHeight2) - ((LinearLayout.LayoutParams) aVar).bottomMargin;
                            if (baseline != -1) {
                                measuredHeight -= iArr2[2] - (viewS.getMeasuredHeight() - baseline);
                            }
                        }
                        if (t(i14)) {
                            paddingLeft += this.m;
                        }
                        int i16 = ((LinearLayout.LayoutParams) aVar).leftMargin + paddingLeft;
                        A(viewS, i16 + q(viewS), measuredHeight, measuredWidth, measuredHeight2);
                        int iR = i16 + measuredWidth + ((LinearLayout.LayoutParams) aVar).rightMargin + r(viewS);
                        iP = i15 + p(viewS, i14);
                        paddingLeft = iR;
                    } else {
                        i8 = virtualChildCount;
                    }
                    i9 = ((LinearLayout.LayoutParams) aVar).gravity;
                    if (i9 < 0) {
                        i9 = i13;
                    }
                    i10 = i9 & 112;
                    if (i10 != 16) {
                        measuredHeight = ((((paddingBottom2 - measuredHeight2) / 2) + paddingTop) + ((LinearLayout.LayoutParams) aVar).topMargin) - ((LinearLayout.LayoutParams) aVar).bottomMargin;
                    } else if (i10 != 48) {
                        measuredHeight = ((LinearLayout.LayoutParams) aVar).topMargin + paddingTop;
                        if (baseline != -1) {
                            measuredHeight += iArr[1] - baseline;
                        }
                    } else if (i10 != 80) {
                        measuredHeight = paddingTop;
                    } else {
                        measuredHeight = (paddingBottom - measuredHeight2) - ((LinearLayout.LayoutParams) aVar).bottomMargin;
                        if (baseline != -1) {
                            measuredHeight -= iArr2[2] - (viewS.getMeasuredHeight() - baseline);
                        }
                    }
                    if (t(i14)) {
                        paddingLeft += this.m;
                    }
                    int i17 = ((LinearLayout.LayoutParams) aVar).leftMargin + paddingLeft;
                    A(viewS, i17 + q(viewS), measuredHeight, measuredWidth, measuredHeight2);
                    int iR2 = i17 + measuredWidth + ((LinearLayout.LayoutParams) aVar).rightMargin + r(viewS);
                    iP = i15 + p(viewS, i14);
                    paddingLeft = iR2;
                }
                iP++;
                virtualChildCount = i8;
                i13 = i13;
                paddingTop = paddingTop;
            }
            i8 = virtualChildCount;
            iP++;
            virtualChildCount = i8;
            i13 = i13;
            paddingTop = paddingTop;
        }
    }

    /* JADX WARN: Code duplicated, block: B:29:0x009f  */
    void v(int i2, int i3, int i4, int i5) {
        int paddingTop;
        int i6;
        int i7;
        int i8;
        int paddingLeft = getPaddingLeft();
        int i9 = i4 - i2;
        int paddingRight = i9 - getPaddingRight();
        int paddingRight2 = (i9 - paddingLeft) - getPaddingRight();
        int virtualChildCount = getVirtualChildCount();
        int i10 = this.f745f;
        int i11 = i10 & 112;
        int i12 = i10 & 8388615;
        if (i11 != 16) {
            paddingTop = i11 != 80 ? getPaddingTop() : ((getPaddingTop() + i5) - i3) - this.f746g;
        } else {
            paddingTop = getPaddingTop() + (((i5 - i3) - this.f746g) / 2);
        }
        int iP = 0;
        while (iP < virtualChildCount) {
            View viewS = s(iP);
            if (viewS == null) {
                paddingTop += y(iP);
            } else if (viewS.getVisibility() != 8) {
                int measuredWidth = viewS.getMeasuredWidth();
                int measuredHeight = viewS.getMeasuredHeight();
                a aVar = (a) viewS.getLayoutParams();
                int i13 = ((LinearLayout.LayoutParams) aVar).gravity;
                if (i13 < 0) {
                    i13 = i12;
                }
                int iB = b.g.l.h.b(i13, b.g.l.b0.D(this)) & 7;
                if (iB != 1) {
                    if (iB != 5) {
                        i8 = ((LinearLayout.LayoutParams) aVar).leftMargin + paddingLeft;
                    } else {
                        i6 = paddingRight - measuredWidth;
                        i7 = ((LinearLayout.LayoutParams) aVar).rightMargin;
                    }
                    int i14 = i8;
                    if (t(iP)) {
                        paddingTop += this.n;
                    }
                    int i15 = paddingTop + ((LinearLayout.LayoutParams) aVar).topMargin;
                    A(viewS, i14, i15 + q(viewS), measuredWidth, measuredHeight);
                    int iR = i15 + measuredHeight + ((LinearLayout.LayoutParams) aVar).bottomMargin + r(viewS);
                    iP += p(viewS, iP);
                    paddingTop = iR;
                } else {
                    i6 = ((paddingRight2 - measuredWidth) / 2) + paddingLeft + ((LinearLayout.LayoutParams) aVar).leftMargin;
                    i7 = ((LinearLayout.LayoutParams) aVar).rightMargin;
                }
                i8 = i6 - i7;
                int i16 = i8;
                if (t(iP)) {
                    paddingTop += this.n;
                }
                int i17 = paddingTop + ((LinearLayout.LayoutParams) aVar).topMargin;
                A(viewS, i16, i17 + q(viewS), measuredWidth, measuredHeight);
                int iR2 = i17 + measuredHeight + ((LinearLayout.LayoutParams) aVar).bottomMargin + r(viewS);
                iP += p(viewS, iP);
                paddingTop = iR2;
            }
            iP++;
        }
    }

    void w(View view, int i2, int i3, int i4, int i5, int i6) {
        measureChildWithMargins(view, i3, i4, i5, i6);
    }

    /* JADX WARN: Code duplicated, block: B:197:0x044d  */
    /* JADX WARN: Code duplicated, block: B:60:0x0173  */
    /* JADX WARN: Code duplicated, block: B:67:0x0195  */
    /* JADX WARN: Code duplicated, block: B:74:0x01c1  */
    /* JADX WARN: Code duplicated, block: B:77:0x01c9 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:79:0x01cc  */
    /* JADX WARN: Code duplicated, block: B:81:0x01d4  */
    /* JADX WARN: Code duplicated, block: B:84:0x01d9  */
    void x(int i2, int i3) {
        int[] iArr;
        int i4;
        int iMax;
        int iMax2;
        int i5;
        int i6;
        int baseline;
        int i7;
        int i8;
        int i9;
        int i10;
        boolean z;
        boolean z2;
        View view;
        int i11;
        boolean z3;
        int i12;
        int measuredHeight;
        int iP;
        int baseline2;
        int i13;
        this.f746g = 0;
        int virtualChildCount = getVirtualChildCount();
        int mode = View.MeasureSpec.getMode(i2);
        int mode2 = View.MeasureSpec.getMode(i3);
        if (this.j == null || this.k == null) {
            this.j = new int[4];
            this.k = new int[4];
        }
        int[] iArr2 = this.j;
        int[] iArr3 = this.k;
        iArr2[3] = -1;
        iArr2[2] = -1;
        iArr2[1] = -1;
        iArr2[0] = -1;
        iArr3[3] = -1;
        iArr3[2] = -1;
        iArr3[1] = -1;
        iArr3[0] = -1;
        boolean z4 = this.f741b;
        boolean z5 = this.f748i;
        int i14 = 1073741824;
        boolean z6 = mode == 1073741824;
        float f2 = 0.0f;
        int iP2 = 0;
        int iMax3 = 0;
        int iMax4 = 0;
        int iMax5 = 0;
        int iMax6 = 0;
        boolean z7 = false;
        int iCombineMeasuredStates = 0;
        boolean z8 = true;
        boolean z9 = false;
        while (true) {
            iArr = iArr3;
            if (iP2 >= virtualChildCount) {
                break;
            }
            View viewS = s(iP2);
            if (viewS == null) {
                this.f746g += y(iP2);
            } else {
                if (viewS.getVisibility() == 8) {
                    iP2 += p(viewS, iP2);
                } else {
                    if (t(iP2)) {
                        this.f746g += this.m;
                    }
                    a aVar = (a) viewS.getLayoutParams();
                    float f3 = ((LinearLayout.LayoutParams) aVar).weight;
                    float f4 = f2 + f3;
                    if (mode == i14 && ((LinearLayout.LayoutParams) aVar).width == 0 && f3 > 0.0f) {
                        if (z6) {
                            this.f746g += ((LinearLayout.LayoutParams) aVar).leftMargin + ((LinearLayout.LayoutParams) aVar).rightMargin;
                        } else {
                            int i15 = this.f746g;
                            this.f746g = Math.max(i15, ((LinearLayout.LayoutParams) aVar).leftMargin + i15 + ((LinearLayout.LayoutParams) aVar).rightMargin);
                        }
                        if (z4) {
                            int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(0, 0);
                            viewS.measure(iMakeMeasureSpec, iMakeMeasureSpec);
                            i10 = iP2;
                            z = z5;
                            z2 = z4;
                            view = viewS;
                        } else {
                            i10 = iP2;
                            z = z5;
                            z2 = z4;
                            view = viewS;
                            i11 = 1073741824;
                            z7 = true;
                        }
                        if (mode2 == i11 && ((LinearLayout.LayoutParams) aVar).height == -1) {
                            z3 = true;
                            z9 = true;
                        } else {
                            z3 = false;
                        }
                        i12 = ((LinearLayout.LayoutParams) aVar).topMargin + ((LinearLayout.LayoutParams) aVar).bottomMargin;
                        measuredHeight = view.getMeasuredHeight() + i12;
                        iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, view.getMeasuredState());
                        if (z2 && (baseline2 = view.getBaseline()) != -1) {
                            i13 = ((LinearLayout.LayoutParams) aVar).gravity;
                            if (i13 < 0) {
                                i13 = this.f745f;
                            }
                            int i16 = (((i13 & 112) >> 4) & (-2)) >> 1;
                            iArr2[i16] = Math.max(iArr2[i16], baseline2);
                            iArr[i16] = Math.max(iArr[i16], measuredHeight - baseline2);
                        }
                        iMax4 = Math.max(iMax4, measuredHeight);
                        if (z8 || ((LinearLayout.LayoutParams) aVar).height != -1) {
                            z8 = false;
                        } else {
                            z8 = true;
                        }
                        if (((LinearLayout.LayoutParams) aVar).weight > 0.0f) {
                            if (!z3) {
                                i12 = measuredHeight;
                            }
                            iMax6 = Math.max(iMax6, i12);
                        } else {
                            int i17 = iMax6;
                            if (!z3) {
                                i12 = measuredHeight;
                            }
                            iMax5 = Math.max(iMax5, i12);
                            iMax6 = i17;
                        }
                        int i18 = i10;
                        iP = p(view, i18) + i18;
                        f2 = f4;
                    } else {
                        if (((LinearLayout.LayoutParams) aVar).width != 0 || f3 <= 0.0f) {
                            i9 = Integer.MIN_VALUE;
                        } else {
                            ((LinearLayout.LayoutParams) aVar).width = -2;
                            i9 = 0;
                        }
                        i10 = iP2;
                        int i19 = i9;
                        z = z5;
                        z2 = z4;
                        w(viewS, i10, i2, f4 == 0.0f ? this.f746g : 0, i3, 0);
                        if (i19 != Integer.MIN_VALUE) {
                            ((LinearLayout.LayoutParams) aVar).width = i19;
                        }
                        int measuredWidth = viewS.getMeasuredWidth();
                        if (z6) {
                            view = viewS;
                            this.f746g += ((LinearLayout.LayoutParams) aVar).leftMargin + measuredWidth + ((LinearLayout.LayoutParams) aVar).rightMargin + r(view);
                        } else {
                            view = viewS;
                            int i20 = this.f746g;
                            this.f746g = Math.max(i20, i20 + measuredWidth + ((LinearLayout.LayoutParams) aVar).leftMargin + ((LinearLayout.LayoutParams) aVar).rightMargin + r(view));
                        }
                        if (z) {
                            iMax3 = Math.max(measuredWidth, iMax3);
                        }
                    }
                    i11 = 1073741824;
                    if (mode2 == i11) {
                        z3 = false;
                    } else {
                        z3 = false;
                    }
                    i12 = ((LinearLayout.LayoutParams) aVar).topMargin + ((LinearLayout.LayoutParams) aVar).bottomMargin;
                    measuredHeight = view.getMeasuredHeight() + i12;
                    iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, view.getMeasuredState());
                    if (z2) {
                        i13 = ((LinearLayout.LayoutParams) aVar).gravity;
                        if (i13 < 0) {
                            i13 = this.f745f;
                        }
                        int i110 = (((i13 & 112) >> 4) & (-2)) >> 1;
                        iArr2[i110] = Math.max(iArr2[i110], baseline2);
                        iArr[i110] = Math.max(iArr[i110], measuredHeight - baseline2);
                    }
                    iMax4 = Math.max(iMax4, measuredHeight);
                    if (z8) {
                        z8 = false;
                    } else {
                        z8 = false;
                    }
                    if (((LinearLayout.LayoutParams) aVar).weight > 0.0f) {
                        if (!z3) {
                            i12 = measuredHeight;
                        }
                        iMax6 = Math.max(iMax6, i12);
                    } else {
                        int i111 = iMax6;
                        if (!z3) {
                            i12 = measuredHeight;
                        }
                        iMax5 = Math.max(iMax5, i12);
                        iMax6 = i111;
                    }
                    int i112 = i10;
                    iP = p(view, i112) + i112;
                    f2 = f4;
                }
                iP2 = iP + 1;
                iArr3 = iArr;
                z5 = z;
                z4 = z2;
                i14 = 1073741824;
            }
            iP = iP2;
            z = z5;
            z2 = z4;
            iP2 = iP + 1;
            iArr3 = iArr;
            z5 = z;
            z4 = z2;
            i14 = 1073741824;
        }
        boolean z10 = z5;
        boolean z11 = z4;
        int i21 = iMax4;
        int i22 = iMax5;
        int i23 = iMax6;
        int i24 = iCombineMeasuredStates;
        if (this.f746g > 0 && t(virtualChildCount)) {
            this.f746g += this.m;
        }
        int iMax7 = (iArr2[1] == -1 && iArr2[0] == -1 && iArr2[2] == -1 && iArr2[3] == -1) ? i21 : Math.max(i21, Math.max(iArr2[3], Math.max(iArr2[0], Math.max(iArr2[1], iArr2[2]))) + Math.max(iArr[3], Math.max(iArr[0], Math.max(iArr[1], iArr[2]))));
        if (z10 && (mode == Integer.MIN_VALUE || mode == 0)) {
            this.f746g = 0;
            int iP3 = 0;
            while (iP3 < virtualChildCount) {
                View viewS2 = s(iP3);
                if (viewS2 == null) {
                    this.f746g += y(iP3);
                } else if (viewS2.getVisibility() == 8) {
                    iP3 += p(viewS2, iP3);
                } else {
                    a aVar2 = (a) viewS2.getLayoutParams();
                    if (z6) {
                        this.f746g += ((LinearLayout.LayoutParams) aVar2).leftMargin + iMax3 + ((LinearLayout.LayoutParams) aVar2).rightMargin + r(viewS2);
                    } else {
                        int i25 = this.f746g;
                        this.f746g = Math.max(i25, i25 + iMax3 + ((LinearLayout.LayoutParams) aVar2).leftMargin + ((LinearLayout.LayoutParams) aVar2).rightMargin + r(viewS2));
                    }
                    iP3++;
                    iMax7 = iMax7;
                }
                iP3++;
                iMax7 = iMax7;
            }
        }
        int i26 = iMax7;
        int paddingLeft = this.f746g + getPaddingLeft() + getPaddingRight();
        this.f746g = paddingLeft;
        int iResolveSizeAndState = View.resolveSizeAndState(Math.max(paddingLeft, getSuggestedMinimumWidth()), i2, 0);
        int i27 = (16777215 & iResolveSizeAndState) - this.f746g;
        if (z7 || (i27 != 0 && f2 > 0.0f)) {
            float f5 = this.f747h;
            if (f5 > 0.0f) {
                f2 = f5;
            }
            iArr2[3] = -1;
            iArr2[2] = -1;
            iArr2[1] = -1;
            iArr2[0] = -1;
            iArr[3] = -1;
            iArr[2] = -1;
            iArr[1] = -1;
            iArr[0] = -1;
            this.f746g = 0;
            int i28 = i22;
            int iCombineMeasuredStates2 = i24;
            int iMax8 = -1;
            int i29 = 0;
            while (i29 < virtualChildCount) {
                View viewS3 = s(i29);
                if (viewS3 == null || viewS3.getVisibility() == 8) {
                    i5 = i27;
                    virtualChildCount = virtualChildCount;
                } else {
                    a aVar3 = (a) viewS3.getLayoutParams();
                    float f6 = ((LinearLayout.LayoutParams) aVar3).weight;
                    if (f6 > 0.0f) {
                        int i30 = (int) ((i27 * f6) / f2);
                        float f7 = f2 - f6;
                        int i31 = i27 - i30;
                        int childMeasureSpec = ViewGroup.getChildMeasureSpec(i3, getPaddingTop() + getPaddingBottom() + ((LinearLayout.LayoutParams) aVar3).topMargin + ((LinearLayout.LayoutParams) aVar3).bottomMargin, ((LinearLayout.LayoutParams) aVar3).height);
                        if (((LinearLayout.LayoutParams) aVar3).width == 0) {
                            i8 = 1073741824;
                            if (mode == 1073741824) {
                                if (i30 <= 0) {
                                    i30 = 0;
                                }
                                viewS3.measure(View.MeasureSpec.makeMeasureSpec(i30, 1073741824), childMeasureSpec);
                            }
                            iCombineMeasuredStates2 = View.combineMeasuredStates(iCombineMeasuredStates2, viewS3.getMeasuredState() & (-16777216));
                            f2 = f7;
                            i5 = i31;
                        } else {
                            i8 = 1073741824;
                        }
                        int measuredWidth2 = viewS3.getMeasuredWidth() + i30;
                        if (measuredWidth2 < 0) {
                            measuredWidth2 = 0;
                        }
                        viewS3.measure(View.MeasureSpec.makeMeasureSpec(measuredWidth2, i8), childMeasureSpec);
                        iCombineMeasuredStates2 = View.combineMeasuredStates(iCombineMeasuredStates2, viewS3.getMeasuredState() & (-16777216));
                        f2 = f7;
                        i5 = i31;
                    } else {
                        i5 = i27;
                    }
                    if (z6) {
                        this.f746g += viewS3.getMeasuredWidth() + ((LinearLayout.LayoutParams) aVar3).leftMargin + ((LinearLayout.LayoutParams) aVar3).rightMargin + r(viewS3);
                    } else {
                        int i32 = this.f746g;
                        this.f746g = Math.max(i32, viewS3.getMeasuredWidth() + i32 + ((LinearLayout.LayoutParams) aVar3).leftMargin + ((LinearLayout.LayoutParams) aVar3).rightMargin + r(viewS3));
                    }
                    boolean z12 = mode2 != 1073741824 && ((LinearLayout.LayoutParams) aVar3).height == -1;
                    int i33 = ((LinearLayout.LayoutParams) aVar3).topMargin + ((LinearLayout.LayoutParams) aVar3).bottomMargin;
                    int measuredHeight2 = viewS3.getMeasuredHeight() + i33;
                    iMax8 = Math.max(iMax8, measuredHeight2);
                    if (!z12) {
                        i33 = measuredHeight2;
                    }
                    int iMax9 = Math.max(i28, i33);
                    if (z8) {
                        i6 = -1;
                        boolean z13 = ((LinearLayout.LayoutParams) aVar3).height == -1;
                        if (z11 && (baseline = viewS3.getBaseline()) != i6) {
                            i7 = ((LinearLayout.LayoutParams) aVar3).gravity;
                            if (i7 < 0) {
                                i7 = this.f745f;
                            }
                            int i34 = (((i7 & 112) >> 4) & (-2)) >> 1;
                            iArr2[i34] = Math.max(iArr2[i34], baseline);
                            iArr[i34] = Math.max(iArr[i34], measuredHeight2 - baseline);
                        }
                        z8 = z13;
                        i28 = iMax9;
                        f2 = f2;
                    } else {
                        i6 = -1;
                    }
                    if (z11) {
                        i7 = ((LinearLayout.LayoutParams) aVar3).gravity;
                        if (i7 < 0) {
                            i7 = this.f745f;
                        }
                        int i35 = (((i7 & 112) >> 4) & (-2)) >> 1;
                        iArr2[i35] = Math.max(iArr2[i35], baseline);
                        iArr[i35] = Math.max(iArr[i35], measuredHeight2 - baseline);
                    }
                    z8 = z13;
                    i28 = iMax9;
                    f2 = f2;
                }
                i29++;
                i27 = i5;
                virtualChildCount = virtualChildCount;
            }
            i4 = virtualChildCount;
            this.f746g += getPaddingLeft() + getPaddingRight();
            iMax = (iArr2[1] == -1 && iArr2[0] == -1 && iArr2[2] == -1 && iArr2[3] == -1) ? iMax8 : Math.max(iMax8, Math.max(iArr2[3], Math.max(iArr2[0], Math.max(iArr2[1], iArr2[2]))) + Math.max(iArr[3], Math.max(iArr[0], Math.max(iArr[1], iArr[2]))));
            iMax2 = i28;
            i24 = iCombineMeasuredStates2;
        } else {
            iMax2 = Math.max(i22, i23);
            if (z10 && mode != 1073741824) {
                for (int i36 = 0; i36 < virtualChildCount; i36++) {
                    View viewS4 = s(i36);
                    if (viewS4 != null && viewS4.getVisibility() != 8 && ((LinearLayout.LayoutParams) ((a) viewS4.getLayoutParams())).weight > 0.0f) {
                        viewS4.measure(View.MeasureSpec.makeMeasureSpec(iMax3, 1073741824), View.MeasureSpec.makeMeasureSpec(viewS4.getMeasuredHeight(), 1073741824));
                    }
                }
            }
            i4 = virtualChildCount;
            iMax = i26;
        }
        if (z8 || mode2 == 1073741824) {
            iMax2 = iMax;
        }
        setMeasuredDimension(iResolveSizeAndState | (i24 & (-16777216)), View.resolveSizeAndState(Math.max(iMax2 + getPaddingTop() + getPaddingBottom(), getSuggestedMinimumHeight()), i3, i24 << 16));
        if (z9) {
            k(i4, i2);
        }
    }

    int y(int i2) {
        return 0;
    }

    /* JADX WARN: Code duplicated, block: B:150:0x0323  */
    /* JADX WARN: Code duplicated, block: B:156:0x0330  */
    void z(int i2, int i3) {
        int i4;
        int iCombineMeasuredStates;
        int iMax;
        int i5;
        int i6;
        int i7;
        boolean z;
        boolean z2;
        int i8;
        int i9;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        View view;
        int iMax2;
        boolean z3;
        int iMax3;
        this.f746g = 0;
        int virtualChildCount = getVirtualChildCount();
        int mode = View.MeasureSpec.getMode(i2);
        int mode2 = View.MeasureSpec.getMode(i3);
        int i17 = this.f742c;
        boolean z4 = this.f748i;
        float f2 = 0.0f;
        int i18 = 0;
        int i19 = 0;
        int i20 = 0;
        int iMax4 = 0;
        int i21 = 0;
        int iP = 0;
        boolean z5 = false;
        boolean z6 = true;
        boolean z7 = false;
        while (true) {
            int i22 = 8;
            int i23 = iMax4;
            if (iP >= virtualChildCount) {
                int i24 = i18;
                int i25 = i20;
                int i26 = i21;
                int i27 = virtualChildCount;
                int i28 = mode2;
                int iMax5 = i19;
                if (this.f746g > 0) {
                    i4 = i27;
                    if (t(i4)) {
                        this.f746g += this.n;
                    }
                } else {
                    i4 = i27;
                }
                if (z4 && (i28 == Integer.MIN_VALUE || i28 == 0)) {
                    this.f746g = 0;
                    int iP2 = 0;
                    while (iP2 < i4) {
                        View viewS = s(iP2);
                        if (viewS == null) {
                            this.f746g += y(iP2);
                        } else if (viewS.getVisibility() == i22) {
                            iP2 += p(viewS, iP2);
                        } else {
                            a aVar = (a) viewS.getLayoutParams();
                            int i29 = this.f746g;
                            this.f746g = Math.max(i29, i29 + i25 + ((LinearLayout.LayoutParams) aVar).topMargin + ((LinearLayout.LayoutParams) aVar).bottomMargin + r(viewS));
                        }
                        iP2++;
                        i22 = 8;
                    }
                }
                int paddingTop = this.f746g + getPaddingTop() + getPaddingBottom();
                this.f746g = paddingTop;
                int iResolveSizeAndState = View.resolveSizeAndState(Math.max(paddingTop, getSuggestedMinimumHeight()), i3, 0);
                int i30 = (16777215 & iResolveSizeAndState) - this.f746g;
                if (z5 || (i30 != 0 && f2 > 0.0f)) {
                    float f3 = this.f747h;
                    if (f3 > 0.0f) {
                        f2 = f3;
                    }
                    this.f746g = 0;
                    int i31 = i30;
                    int i32 = i26;
                    iCombineMeasuredStates = i24;
                    int i33 = 0;
                    while (i33 < i4) {
                        View viewS2 = s(i33);
                        if (viewS2.getVisibility() == 8) {
                            i5 = i31;
                        } else {
                            a aVar2 = (a) viewS2.getLayoutParams();
                            float f4 = ((LinearLayout.LayoutParams) aVar2).weight;
                            if (f4 > 0.0f) {
                                int i34 = (int) ((i31 * f4) / f2);
                                float f5 = f2 - f4;
                                i5 = i31 - i34;
                                int childMeasureSpec = ViewGroup.getChildMeasureSpec(i2, getPaddingLeft() + getPaddingRight() + ((LinearLayout.LayoutParams) aVar2).leftMargin + ((LinearLayout.LayoutParams) aVar2).rightMargin, ((LinearLayout.LayoutParams) aVar2).width);
                                if (((LinearLayout.LayoutParams) aVar2).height == 0) {
                                    i8 = 1073741824;
                                    if (i28 == 1073741824) {
                                        if (i34 <= 0) {
                                            i34 = 0;
                                        }
                                        viewS2.measure(childMeasureSpec, View.MeasureSpec.makeMeasureSpec(i34, 1073741824));
                                    }
                                    iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, viewS2.getMeasuredState() & (-256));
                                    f2 = f5;
                                } else {
                                    i8 = 1073741824;
                                }
                                int measuredHeight = viewS2.getMeasuredHeight() + i34;
                                if (measuredHeight < 0) {
                                    measuredHeight = 0;
                                }
                                viewS2.measure(childMeasureSpec, View.MeasureSpec.makeMeasureSpec(measuredHeight, i8));
                                iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, viewS2.getMeasuredState() & (-256));
                                f2 = f5;
                            } else {
                                i5 = i31;
                            }
                            int i35 = ((LinearLayout.LayoutParams) aVar2).leftMargin + ((LinearLayout.LayoutParams) aVar2).rightMargin;
                            int measuredWidth = viewS2.getMeasuredWidth() + i35;
                            iMax5 = Math.max(iMax5, measuredWidth);
                            float f6 = f2;
                            if (mode != 1073741824) {
                                i6 = iCombineMeasuredStates;
                                i7 = -1;
                                z = ((LinearLayout.LayoutParams) aVar2).width == -1;
                                if (!z) {
                                    i35 = measuredWidth;
                                }
                                int iMax6 = Math.max(i32, i35);
                                if (z6 || ((LinearLayout.LayoutParams) aVar2).width != i7) {
                                    z2 = false;
                                } else {
                                    z2 = true;
                                }
                                int i36 = this.f746g;
                                this.f746g = Math.max(i36, viewS2.getMeasuredHeight() + i36 + ((LinearLayout.LayoutParams) aVar2).topMargin + ((LinearLayout.LayoutParams) aVar2).bottomMargin + r(viewS2));
                                z6 = z2;
                                iCombineMeasuredStates = i6;
                                i32 = iMax6;
                                f2 = f6;
                            } else {
                                i6 = iCombineMeasuredStates;
                                i7 = -1;
                            }
                            if (!z) {
                                i35 = measuredWidth;
                            }
                            int iMax7 = Math.max(i32, i35);
                            if (z6) {
                                z2 = false;
                            } else {
                                z2 = false;
                            }
                            int i37 = this.f746g;
                            this.f746g = Math.max(i37, viewS2.getMeasuredHeight() + i37 + ((LinearLayout.LayoutParams) aVar2).topMargin + ((LinearLayout.LayoutParams) aVar2).bottomMargin + r(viewS2));
                            z6 = z2;
                            iCombineMeasuredStates = i6;
                            i32 = iMax7;
                            f2 = f6;
                        }
                        i33++;
                        i31 = i5;
                    }
                    this.f746g += getPaddingTop() + getPaddingBottom();
                    iMax = i32;
                } else {
                    iMax = Math.max(i26, i23);
                    if (z4 && i28 != 1073741824) {
                        for (int i38 = 0; i38 < i4; i38++) {
                            View viewS3 = s(i38);
                            if (viewS3 != null && viewS3.getVisibility() != 8 && ((LinearLayout.LayoutParams) ((a) viewS3.getLayoutParams())).weight > 0.0f) {
                                viewS3.measure(View.MeasureSpec.makeMeasureSpec(viewS3.getMeasuredWidth(), 1073741824), View.MeasureSpec.makeMeasureSpec(i25, 1073741824));
                            }
                        }
                    }
                    iCombineMeasuredStates = i24;
                }
                if (z6 || mode == 1073741824) {
                    iMax = iMax5;
                }
                setMeasuredDimension(View.resolveSizeAndState(Math.max(iMax + getPaddingLeft() + getPaddingRight(), getSuggestedMinimumWidth()), i2, iCombineMeasuredStates), iResolveSizeAndState);
                if (z7) {
                    l(i4, i3);
                    return;
                }
                return;
            }
            View viewS4 = s(iP);
            if (viewS4 == null) {
                this.f746g += y(iP);
                i12 = virtualChildCount;
                i13 = mode2;
                iMax4 = i23;
            } else {
                int i39 = i18;
                if (viewS4.getVisibility() == 8) {
                    iP += p(viewS4, iP);
                    i12 = virtualChildCount;
                    iMax4 = i23;
                    i18 = i39;
                    i13 = mode2;
                } else {
                    if (t(iP)) {
                        this.f746g += this.n;
                    }
                    a aVar3 = (a) viewS4.getLayoutParams();
                    float f7 = ((LinearLayout.LayoutParams) aVar3).weight;
                    float f8 = f2 + f7;
                    if (mode2 == 1073741824 && ((LinearLayout.LayoutParams) aVar3).height == 0 && f7 > 0.0f) {
                        int i40 = this.f746g;
                        this.f746g = Math.max(i40, ((LinearLayout.LayoutParams) aVar3).topMargin + i40 + ((LinearLayout.LayoutParams) aVar3).bottomMargin);
                        iMax2 = i20;
                        view = viewS4;
                        i15 = i21;
                        i10 = i39;
                        i11 = i19;
                        z5 = true;
                        i12 = virtualChildCount;
                        i13 = mode2;
                        i14 = i23;
                        i16 = iP;
                    } else {
                        int i41 = i19;
                        if (((LinearLayout.LayoutParams) aVar3).height != 0 || f7 <= 0.0f) {
                            i9 = Integer.MIN_VALUE;
                        } else {
                            ((LinearLayout.LayoutParams) aVar3).height = -2;
                            i9 = 0;
                        }
                        i10 = i39;
                        int i42 = i9;
                        i11 = i41;
                        int i43 = i20;
                        i12 = virtualChildCount;
                        i13 = mode2;
                        i14 = i23;
                        i15 = i21;
                        i16 = iP;
                        w(viewS4, iP, i2, 0, i3, f8 == 0.0f ? this.f746g : 0);
                        if (i42 != Integer.MIN_VALUE) {
                            ((LinearLayout.LayoutParams) aVar3).height = i42;
                        }
                        int measuredHeight2 = viewS4.getMeasuredHeight();
                        int i44 = this.f746g;
                        view = viewS4;
                        this.f746g = Math.max(i44, i44 + measuredHeight2 + ((LinearLayout.LayoutParams) aVar3).topMargin + ((LinearLayout.LayoutParams) aVar3).bottomMargin + r(view));
                        iMax2 = z4 ? Math.max(measuredHeight2, i43) : i43;
                    }
                    if (i17 >= 0 && i17 == i16 + 1) {
                        this.f743d = this.f746g;
                    }
                    if (i16 < i17 && ((LinearLayout.LayoutParams) aVar3).weight > 0.0f) {
                        throw new RuntimeException("A child of LinearLayout with index less than mBaselineAlignedChildIndex has weight > 0, which won't work.  Either remove the weight, or don't set mBaselineAlignedChildIndex.");
                    }
                    if (mode == 1073741824 || ((LinearLayout.LayoutParams) aVar3).width != -1) {
                        z3 = false;
                    } else {
                        z3 = true;
                        z7 = true;
                    }
                    int i45 = ((LinearLayout.LayoutParams) aVar3).leftMargin + ((LinearLayout.LayoutParams) aVar3).rightMargin;
                    int measuredWidth2 = view.getMeasuredWidth() + i45;
                    int iMax8 = Math.max(i11, measuredWidth2);
                    int iCombineMeasuredStates2 = View.combineMeasuredStates(i10, view.getMeasuredState());
                    z6 = z6 && ((LinearLayout.LayoutParams) aVar3).width == -1;
                    if (((LinearLayout.LayoutParams) aVar3).weight > 0.0f) {
                        if (!z3) {
                            i45 = measuredWidth2;
                        }
                        iMax4 = Math.max(i14, i45);
                        iMax3 = i15;
                    } else {
                        if (!z3) {
                            i45 = measuredWidth2;
                        }
                        iMax3 = Math.max(i15, i45);
                        iMax4 = i14;
                    }
                    int iP3 = p(view, i16) + i16;
                    i20 = iMax2;
                    f2 = f8;
                    i21 = iMax3;
                    i18 = iCombineMeasuredStates2;
                    iP = iP3;
                    i19 = iMax8;
                }
            }
            iP++;
            mode2 = i13;
            virtualChildCount = i12;
        }
    }

    public m0(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public m0(Context context, AttributeSet attributeSet, int i2) {
        super(context, attributeSet, i2);
        this.f741b = true;
        this.f742c = -1;
        this.f743d = 0;
        this.f745f = 8388659;
        int[] iArr = b.a.j.i1;
        b1 b1VarV = b1.v(context, attributeSet, iArr, i2, 0);
        b.g.l.b0.o0(this, context, iArr, attributeSet, b1VarV.r(), i2, 0);
        int iK = b1VarV.k(b.a.j.k1, -1);
        if (iK >= 0) {
            setOrientation(iK);
        }
        int iK2 = b1VarV.k(b.a.j.j1, -1);
        if (iK2 >= 0) {
            setGravity(iK2);
        }
        boolean zA = b1VarV.a(b.a.j.l1, true);
        if (!zA) {
            setBaselineAligned(zA);
        }
        this.f747h = b1VarV.i(b.a.j.n1, -1.0f);
        this.f742c = b1VarV.k(b.a.j.m1, -1);
        this.f748i = b1VarV.a(b.a.j.q1, false);
        setDividerDrawable(b1VarV.g(b.a.j.o1));
        this.o = b1VarV.k(b.a.j.r1, 0);
        this.p = b1VarV.f(b.a.j.p1, 0);
        b1VarV.w();
    }
}
