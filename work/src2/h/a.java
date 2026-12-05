package h;

import e.t.d.i;

/* JADX INFO: compiled from: -Platform.kt */
/* JADX INFO: loaded from: classes.dex */
public final class a {
    public static final void a(byte[] bArr, int i2, byte[] bArr2, int i3, int i4) {
        i.g(bArr, "src");
        i.g(bArr2, "dest");
        System.arraycopy(bArr, i2, bArr2, i3, i4);
    }

    public static final String b(byte[] bArr) {
        i.g(bArr, "$receiver");
        return new String(bArr, e.y.c.f7317b);
    }
}
