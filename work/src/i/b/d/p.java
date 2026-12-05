package i.b.d;

import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.Key;
import javax.crypto.BadPaddingException;
import javax.crypto.Cipher;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.spec.GCMParameterSpec;

/* JADX INFO: compiled from: SimpleAeadCipher.java */
/* JADX INFO: loaded from: classes.dex */
public class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private String f7629a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f7630b;

    /* JADX INFO: compiled from: SimpleAeadCipher.java */
    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private byte[] f7631a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private byte[] f7632b;
    }

    public p(String str, int i2) {
        this.f7629a = str;
        this.f7630b = i2;
    }

    private Cipher b(Key key, byte[] bArr, int i2) throws i.b.j.h {
        Cipher cipherA = f.a(this.f7629a);
        try {
            cipherA.init(i2, key, new GCMParameterSpec(i.b.j.b.a(this.f7630b), bArr));
            return cipherA;
        } catch (InvalidAlgorithmParameterException e2) {
            throw new i.b.j.h(e2.toString(), e2);
        } catch (InvalidKeyException e3) {
            throw new i.b.j.h("Invalid key for " + this.f7629a, e3);
        }
    }

    private void d(Cipher cipher, byte[] bArr) {
        if (bArr == null || bArr.length <= 0) {
            return;
        }
        cipher.updateAAD(bArr);
    }

    public a a(Key key, byte[] bArr, byte[] bArr2, byte[] bArr3) throws i.b.j.h {
        Cipher cipherB = b(key, bArr, 1);
        d(cipherB, bArr3);
        try {
            byte[] bArrDoFinal = cipherB.doFinal(bArr2);
            a aVar = new a();
            int length = bArrDoFinal.length - this.f7630b;
            aVar.f7631a = i.b.j.b.g(bArrDoFinal, 0, length);
            aVar.f7632b = i.b.j.b.g(bArrDoFinal, length, this.f7630b);
            return aVar;
        } catch (BadPaddingException | IllegalBlockSizeException e2) {
            throw new i.b.j.h(e2.toString(), e2);
        }
    }

    public boolean c(i.c.b bVar, int i2, int i3, String str) {
        if (e.a(this.f7629a, i2)) {
            try {
                a(new i.b.i.a(new byte[i2]), new byte[i3], new byte[]{112, 108, 97, 105, 110, 116, 101, 120, 116}, new byte[]{97, 97, 100});
                return true;
            } catch (Throwable th) {
                bVar.c("{} is not available ({}).", str, i.b.j.d.a(th));
            }
        }
        return false;
    }
}
