package org.acra.collector;

import android.content.Context;
import org.acra.config.f;

/* JADX INFO: compiled from: ApplicationStartupCollector.kt */
/* JADX INFO: loaded from: classes.dex */
public interface ApplicationStartupCollector extends Collector {
    void collectApplicationStartUp(Context context, f fVar);

    @Override // org.acra.collector.Collector, org.acra.plugins.b
    /* bridge */ /* synthetic */ boolean enabled(f fVar);
}
