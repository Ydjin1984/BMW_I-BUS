package g.a.a.b;

import java.util.Arrays;

/* JADX INFO: compiled from: AESDecrypter.java */
/* JADX INFO: loaded from: classes.dex */
public class a implements c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private g.a.a.e.g f7352a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private g.a.a.b.h.a f7353b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private g.a.a.b.e.a f7354c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f7356e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f7357f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f7358g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private byte[] f7359h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private byte[] f7360i;
    private byte[] j;
    private byte[] k;
    private byte[] m;
    private byte[] n;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final int f7355d = 2;
    private int l = 1;
    private int o = 0;

    public a(g.a.a.e.g gVar, byte[] bArr, byte[] bArr2) throws g.a.a.c.a {
        if (gVar == null) {
            throw new g.a.a.c.a("one of the input parameters is null in AESDecryptor Constructor");
        }
        this.f7352a = gVar;
        this.k = null;
        this.m = new byte[16];
        this.n = new byte[16];
        g(bArr, bArr2);
    }

    private byte[] b(byte[] bArr, char[] cArr) throws g.a.a.c.a {
        try {
            return new g.a.a.b.e.b(new g.a.a.b.e.c("HmacSHA1", "ISO-8859-1", bArr, 1000)).f(cArr, this.f7356e + this.f7357f + 2);
        } catch (Exception e2) {
            throw new g.a.a.c.a(e2);
        }
    }

    private void g(byte[] bArr, byte[] bArr2) throws g.a.a.c.a {
        g.a.a.e.g gVar = this.f7352a;
        if (gVar == null) {
            throw new g.a.a.c.a("invalid file header in init method of AESDecryptor");
        }
        g.a.a.e.a aVarA = gVar.a();
        if (aVarA == null) {
            throw new g.a.a.c.a("invalid aes extra data record - in init method of AESDecryptor");
        }
        int iA = aVarA.a();
        if (iA == 1) {
            this.f7356e = 16;
            this.f7357f = 16;
            this.f7358g = 8;
        } else if (iA == 2) {
            this.f7356e = 24;
            this.f7357f = 24;
            this.f7358g = 12;
        } else {
            if (iA != 3) {
                StringBuffer stringBuffer = new StringBuffer("invalid aes key strength for file: ");
                stringBuffer.append(this.f7352a.h());
                throw new g.a.a.c.a(stringBuffer.toString());
            }
            this.f7356e = 32;
            this.f7357f = 32;
            this.f7358g = 16;
        }
        if (this.f7352a.m() == null || this.f7352a.m().length <= 0) {
            throw new g.a.a.c.a("empty or null password provided for AES Decryptor");
        }
        byte[] bArrB = b(bArr, this.f7352a.m());
        if (bArrB != null) {
            int length = bArrB.length;
            int i2 = this.f7356e;
            int i3 = this.f7357f;
            if (length == i2 + i3 + 2) {
                byte[] bArr3 = new byte[i2];
                this.f7359h = bArr3;
                this.f7360i = new byte[i3];
                this.j = new byte[2];
                System.arraycopy(bArrB, 0, bArr3, 0, i2);
                System.arraycopy(bArrB, this.f7356e, this.f7360i, 0, this.f7357f);
                System.arraycopy(bArrB, this.f7356e + this.f7357f, this.j, 0, 2);
                byte[] bArr4 = this.j;
                if (bArr4 == null) {
                    throw new g.a.a.c.a("invalid derived password verifier for AES");
                }
                if (!Arrays.equals(bArr2, bArr4)) {
                    StringBuffer stringBuffer2 = new StringBuffer("Wrong Password for file: ");
                    stringBuffer2.append(this.f7352a.h());
                    throw new g.a.a.c.a(stringBuffer2.toString(), 5);
                }
                this.f7353b = new g.a.a.b.h.a(this.f7359h);
                g.a.a.b.e.a aVar = new g.a.a.b.e.a("HmacSHA1");
                this.f7354c = aVar;
                aVar.c(this.f7360i);
                return;
            }
        }
        throw new g.a.a.c.a("invalid derived key");
    }

    @Override // g.a.a.b.c
    public int a(byte[] bArr, int i2, int i3) throws g.a.a.c.a {
        if (this.f7353b == null) {
            throw new g.a.a.c.a("AES not initialized properly");
        }
        int i4 = i2;
        while (true) {
            int i5 = i2 + i3;
            if (i4 >= i5) {
                return i3;
            }
            int i6 = i4 + 16;
            int i7 = i6 <= i5 ? 16 : i5 - i4;
            try {
                this.o = i7;
                this.f7354c.e(bArr, i4, i7);
                g.a.a.h.d.d(this.m, this.l, 16);
                this.f7353b.e(this.m, this.n);
                for (int i8 = 0; i8 < this.o; i8++) {
                    int i9 = i4 + i8;
                    bArr[i9] = (byte) (bArr[i9] ^ this.n[i8]);
                }
                this.l++;
                i4 = i6;
            } catch (g.a.a.c.a e2) {
                throw e2;
            } catch (Exception e3) {
                throw new g.a.a.c.a(e3);
            }
        }
    }

    public byte[] c() {
        return this.f7354c.d();
    }

    public int d() {
        return 2;
    }

    public int e() {
        return this.f7358g;
    }

    public byte[] f() {
        return this.k;
    }

    public void h(byte[] bArr) {
        this.k = bArr;
    }
}
