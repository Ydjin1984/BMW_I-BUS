package g.a.a.g;

import g.a.a.e.f;
import g.a.a.e.h;
import g.a.a.h.e;
import java.io.File;

/* JADX INFO: compiled from: UnzipUtil.java */
/* JADX INFO: loaded from: classes.dex */
public class d {
    public static void a(f fVar, File file, h hVar) throws g.a.a.c.a {
        if (fVar == null) {
            throw new g.a.a.c.a("cannot set file properties: file header is null");
        }
        if (file == null) {
            throw new g.a.a.c.a("cannot set file properties: output file is null");
        }
        if (!e.b(file)) {
            throw new g.a.a.c.a("cannot set file properties: file doesnot exist");
        }
        if (hVar != null) {
            throw null;
        }
        c(fVar, file);
        if (hVar != null) {
            throw null;
        }
        b(fVar, file, true, true, true, true);
    }

    private static void b(f fVar, File file, boolean z, boolean z2, boolean z3, boolean z4) throws g.a.a.c.a {
        if (fVar == null) {
            throw new g.a.a.c.a("invalid file header. cannot set file attributes");
        }
        byte[] bArrI = fVar.i();
        if (bArrI == null) {
            return;
        }
        byte b2 = bArrI[0];
        if (b2 == 1) {
            if (z) {
                e.z(file);
                return;
            }
            return;
        }
        if (b2 != 2) {
            if (b2 == 3) {
                if (z) {
                    e.z(file);
                }
                if (z2) {
                    e.y(file);
                    return;
                }
                return;
            }
            if (b2 != 18) {
                if (b2 == 38) {
                    if (z) {
                        e.z(file);
                    }
                    if (z2) {
                        e.y(file);
                    }
                    if (z4) {
                        e.A(file);
                        return;
                    }
                    return;
                }
                if (b2 != 48) {
                    if (b2 != 50) {
                        switch (b2) {
                            case 32:
                                break;
                            case 33:
                                if (z3) {
                                    e.x(file);
                                }
                                if (z) {
                                    e.z(file);
                                    return;
                                }
                                return;
                            case 34:
                                break;
                            case 35:
                                if (z3) {
                                    e.x(file);
                                }
                                if (z) {
                                    e.z(file);
                                }
                                if (z2) {
                                    e.y(file);
                                    return;
                                }
                                return;
                            default:
                                return;
                        }
                    }
                    if (z3) {
                        e.x(file);
                    }
                    if (z2) {
                        e.y(file);
                        return;
                    }
                    return;
                }
                if (z3) {
                    e.x(file);
                    return;
                }
                return;
            }
        }
        if (z2) {
            e.y(file);
        }
    }

    private static void c(f fVar, File file) {
        if (fVar.o() > 0 && file.exists()) {
            file.setLastModified(e.i(fVar.o()));
        }
    }
}
