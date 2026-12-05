package i.b.d;

import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.Key;
import java.security.spec.AlgorithmParameterSpec;
import javax.crypto.Cipher;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.spec.SecretKeySpec;

/* JADX INFO: compiled from: WrappingKeyManagementAlgorithm.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class q extends i.b.c.f implements m {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected final i.c.b f7633f = i.c.c.f(getClass());

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private AlgorithmParameterSpec f7634g;

    public q(String str, String str2) {
        i(str);
        h(str2);
    }

    void l(Cipher cipher, int i2, Key key) throws InvalidKeyException, InvalidAlgorithmParameterException {
        AlgorithmParameterSpec algorithmParameterSpec = this.f7634g;
        if (algorithmParameterSpec == null) {
            cipher.init(i2, key);
        } else {
            cipher.init(i2, key, algorithmParameterSpec);
        }
    }

    protected i m(Key key, h hVar, byte[] bArr) throws i.b.j.h {
        Cipher cipherA = f.a(g());
        try {
            l(cipherA, 3, key);
            return new i(bArr, cipherA.wrap(new SecretKeySpec(bArr, hVar.a())));
        } catch (InvalidAlgorithmParameterException | InvalidKeyException | IllegalBlockSizeException e2) {
            throw new i.b.j.h("Unable to encrypt the Content Encryption Key: " + e2, e2);
        }
    }

    public i n(Key key, h hVar, i.b.h.b bVar, byte[] bArr) {
        if (bArr == null) {
            bArr = i.b.j.b.e(hVar.b());
        }
        return m(key, hVar, bArr);
    }

    public void o(AlgorithmParameterSpec algorithmParameterSpec) {
        this.f7634g = algorithmParameterSpec;
    }
}
