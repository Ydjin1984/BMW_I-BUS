package c.b.a.b.c0;

import android.annotation.TargetApi;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Region;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Looper;
import android.util.AttributeSet;
import android.util.Log;
import java.util.BitSet;

/* JADX INFO: compiled from: MaterialShapeDrawable.java */
/* JADX INFO: loaded from: classes.dex */
public class g extends Drawable implements androidx.core.graphics.drawable.b, n {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f3948b = g.class.getSimpleName();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final Paint f3949c = new Paint(1);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private c f3950d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final m.g[] f3951e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final m.g[] f3952f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final BitSet f3953g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f3954h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final Matrix f3955i;
    private final Path j;
    private final Path k;
    private final RectF l;
    private final RectF m;
    private final Region n;
    private final Region o;
    private k p;
    private final Paint q;
    private final Paint r;
    private final c.b.a.b.b0.a s;
    private final l.b t;
    private final l u;
    private PorterDuffColorFilter v;
    private PorterDuffColorFilter w;
    private final RectF x;
    private boolean y;

    /* JADX INFO: compiled from: MaterialShapeDrawable.java */
    class a implements l.b {
        a() {
        }

        @Override // c.b.a.b.c0.l.b
        public void a(m mVar, Matrix matrix, int i2) {
            g.this.f3953g.set(i2 + 4, mVar.e());
            g.this.f3952f[i2] = mVar.f(matrix);
        }

        @Override // c.b.a.b.c0.l.b
        public void b(m mVar, Matrix matrix, int i2) {
            g.this.f3953g.set(i2, mVar.e());
            g.this.f3951e[i2] = mVar.f(matrix);
        }
    }

    /* JADX INFO: compiled from: MaterialShapeDrawable.java */
    class b implements k.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ float f3957a;

        b(float f2) {
            this.f3957a = f2;
        }

