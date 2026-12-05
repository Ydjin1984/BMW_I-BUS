package b.g.k;

/* JADX INFO: compiled from: Pair.java */
/* JADX INFO: loaded from: classes.dex */
public class d<F, S> {
    public final F f3135a;
    public final S f3136b;

    public d(F f2, S s) {
        this.f3135a = f2;
        this.f3136b = s;
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof d)) {
            return false;
        }
        d dVar = (d) obj;
        return c.a(dVar.f3135a, this.f3135a) && c.a(dVar.f3136b, this.f3136b);
    }

    public int hashCode() {
        F f2 = this.f3135a;
        int iHashCode = f2 == null ? 0 : f2.hashCode();
        S s = this.f3136b;
        return iHashCode ^ (s != null ? s.hashCode() : 0);
    }

    public String toString() {
        return "Pair{" + this.f3135a + " " + this.f3136b + "}";
    }
}
