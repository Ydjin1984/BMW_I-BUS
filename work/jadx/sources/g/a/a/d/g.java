package g.a.a.d;

import java.io.File;
import java.io.IOException;
import java.io.OutputStream;
import java.io.RandomAccessFile;

/* JADX INFO: compiled from: SplitOutputStream.java */
/* JADX INFO: loaded from: classes.dex */
public class g extends OutputStream {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private RandomAccessFile f7413b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private long f7414c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private File f7415d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private File f7416e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f7417f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private long f7418g;

    public g(File file) {
        this(file, -1L);
    }

    private boolean f(byte[] bArr) {
        if (bArr != null && bArr.length >= 4) {
            int iE = g.a.a.h.d.e(bArr, 0);
            long[] jArrJ = g.a.a.h.e.j();
            if (jArrJ != null && jArrJ.length > 0) {
                for (int i2 = 0; i2 < jArrJ.length; i2++) {
                    if (jArrJ[i2] != 134695760 && jArrJ[i2] == iE) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    private void i() throws IOException {
        String string;
        File file;
        try {
            String strU = g.a.a.h.e.u(this.f7416e.getName());
            String absolutePath = this.f7415d.getAbsolutePath();
            if (this.f7416e.getParent() == null) {
                string = "";
            } else {
                StringBuffer stringBuffer = new StringBuffer(String.valueOf(this.f7416e.getParent()));
                stringBuffer.append(System.getProperty("file.separator"));
                string = stringBuffer.toString();
            }
            if (this.f7417f < 9) {
                StringBuffer stringBuffer2 = new StringBuffer(String.valueOf(string));
                stringBuffer2.append(strU);
                stringBuffer2.append(".z0");
                stringBuffer2.append(this.f7417f + 1);
                file = new File(stringBuffer2.toString());
            } else {
                StringBuffer stringBuffer3 = new StringBuffer(String.valueOf(string));
                stringBuffer3.append(strU);
                stringBuffer3.append(".z");
                stringBuffer3.append(this.f7417f + 1);
                file = new File(stringBuffer3.toString());
            }
            this.f7413b.close();
            if (file.exists()) {
                StringBuffer stringBuffer4 = new StringBuffer("split file: ");
                stringBuffer4.append(file.getName());
                stringBuffer4.append(" already exists in the current directory, cannot rename this file");
                throw new IOException(stringBuffer4.toString());
            }
            if (!this.f7415d.renameTo(file)) {
                throw new IOException("cannot rename newly created split file");
            }
            this.f7415d = new File(absolutePath);
            this.f7413b = new RandomAccessFile(this.f7415d, "rw");
            this.f7417f++;
        } catch (g.a.a.c.a e2) {
            throw new IOException(e2.getMessage());
        }
    }

    public boolean a(int i2) throws g.a.a.c.a {
        if (i2 < 0) {
            throw new g.a.a.c.a("negative buffersize for checkBuffSizeAndStartNextSplitFile");
        }
        if (e(i2)) {
            return false;
        }
        try {
            i();
            this.f7418g = 0L;
            return true;
        } catch (IOException e2) {
            throw new g.a.a.c.a(e2);
        }
    }

    public int b() {
        return this.f7417f;
    }

    public long c() {
        return this.f7413b.getFilePointer();
    }

    @Override // java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        RandomAccessFile randomAccessFile = this.f7413b;
        if (randomAccessFile != null) {
            randomAccessFile.close();
        }
    }

    public long d() {
        return this.f7414c;
    }

    public boolean e(int i2) throws g.a.a.c.a {
        if (i2 < 0) {
            throw new g.a.a.c.a("negative buffersize for isBuffSizeFitForCurrSplitFile");
        }
        long j = this.f7414c;
        return j < 65536 || this.f7418g + ((long) i2) <= j;
    }

    @Override // java.io.OutputStream, java.io.Flushable
    public void flush() {
    }

    public boolean g() {
        return this.f7414c != -1;
    }

    public void h(long j) throws IOException {
        this.f7413b.seek(j);
    }

    @Override // java.io.OutputStream
    public void write(int i2) throws IOException {
        write(new byte[]{(byte) i2}, 0, 1);
    }

    public g(File file, long j) throws g.a.a.c.a {
        if (j >= 0 && j < 65536) {
            throw new g.a.a.c.a("split length less than minimum allowed split length of 65536 Bytes");
        }
        this.f7413b = new RandomAccessFile(file, "rw");
        this.f7414c = j;
        this.f7416e = file;
        this.f7415d = file;
        this.f7417f = 0;
        this.f7418g = 0L;
    }

    @Override // java.io.OutputStream
    public void write(byte[] bArr) throws IOException {
        write(bArr, 0, bArr.length);
    }

    @Override // java.io.OutputStream
    public void write(byte[] bArr, int i2, int i3) throws IOException {
        if (i3 <= 0) {
            return;
        }
        long j = this.f7414c;
        if (j == -1) {
            this.f7413b.write(bArr, i2, i3);
            this.f7418g += (long) i3;
            return;
        }
        if (j >= 65536) {
            long j2 = this.f7418g;
            if (j2 >= j) {
                i();
                this.f7413b.write(bArr, i2, i3);
                this.f7418g = i3;
                return;
            }
            long j3 = i3;
            if (j2 + j3 > j) {
                if (f(bArr)) {
                    i();
                    this.f7413b.write(bArr, i2, i3);
                    this.f7418g = j3;
                    return;
                }
                this.f7413b.write(bArr, i2, (int) (this.f7414c - this.f7418g));
                i();
                RandomAccessFile randomAccessFile = this.f7413b;
                long j4 = this.f7414c;
                long j5 = this.f7418g;
                randomAccessFile.write(bArr, i2 + ((int) (j4 - j5)), (int) (j3 - (j4 - j5)));
                this.f7418g = j3 - (this.f7414c - this.f7418g);
                return;
            }
            this.f7413b.write(bArr, i2, i3);
            this.f7418g += j3;
            return;
        }
        throw new IOException("split length less than minimum allowed split length of 65536 Bytes");
    }
}
