package i.b.k;

import i.b.j.g;
import i.b.j.k;
import java.security.InvalidKeyException;
import java.security.Key;
import java.security.NoSuchAlgorithmException;
import javax.crypto.Mac;

/* JADX INFO: compiled from: MacUtil.java */
/* JADX INFO: loaded from: classes.dex */
public class a {
    public static Mac a(String str, Key key) throws g {
        Mac macB = b(str);
        c(macB, key);
        return macB;
    }

    public static Mac b(String str) {
        try {
            return Mac.getInstance(str);
        } catch (NoSuchAlgorithmException e2) {
            throw new k("Unable to get a MAC implementation of algorithm name: " + str, e2);
        }
    }

    public static void c(Mac mac, Key key) throws g {
        try {
            mac.init(key);
        } catch (InvalidKeyException e2) {
            throw new g("Key is not valid for " + mac.getAlgorithm(), e2);
        }
    }
}
