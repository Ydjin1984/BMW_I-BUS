package e.v;

import e.t.d.g;

/* JADX INFO: compiled from: Ranges.kt */
/* JADX INFO: loaded from: classes.dex */
public final class c extends e.v.a {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final a f7307f = new a(null);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final c f7308g = new c(1, 0);

    /* JADX INFO: compiled from: Ranges.kt */
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(g gVar) {
            this();
        }

        public final c a() {
            return c.f7308g;
        }
    }

    public c(int i2, int i3) {
        super(i2, i3, 1);
    }

    @Override // e.v.a
    public boolean equals(Object obj) {
        if (obj instanceof c) {
            if (!isEmpty() || !((c) obj).isEmpty()) {
                c cVar = (c) obj;
                if (a() != cVar.a() || b() != cVar.b()) {
                }
            }
            return true;
        }
        return false;
    }

    public Integer g() {
        return Integer.valueOf(b());
    }

    public Integer h() {
        return Integer.valueOf(a());
    }

    @Override // e.v.a
    public int hashCode() {
        if (isEmpty()) {
            return -1;
        }
        return (a() * 31) + b();
    }

    @Override // e.v.a
    public boolean isEmpty() {
        return a() > b();
    }

    @Override // e.v.a
    public String toString() {
        return a() + ".." + b();
    }
}
