package c.b.a.b.c0;

import android.graphics.Matrix;
import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.RectF;
import android.os.Build;

/* JADX INFO: compiled from: ShapeAppearancePathProvider.java */
/* JADX INFO: loaded from: classes.dex */
public class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final m[] f3988a = new m[4];

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Matrix[] f3989b = new Matrix[4];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Matrix[] f3990c = new Matrix[4];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final PointF f3991d = new PointF();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Path f3992e = new Path();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final Path f3993f = new Path();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final m f3994g = new m();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final float[] f3995h = new float[2];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final float[] f3996i = new float[2];
    private final Path j = new Path();
    private final Path k = new Path();
    private boolean l = true;

    /* JADX INFO: compiled from: ShapeAppearancePathProvider.java */
    private static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final l f3997a = new l();
    }

    /* JADX INFO: compiled from: ShapeAppearancePathProvider.java */
    public interface b {
        void a(m mVar, Matrix matrix, int i2);

        void b(m mVar, Matrix matrix, int i2);
    }

    /* JADX INFO: compiled from: ShapeAppearancePathProvider.java */
    static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final k f3998a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Path f3999b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final RectF f4000c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final b f4001d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final float f4002e;

        c(k kVar, float f2, RectF rectF, b bVar, Path path) {
            this.f4001d = bVar;
            this.f3998a = kVar;
            this.f4002e = f2;
            this.f4000c = rectF;
            this.f3999b = path;
        }
    }

    public l() {
        for (int i2 = 0; i2 < 4; i2++) {
            this.f3988a[i2] = new m();
            this.f3989b[i2] = new Matrix();
            this.f3990c[i2] = new Matrix();
        }
    }

    private float a(int i2) {
        return (i2 + 1) * 90;
    }

    private void b(c cVar, int i2) {
        this.f3995h[0] = this.f3988a[i2].k();
        this.f3995h[1] = this.f3988a[i2].l();
        this.f3989b[i2].mapPoints(this.f3995h);
        if (i2 == 0) {
            Path path = cVar.f3999b;
            float[] fArr = this.f3995h;
            path.moveTo(fArr[0], fArr[1]);
        } else {
            Path path2 = cVar.f3999b;
            float[] fArr2 = this.f3995h;
            path2.lineTo(fArr2[0], fArr2[1]);
        }
        this.f3988a[i2].d(this.f3989b[i2], cVar.f3999b);
        b bVar = cVar.f4001d;
        if (bVar != null) {
            bVar.b(this.f3988a[i2], this.f3989b[i2], i2);
        }
    }

    private void c(c cVar, int i2) {
        int i3 = (i2 + 1) % 4;
        this.f3995h[0] = this.f3988a[i2].i();
        this.f3995h[1] = this.f3988a[i2].j();
        this.f3989b[i2].mapPoints(this.f3995h);
        this.f3996i[0] = this.f3988a[i3].k();
        this.f3996i[1] = this.f3988a[i3].l();
        this.f3989b[i3].mapPoints(this.f3996i);
        float[] fArr = this.f3995h;
        float f2 = fArr[0];
        float[] fArr2 = this.f3996i;
        float fMax = Math.max(((float) Math.hypot(f2 - fArr2[0], fArr[1] - fArr2[1])) - 0.001f, 0.0f);
        float fI = i(cVar.f4000c, i2);
        this.f3994g.n(0.0f, 0.0f);
        f fVarJ = j(i2, cVar.f3998a);
        fVarJ.b(fMax, fI, cVar.f4002e, this.f3994g);
        this.j.reset();
        this.f3994g.d(this.f3990c[i2], this.j);
        if (this.l && Build.VERSION.SDK_INT >= 19 && (fVarJ.a() || l(this.j, i2) || l(this.j, i3))) {
            Path path = this.j;
            path.op(path, this.f3993f, Path.Op.DIFFERENCE);
            this.f3995h[0] = this.f3994g.k();
            this.f3995h[1] = this.f3994g.l();
            this.f3990c[i2].mapPoints(this.f3995h);
            Path path2 = this.f3992e;
            float[] fArr3 = this.f3995h;
            path2.moveTo(fArr3[0], fArr3[1]);
            this.f3994g.d(this.f3990c[i2], this.f3992e);
        } else {
            this.f3994g.d(this.f3990c[i2], cVar.f3999b);
        }
        b bVar = cVar.f4001d;
        if (bVar != null) {
            bVar.a(this.f3994g, this.f3990c[i2], i2);
        }
    }

    private void f(int i2, RectF rectF, PointF pointF) {
        if (i2 == 1) {
            pointF.set(rectF.right, rectF.bottom);
            return;
        }
        if (i2 == 2) {
            pointF.set(rectF.left, rectF.bottom);
        } else if (i2 != 3) {
            pointF.set(rectF.right, rectF.top);
        } else {
            pointF.set(rectF.left, rectF.top);
        }
    }

    private c.b.a.b.c0.c g(int i2, k kVar) {
        if (i2 == 1) {
            return kVar.l();
        }
        if (i2 != 2) {
            return i2 != 3 ? kVar.t() : kVar.r();
        }
        return kVar.j();
    }

    private d h(int i2, k kVar) {
        if (i2 == 1) {
            return kVar.k();
        }
        if (i2 != 2) {
            return i2 != 3 ? kVar.s() : kVar.q();
        }
        return kVar.i();
    }

    private float i(RectF rectF, int i2) {
        float[] fArr = this.f3995h;
        m[] mVarArr = this.f3988a;
        fArr[0] = mVarArr[i2].f4005c;
        fArr[1] = mVarArr[i2].f4006d;
        this.f3989b[i2].mapPoints(fArr);
        return (i2 == 1 || i2 == 3) ? Math.abs(rectF.centerX() - this.f3995h[0]) : Math.abs(rectF.centerY() - this.f3995h[1]);
    }

    private f j(int i2, k kVar) {
        if (i2 == 1) {
            return kVar.h();
        }
        if (i2 != 2) {
            return i2 != 3 ? kVar.o() : kVar.p();
        }
        return kVar.n();
    }

    public static l k() {
        return a.f3997a;
    }

    private boolean l(Path path, int i2) {
        this.k.reset();
        this.f3988a[i2].d(this.f3989b[i2], this.k);
        RectF rectF = new RectF();
        path.computeBounds(rectF, true);
        this.k.computeBounds(rectF, true);
        path.op(this.k, Path.Op.INTERSECT);
        path.computeBounds(rectF, true);
        if (rectF.isEmpty()) {
            return rectF.width() > 1.0f && rectF.height() > 1.0f;
        }
        return true;
    }

    private void m(c cVar, int i2) {
        h(i2, cVar.f3998a).b(this.f3988a[i2], 90.0f, cVar.f4002e, cVar.f4000c, g(i2, cVar.f3998a));
        float fA = a(i2);
        this.f3989b[i2].reset();
        f(i2, cVar.f4000c, this.f3991d);
        Matrix matrix = this.f3989b[i2];
        PointF pointF = this.f3991d;
        matrix.setTranslate(pointF.x, pointF.y);
        this.f3989b[i2].preRotate(fA);
    }

    private void n(int i2) {
        this.f3995h[0] = this.f3988a[i2].i();
        this.f3995h[1] = this.f3988a[i2].j();
        this.f3989b[i2].mapPoints(this.f3995h);
        float fA = a(i2);
        this.f3990c[i2].reset();
        Matrix matrix = this.f3990c[i2];
        float[] fArr = this.f3995h;
        matrix.setTranslate(fArr[0], fArr[1]);
        this.f3990c[i2].preRotate(fA);
    }

    public void d(k kVar, float f2, RectF rectF, Path path) {
        e(kVar, f2, rectF, null, path);
    }

    public void e(k kVar, float f2, RectF rectF, b bVar, Path path) {
        path.rewind();
        this.f3992e.rewind();
        this.f3993f.rewind();
        this.f3993f.addRect(rectF, Path.Direction.CW);
        c cVar = new c(kVar, f2, rectF, bVar, path);
        for (int i2 = 0; i2 < 4; i2++) {
            m(cVar, i2);
            n(i2);
        }
        for (int i3 = 0; i3 < 4; i3++) {
            b(cVar, i3);
            c(cVar, i3);
        }
        path.close();
        this.f3992e.close();
        if (Build.VERSION.SDK_INT < 19 || this.f3992e.isEmpty()) {
            return;
        }
        path.op(this.f3992e, Path.Op.UNION);
    }
}
