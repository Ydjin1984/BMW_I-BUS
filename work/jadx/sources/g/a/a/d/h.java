package g.a.a.d;

import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: compiled from: ZipInputStream.java */
/* JADX INFO: loaded from: classes.dex */
public class h extends InputStream {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private a f7419b;

    public h(a aVar) {
        this.f7419b = aVar;
    }

    public void a(boolean z) throws IOException {
        try {
            this.f7419b.close();
            if (z || this.f7419b.a() == null) {
                return;
            }
            this.f7419b.a().b();
        } catch (g.a.a.c.a e2) {
            throw new IOException(e2.getMessage());
        }
    }

    @Override // java.io.InputStream
    public int available() {
        return this.f7419b.available();
    }

    @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        a(false);
    }

    @Override // java.io.InputStream
    public int read() {
        int i2 = this.f7419b.read();
        if (i2 != -1) {
            this.f7419b.a().u(i2);
        }
        return i2;
    }

    @Override // java.io.InputStream
    public long skip(long j) {
        return this.f7419b.skip(j);
    }

    @Override // java.io.InputStream
    public int read(byte[] bArr) {
        return read(bArr, 0, bArr.length);
    }

    @Override // java.io.InputStream
    public int read(byte[] bArr, int i2, int i3) throws IOException {
        int i4 = this.f7419b.read(bArr, i2, i3);
        if (i4 > 0 && this.f7419b.a() != null) {
            this.f7419b.a().v(bArr, i2, i4);
        }
        return i4;
    }
}
