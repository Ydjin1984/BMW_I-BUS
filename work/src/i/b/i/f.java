package i.b.i;

import java.security.KeyFactory;
import java.security.NoSuchAlgorithmException;
import java.security.Security;
import java.util.Set;

/* JADX INFO: compiled from: KeyPairUtil.java */
/* JADX INFO: loaded from: classes.dex */
abstract class f {
    f() {
    }

    abstract String a();

    protected KeyFactory b() throws i.b.j.h {
        try {
            return KeyFactory.getInstance(a());
        } catch (NoSuchAlgorithmException e2) {
            throw new i.b.j.h("Couldn't find " + a() + " KeyFactory! " + e2, e2);
        }
    }

    public boolean c() {
        Set<String> algorithms = Security.getAlgorithms("KeyFactory");
        Set<String> algorithms2 = Security.getAlgorithms("KeyPairGenerator");
        String strA = a();
        return algorithms2.contains(strA) && algorithms.contains(strA);
    }
}
