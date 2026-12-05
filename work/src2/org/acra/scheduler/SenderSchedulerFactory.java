package org.acra.scheduler;

import android.content.Context;
import org.acra.config.f;

/* JADX INFO: compiled from: SenderSchedulerFactory.kt */
/* JADX INFO: loaded from: classes.dex */
public interface SenderSchedulerFactory extends org.acra.plugins.b {
    c create(Context context, f fVar);

    @Override // org.acra.plugins.b
    /* bridge */ /* synthetic */ boolean enabled(f fVar);
}
