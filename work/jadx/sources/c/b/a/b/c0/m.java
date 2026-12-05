package c.b.a.b.c0;

import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Path;
import android.graphics.RectF;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: ShapePath.java */
/* JADX INFO: loaded from: classes.dex */
public class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    @Deprecated
    public float f4003a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @Deprecated
    public float f4004b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    @Deprecated
    public float f4005c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    @Deprecated
    public float f4006d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    @Deprecated
    public float f4007e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    @Deprecated
    public float f4008f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final List<f> f4009g = new ArrayList();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final List<g> f4010h = new ArrayList();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f4011i;

    /* JADX INFO: compiled from: ShapePath.java */
    class a extends g {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ List f4012b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Matrix f4013c;

        a(List list, Matrix matrix) {
            this.f4012b = list;
            this.f4013c = matrix;
        }

        @Override // c.b.a.b.c0.m.g
        public void a(Matrix matrix, c.b.a.b.b0.a aVar, int i2, Canvas canvas) {
            Iterator it = this.f4012b.iterator();
            while (it.hasNext()) {
                ((g) it.next()).a(this.f4013c, aVar, i2, canvas);
            }
        }
    }

    /* JADX INFO: compiled from: ShapePath.java */
    static class b extends g {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final d f4015b;

        public b(d dVar) {
            this.f4015b = dVar;
        }

        @Override // c.b.a.b.c0.m.g
        public void a(Matrix matrix, c.b.a.b.b0.a aVar, int i2, Canvas canvas) {
            aVar.a(canvas, matrix, new RectF(this.f4015b.k(), this.f4015b.o(), this.f4015b.l(), this.f4015b.j()), i2, this.f4015b.m(), this.f4015b.n());
        }
    }

    /* JADX INFO: compiled from: ShapePath.java */
    static class c extends g {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final e f4016b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final float f4017c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final float f4018d;

        public c(e eVar, float f2, float f3) {
            this.f4016b = eVar;
            this.f4017c = f2;
            this.f4018d = f3;
        }

        @Override // c.b.a.b.c0.m.g
        public void a(Matrix matrix, c.b.a.b.b0.a aVar, int i2, Canvas canvas) {
            RectF rectF = new RectF(0.0f, 0.0f, (float) Math.hypot(this.f4016b.f4027c - this.f4018d, this.f4016b.f4026b - this.f4017c), 0.0f);
            Matrix matrix2 = new Matrix(matrix);
            matrix2.preTranslate(this.f4017c, this.f4018d);
            matrix2.preRotate(c());
            aVar.b(canvas, matrix2, rectF, i2);
        }

        float c() {
            return (float) Math.toDegrees(Math.atan((this.f4016b.f4027c - this.f4018d) / (this.f4016b.f4026b - this.f4017c)));
        }
    }

    /* JADX INFO: compiled from: ShapePath.java */
    public static class d extends f {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private static final RectF f4019b = new RectF();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        @Deprecated
        public float f4020c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        @Deprecated
        public float f4021d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        @Deprecated
        public float f4022e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        @Deprecated
        public float f4023f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        @Deprecated
        public float f4024g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        @Deprecated
        public float f4025h;

        public d(float f2, float f3, float f4, float f5) {
            q(f2);
            u(f3);
            r(f4);
            p(f5);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public float j() {
            return this.f4023f;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public float k() {
            return this.f4020c;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public float l() {
            return this.f4022e;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public float m() {
            return this.f4024g;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public float n() {
            return this.f4025h;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public float o() {
            return this.f4021d;
        }

        private void p(float f2) {
            this.f4023f = f2;
        }

        private void q(float f2) {
            this.f4020c = f2;
        }

        private void r(float f2) {
            this.f4022e = f2;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void s(float f2) {
            this.f4024g = f2;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void t(float f2) {
            this.f4025h = f2;
        }

        private void u(float f2) {
            this.f4021d = f2;
        }

        @Override // c.b.a.b.c0.m.f
        public void a(Matrix matrix, Path path) {
            Matrix matrix2 = this.f4028a;
            matrix.invert(matrix2);
            path.transform(matrix2);
            RectF rectF = f4019b;
            rectF.set(k(), o(), l(), j());
            path.arcTo(rectF, m(), n(), false);
            path.transform(matrix);
        }
    }

    /* JADX INFO: compiled from: ShapePath.java */
    public static class e extends f {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private float f4026b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private float f4027c;

        @Override // c.b.a.b.c0.m.f
        public void a(Matrix matrix, Path path) {
            Matrix matrix2 = this.f4028a;
            matrix.invert(matrix2);
            path.transform(matrix2);
            path.lineTo(this.f4026b, this.f4027c);
            path.transform(matrix);
        }
    }

    /* JADX INFO: compiled from: ShapePath.java */
    public static abstract class f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        protected final Matrix f4028a = new Matrix();

        public abstract void a(Matrix matrix, Path path);
    }

    /* JADX INFO: compiled from: ShapePath.java */
    static abstract class g {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final Matrix f4029a = new Matrix();

        g() {
        }

        public abstract void a(Matrix matrix, c.b.a.b.b0.a aVar, int i2, Canvas canvas);

        public final void b(c.b.a.b.b0.a aVar, int i2, Canvas canvas) {
            a(f4029a, aVar, i2, canvas);
        }
    }

    public m() {
        n(0.0f, 0.0f);
    }

    private void b(float f2) {
        if (g() == f2) {
            return;
        }
        float fG = ((f2 - g()) + 360.0f) % 360.0f;
        if (fG > 180.0f) {
            return;
        }
        d dVar = new d(i(), j(), i(), j());
        dVar.s(g());
        dVar.t(fG);
        this.f4010h.add(new b(dVar));
        p(f2);
    }

    private void c(g gVar, float f2, float f3) {
        b(f2);
        this.f4010h.add(gVar);
        p(f3);
    }

    private float g() {
        return this.f4007e;
    }

    private float h() {
        return this.f4008f;
    }

    private void p(float f2) {
        this.f4007e = f2;
    }

    private void q(float f2) {
        this.f4008f = f2;
    }

    private void r(float f2) {
        this.f4005c = f2;
    }

    private void s(float f2) {
        this.f4006d = f2;
    }

    private void t(float f2) {
        this.f4003a = f2;
    }

    private void u(float f2) {
        this.f4004b = f2;
    }

    public void a(float f2, float f3, float f4, float f5, float f6, float f7) {
        d dVar = new d(f2, f3, f4, f5);
        dVar.s(f6);
        dVar.t(f7);
        this.f4009g.add(dVar);
        b bVar = new b(dVar);
        float f8 = f6 + f7;
        boolean z = f7 < 0.0f;
        if (z) {
            f6 = (f6 + 180.0f) % 360.0f;
        }
        c(bVar, f6, z ? (180.0f + f8) % 360.0f : f8);
        double d2 = f8;
        r(((f2 + f4) * 0.5f) + (((f4 - f2) / 2.0f) * ((float) Math.cos(Math.toRadians(d2)))));
        s(((f3 + f5) * 0.5f) + (((f5 - f3) / 2.0f) * ((float) Math.sin(Math.toRadians(d2)))));
    }

    public void d(Matrix matrix, Path path) {
        int size = this.f4009g.size();
        for (int i2 = 0; i2 < size; i2++) {
            this.f4009g.get(i2).a(matrix, path);
        }
    }

    boolean e() {
        return this.f4011i;
    }

    g f(Matrix matrix) {
        b(h());
        return new a(new ArrayList(this.f4010h), new Matrix(matrix));
    }

    float i() {
        return this.f4005c;
    }

    float j() {
        return this.f4006d;
    }

    float k() {
        return this.f4003a;
    }

    float l() {
        return this.f4004b;
    }

    public void m(float f2, float f3) {
        e eVar = new e();
        eVar.f4026b = f2;
        eVar.f4027c = f3;
        this.f4009g.add(eVar);
        c cVar = new c(eVar, i(), j());
        c(cVar, cVar.c() + 270.0f, cVar.c() + 270.0f);
        r(f2);
        s(f3);
    }

    public void n(float f2, float f3) {
        o(f2, f3, 270.0f, 0.0f);
    }

    public void o(float f2, float f3, float f4, float f5) {
        t(f2);
        u(f3);
        r(f2);
        s(f3);
        p(f4);
        q((f4 + f5) % 360.0f);
        this.f4009g.clear();
        this.f4010h.clear();
        this.f4011i = false;
    }
}
