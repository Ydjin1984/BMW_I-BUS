package b.t.a.a;

import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.Region;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.VectorDrawable;
import android.os.Build;
import android.util.AttributeSet;
import android.util.Log;
import android.util.Xml;
import androidx.core.content.d.j;
import androidx.core.content.d.k;
import java.io.IOException;
import java.util.ArrayDeque;
import java.util.ArrayList;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: compiled from: VectorDrawableCompat.java */
/* JADX INFO: loaded from: classes.dex */
public class h extends b.t.a.a.g {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    static final PorterDuff.Mode f3622c = PorterDuff.Mode.SRC_IN;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private C0078h f3623d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private PorterDuffColorFilter f3624e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private ColorFilter f3625f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f3626g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f3627h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Drawable.ConstantState f3628i;
    private final float[] j;
    private final Matrix k;
    private final Rect l;

    /* JADX INFO: compiled from: VectorDrawableCompat.java */
    private static class b extends f {
        b() {
        }

        private void f(TypedArray typedArray, XmlPullParser xmlPullParser) {
            String string = typedArray.getString(0);
            if (string != null) {
                this.f3644b = string;
            }
            String string2 = typedArray.getString(1);
            if (string2 != null) {
                this.f3643a = b.g.e.d.d(string2);
            }
            this.f3645c = k.k(typedArray, xmlPullParser, "fillType", 2, 0);
        }

        @Override // b.t.a.a.h.f
        public boolean c() {
            return true;
        }

        public void e(Resources resources, AttributeSet attributeSet, Resources.Theme theme, XmlPullParser xmlPullParser) {
            if (k.r(xmlPullParser, "pathData")) {
                TypedArray typedArrayS = k.s(resources, theme, attributeSet, b.t.a.a.a.f3598d);
                f(typedArrayS, xmlPullParser);
                typedArrayS.recycle();
            }
        }

        b(b bVar) {
            super(bVar);
        }
    }

    /* JADX INFO: compiled from: VectorDrawableCompat.java */
    private static abstract class e {
        private e() {
        }

        public boolean a() {
            return false;
        }

        public boolean b(int[] iArr) {
            return false;
        }
    }

    /* JADX INFO: renamed from: b.t.a.a.h$h, reason: collision with other inner class name */
    /* JADX INFO: compiled from: VectorDrawableCompat.java */
    private static class C0078h extends Drawable.ConstantState {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int f3656a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        g f3657b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        ColorStateList f3658c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        PorterDuff.Mode f3659d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        boolean f3660e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        Bitmap f3661f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        ColorStateList f3662g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        PorterDuff.Mode f3663h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        int f3664i;
        boolean j;
        boolean k;
        Paint l;

        public C0078h(C0078h c0078h) {
            this.f3658c = null;
            this.f3659d = h.f3622c;
            if (c0078h != null) {
                this.f3656a = c0078h.f3656a;
                g gVar = new g(c0078h.f3657b);
                this.f3657b = gVar;
                if (c0078h.f3657b.f3652f != null) {
                    gVar.f3652f = new Paint(c0078h.f3657b.f3652f);
                }
                if (c0078h.f3657b.f3651e != null) {
                    this.f3657b.f3651e = new Paint(c0078h.f3657b.f3651e);
                }
                this.f3658c = c0078h.f3658c;
                this.f3659d = c0078h.f3659d;
                this.f3660e = c0078h.f3660e;
            }
        }

        public boolean a(int i2, int i3) {
            return i2 == this.f3661f.getWidth() && i3 == this.f3661f.getHeight();
        }

        public boolean b() {
            return !this.k && this.f3662g == this.f3658c && this.f3663h == this.f3659d && this.j == this.f3660e && this.f3664i == this.f3657b.getRootAlpha();
        }

        public void c(int i2, int i3) {
            if (this.f3661f == null || !a(i2, i3)) {
                this.f3661f = Bitmap.createBitmap(i2, i3, Bitmap.Config.ARGB_8888);
                this.k = true;
            }
        }

        public void d(Canvas canvas, ColorFilter colorFilter, Rect rect) {
            canvas.drawBitmap(this.f3661f, (Rect) null, rect, e(colorFilter));
        }

        public Paint e(ColorFilter colorFilter) {
            if (!f() && colorFilter == null) {
                return null;
            }
            if (this.l == null) {
                Paint paint = new Paint();
                this.l = paint;
                paint.setFilterBitmap(true);
            }
            this.l.setAlpha(this.f3657b.getRootAlpha());
            this.l.setColorFilter(colorFilter);
            return this.l;
        }

        public boolean f() {
            return this.f3657b.getRootAlpha() < 255;
        }

