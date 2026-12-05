package c.a.a.a.l;

/* JADX INFO: compiled from: FSize.java */
/* JADX INFO: loaded from: classes.dex */
public final class a extends e.a {
    private static e<a> f3850d;
    public float f3851e;
    public float f3852f;

    static {
        e<a> eVarA = e.a(256, new a(0.0f, 0.0f));
        f3850d = eVarA;
        eVarA.g(0.5f);
    }

    public a() {
    }

    public static a b(float f2, float f3) {
        a aVar = (a) f3850d.b();
        aVar.f3851e = f2;
        aVar.f3852f = f3;
        return aVar;
    }

    public static void c(a aVar) {
        f3850d.c(aVar);
    }

    @Override // c.a.a.a.l.e.a
    protected e.a a() {
        return new a(0.0f, 0.0f);
    }

    public boolean equals(Object obj) {
        if (obj == null) {
            return false;
        }
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        return this.f3851e == aVar.f3851e && this.f3852f == aVar.f3852f;
    }

    public int hashCode() {
        return Float.floatToIntBits(this.f3851e) ^ Float.floatToIntBits(this.f3852f);
    }

    public String toString() {
        return this.f3851e + "x" + this.f3852f;
    }

    public a(float f2, float f3) {
        this.f3851e = f2;
        this.f3852f = f3;
    }
}
