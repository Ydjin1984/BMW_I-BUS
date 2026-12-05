package c.a.a.a.l;

/* JADX INFO: compiled from: MPPointD.java */
/* JADX INFO: loaded from: classes.dex */
public class c extends e.a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static e<c> f3853d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public double f3854e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public double f3855f;

    static {
        e<c> eVarA = e.a(64, new c(0.0d, 0.0d));
        f3853d = eVarA;
        eVarA.g(0.5f);
    }

    private c(double d2, double d3) {
        this.f3854e = d2;
        this.f3855f = d3;
    }

    public static c b(double d2, double d3) {
        c cVar = (c) f3853d.b();
        cVar.f3854e = d2;
        cVar.f3855f = d3;
        return cVar;
    }

    public static void c(c cVar) {
        f3853d.c(cVar);
    }

    @Override // c.a.a.a.l.e.a
    protected e.a a() {
        return new c(0.0d, 0.0d);
    }

    public String toString() {
        return "MPPointD, x: " + this.f3854e + ", y: " + this.f3855f;
    }
}
