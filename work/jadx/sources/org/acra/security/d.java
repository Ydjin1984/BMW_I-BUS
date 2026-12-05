package org.acra.security;

import android.content.Context;
import e.t.d.i;
import e.t.d.j;
import e.y.o;
import java.io.IOException;
import java.security.KeyStore;
import org.acra.config.k;

/* JADX INFO: compiled from: KeyStoreHelper.kt */
/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final d f7921a = new d();

    /* JADX INFO: compiled from: KeyStoreHelper.kt */
    static final class a extends j implements e.t.c.a<c> {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final a f7922c = new a();

        a() {
            super(0);
        }

        @Override // e.t.c.a
        /* JADX INFO: renamed from: g, reason: merged with bridge method [inline-methods] */
        public final c a() {
            return new e();
        }
    }

    private d() {
    }

    public final KeyStore a(Context context, org.acra.config.f fVar) throws IOException {
        KeyStore keyStoreCreate;
        i.f(context, "context");
        i.f(fVar, "config");
        k kVar = (k) org.acra.config.b.b(fVar, k.class);
        KeyStore keyStoreCreate2 = ((c) org.acra.i.f.b(kVar.l(), a.f7922c)).create(context);
        if (keyStoreCreate2 != null) {
            return keyStoreCreate2;
        }
        Integer numM = kVar.m();
        String strD = kVar.d();
        String strF = kVar.f();
        if (numM != null) {
            return new g(strF, numM.intValue()).create(context);
        }
        if (strD == null) {
            return keyStoreCreate2;
        }
        if (o.j(strD, "asset://", false, 2, null)) {
            String strSubstring = strD.substring(8);
            i.e(strSubstring, "this as java.lang.String).substring(startIndex)");
            keyStoreCreate = new org.acra.security.a(strF, strSubstring).create(context);
        } else {
            keyStoreCreate = new b(strF, strD).create(context);
        }
        return keyStoreCreate;
    }
}
