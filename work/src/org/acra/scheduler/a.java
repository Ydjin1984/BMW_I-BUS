package org.acra.scheduler;

import android.app.job.JobInfo;
import android.app.job.JobScheduler;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import e.t.d.i;
import org.acra.config.f;
import org.acra.sender.JobSenderService;
import org.acra.sender.LegacySenderService;
import org.acra.sender.j;

/* JADX INFO: compiled from: DefaultSenderScheduler.kt */
/* JADX INFO: loaded from: classes.dex */
public class a implements c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f7913a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final f f7914b;

    public a(Context context, f fVar) {
        i.f(context, "context");
        i.f(fVar, "config");
        this.f7913a = context;
        this.f7914b = fVar;
    }

    @Override // org.acra.scheduler.c
    public void a(boolean z) {
        Bundle bundle = new Bundle();
        bundle.putString("acraConfig", org.acra.i.d.f7890a.c(this.f7914b));
        bundle.putBoolean("onlySendSilentReports", z);
        b(bundle);
        j jVar = new j(this.f7913a, this.f7914b);
        if (!jVar.a(false).isEmpty()) {
            if (Build.VERSION.SDK_INT >= 22) {
                Object systemService = this.f7913a.getSystemService("jobscheduler");
                i.d(systemService, "null cannot be cast to non-null type android.app.job.JobScheduler");
                JobInfo.Builder extras = new JobInfo.Builder(0, new ComponentName(this.f7913a, (Class<?>) JobSenderService.class)).setExtras(org.acra.i.c.c(bundle));
                i.e(extras, "builder");
                c(extras);
                ((JobScheduler) systemService).schedule(extras.build());
            } else {
                Intent intent = new Intent();
                intent.putExtras(bundle);
                intent.setComponent(new ComponentName(this.f7913a, (Class<?>) LegacySenderService.class));
                this.f7913a.startService(intent);
            }
        }
        if (!jVar.a(true).isEmpty()) {
            jVar.c(true, bundle);
        }
    }

    protected final void b(Bundle bundle) {
        i.f(bundle, "extras");
    }

    protected void c(JobInfo.Builder builder) {
        i.f(builder, "job");
        builder.setOverrideDeadline(0L);
    }
}
