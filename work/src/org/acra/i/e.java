package org.acra.i;

import android.content.Context;
import java.io.File;
import java.io.IOException;
import java.util.UUID;

/* JADX INFO: compiled from: Installation.kt */
/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final e f7891a = new e();

    private e() {
    }

    public static final synchronized String a(Context context) {
        String strB;
        try {
            e.t.d.i.f(context, "context");
            File file = new File(context.getFilesDir(), "ACRA-INSTALLATION");
            try {
                try {
                    if (!file.exists()) {
                        String string = UUID.randomUUID().toString();
                        e.t.d.i.e(string, "randomUUID().toString()");
                        e.s.e.e(file, string, null, 2, null);
                    }
                    strB = e.s.e.b(file, null, 1, null);
                } catch (RuntimeException e2) {
                    org.acra.a.f7689d.a(org.acra.a.f7688c, "Couldn't retrieve InstallationId for " + context.getPackageName(), e2);
                    strB = "Couldn't retrieve InstallationId";
                }
            } catch (IOException e3) {
                org.acra.a.f7689d.a(org.acra.a.f7688c, "Couldn't retrieve InstallationId for " + context.getPackageName(), e3);
                strB = "Couldn't retrieve InstallationId";
            }
        } catch (Throwable th) {
            throw th;
        }
        return strB;
    }
}
