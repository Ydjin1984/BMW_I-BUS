package org.acra.f;

import android.util.Log;
import e.t.d.i;

/* JADX INFO: compiled from: AndroidLogDelegate.kt */
/* JADX INFO: loaded from: classes.dex */
public final class b implements a {
    @Override // org.acra.f.a
    public int a(String str, String str2, Throwable th) {
        i.f(str, "tag");
        i.f(str2, "msg");
        i.f(th, "tr");
        return Log.w(str, str2, th);
    }

    @Override // org.acra.f.a
    public int b(String str, String str2) {
        i.f(str, "tag");
        i.f(str2, "msg");
        return Log.i(str, str2);
    }

    @Override // org.acra.f.a
    public int c(String str, String str2) {
        i.f(str, "tag");
        i.f(str2, "msg");
        return Log.e(str, str2);
    }

    @Override // org.acra.f.a
    public int d(String str, Throwable th) {
        i.f(str, "tag");
        i.f(th, "tr");
        return Log.w(str, th);
    }

    @Override // org.acra.f.a
    public int e(String str, String str2, Throwable th) {
        i.f(str, "tag");
        i.f(str2, "msg");
        i.f(th, "tr");
        return Log.e(str, str2, th);
    }

    @Override // org.acra.f.a
    public int f(String str, String str2) {
        i.f(str, "tag");
        i.f(str2, "msg");
        return Log.w(str, str2);
    }

    @Override // org.acra.f.a
    public int g(String str, String str2) {
        i.f(str, "tag");
        i.f(str2, "msg");
        return Log.d(str, str2);
    }
}
