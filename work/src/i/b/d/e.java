package i.b.d;

import java.security.NoSuchAlgorithmException;
import javax.crypto.Cipher;

/* JADX INFO: compiled from: CipherStrengthSupport.java */
/* JADX INFO: loaded from: classes.dex */
public class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final i.c.b f7616a = i.c.c.f(e.class);

    public static boolean a(String str, int i2) {
        int iA = i.b.j.b.a(i2);
        try {
            int maxAllowedKeyLength = Cipher.getMaxAllowedKeyLength(str);
            boolean z = iA <= maxAllowedKeyLength;
            if (!z) {
                f7616a.c("max allowed key length for {} is {}", str, Integer.valueOf(maxAllowedKeyLength));
            }
            return z;
        } catch (NoSuchAlgorithmException e2) {
            f7616a.c("Unknown/unsupported algorithm, {} {}", str, e2);
            return false;
        }
    }
}
