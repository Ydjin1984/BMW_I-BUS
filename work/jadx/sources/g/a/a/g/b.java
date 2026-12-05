package g.a.a.g;

import g.a.a.e.f;
import g.a.a.e.h;
import g.a.a.e.l;
import g.a.a.h.e;
import java.io.File;

/* JADX INFO: compiled from: Unzip.java */
/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private l f7508a;

    public b(l lVar) throws g.a.a.c.a {
        if (lVar == null) {
            throw new g.a.a.c.a("ZipModel is null");
        }
        this.f7508a = lVar;
    }

    private void b(f fVar, String str, String str2) throws g.a.a.c.a {
        if (fVar == null || !e.v(str)) {
            throw new g.a.a.c.a("Cannot check output directory structure...one of the parameters was null");
        }
        String strL = fVar.l();
        if (!e.v(str2)) {
            str2 = strL;
        }
        if (e.v(str2)) {
            StringBuffer stringBuffer = new StringBuffer(String.valueOf(str));
            stringBuffer.append(str2);
            try {
                File file = new File(new File(stringBuffer.toString()).getParent());
                if (file.exists()) {
                    return;
                }
                file.mkdirs();
            } catch (Exception e2) {
                throw new g.a.a.c.a(e2);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d(f fVar, String str, h hVar, String str2, g.a.a.f.a aVar) throws g.a.a.c.a {
        if (fVar == null) {
            throw new g.a.a.c.a("fileHeader is null");
        }
        try {
            aVar.g(fVar.l());
            String str3 = g.a.a.h.c.f7516b;
            if (!str.endsWith(str3)) {
                StringBuffer stringBuffer = new StringBuffer(str);
                stringBuffer.append(str3);
                str = stringBuffer.toString();
            }
            if (!fVar.w()) {
                b(fVar, str, str2);
                try {
                    new c(this.f7508a, fVar).t(aVar, str, str2, hVar);
                    return;
                } catch (Exception e2) {
                    aVar.a(e2);
                    throw new g.a.a.c.a(e2);
                }
            }
            try {
                String strL = fVar.l();
                if (e.v(strL)) {
                    StringBuffer stringBuffer2 = new StringBuffer(String.valueOf(str));
                    stringBuffer2.append(strL);
                    File file = new File(stringBuffer2.toString());
                    if (file.exists()) {
                        return;
                    }
                    file.mkdirs();
                }
            } catch (Exception e3) {
                aVar.a(e3);
                throw new g.a.a.c.a(e3);
            }
        } catch (g.a.a.c.a e4) {
            aVar.a(e4);
            throw e4;
        } catch (Exception e5) {
            aVar.a(e5);
            throw new g.a.a.c.a(e5);
        }
    }

    public void c(f fVar, String str, h hVar, String str2, g.a.a.f.a aVar, boolean z) {
        if (fVar == null) {
            throw new g.a.a.c.a("fileHeader is null");
        }
        aVar.f(1);
        aVar.k(fVar.c());
        aVar.j(1);
        aVar.h(0);
        aVar.g(fVar.l());
        if (z) {
            new a(this, "Zip4j", fVar, str, hVar, str2, aVar).start();
        } else {
            d(fVar, str, hVar, str2, aVar);
            aVar.b();
        }
    }
}
