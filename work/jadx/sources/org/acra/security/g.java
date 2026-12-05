package org.acra.security;

import android.content.Context;
import e.t.d.i;
import java.io.InputStream;

/* JADX INFO: compiled from: ResourceKeyStoreFactory.kt */
/* JADX INFO: loaded from: classes.dex */
public final class g extends BaseKeyStoreFactory {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final int f7925b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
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
