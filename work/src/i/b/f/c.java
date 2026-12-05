package i.b.f;

import java.security.Key;
import javax.crypto.Mac;
import javax.crypto.SecretKey;

/* JADX INFO: compiled from: HmacUsingShaAlgorithm.java */
/* JADX INFO: loaded from: classes.dex */
public class c extends i.b.c.f implements e {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f7652f;

    /* JADX INFO: compiled from: HmacUsingShaAlgorithm.java */
    public static class a extends c {
        public a() {
            super("HS256", "HmacSHA256", 256);
        }
    }

    /* JADX INFO: compiled from: HmacUsingShaAlgorithm.java */
    public static class b extends c {
        public b() {
            super("HS384", "HmacSHA384", 384);
        }
    }

    /* JADX INFO: renamed from: i.b.f.c$c, reason: collision with other inner class name */
    /* JADX INFO: compiled from: HmacUsingShaAlgorithm.java */
    public static class C0196c extends c {
        public C0196c() {
            super("HS512", "HmacSHA512", 512);
        }
    }

    public c(String str, String str2, int i2) {
        h(str);
        i(str2);
        j(i.b.i.g.SYMMETRIC);
        k("oct");
        this.f7652f = i2;
    }

    private Mac l(Key key) {
        return i.b.k.a.a(g(), key);
    }

    @Override // i.b.f.e
    public boolean b(byte[] bArr, Key key, byte[] bArr2) throws i.b.j.g {
        if (key instanceof SecretKey) {
            return i.b.j.b.f(bArr, l(key).doFinal(bArr2));
        }
        throw new i.b.j.g(key.getClass() + " cannot be used for HMAC verification.");
    }

    @Override // i.b.c.a
    public boolean c() {
        return i.b.c.b.a("Mac", g());
    }

    @Override // i.b.f.e
    public byte[] d(Key key, byte[] bArr) {
        return l(key).doFinal(bArr);
    }

    @Override // i.b.f.e
    public void e(Key key) throws i.b.j.g {
        m(key);
    }

    @Override // i.b.f.e
    public void f(Key key) throws i.b.j.g {
        m(key);
    }

    void m(Key key) throws i.b.j.g {
        if (key == null) {
            throw new i.b.j.g("key is null");
        }
        int iB = i.b.j.b.b(key.getEncoded());
        if (iB >= this.f7652f) {
            return;
        }
        throw new i.b.j.g("A key of the same size as the hash output (i.e. " + this.f7652f + " bits for " + a() + ") or larger MUST be used with the HMAC SHA algorithms but this key is only " + iB + " bits");
    }
}
