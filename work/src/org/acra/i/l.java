package org.acra.i;

import android.content.Context;
import android.widget.Toast;

/* JADX INFO: compiled from: ToastSender.kt */
/* JADX INFO: loaded from: classes.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final l f7904a = new l();

    private l() {
    }

    public static final void a(Context context, String str, int i2) {
        e.t.d.i.f(context, "context");
        try {
            Toast.makeText(context, str, i2).show();
        } catch (RuntimeException e2) {
            org.acra.a.f7689d.a(org.acra.a.f7688c, "Could not send crash Toast", e2);
        }
    }
}
