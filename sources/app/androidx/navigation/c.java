package androidx.navigation;

import android.os.Bundle;

/* JADX INFO: compiled from: NavAction.java */
/* JADX INFO: loaded from: classes.dex */
public final class c {
    private final int f1805a;
    private o f1806b;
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
