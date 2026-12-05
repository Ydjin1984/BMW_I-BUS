package androidx.navigation;

import android.os.Bundle;

/* JADX INFO: compiled from: NavAction.java */
/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final int f1805a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private o f1806b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Bundle f1807c;

    public c(int i2) {
        this(i2, null);
    }

    public void a(Bundle bundle) {
        this.f1807c = bundle;
    }

    public void b(o oVar) {
        this.f1806b = oVar;
    }

    public c(int i2, o oVar) {
        this(i2, oVar, null);
    }

    public c(int i2, o oVar, Bundle bundle) {
        this.f1805a = i2;
        this.f1806b = oVar;
        this.f1807c = bundle;
    }
}
