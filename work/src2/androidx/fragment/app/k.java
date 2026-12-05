package androidx.fragment.app;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.view.LayoutInflater;
import android.view.View;

/* JADX INFO: compiled from: FragmentHostCallback.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class k<E> extends g {
    private final Activity f1550b;
    private final Context f1551c;
    private final Handler f1552d;
    private final int f1553e;
    final n f1554f;

    k(e eVar) {
        this(eVar, eVar, new Handler(), 0);
    }

    @Override // androidx.fragment.app.g
    public View g(int i2) {
        return null;
    }

    @Override // androidx.fragment.app.g
    public boolean h() {
        return true;
    }

    Activity i() {
        return this.f1550b;
    }

    Context j() {
        return this.f1551c;
    }

    Handler k() {
        return this.f1552d;
    }

    public abstract E l();

    public LayoutInflater n() {
        return LayoutInflater.from(this.f1551c);
    }

    public boolean o(Fragment fragment) {
        return true;
    }

    public void p(Fragment fragment, @SuppressLint({"UnknownNullness"}) Intent intent, int i2, Bundle bundle) {
        if (i2 != -1) {
            throw new IllegalStateException("Starting activity with a requestCode requires a FragmentActivity host");
        }
        androidx.core.content.a.i(this.f1551c, intent, bundle);
    }

    public void q() {
    }

    k(Activity activity, Context context, Handler handler, int i2) {
        this.f1554f = new o();
        this.f1550b = activity;
        this.f1551c = (Context) b.g.k.h.g(context, "context == null");
        this.f1552d = (Handler) b.g.k.h.g(handler, "handler == null");
        this.f1553e = i2;
    }
}
