package org.acra.security;

import android.content.Context;
import e.t.d.i;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.InputStream;

/* JADX INFO: compiled from: FileKeyStoreFactory.kt */
/* JADX INFO: loaded from: classes.dex */
public final class b extends BaseKeyStoreFactory {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f7920b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(String str, String str2) {
        super(str);
        i.f(str2, "filePath");
        i.c(str);
        this.f7920b = str2;
    }

    @Override // org.acra.security.BaseKeyStoreFactory
    public InputStream a(Context context) {
        i.f(context, "context");
        try {
            return new FileInputStream(this.f7920b);
        } catch (FileNotFoundException e2) {
            org.acra.a.f7689d.e(org.acra.a.f7688c, "Could not find File " + this.f7920b, e2);
            return null;
        }
    }
}
