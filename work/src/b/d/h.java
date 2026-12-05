package b.d;

/* JADX INFO: compiled from: SparseArrayCompat.java */
/* JADX INFO: loaded from: classes.dex */
public class h<E> implements Cloneable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final Object f2692b = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f2693c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int[] f2694d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Object[] f2695e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f2696f;

    public h() {
        this(10);
    }

    private void d() {
        int i2 = this.f2696f;
        int[] iArr = this.f2694d;
        Object[] objArr = this.f2695e;
        int i3 = 0;
        for (int i4 = 0; i4 < i2; i4++) {
            Object obj = objArr[i4];
            if (obj != f2692b) {
                if (i4 != i3) {
                    iArr[i3] = iArr[i4];
                    objArr[i3] = obj;
                    objArr[i4] = null;
                }
                i3++;
            }
        }
        this.f2693c = false;
        this.f2696f = i3;
    }

    public void a(int i2, E e2) {
        int i3 = this.f2696f;
        if (i3 != 0 && i2 <= this.f2694d[i3 - 1]) {
            i(i2, e2);
            return;
        }
        if (this.f2693c && i3 >= this.f2694d.length) {
            d();
        }
        int i4 = this.f2696f;
        if (i4 >= this.f2694d.length) {
            int iE = c.e(i4 + 1);
            int[] iArr = new int[iE];
            Object[] objArr = new Object[iE];
            int[] iArr2 = this.f2694d;
            System.arraycopy(iArr2, 0, iArr, 0, iArr2.length);
            Object[] objArr2 = this.f2695e;
            System.arraycopy(objArr2, 0, objArr, 0, objArr2.length);
            this.f2694d = iArr;
            this.f2695e = objArr;
        }
        this.f2694d[i4] = i2;
        this.f2695e[i4] = e2;
        this.f2696f = i4 + 1;
    }

    public void b() {
        int i2 = this.f2696f;
        Object[] objArr = this.f2695e;
        for (int i3 = 0; i3 < i2; i3++) {
            objArr[i3] = null;
        }
        this.f2696f = 0;
        this.f2693c = false;
    }

    /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
    public h<E> clone() {
        try {
            h<E> hVar = (h) super.clone();
            hVar.f2694d = (int[]) this.f2694d.clone();
            hVar.f2695e = (Object[]) this.f2695e.clone();
            return hVar;
        } catch (CloneNotSupportedException e2) {
            throw new AssertionError(e2);
        }
    }

    public E e(int i2) {
        return f(i2, null);
    }

    public E f(int i2, E e2) {
        int iA = c.a(this.f2694d, this.f2696f, i2);
        if (iA >= 0) {
            Object[] objArr = this.f2695e;
            if (objArr[iA] != f2692b) {
                return (E) objArr[iA];
            }
        }
        return e2;
    }

    public int g(E e2) {
        if (this.f2693c) {
            d();
        }
        for (int i2 = 0; i2 < this.f2696f; i2++) {
            if (this.f2695e[i2] == e2) {
                return i2;
            }
        }
        return -1;
    }

    public int h(int i2) {
        if (this.f2693c) {
            d();
        }
        return this.f2694d[i2];
    }

    public void i(int i2, E e2) {
        int iA = c.a(this.f2694d, this.f2696f, i2);
        if (iA >= 0) {
            this.f2695e[iA] = e2;
            return;
        }
        int iA2 = iA ^ (-1);
        int i3 = this.f2696f;
        if (iA2 < i3) {
            Object[] objArr = this.f2695e;
            if (objArr[iA2] == f2692b) {
                this.f2694d[iA2] = i2;
                objArr[iA2] = e2;
                return;
            }
        }
        if (this.f2693c && i3 >= this.f2694d.length) {
            d();
            iA2 = c.a(this.f2694d, this.f2696f, i2) ^ (-1);
        }
        int i4 = this.f2696f;
        if (i4 >= this.f2694d.length) {
            int iE = c.e(i4 + 1);
            int[] iArr = new int[iE];
            Object[] objArr2 = new Object[iE];
            int[] iArr2 = this.f2694d;
            System.arraycopy(iArr2, 0, iArr, 0, iArr2.length);
            Object[] objArr3 = this.f2695e;
            System.arraycopy(objArr3, 0, objArr2, 0, objArr3.length);
            this.f2694d = iArr;
            this.f2695e = objArr2;
        }
        int i5 = this.f2696f;
        if (i5 - iA2 != 0) {
            int[] iArr3 = this.f2694d;
            int i6 = iA2 + 1;
            System.arraycopy(iArr3, iA2, iArr3, i6, i5 - iA2);
            Object[] objArr4 = this.f2695e;
            System.arraycopy(objArr4, iA2, objArr4, i6, this.f2696f - iA2);
        }
        this.f2694d[iA2] = i2;
        this.f2695e[iA2] = e2;
        this.f2696f++;
    }

    public void j(int i2) {
        int iA = c.a(this.f2694d, this.f2696f, i2);
        if (iA >= 0) {
            Object[] objArr = this.f2695e;
            Object obj = objArr[iA];
            Object obj2 = f2692b;
            if (obj != obj2) {
                objArr[iA] = obj2;
                this.f2693c = true;
            }
        }
    }

    public void k(int i2) {
        Object[] objArr = this.f2695e;
        Object obj = objArr[i2];
        Object obj2 = f2692b;
        if (obj != obj2) {
            objArr[i2] = obj2;
            this.f2693c = true;
        }
    }

    public int l() {
        if (this.f2693c) {
            d();
        }
        return this.f2696f;
    }

    public E m(int i2) {
        if (this.f2693c) {
            d();
        }
        return (E) this.f2695e[i2];
    }

    public String toString() {
        if (l() <= 0) {
            return "{}";
        }
        StringBuilder sb = new StringBuilder(this.f2696f * 28);
        sb.append('{');
        for (int i2 = 0; i2 < this.f2696f; i2++) {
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

    public h(int i2) {
        this.f2693c = false;
        if (i2 == 0) {
            this.f2694d = c.f2654a;
            this.f2695e = c.f2656c;
        } else {
            int iE = c.e(i2);
            this.f2694d = new int[iE];
            this.f2695e = new Object[iE];
        }
    }
}
