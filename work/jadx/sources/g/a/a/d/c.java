package g.a.a.d;

import g.a.a.e.l;
import g.a.a.e.m;
import java.io.File;
import java.io.IOException;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.zip.CRC32;

/* JADX INFO: compiled from: CipherOutputStream.java */
/* JADX INFO: loaded from: classes.dex */
public class c extends b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected OutputStream f7397b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private File f7398c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected g.a.a.e.f f7399d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected g.a.a.e.g f7400e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private g.a.a.b.d f7401f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected m f7402g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected l f7403h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private long f7404i;
    protected CRC32 j;
    private long k;
    private byte[] l;
    private int m;
    private long n;

    public c(OutputStream outputStream, l lVar) {
        this.f7397b = outputStream;
        k(lVar);
        this.j = new CRC32();
        this.f7404i = 0L;
        this.k = 0L;
        this.l = new byte[16];
        this.m = 0;
        this.n = 0L;
    }

    private void b() throws g.a.a.c.a {
        String strT;
        int i2;
        g.a.a.e.f fVar = new g.a.a.e.f();
        this.f7399d = fVar;
        fVar.V(33639248);
        this.f7399d.X(20);
        this.f7399d.Y(20);
        if (this.f7402g.k() && this.f7402g.e() == 99) {
            this.f7399d.B(99);
            this.f7399d.z(g(this.f7402g));
        } else {
            this.f7399d.B(this.f7402g.c());
        }
        if (this.f7402g.k()) {
            this.f7399d.H(true);
            this.f7399d.I(this.f7402g.e());
        }
        if (this.f7402g.l()) {
            this.f7399d.S((int) g.a.a.h.e.w(System.currentTimeMillis()));
            if (!g.a.a.h.e.v(this.f7402g.f())) {
                throw new g.a.a.c.a("fileNameInZip is null or empty");
            }
            strT = this.f7402g.f();
        } else {
            this.f7399d.S((int) g.a.a.h.e.w(g.a.a.h.e.s(this.f7398c, this.f7402g.j())));
            this.f7399d.W(this.f7398c.length());
            strT = g.a.a.h.e.t(this.f7398c.getAbsolutePath(), this.f7402g.h(), this.f7402g.d());
        }
        if (!g.a.a.h.e.v(strT)) {
            throw new g.a.a.c.a("fileName is null or empty. unable to create file header");
        }
        this.f7399d.N(strT);
        if (g.a.a.h.e.v(this.f7403h.c())) {
            this.f7399d.O(g.a.a.h.e.m(strT, this.f7403h.c()));
        } else {
            this.f7399d.O(g.a.a.h.e.l(strT));
        }
        OutputStream outputStream = this.f7397b;
        if (outputStream instanceof g) {
            this.f7399d.G(((g) outputStream).b());
        } else {
            this.f7399d.G(0);
        }
        byte[] bArr = new byte[4];
        bArr[0] = (byte) (!this.f7402g.l() ? i(this.f7398c) : 0);
        this.f7399d.J(bArr);
        if (this.f7402g.l()) {
            this.f7399d.F(strT.endsWith("/") || strT.endsWith("\\"));
        } else {
            this.f7399d.F(this.f7398c.isDirectory());
        }
        if (this.f7399d.w()) {
            this.f7399d.A(0L);
            this.f7399d.W(0L);
        } else if (!this.f7402g.l()) {
            long jP = g.a.a.h.e.p(this.f7398c);
            if (this.f7402g.c() != 0) {
                this.f7399d.A(0L);
            } else if (this.f7402g.e() == 0) {
                this.f7399d.A(12 + jP);
            } else if (this.f7402g.e() == 99) {
                int iA = this.f7402g.a();
                if (iA == 1) {
                    i2 = 8;
                } else {
                    if (iA != 3) {
                        throw new g.a.a.c.a("invalid aes key strength, cannot determine key sizes");
                    }
                    i2 = 16;
                }
                this.f7399d.A(((long) i2) + jP + 10 + 2);
            } else {
                this.f7399d.A(0L);
            }
            this.f7399d.W(jP);
        }
        if (this.f7402g.k() && this.f7402g.e() == 0) {
            this.f7399d.C(this.f7402g.i());
        }
        byte[] bArr2 = new byte[2];
        bArr2[0] = g.a.a.h.d.a(h(this.f7399d.x(), this.f7402g.c()));
        boolean zV = g.a.a.h.e.v(this.f7403h.c());
        if (!(zV && this.f7403h.c().equalsIgnoreCase("UTF8")) && (zV || !g.a.a.h.e.h(this.f7399d.l()).equals("UTF8"))) {
            bArr2[1] = 0;
        } else {
            bArr2[1] = 8;
        }
        this.f7399d.Q(bArr2);
    }

    private void c() throws g.a.a.c.a {
        if (this.f7399d == null) {
            throw new g.a.a.c.a("file header is null, cannot create local file header");
        }
        g.a.a.e.g gVar = new g.a.a.e.g();
        this.f7400e = gVar;
        gVar.J(67324752);
        this.f7400e.L(this.f7399d.u());
        this.f7400e.u(this.f7399d.d());
        this.f7400e.G(this.f7399d.o());
        this.f7400e.K(this.f7399d.s());
        this.f7400e.D(this.f7399d.m());
        this.f7400e.C(this.f7399d.l());
        this.f7400e.y(this.f7399d.x());
        this.f7400e.z(this.f7399d.h());
        this.f7400e.s(this.f7399d.b());
        this.f7400e.v(this.f7399d.e());
        this.f7400e.t(this.f7399d.c());
        this.f7400e.F((byte[]) this.f7399d.n().clone());
    }

    private void e(byte[] bArr, int i2, int i3) throws IOException {
        g.a.a.b.d dVar = this.f7401f;
        if (dVar != null) {
            try {
                dVar.a(bArr, i2, i3);
            } catch (g.a.a.c.a e2) {
                throw new IOException(e2.getMessage());
            }
        }
        this.f7397b.write(bArr, i2, i3);
        long j = i3;
        this.f7404i += j;
        this.k += j;
    }

    private g.a.a.e.a g(m mVar) throws g.a.a.c.a {
        if (mVar == null) {
            throw new g.a.a.c.a("zip parameters are null, cannot generate AES Extra Data record");
        }
        g.a.a.e.a aVar = new g.a.a.e.a();
        aVar.j(39169L);
        aVar.i(7);
        aVar.k("AE");
        aVar.l(2);
        if (mVar.a() == 1) {
            aVar.g(1);
        } else {
            if (mVar.a() != 3) {
                throw new g.a.a.c.a("invalid AES key strength, cannot generate AES Extra data record");
            }
            aVar.g(3);
        }
        aVar.h(mVar.c());
        return aVar;
    }

    private int[] h(boolean z, int i2) {
        int[] iArr = new int[8];
        if (z) {
            iArr[0] = 1;
        } else {
            iArr[0] = 0;
        }
        if (i2 != 8) {
            iArr[1] = 0;
            iArr[2] = 0;
        }
        iArr[3] = 1;
        return iArr;
    }

    private int i(File file) throws g.a.a.c.a {
        if (file == null) {
            throw new g.a.a.c.a("input file is null, cannot get file attributes");
        }
        if (!file.exists()) {
            return 0;
        }
        if (file.isDirectory()) {
            return file.isHidden() ? 18 : 16;
        }
        if (!file.canWrite() && file.isHidden()) {
            return 3;
        }
        if (file.canWrite()) {
            return file.isHidden() ? 2 : 0;
        }
        return 1;
    }

    private void j() throws g.a.a.c.a {
        if (!this.f7402g.k()) {
            this.f7401f = null;
            return;
        }
        int iE = this.f7402g.e();
        if (iE == 0) {
            this.f7401f = new g.a.a.b.g(this.f7402g.g(), (this.f7400e.k() & 65535) << 16);
        } else {
            if (iE != 99) {
                throw new g.a.a.c.a("invalid encprytion method");
            }
            this.f7401f = new g.a.a.b.b(this.f7402g.g(), this.f7402g.a());
        }
    }

    private void k(l lVar) {
        if (lVar == null) {
            this.f7403h = new l();
        } else {
            this.f7403h = lVar;
        }
        if (this.f7403h.b() == null) {
            this.f7403h.l(new g.a.a.e.d());
        }
        if (this.f7403h.a() == null) {
            this.f7403h.k(new g.a.a.e.b());
        }
        if (this.f7403h.a().a() == null) {
            this.f7403h.a().b(new ArrayList());
        }
        if (this.f7403h.d() == null) {
            this.f7403h.n(new ArrayList());
        }
        OutputStream outputStream = this.f7397b;
        if ((outputStream instanceof g) && ((g) outputStream).g()) {
            this.f7403h.o(true);
            this.f7403h.p(((g) this.f7397b).d());
        }
        this.f7403h.b().p(101010256L);
    }

    public void a() throws g.a.a.c.a, IOException {
        int i2 = this.m;
        if (i2 != 0) {
            e(this.l, 0, i2);
            this.m = 0;
        }
        if (this.f7402g.k() && this.f7402g.e() == 99) {
            g.a.a.b.d dVar = this.f7401f;
            if (!(dVar instanceof g.a.a.b.b)) {
                throw new g.a.a.c.a("invalid encrypter for AES encrypted file");
            }
            this.f7397b.write(((g.a.a.b.b) dVar).e());
            this.k += 10;
            this.f7404i += 10;
        }
        this.f7399d.A(this.k);
        this.f7400e.t(this.k);
        if (this.f7402g.l()) {
            this.f7399d.W(this.n);
            long jO = this.f7400e.o();
            long j = this.n;
            if (jO != j) {
                this.f7400e.K(j);
            }
        }
        long value = this.j.getValue();
        if (this.f7399d.x() && this.f7399d.h() == 99) {
            value = 0;
        }
        if (this.f7402g.k() && this.f7402g.e() == 99) {
            this.f7399d.C(0L);
            this.f7400e.v(0L);
        } else {
            this.f7399d.C(value);
            this.f7400e.v(value);
        }
        this.f7403h.d().add(this.f7400e);
        this.f7403h.a().a().add(this.f7399d);
        this.f7404i += (long) new g.a.a.a.b().h(this.f7400e, this.f7397b);
        this.j.reset();
        this.k = 0L;
        this.f7401f = null;
        this.n = 0L;
    }

    @Override // java.io.OutputStream, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        OutputStream outputStream = this.f7397b;
        if (outputStream != null) {
            outputStream.close();
        }
    }

    public void d(int i2) {
        if (i2 <= 0) {
            return;
        }
        long j = i2;
        long j2 = this.k;
        if (j <= j2) {
            this.k = j2 - j;
        }
    }

    public void f() {
        this.f7403h.b().o(this.f7404i);
        new g.a.a.a.b().d(this.f7403h, this.f7397b);
    }

    public void l(File file, m mVar) throws g.a.a.c.a {
        if (!mVar.l() && file == null) {
            throw new g.a.a.c.a("input file is null");
        }
        if (!mVar.l() && !g.a.a.h.e.b(file)) {
            throw new g.a.a.c.a("input file does not exist");
        }
        try {
            this.f7398c = file;
            this.f7402g = (m) mVar.clone();
            if (mVar.l()) {
                if (!g.a.a.h.e.v(this.f7402g.f())) {
                    throw new g.a.a.c.a("file name is empty for external stream");
                }
                if (this.f7402g.f().endsWith("/") || this.f7402g.f().endsWith("\\")) {
                    this.f7402g.p(false);
                    this.f7402g.q(-1);
                    this.f7402g.o(0);
                }
            } else if (this.f7398c.isDirectory()) {
                this.f7402g.p(false);
                this.f7402g.q(-1);
                this.f7402g.o(0);
            }
            b();
            c();
            if (this.f7403h.i() && (this.f7403h.a() == null || this.f7403h.a().a() == null || this.f7403h.a().a().size() == 0)) {
                byte[] bArr = new byte[4];
                g.a.a.h.d.j(bArr, 0, 134695760);
                this.f7397b.write(bArr);
                this.f7404i += 4;
            }
            OutputStream outputStream = this.f7397b;
            if (!(outputStream instanceof g)) {
                long j = this.f7404i;
                if (j == 4) {
                    this.f7399d.T(4L);
                } else {
                    this.f7399d.T(j);
                }
            } else if (this.f7404i == 4) {
                this.f7399d.T(4L);
            } else {
                this.f7399d.T(((g) outputStream).c());
            }
            this.f7404i += (long) new g.a.a.a.b().j(this.f7403h, this.f7400e, this.f7397b);
            if (this.f7402g.k()) {
                j();
                if (this.f7401f != null) {
                    if (mVar.e() == 0) {
                        byte[] bArrE = ((g.a.a.b.g) this.f7401f).e();
                        this.f7397b.write(bArrE);
                        this.f7404i += (long) bArrE.length;
                        this.k += (long) bArrE.length;
                    } else if (mVar.e() == 99) {
                        byte[] bArrF = ((g.a.a.b.b) this.f7401f).f();
                        byte[] bArrD = ((g.a.a.b.b) this.f7401f).d();
                        this.f7397b.write(bArrF);
                        this.f7397b.write(bArrD);
                        this.f7404i += (long) (bArrF.length + bArrD.length);
                        this.k += (long) (bArrF.length + bArrD.length);
                    }
                }
            }
            this.j.reset();
        } catch (g.a.a.c.a e2) {
            throw e2;
        } catch (CloneNotSupportedException e3) {
            throw new g.a.a.c.a(e3);
        } catch (Exception e4) {
            throw new g.a.a.c.a(e4);
        }
    }

    protected void m(int i2) {
        if (i2 > 0) {
            this.n += (long) i2;
        }
    }

    @Override // java.io.OutputStream
    public void write(byte[] bArr, int i2, int i3) throws IOException {
        int i4;
        if (i3 == 0) {
            return;
        }
        if (this.f7402g.k() && this.f7402g.e() == 99) {
            int i5 = this.m;
            if (i5 != 0) {
                if (i3 < 16 - i5) {
                    System.arraycopy(bArr, i2, this.l, i5, i3);
                    this.m += i3;
                    return;
                }
                System.arraycopy(bArr, i2, this.l, i5, 16 - i5);
                byte[] bArr2 = this.l;
                e(bArr2, 0, bArr2.length);
                i2 = 16 - this.m;
                i3 -= i2;
                this.m = 0;
            }
            if (i3 != 0 && (i4 = i3 % 16) != 0) {
                System.arraycopy(bArr, (i3 + i2) - i4, this.l, 0, i4);
                this.m = i4;
                i3 -= i4;
            }
        }
        if (i3 != 0) {
            e(bArr, i2, i3);
        }
    }
}
