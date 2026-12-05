package org.acra.i;

import android.app.Activity;
import android.app.ActivityManager;
import android.content.Context;
import android.content.Intent;
import android.os.Process;
import java.util.List;
import org.acra.sender.JobSenderService;
import org.acra.sender.LegacySenderService;

/* JADX INFO: compiled from: ProcessFinisher.kt */
/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f7894a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final org.acra.config.f f7895b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final org.acra.c.b f7896c;

    public h(Context context, org.acra.config.f fVar, org.acra.c.b bVar) {
        e.t.d.i.f(context, "context");
        e.t.d.i.f(fVar, "config");
        e.t.d.i.f(bVar, "lastActivityManager");
        this.f7894a = context;
        this.f7895b = fVar;
        this.f7896c = bVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void c(Activity activity) {
        e.t.d.i.f(activity, "$activity");
        activity.finish();
        if (org.acra.a.f7687b) {
            org.acra.a.f7689d.g(org.acra.a.f7688c, "Finished " + activity.getClass());
        }
    }

    private final void d() {
        Process.killProcess(Process.myPid());
        System.exit(10);
        throw new RuntimeException("System.exit returned normally, while it was supposed to halt JVM.");
    }

    private final void f() {
        if (this.f7895b.D()) {
            try {
                List<ActivityManager.RunningServiceInfo> runningServices = k.a(this.f7894a).getRunningServices(Integer.MAX_VALUE);
                int iMyPid = Process.myPid();
                for (ActivityManager.RunningServiceInfo runningServiceInfo : runningServices) {
                    if (runningServiceInfo.pid == iMyPid && !e.t.d.i.a(LegacySenderService.class.getName(), runningServiceInfo.service.getClassName()) && !e.t.d.i.a(JobSenderService.class.getName(), runningServiceInfo.service.getClassName())) {
                        try {
                            Intent intent = new Intent();
                            intent.setComponent(runningServiceInfo.service);
                            this.f7894a.stopService(intent);
                        } catch (SecurityException unused) {
                            if (org.acra.a.f7687b) {
                                org.acra.a.f7689d.g(org.acra.a.f7688c, "Unable to stop Service " + runningServiceInfo.service.getClassName() + ". Permission denied");
                            }
                        }
                    }
                }
            } catch (k.a e2) {
                org.acra.a.f7689d.e(org.acra.a.f7688c, "Unable to stop services", e2);
            }
        }
    }

    public final void a() {
        f();
        d();
    }

    public final void b(Thread thread) {
        if (org.acra.a.f7687b) {
            org.acra.a.f7689d.g(org.acra.a.f7688c, "Finishing activities prior to killing the Process");
        }
        boolean z = false;
        for (final Activity activity : this.f7896c.e()) {
            Runnable runnable = new Runnable() { // from class: org.acra.i.a
                @Override // java.lang.Runnable
                public final void run() {
                    h.c(activity);
                }
            };
            if (thread == activity.getMainLooper().getThread()) {
                runnable.run();
            } else {
                z = true;
                activity.runOnUiThread(runnable);
            }
        }
        if (z) {
            this.f7896c.f(100);
        }
        this.f7896c.d();
    }
}
