package e;

import java.io.Serializable;

/* JADX INFO: compiled from: Tuples.kt */
/* JADX INFO: loaded from: classes.dex */
public final class i<A, B> implements Serializable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final A f7250b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final B f7251c;

    public i(A a2, B b2) {
        this.f7250b = a2;
        this.f7251c = b2;
    }

    public final A a() {
        return this.f7250b;
    }

    public final B c() {
        return this.f7251c;
    }

    public final A d() {
        return this.f7250b;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof i)) {
            return false;
        }
        i iVar = (i) obj;
        return e.t.d.i.a(this.f7250b, iVar.f7250b) && e.t.d.i.a(this.f7251c, iVar.f7251c);
    }

    public final B f() {
        return this.f7251c;
    }

    public int hashCode() {
        A a2 = this.f7250b;
        int iHashCode = (a2 == null ? 0 : a2.hashCode()) * 31;
        B b2 = this.f7251c;
        return iHashCode + (b2 != null ? b2.hashCode() : 0);
    }

    public String toString() {
        return '(' + this.f7250b + ", " + this.f7251c + ')';
    }
}
