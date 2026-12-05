package i.b.j;

import java.security.SecureRandom;

/* JADX INFO: compiled from: DefaultByteGenerator.java */
/* JADX INFO: loaded from: classes.dex */
public class c implements a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final SecureRandom f7678a = new SecureRandom();

    @Override // i.b.j.a
    public byte[] a(int i2) {
        byte[] bArr = new byte[i2];
        this.f7678a.nextBytes(bArr);
        return bArr;
    }
}
