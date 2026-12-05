package org.acra.config;

import android.content.Context;

/* JADX INFO: compiled from: ReportingAdministrator.kt */
/* JADX INFO: loaded from: classes.dex */
public interface ReportingAdministrator extends org.acra.plugins.b {
    @Override // org.acra.plugins.b
    /* bridge */ /* synthetic */ boolean enabled(f fVar);

    void notifyReportDropped(Context context, f fVar);

    boolean shouldFinishActivity(Context context, f fVar, org.acra.c.b bVar);

    boolean shouldKillApplication(Context context, f fVar, org.acra.c.c cVar, org.acra.data.b bVar);

    boolean shouldSendReport(Context context, f fVar, org.acra.data.b bVar);

    boolean shouldStartCollecting(Context context, f fVar, org.acra.c.c cVar);
}
