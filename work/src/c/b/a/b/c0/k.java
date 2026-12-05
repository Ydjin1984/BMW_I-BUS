package c.b.a.b.c0;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;

/* JADX INFO: compiled from: ShapeAppearanceModel.java */
/* JADX INFO: loaded from: classes.dex */
public class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final c.b.a.b.c0.c f3970a = new i(0.5f);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    d f3971b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    d f3972c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    d f3973d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    d f3974e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    c.b.a.b.c0.c f3975f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    c.b.a.b.c0.c f3976g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    c.b.a.b.c0.c f3977h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    c.b.a.b.c0.c f3978i;
    f j;
    f k;
    f l;
    f m;

    /* JADX INFO: compiled from: ShapeAppearanceModel.java */
    public interface c {
        c.b.a.b.c0.c a(c.b.a.b.c0.c cVar);
    }

    public static b a() {
        return new b();
    }

    public static b b(Context context, int i2, int i3) {
        return c(context, i2, i3, 0);
    }

    private static b c(Context context, int i2, int i3, int i4) {
        return d(context, i2, i3, new c.b.a.b.c0.a(i4));
    }

    private static b d(Context context, int i2, int i3, c.b.a.b.c0.c cVar) {
        if (i3 != 0) {
            ContextThemeWrapper contextThemeWrapper = new ContextThemeWrapper(context, i2);
            i2 = i3;
            context = contextThemeWrapper;
        }
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(i2, c.b.a.b.l.H4);
        try {
            int i4 = typedArrayObtainStyledAttributes.getInt(c.b.a.b.l.I4, 0);
            int i5 = typedArrayObtainStyledAttributes.getInt(c.b.a.b.l.L4, i4);
            int i6 = typedArrayObtainStyledAttributes.getInt(c.b.a.b.l.M4, i4);
            int i7 = typedArrayObtainStyledAttributes.getInt(c.b.a.b.l.K4, i4);
            int i8 = typedArrayObtainStyledAttributes.getInt(c.b.a.b.l.J4, i4);
            c.b.a.b.c0.c cVarM = m(typedArrayObtainStyledAttributes, c.b.a.b.l.N4, cVar);
            c.b.a.b.c0.c cVarM2 = m(typedArrayObtainStyledAttributes, c.b.a.b.l.Q4, cVarM);
            c.b.a.b.c0.c cVarM3 = m(typedArrayObtainStyledAttributes, c.b.a.b.l.R4, cVarM);
            c.b.a.b.c0.c cVarM4 = m(typedArrayObtainStyledAttributes, c.b.a.b.l.P4, cVarM);
            return new b().y(i5, cVarM2).C(i6, cVarM3).u(i7, cVarM4).q(i8, m(typedArrayObtainStyledAttributes, c.b.a.b.l.O4, cVarM));
        } finally {
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    public static b e(Context context, AttributeSet attributeSet, int i2, int i3) {
        return f(context, attributeSet, i2, i3, 0);
    }

    public static b f(Context context, AttributeSet attributeSet, int i2, int i3, int i4) {
        return g(context, attributeSet, i2, i3, new c.b.a.b.c0.a(i4));
    }

    public static b g(Context context, AttributeSet attributeSet, int i2, int i3, c.b.a.b.c0.c cVar) {
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, c.b.a.b.l.v3, i2, i3);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(c.b.a.b.l.w3, 0);
        int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(c.b.a.b.l.x3, 0);
        typedArrayObtainStyledAttributes.recycle();
        return d(context, resourceId, resourceId2, cVar);
    }

    private static c.b.a.b.c0.c m(TypedArray typedArray, int i2, c.b.a.b.c0.c cVar) {
        TypedValue typedValuePeekValue = typedArray.peekValue(i2);
        if (typedValuePeekValue == null) {
            return cVar;
        }
        int i3 = typedValuePeekValue.type;
        if (i3 == 5) {
            return new c.b.a.b.c0.a(TypedValue.complexToDimensionPixelSize(typedValuePeekValue.data, typedArray.getResources().getDisplayMetrics()));
        }
        return i3 == 6 ? new i(typedValuePeekValue.getFraction(1.0f, 1.0f)) : cVar;
    }

    public f h() {
        return this.l;
    }

    public d i() {
        return this.f3974e;
    }

    public c.b.a.b.c0.c j() {
        return this.f3978i;
    }

    public d k() {
        return this.f3973d;
    }

    public c.b.a.b.c0.c l() {
        return this.f3977h;
    }

    public f n() {
        return this.m;
    }

    public f o() {
        return this.k;
    }

    public f p() {
        return this.j;
    }

    public d q() {
        return this.f3971b;
    }

    public c.b.a.b.c0.c r() {
        return this.f3975f;
    }

    public d s() {
        return this.f3972c;
    }

    public c.b.a.b.c0.c t() {
        return this.f3976g;
    }

    public boolean u(RectF rectF) {
        boolean z = this.m.getClass().equals(f.class) && this.k.getClass().equals(f.class) && this.j.getClass().equals(f.class) && this.l.getClass().equals(f.class);
        float fA = this.f3975f.a(rectF);
        return z && ((this.f3976g.a(rectF) > fA ? 1 : (this.f3976g.a(rectF) == fA ? 0 : -1)) == 0 && (this.f3978i.a(rectF) > fA ? 1 : (this.f3978i.a(rectF) == fA ? 0 : -1)) == 0 && (this.f3977h.a(rectF) > fA ? 1 : (this.f3977h.a(rectF) == fA ? 0 : -1)) == 0) && ((this.f3972c instanceof j) && (this.f3971b instanceof j) && (this.f3973d instanceof j) && (this.f3974e instanceof j));
    }

    public b v() {
        return new b(this);
    }

    public k w(float f2) {
        return v().o(f2).m();
    }

    public k x(c.b.a.b.c0.c cVar) {
        return v().p(cVar).m();
    }

    public k y(c cVar) {
        return v().B(cVar.a(r())).F(cVar.a(t())).t(cVar.a(j())).x(cVar.a(l())).m();
    }

    private k(b bVar) {
        this.f3971b = bVar.f3979a;
        this.f3972c = bVar.f3980b;
        this.f3973d = bVar.f3981c;
        this.f3974e = bVar.f3982d;
        this.f3975f = bVar.f3983e;
        this.f3976g = bVar.f3984f;
        this.f3977h = bVar.f3985g;
        this.f3978i = bVar.f3986h;
        this.j = bVar.f3987i;
        this.k = bVar.j;
        this.l = bVar.k;
        this.m = bVar.l;
    }

    /* JADX INFO: compiled from: ShapeAppearanceModel.java */
    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private d f3979a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private d f3980b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private d f3981c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private d f3982d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private c.b.a.b.c0.c f3983e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private c.b.a.b.c0.c f3984f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private c.b.a.b.c0.c f3985g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private c.b.a.b.c0.c f3986h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private f f3987i;
        private f j;
        private f k;
        private f l;

        public b() {
            this.f3979a = h.b();
            this.f3980b = h.b();
            this.f3981c = h.b();
            this.f3982d = h.b();
            this.f3983e = new c.b.a.b.c0.a(0.0f);
            this.f3984f = new c.b.a.b.c0.a(0.0f);
            this.f3985g = new c.b.a.b.c0.a(0.0f);
            this.f3986h = new c.b.a.b.c0.a(0.0f);
            this.f3987i = h.c();
            this.j = h.c();
            this.k = h.c();
            this.l = h.c();
        }

        private static float n(d dVar) {
            if (dVar instanceof j) {
                return ((j) dVar).f3969a;
            }
            if (dVar instanceof e) {
                return ((e) dVar).f3947a;
            }
            return -1.0f;
        }

        public b A(float f2) {
            this.f3983e = new c.b.a.b.c0.a(f2);
            return this;
        }

        public b B(c.b.a.b.c0.c cVar) {
            this.f3983e = cVar;
            return this;
        }

        public b C(int i2, c.b.a.b.c0.c cVar) {
            return D(h.a(i2)).F(cVar);
        }

        public b D(d dVar) {
            this.f3980b = dVar;
            float fN = n(dVar);
            if (fN != -1.0f) {
                E(fN);
            }
            return this;
        }

        public b E(float f2) {
            this.f3984f = new c.b.a.b.c0.a(f2);
            return this;
        }

        public b F(c.b.a.b.c0.c cVar) {
            this.f3984f = cVar;
            return this;
        }

        public k m() {
            return new k(this);
        }

        public b o(float f2) {
            return A(f2).E(f2).w(f2).s(f2);
        }

        public b p(c.b.a.b.c0.c cVar) {
            return B(cVar).F(cVar).x(cVar).t(cVar);
        }

        public b q(int i2, c.b.a.b.c0.c cVar) {
            return r(h.a(i2)).t(cVar);
        }

        public b r(d dVar) {
            this.f3982d = dVar;
            float fN = n(dVar);
            if (fN != -1.0f) {
                s(fN);
            }
            return this;
        }

        public b s(float f2) {
            this.f3986h = new c.b.a.b.c0.a(f2);
            return this;
        }

        public b t(c.b.a.b.c0.c cVar) {
            this.f3986h = cVar;
            return this;
        }

        public b u(int i2, c.b.a.b.c0.c cVar) {
            return v(h.a(i2)).x(cVar);
        }

        public b v(d dVar) {
            this.f3981c = dVar;
            float fN = n(dVar);
            if (fN != -1.0f) {
                w(fN);
            }
            return this;
        }

        public b w(float f2) {
            this.f3985g = new c.b.a.b.c0.a(f2);
            return this;
        }

        public b x(c.b.a.b.c0.c cVar) {
            this.f3985g = cVar;
            return this;
        }

        public b y(int i2, c.b.a.b.c0.c cVar) {
            return z(h.a(i2)).B(cVar);
        }

        public b z(d dVar) {
            this.f3979a = dVar;
            float fN = n(dVar);
            if (fN != -1.0f) {
                A(fN);
            }
            return this;
        }

        public b(k kVar) {
            this.f3979a = h.b();
            this.f3980b = h.b();
            this.f3981c = h.b();
            this.f3982d = h.b();
            this.f3983e = new c.b.a.b.c0.a(0.0f);
            this.f3984f = new c.b.a.b.c0.a(0.0f);
            this.f3985g = new c.b.a.b.c0.a(0.0f);
            this.f3986h = new c.b.a.b.c0.a(0.0f);
            this.f3987i = h.c();
            this.j = h.c();
            this.k = h.c();
            this.l = h.c();
            this.f3979a = kVar.f3971b;
            this.f3980b = kVar.f3972c;
            this.f3981c = kVar.f3973d;
            this.f3982d = kVar.f3974e;
            this.f3983e = kVar.f3975f;
            this.f3984f = kVar.f3976g;
            this.f3985g = kVar.f3977h;
            this.f3986h = kVar.f3978i;
            this.f3987i = kVar.j;
            this.j = kVar.k;
            this.k = kVar.l;
            this.l = kVar.m;
        }
    }

    public k() {
        this.f3971b = h.b();
        this.f3972c = h.b();
        this.f3973d = h.b();
        this.f3974e = h.b();
        this.f3975f = new c.b.a.b.c0.a(0.0f);
        this.f3976g = new c.b.a.b.c0.a(0.0f);
        this.f3977h = new c.b.a.b.c0.a(0.0f);
        this.f3978i = new c.b.a.b.c0.a(0.0f);
        this.j = h.c();
        this.k = h.c();
        this.l = h.c();
        this.m = h.c();
    }
}
