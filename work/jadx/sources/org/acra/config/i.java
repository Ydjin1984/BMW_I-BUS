package org.acra.config;

import android.R;
import android.app.Activity;
import org.acra.dialog.CrashReportDialog;

/* JADX INFO: compiled from: DialogConfiguration.kt */
/* JADX INFO: loaded from: classes.dex */
public final class i implements c {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final boolean f7776b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Class<? extends Activity> f7777c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final String f7778d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final String f7779e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final String f7780f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final String f7781g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final int f7782h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final String f7783i;
    private final String j;
    private final Integer k;

    public i() {
        this(false, null, null, null, null, null, 0, null, null, null, 1023, null);
    }

    public i(boolean z, Class<? extends Activity> cls, String str, String str2, String str3, String str4, int i2, String str5, String str6, Integer num) {
        e.t.d.i.f(cls, "reportDialogClass");
        this.f7776b = z;
        this.f7777c = cls;
        this.f7778d = str;
        this.f7779e = str2;
        this.f7780f = str3;
        this.f7781g = str4;
        this.f7782h = i2;
        this.f7783i = str5;
        this.j = str6;
        this.k = num;
    }

    public final String a() {
        return this.f7780f;
    }

    @Override // org.acra.config.c
    public boolean b() {
        return this.f7776b;
    }

    public final String c() {
        return this.f7781g;
    }

    public final String d() {
        return this.f7779e;
    }

    public final String f() {
        return this.f7778d;
    }

    public final Class<? extends Activity> g() {
        return this.f7777c;
    }

    public final int h() {
        return this.f7782h;
    }

    public final Integer i() {
        return this.k;
    }

    public final String j() {
        return this.f7783i;
    }

    public final String k() {
        return this.j;
    }

    public /* synthetic */ i(boolean z, Class cls, String str, String str2, String str3, String str4, int i2, String str5, String str6, Integer num, int i3, e.t.d.g gVar) {
        this((i3 & 1) != 0 ? true : z, (i3 & 2) != 0 ? CrashReportDialog.class : cls, (i3 & 4) != 0 ? null : str, (i3 & 8) != 0 ? null : str2, (i3 & 16) != 0 ? null : str3, (i3 & 32) != 0 ? null : str4, (i3 & 64) != 0 ? R.drawable.ic_dialog_alert : i2, (i3 & 128) != 0 ? null : str5, (i3 & 256) != 0 ? null : str6, (i3 & 512) == 0 ? num : null);
    }
}
