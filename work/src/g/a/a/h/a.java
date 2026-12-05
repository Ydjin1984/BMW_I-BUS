package g.a.a.h;

import g.a.a.d.g;
import g.a.a.e.f;
import g.a.a.e.l;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.util.ArrayList;
import java.util.HashMap;

/* JADX INFO: compiled from: ArchiveMaintainer.java */
/* JADX INFO: loaded from: classes.dex */
public class a {
    private void a(RandomAccessFile randomAccessFile, OutputStream outputStream, long j, long j2, g.a.a.f.a aVar) throws g.a.a.c.a {
        if (randomAccessFile == null || outputStream == null) {
            throw new g.a.a.c.a("input or output stream is null, cannot copy file");
        }
        long j3 = 0;
        if (j < 0) {
            throw new g.a.a.c.a("starting offset is negative, cannot copy file");
        }
        if (j2 < 0) {
            throw new g.a.a.c.a("end offset is negative, cannot copy file");
        }
        if (j > j2) {
            throw new g.a.a.c.a("start offset is greater than end offset, cannot copy file");
        }
        if (j == j2) {
            return;
        }
        if (aVar.d()) {
            aVar.i(3);
            aVar.j(0);
            return;
        }
        try {
            randomAccessFile.seek(j);
            long j4 = j2 - j;
            byte[] bArr = j4 < 4096 ? new byte[(int) j4] : new byte[4096];
            while (true) {
                int i2 = randomAccessFile.read(bArr);
                if (i2 == -1) {
                    return;
                }
                outputStream.write(bArr, 0, i2);
                long j5 = i2;
                aVar.l(j5);
                if (aVar.d()) {
                    aVar.i(3);
                    return;
                }
                j3 += j5;
                if (j3 == j4) {
                    return;
                }
                if (((long) bArr.length) + j3 > j4) {
                    bArr = new byte[(int) (j4 - j3)];
                }
            }
        } catch (IOException e2) {
            throw new g.a.a.c.a(e2);
        } catch (Exception e3) {
            throw new g.a.a.c.a(e3);
        }
    }

    private RandomAccessFile b(l lVar, String str) throws g.a.a.c.a {
        if (lVar == null || !e.v(lVar.h())) {
            throw new g.a.a.c.a("input parameter is null in getFilePointer, cannot create file handler to remove file");
        }
        try {
            return new RandomAccessFile(new File(lVar.h()), str);
        } catch (FileNotFoundException e2) {
            throw new g.a.a.c.a(e2);
        }
    }

    private void d(File file, String str) throws g.a.a.c.a {
        if (!file.delete()) {
            throw new g.a.a.c.a("cannot delete old zip file");
        }
        if (!new File(str).renameTo(file)) {
            throw new g.a.a.c.a("cannot rename modified zip file");
        }
    }

