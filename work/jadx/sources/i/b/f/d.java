package i.b.f;

import i.b.j.h;
import i.b.j.j;
import java.security.Key;

/* JADX INFO: compiled from: JsonWebSignature.java */
/* JADX INFO: loaded from: classes.dex */
public class d extends i.b.h.c {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private String f7653h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private String f7654i = "UTF-8";
    private Boolean j;

    public d() {
        if (Boolean.getBoolean("org.jose4j.jws.default-allow-none")) {
            return;
        }
        k(i.b.c.c.f7586b);
    }

    private byte[] A() {
        return j.a(z());
    }

    private String z() {
        return i.b.h.a.b(d(), u());
    }

    public void B(String str) {
        C(this.f7660a.b(str, this.f7654i));
    }

    public void C(String str) {
        this.f7653h = str;
    }

    protected void D(byte[] bArr) {
        q(bArr);
    }

    public void E() throws i.b.j.f {
        e eVarS = s();
        Key keyH = h();
        if (i()) {
            eVarS.f(keyH);
        }
        D(eVarS.d(keyH, A()));
    }

    public boolean F() throws i.b.j.f {
        e eVarS = s();
        Key keyH = h();
        if (i()) {
            eVarS.e(keyH);
        }
        if (this.j == null) {
            this.j = Boolean.valueOf(eVarS.b(y(), keyH, A()));
        }
        return this.j.booleanValue();
    }

    @Override // i.b.h.c
    protected void j() {
        this.j = null;
    }

    @Override // i.b.h.c
    protected void n(String[] strArr) throws h {
        if (strArr.length != 3) {
            throw new h("A JWS Compact Serialization must have exactly 3 parts separated by period ('.') characters");
        }
        o(strArr[0]);
        B(strArr[1]);
        D(this.f7660a.a(strArr[2]));
    }

    public e s() throws i.b.j.f {
        String strC = c();
        if (strC == null) {
            throw new i.b.j.f("Signature algorithm header (alg) not set.");
        }
        b().a(strC);
        return (e) i.b.c.e.a().b().a(strC);
    }

    public String t() throws i.b.j.f {
        E();
        return i.b.h.a.b(z(), v());
    }

    public String u() {
        return this.f7660a.d(this.f7653h, x());
    }

    public String v() {
        return this.f7660a.e(y());
    }

    public String w() {
        if (Boolean.getBoolean("org.jose4j.jws.getPayload-skip-verify") || F()) {
            return this.f7653h;
        }
        throw new i.b.j.e("JWS signature is invalid.");
    }

    public String x() {
        return this.f7654i;
    }

    protected byte[] y() {
        return g();
    }
}
