package i.b.h;

import i.b.j.g;
import java.security.interfaces.RSAKey;

/* JADX INFO: compiled from: KeyValidationSupport.java */
/* JADX INFO: loaded from: classes.dex */
public class d {
    public static void a(RSAKey rSAKey) throws g {
        if (rSAKey == null) {
            throw new g("The RSA key must not be null.");
        }
        int iBitLength = rSAKey.getModulus().bitLength();
        if (iBitLength >= 2048) {
            return;
        }
        throw new g("An RSA key of size 2048 bits or larger MUST be used with the all JOSE RSA algorithms (given key was only " + iBitLength + " bits).");
    }
}
