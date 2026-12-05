package org.acra.i;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;

/* JADX INFO: compiled from: PackageManagerWrapper.kt */
/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f7893a;

    public g(Context context) {
        e.t.d.i.f(context, "context");
        this.f7893a = context;
    }

    public final PackageInfo a() {
        PackageManager packageManager = this.f7893a.getPackageManager();
        if (packageManager == null) {
            return null;
        }
        try {
            return packageManager.getPackageInfo(this.f7893a.getPackageName(), 0);
        } catch (PackageManager.NameNotFoundException unused) {
            org.acra.a.f7689d.f(org.acra.a.f7688c, "Failed to find PackageInfo for current App : " + this.f7893a.getPackageName());
            return null;
        } catch (Exception unused2) {
            return null;
        }
    }

    public final boolean b(String str) {
        e.t.d.i.f(str, "permission");
        PackageManager packageManager = this.f7893a.getPackageManager();
        if (packageManager == null) {
            return false;
        }
        try {
            return packageManager.checkPermission(str, this.f7893a.getPackageName()) == 0;
        } catch (Exception unused) {
            return false;
        }
    }
}