        @Override // c.b.a.b.c0.k.c
        public c.b.a.b.c0.c a(c.b.a.b.c0.c cVar) {
            return cVar instanceof i ? cVar : new c.b.a.b.c0.b(this.f3957a, cVar);
        }
    }

    /* synthetic */ g(c cVar, a aVar) {
        this(cVar);
    }

    private float D() {
        if (L()) {
            return this.r.getStrokeWidth() / 2.0f;
        }
        return 0.0f;
    }

    private boolean J() {
        c cVar = this.f3950d;
        int i2 = cVar.q;
        return i2 != 1 && cVar.r > 0 && (i2 == 2 || T());
    }

    private boolean K() {
        Paint.Style style = this.f3950d.v;
        return style == Paint.Style.FILL_AND_STROKE || style == Paint.Style.FILL;
    }

    private boolean L() {
        Paint.Style style = this.f3950d.v;
        return (style == Paint.Style.FILL_AND_STROKE || style == Paint.Style.STROKE) && this.r.getStrokeWidth() > 0.0f;
    }

    private void N() {
        super.invalidateSelf();
    }

    private void Q(Canvas canvas) {
        if (J()) {
            canvas.save();
            S(canvas);
            if (!this.y) {
                n(canvas);
                canvas.restore();
                return;
            }
            int iWidth = (int) (this.x.width() - getBounds().width());
            int iHeight = (int) (this.x.height() - getBounds().height());
            if (iWidth < 0 || iHeight < 0) {
                throw new IllegalStateException("Invalid shadow bounds. Check that the treatments result in a valid path.");
            }
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(((int) this.x.width()) + (this.f3950d.r * 2) + iWidth, ((int) this.x.height()) + (this.f3950d.r * 2) + iHeight, Bitmap.Config.ARGB_8888);
            Canvas canvas2 = new Canvas(bitmapCreateBitmap);
            float f2 = (getBounds().left - this.f3950d.r) - iWidth;
            float f3 = (getBounds().top - this.f3950d.r) - iHeight;
            canvas2.translate(-f2, -f3);
            n(canvas2);
            canvas.drawBitmap(bitmapCreateBitmap, f2, f3, (Paint) null);
            bitmapCreateBitmap.recycle();
            canvas.restore();
        }
    }

    private static int R(int i2, int i3) {
        return (i2 * (i3 + (i3 >>> 7))) >>> 8;
    }

    private void S(Canvas canvas) {
        int iZ = z();
        int iA = A();
        if (Build.VERSION.SDK_INT < 21 && this.y) {
            Rect clipBounds = canvas.getClipBounds();
            int i2 = this.f3950d.r;
            clipBounds.inset(-i2, -i2);
            clipBounds.offset(iZ, iA);
            canvas.clipRect(clipBounds, Region.Op.REPLACE);
        }
        canvas.translate(iZ, iA);
    }

    private PorterDuffColorFilter f(Paint paint, boolean z) {
        int color;
        int iL;
        if (!z || (iL = l((color = paint.getColor()))) == color) {
            return null;
        }
        return new PorterDuffColorFilter(iL, PorterDuff.Mode.SRC_IN);
    }

    private void g(RectF rectF, Path path) {
        h(rectF, path);
        if (this.f3950d.j != 1.0f) {
            this.f3955i.reset();
            Matrix matrix = this.f3955i;
            float f2 = this.f3950d.j;
            matrix.setScale(f2, f2, rectF.width() / 2.0f, rectF.height() / 2.0f);
            path.transform(this.f3955i);
        }
        path.computeBounds(this.x, true);
    }

    private boolean h0(int[] iArr) {
        boolean z;
        int color;
        int colorForState;
        int color2;
        int colorForState2;
        if (this.f3950d.f3962d == null || color2 == (colorForState2 = this.f3950d.f3962d.getColorForState(iArr, (color2 = this.q.getColor())))) {
            z = false;
        } else {
            this.q.setColor(colorForState2);
            z = true;
        }
        if (this.f3950d.f3963e == null || color == (colorForState = this.f3950d.f3963e.getColorForState(iArr, (color = this.r.getColor())))) {
            return z;
        }
        this.r.setColor(colorForState);
        return true;
    }

    private void i() {
        k kVarY = C().y(new b(-D()));
        this.p = kVarY;
        this.u.d(kVarY, this.f3950d.k, v(), this.k);
    }

    private boolean i0() {
        PorterDuffColorFilter porterDuffColorFilter = this.v;
        PorterDuffColorFilter porterDuffColorFilter2 = this.w;
        c cVar = this.f3950d;
        this.v = k(cVar.f3965g, cVar.f3966h, this.q, true);
        c cVar2 = this.f3950d;
        this.w = k(cVar2.f3964f, cVar2.f3966h, this.r, false);
        c cVar3 = this.f3950d;
        if (cVar3.u) {
            this.s.d(cVar3.f3965g.getColorForState(getState(), 0));
        }
        return (b.g.k.c.a(porterDuffColorFilter, this.v) && b.g.k.c.a(porterDuffColorFilter2, this.w)) ? false : true;
    }

    private PorterDuffColorFilter j(ColorStateList colorStateList, PorterDuff.Mode mode, boolean z) {
        int colorForState = colorStateList.getColorForState(getState(), 0);
        if (z) {
            colorForState = l(colorForState);
        }
        return new PorterDuffColorFilter(colorForState, mode);
    }

    private void j0() {
        float fI = I();
        this.f3950d.r = (int) Math.ceil(0.75f * fI);
        this.f3950d.s = (int) Math.ceil(fI * 0.25f);
        i0();
        N();
    }

    private PorterDuffColorFilter k(ColorStateList colorStateList, PorterDuff.Mode mode, Paint paint, boolean z) {
        return (colorStateList == null || mode == null) ? f(paint, z) : j(colorStateList, mode, z);
    }

    public static g m(Context context, float f2) {
        int iB = c.b.a.b.s.a.b(context, c.b.a.b.b.m, g.class.getSimpleName());
        g gVar = new g();
        gVar.M(context);
        gVar.X(ColorStateList.valueOf(iB));
        gVar.W(f2);
        return gVar;
    }

    private void n(Canvas canvas) {
        if (this.f3953g.cardinality() > 0) {
            Log.w(f3948b, "Compatibility shadow requested but can't be drawn for all operations in this shape.");
        }
        if (this.f3950d.s != 0) {
            canvas.drawPath(this.j, this.s.c());
        }
        for (int i2 = 0; i2 < 4; i2++) {
            this.f3951e[i2].b(this.s, this.f3950d.r, canvas);
            this.f3952f[i2].b(this.s, this.f3950d.r, canvas);
        }
        if (this.y) {
            int iZ = z();
            int iA = A();
            canvas.translate(-iZ, -iA);
            canvas.drawPath(this.j, f3949c);
            canvas.translate(iZ, iA);
        }
    }

    private void o(Canvas canvas) {
        q(canvas, this.q, this.j, this.f3950d.f3959a, u());
    }

    private void q(Canvas canvas, Paint paint, Path path, k kVar, RectF rectF) {
        if (!kVar.u(rectF)) {
            canvas.drawPath(path, paint);
        } else {
            float fA = kVar.t().a(rectF) * this.f3950d.k;
            canvas.drawRoundRect(rectF, fA, fA, paint);
        }
    }

    private void r(Canvas canvas) {
        q(canvas, this.r, this.k, this.p, v());
    }

    private RectF v() {
        this.m.set(u());
        float fD = D();
        this.m.inset(fD, fD);
        return this.m;
    }

    public int A() {
        c cVar = this.f3950d;
        double d2 = cVar.s;
        double dCos = Math.cos(Math.toRadians(cVar.t));
        Double.isNaN(d2);
        return (int) (d2 * dCos);
    }

    public int B() {
        return this.f3950d.r;
    }

    public k C() {
        return this.f3950d.f3959a;
    }

    public ColorStateList E() {
        return this.f3950d.f3965g;
    }

    public float F() {
        return this.f3950d.f3959a.r().a(u());
    }

    public float G() {
        return this.f3950d.f3959a.t().a(u());
    }

    public float H() {
        return this.f3950d.p;
    }

    public float I() {
        return w() + H();
    }

    public void M(Context context) {
        this.f3950d.f3960b = new c.b.a.b.v.a(context);
        j0();
    }

    public boolean O() {
        c.b.a.b.v.a aVar = this.f3950d.f3960b;
        return aVar != null && aVar.d();
    }

    public boolean P() {
        return this.f3950d.f3959a.u(u());
    }

    public boolean T() {
        int i2 = Build.VERSION.SDK_INT;
        return i2 < 21 || !(P() || this.j.isConvex() || i2 >= 29);
    }

    public void U(float f2) {
        setShapeAppearanceModel(this.f3950d.f3959a.w(f2));
    }

    public void V(c.b.a.b.c0.c cVar) {
        setShapeAppearanceModel(this.f3950d.f3959a.x(cVar));
    }

    public void W(float f2) {
        c cVar = this.f3950d;
        if (cVar.o != f2) {
            cVar.o = f2;
            j0();
        }
    }

    public void X(ColorStateList colorStateList) {
        c cVar = this.f3950d;
        if (cVar.f3962d != colorStateList) {
            cVar.f3962d = colorStateList;
            onStateChange(getState());
        }
    }

    public void Y(float f2) {
        c cVar = this.f3950d;
        if (cVar.k != f2) {
            cVar.k = f2;
            this.f3954h = true;
            invalidateSelf();
        }
    }

    public void Z(int i2, int i3, int i4, int i5) {
        c cVar = this.f3950d;
        if (cVar.f3967i == null) {
            cVar.f3967i = new Rect();
        }
        this.f3950d.f3967i.set(i2, i3, i4, i5);
        invalidateSelf();
    }

    public void a0(float f2) {
        c cVar = this.f3950d;
        if (cVar.n != f2) {
            cVar.n = f2;
            j0();
        }
    }

    public void b0(int i2) {
        this.s.d(i2);
        this.f3950d.u = false;
        N();
    }

    public void c0(int i2) {
        c cVar = this.f3950d;
        if (cVar.t != i2) {
            cVar.t = i2;
            N();
        }
    }

    public void d0(float f2, int i2) {
        g0(f2);
        f0(ColorStateList.valueOf(i2));
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        this.q.setColorFilter(this.v);
        int alpha = this.q.getAlpha();
        this.q.setAlpha(R(alpha, this.f3950d.m));
        this.r.setColorFilter(this.w);
        this.r.setStrokeWidth(this.f3950d.l);
        int alpha2 = this.r.getAlpha();
        this.r.setAlpha(R(alpha2, this.f3950d.m));
        if (this.f3954h) {
            i();
            g(u(), this.j);
            this.f3954h = false;
        }
        Q(canvas);
        if (K()) {
            o(canvas);
        }
        if (L()) {
            r(canvas);
        }
        this.q.setAlpha(alpha);
        this.r.setAlpha(alpha2);
    }

    public void e0(float f2, ColorStateList colorStateList) {
        g0(f2);
        f0(colorStateList);
    }

    public void f0(ColorStateList colorStateList) {
        c cVar = this.f3950d;
        if (cVar.f3963e != colorStateList) {
            cVar.f3963e = colorStateList;
            onStateChange(getState());
        }
    }

    public void g0(float f2) {
        this.f3950d.l = f2;
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public Drawable.ConstantState getConstantState() {
        return this.f3950d;
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    @TargetApi(21)
    public void getOutline(Outline outline) {
        if (this.f3950d.q == 2) {
            return;
        }
        if (P()) {
            outline.setRoundRect(getBounds(), F() * this.f3950d.k);
            return;
        }
        g(u(), this.j);
        if (this.j.isConvex() || Build.VERSION.SDK_INT >= 29) {
            try {
                outline.setConvexPath(this.j);
            } catch (IllegalArgumentException unused) {
            }
        }
    }

    @Override // android.graphics.drawable.Drawable
    public boolean getPadding(Rect rect) {
        Rect rect2 = this.f3950d.f3967i;
        if (rect2 == null) {
            return super.getPadding(rect);
        }
        rect.set(rect2);
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public Region getTransparentRegion() {
        this.n.set(getBounds());
        g(u(), this.j);
        this.o.setPath(this.j, this.n);
        this.n.op(this.o, Region.Op.DIFFERENCE);
        return this.n;
    }

    protected final void h(RectF rectF, Path path) {
        l lVar = this.u;
        c cVar = this.f3950d;
        lVar.e(cVar.f3959a, cVar.k, rectF, this.t, path);
    }

    @Override // android.graphics.drawable.Drawable
    public void invalidateSelf() {
        this.f3954h = true;
        super.invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public boolean isStateful() {
        ColorStateList colorStateList;
        ColorStateList colorStateList2;
        ColorStateList colorStateList3;
        ColorStateList colorStateList4;
        return super.isStateful() || ((colorStateList = this.f3950d.f3965g) != null && colorStateList.isStateful()) || (((colorStateList2 = this.f3950d.f3964f) != null && colorStateList2.isStateful()) || (((colorStateList3 = this.f3950d.f3963e) != null && colorStateList3.isStateful()) || ((colorStateList4 = this.f3950d.f3962d) != null && colorStateList4.isStateful())));
    }

    protected int l(int i2) {
        float fI = I() + y();
        c.b.a.b.v.a aVar = this.f3950d.f3960b;
        return aVar != null ? aVar.c(i2, fI) : i2;
    }

    @Override // android.graphics.drawable.Drawable
    public Drawable mutate() {
        this.f3950d = new c(this.f3950d);
        return this;
    }

    @Override // android.graphics.drawable.Drawable
    protected void onBoundsChange(Rect rect) {
        this.f3954h = true;
        super.onBoundsChange(rect);
    }

    @Override // android.graphics.drawable.Drawable
    protected boolean onStateChange(int[] iArr) {
        boolean z = h0(iArr) || i0();
        if (z) {
            invalidateSelf();
        }
        return z;
    }

    protected void p(Canvas canvas, Paint paint, Path path, RectF rectF) {
        q(canvas, paint, path, this.f3950d.f3959a, rectF);
    }

    public float s() {
        return this.f3950d.f3959a.j().a(u());
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i2) {
        c cVar = this.f3950d;
        if (cVar.m != i2) {
            cVar.m = i2;
            N();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        this.f3950d.f3961c = colorFilter;
        N();
    }

    @Override // c.b.a.b.c0.n
    public void setShapeAppearanceModel(k kVar) {
        this.f3950d.f3959a = kVar;
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable, androidx.core.graphics.drawable.b
    public void setTint(int i2) {
        setTintList(ColorStateList.valueOf(i2));
    }

    @Override // android.graphics.drawable.Drawable, androidx.core.graphics.drawable.b
    public void setTintList(ColorStateList colorStateList) {
        this.f3950d.f3965g = colorStateList;
        i0();
        N();
    }

    @Override // android.graphics.drawable.Drawable, androidx.core.graphics.drawable.b
    public void setTintMode(PorterDuff.Mode mode) {
        c cVar = this.f3950d;
        if (cVar.f3966h != mode) {
            cVar.f3966h = mode;
            i0();
            N();
        }
    }

    public float t() {
        return this.f3950d.f3959a.l().a(u());
    }

    protected RectF u() {
        this.l.set(getBounds());
        return this.l;
    }

    public float w() {
        return this.f3950d.o;
    }

    public ColorStateList x() {
        return this.f3950d.f3962d;
    }

    public float y() {
        return this.f3950d.n;
    }

    public int z() {
        c cVar = this.f3950d;
        double d2 = cVar.s;
        double dSin = Math.sin(Math.toRadians(cVar.t));
        Double.isNaN(d2);
        return (int) (d2 * dSin);
    }

    public g() {
        this(new k());
    }

    public g(Context context, AttributeSet attributeSet, int i2, int i3) {
        this(k.e(context, attributeSet, i2, i3).m());
    }

    public g(k kVar) {
        this(new c(kVar, null));
    }

    private g(c cVar) {
        this.f3951e = new m.g[4];
        this.f3952f = new m.g[4];
        this.f3953g = new BitSet(8);
        this.f3955i = new Matrix();
        this.j = new Path();
        this.k = new Path();
        this.l = new RectF();
        this.m = new RectF();
        this.n = new Region();
        this.o = new Region();
        Paint paint = new Paint(1);
        this.q = paint;
        Paint paint2 = new Paint(1);
        this.r = paint2;
        this.s = new c.b.a.b.b0.a();
        this.u = Looper.getMainLooper().getThread() == Thread.currentThread() ? l.k() : new l();
        this.x = new RectF();
        this.y = true;
        this.f3950d = cVar;
        paint2.setStyle(Paint.Style.STROKE);
        paint.setStyle(Paint.Style.FILL);
        Paint paint3 = f3949c;
        paint3.setColor(-1);
        paint3.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_OUT));
        i0();
        h0(getState());
        this.t = new a();
    }

    /* JADX INFO: compiled from: MaterialShapeDrawable.java */
    static final class c extends Drawable.ConstantState {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public k f3959a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public c.b.a.b.v.a f3960b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public ColorFilter f3961c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public ColorStateList f3962d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public ColorStateList f3963e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public ColorStateList f3964f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public ColorStateList f3965g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public PorterDuff.Mode f3966h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public Rect f3967i;
        public float j;
        public float k;
        public float l;
        public int m;
        public float n;
        public float o;
        public float p;
        public int q;
        public int r;
        public int s;
        public int t;
        public boolean u;
        public Paint.Style v;

        public c(k kVar, c.b.a.b.v.a aVar) {
            this.f3962d = null;
            this.f3963e = null;
            this.f3964f = null;
            this.f3965g = null;
            this.f3966h = PorterDuff.Mode.SRC_IN;
            this.f3967i = null;
            this.j = 1.0f;
            this.k = 1.0f;
            this.m = 255;
            this.n = 0.0f;
            this.o = 0.0f;
            this.p = 0.0f;
            this.q = 0;
            this.r = 0;
            this.s = 0;
            this.t = 0;
            this.u = false;
            this.v = Paint.Style.FILL_AND_STROKE;
            this.f3959a = kVar;
            this.f3960b = aVar;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public int getChangingConfigurations() {
            return 0;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public Drawable newDrawable() {
            g gVar = new g(this, null);
            gVar.f3954h = true;
            return gVar;
        }

        public c(c cVar) {
            this.f3962d = null;
            this.f3963e = null;
            this.f3964f = null;
            this.f3965g = null;
            this.f3966h = PorterDuff.Mode.SRC_IN;
            this.f3967i = null;
            this.j = 1.0f;
            this.k = 1.0f;
            this.m = 255;
            this.n = 0.0f;
            this.o = 0.0f;
            this.p = 0.0f;
            this.q = 0;
            this.r = 0;
            this.s = 0;
            this.t = 0;
            this.u = false;
            this.v = Paint.Style.FILL_AND_STROKE;
            this.f3959a = cVar.f3959a;
            this.f3960b = cVar.f3960b;
            this.l = cVar.l;
            this.f3961c = cVar.f3961c;
            this.f3962d = cVar.f3962d;
            this.f3963e = cVar.f3963e;
            this.f3966h = cVar.f3966h;
            this.f3965g = cVar.f3965g;
            this.m = cVar.m;
            this.j = cVar.j;
            this.s = cVar.s;
            this.q = cVar.q;
            this.u = cVar.u;
            this.k = cVar.k;
            this.n = cVar.n;
            this.o = cVar.o;
            this.p = cVar.p;
            this.r = cVar.r;
            this.t = cVar.t;
            this.f3964f = cVar.f3964f;
            this.v = cVar.v;
            if (cVar.f3967i != null) {
                this.f3967i = new Rect(cVar.f3967i);
            }
        }
    }
}
