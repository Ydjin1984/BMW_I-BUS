package g.a.a.a;

import g.a.a.e.e;
import g.a.a.e.f;
import g.a.a.e.g;
import g.a.a.e.i;
import g.a.a.e.j;
import g.a.a.e.k;
import g.a.a.e.l;
import g.a.a.h.d;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.util.ArrayList;

/* JADX INFO: compiled from: HeaderReader.java */
/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private RandomAccessFile f7343a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private l f7344b;

    public a(RandomAccessFile randomAccessFile) {
        this.f7343a = null;
        this.f7343a = randomAccessFile;
    }

    private byte[] a(byte[] bArr) throws g.a.a.c.a {
        if (bArr == null) {
            throw new g.a.a.c.a("input parameter is null, cannot expand to 8 bytes");
        }
        if (bArr.length == 4) {
            return new byte[]{bArr[0], bArr[1], bArr[2], bArr[3], 0, 0, 0, 0};
        }
        throw new g.a.a.c.a("invalid byte length, cannot expand to 8 bytes");
    }

    private g.a.a.e.a b(ArrayList arrayList) throws g.a.a.c.a {
        if (arrayList == null) {
            return null;
        }
        for (int i2 = 0; i2 < arrayList.size(); i2++) {
            e eVar = (e) arrayList.get(i2);
            if (eVar != null && eVar.b() == 39169) {
                if (eVar.a() == null) {
                    throw new g.a.a.c.a("corrput AES extra data records");
                }
                g.a.a.e.a aVar = new g.a.a.e.a();
                aVar.j(39169L);
                aVar.i(eVar.c());
                byte[] bArrA = eVar.a();
                aVar.l(d.i(bArrA, 0));
                byte[] bArr = new byte[2];
                System.arraycopy(bArrA, 2, bArr, 0, 2);
                aVar.k(new String(bArr));
                aVar.g(bArrA[4] & 255);
                aVar.h(d.i(bArrA, 5));
                return aVar;
            }
        }
        return null;
    }

    private void d(f fVar) throws g.a.a.c.a {
        g.a.a.e.a aVarB;
        if (fVar == null) {
            throw new g.a.a.c.a("file header is null in reading Zip64 Extended Info");
        }
        if (fVar.j() == null || fVar.j().size() <= 0 || (aVarB = b(fVar.j())) == null) {
            return;
        }
        fVar.z(aVarB);
        fVar.I(99);
    }

    private void e(g gVar) throws g.a.a.c.a {
        g.a.a.e.a aVarB;
        if (gVar == null) {
            throw new g.a.a.c.a("file header is null in reading Zip64 Extended Info");
        }
        if (gVar.f() == null || gVar.f().size() <= 0 || (aVarB = b(gVar.f())) == null) {
            return;
        }
        gVar.s(aVarB);
        gVar.z(99);
    }

    private void f(f fVar) throws g.a.a.c.a {
        if (this.f7343a == null) {
            throw new g.a.a.c.a("invalid file handler when trying to read extra data record");
        }
        if (fVar == null) {
            throw new g.a.a.c.a("file header is null");
        }
        int iK = fVar.k();
        if (iK <= 0) {
            return;
        }
        fVar.K(l(iK));
    }

    private void g(g gVar) throws g.a.a.c.a {
        if (this.f7343a == null) {
            throw new g.a.a.c.a("invalid file handler when trying to read extra data record");
        }
        if (gVar == null) {
            throw new g.a.a.c.a("file header is null");
        }
        int iG = gVar.g();
        if (iG <= 0) {
            return;
        }
        gVar.A(l(iG));
    }

    private void h(f fVar) throws g.a.a.c.a {
        k kVarQ;
        if (fVar == null) {
            throw new g.a.a.c.a("file header is null in reading Zip64 Extended Info");
        }
        if (fVar.j() == null || fVar.j().size() <= 0 || (kVarQ = q(fVar.j(), fVar.s(), fVar.c(), fVar.p(), fVar.g())) == null) {
            return;
        }
        fVar.Z(kVarQ);
        if (kVarQ.d() != -1) {
            fVar.W(kVarQ.d());
        }
        if (kVarQ.a() != -1) {
            fVar.A(kVarQ.a());
        }
        if (kVarQ.c() != -1) {
            fVar.T(kVarQ.c());
        }
        if (kVarQ.b() != -1) {
            fVar.G(kVarQ.b());
        }
    }

    private void i(g gVar) throws g.a.a.c.a {
        k kVarQ;
        if (gVar == null) {
            throw new g.a.a.c.a("file header is null in reading Zip64 Extended Info");
        }
        if (gVar.f() == null || gVar.f().size() <= 0 || (kVarQ = q(gVar.f(), gVar.o(), gVar.b(), -1L, -1)) == null) {
            return;
        }
        gVar.N(kVarQ);
        if (kVarQ.d() != -1) {
            gVar.K(kVarQ.d());
        }
        if (kVarQ.a() != -1) {
            gVar.t(kVarQ.a());
        }
    }

    private g.a.a.e.b j() throws g.a.a.c.a {
        if (this.f7343a == null) {
            throw new g.a.a.c.a("random access file was null", 3);
        }
        if (this.f7344b.b() == null) {
            throw new g.a.a.c.a("EndCentralRecord was null, maybe a corrupt zip file");
        }
        try {
            g.a.a.e.b bVar = new g.a.a.e.b();
            ArrayList arrayList = new ArrayList();
            g.a.a.e.d dVarB = this.f7344b.b();
            long jF = dVarB.f();
            int iH = dVarB.h();
            if (this.f7344b.j()) {
                jF = this.f7344b.g().b();
                iH = (int) this.f7344b.g().d();
            }
            this.f7343a.seek(jF);
            byte[] bArr = new byte[4];
            byte[] bArr2 = new byte[2];
            for (int i2 = 0; i2 < iH; i2++) {
                f fVar = new f();
                m(this.f7343a, bArr);
                int iE = d.e(bArr, 0);
                boolean z = true;
                if (iE != 33639248) {
                    StringBuffer stringBuffer = new StringBuffer("Expected central directory entry not found (#");
                    stringBuffer.append(i2 + 1);
                    stringBuffer.append(")");
                    throw new g.a.a.c.a(stringBuffer.toString());
                }
                fVar.V(iE);
                m(this.f7343a, bArr2);
                fVar.X(d.i(bArr2, 0));
                m(this.f7343a, bArr2);
                fVar.Y(d.i(bArr2, 0));
                m(this.f7343a, bArr2);
                fVar.P((d.i(bArr2, 0) & 2048) != 0);
                byte b2 = bArr2[0];
                if ((b2 & 1) != 0) {
                    fVar.H(true);
                }
                fVar.Q((byte[]) bArr2.clone());
                fVar.E((b2 >> 3) == 1);
                m(this.f7343a, bArr2);
                fVar.B(d.i(bArr2, 0));
                m(this.f7343a, bArr);
                fVar.S(d.e(bArr, 0));
                m(this.f7343a, bArr);
                fVar.C(d.e(bArr, 0));
                fVar.D((byte[]) bArr.clone());
                m(this.f7343a, bArr);
                fVar.A(d.g(a(bArr), 0));
                m(this.f7343a, bArr);
                fVar.W(d.g(a(bArr), 0));
                m(this.f7343a, bArr2);
                int i3 = d.i(bArr2, 0);
                fVar.O(i3);
                m(this.f7343a, bArr2);
                fVar.L(d.i(bArr2, 0));
                m(this.f7343a, bArr2);
                int i4 = d.i(bArr2, 0);
                fVar.M(new String(bArr2));
                m(this.f7343a, bArr2);
                fVar.G(d.i(bArr2, 0));
                m(this.f7343a, bArr2);
                fVar.R((byte[]) bArr2.clone());
                m(this.f7343a, bArr);
                fVar.J((byte[]) bArr.clone());
                m(this.f7343a, bArr);
                fVar.T(d.g(a(bArr), 0) & 4294967295L);
                if (i3 > 0) {
                    byte[] bArr3 = new byte[i3];
                    m(this.f7343a, bArr3);
                    String str = g.a.a.h.e.v(this.f7344b.c()) ? new String(bArr3, this.f7344b.c()) : g.a.a.h.e.g(bArr3, fVar.y());
                    if (str == null) {
                        throw new g.a.a.c.a("fileName is null when reading central directory");
                    }
                    StringBuffer stringBuffer2 = new StringBuffer(":");
                    stringBuffer2.append(System.getProperty("file.separator"));
                    if (str.indexOf(stringBuffer2.toString()) >= 0) {
                        StringBuffer stringBuffer3 = new StringBuffer(":");
                        stringBuffer3.append(System.getProperty("file.separator"));
                        str = str.substring(str.indexOf(stringBuffer3.toString()) + 2);
                    }
                    fVar.N(str);
                    if (!str.endsWith("/") && !str.endsWith("\\")) {
                        z = false;
                    }
                    fVar.F(z);
                } else {
                    fVar.N(null);
                }
                f(fVar);
                h(fVar);
                d(fVar);
                if (i4 > 0) {
                    byte[] bArr4 = new byte[i4];
                    m(this.f7343a, bArr4);
                    fVar.M(new String(bArr4));
                }
                arrayList.add(fVar);
            }
            bVar.b(arrayList);
            g.a.a.e.c cVar = new g.a.a.e.c();
            m(this.f7343a, bArr);
            int iE2 = d.e(bArr, 0);
            if (iE2 != 84233040) {
                return bVar;
            }
            cVar.a(iE2);
            m(this.f7343a, bArr2);
            int i5 = d.i(bArr2, 0);
            cVar.c(i5);
            if (i5 > 0) {
                byte[] bArr5 = new byte[i5];
                m(this.f7343a, bArr5);
                cVar.b(new String(bArr5));
            }
            return bVar;
        } catch (IOException e2) {
            throw new g.a.a.c.a(e2);
        }
    }

    private g.a.a.e.d k() throws g.a.a.c.a {
        RandomAccessFile randomAccessFile = this.f7343a;
        if (randomAccessFile == null) {
            throw new g.a.a.c.a("random access file was null", 3);
        }
        try {
            byte[] bArr = new byte[4];
            long length = randomAccessFile.length() - 22;
            g.a.a.e.d dVar = new g.a.a.e.d();
            int i2 = 0;
            while (true) {
                long j = length - 1;
                this.f7343a.seek(length);
                i2++;
                if (d.f(this.f7343a, bArr) == 101010256 || i2 > 3000) {
                    break;
                    break;
                }
                length = j;
            }
            if (d.e(bArr, 0) != 101010256) {
                throw new g.a.a.c.a("zip headers not found. probably not a zip file");
            }
            byte[] bArr2 = new byte[4];
            byte[] bArr3 = new byte[2];
            dVar.p(101010256L);
            m(this.f7343a, bArr3);
            dVar.m(d.i(bArr3, 0));
            m(this.f7343a, bArr3);
            dVar.n(d.i(bArr3, 0));
            m(this.f7343a, bArr3);
            dVar.s(d.i(bArr3, 0));
            m(this.f7343a, bArr3);
            dVar.r(d.i(bArr3, 0));
            m(this.f7343a, bArr2);
            dVar.q(d.e(bArr2, 0));
            m(this.f7343a, bArr2);
            dVar.o(d.g(a(bArr2), 0));
            m(this.f7343a, bArr3);
            int i3 = d.i(bArr3, 0);
            dVar.l(i3);
            if (i3 > 0) {
                byte[] bArr4 = new byte[i3];
                m(this.f7343a, bArr4);
                dVar.j(new String(bArr4));
                dVar.k(bArr4);
            } else {
                dVar.j(null);
            }
            if (dVar.d() > 0) {
                this.f7344b.o(true);
            } else {
                this.f7344b.o(false);
            }
            return dVar;
        } catch (IOException e2) {
            throw new g.a.a.c.a("Probably not a zip file or a corrupted zip file", e2, 4);
        }
    }

    private ArrayList l(int i2) throws g.a.a.c.a {
        if (i2 <= 0) {
            return null;
        }
        try {
            byte[] bArr = new byte[i2];
            this.f7343a.read(bArr);
            ArrayList arrayList = new ArrayList();
            int i3 = 0;
            while (i3 < i2) {
                e eVar = new e();
                eVar.e(d.i(bArr, i3));
                int i4 = i3 + 2;
                int i5 = d.i(bArr, i4);
                if (i5 + 2 > i2) {
                    i5 = d.h(bArr, i4);
                    if (i5 + 2 > i2) {
                        break;
                    }
                }
                eVar.f(i5);
                int i6 = i4 + 2;
                if (i5 > 0) {
                    byte[] bArr2 = new byte[i5];
                    System.arraycopy(bArr, i6, bArr2, 0, i5);
                    eVar.d(bArr2);
                }
                i3 = i6 + i5;
                arrayList.add(eVar);
            }
            if (arrayList.size() > 0) {
                return arrayList;
            }
            return null;
        } catch (IOException e2) {
            throw new g.a.a.c.a(e2);
        }
    }

    private byte[] m(RandomAccessFile randomAccessFile, byte[] bArr) throws g.a.a.c.a {
        try {
            if (randomAccessFile.read(bArr, 0, bArr.length) != -1) {
                return bArr;
            }
            throw new g.a.a.c.a("unexpected end of file when reading short buff");
        } catch (IOException e2) {
            throw new g.a.a.c.a("IOException when reading short buff", e2);
        }
    }

    private i o() throws g.a.a.c.a {
        if (this.f7343a == null) {
            throw new g.a.a.c.a("invalid file handler when trying to read Zip64EndCentralDirLocator");
        }
        try {
            i iVar = new i();
            r();
            byte[] bArr = new byte[4];
            byte[] bArr2 = new byte[8];
            m(this.f7343a, bArr);
            long jE = d.e(bArr, 0);
            if (jE != 117853008) {
                this.f7344b.s(false);
                return null;
            }
            this.f7344b.s(true);
            iVar.f(jE);
            m(this.f7343a, bArr);
            iVar.d(d.e(bArr, 0));
            m(this.f7343a, bArr2);
            iVar.e(d.g(bArr2, 0));
            m(this.f7343a, bArr);
            iVar.g(d.e(bArr, 0));
            return iVar;
        } catch (Exception e2) {
            throw new g.a.a.c.a(e2);
        }
    }

    private j p() throws g.a.a.c.a {
        if (this.f7344b.f() == null) {
            throw new g.a.a.c.a("invalid zip64 end of central directory locator");
        }
        long jB = this.f7344b.f().b();
        if (jB < 0) {
            throw new g.a.a.c.a("invalid offset for start of end of central directory record");
        }
        try {
            this.f7343a.seek(jB);
            j jVar = new j();
            byte[] bArr = new byte[2];
            byte[] bArr2 = new byte[4];
            byte[] bArr3 = new byte[8];
            m(this.f7343a, bArr2);
            long jE = d.e(bArr2, 0);
            if (jE != 101075792) {
                throw new g.a.a.c.a("invalid signature for zip64 end of central directory record");
            }
            jVar.i(jE);
            m(this.f7343a, bArr3);
            jVar.k(d.g(bArr3, 0));
            m(this.f7343a, bArr);
            jVar.n(d.i(bArr, 0));
            m(this.f7343a, bArr);
            jVar.o(d.i(bArr, 0));
            m(this.f7343a, bArr2);
            jVar.f(d.e(bArr2, 0));
            m(this.f7343a, bArr2);
            jVar.g(d.e(bArr2, 0));
            m(this.f7343a, bArr3);
            jVar.m(d.g(bArr3, 0));
            m(this.f7343a, bArr3);
            jVar.l(d.g(bArr3, 0));
            m(this.f7343a, bArr3);
            jVar.j(d.g(bArr3, 0));
            m(this.f7343a, bArr3);
            jVar.h(d.g(bArr3, 0));
            long jC = jVar.c() - 44;
            if (jC > 0) {
                byte[] bArr4 = new byte[(int) jC];
                m(this.f7343a, bArr4);
                jVar.e(bArr4);
            }
            return jVar;
        } catch (IOException e2) {
            throw new g.a.a.c.a(e2);
        }
    }

    private k q(ArrayList arrayList, long j, long j2, long j3, int i2) {
        int i3;
        boolean z;
        for (int i4 = 0; i4 < arrayList.size(); i4++) {
            e eVar = (e) arrayList.get(i4);
            if (eVar != null && eVar.b() == 1) {
                k kVar = new k();
                byte[] bArrA = eVar.a();
                if (eVar.c() <= 0) {
                    return null;
                }
                byte[] bArr = new byte[8];
                byte[] bArr2 = new byte[4];
                boolean z2 = true;
                if ((j & 65535) != 65535 || eVar.c() <= 0) {
                    i3 = 0;
                    z = false;
                } else {
                    System.arraycopy(bArrA, 0, bArr, 0, 8);
                    kVar.h(d.g(bArr, 0));
                    i3 = 8;
                    z = true;
                }
                if ((j2 & 65535) == 65535 && i3 < eVar.c()) {
                    System.arraycopy(bArrA, i3, bArr, 0, 8);
                    kVar.e(d.g(bArr, 0));
                    i3 += 8;
                    z = true;
                }
                if ((j3 & 65535) == 65535 && i3 < eVar.c()) {
                    System.arraycopy(bArrA, i3, bArr, 0, 8);
                    kVar.g(d.g(bArr, 0));
                    i3 += 8;
                    z = true;
                }
                if ((i2 & 65535) != 65535 || i3 >= eVar.c()) {
                    z2 = z;
                } else {
                    System.arraycopy(bArrA, i3, bArr2, 0, 4);
                    kVar.f(d.e(bArr2, 0));
                }
                if (z2) {
                    return kVar;
                }
                return null;
            }
        }
        return null;
    }

    private void r() throws g.a.a.c.a {
        try {
            byte[] bArr = new byte[4];
            long length = this.f7343a.length() - 22;
            while (true) {
                long j = length - 1;
                this.f7343a.seek(length);
                if (d.f(this.f7343a, bArr) == 101010256) {
                    RandomAccessFile randomAccessFile = this.f7343a;
                    randomAccessFile.seek(((((randomAccessFile.getFilePointer() - 4) - 4) - 8) - 4) - 4);
                    return;
                }
                length = j;
            }
        } catch (IOException e2) {
            throw new g.a.a.c.a(e2);
        }
    }

    public l c(String str) {
        l lVar = new l();
        this.f7344b = lVar;
        lVar.m(str);
        this.f7344b.l(k());
        this.f7344b.q(o());
        if (this.f7344b.j()) {
            this.f7344b.r(p());
            if (this.f7344b.g() == null || this.f7344b.g().a() <= 0) {
                this.f7344b.o(false);
            } else {
                this.f7344b.o(true);
            }
        }
        this.f7344b.k(j());
        return this.f7344b;
    }

    public g n(f fVar) throws g.a.a.c.a {
        if (fVar == null || this.f7343a == null) {
            throw new g.a.a.c.a("invalid read parameters for local header");
        }
        long jP = fVar.p();
        if (fVar.v() != null && fVar.v().c() > 0) {
            jP = fVar.p();
        }
        if (jP < 0) {
            throw new g.a.a.c.a("invalid local header offset");
        }
        try {
            this.f7343a.seek(jP);
            g gVar = new g();
            byte[] bArr = new byte[2];
            byte[] bArr2 = new byte[4];
            m(this.f7343a, bArr2);
            int iE = d.e(bArr2, 0);
            if (iE != 67324752) {
                StringBuffer stringBuffer = new StringBuffer("invalid local header signature for file: ");
                stringBuffer.append(fVar.l());
                throw new g.a.a.c.a(stringBuffer.toString());
            }
            gVar.J(iE);
            m(this.f7343a, bArr);
            gVar.L(d.i(bArr, 0));
            m(this.f7343a, bArr);
            gVar.E((d.i(bArr, 0) & 2048) != 0);
            byte b2 = bArr[0];
            if ((b2 & 1) != 0) {
                gVar.y(true);
            }
            gVar.F(bArr);
            String binaryString = Integer.toBinaryString(b2);
            if (binaryString.length() >= 4) {
                gVar.x(binaryString.charAt(3) == '1');
            }
            m(this.f7343a, bArr);
            gVar.u(d.i(bArr, 0));
            m(this.f7343a, bArr2);
            gVar.G(d.e(bArr2, 0));
            m(this.f7343a, bArr2);
            gVar.v(d.e(bArr2, 0));
            gVar.w((byte[]) bArr2.clone());
            m(this.f7343a, bArr2);
            gVar.t(d.g(a(bArr2), 0));
            m(this.f7343a, bArr2);
            gVar.K(d.g(a(bArr2), 0));
            m(this.f7343a, bArr);
            int i2 = d.i(bArr, 0);
            gVar.D(i2);
            m(this.f7343a, bArr);
            int i3 = d.i(bArr, 0);
            gVar.B(i3);
            int i4 = 30;
            if (i2 > 0) {
                byte[] bArr3 = new byte[i2];
                m(this.f7343a, bArr3);
                String strG = g.a.a.h.e.g(bArr3, gVar.r());
                if (strG == null) {
                    throw new g.a.a.c.a("file name is null, cannot assign file name to local file header");
                }
                StringBuffer stringBuffer2 = new StringBuffer(":");
                stringBuffer2.append(System.getProperty("file.separator"));
                if (strG.indexOf(stringBuffer2.toString()) >= 0) {
                    StringBuffer stringBuffer3 = new StringBuffer(":");
                    stringBuffer3.append(System.getProperty("file.separator"));
                    strG = strG.substring(strG.indexOf(stringBuffer3.toString()) + 2);
                }
                gVar.C(strG);
                i4 = 30 + i2;
            } else {
                gVar.C(null);
            }
            g(gVar);
            gVar.H(jP + ((long) (i4 + i3)));
            gVar.I(fVar.q());
            i(gVar);
            e(gVar);
            if (gVar.q() && gVar.e() != 99) {
                if ((b2 & 64) == 64) {
                    gVar.z(1);
                } else {
                    gVar.z(0);
                }
            }
            if (gVar.d() <= 0) {
                gVar.v(fVar.e());
                gVar.w(fVar.f());
            }
            if (gVar.b() <= 0) {
                gVar.t(fVar.c());
            }
            if (gVar.o() <= 0) {
                gVar.K(fVar.s());
            }
            return gVar;
        } catch (IOException e2) {
            throw new g.a.a.c.a(e2);
        }
    }
}
