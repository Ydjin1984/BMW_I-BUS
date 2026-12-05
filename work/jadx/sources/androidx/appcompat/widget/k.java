package androidx.appcompat.widget;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Shader;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;

/* JADX INFO: compiled from: AppCompatDrawableManager.java */
/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final PorterDuff.Mode f715a = PorterDuff.Mode.SRC_IN;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static k f716b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private r0 f717c;

    /* JADX INFO: compiled from: AppCompatDrawableManager.java */
    class a implements r0.f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final int[] f718a = {b.a.e.R, b.a.e.P, b.a.e.f2458a};

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final int[] f719b = {b.a.e.o, b.a.e.B, b.a.e.t, b.a.e.p, b.a.e.q, b.a.e.s, b.a.e.r};

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final int[] f720c = {b.a.e.O, b.a.e.Q, b.a.e.k, b.a.e.K, b.a.e.L, b.a.e.M, b.a.e.N};

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final int[] f721d = {b.a.e.w, b.a.e.f2466i, b.a.e.v};

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final int[] f722e = {b.a.e.J, b.a.e.S};

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private final int[] f723f = {b.a.e.f2460c, b.a.e.f2464g, b.a.e.f2461d, b.a.e.f2465h};

        a() {
        }

        private boolean f(int[] iArr, int i2) {
            for (int i3 : iArr) {
                if (i3 == i2) {
                    return true;
                }
            }
            return false;
        }

        private ColorStateList g(Context context) {
            return h(context, 0);
        }

        private ColorStateList h(Context context, int i2) {
            int iC = w0.c(context, b.a.a.w);
            return new ColorStateList(new int[][]{w0.f841b, w0.f844e, w0.f842c, w0.f848i}, new int[]{w0.b(context, b.a.a.u), b.g.e.a.c(iC, i2), b.g.e.a.c(iC, i2), i2});
        }

        private ColorStateList i(Context context) {
            return h(context, w0.c(context, b.a.a.t));
        }

        private ColorStateList j(Context context) {
            return h(context, w0.c(context, b.a.a.u));
        }

        private ColorStateList k(Context context) {
            int[][] iArr = new int[3][];
            int[] iArr2 = new int[3];
            int i2 = b.a.a.z;
            ColorStateList colorStateListE = w0.e(context, i2);
            if (colorStateListE == null || !colorStateListE.isStateful()) {
                iArr[0] = w0.f841b;
                iArr2[0] = w0.b(context, i2);
                iArr[1] = w0.f845f;
                iArr2[1] = w0.c(context, b.a.a.v);
                iArr[2] = w0.f848i;
                iArr2[2] = w0.c(context, i2);
            } else {
                iArr[0] = w0.f841b;
                iArr2[0] = colorStateListE.getColorForState(iArr[0], 0);
                iArr[1] = w0.f845f;
                iArr2[1] = w0.c(context, b.a.a.v);
                iArr[2] = w0.f848i;
                iArr2[2] = colorStateListE.getDefaultColor();
            }
            return new ColorStateList(iArr, iArr2);
        }

        private LayerDrawable l(r0 r0Var, Context context, int i2) {
            BitmapDrawable bitmapDrawable;
            BitmapDrawable bitmapDrawable2;
            BitmapDrawable bitmapDrawable3;
            int dimensionPixelSize = context.getResources().getDimensionPixelSize(i2);
            Drawable drawableJ = r0Var.j(context, b.a.e.F);
            Drawable drawableJ2 = r0Var.j(context, b.a.e.G);
            if ((drawableJ instanceof BitmapDrawable) && drawableJ.getIntrinsicWidth() == dimensionPixelSize && drawableJ.getIntrinsicHeight() == dimensionPixelSize) {
                bitmapDrawable = (BitmapDrawable) drawableJ;
                bitmapDrawable2 = new BitmapDrawable(bitmapDrawable.getBitmap());
            } else {
                Bitmap bitmapCreateBitmap = Bitmap.createBitmap(dimensionPixelSize, dimensionPixelSize, Bitmap.Config.ARGB_8888);
                Canvas canvas = new Canvas(bitmapCreateBitmap);
                drawableJ.setBounds(0, 0, dimensionPixelSize, dimensionPixelSize);
                drawableJ.draw(canvas);
                bitmapDrawable = new BitmapDrawable(bitmapCreateBitmap);
                bitmapDrawable2 = new BitmapDrawable(bitmapCreateBitmap);
            }
            bitmapDrawable2.setTileModeX(Shader.TileMode.REPEAT);
            if ((drawableJ2 instanceof BitmapDrawable) && drawableJ2.getIntrinsicWidth() == dimensionPixelSize && drawableJ2.getIntrinsicHeight() == dimensionPixelSize) {
                bitmapDrawable3 = (BitmapDrawable) drawableJ2;
            } else {
                Bitmap bitmapCreateBitmap2 = Bitmap.createBitmap(dimensionPixelSize, dimensionPixelSize, Bitmap.Config.ARGB_8888);
                Canvas canvas2 = new Canvas(bitmapCreateBitmap2);
                drawableJ2.setBounds(0, 0, dimensionPixelSize, dimensionPixelSize);
                drawableJ2.draw(canvas2);
                bitmapDrawable3 = new BitmapDrawable(bitmapCreateBitmap2);
            }
            LayerDrawable layerDrawable = new LayerDrawable(new Drawable[]{bitmapDrawable, bitmapDrawable3, bitmapDrawable2});
            layerDrawable.setId(0, R.id.background);
            layerDrawable.setId(1, R.id.secondaryProgress);
            layerDrawable.setId(2, R.id.progress);
            return layerDrawable;
        }

        private void m(Drawable drawable, int i2, PorterDuff.Mode mode) {
            if (i0.a(drawable)) {
                drawable = drawable.mutate();
            }
            if (mode == null) {
                mode = k.f715a;
            }
            drawable.setColorFilter(k.e(i2, mode));
        }

        @Override // androidx.appcompat.widget.r0.f
        public Drawable a(r0 r0Var, Context context, int i2) {
            if (i2 == b.a.e.j) {
                return new LayerDrawable(new Drawable[]{r0Var.j(context, b.a.e.f2466i), r0Var.j(context, b.a.e.k)});
            }
            if (i2 == b.a.e.y) {
                return l(r0Var, context, b.a.d.f2457i);
            }
            if (i2 == b.a.e.x) {
                return l(r0Var, context, b.a.d.j);
            }
            if (i2 == b.a.e.z) {
                return l(r0Var, context, b.a.d.k);
            }
            return null;
        }

        /* JADX WARN: Code duplicated, block: B:21:0x0046  */
        /* JADX WARN: Code duplicated, block: B:23:0x004c  */
        /* JADX WARN: Code duplicated, block: B:26:0x005d  */
        /* JADX WARN: Code duplicated, block: B:28:0x0061 A[RETURN] */
        @Override // androidx.appcompat.widget.r0.f
        public boolean b(Context context, int i2, Drawable drawable) {
            int iRound;
            boolean z;
            PorterDuff.Mode mode = k.f715a;
            boolean zF = f(this.f718a, i2);
            int i3 = R.attr.colorBackground;
            if (zF) {
                i3 = b.a.a.x;
            } else if (f(this.f720c, i2)) {
                i3 = b.a.a.v;
            } else {
                if (!f(this.f721d, i2)) {
                    if (i2 == b.a.e.u) {
                        i3 = R.attr.colorForeground;
                        iRound = Math.round(40.8f);
                        z = true;
                    } else if (i2 != b.a.e.l) {
                        iRound = -1;
                        z = false;
                        i3 = 0;
                    }
                    if (z) {
                        return false;
                    }
                    if (i0.a(drawable)) {
                        drawable = drawable.mutate();
                    }
                    drawable.setColorFilter(k.e(w0.c(context, i3), mode));
                    if (iRound != -1) {
                        drawable.setAlpha(iRound);
                    }
                    return true;
                }
                mode = PorterDuff.Mode.MULTIPLY;
            }
            iRound = -1;
            z = true;
            if (z) {
                return false;
            }
            if (i0.a(drawable)) {
                drawable = drawable.mutate();
            }
            drawable.setColorFilter(k.e(w0.c(context, i3), mode));
            if (iRound != -1) {
                drawable.setAlpha(iRound);
            }
            return true;
        }

        @Override // androidx.appcompat.widget.r0.f
        public ColorStateList c(Context context, int i2) {
            if (i2 == b.a.e.m) {
                return b.a.k.a.a.a(context, b.a.c.f2445e);
            }
            if (i2 == b.a.e.I) {
                return b.a.k.a.a.a(context, b.a.c.f2448h);
            }
            if (i2 == b.a.e.H) {
                return k(context);
            }
            if (i2 == b.a.e.f2463f) {
                return j(context);
            }
            if (i2 == b.a.e.f2459b) {
                return g(context);
            }
            if (i2 == b.a.e.f2462e) {
                return i(context);
            }
            if (i2 == b.a.e.D || i2 == b.a.e.E) {
                return b.a.k.a.a.a(context, b.a.c.f2447g);
            }
            if (f(this.f719b, i2)) {
                return w0.e(context, b.a.a.x);
            }
            if (f(this.f722e, i2)) {
                return b.a.k.a.a.a(context, b.a.c.f2444d);
            }
            if (f(this.f723f, i2)) {
                return b.a.k.a.a.a(context, b.a.c.f2443c);
            }
            if (i2 == b.a.e.A) {
                return b.a.k.a.a.a(context, b.a.c.f2446f);
            }
            return null;
        }

        @Override // androidx.appcompat.widget.r0.f
        public boolean d(Context context, int i2, Drawable drawable) {
            if (i2 == b.a.e.C) {
                LayerDrawable layerDrawable = (LayerDrawable) drawable;
                Drawable drawableFindDrawableByLayerId = layerDrawable.findDrawableByLayerId(R.id.background);
                int i3 = b.a.a.x;
                m(drawableFindDrawableByLayerId, w0.c(context, i3), k.f715a);
                m(layerDrawable.findDrawableByLayerId(R.id.secondaryProgress), w0.c(context, i3), k.f715a);
                m(layerDrawable.findDrawableByLayerId(R.id.progress), w0.c(context, b.a.a.v), k.f715a);
                return true;
            }
            if (i2 != b.a.e.y && i2 != b.a.e.x && i2 != b.a.e.z) {
                return false;
            }
            LayerDrawable layerDrawable2 = (LayerDrawable) drawable;
            m(layerDrawable2.findDrawableByLayerId(R.id.background), w0.b(context, b.a.a.x), k.f715a);
            Drawable drawableFindDrawableByLayerId2 = layerDrawable2.findDrawableByLayerId(R.id.secondaryProgress);
            int i4 = b.a.a.v;
            m(drawableFindDrawableByLayerId2, w0.c(context, i4), k.f715a);
            m(layerDrawable2.findDrawableByLayerId(R.id.progress), w0.c(context, i4), k.f715a);
            return true;
        }

        @Override // androidx.appcompat.widget.r0.f
        public PorterDuff.Mode e(int i2) {
            if (i2 == b.a.e.H) {
                return PorterDuff.Mode.MULTIPLY;
            }
            return null;
        }
    }

    public static synchronized k b() {
        if (f716b == null) {
            h();
        }
        return f716b;
    }

    public static synchronized PorterDuffColorFilter e(int i2, PorterDuff.Mode mode) {
        return r0.l(i2, mode);
    }

    public static synchronized void h() {
        if (f716b == null) {
            k kVar = new k();
            f716b = kVar;
            kVar.f717c = r0.h();
            f716b.f717c.u(new a());
        }
    }

    static void i(Drawable drawable, z0 z0Var, int[] iArr) {
        r0.w(drawable, z0Var, iArr);
    }

    public synchronized Drawable c(Context context, int i2) {
        return this.f717c.j(context, i2);
    }

    synchronized Drawable d(Context context, int i2, boolean z) {
        return this.f717c.k(context, i2, z);
    }

    synchronized ColorStateList f(Context context, int i2) {
        return this.f717c.m(context, i2);
    }

    public synchronized void g(Context context) {
        this.f717c.s(context);
    }
}
