package org.acra.security;

import android.content.Context;
import e.t.d.i;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: compiled from: AssetKeyStoreFactory.kt */
/* JADX INFO: loaded from: classes.dex */
public final class a extends BaseKeyStoreFactory {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f7919b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(String str, String str2) {
        super(str);
        i.f(str, "certificateType");
        i.f(str2, "assetName");
        this.f7919b = str2;
    }

    @Override // org.acra.security.BaseKeyStoreFactory
    public InputStream a(Context context) {
        i.f(context, "context");
        try {
            return context.getAssets().open(this.f7919b);
        } catch (IOException e2) {
            org.acra.a.f7689d.e(org.acra.a.f7688c, "Could not open certificate in asset://" + this.f7919b, e2);
            return null;
        }
    }
}
