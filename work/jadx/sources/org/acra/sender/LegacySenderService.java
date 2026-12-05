package org.acra.sender;

import android.app.Service;
import android.content.Intent;
import android.os.Bundle;
import android.os.IBinder;

/* JADX INFO: compiled from: LegacySenderService.kt */
/* JADX INFO: loaded from: classes.dex */
public final class LegacySenderService extends Service {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f7935b = new a(null);

    /* JADX INFO: compiled from: LegacySenderService.kt */
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(e.t.d.g gVar) {
            this();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void b(LegacySenderService legacySenderService, org.acra.config.f fVar, Intent intent) {
        e.t.d.i.f(legacySenderService, "this$0");
        e.t.d.i.f(intent, "$intent");
        j jVar = new j(legacySenderService, fVar);
        Bundle extras = intent.getExtras();
        if (extras == null) {
            extras = new Bundle();
        }
        jVar.c(false, extras);
        legacySenderService.stopSelf();
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        e.t.d.i.f(intent, "intent");
        return null;
    }

    @Override // android.app.Service
    public int onStartCommand(final Intent intent, int i2, int i3) {
        e.t.d.i.f(intent, "intent");
        if (!intent.hasExtra("acraConfig")) {
            if (!org.acra.a.f7687b) {
                return 3;
            }
            org.acra.a.f7689d.g(org.acra.a.f7688c, "SenderService was started but no valid intent was delivered, will now quit");
            return 3;
        }
        final org.acra.config.f fVar = (org.acra.config.f) org.acra.i.d.f7890a.b(org.acra.config.f.class, intent.getStringExtra("acraConfig"));
        if (fVar == null) {
            return 3;
        }
        new Thread(new Runnable() { // from class: org.acra.sender.b
            @Override // java.lang.Runnable
            public final void run() {
                LegacySenderService.b(this.f7940b, fVar, intent);
            }
        }).start();
        return 3;
    }
}
