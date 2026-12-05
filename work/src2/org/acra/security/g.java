package org.acra.security;

import android.content.Context;
import e.t.d.i;
import java.io.InputStream;

/* JADX INFO: compiled from: ResourceKeyStoreFactory.kt */
/* JADX INFO: loaded from: classes.dex */
public final class g extends BaseKeyStoreFactory {
    private final int f7925b;
    public g(String str, int i2) {
        super(str);
        i.f(str, "certificateType");
        this.f7925b = i2;
    }

    @Override // org.acra.security.BaseKeyStoreFactory
    public InputStream a(Context context) {
        i.f(context, "context");
        InputStream inputStreamOpenRawResource = context.getResources().openRawResource(this.f7925b);
        i.e(inputStreamOpenRawResource, "context.resources.openRawResource(rawRes)");
        return inputStreamOpenRawResource;
    }
}
