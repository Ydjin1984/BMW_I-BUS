package androidx.cardview.widget;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Color;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.util.AttributeSet;
import android.view.View;
import android.widget.FrameLayout;

/* JADX INFO: loaded from: classes.dex */
public class CardView extends FrameLayout {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int[] f864b = {R.attr.colorBackground};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final e f865c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f866d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f867e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    int f868f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    int f869g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    final Rect f870h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    final Rect f871i;
    private final d j;

    class a implements d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private Drawable f872a;

        a() {
        }

        @Override // androidx.cardview.widget.d
        public void a(int i2, int i3, int i4, int i5) {
            CardView.this.f871i.set(i2, i3, i4, i5);
            CardView cardView = CardView.this;
            Rect rect = cardView.f870h;
            CardView.super.setPadding(i2 + rect.left, i3 + rect.top, i4 + rect.right, i5 + rect.bottom);
        }

        @Override // androidx.cardview.widget.d
        public View b() {
            return CardView.this;
        }

        @Override // androidx.cardview.widget.d
        public boolean c() {
            return CardView.this.getUseCompatPadding();
        }

        @Override // androidx.cardview.widget.d
        public Drawable d() {
            return this.f872a;
        }

        @Override // androidx.cardview.widget.d
        public void e(int i2, int i3) {
            CardView cardView = CardView.this;
            if (i2 > cardView.f868f) {
                CardView.super.setMinimumWidth(i2);
            }
            CardView cardView2 = CardView.this;
            if (i3 > cardView2.f869g) {
                CardView.super.setMinimumHeight(i3);
            }
        }

        @Override // androidx.cardview.widget.d
        public void f(Drawable drawable) {
            this.f872a = drawable;
            CardView.this.setBackgroundDrawable(drawable);
        }

