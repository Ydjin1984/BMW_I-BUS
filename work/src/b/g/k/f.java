package b.g.k;

/* JADX INFO: compiled from: Pools.java */
/* JADX INFO: loaded from: classes.dex */
public class f<T> implements e<T> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Object[] f3137a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f3138b;

    public f(int i2) {
        if (i2 <= 0) {
            throw new IllegalArgumentException("The max pool size must be > 0");
        }
        this.f3137a = new Object[i2];
    }

    private boolean c(T t) {
        for (int i2 = 0; i2 < this.f3138b; i2++) {
            if (this.f3137a[i2] == t) {
                return true;
            }
        }
        return false;
    }

    @Override // b.g.k.e
    public boolean a(T t) {
        if (c(t)) {
            throw new IllegalStateException("Already in the pool!");
        }
        int i2 = this.f3138b;
        Object[] objArr = this.f3137a;
        if (i2 >= objArr.length) {
            return false;
        }
        objArr[i2] = t;
        this.f3138b = i2 + 1;
        return true;
    }

    @Override // b.g.k.e
    public T b() {
        int i2 = this.f3138b;
        if (i2 <= 0) {
            return null;
        }
        int i3 = i2 - 1;
        Object[] objArr = this.f3137a;
        T t = (T) objArr[i3];
        objArr[i3] = null;
        this.f3138b = i2 - 1;
        return t;
    }
}
