package i.b.e;

import i.b.i.h;
import java.math.BigInteger;
import java.security.interfaces.RSAPrivateCrtKey;
import java.security.interfaces.RSAPrivateKey;
import java.security.interfaces.RSAPublicKey;
import java.util.Map;

/* JADX INFO: compiled from: RsaJsonWebKey.java */
/* JADX INFO: loaded from: classes.dex */
public class e extends d {
    public e(Map<String, Object> map) {
        super(map);
        BigInteger bigIntegerS = s(map, "n", true);
        BigInteger bigIntegerS2 = s(map, "e", true);
        h hVar = new h();
        this.f7639e = hVar.g(bigIntegerS, bigIntegerS2);
        p();
        if (map.containsKey("d")) {
            BigInteger bigIntegerS3 = s(map, "d", false);
            if (map.containsKey("p")) {
                this.f7646g = hVar.f(bigIntegerS, bigIntegerS2, bigIntegerS3, s(map, "p", false), s(map, "q", false), s(map, "dp", false), s(map, "dq", false), s(map, "qi", false));
            } else {
                this.f7646g = hVar.e(bigIntegerS, bigIntegerS3);
            }
        }
    }

    @Override // i.b.e.b
    public String f() {
        return "RSA";
    }

    @Override // i.b.e.d
    protected void q(Map<String, Object> map) {
        RSAPrivateKey rSAPrivateKeyX = x();
        if (rSAPrivateKeyX != null) {
            v(map, "d", rSAPrivateKeyX.getPrivateExponent());
            if (rSAPrivateKeyX instanceof RSAPrivateCrtKey) {
                RSAPrivateCrtKey rSAPrivateCrtKey = (RSAPrivateCrtKey) rSAPrivateKeyX;
                v(map, "p", rSAPrivateCrtKey.getPrimeP());
                v(map, "q", rSAPrivateCrtKey.getPrimeQ());
                v(map, "dp", rSAPrivateCrtKey.getPrimeExponentP());
                v(map, "dq", rSAPrivateCrtKey.getPrimeExponentQ());
                v(map, "qi", rSAPrivateCrtKey.getCrtCoefficient());
            }
        }
    }

    @Override // i.b.e.d
    protected void r(Map<String, Object> map) {
        RSAPublicKey rSAPublicKeyY = y();
        v(map, "n", rSAPublicKeyY.getModulus());
        v(map, "e", rSAPublicKeyY.getPublicExponent());
    }

    public RSAPrivateKey x() {
        return (RSAPrivateKey) this.f7646g;
    }

    public RSAPublicKey y() {
        return (RSAPublicKey) this.f7639e;
    }
}
