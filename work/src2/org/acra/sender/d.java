package org.acra.sender;

import android.content.Context;
import android.os.Bundle;

/* JADX INFO: compiled from: NullSender.kt */
/* JADX INFO: loaded from: classes.dex */
public class d implements g {
    @Override // org.acra.sender.g
    public void a(Context context, org.acra.data.b bVar) {
        e.t.d.i.f(context, "context");
        e.t.d.i.f(bVar, "errorContent");
        org.acra.a.f7689d.f(org.acra.a.f7688c, context.getPackageName() + " reports will NOT be sent - no valid ReportSender was found!");
    }

    @Override // org.acra.sender.g
    public /* synthetic */ boolean b() {
        return f.a(this);
    }

    @Override // org.acra.sender.g
    public /* synthetic */ void c(Context context, org.acra.data.b bVar, Bundle bundle) {
        f.b(this, context, bVar, bundle);
    }
}
