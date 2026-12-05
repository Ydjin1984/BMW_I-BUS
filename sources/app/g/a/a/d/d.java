package g.a.a.d;

import g.a.a.e.l;
import g.a.a.e.m;
import java.io.File;
import java.io.IOException;
import java.io.OutputStream;
import java.util.zip.Deflater;

/* JADX INFO: compiled from: DeflaterOutputStream.java */
/* JADX INFO: loaded from: classes.dex */
public class d extends c {
    private byte[] o;
    protected Deflater p;
    private boolean q;

    public d(OutputStream outputStream, l lVar) {
        super(outputStream, lVar);
        this.p = new Deflater();
        this.o = new byte[4096];
        this.q = false;
    }

    private void n() throws IOException {
        Deflater deflater = this.p;
        byte[] bArr = this.o;
        int iDeflate = deflater.deflate(bArr, 0, bArr.length);
        if (iDeflate > 0) {
            if (this.p.finished()) {
                if (iDeflate == 4) {
                    return;
                }
                if (iDeflate < 4) {
                    d(4 - iDeflate);
                    return;
                }
                iDeflate -= 4;
            }
            if (this.q) {
                super.write(this.o, 0, iDeflate);
            } else {
                super.write(this.o, 2, iDeflate - 2);
                this.q = true;
            }
        }
    }

    @Override // g.a.a.d.c
    public void a() throws g.a.a.c.a, IOException {
        if (this.f7402g.c() == 8) {
            if (!this.p.finished()) {
                this.p.finish();
                while (!this.p.finished()) {
                    n();
                }
            }
            this.q = false;
        }
        super.a();
    }

    @Override // g.a.a.d.c
    public void f() {
        super.f();
    }

    @Override // g.a.a.d.c
    public void l(File file, m mVar) throws g.a.a.c.a {
        super.l(file, mVar);
        if (mVar.c() == 8) {
            this.p.reset();
            if ((mVar.b() < 0 || mVar.b() > 9) && mVar.b() != -1) {
                throw new g.a.a.c.a("invalid compression level for deflater. compression level should be in the range of 0-9");
            }
            this.p.setLevel(mVar.b());
        }
    }

    @Override // g.a.a.d.c, java.io.OutputStream
    public void write(byte[] bArr, int i2, int i3) throws IOException {
        if (this.f7402g.c() != 8) {
            super.write(bArr, i2, i3);
            return;
        }
        this.p.setInput(bArr, i2, i3);
        while (!this.p.needsInput()) {
            n();
        }
    }
}
