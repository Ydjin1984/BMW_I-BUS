package e.v;

import e.p.w;
import e.t.d.g;

/* JADX INFO: compiled from: Progressions.kt */
/* JADX INFO: loaded from: classes.dex */
public class a implements Iterable<Integer> {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final C0188a f7299b = new C0188a(null);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final int f7300c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final int f7301d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final int f7302e;

    /* JADX INFO: renamed from: e.v.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: Progressions.kt */
    public static final class C0188a {
        private C0188a() {
        }

        public /* synthetic */ C0188a(g gVar) {
            this();
        }

        public final a a(int i2, int i3, int i4) {
            return new a(i2, i3, i4);
        }
    }

    public a(int i2, int i3, int i4) {
        if (i4 == 0) {
            throw new IllegalArgumentException("Step must be non-zero.");
        }
        if (i4 == Integer.MIN_VALUE) {
            throw new IllegalArgumentException("Step must be greater than Int.MIN_VALUE to avoid overflow on negation.");
        }
        this.f7300c = i2;
        this.f7301d = e.r.c.b(i2, i3, i4);
        this.f7302e = i4;
    }

    public final int a() {
        return this.f7300c;
    }

    public final int b() {
        return this.f7301d;
    }

    public final int d() {
        return this.f7302e;
    }

    @Override // java.lang.Iterable
    /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
    public w iterator() {
        return new b(this.f7300c, this.f7301d, this.f7302e);
    }

    public boolean equals(Object obj) {
        if (obj instanceof a) {
            if (!isEmpty() || !((a) obj).isEmpty()) {
                a aVar = (a) obj;
                if (this.f7300c != aVar.f7300c || this.f7301d != aVar.f7301d || this.f7302e != aVar.f7302e) {
                }
            }
            return true;
        }
        return false;
    }

    public int hashCode() {
        if (isEmpty()) {
            return -1;
        }
        return (((this.f7300c * 31) + this.f7301d) * 31) + this.f7302e;
    }

    public boolean isEmpty() {
        if (this.f7302e > 0) {
            if (this.f7300c > this.f7301d) {
                return true;
            }
        } else if (this.f7300c < this.f7301d) {
            return true;
        }
        return false;
    }

    public String toString() {
        StringBuilder sb;
        int i2;
        if (this.f7302e > 0) {
            sb = new StringBuilder();
            sb.append(this.f7300c);
            sb.append("..");
            sb.append(this.f7301d);
            sb.append(" step ");
            i2 = this.f7302e;
        } else {
            sb = new StringBuilder();
            sb.append(this.f7300c);
            sb.append(" downTo ");
            sb.append(this.f7301d);
            sb.append(" step ");
            i2 = -this.f7302e;
        }
        sb.append(i2);
        return sb.toString();
    }
}
