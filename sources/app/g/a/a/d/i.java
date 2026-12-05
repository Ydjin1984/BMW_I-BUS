package g.a.a.d;

import g.a.a.e.l;
import java.io.IOException;
import java.io.OutputStream;

/* JADX INFO: compiled from: ZipOutputStream.java */
/* JADX INFO: loaded from: classes.dex */
public class i extends d {
    public i(OutputStream outputStream, l lVar) {
        super(outputStream, lVar);
    }

    @Override // java.io.OutputStream
    public void write(int i2) throws IOException {
        write(new byte[]{(byte) i2}, 0, 1);
    }

    @Override // java.io.OutputStream
    public void write(byte[] bArr) throws IOException {
        write(bArr, 0, bArr.length);
    }

    @Override // g.a.a.d.d, g.a.a.d.c, java.io.OutputStream
    public void write(byte[] bArr, int i2, int i3) throws IOException {
        this.j.update(bArr, i2, i3);
        m(i3);
        super.write(bArr, i2, i3);
    }
}
