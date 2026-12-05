package i.b.a.c.a.a.a.a;

import i.b.j.j;
import java.util.Arrays;

/* JADX INFO: compiled from: BaseNCodec.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected final byte f7552a = 61;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final int f7553b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final int f7554c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected final int f7555d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final int f7556e;

    /* JADX INFO: compiled from: BaseNCodec.java */
    static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int f7557a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        long f7558b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        byte[] f7559c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f7560d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        int f7561e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        boolean f7562f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        int f7563g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        int f7564h;

        a() {
        }

        public String toString() {
            return String.format("%s[buffer=%s, currentLinePos=%s, eof=%s, ibitWorkArea=%s, lbitWorkArea=%s, modulus=%s, pos=%s, readPos=%s]", a.class.getSimpleName(), Arrays.toString(this.f7559c), Integer.valueOf(this.f7563g), Boolean.valueOf(this.f7562f), Integer.valueOf(this.f7557a), Long.valueOf(this.f7558b), Integer.valueOf(this.f7564h), Integer.valueOf(this.f7560d), Integer.valueOf(this.f7561e));
        }
    }

    protected b(int i2, int i3, int i4, int i5) {
        this.f7553b = i2;
        this.f7554c = i3;
        this.f7555d = i4 > 0 && i5 > 0 ? (i4 / i3) * i3 : 0;
        this.f7556e = i5;
    }

    private byte[] m(a aVar) {
        byte[] bArr = aVar.f7559c;
        if (bArr == null) {
            aVar.f7559c = new byte[j()];
            aVar.f7560d = 0;
            aVar.f7561e = 0;
        } else {
            byte[] bArr2 = new byte[bArr.length * 2];
            System.arraycopy(bArr, 0, bArr2, 0, bArr.length);
            aVar.f7559c = bArr2;
        }
        return aVar.f7559c;
    }

    int a(a aVar) {
        if (aVar.f7559c != null) {
            return aVar.f7560d - aVar.f7561e;
        }
        return 0;
    }

    protected boolean b(byte[] bArr) {
        if (bArr == null) {
            return false;
        }
        for (byte b2 : bArr) {
            if (61 == b2 || k(b2)) {
                return true;
            }
        }
        return false;
    }

    abstract void c(byte[] bArr, int i2, int i3, a aVar);

    public byte[] d(String str) {
        return e(j.c(str));
    }

    public byte[] e(byte[] bArr) {
        if (bArr == null || bArr.length == 0) {
            return bArr;
        }
        a aVar = new a();
        c(bArr, 0, bArr.length, aVar);
        c(bArr, 0, -1, aVar);
        int i2 = aVar.f7560d;
        byte[] bArr2 = new byte[i2];
        l(bArr2, 0, i2, aVar);
        return bArr2;
    }

    abstract void f(byte[] bArr, int i2, int i3, a aVar);

    public byte[] g(byte[] bArr) {
        if (bArr == null || bArr.length == 0) {
            return bArr;
        }
        a aVar = new a();
        f(bArr, 0, bArr.length, aVar);
        f(bArr, 0, -1, aVar);
        int i2 = aVar.f7560d - aVar.f7561e;
        byte[] bArr2 = new byte[i2];
        l(bArr2, 0, i2, aVar);
        return bArr2;
    }

    public String h(byte[] bArr) {
        return j.f(g(bArr));
    }

    protected byte[] i(int i2, a aVar) {
        byte[] bArr = aVar.f7559c;
        return (bArr == null || bArr.length < aVar.f7560d + i2) ? m(aVar) : bArr;
    }

    protected int j() {
        return 8192;
    }

    protected abstract boolean k(byte b2);

    int l(byte[] bArr, int i2, int i3, a aVar) {
        if (aVar.f7559c == null) {
            return aVar.f7562f ? -1 : 0;
        }
        int iMin = Math.min(a(aVar), i3);
        System.arraycopy(aVar.f7559c, aVar.f7561e, bArr, i2, iMin);
        int i4 = aVar.f7561e + iMin;
        aVar.f7561e = i4;
        if (i4 >= aVar.f7560d) {
            aVar.f7559c = null;
        }
        return iMin;
    }
}
