package c.a.a.a.l;

import c.a.a.a.l.e.a;

/* JADX INFO: compiled from: ObjectPool.java */
/* JADX INFO: loaded from: classes.dex */
public class e<T extends a> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static int f3860a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f3861b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f3862c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Object[] f3863d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f3864e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private T f3865f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private float f3866g;

    /* JADX INFO: compiled from: ObjectPool.java */
    public static abstract class a {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static int f3867b = -1;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f3868c = f3867b;

        protected abstract a a();
    }

    private e(int i2, T t) {
        if (i2 <= 0) {
            throw new IllegalArgumentException("Object Pool must be instantiated with a capacity greater than 0!");
        }
        this.f3862c = i2;
        this.f3863d = new Object[i2];
        this.f3864e = 0;
        this.f3865f = t;
        this.f3866g = 1.0f;
        d();
    }

    /* JADX WARN: In static synchronized method top region not synchronized by class const: (wrap java.lang.Class:0x0000: CONST_CLASS  A[WRAPPED] c.a.a.a.l.e.class) */
    public static synchronized e a(int i2, a aVar) {
        e eVar;
        synchronized (e.class) {
            eVar = new e(i2, aVar);
            int i3 = f3860a;
            eVar.f3861b = i3;
            f3860a = i3 + 1;
        }
        return eVar;
    }

    private void d() {
        e(this.f3866g);
    }

    private void e(float f2) {
        int i2 = this.f3862c;
        int i3 = (int) (i2 * f2);
        if (i3 < 1) {
            i2 = 1;
        } else if (i3 <= i2) {
            i2 = i3;
        }
        for (int i4 = 0; i4 < i2; i4++) {
            this.f3863d[i4] = this.f3865f.a();
        }
        this.f3864e = i2 - 1;
    }

    private void f() {
        int i2 = this.f3862c;
        int i3 = i2 * 2;
        this.f3862c = i3;
        Object[] objArr = new Object[i3];
        for (int i4 = 0; i4 < i2; i4++) {
            objArr[i4] = this.f3863d[i4];
        }
        this.f3863d = objArr;
    }

    public synchronized T b() {
        T t;
        if (this.f3864e == -1 && this.f3866g > 0.0f) {
            d();
        }
        Object[] objArr = this.f3863d;
        int i2 = this.f3864e;
        t = (T) objArr[i2];
        t.f3868c = a.f3867b;
        this.f3864e = i2 - 1;
        return t;
    }

    public synchronized void c(T t) {
        int i2 = t.f3868c;
        if (i2 != a.f3867b) {
            if (i2 == this.f3861b) {
                throw new IllegalArgumentException("The object passed is already stored in this pool!");
            }
            throw new IllegalArgumentException("The object to recycle already belongs to poolId " + t.f3868c + ".  Object cannot belong to two different pool instances simultaneously!");
        }
        int i3 = this.f3864e + 1;
        this.f3864e = i3;
        if (i3 >= this.f3863d.length) {
            f();
        }
        t.f3868c = this.f3861b;
        this.f3863d[this.f3864e] = t;
    }

    public void g(float f2) {
        if (f2 > 1.0f) {
            f2 = 1.0f;
        } else if (f2 < 0.0f) {
            f2 = 0.0f;
        }
        this.f3866g = f2;
    }
}
