package i.b.i;

import java.math.BigInteger;
import java.security.interfaces.ECPrivateKey;
import java.security.interfaces.ECPublicKey;
import java.security.spec.ECParameterSpec;
import java.security.spec.ECPoint;
import java.security.spec.ECPrivateKeySpec;
import java.security.spec.ECPublicKeySpec;
import java.security.spec.InvalidKeySpecException;

/* JADX INFO: compiled from: EcKeyUtil.java */
/* JADX INFO: loaded from: classes.dex */
public class c extends f {
    @Override // i.b.i.f
    String a() {
        return "EC";
    }

    @Override // i.b.i.f
    public /* bridge */ /* synthetic */ boolean c() {
        return super.c();
    }

    public ECPrivateKey d(BigInteger bigInteger, ECParameterSpec eCParameterSpec) throws i.b.j.h {
        try {
            return (ECPrivateKey) b().generatePrivate(new ECPrivateKeySpec(bigInteger, eCParameterSpec));
        } catch (InvalidKeySpecException e2) {
            throw new i.b.j.h("Invalid key spec: " + e2, e2);
        }
    }

    public ECPublicKey e(BigInteger bigInteger, BigInteger bigInteger2, ECParameterSpec eCParameterSpec) throws i.b.j.h {
        try {
            return (ECPublicKey) b().generatePublic(new ECPublicKeySpec(new ECPoint(bigInteger, bigInteger2), eCParameterSpec));
        } catch (InvalidKeySpecException e2) {
            throw new i.b.j.h("Invalid key spec: " + e2, e2);
        }
    }
}
