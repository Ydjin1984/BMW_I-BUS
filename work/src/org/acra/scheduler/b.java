package org.acra.scheduler;

import android.content.Context;
import e.t.d.i;
import java.io.File;
import java.util.List;
import org.acra.config.f;

/* JADX INFO: compiled from: SchedulerStarter.kt */
/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final org.acra.file.d f7915a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final c f7916b;

    public b(Context context, f fVar) {
        i.f(context, "context");
        i.f(fVar, "config");
        this.f7915a = new org.acra.file.d(context);
        List listE = fVar.v().e(fVar, SenderSchedulerFactory.class);
        if (listE.isEmpty()) {
            this.f7916b = new a(context, fVar);
            return;
        }
        c cVarCreate = ((SenderSchedulerFactory) listE.get(0)).create(context, fVar);
        this.f7916b = cVarCreate;
        if (listE.size() > 1) {
            org.acra.a.f7689d.f(org.acra.a.f7688c, "More than one SenderScheduler found. Will use only " + cVarCreate.getClass().getSimpleName());
        }
    }

    public final void a(File file, boolean z) {
        if (file != null) {
            if (org.acra.a.f7687b) {
                org.acra.a.f7689d.g(org.acra.a.f7688c, "Mark " + file.getName() + " as approved.");
            }
            File file2 = new File(this.f7915a.a(), file.getName());
            if (!file.renameTo(file2)) {
                org.acra.a.f7689d.f(org.acra.a.f7688c, "Could not rename approved report from " + file + " to " + file2);
            }
        }
        if (org.acra.a.f7687b) {
            org.acra.a.f7689d.g(org.acra.a.f7688c, "Schedule report sending");
        }
        this.f7916b.a(z);
    }
}
