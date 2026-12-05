package i.b.e;

import java.math.BigInteger;
import java.security.interfaces.ECPrivateKey;
import java.security.interfaces.ECPublicKey;
import java.security.spec.ECParameterSpec;
import java.security.spec.ECPoint;
import java.util.Map;

/* JADX INFO: compiled from: EllipticCurveJsonWebKey.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends d {
    private String l;

    public a(Map<String, Object> map) {
        super(map);
        String strH = b.h(map, "crv", true);
        this.l = strH;
        ECParameterSpec eCParameterSpecC = i.b.i.d.c(strH);
        BigInteger bigIntegerS = s(map, "x", true);
        BigInteger bigIntegerS2 = s(map, "y", true);
        i.b.i.c cVar = new i.b.i.c();
        this.f7639e = cVar.e(bigIntegerS, bigIntegerS2, eCParameterSpecC);
        p();
        if (map.containsKey("d")) {
            this.f7646g = cVar.d(s(map, "d", false), eCParameterSpecC);
        }
    }

    private int x() {
        double fieldSize = i.b.i.d.c(y()).getCurve().getField().getFieldSize();
        Double.isNaN(fieldSize);
        return (int) Math.ceil(fieldSize / 8.0d);
    }

    public ECPrivateKey A() {
        return (ECPrivateKey) this.f7646g;
    }

    @Override // i.b.e.b
    public String f() {
        return "EC";
    }

    @Override // i.b.e.d
    protected void q(Map<String, Object> map) {
        ECPrivateKey eCPrivateKeyA = A();
        if (eCPrivateKeyA != null) {
            w(map, "d", eCPrivateKeyA.getS(), x());
        }
    }

    @Override // i.b.e.d
    protected void r(Map<String, Object> map) {
        ECPoint w = z().getW();
        int iX = x();
        w(map, "x", w.getAffineX(), iX);
        w(map, "y", w.getAffineY(), iX);
        map.put("crv", y());
    }

    public String y() {
        return this.l;
    }

    public ECPublicKey z() {
        return (ECPublicKey) this.f7639e;
    }
}
