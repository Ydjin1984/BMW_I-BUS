package c.a.a.a.d;

import c.a.a.a.g.b.d;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: compiled from: ChartData.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class h<T extends c.a.a.a.g.b.d<? extends j>> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected float f3766a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected float f3767b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected float f3768c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected float f3769d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected float f3770e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected float f3771f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected float f3772g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected float f3773h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected List<T> f3774i;

    public h() {
        this.f3766a = -3.4028235E38f;
        this.f3767b = Float.MAX_VALUE;
        this.f3768c = -3.4028235E38f;
        this.f3769d = Float.MAX_VALUE;
        this.f3770e = -3.4028235E38f;
        this.f3771f = Float.MAX_VALUE;
        this.f3772g = -3.4028235E38f;
        this.f3773h = Float.MAX_VALUE;
        this.f3774i = new ArrayList();
    }

    private List<T> a(T[] tArr) {
        ArrayList arrayList = new ArrayList();
        for (T t : tArr) {
            arrayList.add(t);
        }
        return arrayList;
    }

    protected void b() {
        List<T> list = this.f3774i;
        if (list == null) {
            return;
        }
        this.f3766a = -3.4028235E38f;
        this.f3767b = Float.MAX_VALUE;
        this.f3768c = -3.4028235E38f;
        this.f3769d = Float.MAX_VALUE;
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            c(it.next());
        }
        this.f3770e = -3.4028235E38f;
        this.f3771f = Float.MAX_VALUE;
        this.f3772g = -3.4028235E38f;
        this.f3773h = Float.MAX_VALUE;
        c.a.a.a.g.b.d dVarJ = j(this.f3774i);
        if (dVarJ != null) {
            this.f3770e = dVarJ.C();
            this.f3771f = dVarJ.k();
            for (T t : this.f3774i) {
                if (t.r() == c.a.a.a.c.i.a.LEFT) {
                    if (t.k() < this.f3771f) {
                        this.f3771f = t.k();
                    }
                    if (t.C() > this.f3770e) {
                        this.f3770e = t.C();
                    }
                }
            }
        }
        c.a.a.a.g.b.d dVarK = k(this.f3774i);
        if (dVarK != null) {
            this.f3772g = dVarK.C();
            this.f3773h = dVarK.k();
            for (T t2 : this.f3774i) {
                if (t2.r() == c.a.a.a.c.i.a.RIGHT) {
                    if (t2.k() < this.f3773h) {
                        this.f3773h = t2.k();
                    }
                    if (t2.C() > this.f3772g) {
                        this.f3772g = t2.C();
                    }
                }
            }
        }
    }

    protected void c(T t) {
        if (this.f3766a < t.C()) {
            this.f3766a = t.C();
        }
        if (this.f3767b > t.k()) {
            this.f3767b = t.k();
        }
        if (this.f3768c < t.j()) {
            this.f3768c = t.j();
        }
        if (this.f3769d > t.w()) {
            this.f3769d = t.w();
        }
        if (t.r() == c.a.a.a.c.i.a.LEFT) {
            if (this.f3770e < t.C()) {
                this.f3770e = t.C();
            }
            if (this.f3771f > t.k()) {
                this.f3771f = t.k();
                return;
            }
            return;
        }
        if (this.f3772g < t.C()) {
            this.f3772g = t.C();
        }
        if (this.f3773h > t.k()) {
            this.f3773h = t.k();
        }
    }

    public void d(float f2, float f3) {
        Iterator<T> it = this.f3774i.iterator();
        while (it.hasNext()) {
            it.next().N(f2, f3);
        }
        b();
    }

    public T e(int i2) {
        List<T> list = this.f3774i;
        if (list == null || i2 < 0 || i2 >= list.size()) {
            return null;
        }
        return this.f3774i.get(i2);
    }

    public int f() {
        List<T> list = this.f3774i;
        if (list == null) {
            return 0;
        }
        return list.size();
    }

    public List<T> g() {
        return this.f3774i;
    }

    public int h() {
        Iterator<T> it = this.f3774i.iterator();
        int iU = 0;
        while (it.hasNext()) {
            iU += it.next().u();
        }
        return iU;
    }

    public j i(c.a.a.a.f.c cVar) {
        if (cVar.c() >= this.f3774i.size()) {
            return null;
        }
        return this.f3774i.get(cVar.c()).M(cVar.g(), cVar.i());
    }

    protected T j(List<T> list) {
        for (T t : list) {
            if (t.r() == c.a.a.a.c.i.a.LEFT) {
                return t;
            }
        }
        return null;
    }

    public T k(List<T> list) {
        for (T t : list) {
            if (t.r() == c.a.a.a.c.i.a.RIGHT) {
                return t;
            }
        }
        return null;
    }

    public float l() {
        return this.f3768c;
    }

    public float m() {
        return this.f3769d;
    }

    public float n() {
        return this.f3766a;
    }

    public float o(c.a.a.a.c.i.a aVar) {
        if (aVar == c.a.a.a.c.i.a.LEFT) {
            float f2 = this.f3770e;
            return f2 == -3.4028235E38f ? this.f3772g : f2;
        }
        float f3 = this.f3772g;
        return f3 == -3.4028235E38f ? this.f3770e : f3;
    }

    public float p() {
        return this.f3767b;
    }

    public float q(c.a.a.a.c.i.a aVar) {
        if (aVar == c.a.a.a.c.i.a.LEFT) {
            float f2 = this.f3771f;
            return f2 == Float.MAX_VALUE ? this.f3773h : f2;
        }
        float f3 = this.f3773h;
        return f3 == Float.MAX_VALUE ? this.f3771f : f3;
    }

    public void r() {
        b();
    }

    public h(T... tArr) {
        this.f3766a = -3.4028235E38f;
        this.f3767b = Float.MAX_VALUE;
        this.f3768c = -3.4028235E38f;
        this.f3769d = Float.MAX_VALUE;
        this.f3770e = -3.4028235E38f;
        this.f3771f = Float.MAX_VALUE;
        this.f3772g = -3.4028235E38f;
        this.f3773h = Float.MAX_VALUE;
        this.f3774i = a(tArr);
        r();
    }
}