        @Override // androidx.cardview.widget.d
        public boolean g() {
            return CardView.this.getPreventCornerOverlap();
        }
    }

    static {
        int i2 = Build.VERSION.SDK_INT;
        if (i2 >= 21) {
            f865c = new b();
        } else if (i2 >= 17) {
            f865c = new androidx.cardview.widget.a();
        } else {
            f865c = new c();
        }
        f865c.n();
    }

    public CardView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, b.c.a.f2627a);
    }

    public ColorStateList getCardBackgroundColor() {
        return f865c.f(this.j);
    }

    public float getCardElevation() {
        return f865c.l(this.j);
    }

    public int getContentPaddingBottom() {
        return this.f870h.bottom;
    }

    public int getContentPaddingLeft() {
        return this.f870h.left;
    }

    public int getContentPaddingRight() {
        return this.f870h.right;
    }

    public int getContentPaddingTop() {
        return this.f870h.top;
    }

    public float getMaxCardElevation() {
        return f865c.a(this.j);
    }

    public boolean getPreventCornerOverlap() {
        return this.f867e;
    }

    public float getRadius() {
        return f865c.b(this.j);
    }

    public boolean getUseCompatPadding() {
        return this.f866d;
    }

    @Override // android.widget.FrameLayout, android.view.View
    protected void onMeasure(int i2, int i3) {
        e eVar = f865c;
        if (eVar instanceof b) {
            super.onMeasure(i2, i3);
            return;
        }
        int mode = View.MeasureSpec.getMode(i2);
        if (mode == Integer.MIN_VALUE || mode == 1073741824) {
            i2 = View.MeasureSpec.makeMeasureSpec(Math.max((int) Math.ceil(eVar.d(this.j)), View.MeasureSpec.getSize(i2)), mode);
        }
        int mode2 = View.MeasureSpec.getMode(i3);
        if (mode2 == Integer.MIN_VALUE || mode2 == 1073741824) {
            i3 = View.MeasureSpec.makeMeasureSpec(Math.max((int) Math.ceil(eVar.c(this.j)), View.MeasureSpec.getSize(i3)), mode2);
        }
        super.onMeasure(i2, i3);
    }

    public void setCardBackgroundColor(int i2) {
        f865c.k(this.j, ColorStateList.valueOf(i2));
    }

    public void setCardElevation(float f2) {
        f865c.g(this.j, f2);
    }

    public void setMaxCardElevation(float f2) {
        f865c.m(this.j, f2);
    }

    @Override // android.view.View
    public void setMinimumHeight(int i2) {
        this.f869g = i2;
        super.setMinimumHeight(i2);
    }

    @Override // android.view.View
    public void setMinimumWidth(int i2) {
        this.f868f = i2;
        super.setMinimumWidth(i2);
    }

    @Override // android.view.View
    public void setPadding(int i2, int i3, int i4, int i5) {
    }

    @Override // android.view.View
    public void setPaddingRelative(int i2, int i3, int i4, int i5) {
    }

    public void setPreventCornerOverlap(boolean z) {
        if (z != this.f867e) {
            this.f867e = z;
            f865c.j(this.j);
        }
    }

    public void setRadius(float f2) {
        f865c.i(this.j, f2);
    }

    public void setUseCompatPadding(boolean z) {
        if (this.f866d != z) {
            this.f866d = z;
            f865c.e(this.j);
        }
    }

    public CardView(Context context, AttributeSet attributeSet, int i2) {
        ColorStateList colorStateListValueOf;
        super(context, attributeSet, i2);
        Rect rect = new Rect();
        this.f870h = rect;
        this.f871i = new Rect();
        a aVar = new a();
        this.j = aVar;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, b.c.e.f2634a, i2, b.c.d.f2633a);
        int i3 = b.c.e.f2637d;
        if (typedArrayObtainStyledAttributes.hasValue(i3)) {
            colorStateListValueOf = typedArrayObtainStyledAttributes.getColorStateList(i3);
        } else {
            TypedArray typedArrayObtainStyledAttributes2 = getContext().obtainStyledAttributes(f864b);
            int color = typedArrayObtainStyledAttributes2.getColor(0, 0);
            typedArrayObtainStyledAttributes2.recycle();
            float[] fArr = new float[3];
            Color.colorToHSV(color, fArr);
            colorStateListValueOf = ColorStateList.valueOf(fArr[2] > 0.5f ? getResources().getColor(b.c.b.f2629b) : getResources().getColor(b.c.b.f2628a));
        }
        ColorStateList colorStateList = colorStateListValueOf;
        float dimension = typedArrayObtainStyledAttributes.getDimension(b.c.e.f2638e, 0.0f);
        float dimension2 = typedArrayObtainStyledAttributes.getDimension(b.c.e.f2639f, 0.0f);
        float dimension3 = typedArrayObtainStyledAttributes.getDimension(b.c.e.f2640g, 0.0f);
        this.f866d = typedArrayObtainStyledAttributes.getBoolean(b.c.e.f2642i, false);
        this.f867e = typedArrayObtainStyledAttributes.getBoolean(b.c.e.f2641h, true);
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(b.c.e.j, 0);
        rect.left = typedArrayObtainStyledAttributes.getDimensionPixelSize(b.c.e.l, dimensionPixelSize);
        rect.top = typedArrayObtainStyledAttributes.getDimensionPixelSize(b.c.e.n, dimensionPixelSize);
        rect.right = typedArrayObtainStyledAttributes.getDimensionPixelSize(b.c.e.m, dimensionPixelSize);
        rect.bottom = typedArrayObtainStyledAttributes.getDimensionPixelSize(b.c.e.k, dimensionPixelSize);
        float f2 = dimension2 > dimension3 ? dimension2 : dimension3;
        this.f868f = typedArrayObtainStyledAttributes.getDimensionPixelSize(b.c.e.f2635b, 0);
        this.f869g = typedArrayObtainStyledAttributes.getDimensionPixelSize(b.c.e.f2636c, 0);
        typedArrayObtainStyledAttributes.recycle();
        f865c.h(aVar, context, colorStateList, dimension, dimension2, f2);
    }

    public void setCardBackgroundColor(ColorStateList colorStateList) {
        f865c.k(this.j, colorStateList);
    }
}
