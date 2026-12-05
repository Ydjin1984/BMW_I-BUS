package g.a.a.d;

import java.io.IOException;
import java.io.RandomAccessFile;

/* JADX INFO: compiled from: PartInputStream.java */
/* JADX INFO: loaded from: classes.dex */
public class f extends a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private RandomAccessFile f7405b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private long f7407d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private g.a.a.g.c f7408e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private g.a.a.b.c f7409f;
    private boolean j;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private byte[] f7410g = new byte[1];

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private byte[] f7411h = new byte[16];

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f7412i = 0;
    private int k = -1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private long f7406c = 0;

    public f(RandomAccessFile randomAccessFile, long j, long j2, g.a.a.g.c cVar) {
        this.j = false;
        this.f7405b = randomAccessFile;
        this.f7408e = cVar;
        this.f7409f = cVar.i();
        this.f7407d = j2;
        this.j = cVar.j().x() && cVar.j().h() == 99;
    }

    @Override // g.a.a.d.a
    public g.a.a.g.c a() {
        return this.f7408e;
    }

    @Override // g.a.a.d.a, java.io.InputStream
    public int available() {
        long j = this.f7407d - this.f7406c;
        if (j > 2147483647L) {
            return Integer.MAX_VALUE;
        }
        return (int) j;
    }

    protected void b() {
        g.a.a.b.c cVar;
        if (this.j && (cVar = this.f7409f) != null && (cVar instanceof g.a.a.b.a) && ((g.a.a.b.a) cVar).f() == null) {
            byte[] bArr = new byte[10];
            int i2 = this.f7405b.read(bArr);
            if (i2 != 10) {
                if (!this.f7408e.p().i()) {
                    throw new IOException("Error occured while reading stored AES authentication bytes");
                }
                this.f7405b.close();
                RandomAccessFile randomAccessFileS = this.f7408e.s();
                this.f7405b = randomAccessFileS;
                randomAccessFileS.read(bArr, i2, 10 - i2);
            }
            ((g.a.a.b.a) this.f7408e.i()).h(bArr);
        }
    }

    @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        this.f7405b.close();
    }

    @Override // g.a.a.d.a, java.io.InputStream
    public int read() {
        if (this.f7406c >= this.f7407d) {
            return -1;
        }
        if (!this.j) {
            if (read(this.f7410g, 0, 1) == -1) {
                return -1;
            }
            return this.f7410g[0] & 255;
        }
        int i2 = this.f7412i;
        if (i2 == 0 || i2 == 16) {
            if (read(this.f7411h) == -1) {
                return -1;
            }
            this.f7412i = 0;
        }
        byte[] bArr = this.f7411h;
        int i3 = this.f7412i;
        this.f7412i = i3 + 1;
        return bArr[i3] & 255;
    }

    @Override // java.io.InputStream
    public long skip(long j) {
        if (j < 0) {
            throw new IllegalArgumentException();
        }
        long j2 = this.f7407d;
        long j3 = this.f7406c;
        if (j > j2 - j3) {
            j = j2 - j3;
        }
        this.f7406c = j3 + j;
        return j;
    }

    @Override // java.io.InputStream
    public int read(byte[] bArr) {
        return read(bArr, 0, bArr.length);
    }

    @Override // java.io.InputStream
    public int read(byte[] bArr, int i2, int i3) {
        int i4;
        long j = i3;
        long j2 = this.f7407d;
        long j3 = this.f7406c;
        if (j > j2 - j3 && (i3 = (int) (j2 - j3)) == 0) {
            b();
            return -1;
        }
        if ((this.f7408e.i() instanceof g.a.a.b.a) && this.f7406c + ((long) i3) < this.f7407d && (i4 = i3 % 16) != 0) {
            i3 -= i4;
        }
        synchronized (this.f7405b) {
            int i5 = this.f7405b.read(bArr, i2, i3);
            this.k = i5;
            if (i5 < i3 && this.f7408e.p().i()) {
                this.f7405b.close();
                RandomAccessFile randomAccessFileS = this.f7408e.s();
                this.f7405b = randomAccessFileS;
                if (this.k < 0) {
                    this.k = 0;
                }
                int i6 = this.k;
                int i7 = randomAccessFileS.read(bArr, i6, i3 - i6);
                if (i7 > 0) {
                    this.k += i7;
                }
            }
        }
        int i8 = this.k;
        if (i8 > 0) {
            g.a.a.b.c cVar = this.f7409f;
            if (cVar != null) {
                try {
                    cVar.a(bArr, i2, i8);
                } catch (g.a.a.c.a e2) {
                    throw new IOException(e2.getMessage());
                }
            }
            this.f7406c += (long) this.k;
        }
        if (this.f7406c >= this.f7407d) {
            b();
        }
        return this.k;
    }
}
