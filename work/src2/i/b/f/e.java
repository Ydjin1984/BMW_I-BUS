package i.b.f;

import java.security.Key;

/* JADX INFO: compiled from: JsonWebSignatureAlgorithm.java */
/* JADX INFO: loaded from: classes.dex */
public interface e extends i.b.c.a {
    boolean b(byte[] bArr, Key key, byte[] bArr2);

    byte[] d(Key key, byte[] bArr);

    void e(Key key);

    void f(Key key);
}
