package org.acra.startup;

import android.content.Context;
import java.util.List;
import org.acra.config.f;

/* JADX INFO: compiled from: StartupProcessor.kt */
/* JADX INFO: loaded from: classes.dex */
public interface StartupProcessor extends org.acra.plugins.b {
    @Override // org.acra.plugins.b
    /* bridge */ /* synthetic */ boolean enabled(f fVar);

    void processReports(Context context, f fVar, List<c> list);
}