        public boolean g() {
            return this.f3657b.f();
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public int getChangingConfigurations() {
            return this.f3656a;
        }

        public boolean h(int[] iArr) {
            boolean zG = this.f3657b.g(iArr);
            this.k |= zG;
            return zG;
        }

        public void i() {
            this.f3662g = this.f3658c;
            this.f3663h = this.f3659d;
            this.f3664i = this.f3657b.getRootAlpha();
            this.j = this.f3660e;
            this.k = false;
        }

        public void j(int i2, int i3) {
            this.f3661f.eraseColor(0);
            this.f3657b.b(new Canvas(this.f3661f), i2, i3, null);
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public Drawable newDrawable() {
            return new h(this);
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public Drawable newDrawable(Resources resources) {
            return new h(this);
        }

        public C0078h() {
            this.f3658c = null;
            this.f3659d = h.f3622c;
            this.f3657b = new g();
        }
    }

    h() {
        this.f3627h = true;
        this.j = new float[9];
        this.k = new Matrix();
        this.l = new Rect();
        this.f3623d = new C0078h();
    }

    static int a(int i2, float f2) {
        return (i2 & 16777215) | (((int) (Color.alpha(i2) * f2)) << 24);
    }

    public static h b(Resources resources, int i2, Resources.Theme theme) {
        int next;
        if (Build.VERSION.SDK_INT >= 24) {
            h hVar = new h();
            hVar.f3621b = j.e(resources, i2, theme);
            hVar.f3628i = new i(hVar.f3621b.getConstantState());
            return hVar;
        }
        try {
            XmlResourceParser xml = resources.getXml(i2);
            AttributeSet attributeSetAsAttributeSet = Xml.asAttributeSet(xml);
            do {
                next = xml.next();
                if (next == 2) {
                    break;
                }
            } while (next != 1);
            if (next == 2) {
                return c(resources, xml, attributeSetAsAttributeSet, theme);
            }
            throw new XmlPullParserException("No start tag found");
        } catch (IOException e2) {
            Log.e("VectorDrawableCompat", "parser error", e2);
            return null;
        } catch (XmlPullParserException e3) {
            Log.e("VectorDrawableCompat", "parser error", e3);
            return null;
        }
    }

    public static h c(Resources resources, XmlPullParser xmlPullParser, AttributeSet attributeSet, Resources.Theme theme) throws XmlPullParserException, IOException {
        h hVar = new h();
        hVar.inflate(resources, xmlPullParser, attributeSet, theme);
        return hVar;
    }

    private void e(Resources resources, XmlPullParser xmlPullParser, AttributeSet attributeSet, Resources.Theme theme) throws XmlPullParserException, IOException {
        C0078h c0078h = this.f3623d;
        g gVar = c0078h.f3657b;
        ArrayDeque arrayDeque = new ArrayDeque();
        arrayDeque.push(gVar.f3655i);
        int eventType = xmlPullParser.getEventType();
        int depth = xmlPullParser.getDepth() + 1;
        boolean z = true;
        while (eventType != 1 && (xmlPullParser.getDepth() >= depth || eventType != 3)) {
            if (eventType == 2) {
                String name = xmlPullParser.getName();
                d dVar = (d) arrayDeque.peek();
                if ("path".equals(name)) {
                    c cVar = new c();
                    cVar.g(resources, attributeSet, theme, xmlPullParser);
                    dVar.f3635b.add(cVar);
                    if (cVar.getPathName() != null) {
                        gVar.q.put(cVar.getPathName(), cVar);
                    }
                    z = false;
                    c0078h.f3656a = cVar.f3646d | c0078h.f3656a;
                } else if ("clip-path".equals(name)) {
                    b bVar = new b();
                    bVar.e(resources, attributeSet, theme, xmlPullParser);
                    dVar.f3635b.add(bVar);
                    if (bVar.getPathName() != null) {
                        gVar.q.put(bVar.getPathName(), bVar);
                    }
                    c0078h.f3656a = bVar.f3646d | c0078h.f3656a;
                } else if ("group".equals(name)) {
                    d dVar2 = new d();
                    dVar2.c(resources, attributeSet, theme, xmlPullParser);
                    dVar.f3635b.add(dVar2);
                    arrayDeque.push(dVar2);
                    if (dVar2.getGroupName() != null) {
                        gVar.q.put(dVar2.getGroupName(), dVar2);
                    }
                    c0078h.f3656a = dVar2.k | c0078h.f3656a;
                }
            } else if (eventType == 3 && "group".equals(xmlPullParser.getName())) {
                arrayDeque.pop();
            }
            eventType = xmlPullParser.next();
        }
        if (z) {
            throw new XmlPullParserException("no path defined");
        }
    }

    private boolean f() {
        return Build.VERSION.SDK_INT >= 17 && isAutoMirrored() && androidx.core.graphics.drawable.a.f(this) == 1;
    }

    private static PorterDuff.Mode g(int i2, PorterDuff.Mode mode) {
        if (i2 == 3) {
            return PorterDuff.Mode.SRC_OVER;
        }
        if (i2 == 5) {
            return PorterDuff.Mode.SRC_IN;
        }
        if (i2 == 9) {
            return PorterDuff.Mode.SRC_ATOP;
        }
        switch (i2) {
            case 14:
                return PorterDuff.Mode.MULTIPLY;
            case 15:
                return PorterDuff.Mode.SCREEN;
            case 16:
                return PorterDuff.Mode.ADD;
            default:
                return mode;
        }
    }

    private void i(TypedArray typedArray, XmlPullParser xmlPullParser, Resources.Theme theme) throws XmlPullParserException {
        C0078h c0078h = this.f3623d;
        g gVar = c0078h.f3657b;
        c0078h.f3659d = g(k.k(typedArray, xmlPullParser, "tintMode", 6, -1), PorterDuff.Mode.SRC_IN);
        ColorStateList colorStateListG = k.g(typedArray, xmlPullParser, theme, "tint", 1);
        if (colorStateListG != null) {
            c0078h.f3658c = colorStateListG;
        }
        c0078h.f3660e = k.e(typedArray, xmlPullParser, "autoMirrored", 5, c0078h.f3660e);
        gVar.l = k.j(typedArray, xmlPullParser, "viewportWidth", 7, gVar.l);
        float fJ = k.j(typedArray, xmlPullParser, "viewportHeight", 8, gVar.m);
        gVar.m = fJ;
        if (gVar.l <= 0.0f) {
            throw new XmlPullParserException(typedArray.getPositionDescription() + "<vector> tag requires viewportWidth > 0");
        }
        if (fJ <= 0.0f) {
            throw new XmlPullParserException(typedArray.getPositionDescription() + "<vector> tag requires viewportHeight > 0");
        }
        gVar.j = typedArray.getDimension(3, gVar.j);
        float dimension = typedArray.getDimension(2, gVar.k);
        gVar.k = dimension;
        if (gVar.j <= 0.0f) {
            throw new XmlPullParserException(typedArray.getPositionDescription() + "<vector> tag requires width > 0");
        }
        if (dimension <= 0.0f) {
            throw new XmlPullParserException(typedArray.getPositionDescription() + "<vector> tag requires height > 0");
        }
        gVar.setAlpha(k.j(typedArray, xmlPullParser, "alpha", 4, gVar.getAlpha()));
        String string = typedArray.getString(0);
        if (string != null) {
            gVar.o = string;
            gVar.q.put(string, gVar);
        }
    }

    @Override // b.t.a.a.g, android.graphics.drawable.Drawable
    public /* bridge */ /* synthetic */ void applyTheme(Resources.Theme theme) {
        super.applyTheme(theme);
    }

    @Override // android.graphics.drawable.Drawable
    public boolean canApplyTheme() {
        Drawable drawable = this.f3621b;
        if (drawable == null) {
            return false;
        }
        androidx.core.graphics.drawable.a.b(drawable);
        return false;
    }

    @Override // b.t.a.a.g, android.graphics.drawable.Drawable
    public /* bridge */ /* synthetic */ void clearColorFilter() {
        super.clearColorFilter();
    }

    Object d(String str) {
        return this.f3623d.f3657b.q.get(str);
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        Drawable drawable = this.f3621b;
        if (drawable != null) {
            drawable.draw(canvas);
            return;
        }
        copyBounds(this.l);
        if (this.l.width() <= 0 || this.l.height() <= 0) {
            return;
        }
        ColorFilter colorFilter = this.f3625f;
        if (colorFilter == null) {
            colorFilter = this.f3624e;
        }
        canvas.getMatrix(this.k);
        this.k.getValues(this.j);
        float fAbs = Math.abs(this.j[0]);
        float fAbs2 = Math.abs(this.j[4]);
        float fAbs3 = Math.abs(this.j[1]);
        float fAbs4 = Math.abs(this.j[3]);
        if (fAbs3 != 0.0f || fAbs4 != 0.0f) {
            fAbs = 1.0f;
            fAbs2 = 1.0f;
        }
        int iWidth = (int) (this.l.width() * fAbs);
        int iHeight = (int) (this.l.height() * fAbs2);
        int iMin = Math.min(2048, iWidth);
        int iMin2 = Math.min(2048, iHeight);
        if (iMin <= 0 || iMin2 <= 0) {
            return;
        }
        int iSave = canvas.save();
        Rect rect = this.l;
        canvas.translate(rect.left, rect.top);
        if (f()) {
            canvas.translate(this.l.width(), 0.0f);
            canvas.scale(-1.0f, 1.0f);
        }
        this.l.offsetTo(0, 0);
        this.f3623d.c(iMin, iMin2);
        if (!this.f3627h) {
            this.f3623d.j(iMin, iMin2);
        } else if (!this.f3623d.b()) {
            this.f3623d.j(iMin, iMin2);
            this.f3623d.i();
        }
        this.f3623d.d(canvas, colorFilter, this.l);
        canvas.restoreToCount(iSave);
    }

    @Override // android.graphics.drawable.Drawable
    public int getAlpha() {
        Drawable drawable = this.f3621b;
        return drawable != null ? androidx.core.graphics.drawable.a.d(drawable) : this.f3623d.f3657b.getRootAlpha();
    }

    @Override // android.graphics.drawable.Drawable
    public int getChangingConfigurations() {
        Drawable drawable = this.f3621b;
        return drawable != null ? drawable.getChangingConfigurations() : super.getChangingConfigurations() | this.f3623d.getChangingConfigurations();
    }

    @Override // android.graphics.drawable.Drawable
    public ColorFilter getColorFilter() {
        Drawable drawable = this.f3621b;
        return drawable != null ? androidx.core.graphics.drawable.a.e(drawable) : this.f3625f;
    }

    @Override // android.graphics.drawable.Drawable
    public Drawable.ConstantState getConstantState() {
        if (this.f3621b != null && Build.VERSION.SDK_INT >= 24) {
            return new i(this.f3621b.getConstantState());
        }
        this.f3623d.f3656a = getChangingConfigurations();
        return this.f3623d;
    }

    @Override // b.t.a.a.g, android.graphics.drawable.Drawable
    public /* bridge */ /* synthetic */ Drawable getCurrent() {
        return super.getCurrent();
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicHeight() {
        Drawable drawable = this.f3621b;
        return drawable != null ? drawable.getIntrinsicHeight() : (int) this.f3623d.f3657b.k;
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicWidth() {
        Drawable drawable = this.f3621b;
        return drawable != null ? drawable.getIntrinsicWidth() : (int) this.f3623d.f3657b.j;
    }

    @Override // b.t.a.a.g, android.graphics.drawable.Drawable
    public /* bridge */ /* synthetic */ int getMinimumHeight() {
        return super.getMinimumHeight();
    }

    @Override // b.t.a.a.g, android.graphics.drawable.Drawable
    public /* bridge */ /* synthetic */ int getMinimumWidth() {
        return super.getMinimumWidth();
    }

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        Drawable drawable = this.f3621b;
        if (drawable != null) {
            return drawable.getOpacity();
        }
        return -3;
    }

    @Override // b.t.a.a.g, android.graphics.drawable.Drawable
    public /* bridge */ /* synthetic */ boolean getPadding(Rect rect) {
        return super.getPadding(rect);
    }

    @Override // b.t.a.a.g, android.graphics.drawable.Drawable
    public /* bridge */ /* synthetic */ int[] getState() {
        return super.getState();
    }

    @Override // b.t.a.a.g, android.graphics.drawable.Drawable
    public /* bridge */ /* synthetic */ Region getTransparentRegion() {
        return super.getTransparentRegion();
    }

    void h(boolean z) {
        this.f3627h = z;
    }

    @Override // android.graphics.drawable.Drawable
    public void inflate(Resources resources, XmlPullParser xmlPullParser, AttributeSet attributeSet) throws XmlPullParserException, IOException {
        Drawable drawable = this.f3621b;
        if (drawable != null) {
            drawable.inflate(resources, xmlPullParser, attributeSet);
        } else {
            inflate(resources, xmlPullParser, attributeSet, null);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void invalidateSelf() {
        Drawable drawable = this.f3621b;
        if (drawable != null) {
            drawable.invalidateSelf();
        } else {
            super.invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public boolean isAutoMirrored() {
        Drawable drawable = this.f3621b;
        return drawable != null ? androidx.core.graphics.drawable.a.h(drawable) : this.f3623d.f3660e;
    }

    @Override // android.graphics.drawable.Drawable
    public boolean isStateful() {
        C0078h c0078h;
        ColorStateList colorStateList;
        Drawable drawable = this.f3621b;
        if (drawable != null) {
            return drawable.isStateful();
        }
        return super.isStateful() || ((c0078h = this.f3623d) != null && (c0078h.g() || ((colorStateList = this.f3623d.f3658c) != null && colorStateList.isStateful())));
    }

    PorterDuffColorFilter j(PorterDuffColorFilter porterDuffColorFilter, ColorStateList colorStateList, PorterDuff.Mode mode) {
        if (colorStateList == null || mode == null) {
            return null;
        }
        return new PorterDuffColorFilter(colorStateList.getColorForState(getState(), 0), mode);
    }

    @Override // b.t.a.a.g, android.graphics.drawable.Drawable
    public /* bridge */ /* synthetic */ void jumpToCurrentState() {
        super.jumpToCurrentState();
    }

    @Override // android.graphics.drawable.Drawable
    public Drawable mutate() {
        Drawable drawable = this.f3621b;
        if (drawable != null) {
            drawable.mutate();
            return this;
        }
        if (!this.f3626g && super.mutate() == this) {
            this.f3623d = new C0078h(this.f3623d);
            this.f3626g = true;
        }
        return this;
    }

    @Override // android.graphics.drawable.Drawable
    protected void onBoundsChange(Rect rect) {
        Drawable drawable = this.f3621b;
        if (drawable != null) {
            drawable.setBounds(rect);
        }
    }

    @Override // android.graphics.drawable.Drawable
    protected boolean onStateChange(int[] iArr) {
        PorterDuff.Mode mode;
        Drawable drawable = this.f3621b;
        if (drawable != null) {
            return drawable.setState(iArr);
        }
        boolean z = false;
        C0078h c0078h = this.f3623d;
        ColorStateList colorStateList = c0078h.f3658c;
        if (colorStateList != null && (mode = c0078h.f3659d) != null) {
            this.f3624e = j(this.f3624e, colorStateList, mode);
            invalidateSelf();
            z = true;
        }
        if (!c0078h.g() || !c0078h.h(iArr)) {
            return z;
        }
        invalidateSelf();
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public void scheduleSelf(Runnable runnable, long j) {
        Drawable drawable = this.f3621b;
        if (drawable != null) {
            drawable.scheduleSelf(runnable, j);
        } else {
            super.scheduleSelf(runnable, j);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i2) {
        Drawable drawable = this.f3621b;
        if (drawable != null) {
            drawable.setAlpha(i2);
        } else if (this.f3623d.f3657b.getRootAlpha() != i2) {
            this.f3623d.f3657b.setRootAlpha(i2);
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setAutoMirrored(boolean z) {
        Drawable drawable = this.f3621b;
        if (drawable != null) {
            androidx.core.graphics.drawable.a.j(drawable, z);
        } else {
            this.f3623d.f3660e = z;
        }
    }

    @Override // b.t.a.a.g, android.graphics.drawable.Drawable
    public /* bridge */ /* synthetic */ void setChangingConfigurations(int i2) {
        super.setChangingConfigurations(i2);
    }

    @Override // b.t.a.a.g, android.graphics.drawable.Drawable
    public /* bridge */ /* synthetic */ void setColorFilter(int i2, PorterDuff.Mode mode) {
        super.setColorFilter(i2, mode);
    }

    @Override // b.t.a.a.g, android.graphics.drawable.Drawable
    public /* bridge */ /* synthetic */ void setFilterBitmap(boolean z) {
        super.setFilterBitmap(z);
    }

    @Override // b.t.a.a.g, android.graphics.drawable.Drawable
    public /* bridge */ /* synthetic */ void setHotspot(float f2, float f3) {
        super.setHotspot(f2, f3);
    }

    @Override // b.t.a.a.g, android.graphics.drawable.Drawable
    public /* bridge */ /* synthetic */ void setHotspotBounds(int i2, int i3, int i4, int i5) {
        super.setHotspotBounds(i2, i3, i4, i5);
    }

    @Override // b.t.a.a.g, android.graphics.drawable.Drawable
    public /* bridge */ /* synthetic */ boolean setState(int[] iArr) {
        return super.setState(iArr);
    }

    @Override // android.graphics.drawable.Drawable, androidx.core.graphics.drawable.b
    public void setTint(int i2) {
        Drawable drawable = this.f3621b;
        if (drawable != null) {
            androidx.core.graphics.drawable.a.n(drawable, i2);
        } else {
            setTintList(ColorStateList.valueOf(i2));
        }
    }

    @Override // android.graphics.drawable.Drawable, androidx.core.graphics.drawable.b
    public void setTintList(ColorStateList colorStateList) {
        Drawable drawable = this.f3621b;
        if (drawable != null) {
            androidx.core.graphics.drawable.a.o(drawable, colorStateList);
            return;
        }
        C0078h c0078h = this.f3623d;
        if (c0078h.f3658c != colorStateList) {
            c0078h.f3658c = colorStateList;
            this.f3624e = j(this.f3624e, colorStateList, c0078h.f3659d);
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable, androidx.core.graphics.drawable.b
    public void setTintMode(PorterDuff.Mode mode) {
        Drawable drawable = this.f3621b;
        if (drawable != null) {
            androidx.core.graphics.drawable.a.p(drawable, mode);
            return;
        }
        C0078h c0078h = this.f3623d;
        if (c0078h.f3659d != mode) {
            c0078h.f3659d = mode;
            this.f3624e = j(this.f3624e, c0078h.f3658c, mode);
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public boolean setVisible(boolean z, boolean z2) {
        Drawable drawable = this.f3621b;
        return drawable != null ? drawable.setVisible(z, z2) : super.setVisible(z, z2);
    }

    @Override // android.graphics.drawable.Drawable
    public void unscheduleSelf(Runnable runnable) {
        Drawable drawable = this.f3621b;
        if (drawable != null) {
            drawable.unscheduleSelf(runnable);
        } else {
            super.unscheduleSelf(runnable);
        }
    }

    /* JADX INFO: compiled from: VectorDrawableCompat.java */
    private static class i extends Drawable.ConstantState {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Drawable.ConstantState f3665a;

        public i(Drawable.ConstantState constantState) {
            this.f3665a = constantState;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public boolean canApplyTheme() {
            return this.f3665a.canApplyTheme();
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public int getChangingConfigurations() {
            return this.f3665a.getChangingConfigurations();
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public Drawable newDrawable() {
            h hVar = new h();
            hVar.f3621b = (VectorDrawable) this.f3665a.newDrawable();
            return hVar;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public Drawable newDrawable(Resources resources) {
            h hVar = new h();
            hVar.f3621b = (VectorDrawable) this.f3665a.newDrawable(resources);
            return hVar;
        }

        @Override // android.graphics.drawable.Drawable.ConstantState
        public Drawable newDrawable(Resources resources, Resources.Theme theme) {
            h hVar = new h();
            hVar.f3621b = (VectorDrawable) this.f3665a.newDrawable(resources, theme);
            return hVar;
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        Drawable drawable = this.f3621b;
        if (drawable != null) {
            drawable.setColorFilter(colorFilter);
        } else {
            this.f3625f = colorFilter;
            invalidateSelf();
        }
    }

    /* JADX INFO: compiled from: VectorDrawableCompat.java */
    private static abstract class f extends e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        protected b.g.e.d.b[] f3643a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        String f3644b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f3645c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f3646d;

        public f() {
            super();
            this.f3643a = null;
            this.f3645c = 0;
        }

        public boolean c() {
            return false;
        }

        public void d(Path path) {
            path.reset();
            b.g.e.d.b[] bVarArr = this.f3643a;
            if (bVarArr != null) {
                b.g.e.d.b.e(bVarArr, path);
            }
        }

        public b.g.e.d.b[] getPathData() {
            return this.f3643a;
        }

        public String getPathName() {
            return this.f3644b;
        }

        public void setPathData(b.g.e.d.b[] bVarArr) {
            if (b.g.e.d.b(this.f3643a, bVarArr)) {
                b.g.e.d.j(this.f3643a, bVarArr);
            } else {
                this.f3643a = b.g.e.d.f(bVarArr);
            }
        }

        public f(f fVar) {
            super();
            this.f3643a = null;
            this.f3645c = 0;
            this.f3644b = fVar.f3644b;
            this.f3646d = fVar.f3646d;
            this.f3643a = b.g.e.d.f(fVar.f3643a);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void inflate(Resources resources, XmlPullParser xmlPullParser, AttributeSet attributeSet, Resources.Theme theme) throws XmlPullParserException, IOException {
        Drawable drawable = this.f3621b;
        if (drawable != null) {
            androidx.core.graphics.drawable.a.g(drawable, resources, xmlPullParser, attributeSet, theme);
            return;
        }
        C0078h c0078h = this.f3623d;
        c0078h.f3657b = new g();
        TypedArray typedArrayS = k.s(resources, theme, attributeSet, b.t.a.a.a.f3595a);
        i(typedArrayS, xmlPullParser, theme);
        typedArrayS.recycle();
        c0078h.f3656a = getChangingConfigurations();
        c0078h.k = true;
        e(resources, xmlPullParser, attributeSet, theme);
        this.f3624e = j(this.f3624e, c0078h.f3658c, c0078h.f3659d);
    }

    h(C0078h c0078h) {
        this.f3627h = true;
        this.j = new float[9];
        this.k = new Matrix();
        this.l = new Rect();
        this.f3623d = c0078h;
        this.f3624e = j(this.f3624e, c0078h.f3658c, c0078h.f3659d);
    }

    /* JADX INFO: compiled from: VectorDrawableCompat.java */
    private static class c extends f {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private int[] f3629e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        androidx.core.content.d.f f3630f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        float f3631g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        androidx.core.content.d.f f3632h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        float f3633i;
        float j;
        float k;
        float l;
        float m;
        Paint.Cap n;
        Paint.Join o;
        float p;

        c() {
            this.f3631g = 0.0f;
            this.f3633i = 1.0f;
            this.j = 1.0f;
            this.k = 0.0f;
            this.l = 1.0f;
            this.m = 0.0f;
            this.n = Paint.Cap.BUTT;
            this.o = Paint.Join.MITER;
            this.p = 4.0f;
        }

        private Paint.Cap e(int i2, Paint.Cap cap) {
            if (i2 == 0) {
                return Paint.Cap.BUTT;
            }
            if (i2 != 1) {
                return i2 != 2 ? cap : Paint.Cap.SQUARE;
            }
            return Paint.Cap.ROUND;
        }

        private Paint.Join f(int i2, Paint.Join join) {
            if (i2 == 0) {
                return Paint.Join.MITER;
            }
            if (i2 != 1) {
                return i2 != 2 ? join : Paint.Join.BEVEL;
            }
            return Paint.Join.ROUND;
        }

        private void h(TypedArray typedArray, XmlPullParser xmlPullParser, Resources.Theme theme) {
            this.f3629e = null;
            if (k.r(xmlPullParser, "pathData")) {
                String string = typedArray.getString(0);
                if (string != null) {
                    this.f3644b = string;
                }
                String string2 = typedArray.getString(2);
                if (string2 != null) {
                    this.f3643a = b.g.e.d.d(string2);
                }
                this.f3632h = k.i(typedArray, xmlPullParser, theme, "fillColor", 1, 0);
                this.j = k.j(typedArray, xmlPullParser, "fillAlpha", 12, this.j);
                this.n = e(k.k(typedArray, xmlPullParser, "strokeLineCap", 8, -1), this.n);
                this.o = f(k.k(typedArray, xmlPullParser, "strokeLineJoin", 9, -1), this.o);
                this.p = k.j(typedArray, xmlPullParser, "strokeMiterLimit", 10, this.p);
                this.f3630f = k.i(typedArray, xmlPullParser, theme, "strokeColor", 3, 0);
                this.f3633i = k.j(typedArray, xmlPullParser, "strokeAlpha", 11, this.f3633i);
                this.f3631g = k.j(typedArray, xmlPullParser, "strokeWidth", 4, this.f3631g);
                this.l = k.j(typedArray, xmlPullParser, "trimPathEnd", 6, this.l);
                this.m = k.j(typedArray, xmlPullParser, "trimPathOffset", 7, this.m);
                this.k = k.j(typedArray, xmlPullParser, "trimPathStart", 5, this.k);
                this.f3645c = k.k(typedArray, xmlPullParser, "fillType", 13, this.f3645c);
            }
        }

        @Override // b.t.a.a.h.e
        public boolean a() {
            return this.f3632h.i() || this.f3630f.i();
        }

        @Override // b.t.a.a.h.e
        public boolean b(int[] iArr) {
            return this.f3630f.j(iArr) | this.f3632h.j(iArr);
        }

        public void g(Resources resources, AttributeSet attributeSet, Resources.Theme theme, XmlPullParser xmlPullParser) {
            TypedArray typedArrayS = k.s(resources, theme, attributeSet, b.t.a.a.a.f3597c);
            h(typedArrayS, xmlPullParser, theme);
            typedArrayS.recycle();
        }

        float getFillAlpha() {
            return this.j;
        }

        int getFillColor() {
            return this.f3632h.e();
        }

        float getStrokeAlpha() {
            return this.f3633i;
        }

        int getStrokeColor() {
            return this.f3630f.e();
        }

        float getStrokeWidth() {
            return this.f3631g;
        }

        float getTrimPathEnd() {
            return this.l;
        }

        float getTrimPathOffset() {
            return this.m;
        }

        float getTrimPathStart() {
            return this.k;
        }

        void setFillAlpha(float f2) {
            this.j = f2;
        }

        void setFillColor(int i2) {
            this.f3632h.k(i2);
        }

        void setStrokeAlpha(float f2) {
            this.f3633i = f2;
        }

        void setStrokeColor(int i2) {
            this.f3630f.k(i2);
        }

        void setStrokeWidth(float f2) {
            this.f3631g = f2;
        }

        void setTrimPathEnd(float f2) {
            this.l = f2;
        }

        void setTrimPathOffset(float f2) {
            this.m = f2;
        }

        void setTrimPathStart(float f2) {
            this.k = f2;
        }

        c(c cVar) {
            super(cVar);
            this.f3631g = 0.0f;
            this.f3633i = 1.0f;
            this.j = 1.0f;
            this.k = 0.0f;
            this.l = 1.0f;
            this.m = 0.0f;
            this.n = Paint.Cap.BUTT;
            this.o = Paint.Join.MITER;
            this.p = 4.0f;
            this.f3629e = cVar.f3629e;
            this.f3630f = cVar.f3630f;
            this.f3631g = cVar.f3631g;
            this.f3633i = cVar.f3633i;
            this.f3632h = cVar.f3632h;
            this.f3645c = cVar.f3645c;
            this.j = cVar.j;
            this.k = cVar.k;
            this.l = cVar.l;
            this.m = cVar.m;
            this.n = cVar.n;
            this.o = cVar.o;
            this.p = cVar.p;
        }
    }

    /* JADX INFO: compiled from: VectorDrawableCompat.java */
    private static class g {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private static final Matrix f3647a = new Matrix();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final Path f3648b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final Path f3649c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final Matrix f3650d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        Paint f3651e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        Paint f3652f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private PathMeasure f3653g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private int f3654h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        final d f3655i;
        float j;
        float k;
        float l;
        float m;
        int n;
        String o;
        Boolean p;
        final b.d.a<String, Object> q;

        public g() {
            this.f3650d = new Matrix();
            this.j = 0.0f;
            this.k = 0.0f;
            this.l = 0.0f;
            this.m = 0.0f;
            this.n = 255;
            this.o = null;
            this.p = null;
            this.q = new b.d.a<>();
            this.f3655i = new d();
            this.f3648b = new Path();
            this.f3649c = new Path();
        }

        private static float a(float f2, float f3, float f4, float f5) {
            return (f2 * f5) - (f3 * f4);
        }

        private void c(d dVar, Matrix matrix, Canvas canvas, int i2, int i3, ColorFilter colorFilter) {
            dVar.f3634a.set(matrix);
            dVar.f3634a.preConcat(dVar.j);
            canvas.save();
            for (int i4 = 0; i4 < dVar.f3635b.size(); i4++) {
                e eVar = dVar.f3635b.get(i4);
                if (eVar instanceof d) {
                    c((d) eVar, dVar.f3634a, canvas, i2, i3, colorFilter);
                } else if (eVar instanceof f) {
                    d(dVar, (f) eVar, canvas, i2, i3, colorFilter);
                }
            }
            canvas.restore();
        }

        private void d(d dVar, f fVar, Canvas canvas, int i2, int i3, ColorFilter colorFilter) {
            float f2 = i2 / this.l;
            float f3 = i3 / this.m;
            float fMin = Math.min(f2, f3);
            Matrix matrix = dVar.f3634a;
            this.f3650d.set(matrix);
            this.f3650d.postScale(f2, f3);
            float fE = e(matrix);
            if (fE == 0.0f) {
                return;
            }
            fVar.d(this.f3648b);
            Path path = this.f3648b;
            this.f3649c.reset();
            if (fVar.c()) {
                this.f3649c.setFillType(fVar.f3645c == 0 ? Path.FillType.WINDING : Path.FillType.EVEN_ODD);
                this.f3649c.addPath(path, this.f3650d);
                canvas.clipPath(this.f3649c);
                return;
            }
            c cVar = (c) fVar;
            float f4 = cVar.k;
            if (f4 != 0.0f || cVar.l != 1.0f) {
                float f5 = cVar.m;
                float f6 = (f4 + f5) % 1.0f;
                float f7 = (cVar.l + f5) % 1.0f;
                if (this.f3653g == null) {
                    this.f3653g = new PathMeasure();
                }
                this.f3653g.setPath(this.f3648b, false);
                float length = this.f3653g.getLength();
                float f8 = f6 * length;
                float f9 = f7 * length;
                path.reset();
                if (f8 > f9) {
                    this.f3653g.getSegment(f8, length, path, true);
                    this.f3653g.getSegment(0.0f, f9, path, true);
                } else {
                    this.f3653g.getSegment(f8, f9, path, true);
                }
                path.rLineTo(0.0f, 0.0f);
            }
            this.f3649c.addPath(path, this.f3650d);
            if (cVar.f3632h.l()) {
                androidx.core.content.d.f fVar2 = cVar.f3632h;
                if (this.f3652f == null) {
                    Paint paint = new Paint(1);
                    this.f3652f = paint;
                    paint.setStyle(Paint.Style.FILL);
                }
                Paint paint2 = this.f3652f;
                if (fVar2.h()) {
                    Shader shaderF = fVar2.f();
                    shaderF.setLocalMatrix(this.f3650d);
                    paint2.setShader(shaderF);
                    paint2.setAlpha(Math.round(cVar.j * 255.0f));
                } else {
                    paint2.setShader(null);
                    paint2.setAlpha(255);
                    paint2.setColor(h.a(fVar2.e(), cVar.j));
                }
                paint2.setColorFilter(colorFilter);
                this.f3649c.setFillType(cVar.f3645c == 0 ? Path.FillType.WINDING : Path.FillType.EVEN_ODD);
                canvas.drawPath(this.f3649c, paint2);
            }
            if (cVar.f3630f.l()) {
                androidx.core.content.d.f fVar3 = cVar.f3630f;
                if (this.f3651e == null) {
                    Paint paint3 = new Paint(1);
                    this.f3651e = paint3;
                    paint3.setStyle(Paint.Style.STROKE);
                }
                Paint paint4 = this.f3651e;
                Paint.Join join = cVar.o;
                if (join != null) {
                    paint4.setStrokeJoin(join);
                }
                Paint.Cap cap = cVar.n;
                if (cap != null) {
                    paint4.setStrokeCap(cap);
                }
                paint4.setStrokeMiter(cVar.p);
                if (fVar3.h()) {
                    Shader shaderF2 = fVar3.f();
                    shaderF2.setLocalMatrix(this.f3650d);
                    paint4.setShader(shaderF2);
                    paint4.setAlpha(Math.round(cVar.f3633i * 255.0f));
                } else {
                    paint4.setShader(null);
                    paint4.setAlpha(255);
                    paint4.setColor(h.a(fVar3.e(), cVar.f3633i));
                }
                paint4.setColorFilter(colorFilter);
                paint4.setStrokeWidth(cVar.f3631g * fMin * fE);
                canvas.drawPath(this.f3649c, paint4);
            }
        }

        private float e(Matrix matrix) {
            float[] fArr = {0.0f, 1.0f, 1.0f, 0.0f};
            matrix.mapVectors(fArr);
            float fHypot = (float) Math.hypot(fArr[0], fArr[1]);
            float fHypot2 = (float) Math.hypot(fArr[2], fArr[3]);
            float fA = a(fArr[0], fArr[1], fArr[2], fArr[3]);
            float fMax = Math.max(fHypot, fHypot2);
            if (fMax > 0.0f) {
                return Math.abs(fA) / fMax;
            }
            return 0.0f;
        }

        public void b(Canvas canvas, int i2, int i3, ColorFilter colorFilter) {
            c(this.f3655i, f3647a, canvas, i2, i3, colorFilter);
        }

        public boolean f() {
            if (this.p == null) {
                this.p = Boolean.valueOf(this.f3655i.a());
            }
            return this.p.booleanValue();
        }

        public boolean g(int[] iArr) {
            return this.f3655i.b(iArr);
        }

        public float getAlpha() {
            return getRootAlpha() / 255.0f;
        }

        public int getRootAlpha() {
            return this.n;
        }

        public void setAlpha(float f2) {
            setRootAlpha((int) (f2 * 255.0f));
        }

        public void setRootAlpha(int i2) {
            this.n = i2;
        }

        public g(g gVar) {
            this.f3650d = new Matrix();
            this.j = 0.0f;
            this.k = 0.0f;
            this.l = 0.0f;
            this.m = 0.0f;
            this.n = 255;
            this.o = null;
            this.p = null;
            b.d.a<String, Object> aVar = new b.d.a<>();
            this.q = aVar;
            this.f3655i = new d(gVar.f3655i, aVar);
            this.f3648b = new Path(gVar.f3648b);
            this.f3649c = new Path(gVar.f3649c);
            this.j = gVar.j;
            this.k = gVar.k;
            this.l = gVar.l;
            this.m = gVar.m;
            this.f3654h = gVar.f3654h;
            this.n = gVar.n;
            this.o = gVar.o;
            String str = gVar.o;
            if (str != null) {
                aVar.put(str, this);
            }
            this.p = gVar.p;
        }
    }

    /* JADX INFO: compiled from: VectorDrawableCompat.java */
    private static class d extends e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final Matrix f3634a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final ArrayList<e> f3635b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        float f3636c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private float f3637d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private float f3638e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private float f3639f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private float f3640g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private float f3641h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private float f3642i;
        final Matrix j;
        int k;
        private int[] l;
        private String m;

        public d(d dVar, b.d.a<String, Object> aVar) {
            f bVar;
            super();
            this.f3634a = new Matrix();
            this.f3635b = new ArrayList<>();
            this.f3636c = 0.0f;
            this.f3637d = 0.0f;
            this.f3638e = 0.0f;
            this.f3639f = 1.0f;
            this.f3640g = 1.0f;
            this.f3641h = 0.0f;
            this.f3642i = 0.0f;
            Matrix matrix = new Matrix();
            this.j = matrix;
            this.m = null;
            this.f3636c = dVar.f3636c;
            this.f3637d = dVar.f3637d;
            this.f3638e = dVar.f3638e;
            this.f3639f = dVar.f3639f;
            this.f3640g = dVar.f3640g;
            this.f3641h = dVar.f3641h;
            this.f3642i = dVar.f3642i;
            this.l = dVar.l;
            String str = dVar.m;
            this.m = str;
            this.k = dVar.k;
            if (str != null) {
                aVar.put(str, this);
            }
            matrix.set(dVar.j);
            ArrayList<e> arrayList = dVar.f3635b;
            for (int i2 = 0; i2 < arrayList.size(); i2++) {
                e eVar = arrayList.get(i2);
                if (eVar instanceof d) {
                    this.f3635b.add(new d((d) eVar, aVar));
                } else {
                    if (eVar instanceof c) {
                        bVar = new c((c) eVar);
                    } else {
                        if (!(eVar instanceof b)) {
                            throw new IllegalStateException("Unknown object in the tree!");
                        }
                        bVar = new b((b) eVar);
                    }
                    this.f3635b.add(bVar);
                    String str2 = bVar.f3644b;
                    if (str2 != null) {
                        aVar.put(str2, bVar);
                    }
                }
            }
        }

        private void d() {
            this.j.reset();
            this.j.postTranslate(-this.f3637d, -this.f3638e);
            this.j.postScale(this.f3639f, this.f3640g);
            this.j.postRotate(this.f3636c, 0.0f, 0.0f);
            this.j.postTranslate(this.f3641h + this.f3637d, this.f3642i + this.f3638e);
        }

        private void e(TypedArray typedArray, XmlPullParser xmlPullParser) {
            this.l = null;
            this.f3636c = k.j(typedArray, xmlPullParser, "rotation", 5, this.f3636c);
            this.f3637d = typedArray.getFloat(1, this.f3637d);
            this.f3638e = typedArray.getFloat(2, this.f3638e);
            this.f3639f = k.j(typedArray, xmlPullParser, "scaleX", 3, this.f3639f);
            this.f3640g = k.j(typedArray, xmlPullParser, "scaleY", 4, this.f3640g);
            this.f3641h = k.j(typedArray, xmlPullParser, "translateX", 6, this.f3641h);
            this.f3642i = k.j(typedArray, xmlPullParser, "translateY", 7, this.f3642i);
            String string = typedArray.getString(0);
            if (string != null) {
                this.m = string;
            }
            d();
        }

        @Override // b.t.a.a.h.e
        public boolean a() {
            for (int i2 = 0; i2 < this.f3635b.size(); i2++) {
                if (this.f3635b.get(i2).a()) {
                    return true;
                }
            }
            return false;
        }

        @Override // b.t.a.a.h.e
        public boolean b(int[] iArr) {
            boolean zB = false;
            for (int i2 = 0; i2 < this.f3635b.size(); i2++) {
                zB |= this.f3635b.get(i2).b(iArr);
            }
            return zB;
        }

        public void c(Resources resources, AttributeSet attributeSet, Resources.Theme theme, XmlPullParser xmlPullParser) {
            TypedArray typedArrayS = k.s(resources, theme, attributeSet, b.t.a.a.a.f3596b);
            e(typedArrayS, xmlPullParser);
            typedArrayS.recycle();
        }

        public String getGroupName() {
            return this.m;
        }

        public Matrix getLocalMatrix() {
            return this.j;
        }

        public float getPivotX() {
            return this.f3637d;
        }

        public float getPivotY() {
            return this.f3638e;
        }

        public float getRotation() {
            return this.f3636c;
        }

        public float getScaleX() {
            return this.f3639f;
        }

        public float getScaleY() {
            return this.f3640g;
        }

        public float getTranslateX() {
            return this.f3641h;
        }

        public float getTranslateY() {
            return this.f3642i;
        }

        public void setPivotX(float f2) {
            if (f2 != this.f3637d) {
                this.f3637d = f2;
                d();
            }
        }

        public void setPivotY(float f2) {
            if (f2 != this.f3638e) {
                this.f3638e = f2;
                d();
            }
        }

        public void setRotation(float f2) {
            if (f2 != this.f3636c) {
                this.f3636c = f2;
                d();
            }
        }

        public void setScaleX(float f2) {
            if (f2 != this.f3639f) {
                this.f3639f = f2;
                d();
            }
        }

        public void setScaleY(float f2) {
            if (f2 != this.f3640g) {
                this.f3640g = f2;
                d();
            }
        }

        public void setTranslateX(float f2) {
            if (f2 != this.f3641h) {
                this.f3641h = f2;
                d();
            }
        }

        public void setTranslateY(float f2) {
            if (f2 != this.f3642i) {
                this.f3642i = f2;
                d();
            }
        }

        public d() {
            super();
            this.f3634a = new Matrix();
            this.f3635b = new ArrayList<>();
            this.f3636c = 0.0f;
            this.f3637d = 0.0f;
            this.f3638e = 0.0f;
            this.f3639f = 1.0f;
            this.f3640g = 1.0f;
            this.f3641h = 0.0f;
            this.f3642i = 0.0f;
            this.j = new Matrix();
            this.m = null;
        }
    }
}
