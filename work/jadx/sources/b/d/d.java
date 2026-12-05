package b.d;

/* JADX INFO: compiled from: LongSparseArray.java */
/* JADX INFO: loaded from: classes.dex */
public class d<E> implements Cloneable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final Object f2657b = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f2658c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private long[] f2659d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Object[] f2660e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f2661f;

    public d() {
        this(10);
    }

    private void d() {
        int i2 = this.f2661f;
        long[] jArr = this.f2659d;
        Object[] objArr = this.f2660e;
        int i3 = 0;
        for (int i4 = 0; i4 < i2; i4++) {
            Object obj = objArr[i4];
            if (obj != f2657b) {
                if (i4 != i3) {
                    jArr[i3] = jArr[i4];
                    objArr[i3] = obj;
                    objArr[i4] = null;
                }
                i3++;
            }
        }
        this.f2658c = false;
        this.f2661f = i3;
    }

    public void a(long j, E e2) {
        int i2 = this.f2661f;
        if (i2 != 0 && j <= this.f2659d[i2 - 1]) {
            i(j, e2);
            return;
        }
        if (this.f2658c && i2 >= this.f2659d.length) {
            d();
        }
        int i3 = this.f2661f;
        if (i3 >= this.f2659d.length) {
            int iF = c.f(i3 + 1);
            long[] jArr = new long[iF];
            Object[] objArr = new Object[iF];
            long[] jArr2 = this.f2659d;
            System.arraycopy(jArr2, 0, jArr, 0, jArr2.length);
            Object[] objArr2 = this.f2660e;
            System.arraycopy(objArr2, 0, objArr, 0, objArr2.length);
            this.f2659d = jArr;
            this.f2660e = objArr;
        }
        this.f2659d[i3] = j;
        this.f2660e[i3] = e2;
        this.f2661f = i3 + 1;
    }

    public void b() {
        int i2 = this.f2661f;
        Object[] objArr = this.f2660e;
        for (int i3 = 0; i3 < i2; i3++) {
            objArr[i3] = null;
        }
        this.f2661f = 0;
        this.f2658c = false;
    }

    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public d<E> clone() {
        try {
            d<E> dVar = (d) super.clone();
            dVar.f2659d = (long[]) this.f2659d.clone();
            dVar.f2660e = (Object[]) this.f2660e.clone();
            return dVar;
        } catch (CloneNotSupportedException e2) {
            throw new AssertionError(e2);
        }
    }

    public E e(long j) {
        return f(j, null);
    }

    public E f(long j, E e2) {
        int iB = c.b(this.f2659d, this.f2661f, j);
        if (iB >= 0) {
            Object[] objArr = this.f2660e;
            if (objArr[iB] != f2657b) {
                return (E) objArr[iB];
            }
        }
        return e2;
    }

    public int g(long j) {
        if (this.f2658c) {
            d();
        }
        return c.b(this.f2659d, this.f2661f, j);
    }

    public long h(int i2) {
        if (this.f2658c) {
            d();
        }
        return this.f2659d[i2];
    }

    public void i(long j, E e2) {
        int iB = c.b(this.f2659d, this.f2661f, j);
        if (iB >= 0) {
            this.f2660e[iB] = e2;
            return;
        }
        int iB2 = iB ^ (-1);
        int i2 = this.f2661f;
        if (iB2 < i2) {
            Object[] objArr = this.f2660e;
            if (objArr[iB2] == f2657b) {
                this.f2659d[iB2] = j;
                objArr[iB2] = e2;
                return;
            }
        }
        if (this.f2658c && i2 >= this.f2659d.length) {
            d();
            iB2 = c.b(this.f2659d, this.f2661f, j) ^ (-1);
        }
        int i3 = this.f2661f;
        if (i3 >= this.f2659d.length) {
            int iF = c.f(i3 + 1);
            long[] jArr = new long[iF];
            Object[] objArr2 = new Object[iF];
            long[] jArr2 = this.f2659d;
            System.arraycopy(jArr2, 0, jArr, 0, jArr2.length);
            Object[] objArr3 = this.f2660e;
            System.arraycopy(objArr3, 0, objArr2, 0, objArr3.length);
            this.f2659d = jArr;
            this.f2660e = objArr2;
        }
        int i4 = this.f2661f;
        if (i4 - iB2 != 0) {
            long[] jArr3 = this.f2659d;
            int i5 = iB2 + 1;
            System.arraycopy(jArr3, iB2, jArr3, i5, i4 - iB2);
            Object[] objArr4 = this.f2660e;
            System.arraycopy(objArr4, iB2, objArr4, i5, this.f2661f - iB2);
        }
        this.f2659d[iB2] = j;
        this.f2660e[iB2] = e2;
        this.f2661f++;
    }

    public void j(long j) {
        int iB = c.b(this.f2659d, this.f2661f, j);
        if (iB >= 0) {
            Object[] objArr = this.f2660e;
            Object obj = objArr[iB];
            Object obj2 = f2657b;
            if (obj != obj2) {
                objArr[iB] = obj2;
                this.f2658c = true;
            }
        }
    }

    public void k(int i2) {
        Object[] objArr = this.f2660e;
        Object obj = objArr[i2];
        Object obj2 = f2657b;
        if (obj != obj2) {
            objArr[i2] = obj2;
            this.f2658c = true;
        }
    }

    public int l() {
        if (this.f2658c) {
            d();
        }
        return this.f2661f;
    }

    public E m(int i2) {
        if (this.f2658c) {
            d();
        }
        return (E) this.f2660e[i2];
    }

    public String toString() {
        if (l() <= 0) {
            return "{}";
        }
        StringBuilder sb = new StringBuilder(this.f2661f * 28);
        sb.append('{');
        for (int i2 = 0; i2 < this.f2661f; i2++) {
            if (i2 > 0) {
                sb.append(", ");
            }
            sb.append(h(i2));
            sb.append('=');
            E eM = m(i2);
            if (eM != this) {
                sb.append(eM);
            } else {
                sb.append("(this Map)");
            }
        }
        sb.append('}');
        return sb.toString();
    }

    public d(int i2) {
        this.f2658c = false;
        if (i2 == 0) {
            this.f2659d = c.f2655b;
            this.f2660e = c.f2656c;
        } else {
            int iF = c.f(i2);
            this.f2659d = new long[iF];
            this.f2660e = new Object[iF];
        }
    }
}