    /* JADX WARN: Code duplicated, block: B:270:0x047d A[Catch: IOException -> 0x0481, TRY_LEAVE, TryCatch #10 {IOException -> 0x0481, blocks: (B:268:0x0478, B:270:0x047d), top: B:281:0x0478 }] */
    /* JADX WARN: Code duplicated, block: B:275:0x0489  */
    /* JADX WARN: Code duplicated, block: B:276:0x048d  */
    /* JADX WARN: Code duplicated, block: B:281:0x0478 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Not initialized variable reg: 14, insn: 0x0473: MOVE (r2 I:??[OBJECT, ARRAY]) = (r14 I:??[OBJECT, ARRAY]), block:B:266:0x0473 */
    /* JADX WARN: Not initialized variable reg: 16, insn: 0x0474: MOVE (r14 I:??[OBJECT, ARRAY]) = (r16 I:??[OBJECT, ARRAY]), block:B:266:0x0473 */
    /* JADX WARN: Type inference failed for: r14v1 */
    /* JADX WARN: Type inference failed for: r14v18 */
    /* JADX WARN: Type inference failed for: r14v2 */
    /* JADX WARN: Type inference failed for: r14v28 */
    /* JADX WARN: Type inference failed for: r14v33 */
    /* JADX WARN: Type inference failed for: r14v34 */
    /* JADX WARN: Type inference failed for: r14v36 */
    /* JADX WARN: Type inference failed for: r14v46 */
    /* JADX WARN: Type inference failed for: r14v5, types: [java.io.RandomAccessFile] */
    /* JADX WARN: Type inference failed for: r14v56 */
    /* JADX WARN: Type inference failed for: r14v58 */
    /* JADX WARN: Type inference failed for: r14v6 */
    /* JADX WARN: Type inference failed for: r14v60 */
    /* JADX WARN: Type inference failed for: r14v7 */
    /* JADX WARN: Type inference failed for: r14v70 */
    /* JADX WARN: Type inference failed for: r14v75 */
    /* JADX WARN: Type inference failed for: r14v76 */
    /* JADX WARN: Type inference failed for: r16v12 */
    /* JADX WARN: Type inference failed for: r16v15 */
    /* JADX WARN: Type inference failed for: r16v16 */
    /* JADX WARN: Type inference failed for: r16v25, types: [int] */
    /* JADX WARN: Type inference failed for: r16v26 */
    /* JADX WARN: Type inference failed for: r16v27 */
    /* JADX WARN: Type inference failed for: r16v28 */
    /* JADX WARN: Type inference failed for: r16v31 */
    /* JADX WARN: Type inference failed for: r16v32 */
    /* JADX WARN: Type inference failed for: r16v33 */
    /* JADX WARN: Type inference failed for: r16v34, types: [java.io.RandomAccessFile] */
    /* JADX WARN: Type inference failed for: r16v35, types: [java.io.RandomAccessFile] */
    /* JADX WARN: Type inference failed for: r16v36, types: [java.lang.Object, java.lang.String] */
    /* JADX WARN: Type inference failed for: r16v37 */
    /* JADX WARN: Type inference failed for: r16v38 */
    /* JADX WARN: Type inference failed for: r16v39 */
    /* JADX WARN: Type inference failed for: r1v0, types: [g.a.a.e.f] */
    /* JADX WARN: Type inference failed for: r1v10 */
    /* JADX WARN: Type inference failed for: r1v17 */
    /* JADX WARN: Type inference failed for: r1v20 */
    /* JADX WARN: Type inference failed for: r1v23 */
    /* JADX WARN: Type inference failed for: r1v26 */
    /* JADX WARN: Type inference failed for: r1v27 */
    /* JADX WARN: Type inference failed for: r1v39 */
    /* JADX WARN: Type inference failed for: r1v46 */
    /* JADX WARN: Type inference failed for: r1v5, types: [java.io.File] */
    /* JADX WARN: Type inference failed for: r1v50 */
    /* JADX WARN: Type inference failed for: r1v61, types: [g.a.a.a.b] */
    /* JADX WARN: Type inference failed for: r1v62 */
    /* JADX WARN: Type inference failed for: r1v7 */
    /* JADX WARN: Type inference failed for: r1v77 */
    /* JADX WARN: Type inference failed for: r1v78 */
    /* JADX WARN: Type inference failed for: r1v79 */
    /* JADX WARN: Type inference failed for: r1v80 */
    /* JADX WARN: Type inference failed for: r1v81 */
    /* JADX WARN: Type inference failed for: r1v82 */
    /* JADX WARN: Type inference failed for: r2v0 */
    /* JADX WARN: Type inference failed for: r2v13 */
    /* JADX WARN: Type inference failed for: r2v14 */
    /* JADX WARN: Type inference failed for: r2v15 */
    /* JADX WARN: Type inference failed for: r2v16 */
    /* JADX WARN: Type inference failed for: r2v17 */
    /* JADX WARN: Type inference failed for: r2v18 */
    /* JADX WARN: Type inference failed for: r2v19 */
    /* JADX WARN: Type inference failed for: r2v2, types: [java.io.OutputStream] */
    /* JADX WARN: Type inference failed for: r2v21 */
    /* JADX WARN: Type inference failed for: r2v22 */
    /* JADX WARN: Type inference failed for: r2v23 */
    /* JADX WARN: Type inference failed for: r2v25 */
    /* JADX WARN: Type inference failed for: r2v26 */
    /* JADX WARN: Type inference failed for: r2v27 */
    /* JADX WARN: Type inference failed for: r2v28 */
    /* JADX WARN: Type inference failed for: r2v29 */
    /* JADX WARN: Type inference failed for: r2v3 */
    /* JADX WARN: Type inference failed for: r2v30 */
    /* JADX WARN: Type inference failed for: r2v31 */
    /* JADX WARN: Type inference failed for: r2v32, types: [g.a.a.a.a] */
    /* JADX WARN: Type inference failed for: r2v33, types: [g.a.a.e.g] */
    /* JADX WARN: Type inference failed for: r2v49 */
    /* JADX WARN: Type inference failed for: r2v51 */
    /* JADX WARN: Type inference failed for: r2v52 */
    /* JADX WARN: Type inference failed for: r2v53 */
    /* JADX WARN: Type inference failed for: r2v54 */
    /* JADX WARN: Type inference failed for: r2v55 */
    /* JADX WARN: Type inference failed for: r2v56 */
    /* JADX WARN: Type inference failed for: r2v57 */
    /* JADX WARN: Type inference failed for: r2v58 */
    /* JADX WARN: Type inference failed for: r2v59 */
    /* JADX WARN: Type inference failed for: r2v66, types: [java.io.OutputStream] */
    /* JADX WARN: Type inference failed for: r2v67 */
    /* JADX WARN: Type inference failed for: r2v76 */
    /* JADX WARN: Type inference failed for: r2v77 */
    /* JADX WARN: Type inference failed for: r2v78 */
    /* JADX WARN: Type inference failed for: r2v79 */
    /* JADX WARN: Type inference failed for: r2v80 */
    /* JADX WARN: Type inference failed for: r2v81 */
    /* JADX WARN: Type inference failed for: r2v82 */
    /* JADX WARN: Type inference failed for: r2v83 */
    /* JADX WARN: Type inference failed for: r2v84 */
    /* JADX WARN: Type inference failed for: r2v85 */
    /* JADX WARN: Type inference failed for: r2v9 */
    /* JADX WARN: Type inference failed for: r31v0, types: [g.a.a.h.a] */
    /* JADX WARN: Type inference failed for: r33v0, types: [g.a.a.e.f] */
    /* JADX WARN: Type inference failed for: r33v1 */
    /* JADX WARN: Type inference failed for: r33v10 */
    /* JADX WARN: Type inference failed for: r33v11 */
    /* JADX WARN: Type inference failed for: r33v12 */
    /* JADX WARN: Type inference failed for: r33v13 */
    /* JADX WARN: Type inference failed for: r33v14 */
    /* JADX WARN: Type inference failed for: r33v15, types: [g.a.a.d.g, java.io.OutputStream] */
    /* JADX WARN: Type inference failed for: r33v16 */
    /* JADX WARN: Type inference failed for: r33v17 */
    /* JADX WARN: Type inference failed for: r33v18 */
    /* JADX WARN: Type inference failed for: r33v19 */
    /* JADX WARN: Type inference failed for: r33v2 */
    /* JADX WARN: Type inference failed for: r33v20 */
    /* JADX WARN: Type inference failed for: r33v21, types: [java.io.OutputStream] */
    /* JADX WARN: Type inference failed for: r33v22 */
    /* JADX WARN: Type inference failed for: r33v23 */
    /* JADX WARN: Type inference failed for: r33v24 */
    /* JADX WARN: Type inference failed for: r33v3 */
    /* JADX WARN: Type inference failed for: r33v4 */
    /* JADX WARN: Type inference failed for: r33v5 */
    /* JADX WARN: Type inference failed for: r33v6 */
    /* JADX WARN: Type inference failed for: r33v7 */
    /* JADX WARN: Type inference failed for: r33v8 */
    /* JADX WARN: Type inference failed for: r33v9 */
    public HashMap c(l lVar, f fVar, g.a.a.f.a aVar) throws Throwable {
        String str;
        Object obj;
        ?? r2;
        Object obj2;
        ?? r14;
        ?? r15;
        boolean z;
        ?? r1;
        ?? r3;
        ?? r4;
        ?? N;
        ?? r5;
        ?? r6;
        ?? H;
        File file;
        RandomAccessFile randomAccessFile;
        g gVar;
        long jP;
        long jC;
        File file2;
        int i2;
        ?? r7 = fVar;
        if (r7 == 0 || lVar == null) {
            throw new g.a.a.c.a("input parameters is null in maintain zip file, cannot remove file from archive");
        }
        HashMap map = new HashMap();
        try {
            try {
                int iR = e.r(lVar, fVar);
                try {
                    if (iR < 0) {
                        throw new g.a.a.c.a("file header not found in zip model, cannot remove file");
                    }
                    if (lVar.i()) {
                        throw new g.a.a.c.a("This is a split archive. Zip file format does not allow updating split/spanned files");
                    }
                    long jCurrentTimeMillis = System.currentTimeMillis();
                    StringBuffer stringBuffer = new StringBuffer(String.valueOf(lVar.h()));
                    stringBuffer.append(jCurrentTimeMillis % 1000);
                    String string = stringBuffer.toString();
                    try {
                        File file3 = new File(string);
                        String string2 = string;
                        while (file3.exists()) {
                            try {
                                try {
                                    string2 = string2;
                                    int i3 = iR;
                                    stringBuffer = null;
                                    long jCurrentTimeMillis2 = System.currentTimeMillis();
                                    H = lVar.h();
                                    StringBuffer stringBuffer2 = new StringBuffer(String.valueOf((Object) H));
                                    stringBuffer2.append(jCurrentTimeMillis2 % 1000);
                                    string2 = stringBuffer2.toString();
                                    try {
                                        file3 = new File(string2);
                                        iR = i3;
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
                                        file = null;
                                        gVar = null;
                                        randomAccessFile = null;
                                        str = string2;
                                        r4 = file;
                                        r3 = gVar;
                                        r15 = randomAccessFile;
                                        z = false;
                                        r1 = r4;
                                        r2 = r3;
                                        r14 = r15;
                                        if (r14 != 0) {
                                            try {
                                                r14.close();
                                            } catch (IOException unused) {
                                                throw new g.a.a.c.a("cannot close input stream or output stream when trying to delete a file from zip file");
                                            }
                                        }
                                        if (r2 != 0) {
                                            r2.close();
                                        }
                                        if (z) {
                                            d(r1, str);
                                        } else {
                                            new File(str).delete();
                                        }
                                        throw th;
                                    }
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
                                    StringBuffer stringBuffer3 = stringBuffer;
                                    StringBuffer stringBuffer4 = stringBuffer3;
                                    z = false;
                                    str = string2;
                                    r14 = stringBuffer4;
                                    r1 = stringBuffer3;
                                    r2 = stringBuffer4;
                                    if (r14 != 0) {
                                        r14.close();
                                    }
                                    if (r2 != 0) {
                                        r2.close();
                                    }
                                    if (z) {
                                        d(r1, str);
                                    } else {
                                        new File(str).delete();
                                    }
                                    throw th;
                                }
                            } catch (g.a.a.c.a e6) {
                                e = e6;
                            } catch (Exception e7) {
                                e = e7;
                            } catch (Throwable th3) {
                                th = th3;
                            }
                        }
                        try {
                            g gVar2 = new g(new File(string2));
                            try {
                                File file4 = new File(lVar.h());
                                try {
                                    RandomAccessFile randomAccessFileB = b(lVar, "r");
                                    try {
                                        N = new g.a.a.a.a(randomAccessFileB).n(r7);
                                        try {
                                            if (N == 0) {
                                                throw new g.a.a.c.a("invalid local file header, cannot remove file from archive");
                                            }
                                            long jP2 = fVar.p();
                                            if (fVar.v() != null) {
                                                try {
                                                    if (fVar.v().c() != -1) {
                                                        jP2 = fVar.v().c();
                                                    }
                                                } catch (g.a.a.c.a e8) {
                                                    e = e8;
                                                } catch (Exception e9) {
                                                    e = e9;
                                                    aVar.a(e);
                                                    throw new g.a.a.c.a(e);
                                                } catch (Throwable th4) {
                                                    th = th4;
                                                    file = file4;
                                                    randomAccessFile = randomAccessFileB;
                                                    gVar = gVar2;
                                                    str = string2;
                                                    r4 = file;
                                                    r3 = gVar;
                                                    r15 = randomAccessFile;
                                                    z = false;
                                                    r1 = r4;
                                                    r2 = r3;
                                                    r14 = r15;
                                                    if (r14 != 0) {
                                                        r14.close();
                                                    }
                                                    if (r2 != 0) {
                                                        r2.close();
                                                    }
                                                    if (z) {
                                                        d(r1, str);
                                                    } else {
                                                        new File(str).delete();
                                                    }
                                                    throw th;
                                                }
                                            }
                                            long j = jP2;
                                            long jF = lVar.b().f();
                                            if (lVar.j() && lVar.g() != null) {
                                                jF = lVar.g().b();
                                            }
                                            long j2 = jF;
                                            ArrayList arrayListA = lVar.a().a();
                                            if (iR == arrayListA.size() - 1) {
                                                jC = j2 - 1;
                                            } else {
                                                f fVar2 = (f) arrayListA.get(iR + 1);
                                                if (fVar2 != null) {
                                                    jP = fVar2.p() - 1;
                                                    if (fVar2.v() != null && fVar2.v().c() != -1) {
                                                        jC = fVar2.v().c() - 1;
                                                    }
                                                } else {
                                                    jP = -1;
                                                }
                                                if (j >= 0 || jP < 0) {
                                                    throw new g.a.a.c.a("invalid offset for start and end of local file, cannot remove file");
                                                }
                                                try {
                                                    if (iR == 0) {
                                                        try {
                                                            if (lVar.a().a().size() > 1) {
                                                                file2 = file4;
                                                                H = randomAccessFileB;
                                                                fVar = gVar2;
                                                                string2 = string2;
                                                                i2 = iR;
                                                                a(randomAccessFileB, gVar2, jP + 1, j2, aVar);
                                                            } else {
                                                                file2 = file4;
                                                                H = randomAccessFileB;
                                                                fVar = gVar2;
                                                                string2 = string2;
                                                                i2 = iR;
                                                            }
                                                        } catch (g.a.a.c.a e10) {
                                                            e = e10;
                                                            file2 = file4;
                                                            fVar = gVar2;
                                                            string2 = string2;
                                                            aVar.a(e);
                                                            throw e;
                                                        } catch (Exception e11) {
                                                            e = e11;
                                                            file2 = file4;
                                                            fVar = gVar2;
                                                            string2 = string2;
                                                            aVar.a(e);
                                                            throw new g.a.a.c.a(e);
                                                        } catch (Throwable th5) {
                                                            th = th5;
                                                            file2 = file4;
                                                            H = randomAccessFileB;
                                                            fVar = gVar2;
                                                            string2 = string2;
                                                            r3 = fVar;
                                                            str = string2;
                                                            r15 = H;
                                                            r4 = file2;
                                                            z = false;
                                                            r1 = r4;
                                                            r2 = r3;
                                                            r14 = r15;
                                                            if (r14 != 0) {
                                                                r14.close();
                                                            }
                                                            if (r2 != 0) {
                                                                r2.close();
                                                            }
                                                            if (z) {
                                                                d(r1, str);
                                                            } else {
                                                                new File(str).delete();
                                                            }
                                                            throw th;
                                                        }
                                                    } else {
                                                        file2 = file4;
                                                        H = randomAccessFileB;
                                                        fVar = gVar2;
                                                        string2 = string2;
                                                        i2 = iR;
                                                        try {
                                                            if (i2 == arrayListA.size() - 1) {
                                                                a(H, fVar, 0L, j, aVar);
                                                                H = H;
                                                                fVar = fVar;
                                                            } else {
                                                                a(H, fVar, 0L, j, aVar);
                                                                a(H, fVar, jP + 1, j2, aVar);
                                                                H = H;
                                                                fVar = fVar;
                                                            }
                                                        } catch (g.a.a.c.a e12) {
                                                            e = e12;
                                                            N = fVar;
                                                            r6 = N;
                                                            aVar.a(e);
                                                            throw e;
                                                        } catch (Exception e13) {
                                                            e = e13;
                                                            N = fVar;
                                                            r5 = N;
                                                            aVar.a(e);
                                                            throw new g.a.a.c.a(e);
                                                        } catch (Throwable th6) {
                                                            th = th6;
                                                            N = fVar;
                                                            r7 = file2;
                                                            H = H;
                                                            str = string2;
                                                            r15 = H;
                                                            r4 = r7;
                                                            r3 = N;
                                                            z = false;
                                                            r1 = r4;
                                                            r2 = r3;
                                                            r14 = r15;
                                                            if (r14 != 0) {
                                                                r14.close();
                                                            }
                                                            if (r2 != 0) {
                                                                r2.close();
                                                            }
                                                            if (z) {
                                                                d(r1, str);
                                                            } else {
                                                                new File(str).delete();
                                                            }
                                                            throw th;
                                                        }
                                                    }
                                                    if (aVar.d()) {
                                                        try {
                                                            aVar.i(3);
                                                            aVar.j(0);
                                                            if (H != 0) {
                                                                try {
                                                                    H.close();
                                                                } catch (IOException unused2) {
                                                                    throw new g.a.a.c.a("cannot close input stream or output stream when trying to delete a file from zip file");
                                                                }
                                                            }
                                                            fVar.close();
                                                            new File(string2).delete();
                                                            return null;
                                                        } catch (g.a.a.c.a e14) {
                                                            e = e14;
                                                            aVar.a(e);
                                                            throw e;
                                                        } catch (Exception e15) {
                                                            e = e15;
                                                            aVar.a(e);
                                                            throw new g.a.a.c.a(e);
                                                        } catch (Throwable th7) {
                                                            th = th7;
                                                            r3 = fVar;
                                                            str = string2;
                                                            r15 = H;
                                                            r4 = file2;
                                                            z = false;
                                                            r1 = r4;
                                                            r2 = r3;
                                                            r14 = r15;
                                                            if (r14 != 0) {
                                                                r14.close();
                                                            }
                                                            if (r2 != 0) {
                                                                r2.close();
                                                            }
                                                            if (z) {
                                                                d(r1, str);
                                                            } else {
                                                                new File(str).delete();
                                                            }
                                                            throw th;
                                                        }
                                                    }
                                                    try {
                                                        lVar.b().o(fVar.c());
                                                        lVar.b().r(lVar.b().h() - 1);
                                                        lVar.b().s(lVar.b().i() - 1);
                                                        lVar.a().a().remove(i2);
                                                        int i4 = i2;
                                                        fVar = fVar;
                                                        while (i4 < lVar.a().a().size()) {
                                                            ?? r8 = fVar;
                                                            File file5 = file2;
                                                            long jP3 = ((f) lVar.a().a().get(i4)).p();
                                                            if (((f) lVar.a().a().get(i4)).v() != null && ((f) lVar.a().a().get(i4)).v().c() != -1) {
                                                                jP3 = ((f) lVar.a().a().get(i4)).v().c();
                                                            }
                                                            ((f) lVar.a().a().get(i4)).T((jP3 - (jP - j)) - 1);
                                                            i4++;
                                                            file2 = file5;
                                                            fVar = r8;
                                                        }
                                                        N = fVar;
                                                        try {
                                                            new g.a.a.a.b().d(lVar, N);
                                                            try {
                                                                map.put("offsetCentralDir", Long.toString(lVar.b().f()));
                                                                if (H != 0) {
                                                                    try {
                                                                        H.close();
                                                                    } catch (IOException unused3) {
                                                                        throw new g.a.a.c.a("cannot close input stream or output stream when trying to delete a file from zip file");
                                                                    }
                                                                }
                                                                N.close();
                                                                d(file2, string2);
                                                                return map;
                                                            } catch (g.a.a.c.a e16) {
                                                                e = e16;
                                                                r6 = N;
                                                                aVar.a(e);
                                                                throw e;
                                                            } catch (Exception e17) {
                                                                e = e17;
                                                                r5 = N;
                                                                aVar.a(e);
                                                                throw new g.a.a.c.a(e);
                                                            } catch (Throwable th8) {
                                                                th = th8;
                                                                r1 = file2;
                                                                str = string2;
                                                                r14 = H;
                                                                z = true;
                                                                r2 = N;
                                                                if (r14 != 0) {
                                                                    r14.close();
                                                                }
                                                                if (r2 != 0) {
                                                                    r2.close();
                                                                }
                                                                if (z) {
                                                                    d(r1, str);
                                                                } else {
                                                                    new File(str).delete();
                                                                }
                                                                throw th;
                                                            }
                                                        } catch (g.a.a.c.a e18) {
                                                            e = e18;
                                                            r6 = N;
                                                            aVar.a(e);
                                                            throw e;
                                                        } catch (Exception e19) {
                                                            e = e19;
                                                            r5 = N;
                                                            aVar.a(e);
                                                            throw new g.a.a.c.a(e);
                                                        } catch (Throwable th9) {
                                                            th = th9;
                                                            r7 = file2;
                                                            str = string2;
                                                            r15 = H;
                                                            r4 = r7;
                                                            r3 = N;
                                                            z = false;
                                                            r1 = r4;
                                                            r2 = r3;
                                                            r14 = r15;
                                                            if (r14 != 0) {
                                                                r14.close();
                                                            }
                                                            if (r2 != 0) {
                                                                r2.close();
                                                            }
                                                            if (z) {
                                                                d(r1, str);
                                                            } else {
                                                                new File(str).delete();
                                                            }
                                                            throw th;
                                                        }
                                                    } catch (g.a.a.c.a e20) {
                                                        e = e20;
                                                        N = fVar;
                                                    } catch (Exception e21) {
                                                        e = e21;
                                                        N = fVar;
                                                    } catch (Throwable th10) {
                                                        th = th10;
                                                        N = fVar;
                                                    }
                                                } catch (g.a.a.c.a e22) {
                                                    e = e22;
                                                } catch (Exception e23) {
                                                    e = e23;
                                                } catch (Throwable th11) {
                                                    th = th11;
                                                }
                                            }
                                            jP = jC;
                                            if (j >= 0) {
                                            }
                                            throw new g.a.a.c.a("invalid offset for start and end of local file, cannot remove file");
                                        } catch (g.a.a.c.a e24) {
                                            e = e24;
                                        } catch (Exception e25) {
                                            e = e25;
                                        } catch (Throwable th12) {
                                            th = th12;
                                        }
                                    } catch (g.a.a.c.a e26) {
                                        e = e26;
                                        N = gVar2;
                                        string2 = string2;
                                    } catch (Exception e27) {
                                        e = e27;
                                        N = gVar2;
                                        string2 = string2;
                                    } catch (Throwable th13) {
                                        th = th13;
                                        r7 = file4;
                                        H = randomAccessFileB;
                                        N = gVar2;
                                        string2 = string2;
                                    }
                                } catch (g.a.a.c.a e28) {
                                    e = e28;
                                    N = gVar2;
                                    string2 = string2;
                                } catch (Exception e29) {
                                    e = e29;
                                    N = gVar2;
                                    string2 = string2;
                                } catch (Throwable th14) {
                                    th = th14;
                                    r1 = file4;
                                    r2 = gVar2;
                                    z = false;
                                    r14 = 0;
                                    str = string2;
                                }
                            } catch (g.a.a.c.a e30) {
                                e = e30;
                                N = gVar2;
                                string2 = string2;
                            } catch (Exception e31) {
                                e = e31;
                                N = gVar2;
                                string2 = string2;
                            } catch (Throwable th15) {
                                th = th15;
                                r2 = gVar2;
                                r1 = 0;
                                z = false;
                                str = string2;
                                r14 = 0;
                            }
                        } catch (g.a.a.c.a e32) {
                            e = e32;
                            stringBuffer = null;
                        } catch (FileNotFoundException e33) {
                            throw new g.a.a.c.a(e33);
                        } catch (Exception e34) {
                            e = e34;
                            stringBuffer = null;
                            aVar.a(e);
                            throw new g.a.a.c.a(e);
                        } catch (Throwable th16) {
                            th = th16;
                            stringBuffer = null;
                            StringBuffer stringBuffer5 = stringBuffer;
                            StringBuffer stringBuffer6 = stringBuffer5;
                            z = false;
                            str = string2;
                            r14 = stringBuffer6;
                            r1 = stringBuffer5;
                            r2 = stringBuffer6;
                            if (r14 != 0) {
                                r14.close();
                            }
                            if (r2 != 0) {
                                r2.close();
                            }
                            if (z) {
                                d(r1, str);
                            } else {
                                new File(str).delete();
                            }
                            throw th;
                        }
                    } catch (g.a.a.c.a e35) {
                        e = e35;
                    } catch (Exception e36) {
                        e = e36;
                    } catch (Throwable th17) {
                        th = th17;
                        r1 = 0;
                        r14 = 0;
                        z = false;
                        str = string;
                        r2 = 0;
                    }
                } catch (g.a.a.c.a e37) {
                    e = e37;
                } catch (Exception e38) {
                    e = e38;
                    aVar.a(e);
                    throw new g.a.a.c.a(e);
                } catch (Throwable th18) {
                    th = th18;
                    Object obj3 = null;
                    Object obj4 = obj3;
                    r15 = obj4;
                    r4 = obj3;
                    r3 = obj4;
                    z = false;
                    r1 = r4;
                    r2 = r3;
                    r14 = r15;
                    if (r14 != 0) {
                        r14.close();
                    }
                    if (r2 != 0) {
                        r2.close();
                    }
                    if (z) {
                        d(r1, str);
                    } else {
                        new File(str).delete();
                    }
                    throw th;
                }
            } catch (Throwable th19) {
                th = th19;
                r2 = obj;
                r14 = obj2;
                r1 = r7;
            }
        } catch (g.a.a.c.a e39) {
            e = e39;
        } catch (Exception e40) {
            e = e40;
        } catch (Throwable th20) {
            th = th20;
            str = null;
        }
        aVar.a(e);
        throw e;
    }
}
