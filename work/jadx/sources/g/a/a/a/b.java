package g.a.a.a;

import g.a.a.d.g;
import g.a.a.e.f;
import g.a.a.e.i;
import g.a.a.e.j;
import g.a.a.e.l;
import g.a.a.h.d;
import g.a.a.h.e;
import java.io.IOException;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: HeaderWriter.java */
/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final int f7345a = 50;

    private byte[] a(List list) throws g.a.a.c.a {
        if (list == null) {
            throw new g.a.a.c.a("input byte array list is null, cannot conver to byte array");
        }
        if (list.size() <= 0) {
            return null;
        }
        byte[] bArr = new byte[list.size()];
        for (int i2 = 0; i2 < list.size(); i2++) {
            bArr[i2] = Byte.parseByte((String) list.get(i2));
        }
        return bArr;
    }

    private void b(byte[] bArr, List list) throws g.a.a.c.a {
        if (list == null || bArr == null) {
            throw new g.a.a.c.a("one of the input parameters is null, cannot copy byte array to array list");
        }
        for (byte b2 : bArr) {
            list.add(Byte.toString(b2));
        }
    }

    private int c(ArrayList arrayList, int i2) throws g.a.a.c.a {
        if (arrayList == null) {
            throw new g.a.a.c.a("file headers are null, cannot calculate number of entries on this disk");
        }
        int i3 = 0;
        for (int i4 = 0; i4 < arrayList.size(); i4++) {
            if (((f) arrayList.get(i4)).g() == i2) {
                i3++;
            }
        }
        return i3;
    }

    private void e(l lVar, OutputStream outputStream) throws g.a.a.c.a {
        int iB = 0;
        try {
            if (outputStream instanceof g) {
                lVar.b().o(((g) outputStream).c());
                iB = ((g) outputStream).b();
            }
            if (lVar.j()) {
                if (lVar.g() == null) {
                    lVar.r(new j());
                }
                if (lVar.f() == null) {
                    lVar.q(new i());
                }
                lVar.f().d(iB);
                lVar.f().g(iB + 1);
            }
            lVar.b().m(iB);
            lVar.b().n(iB);
        } catch (IOException e2) {
            throw new g.a.a.c.a(e2);
        }
    }

    private int f(l lVar, OutputStream outputStream, List list) throws g.a.a.c.a {
        if (lVar == null || outputStream == null) {
            throw new g.a.a.c.a("input parameters is null, cannot write central directory");
        }
        if (lVar.a() == null || lVar.a().a() == null || lVar.a().a().size() <= 0) {
            return 0;
        }
        int i2 = 0;
        for (int i3 = 0; i3 < lVar.a().a().size(); i3++) {
            i2 += i(lVar, (f) lVar.a().a().get(i3), outputStream, list);
        }
        return i2;
    }

    private void g(l lVar, OutputStream outputStream, int i2, long j, List list) throws g.a.a.c.a {
        if (lVar == null || outputStream == null) {
            throw new g.a.a.c.a("zip model or output stream is null, cannot write end of central directory record");
        }
        try {
            byte[] bArr = new byte[2];
            byte[] bArr2 = new byte[4];
            byte[] bArr3 = new byte[8];
            d.j(bArr2, 0, (int) lVar.b().g());
            b(bArr2, list);
            d.l(bArr, 0, (short) lVar.b().d());
            b(bArr, list);
            d.l(bArr, 0, (short) lVar.b().e());
            b(bArr, list);
            if (lVar.a() == null || lVar.a().a() == null) {
                throw new g.a.a.c.a("invalid central directory/file headers, cannot write end of central directory record");
            }
            int size = lVar.a().a().size();
            d.l(bArr, 0, (short) (lVar.i() ? c(lVar.a().a(), lVar.b().d()) : size));
            b(bArr, list);
            d.l(bArr, 0, (short) size);
            b(bArr, list);
            d.j(bArr2, 0, i2);
            b(bArr2, list);
            if (j > 4294967295L) {
                d.k(bArr3, 0, 4294967295L);
                System.arraycopy(bArr3, 0, bArr2, 0, 4);
                b(bArr2, list);
            } else {
                d.k(bArr3, 0, j);
                System.arraycopy(bArr3, 0, bArr2, 0, 4);
                b(bArr2, list);
            }
            int iC = lVar.b().a() != null ? lVar.b().c() : 0;
            d.l(bArr, 0, (short) iC);
            b(bArr, list);
            if (iC > 0) {
                b(lVar.b().b(), list);
            }
        } catch (Exception e2) {
            throw new g.a.a.c.a(e2);
        }
    }

    private int i(l lVar, f fVar, OutputStream outputStream, List list) throws g.a.a.c.a {
        boolean z;
        boolean z2;
        int i2;
        int iL;
        if (fVar == null || outputStream == null) {
            throw new g.a.a.c.a("input parameters is null, cannot write local file header");
        }
        try {
            byte[] bArr = new byte[2];
            byte[] bArr2 = new byte[4];
            byte[] bArr3 = new byte[8];
            byte[] bArr4 = new byte[2];
            byte[] bArr5 = new byte[4];
            d.j(bArr2, 0, fVar.r());
            b(bArr2, list);
            d.l(bArr, 0, (short) fVar.t());
            b(bArr, list);
            d.l(bArr, 0, (short) fVar.u());
            b(bArr, list);
            b(fVar.n(), list);
            d.l(bArr, 0, (short) fVar.d());
            b(bArr, list);
            d.j(bArr2, 0, fVar.o());
            b(bArr2, list);
            d.j(bArr2, 0, (int) fVar.e());
            b(bArr2, list);
            if (fVar.c() >= 4294967295L || fVar.s() + 50 >= 4294967295L) {
                d.k(bArr3, 0, 4294967295L);
                System.arraycopy(bArr3, 0, bArr2, 0, 4);
                b(bArr2, list);
                b(bArr2, list);
                z = true;
            } else {
                d.k(bArr3, 0, fVar.c());
                System.arraycopy(bArr3, 0, bArr2, 0, 4);
                b(bArr2, list);
                d.k(bArr3, 0, fVar.s());
                System.arraycopy(bArr3, 0, bArr2, 0, 4);
                b(bArr2, list);
                z = false;
            }
            d.l(bArr, 0, (short) fVar.m());
            b(bArr, list);
            byte[] bArr6 = new byte[4];
            if (fVar.p() > 4294967295L) {
                d.k(bArr3, 0, 4294967295L);
                System.arraycopy(bArr3, 0, bArr6, 0, 4);
                z2 = true;
            } else {
                d.k(bArr3, 0, fVar.p());
                System.arraycopy(bArr3, 0, bArr6, 0, 4);
                z2 = false;
            }
            if (z || z2) {
                i2 = z ? 20 : 4;
                if (z2) {
                    i2 += 8;
                }
            } else {
                i2 = 0;
            }
            if (fVar.b() != null) {
                i2 += 11;
            }
            d.l(bArr, 0, (short) i2);
            b(bArr, list);
            b(bArr4, list);
            d.l(bArr, 0, (short) fVar.g());
            b(bArr, list);
            b(bArr4, list);
            if (fVar.i() != null) {
                b(fVar.i(), list);
            } else {
                b(bArr5, list);
            }
            b(bArr6, list);
            if (e.v(lVar.c())) {
                byte[] bytes = fVar.l().getBytes(lVar.c());
                b(bytes, list);
                iL = bytes.length;
            } else {
                b(e.f(fVar.l()), list);
                iL = e.l(fVar.l());
            }
            int i3 = 46 + iL;
            if (z || z2) {
                lVar.s(true);
                d.l(bArr, 0, (short) 1);
                b(bArr, list);
                int i4 = i3 + 2;
                int i5 = z ? 16 : 0;
                if (z2) {
                    i5 += 8;
                }
                d.l(bArr, 0, (short) i5);
                b(bArr, list);
                i3 = i4 + 2;
                if (z) {
                    d.k(bArr3, 0, fVar.s());
                    b(bArr3, list);
                    d.k(bArr3, 0, fVar.c());
                    b(bArr3, list);
                    i3 = i3 + 8 + 8;
                }
                if (z2) {
                    d.k(bArr3, 0, fVar.p());
                    b(bArr3, list);
                    i3 += 8;
                }
            }
            if (fVar.b() == null) {
                return i3;
            }
            g.a.a.e.a aVarB = fVar.b();
            d.l(bArr, 0, (short) aVarB.d());
            b(bArr, list);
            d.l(bArr, 0, (short) aVarB.c());
            b(bArr, list);
            d.l(bArr, 0, (short) aVarB.f());
            b(bArr, list);
            b(aVarB.e().getBytes(), list);
            b(new byte[]{(byte) aVarB.a()}, list);
            d.l(bArr, 0, (short) aVarB.b());
            b(bArr, list);
            return i3 + 11;
        } catch (Exception e2) {
            throw new g.a.a.c.a(e2);
        }
    }

    private void k(l lVar, OutputStream outputStream, List list) throws g.a.a.c.a {
        if (lVar == null || outputStream == null) {
            throw new g.a.a.c.a("zip model or output stream is null, cannot write zip64 end of central directory locator");
        }
        try {
            byte[] bArr = new byte[4];
            byte[] bArr2 = new byte[8];
            d.j(bArr, 0, 117853008);
            b(bArr, list);
            d.j(bArr, 0, lVar.f().a());
            b(bArr, list);
            d.k(bArr2, 0, lVar.f().b());
            b(bArr2, list);
            d.j(bArr, 0, lVar.f().c());
            b(bArr, list);
        } catch (g.a.a.c.a e2) {
            throw e2;
        } catch (Exception e3) {
            throw new g.a.a.c.a(e3);
        }
    }

    private void l(l lVar, OutputStream outputStream, int i2, long j, List list) throws g.a.a.c.a {
        int i3;
        if (lVar == null || outputStream == null) {
            throw new g.a.a.c.a("zip model or output stream is null, cannot write zip64 end of central directory record");
        }
        try {
            byte[] bArr = new byte[2];
            byte[] bArr2 = new byte[2];
            byte[] bArr3 = new byte[4];
            byte[] bArr4 = new byte[8];
            d.j(bArr3, 0, 101075792);
            b(bArr3, list);
            d.k(bArr4, 0, 44L);
            b(bArr4, list);
            if (lVar.a() == null || lVar.a().a() == null || lVar.a().a().size() <= 0) {
                b(bArr2, list);
                b(bArr2, list);
            } else {
                d.l(bArr, 0, (short) ((f) lVar.a().a().get(0)).t());
                b(bArr, list);
                d.l(bArr, 0, (short) ((f) lVar.a().a().get(0)).u());
                b(bArr, list);
            }
            d.j(bArr3, 0, lVar.b().d());
            b(bArr3, list);
            d.j(bArr3, 0, lVar.b().e());
            b(bArr3, list);
            if (lVar.a() == null || lVar.a().a() == null) {
                throw new g.a.a.c.a("invalid central directory/file headers, cannot write end of central directory record");
            }
            int size = lVar.a().a().size();
            if (lVar.i()) {
                c(lVar.a().a(), lVar.b().d());
                i3 = 0;
            } else {
                i3 = size;
            }
            d.k(bArr4, 0, i3);
            b(bArr4, list);
            d.k(bArr4, 0, size);
            b(bArr4, list);
            d.k(bArr4, 0, i2);
            b(bArr4, list);
            d.k(bArr4, 0, j);
            b(bArr4, list);
        } catch (g.a.a.c.a e2) {
            throw e2;
        } catch (Exception e3) {
            throw new g.a.a.c.a(e3);
        }
    }

    private void m(l lVar, OutputStream outputStream, byte[] bArr) throws g.a.a.c.a {
        if (bArr == null) {
            throw new g.a.a.c.a("invalid buff to write as zip headers");
        }
        try {
            if ((outputStream instanceof g) && ((g) outputStream).a(bArr.length)) {
                d(lVar, outputStream);
            } else {
                outputStream.write(bArr);
            }
        } catch (IOException e2) {
            throw new g.a.a.c.a(e2);
        }
    }

    public void d(l lVar, OutputStream outputStream) {
        if (lVar == null || outputStream == null) {
            throw new g.a.a.c.a("input parameters is null, cannot finalize zip file");
        }
        try {
            e(lVar, outputStream);
            long jF = lVar.b().f();
            ArrayList arrayList = new ArrayList();
            int iF = f(lVar, outputStream, arrayList);
            if (lVar.j()) {
                if (lVar.g() == null) {
                    lVar.r(new j());
                }
                if (lVar.f() == null) {
                    lVar.q(new i());
                }
                lVar.f().e(((long) iF) + jF);
                if (outputStream instanceof g) {
                    lVar.f().d(((g) outputStream).b());
                    lVar.f().g(((g) outputStream).b() + 1);
                } else {
                    lVar.f().d(0);
                    lVar.f().g(1);
                }
                l(lVar, outputStream, iF, jF, arrayList);
                k(lVar, outputStream, arrayList);
            }
            g(lVar, outputStream, iF, jF, arrayList);
            m(lVar, outputStream, a(arrayList));
        } catch (g.a.a.c.a e2) {
            throw e2;
        } catch (Exception e3) {
            throw new g.a.a.c.a(e3);
        }
    }

    public int h(g.a.a.e.g gVar, OutputStream outputStream) throws g.a.a.c.a, IOException {
        if (gVar == null || outputStream == null) {
            throw new g.a.a.c.a("input parameters is null, cannot write extended local header");
        }
        ArrayList arrayList = new ArrayList();
        byte[] bArr = new byte[4];
        d.j(bArr, 0, 134695760);
        b(bArr, arrayList);
        d.j(bArr, 0, (int) gVar.d());
        b(bArr, arrayList);
        long jB = gVar.b();
        if (jB >= 2147483647L) {
            jB = 2147483647L;
        }
        d.j(bArr, 0, (int) jB);
        b(bArr, arrayList);
        long jO = gVar.o();
        d.j(bArr, 0, (int) (jO < 2147483647L ? jO : 2147483647L));
        b(bArr, arrayList);
        byte[] bArrA = a(arrayList);
        outputStream.write(bArrA);
        return bArrA.length;
    }

    public int j(l lVar, g.a.a.e.g gVar, OutputStream outputStream) throws g.a.a.c.a {
        boolean z;
        if (gVar == null) {
            throw new g.a.a.c.a("input parameters are null, cannot write local file header");
        }
        try {
            ArrayList arrayList = new ArrayList();
            byte[] bArr = new byte[2];
            byte[] bArr2 = new byte[4];
            byte[] bArr3 = new byte[8];
            byte[] bArr4 = new byte[8];
            d.j(bArr2, 0, gVar.n());
            b(bArr2, arrayList);
            d.l(bArr, 0, (short) gVar.p());
            b(bArr, arrayList);
            b(gVar.j(), arrayList);
            d.l(bArr, 0, (short) gVar.c());
            b(bArr, arrayList);
            d.j(bArr2, 0, gVar.k());
            b(bArr2, arrayList);
            d.j(bArr2, 0, (int) gVar.d());
            b(bArr2, arrayList);
            if (gVar.o() + 50 >= 4294967295L) {
                d.k(bArr3, 0, 4294967295L);
                System.arraycopy(bArr3, 0, bArr2, 0, 4);
                b(bArr2, arrayList);
                b(bArr2, arrayList);
                lVar.s(true);
                gVar.M(true);
                z = true;
            } else {
                d.k(bArr3, 0, gVar.b());
                System.arraycopy(bArr3, 0, bArr2, 0, 4);
                b(bArr2, arrayList);
                d.k(bArr3, 0, gVar.o());
                System.arraycopy(bArr3, 0, bArr2, 0, 4);
                b(bArr2, arrayList);
                gVar.M(false);
                z = false;
            }
            d.l(bArr, 0, (short) gVar.i());
            b(bArr, arrayList);
            int i2 = z ? 20 : 0;
            if (gVar.a() != null) {
                i2 += 11;
            }
            d.l(bArr, 0, (short) i2);
            b(bArr, arrayList);
            if (e.v(lVar.c())) {
                b(gVar.h().getBytes(lVar.c()), arrayList);
            } else {
                b(e.f(gVar.h()), arrayList);
            }
            if (z) {
                d.l(bArr, 0, (short) 1);
                b(bArr, arrayList);
                d.l(bArr, 0, (short) 16);
                b(bArr, arrayList);
                d.k(bArr3, 0, gVar.o());
                b(bArr3, arrayList);
                b(bArr4, arrayList);
            }
            if (gVar.a() != null) {
                g.a.a.e.a aVarA = gVar.a();
                d.l(bArr, 0, (short) aVarA.d());
                b(bArr, arrayList);
                d.l(bArr, 0, (short) aVarA.c());
                b(bArr, arrayList);
                d.l(bArr, 0, (short) aVarA.f());
                b(bArr, arrayList);
                b(aVarA.e().getBytes(), arrayList);
                b(new byte[]{(byte) aVarA.a()}, arrayList);
                d.l(bArr, 0, (short) aVarA.b());
                b(bArr, arrayList);
            }
            byte[] bArrA = a(arrayList);
            outputStream.write(bArrA);
            return bArrA.length;
        } catch (g.a.a.c.a e2) {
            throw e2;
        } catch (Exception e3) {
            throw new g.a.a.c.a(e3);
        }
    }
}
