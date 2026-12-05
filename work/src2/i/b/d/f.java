package i.b.d;

import java.security.NoSuchAlgorithmException;
import javax.crypto.Cipher;
import javax.crypto.NoSuchPaddingException;

/* JADX INFO: compiled from: CipherUtil.java */
/* JADX INFO: loaded from: classes.dex */
public class f {
    static Cipher a(String str) throws i.b.j.h {
        try {
            return Cipher.getInstance(str);
        } catch (NoSuchAlgorithmException | NoSuchPaddingException e2) {
            throw new i.b.j.h(e2.toString(), e2);
        }
    }
}
