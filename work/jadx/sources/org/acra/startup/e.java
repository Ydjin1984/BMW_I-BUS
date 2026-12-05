package org.acra.startup;

import android.content.Context;
import android.os.Handler;
import e.p.r;
import e.t.d.i;
import java.io.File;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Iterator;
import java.util.List;
import org.acra.config.f;

/* JADX INFO: compiled from: StartupProcessorExecutor.kt */
/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f7965a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final f f7966b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final org.acra.scheduler.b f7967c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final org.acra.file.d f7968d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final org.acra.file.b f7969e;

    public e(Context context, f fVar, org.acra.scheduler.b bVar) {
        i.f(context, "context");
        i.f(fVar, "config");
        i.f(bVar, "schedulerStarter");
        this.f7965a = context;
        this.f7966b = fVar;
        this.f7967c = bVar;
        this.f7968d = new org.acra.file.d(context);
        this.f7969e = new org.acra.file.b();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void d(final e eVar, final Calendar calendar, final boolean z) {
        i.f(eVar, "this$0");
        new Thread(new Runnable() { // from class: org.acra.startup.b
            @Override // java.lang.Runnable
            public final void run() {
                e.e(this.f7958b, calendar, z);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void e(e eVar, Calendar calendar, boolean z) {
        i.f(eVar, "this$0");
        File[] fileArrD = eVar.f7968d.d();
        ArrayList arrayList = new ArrayList(fileArrD.length);
        for (File file : fileArrD) {
            arrayList.add(new c(file, false));
        }
        File[] fileArrB = eVar.f7968d.b();
        ArrayList arrayList2 = new ArrayList(fileArrB.length);
        for (File file2 : fileArrB) {
            arrayList2.add(new c(file2, true));
        }
        List<c> listR = r.r(arrayList, arrayList2);
        Iterator it = eVar.f7966b.v().e(eVar.f7966b, StartupProcessor.class).iterator();
        while (it.hasNext()) {
            ((StartupProcessor) it.next()).processReports(eVar.f7965a, eVar.f7966b, listR);
        }
        boolean z2 = false;
        for (c cVar : listR) {
            org.acra.file.b bVar = eVar.f7969e;
            String name = cVar.d().getName();
            i.e(name, "report.file.name");
            if (bVar.a(name).before(calendar)) {
                if (cVar.c()) {
                    if (!cVar.d().delete()) {
                        org.acra.a.f7689d.f(org.acra.a.f7688c, "Could not delete report " + cVar.d());
                    }
                } else if (cVar.b()) {
                    z2 = true;
                } else if (cVar.a() && z && new org.acra.interaction.c(eVar.f7965a, eVar.f7966b).c(cVar.d())) {
                    eVar.f7967c.a(cVar.d(), false);
                }
            }
        }
        if (z2 && z) {
            eVar.f7967c.a(null, false);
        }
    }

    public final void c(final boolean z) {
        final Calendar calendar = Calendar.getInstance();
        new Handler(this.f7965a.getMainLooper()).post(new Runnable() { // from class: org.acra.startup.a
            @Override // java.lang.Runnable
            public final void run() {
                e.d(this.f7955b, calendar, z);
            }
        });
    }
}
