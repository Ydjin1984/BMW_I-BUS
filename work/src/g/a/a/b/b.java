package g.a.a.b;

import java.util.Random;

/* JADX INFO: compiled from: AESEncrpyter.java */
/* JADX INFO: loaded from: classes.dex */
public class b implements d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private char[] f7361a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f7362b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private g.a.a.b.h.a f7363c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private g.a.a.b.e.a f7364d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f7365e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f7366f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f7367g;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private byte[] f7369i;
    private byte[] j;
    private byte[] k;
    private byte[] l;
    private boolean m;
    private byte[] p;
    private byte[] q;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final int f7368h = 2;
    private int n = 1;
    private int o = 0;

    public b(char[] cArr, int i2) throws g.a.a.c.a {
        if (cArr == null || cArr.length == 0) {
            throw new g.a.a.c.a("input password is empty or null in AES encrypter constructor");
        }
        if (i2 != 1 && i2 != 3) {
            throw new g.a.a.c.a("Invalid key strength in AES encrypter constructor");
        }
        this.f7361a = cArr;
        this.f7362b = i2;
        this.m = false;
        this.q = new byte[16];
        this.p = new byte[16];
        g();
    }

    private byte[] b(byte[] bArr, char[] cArr) throws g.a.a.c.a {
        try {
            return new g.a.a.b.e.b(new g.a.a.b.e.c("HmacSHA1", "ISO-8859-1", bArr, 1000)).f(cArr, this.f7365e + this.f7366f + 2);
        } catch (Exception e2) {
            throw new g.a.a.c.a(e2);
        }
    }

    private static byte[] c(int i2) throws g.a.a.c.a {
        if (i2 != 8 && i2 != 16) {
            throw new g.a.a.c.a("invalid salt size, cannot generate salt");
        }
        int i3 = i2 == 8 ? 2 : 0;
        if (i2 == 16) {
            i3 = 4;
        }
        byte[] bArr = new byte[i2];
        for (int i4 = 0; i4 < i3; i4++) {
            int iNextInt = new Random().nextInt();
            int i5 = i4 * 4;
            bArr[i5 + 0] = (byte) (iNextInt >> 24);
            bArr[i5 + 1] = (byte) (iNextInt >> 16);
            bArr[i5 + 2] = (byte) (iNextInt >> 8);
            bArr[i5 + 3] = (byte) iNextInt;
        }
        return bArr;
    }

    private void g() throws g.a.a.c.a {
        int i2 = this.f7362b;
        if (i2 == 1) {
            this.f7365e = 16;
            this.f7366f = 16;
            this.f7367g = 8;
        } else {
            if (i2 != 3) {
                throw new g.a.a.c.a("invalid aes key strength, cannot determine key sizes");
            }
            this.f7365e = 32;
            this.f7366f = 32;
            this.f7367g = 16;
        }
        byte[] bArrC = c(this.f7367g);
        this.l = bArrC;
        byte[] bArrB = b(bArrC, this.f7361a);
        if (bArrB != null) {
            int length = bArrB.length;
            int i3 = this.f7365e;
            int i4 = this.f7366f;
            if (length == i3 + i4 + 2) {
                byte[] bArr = new byte[i3];
                this.f7369i = bArr;
                this.j = new byte[i4];
                this.k = new byte[2];
                System.arraycopy(bArrB, 0, bArr, 0, i3);
                System.arraycopy(bArrB, this.f7365e, this.j, 0, this.f7366f);
                System.arraycopy(bArrB, this.f7365e + this.f7366f, this.k, 0, 2);
                this.f7363c = new g.a.a.b.h.a(this.f7369i);
                g.a.a.b.e.a aVar = new g.a.a.b.e.a("HmacSHA1");
                this.f7364d = aVar;
                aVar.c(this.j);
                return;
            }
        }
        throw new g.a.a.c.a("invalid key generated, cannot decrypt file");
    }

    @Override // g.a.a.b.d
    public int a(byte[] bArr, int i2, int i3) throws g.a.a.c.a {
        int i4;
        if (this.m) {
            throw new g.a.a.c.a("AES Encrypter is in finished state (A non 16 byte block has already been passed to encrypter)");
        }
        if (i3 % 16 != 0) {
            this.m = true;
        }
        int i5 = i2;
        while (true) {
            int i6 = i2 + i3;
            if (i5 >= i6) {
                return i3;
            }
            int i7 = i5 + 16;
            this.o = i7 <= i6 ? 16 : i6 - i5;
            g.a.a.h.d.d(this.p, this.n, 16);
            this.f7363c.e(this.p, this.q);
            int i8 = 0;
            while (true) {
                i4 = this.o;
                if (i8 >= i4) {
                    break;
                }
                int i9 = i5 + i8;
                bArr[i9] = (byte) (bArr[i9] ^ this.q[i8]);
                i8++;
            }
            this.f7364d.e(bArr, i5, i4);
            this.n++;
            i5 = i7;
        }
    }

    public byte[] d() {
        return this.k;
    }

    public byte[] e() {
        byte[] bArr = new byte[10];
        System.arraycopy(this.f7364d.d(), 0, bArr, 0, 10);
        return bArr;
    }

    public byte[] f() {
        return this.l;
    }
}
