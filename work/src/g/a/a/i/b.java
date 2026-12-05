package g.a.a.i;

import g.a.a.d.g;
import g.a.a.d.i;
import g.a.a.e.d;
import g.a.a.e.f;
import g.a.a.e.l;
import g.a.a.e.m;
import g.a.a.h.e;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: compiled from: ZipEngine.java */
/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private l f7521a;

    public b(l lVar) throws g.a.a.c.a {
        if (lVar == null) {
            throw new g.a.a.c.a("zip model is null in ZipEngine constructor");
        }
        this.f7521a = lVar;
    }

    private long c(ArrayList arrayList, m mVar) throws g.a.a.c.a {
        if (arrayList == null) {
            throw new g.a.a.c.a("file list is null, cannot calculate total work");
        }
        long jP = 0;
        for (int i2 = 0; i2 < arrayList.size(); i2++) {
            if ((arrayList.get(i2) instanceof File) && ((File) arrayList.get(i2)).exists()) {
                jP += (mVar.k() && mVar.e() == 0) ? e.p((File) arrayList.get(i2)) * 2 : e.p((File) arrayList.get(i2));
                if (this.f7521a.a() != null && this.f7521a.a().a() != null && this.f7521a.a().a().size() > 0) {
                    f fVarN = e.n(this.f7521a, e.t(((File) arrayList.get(i2)).getAbsolutePath(), mVar.h(), mVar.d()));
                    if (fVarN != null) {
                        jP += e.p(new File(this.f7521a.h())) - fVarN.c();
                    }
                }
            }
        }
        return jP;
    }

    private void d(m mVar) throws g.a.a.c.a {
        if (mVar == null) {
            throw new g.a.a.c.a("cannot validate zip parameters");
        }
        if (mVar.c() != 0 && mVar.c() != 8) {
            throw new g.a.a.c.a("unsupported compression type");
        }
        if (mVar.c() == 8 && mVar.b() < 0 && mVar.b() > 9) {
            throw new g.a.a.c.a("invalid compression level. compression level dor deflate should be in the range of 0-9");
        }
        if (!mVar.k()) {
            mVar.m(-1);
            mVar.q(-1);
        } else {
            if (mVar.e() != 0 && mVar.e() != 99) {
                throw new g.a.a.c.a("unsupported encryption method");
            }
            if (mVar.g() == null || mVar.g().length <= 0) {
                throw new g.a.a.c.a("input password is empty or null");
            }
        }
    }

    private d e() {
        d dVar = new d();
        dVar.p(101010256L);
        dVar.m(0);
        dVar.r(0);
        dVar.s(0);
        dVar.o(0L);
        return dVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:122:0x0186 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:126:0x017f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:146:? A[SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v10 */
    /* JADX WARN: Type inference failed for: r0v11 */
    /* JADX WARN: Type inference failed for: r0v13 */
    /* JADX WARN: Type inference failed for: r0v14 */
    /* JADX WARN: Type inference failed for: r0v15 */
    /* JADX WARN: Type inference failed for: r0v16 */
    /* JADX WARN: Type inference failed for: r0v3 */
    /* JADX WARN: Type inference failed for: r0v4, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r0v5 */
    /* JADX WARN: Type inference failed for: r0v8, types: [java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r5v12, types: [java.io.FileInputStream, java.io.InputStream] */
    /* JADX WARN: Type inference failed for: r5v13 */
    /* JADX WARN: Type inference failed for: r5v14 */
    /* JADX WARN: Type inference failed for: r5v15 */
    /* JADX WARN: Type inference failed for: r5v16 */
    public void f(ArrayList arrayList, m mVar, g.a.a.f.a aVar) throws Throwable {
        i iVar;
        ?? fileInputStream;
        ?? r0;
        if (arrayList == null || mVar == null) {
            throw new g.a.a.c.a("one of the input parameters is null when adding files");
        }
        if (arrayList.size() <= 0) {
            throw new g.a.a.c.a("no files to add");
        }
        if (this.f7521a.b() == null) {
            this.f7521a.l(e());
        }
        ?? r1 = 0;
        ?? r2 = 0;
        r1 = 0;
        try {
            try {
                d(mVar);
                h(arrayList, mVar, aVar);
                boolean zC = e.c(this.f7521a.h());
                g gVar = new g(new File(this.f7521a.h()), this.f7521a.e());
                iVar = new i(gVar, this.f7521a);
                if (zC) {
                    try {
                        if (this.f7521a.b() == null) {
                            throw new g.a.a.c.a("invalid end of central directory record");
                        }
                        gVar.h(this.f7521a.b().f());
                    } catch (g.a.a.c.a e2) {
                        e = e2;
                        aVar.a(e);
                        throw e;
                    } catch (Exception e3) {
                        e = e3;
                        aVar.a(e);
                        throw new g.a.a.c.a(e);
                    } catch (Throwable th) {
                        th = th;
                        if (r1 != 0) {
                            try {
                                r1.close();
                            } catch (IOException unused) {
                            }
                        }
                        if (iVar != null) {
                            throw th;
                        }
                        try {
                            iVar.close();
                            throw th;
                        } catch (IOException unused2) {
                            throw th;
                        }
                    }
                }
                byte[] bArr = new byte[4096];
                int i2 = 0;
                while (i2 < arrayList.size()) {
                    if (aVar.d()) {
                        aVar.i(3);
                        aVar.j(0);
                        if (r2 != 0) {
                            try {
                                r2.close();
                            } catch (IOException unused3) {
                            }
                        }
                        try {
                            iVar.close();
                            return;
                        } catch (IOException unused4) {
                            return;
                        }
                    }
                    m mVar2 = (m) mVar.clone();
                    aVar.g(((File) arrayList.get(i2)).getAbsolutePath());
                    if (!((File) arrayList.get(i2)).isDirectory()) {
                        if (mVar2.k() && mVar2.e() == 0) {
                            aVar.f(3);
                            mVar2.t((int) g.a.a.h.b.a(((File) arrayList.get(i2)).getAbsolutePath(), aVar));
                            aVar.f(0);
                            if (aVar.d()) {
                                aVar.i(3);
                                aVar.j(0);
                                if (r2 != 0) {
                                    try {
                                        r2.close();
                                    } catch (IOException unused5) {
                                    }
                                }
                                try {
                                    iVar.close();
                                    return;
                                } catch (IOException unused6) {
                                    return;
                                }
                            }
                        }
                        if (e.p((File) arrayList.get(i2)) == 0) {
                            mVar2.o(0);
                        }
                    }
                    iVar.l((File) arrayList.get(i2), mVar2);
                    boolean zIsDirectory = ((File) arrayList.get(i2)).isDirectory();
                    if (zIsDirectory) {
                        iVar.a();
                        r0 = r2;
                        fileInputStream = zIsDirectory;
                    } else {
                        fileInputStream = new FileInputStream((File) arrayList.get(i2));
                        while (true) {
                            int i3 = fileInputStream.read(bArr);
                            if (i3 == -1) {
                                iVar.a();
                                fileInputStream.close();
                                r0 = fileInputStream;
                                fileInputStream = fileInputStream;
                                break;
                            }
                            if (aVar.d()) {
                                aVar.i(3);
                                aVar.j(0);
                                try {
                                    fileInputStream.close();
                                } catch (IOException unused7) {
                                }
                                try {
                                    iVar.close();
                                    return;
                                } catch (IOException unused8) {
                                    return;
                                }
                            }
                            iVar.write(bArr, 0, i3);
                            aVar.l(i3);
                        }
                    }
                    try {
                        i2++;
                        r2 = r0;
                    } catch (g.a.a.c.a e4) {
                        e = e4;
                        aVar.a(e);
                        throw e;
                    } catch (Exception e5) {
                        e = e5;
                        aVar.a(e);
                        throw new g.a.a.c.a(e);
                    } catch (Throwable th2) {
                        th = th2;
                        r1 = fileInputStream;
                        if (r1 != 0) {
                            r1.close();
                        }
                        if (iVar != null) {
                            throw th;
                        }
                        iVar.close();
                        throw th;
                    }
                }
                iVar.f();
                aVar.b();
                if (r2 != 0) {
                    try {
                        r2.close();
                    } catch (IOException unused9) {
                    }
                }
                try {
                    iVar.close();
                } catch (IOException unused10) {
                }
            } catch (Throwable th3) {
                th = th3;
                iVar = null;
            }
        } catch (g.a.a.c.a e6) {
            e = e6;
        } catch (Exception e7) {
            e = e7;
        } catch (Throwable th4) {
            th = th4;
            iVar = null;
        }
    }

    private RandomAccessFile g() throws g.a.a.c.a {
        String strH = this.f7521a.h();
        if (!e.v(strH)) {
            throw new g.a.a.c.a("invalid output path");
        }
        try {
            File file = new File(strH);
            if (!file.getParentFile().exists()) {
                file.getParentFile().mkdirs();
            }
            return new RandomAccessFile(file, "rw");
        } catch (FileNotFoundException e2) {
            throw new g.a.a.c.a(e2);
        }
    }

    private void h(ArrayList arrayList, m mVar, g.a.a.f.a aVar) {
        l lVar = this.f7521a;
        if (lVar == null || lVar.a() == null || this.f7521a.a().a() == null || this.f7521a.a().a().size() <= 0) {
            return;
        }
        RandomAccessFile randomAccessFileG = null;
        for (int i2 = 0; i2 < arrayList.size(); i2++) {
            try {
                try {
                    f fVarN = e.n(this.f7521a, e.t(((File) arrayList.get(i2)).getAbsolutePath(), mVar.h(), mVar.d()));
                    if (fVarN != null) {
                        if (randomAccessFileG != null) {
                            randomAccessFileG.close();
                            randomAccessFileG = null;
                        }
                        g.a.a.h.a aVar2 = new g.a.a.h.a();
                        aVar.f(2);
                        HashMap mapC = aVar2.c(this.f7521a, fVarN, aVar);
                        if (aVar.d()) {
                            aVar.i(3);
                            aVar.j(0);
                            if (randomAccessFileG != null) {
                                try {
                                    randomAccessFileG.close();
                                    return;
                                } catch (IOException unused) {
                                    return;
                                }
                            }
                            return;
                        }
                        aVar.f(0);
                        if (randomAccessFileG == null) {
                            randomAccessFileG = g();
                            if (mapC != null && mapC.get("offsetCentralDir") != null) {
                                try {
                                    long j = Long.parseLong((String) mapC.get("offsetCentralDir"));
                                    if (j >= 0) {
                                        randomAccessFileG.seek(j);
                                    }
                                } catch (NumberFormatException unused2) {
                                    throw new g.a.a.c.a("NumberFormatException while parsing offset central directory. Cannot update already existing file header");
                                } catch (Exception unused3) {
                                    throw new g.a.a.c.a("Error while parsing offset central directory. Cannot update already existing file header");
                                }
                            }
                        } else {
                            continue;
                        }
                    }
                } catch (Throwable th) {
                    if (randomAccessFileG != null) {
                        try {
                            randomAccessFileG.close();
                        } catch (IOException unused4) {
                        }
                    }
                    throw th;
                }
            } catch (IOException e2) {
                throw new g.a.a.c.a(e2);
            }
        }
        if (randomAccessFileG != null) {
            try {
                randomAccessFileG.close();
            } catch (IOException unused5) {
            }
        }
    }

    public void b(ArrayList arrayList, m mVar, g.a.a.f.a aVar, boolean z) throws Throwable {
        if (arrayList == null || mVar == null) {
            throw new g.a.a.c.a("one of the input parameters is null when adding files");
        }
        if (arrayList.size() <= 0) {
            throw new g.a.a.c.a("no files to add");
        }
        aVar.f(0);
        aVar.j(1);
        aVar.i(1);
        if (!z) {
            f(arrayList, mVar, aVar);
            return;
        }
        aVar.k(c(arrayList, mVar));
        aVar.g(((File) arrayList.get(0)).getAbsolutePath());
        new a(this, "Zip4j", arrayList, mVar, aVar).start();
    }
}
