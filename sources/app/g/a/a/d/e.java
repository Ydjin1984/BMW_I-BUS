package g.a.a.d;

import java.io.EOFException;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.util.Objects;
import java.util.zip.DataFormatException;
import java.util.zip.Inflater;

/* JADX INFO: compiled from: InflaterInputStream.java */
/* JADX INFO: loaded from: classes.dex */
public class e extends f {
    private Inflater l;
    private byte[] m;
    private byte[] n;
    private g.a.a.g.c o;
    private long p;
    private long q;

    public e(RandomAccessFile randomAccessFile, long j, long j2, g.a.a.g.c cVar) {
        super(randomAccessFile, j, j2, cVar);
        this.n = new byte[1];
        this.l = new Inflater(true);
        this.m = new byte[4096];
        this.o = cVar;
        this.p = 0L;
        this.q = cVar.j().s();
    }

    private void c() throws EOFException {
        byte[] bArr = this.m;
        int i2 = super.read(bArr, 0, bArr.length);
        if (i2 == -1) {
            throw new EOFException("Unexpected end of ZLIB input stream");
        }
        this.l.setInput(this.m, 0, i2);
    }

    private void d() {
        while (super.read(new byte[1024], 0, 1024) != -1) {
        }
        b();
    }

    @Override // g.a.a.d.f, g.a.a.d.a
    public g.a.a.g.c a() {
        return super.a();
    }

    @Override // g.a.a.d.f, g.a.a.d.a, java.io.InputStream
    public int available() {
        return !this.l.finished() ? 1 : 0;
    }

    @Override // g.a.a.d.f, java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        this.l.end();
        super.close();
    }

    @Override // g.a.a.d.f, g.a.a.d.a, java.io.InputStream
    public int read() {
        if (read(this.n, 0, 1) == -1) {
            return -1;
        }
        return this.n[0] & 255;
    }

    @Override // g.a.a.d.f, java.io.InputStream
    public long skip(long j) throws IOException {
        if (j < 0) {
            throw new IllegalArgumentException("negative skip length");
        }
        int iMin = (int) Math.min(j, 2147483647L);
        byte[] bArr = new byte[512];
        int i2 = 0;
        while (i2 < iMin) {
            int i3 = iMin - i2;
            if (i3 > 512) {
                i3 = 512;
            }
            int i4 = read(bArr, 0, i3);
            if (i4 == -1) {
                break;
            }
            i2 += i4;
        }
        return i2;
    }

    @Override // g.a.a.d.f, java.io.InputStream
    public int read(byte[] bArr) {
        Objects.requireNonNull(bArr, "input buffer is null");
        return read(bArr, 0, bArr.length);
    }

    @Override // g.a.a.d.f, java.io.InputStream
    public int read(byte[] bArr, int i2, int i3) throws IOException {
        Objects.requireNonNull(bArr, "input buffer is null");
        if (i2 < 0 || i3 < 0 || i3 > bArr.length - i2) {
            throw new IndexOutOfBoundsException();
        }
        if (i3 == 0) {
            return 0;
        }
        try {
            if (this.p >= this.q) {
                d();
                return -1;
            }
            while (true) {
                int iInflate = this.l.inflate(bArr, i2, i3);
                if (iInflate != 0) {
                    this.p += (long) iInflate;
                    return iInflate;
                }
                if (!this.l.finished() && !this.l.needsDictionary()) {
                    if (this.l.needsInput()) {
                        c();
                    }
                }
                d();
                return -1;
            }
        } catch (DataFormatException e2) {
            String message = e2.getMessage() != null ? e2.getMessage() : "Invalid ZLIB data format";
            g.a.a.g.c cVar = this.o;
            if (cVar != null && cVar.l().q() && this.o.l().e() == 0) {
                StringBuffer stringBuffer = new StringBuffer(String.valueOf(message));
                stringBuffer.append(" - Wrong Password?");
                message = stringBuffer.toString();
            }
            throw new IOException(message);
        }
    }
}
