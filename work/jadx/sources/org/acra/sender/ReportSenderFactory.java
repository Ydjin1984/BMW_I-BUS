package org.acra.sender;

import android.content.Context;

/* JADX INFO: compiled from: ReportSenderFactory.kt */
/* JADX INFO: loaded from: classes.dex */
public interface ReportSenderFactory extends org.acra.plugins.b {
    g create(Context context, org.acra.config.f fVar);

    @Override // org.acra.plugins.b
    /* bridge */ /* synthetic */ boolean enabled(org.acra.config.f fVar);
}
