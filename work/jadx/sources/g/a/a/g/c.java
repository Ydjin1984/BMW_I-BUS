package g.a.a.g;

import g.a.a.d.h;
import g.a.a.e.f;
import g.a.a.e.g;
import g.a.a.e.l;
import g.a.a.h.e;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.util.Arrays;
import java.util.zip.CRC32;

/* JADX INFO: compiled from: UnzipEngine.java */
/* JADX INFO: loaded from: classes.dex */
public class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private l f7509a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private f f7510b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f7511c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private g f7512d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private g.a.a.b.c f7513e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private CRC32 f7514f;

    public c(l lVar, f fVar) throws g.a.a.c.a {
        if (lVar == null || fVar == null) {
            throw new g.a.a.c.a("Invalid parameters passed to StoreUnzip. One or more of the parameters were null");
        }
        this.f7509a = lVar;
        this.f7510b = fVar;
        this.f7514f = new CRC32();
    }

    private int a(g.a.a.e.a aVar) throws g.a.a.c.a {
        if (aVar == null) {
            throw new g.a.a.c.a("unable to determine salt length: AESExtraDataRecord is null");
        }
        int iA = aVar.a();
        if (iA == 1) {
            return 8;
        }
        if (iA == 2) {
            return 12;
        }
        if (iA == 3) {
            return 16;
        }
        throw new g.a.a.c.a("unable to determine salt length: invalid aes key strength");
    }

    private boolean c() {
        RandomAccessFile randomAccessFile = null;
        try {
            try {
                RandomAccessFile randomAccessFileD = d();
                if (randomAccessFileD == null) {
                    randomAccessFileD = new RandomAccessFile(new File(this.f7509a.h()), "r");
                }
                g gVarN = new g.a.a.a.a(randomAccessFileD).n(this.f7510b);
                this.f7512d = gVarN;
                if (gVarN == null) {
                    throw new g.a.a.c.a("error reading local file header. Is this a valid zip file?");
                }
                if (gVarN.c() != this.f7510b.d()) {
                    try {
                        randomAccessFileD.close();
                        return false;
                    } catch (IOException | Exception unused) {
                        return false;
                    }
                }
                try {
                    randomAccessFileD.close();
                    return true;
                } catch (IOException | Exception unused2) {
                    return true;
                }
            } catch (FileNotFoundException e2) {
                throw new g.a.a.c.a(e2);
            }
        } catch (Throwable th) {
            if (0 != 0) {
                try {
                    randomAccessFile.close();
                } catch (IOException | Exception unused3) {
                }
            }
            throw th;
        }
    }

    private RandomAccessFile d() throws g.a.a.c.a {
        String string;
        if (!this.f7509a.i()) {
            return null;
        }
        int iG = this.f7510b.g();
        int i2 = iG + 1;
        this.f7511c = i2;
        String strH = this.f7509a.h();
        if (iG == this.f7509a.b().d()) {
            string = this.f7509a.h();
        } else if (iG >= 9) {
            StringBuffer stringBuffer = new StringBuffer(String.valueOf(strH.substring(0, strH.lastIndexOf("."))));
            stringBuffer.append(".z");
            stringBuffer.append(i2);
            string = stringBuffer.toString();
        } else {
            StringBuffer stringBuffer2 = new StringBuffer(String.valueOf(strH.substring(0, strH.lastIndexOf("."))));
            stringBuffer2.append(".z0");
            stringBuffer2.append(i2);
            string = stringBuffer2.toString();
        }
        try {
            RandomAccessFile randomAccessFile = new RandomAccessFile(string, "r");
            if (this.f7511c == 1) {
                byte[] bArr = new byte[4];
                randomAccessFile.read(bArr);
                if (g.a.a.h.d.e(bArr, 0) != 134695760) {
                    throw new g.a.a.c.a("invalid first part split file signature");
                }
            }
            return randomAccessFile;
        } catch (FileNotFoundException e2) {
            throw new g.a.a.c.a(e2);
        } catch (IOException e3) {
            throw new g.a.a.c.a(e3);
        }
    }

    private void e(InputStream inputStream, OutputStream outputStream) {
        if (inputStream != null) {
            try {
                inputStream.close();
            } catch (IOException e2) {
                if (e.v(e2.getMessage()) && e2.getMessage().indexOf(" - Wrong Password?") >= 0) {
                    throw new g.a.a.c.a(e2.getMessage());
                }
                if (outputStream == null) {
                    return;
                }
            } finally {
                if (outputStream != null) {
                    try {
                        outputStream.close();
                    } catch (IOException unused) {
                    }
                }
            }
        }
    }

    private RandomAccessFile f(String str) throws g.a.a.c.a {
        l lVar = this.f7509a;
        if (lVar == null || !e.v(lVar.h())) {
            throw new g.a.a.c.a("input parameter is null in getFilePointer");
        }
        try {
            return this.f7509a.i() ? d() : new RandomAccessFile(new File(this.f7509a.h()), str);
        } catch (FileNotFoundException e2) {
            throw new g.a.a.c.a(e2);
        } catch (Exception e3) {
            throw new g.a.a.c.a(e3);
        }
    }

    private byte[] g(RandomAccessFile randomAccessFile) throws g.a.a.c.a {
        try {
            byte[] bArr = new byte[2];
            randomAccessFile.read(bArr);
            return bArr;
        } catch (IOException e2) {
            throw new g.a.a.c.a(e2);
        }
    }

    private byte[] h(RandomAccessFile randomAccessFile) throws g.a.a.c.a {
        if (this.f7512d.a() == null) {
            return null;
        }
        try {
            byte[] bArr = new byte[a(this.f7512d.a())];
            randomAccessFile.seek(this.f7512d.l());
            randomAccessFile.read(bArr);
            return bArr;
        } catch (IOException e2) {
            throw new g.a.a.c.a(e2);
        }
    }

    private String m(String str, String str2) {
        if (!e.v(str2)) {
            str2 = this.f7510b.l();
        }
        StringBuffer stringBuffer = new StringBuffer(String.valueOf(str));
        stringBuffer.append(System.getProperty("file.separator"));
        stringBuffer.append(str2);
        return stringBuffer.toString();
    }

    private FileOutputStream n(String str, String str2) throws g.a.a.c.a {
        if (!e.v(str)) {
            throw new g.a.a.c.a("invalid output path");
        }
        try {
            File file = new File(m(str, str2));
            if (!file.getParentFile().exists()) {
                file.getParentFile().mkdirs();
            }
            if (file.exists()) {
                file.delete();
            }
            return new FileOutputStream(file);
        } catch (FileNotFoundException e2) {
            throw new g.a.a.c.a(e2);
        }
    }

    private byte[] o(RandomAccessFile randomAccessFile) throws g.a.a.c.a {
        try {
            byte[] bArr = new byte[12];
            randomAccessFile.seek(this.f7512d.l());
            randomAccessFile.read(bArr, 0, 12);
            return bArr;
        } catch (IOException e2) {
            throw new g.a.a.c.a(e2);
        } catch (Exception e3) {
            throw new g.a.a.c.a(e3);
        }
    }

    private void q(RandomAccessFile randomAccessFile) throws g.a.a.c.a {
        if (this.f7512d == null) {
            throw new g.a.a.c.a("local file header is null, cannot initialize input stream");
        }
        try {
            r(randomAccessFile);
        } catch (g.a.a.c.a e2) {
            throw e2;
        } catch (Exception e3) {
            throw new g.a.a.c.a(e3);
        }
    }

    private void r(RandomAccessFile randomAccessFile) throws g.a.a.c.a {
        g gVar = this.f7512d;
        if (gVar == null) {
            throw new g.a.a.c.a("local file header is null, cannot init decrypter");
        }
        if (gVar.q()) {
            if (this.f7512d.e() == 0) {
                this.f7513e = new g.a.a.b.f(this.f7510b, o(randomAccessFile));
            } else {
                if (this.f7512d.e() != 99) {
                    throw new g.a.a.c.a("unsupported encryption method");
                }
                this.f7513e = new g.a.a.b.a(this.f7512d, h(randomAccessFile), g(randomAccessFile));
            }
        }
    }

    public void b() throws g.a.a.c.a {
        f fVar = this.f7510b;
        if (fVar != null) {
            if (fVar.h() != 99) {
                if ((this.f7514f.getValue() & 4294967295L) != this.f7510b.e()) {
                    StringBuffer stringBuffer = new StringBuffer("invalid CRC for file: ");
                    stringBuffer.append(this.f7510b.l());
                    String string = stringBuffer.toString();
                    if (this.f7512d.q() && this.f7512d.e() == 0) {
                        StringBuffer stringBuffer2 = new StringBuffer(String.valueOf(string));
                        stringBuffer2.append(" - Wrong Password?");
                        string = stringBuffer2.toString();
                    }
                    throw new g.a.a.c.a(string);
                }
                return;
            }
            g.a.a.b.c cVar = this.f7513e;
            if (cVar == null || !(cVar instanceof g.a.a.b.a)) {
                return;
            }
            byte[] bArrC = ((g.a.a.b.a) cVar).c();
            byte[] bArrF = ((g.a.a.b.a) this.f7513e).f();
            byte[] bArr = new byte[10];
            if (bArrF == null) {
                StringBuffer stringBuffer3 = new StringBuffer("CRC (MAC) check failed for ");
                stringBuffer3.append(this.f7510b.l());
                throw new g.a.a.c.a(stringBuffer3.toString());
            }
            System.arraycopy(bArrC, 0, bArr, 0, 10);
            if (Arrays.equals(bArr, bArrF)) {
                return;
            }
            StringBuffer stringBuffer4 = new StringBuffer("invalid CRC (MAC) for file: ");
            stringBuffer4.append(this.f7510b.l());
            throw new g.a.a.c.a(stringBuffer4.toString());
        }
    }

    public g.a.a.b.c i() {
        return this.f7513e;
    }

    public f j() {
        return this.f7510b;
    }

    public h k() throws g.a.a.c.a {
        long jE;
        if (this.f7510b == null) {
            throw new g.a.a.c.a("file header is null, cannot get inputstream");
        }
        RandomAccessFile randomAccessFile = null;
        try {
            RandomAccessFile randomAccessFileF = f("r");
            if (!c()) {
                throw new g.a.a.c.a("local header and file header do not match");
            }
            q(randomAccessFileF);
            long jB = this.f7512d.b();
            long jL = this.f7512d.l();
            if (this.f7512d.q()) {
                if (this.f7512d.e() == 99) {
                    g.a.a.b.c cVar = this.f7513e;
                    if (!(cVar instanceof g.a.a.b.a)) {
                        StringBuffer stringBuffer = new StringBuffer("invalid decryptor when trying to calculate compressed size for AES encrypted file: ");
                        stringBuffer.append(this.f7510b.l());
                        throw new g.a.a.c.a(stringBuffer.toString());
                    }
                    jB -= (long) ((((g.a.a.b.a) cVar).e() + ((g.a.a.b.a) this.f7513e).d()) + 10);
                    jE = ((g.a.a.b.a) this.f7513e).e() + ((g.a.a.b.a) this.f7513e).d();
                } else if (this.f7512d.e() == 0) {
                    jE = 12;
                    jB -= 12;
                }
                jL += jE;
            }
            long j = jB;
            long j2 = jL;
            int iD = this.f7510b.d();
            if (this.f7510b.h() == 99) {
                if (this.f7510b.b() == null) {
                    StringBuffer stringBuffer2 = new StringBuffer("AESExtraDataRecord does not exist for AES encrypted file: ");
                    stringBuffer2.append(this.f7510b.l());
                    throw new g.a.a.c.a(stringBuffer2.toString());
                }
                iD = this.f7510b.b().b();
            }
            randomAccessFileF.seek(j2);
            if (iD == 0) {
                return new h(new g.a.a.d.f(randomAccessFileF, j2, j, this));
            }
            if (iD == 8) {
                return new h(new g.a.a.d.e(randomAccessFileF, j2, j, this));
            }
            throw new g.a.a.c.a("compression type not supported");
        } catch (g.a.a.c.a e2) {
            if (0 != 0) {
                try {
                    randomAccessFile.close();
                } catch (IOException unused) {
                }
            }
            throw e2;
        } catch (Exception e3) {
            if (0 != 0) {
                try {
                    randomAccessFile.close();
                } catch (IOException unused2) {
                }
            }
            throw new g.a.a.c.a(e3);
        }
    }

    public g l() {
        return this.f7512d;
    }

    public l p() {
        return this.f7509a;
    }

    public RandomAccessFile s() throws IOException {
        String string;
        String strH = this.f7509a.h();
        if (this.f7511c == this.f7509a.b().d()) {
            string = this.f7509a.h();
        } else if (this.f7511c >= 9) {
            StringBuffer stringBuffer = new StringBuffer(String.valueOf(strH.substring(0, strH.lastIndexOf("."))));
            stringBuffer.append(".z");
            stringBuffer.append(this.f7511c + 1);
            string = stringBuffer.toString();
        } else {
            StringBuffer stringBuffer2 = new StringBuffer(String.valueOf(strH.substring(0, strH.lastIndexOf("."))));
            stringBuffer2.append(".z0");
            stringBuffer2.append(this.f7511c + 1);
            string = stringBuffer2.toString();
        }
        this.f7511c++;
        try {
            if (e.c(string)) {
                return new RandomAccessFile(string, "r");
            }
            StringBuffer stringBuffer3 = new StringBuffer("zip split file does not exist: ");
            stringBuffer3.append(string);
            throw new IOException(stringBuffer3.toString());
        } catch (g.a.a.c.a e2) {
            throw new IOException(e2.getMessage());
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v0, types: [g.a.a.g.c] */
    /* JADX WARN: Type inference failed for: r9v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r9v2 */
    /* JADX WARN: Type inference failed for: r9v5, types: [java.io.OutputStream] */
    /* JADX WARN: Type inference failed for: r9v6 */
    public void t(g.a.a.f.a aVar, String str, String str2, g.a.a.e.h hVar) {
        if (this.f7509a == null || this.f7510b == null || !e.v(str)) {
            throw new g.a.a.c.a("Invalid parameters passed during unzipping file. One or more of the parameters were null");
        }
        h hVar2 = null;
        try {
            try {
                byte[] bArr = new byte[4096];
                h hVarK = k();
                try {
                    FileOutputStream fileOutputStreamN = n(str, str2);
                    do {
                        int i2 = hVarK.read(bArr);
                        if (i2 == -1) {
                            e(hVarK, fileOutputStreamN);
                            d.a(this.f7510b, new File(m(str, str2)), hVar);
                            e(hVarK, fileOutputStreamN);
                            return;
                        }
                        fileOutputStreamN.write(bArr, 0, i2);
                        aVar.l(i2);
                    } while (!aVar.d());
                    aVar.i(3);
                    aVar.j(0);
                    e(hVarK, fileOutputStreamN);
                } catch (IOException e2) {
                    e = e2;
                    throw new g.a.a.c.a(e);
                } catch (Exception e3) {
                    e = e3;
                    throw new g.a.a.c.a(e);
                } catch (Throwable th) {
                    th = th;
                    str = 0;
                    hVar2 = hVarK;
                    e(hVar2, str);
                    throw th;
                }
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (IOException e4) {
            e = e4;
        } catch (Exception e5) {
            e = e5;
        } catch (Throwable th3) {
            th = th3;
            str = 0;
        }
    }

    public void u(int i2) {
        this.f7514f.update(i2);
    }

    public void v(byte[] bArr, int i2, int i3) {
        if (bArr != null) {
            this.f7514f.update(bArr, i2, i3);
        }
    }
}
