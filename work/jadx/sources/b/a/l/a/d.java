package b.a.l.a;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import b.a.i;
import b.a.j;

/* JADX INFO: compiled from: DrawerArrowDrawable.java */
/* JADX INFO: loaded from: classes.dex */
public class d extends Drawable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final float f2535a = (float) Math.toRadians(45.0d);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Paint f2536b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private float f2537c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private float f2538d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private float f2539e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private float f2540f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f2541g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final Path f2542h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final int f2543i;
    private boolean j;
    private float k;
    private float l;
    private int m;

    public d(Context context) {
        Paint paint = new Paint();
        this.f2536b = paint;
        this.f2542h = new Path();
        this.j = false;
        this.m = 2;
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeJoin(Paint.Join.MITER);
        paint.setStrokeCap(Paint.Cap.BUTT);
        paint.setAntiAlias(true);
        TypedArray typedArrayObtainStyledAttributes = context.getTheme().obtainStyledAttributes(null, j.Z0, b.a.a.B, i.f2495b);
        c(typedArrayObtainStyledAttributes.getColor(j.d1, 0));
        b(typedArrayObtainStyledAttributes.getDimension(j.h1, 0.0f));
        e(typedArrayObtainStyledAttributes.getBoolean(j.g1, true));
        d(Math.round(typedArrayObtainStyledAttributes.getDimension(j.f1, 0.0f)));
        this.f2543i = typedArrayObtainStyledAttributes.getDimensionPixelSize(j.e1, 0);
        this.f2538d = Math.round(typedArrayObtainStyledAttributes.getDimension(j.c1, 0.0f));
        this.f2537c = Math.round(typedArrayObtainStyledAttributes.getDimension(j.a1, 0.0f));
        this.f2539e = typedArrayObtainStyledAttributes.getDimension(j.b1, 0.0f);
        typedArrayObtainStyledAttributes.recycle();
    }

    private static float a(float f2, float f3, float f4) {
        return f2 + ((f3 - f2) * f4);
    }

    public void b(float f2) {
        if (this.f2536b.getStrokeWidth() != f2) {
            this.f2536b.setStrokeWidth(f2);
            double d2 = f2 / 2.0f;
            double dCos = Math.cos(f2535a);
            Double.isNaN(d2);
            this.l = (float) (d2 * dCos);
            invalidateSelf();
        }
    }

    public void c(int i2) {
        if (i2 != this.f2536b.getColor()) {
            this.f2536b.setColor(i2);
            invalidateSelf();
        }
    }

    public void d(float f2) {
        if (f2 != this.f2540f) {
            this.f2540f = f2;
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        Rect bounds = getBounds();
        int i2 = this.m;
        boolean z = false;
        if (i2 != 0 && (i2 == 1 || (i2 == 3 ? androidx.core.graphics.drawable.a.f(this) == 0 : androidx.core.graphics.drawable.a.f(this) == 1))) {
            z = true;
        }
        float f2 = this.f2537c;
        float fA = a(this.f2538d, (float) Math.sqrt(f2 * f2 * 2.0f), this.k);
        float fA2 = a(this.f2538d, this.f2539e, this.k);
        float fRound = Math.round(a(0.0f, this.l, this.k));
        float fA3 = a(0.0f, f2535a, this.k);
        float fA4 = a(z ? 0.0f : -180.0f, z ? 180.0f : 0.0f, this.k);
        double d2 = fA;
        double d3 = fA3;
        double dCos = Math.cos(d3);
        Double.isNaN(d2);
        boolean z2 = z;
        float fRound2 = Math.round(dCos * d2);
        double dSin = Math.sin(d3);
        Double.isNaN(d2);
        float fRound3 = Math.round(d2 * dSin);
        this.f2542h.rewind();
        float fA5 = a(this.f2540f + this.f2536b.getStrokeWidth(), -this.l, this.k);
        float f3 = (-fA2) / 2.0f;
        this.f2542h.moveTo(f3 + fRound, 0.0f);
        this.f2542h.rLineTo(fA2 - (fRound * 2.0f), 0.0f);
        this.f2542h.moveTo(f3, fA5);
        this.f2542h.rLineTo(fRound2, fRound3);
        this.f2542h.moveTo(f3, -fA5);
        this.f2542h.rLineTo(fRound2, -fRound3);
        this.f2542h.close();
        canvas.save();
        float strokeWidth = this.f2536b.getStrokeWidth();
        float fHeight = bounds.height() - (3.0f * strokeWidth);
        float f4 = this.f2540f;
        canvas.translate(bounds.centerX(), ((((int) (fHeight - (2.0f * f4))) / 4) * 2) + (strokeWidth * 1.5f) + f4);
        if (this.f2541g) {
            canvas.rotate(fA4 * (this.j ^ z2 ? -1 : 1));
        } else if (z2) {
            canvas.rotate(180.0f);
        }
        canvas.drawPath(this.f2542h, this.f2536b);
        canvas.restore();
    }

    public void e(boolean z) {
        if (this.f2541g != z) {
            this.f2541g = z;
            invalidateSelf();
        }
    }

    public void f(boolean z) {
        if (this.j != z) {
            this.j = z;
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicHeight() {
        return this.f2543i;
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicWidth() {
        return this.f2543i;
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i2) {
        if (i2 != this.f2536b.getAlpha()) {
            this.f2536b.setAlpha(i2);
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        this.f2536b.setColorFilter(colorFilter);
        invalidateSelf();
    }

    public void setProgress(float f2) {
        if (this.k != f2) {
            this.k = f2;
            invalidateSelf();
        }
    }
}
