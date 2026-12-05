package org.acra.sender;

import android.app.job.JobParameters;
import android.app.job.JobService;
import android.os.Bundle;
import android.os.PersistableBundle;

/* JADX INFO: compiled from: JobSenderService.kt */
/* JADX INFO: loaded from: classes.dex */
public final class JobSenderService extends JobService {
    /* JADX INFO: Access modifiers changed from: private */
    public static final void b(JobSenderService jobSenderService, org.acra.config.f fVar, PersistableBundle persistableBundle, JobParameters jobParameters) {
        e.t.d.i.f(jobSenderService, "this$0");
        e.t.d.i.f(persistableBundle, "$extras");
        e.t.d.i.f(jobParameters, "$params");
        new j(jobSenderService, fVar).c(false, new Bundle(persistableBundle));
        jobSenderService.jobFinished(jobParameters, false);
    }

    @Override // android.app.job.JobService
    public boolean onStartJob(final JobParameters jobParameters) {
        e.t.d.i.f(jobParameters, "params");
        final PersistableBundle extras = jobParameters.getExtras();
        e.t.d.i.e(extras, "params.extras");
        final org.acra.config.f fVar = (org.acra.config.f) org.acra.i.d.f7890a.b(org.acra.config.f.class, extras.getString("acraConfig"));
        if (fVar == null) {
            return true;
        }
        new Thread(new Runnable() { // from class: org.acra.sender.a
            @Override // java.lang.Runnable
            public final void run() {
                JobSenderService.b(this.f7936b, fVar, extras, jobParameters);
            }
        }).start();
        return true;
    }

    @Override // android.app.job.JobService
    public boolean onStopJob(JobParameters jobParameters) {
        e.t.d.i.f(jobParameters, "params");
        return true;
    }
}
