package org.acra.collector;

import android.content.Context;
import org.acra.config.f;

/* JADX INFO: compiled from: Collector.kt */
/* JADX INFO: loaded from: classes.dex */
public interface Collector extends org.acra.plugins.b {

    /* JADX INFO: compiled from: Collector.kt */
    public enum Order {
        FIRST,
        EARLY,
        NORMAL,
        LATE,
        LAST
    }

    void collect(Context context, f fVar, org.acra.c.c cVar, org.acra.data.b bVar);

    @Override // org.acra.plugins.b
    /* bridge */ /* synthetic */ boolean enabled(f fVar);

    Order getOrder();
}
