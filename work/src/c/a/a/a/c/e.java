package c.a.a.a.c;

import android.graphics.DashPathEffect;
import android.graphics.Paint;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: Legend.java */
/* JADX INFO: loaded from: classes.dex */
public class e extends c.a.a.a.c.b {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private c.a.a.a.c.f[] f3700h;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private c.a.a.a.c.f[] f3699g = new c.a.a.a.c.f[0];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f3701i = false;
    private d j = d.LEFT;
    private f k = f.BOTTOM;
    private EnumC0080e l = EnumC0080e.HORIZONTAL;
    private boolean m = false;
    private b n = b.LEFT_TO_RIGHT;
    private c o = c.SQUARE;
    private float p = 8.0f;
    private float q = 3.0f;
    private DashPathEffect r = null;
    private float s = 6.0f;
    private float t = 0.0f;
    private float u = 5.0f;
    private float v = 3.0f;
    private float w = 0.95f;
    public float x = 0.0f;
    public float y = 0.0f;
    public float z = 0.0f;
    public float A = 0.0f;
    private boolean B = false;
    private List<c.a.a.a.l.a> C = new ArrayList(16);
    private List<Boolean> D = new ArrayList(16);
    private List<c.a.a.a.l.a> E = new ArrayList(16);

    /* JADX INFO: compiled from: Legend.java */
    static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f3702a;

