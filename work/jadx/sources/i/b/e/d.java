package i.b.e;

import i.b.j.h;
import i.b.j.i;
import java.math.BigInteger;
import java.security.PrivateKey;
import java.security.PublicKey;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: PublicJsonWebKey.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class d extends b {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected boolean f7645f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected PrivateKey f7646g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private List<X509Certificate> f7647h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private String f7648i;
    private String j;
    private String k;

    protected d(Map<String, Object> map) throws h {
        super(map);
        if (map.containsKey("x5c")) {
            List<String> listB = i.b(map, "x5c");
            this.f7647h = new ArrayList(listB.size());
            i.b.i.i iVar = new i.b.i.i();
            Iterator<String> it = listB.iterator();
            while (it.hasNext()) {
                this.f7647h.add(iVar.a(it.next()));
            }
        }
        this.f7648i = b.g(map, "x5t");
        this.j = b.g(map, "x5t#S256");
        this.k = b.g(map, "x5u");
    }

    @Override // i.b.e.b
    protected void a(Map<String, Object> map, b.EnumC0194b enumC0194b) {
        r(map);
        if (this.f7647h != null) {
            i.b.i.i iVar = new i.b.i.i();
            ArrayList arrayList = new ArrayList(this.f7647h.size());
            Iterator<X509Certificate> it = this.f7647h.iterator();
            while (it.hasNext()) {
                arrayList.add(iVar.b(it.next()));
            }
            map.put("x5c", arrayList);
        }
        k("x5t", this.f7648i, map);
        k("x5t#S256", this.j, map);
        k("x5u", this.k, map);
        if (this.f7645f || enumC0194b == b.EnumC0194b.INCLUDE_PRIVATE) {
            q(map);
        }
    }

    void p() {
        X509Certificate x509CertificateT = t();
        if ((x509CertificateT == null || x509CertificateT.getPublicKey().equals(u())) ? false : true) {
            throw new IllegalArgumentException("The key in the first certificate MUST match the bare public key represented by other members of the JWK. Public key = " + u() + " cert = " + x509CertificateT);
        }
    }

    protected abstract void q(Map<String, Object> map);

    protected abstract void r(Map<String, Object> map);

    BigInteger s(Map<String, Object> map, String str, boolean z) {
        return i.b.i.b.a(b.h(map, str, z));
    }

    public X509Certificate t() {
        List<X509Certificate> list = this.f7647h;
        if (list == null || list.isEmpty()) {
            return null;
        }
        return this.f7647h.get(0);
    }

    public PublicKey u() {
        return (PublicKey) this.f7639e;
    }

    void v(Map<String, Object> map, String str, BigInteger bigInteger) {
        map.put(str, i.b.i.b.c(bigInteger));
    }

    void w(Map<String, Object> map, String str, BigInteger bigInteger, int i2) {
        map.put(str, i.b.i.b.d(bigInteger, i2));
    }
}
