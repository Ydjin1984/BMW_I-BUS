package androidx.cardview.widget;

import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;

/* JADX INFO: compiled from: RoundRectDrawable.java */
/* JADX INFO: loaded from: classes.dex */
class f extends Drawable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private float f877a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final RectF f879c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Rect f880d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private float f881e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private ColorStateList f884h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private PorterDuffColorFilter f885i;
    private ColorStateList j;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f882f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f883g = true;
    private PorterDuff.Mode k = PorterDuff.Mode.SRC_IN;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Paint f878b = new Paint(5);

    f(ColorStateList colorStateList, float f2) {
        this.f877a = f2;
        e(colorStateList);
        this.f879c = new RectF();
        this.f880d = new Rect();
    }

    private PorterDuffColorFilter a(ColorStateList colorStateList, PorterDuff.Mode mode) {
        if (colorStateList == null || mode == null) {
            return null;
        }
        return new PorterDuffColorFilter(colorStateList.getColorForState(getState(), 0), mode);
    }

    private void e(ColorStateList colorStateList) {
        if (colorStateList == null) {
            colorStateList = ColorStateList.valueOf(0);
        }
        this.f884h = colorStateList;
        this.f878b.setColor(colorStateList.getColorForState(getState(), this.f884h.getDefaultColor()));
    }

    private void i(Rect rect) {
        if (rect == null) {
            rect = getBounds();
        }
        this.f879c.set(rect.left, rect.top, rect.right, rect.bottom);
        this.f880d.set(rect);
        if (this.f882f) {
            this.f880d.inset((int) Math.ceil(g.c(this.f881e, this.f877a, this.f883g)), (int) Math.ceil(g.d(this.f881e, this.f877a, this.f883g)));
            this.f879c.set(this.f880d);
        }
    }

    public ColorStateList b() {
        return this.f884h;
    }

    float c() {
        return this.f881e;
    }

    public float d() {
        return this.f877a;
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        boolean z;
        Paint paint = this.f878b;
        if (this.f885i == null || paint.getColorFilter() != null) {
            z = false;
        } else {
            paint.setColorFilter(this.f885i);
            z = true;
        }
        RectF rectF = this.f879c;
        float f2 = this.f877a;
        canvas.drawRoundRect(rectF, f2, f2, paint);
        if (z) {
            paint.setColorFilter(null);
        }
    }

    public void f(ColorStateList colorStateList) {
        e(colorStateList);
        invalidateSelf();
    }

    void g(float f2, boolean z, boolean z2) {
        if (f2 == this.f881e && this.f882f == z && this.f883g == z2) {
            return;
        }
        this.f881e = f2;
        this.f882f = z;
        this.f883g = z2;
        i(null);
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public void getOutline(Outline outline) {
        outline.setRoundRect(this.f880d, this.f877a);
    }

    void h(float f2) {
        if (f2 == this.f877a) {
            return;
        }
        this.f877a = f2;
        i(null);
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public boolean isStateful() {
        ColorStateList colorStateList;
        ColorStateList colorStateList2 = this.j;
        return (colorStateList2 != null && colorStateList2.isStateful()) || ((colorStateList = this.f884h) != null && colorStateList.isStateful()) || super.isStateful();
    }

    @Override // android.graphics.drawable.Drawable
    protected void onBoundsChange(Rect rect) {
        super.onBoundsChange(rect);
        i(rect);
    }

    @Override // android.graphics.drawable.Drawable
    protected boolean onStateChange(int[] iArr) {
        PorterDuff.Mode mode;
        ColorStateList colorStateList = this.f884h;
        int colorForState = colorStateList.getColorForState(iArr, colorStateList.getDefaultColor());
        boolean z = colorForState != this.f878b.getColor();
        if (z) {
            this.f878b.setColor(colorForState);
        }
        ColorStateList colorStateList2 = this.j;
        if (colorStateList2 == null || (mode = this.k) == null) {
            return z;
        }
        this.f885i = a(colorStateList2, mode);
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i2) {
        this.f878b.setAlpha(i2);
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        this.f878b.setColorFilter(colorFilter);
    }

    @Override // android.graphics.drawable.Drawable
    public void setTintList(ColorStateList colorStateList) {
        this.j = colorStateList;
        this.f885i = a(colorStateList, this.k);
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public void setTintMode(PorterDuff.Mode mode) {
        this.k = mode;
        this.f885i = a(this.j, mode);
        invalidateSelf();
    }
}
