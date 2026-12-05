package g.a.a.a;

import g.a.a.e.f;
import g.a.a.e.h;
import g.a.a.e.l;
import g.a.a.e.m;
import g.a.a.h.e;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: ZipFile.java */
/* JADX INFO: loaded from: classes.dex */
public class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private String f7346a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f7347b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private l f7348c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private g.a.a.f.a f7349d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f7350e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f7351f;

    public c(String str) {
        this(new File(str));
    }

    private void b() throws Throwable {
        if (this.f7348c == null) {
            if (e.c(this.f7346a)) {
                i();
            } else {
                c();
            }
        }
    }

    private void c() {
        l lVar = new l();
        this.f7348c = lVar;
        lVar.t(this.f7346a);
        this.f7348c.m(this.f7351f);
    }

    /* JADX WARN: Code duplicated, block: B:40:0x0054 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    private void i() throws Throwable {
        RandomAccessFile randomAccessFile;
        Throwable th;
        FileNotFoundException e2;
        if (!e.c(this.f7346a)) {
            throw new g.a.a.c.a("zip file does not exist");
        }
        if (!e.d(this.f7346a)) {
            throw new g.a.a.c.a("no read access for the input zip file");
        }
        if (this.f7347b != 2) {
            throw new g.a.a.c.a("Invalid mode");
        }
        try {
            randomAccessFile = new RandomAccessFile(new File(this.f7346a), "r");
            try {
                try {
                    if (this.f7348c == null) {
                        l lVarC = new a(randomAccessFile).c(this.f7351f);
                        this.f7348c = lVarC;
                        if (lVarC != null) {
                            lVarC.t(this.f7346a);
                        }
                    }
                    try {
                        randomAccessFile.close();
                    } catch (IOException unused) {
                    }
                } catch (FileNotFoundException e3) {
                    e2 = e3;
                    throw new g.a.a.c.a(e2);
                }
            } catch (Throwable th2) {
                th = th2;
                if (randomAccessFile != null) {
                    try {
                        randomAccessFile.close();
                    } catch (IOException unused2) {
                    }
                }
                throw th;
            }
        } catch (FileNotFoundException e4) {
            randomAccessFile = null;
            e2 = e4;
        } catch (Throwable th3) {
            randomAccessFile = null;
            th = th3;
            if (randomAccessFile != null) {
                randomAccessFile.close();
            }
            throw th;
        }
    }

    public void a(ArrayList arrayList, m mVar) throws Throwable {
        b();
        if (this.f7348c == null) {
            throw new g.a.a.c.a("internal error: zip model is null");
        }
        if (arrayList == null) {
            throw new g.a.a.c.a("input file ArrayList is null, cannot add files");
        }
        if (!e.a(arrayList, 1)) {
            throw new g.a.a.c.a("One or more elements in the input ArrayList is not of type File");
        }
        if (mVar == null) {
            throw new g.a.a.c.a("input parameters are null, cannot add files to zip");
        }
        if (this.f7349d.c() == 1) {
            throw new g.a.a.c.a("invalid operation - Zip4j is in busy state");
        }
        if (e.c(this.f7346a) && this.f7348c.i()) {
            throw new g.a.a.c.a("Zip file already exists. Zip file format does not allow updating split/spanned files");
        }
        new g.a.a.i.b(this.f7348c).b(arrayList, mVar, this.f7349d, this.f7350e);
    }

    public void d(f fVar, String str) throws Throwable {
        e(fVar, str, null);
    }

    public void e(f fVar, String str, h hVar) throws Throwable {
        f(fVar, str, hVar, null);
    }

    public void f(f fVar, String str, h hVar, String str2) throws Throwable {
        if (fVar == null) {
            throw new g.a.a.c.a("input file header is null, cannot extract file");
        }
        if (!e.v(str)) {
            throw new g.a.a.c.a("destination path is empty or null, cannot extract file");
        }
        i();
        if (this.f7349d.c() == 1) {
            throw new g.a.a.c.a("invalid operation - Zip4j is in busy state");
        }
        fVar.a(this.f7348c, str, hVar, str2, this.f7349d, this.f7350e);
    }

    public File g() {
        return new File(this.f7346a);
    }

    public List h() throws Throwable {
        i();
        l lVar = this.f7348c;
        if (lVar == null || lVar.a() == null) {
            return null;
        }
        return this.f7348c.a().a();
    }

    public void j(String str) throws Throwable {
        if (!e.v(str)) {
            throw null;
        }
        k(str.toCharArray());
    }

    public void k(char[] cArr) throws Throwable {
        if (this.f7348c == null) {
            i();
            if (this.f7348c == null) {
                throw new g.a.a.c.a("Zip Model is null");
            }
        }
        if (this.f7348c.a() == null || this.f7348c.a().a() == null) {
            throw new g.a.a.c.a("invalid zip file");
        }
        for (int i2 = 0; i2 < this.f7348c.a().a().size(); i2++) {
            if (this.f7348c.a().a().get(i2) != null && ((f) this.f7348c.a().a().get(i2)).x()) {
                ((f) this.f7348c.a().a().get(i2)).U(cArr);
            }
        }
    }

    public c(File file) throws g.a.a.c.a {
        if (file == null) {
            throw new g.a.a.c.a("Input zip file parameter is not null", 1);
        }
        this.f7346a = file.getPath();
        this.f7347b = 2;
        this.f7349d = new g.a.a.f.a();
        this.f7350e = false;
    }
}