        static {
            int[] iArr = new int[EnumC0080e.values().length];
            f3702a = iArr;
            try {
                iArr[EnumC0080e.VERTICAL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f3702a[EnumC0080e.HORIZONTAL.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    /* JADX INFO: compiled from: Legend.java */
    public enum b {
        LEFT_TO_RIGHT,
        RIGHT_TO_LEFT
    }

    /* JADX INFO: compiled from: Legend.java */
    public enum c {
        NONE,
        EMPTY,
        DEFAULT,
        SQUARE,
        CIRCLE,
        LINE
    }

    /* JADX INFO: compiled from: Legend.java */
    public enum d {
        LEFT,
        CENTER,
        RIGHT
    }

    /* JADX INFO: renamed from: c.a.a.a.c.e$e, reason: collision with other inner class name */
    /* JADX INFO: compiled from: Legend.java */
    public enum EnumC0080e {
        HORIZONTAL,
        VERTICAL
    }

    /* JADX INFO: compiled from: Legend.java */
    public enum f {
        TOP,
        CENTER,
        BOTTOM
    }

    public e() {
        this.f3694e = c.a.a.a.l.h.e(10.0f);
        this.f3691b = c.a.a.a.l.h.e(5.0f);
        this.f3692c = c.a.a.a.l.h.e(3.0f);
    }

    public f A() {
        return this.k;
    }

    public float B() {
        return this.s;
    }

    public float C() {
        return this.t;
    }

    public boolean D() {
        return this.m;
    }

    public boolean E() {
        return this.f3701i;
    }

    public void F(List<c.a.a.a.c.f> list) {
        this.f3699g = (c.a.a.a.c.f[]) list.toArray(new c.a.a.a.c.f[list.size()]);
    }

    public void i(Paint paint, c.a.a.a.l.i iVar) {
        float f2;
        float f3;
        float f4;
        float fE = c.a.a.a.l.h.e(this.p);
        float fE2 = c.a.a.a.l.h.e(this.v);
        float fE3 = c.a.a.a.l.h.e(this.u);
        float fE4 = c.a.a.a.l.h.e(this.s);
        float fE5 = c.a.a.a.l.h.e(this.t);
        boolean z = this.B;
        c.a.a.a.c.f[] fVarArr = this.f3699g;
        int length = fVarArr.length;
        this.A = x(paint);
        this.z = w(paint);
        int i2 = a.f3702a[this.l.ordinal()];
        if (i2 == 1) {
            float fK = c.a.a.a.l.h.k(paint);
            float fMax = 0.0f;
            float f5 = 0.0f;
            float fD = 0.0f;
            boolean z2 = false;
            for (int i3 = 0; i3 < length; i3++) {
                c.a.a.a.c.f fVar = fVarArr[i3];
                boolean z3 = fVar.f3725b != c.NONE;
                float fE6 = Float.isNaN(fVar.f3726c) ? fE : c.a.a.a.l.h.e(fVar.f3726c);
                String str = fVar.f3724a;
                if (!z2) {
                    fD = 0.0f;
                }
                if (z3) {
                    if (z2) {
                        fD += fE2;
                    }
                    fD += fE6;
                }
                if (str != null) {
                    if (z3 && !z2) {
                        fD += fE3;
                    } else if (z2) {
                        fMax = Math.max(fMax, fD);
                        f5 += fK + fE5;
                        fD = 0.0f;
                        z2 = false;
                    }
                    fD += c.a.a.a.l.h.d(paint, str);
                    if (i3 < length - 1) {
                        f5 += fK + fE5;
                    }
                } else {
                    fD += fE6;
                    if (i3 < length - 1) {
                        fD += fE2;
                    }
                    z2 = true;
                }
                fMax = Math.max(fMax, fD);
            }
            this.x = fMax;
            this.y = f5;
        } else if (i2 == 2) {
            float fK2 = c.a.a.a.l.h.k(paint);
            float fM = c.a.a.a.l.h.m(paint) + fE5;
            float fK3 = iVar.k() * this.w;
            this.D.clear();
            this.C.clear();
            this.E.clear();
            int i4 = 0;
            float fMax2 = 0.0f;
            int i5 = -1;
            float f6 = 0.0f;
            float f7 = 0.0f;
            while (i4 < length) {
                c.a.a.a.c.f fVar2 = fVarArr[i4];
                float f8 = fE;
                float f9 = fE4;
                boolean z4 = fVar2.f3725b != c.NONE;
                float fE7 = Float.isNaN(fVar2.f3726c) ? f8 : c.a.a.a.l.h.e(fVar2.f3726c);
                String str2 = fVar2.f3724a;
                c.a.a.a.c.f[] fVarArr2 = fVarArr;
                float f10 = fM;
                this.D.add(Boolean.FALSE);
                float f11 = i5 == -1 ? 0.0f : f6 + fE2;
                if (str2 != null) {
                    f2 = fE2;
                    this.C.add(c.a.a.a.l.h.b(paint, str2));
                    f3 = f11 + (z4 ? fE3 + fE7 : 0.0f) + this.C.get(i4).f3851e;
                } else {
                    f2 = fE2;
                    float f12 = fE7;
                    this.C.add(c.a.a.a.l.a.b(0.0f, 0.0f));
                    f3 = f11 + (z4 ? f12 : 0.0f);
                    if (i5 == -1) {
                        i5 = i4;
                    }
                }
                if (str2 != null || i4 == length - 1) {
                    float f13 = f7;
                    float f14 = f13 == 0.0f ? 0.0f : f9;
                    if (!z || f13 == 0.0f || fK3 - f13 >= f14 + f3) {
                        f4 = f13 + f14 + f3;
                    } else {
                        this.E.add(c.a.a.a.l.a.b(f13, fK2));
                        float fMax3 = Math.max(fMax2, f13);
                        this.D.set(i5 > -1 ? i5 : i4, Boolean.TRUE);
                        fMax2 = fMax3;
                        f4 = f3;
                    }
                    if (i4 == length - 1) {
                        this.E.add(c.a.a.a.l.a.b(f4, fK2));
                        fMax2 = Math.max(fMax2, f4);
                    }
                    f7 = f4;
                }
                if (str2 != null) {
                    i5 = -1;
                }
                i4++;
                fE2 = f2;
                fE = f8;
                fE4 = f9;
                fM = f10;
                f6 = f3;
                fVarArr = fVarArr2;
            }
            float f15 = fM;
            this.x = fMax2;
            this.y = (fK2 * this.E.size()) + (f15 * (this.E.size() == 0 ? 0 : this.E.size() - 1));
        }
        this.y += this.f3692c;
        this.x += this.f3691b;
    }

    public List<Boolean> j() {
        return this.D;
    }

    public List<c.a.a.a.l.a> k() {
        return this.C;
    }

    public List<c.a.a.a.l.a> l() {
        return this.E;
    }

    public b m() {
        return this.n;
    }

    public c.a.a.a.c.f[] n() {
        return this.f3699g;
    }

    public c.a.a.a.c.f[] o() {
        return this.f3700h;
    }

    public c p() {
        return this.o;
    }

    public DashPathEffect q() {
        return this.r;
    }

    public float r() {
        return this.q;
    }

    public float s() {
        return this.p;
    }

    public float t() {
        return this.u;
    }

    public d u() {
        return this.j;
    }

    public float v() {
        return this.w;
    }

    public float w(Paint paint) {
        float f2 = 0.0f;
        for (c.a.a.a.c.f fVar : this.f3699g) {
            String str = fVar.f3724a;
            if (str != null) {
                float fA = c.a.a.a.l.h.a(paint, str);
                if (fA > f2) {
                    f2 = fA;
                }
            }
        }
        return f2;
    }

    public float x(Paint paint) {
        float fE = c.a.a.a.l.h.e(this.u);
        float f2 = 0.0f;
        float f3 = 0.0f;
        for (c.a.a.a.c.f fVar : this.f3699g) {
            float fE2 = c.a.a.a.l.h.e(Float.isNaN(fVar.f3726c) ? this.p : fVar.f3726c);
            if (fE2 > f3) {
                f3 = fE2;
            }
            String str = fVar.f3724a;
            if (str != null) {
                float fD = c.a.a.a.l.h.d(paint, str);
                if (fD > f2) {
                    f2 = fD;
                }
            }
        }
        return f2 + f3 + fE;
    }

    public EnumC0080e y() {
        return this.l;
    }

    public float z() {
        return this.v;
    }
}
