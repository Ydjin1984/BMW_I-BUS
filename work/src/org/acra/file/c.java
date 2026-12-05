package org.acra.file;

import e.s.e;
import e.t.d.i;
import java.io.File;

/* JADX INFO: compiled from: CrashReportPersister.kt */
/* JADX INFO: loaded from: classes.dex */
public final class c {
    public final org.acra.data.b a(File file) {
        i.f(file, "file");
        return new org.acra.data.b(e.b(file, null, 1, null));
    }

    public final void b(org.acra.data.b bVar, File file) {
        i.f(bVar, "crashData");
        i.f(file, "file");
        e.e(file, bVar.n(), null, 2, null);
    }
}
