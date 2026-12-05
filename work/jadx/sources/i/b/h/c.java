package i.b.h;

import i.b.j.h;
import java.security.Key;

/* JADX INFO: compiled from: JsonWebStructure.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class c {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private byte[] f7662c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Key f7663d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected String f7665f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected i.b.a.b f7660a = new i.b.a.b();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected b f7661b = new b();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected boolean f7664e = true;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private i.b.c.c f7666g = i.b.c.c.f7585a;

    protected void a(String str, String str2) throws h {
        if (str == null || str.length() == 0) {
            throw new h("The " + str2 + " cannot be empty.");
        }
    }

    protected i.b.c.c b() {
        return this.f7666g;
    }

    public String c() {
        return e("alg");
    }

    protected String d() {
        return this.f7661b.a();
    }

    public String e(String str) {
        return this.f7661b.c(str);
    }

    public b f() {
        return this.f7661b;
    }

    protected byte[] g() {
        return this.f7662c;
    }

    public Key h() {
        return this.f7663d;
    }

    public boolean i() {
        return this.f7664e;
    }

    protected abstract void j();

    public void k(i.b.c.c cVar) {
        this.f7666g = cVar;
    }

    public void l(String str) {
        p("alg", str);
    }

    public void m(String str) {
        n(a.a(str));
        this.f7665f = str;
    }

    protected abstract void n(String[] strArr);

    protected void o(String str) throws h {
        a(str, "Encoded Header");
        this.f7661b.d(str);
    }

    public void p(String str, String str2) {
        this.f7661b.g(str, str2);
    }

    protected void q(byte[] bArr) {
        this.f7662c = bArr;
    }

    public void r(Key key) {
        boolean zEquals;
        Key key2 = this.f7663d;
        if (key == null) {
            zEquals = key2 == null;
        } else {
            zEquals = key.equals(key2);
        }
        if (!zEquals) {
            j();
        }
        this.f7663d = key;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(getClass().getSimpleName());
        sb.append(f().b());
        if (this.f7665f != null) {
            sb.append("->");
            sb.append(this.f7665f);
        }
        return sb.toString();
    }
}
