package androidx.appcompat.app;

import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.res.Configuration;
import android.os.Bundle;
import android.view.MenuInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.widget.Toolbar;
import java.lang.ref.WeakReference;
import java.util.Iterator;

/* JADX INFO: compiled from: AppCompatDelegate.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class g {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static int f218b = -100;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final b.d.b<WeakReference<g>> f219c = new b.d.b<>();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final Object f220d = new Object();

    g() {
    }

    static void c(g gVar) {
        synchronized (f220d) {
            z(gVar);
            f219c.add(new WeakReference<>(gVar));
        }
    }

    public static g g(Activity activity, f fVar) {
        return new h(activity, fVar);
    }

    public static g h(Dialog dialog, f fVar) {
        return new h(dialog, fVar);
    }

    public static int j() {
        return f218b;
    }

    static void y(g gVar) {
        synchronized (f220d) {
            z(gVar);
        }
    }

    private static void z(g gVar) {
        synchronized (f220d) {
            Iterator<WeakReference<g>> it = f219c.iterator();
            while (it.hasNext()) {
                g gVar2 = it.next().get();
                if (gVar2 == gVar || gVar2 == null) {
                    it.remove();
                }
            }
        }
    }

    public abstract boolean A(int i2);

    public abstract void B(int i2);

    public abstract void C(View view);

    public abstract void D(View view, ViewGroup.LayoutParams layoutParams);

    public abstract void E(Toolbar toolbar);

    public void F(int i2) {
    }

    public abstract void G(CharSequence charSequence);

    public abstract void d(View view, ViewGroup.LayoutParams layoutParams);

    @Deprecated
    public void e(Context context) {
    }

    public Context f(Context context) {
        e(context);
        return context;
    }

    public abstract <T extends View> T i(int i2);

    public abstract b.InterfaceC0010b k();

    public int l() {
        return -100;
    }

    public abstract MenuInflater m();

    public abstract a n();

    public abstract void o();

    public abstract void p();

    public abstract void q(Configuration configuration);

    public abstract void r(Bundle bundle);

    public abstract void s();

    public abstract void t(Bundle bundle);

    public abstract void u();

    public abstract void v(Bundle bundle);

    public abstract void w();

    public abstract void x();
}
