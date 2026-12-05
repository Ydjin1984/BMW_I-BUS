package b.g.l;

import android.view.View;
import android.view.ViewTreeObserver;
import java.util.Objects;

/* JADX INFO: compiled from: OneShotPreDrawListener.java */
/* JADX INFO: loaded from: classes.dex */
public final class y implements ViewTreeObserver.OnPreDrawListener, View.OnAttachStateChangeListener {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final View f3271b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ViewTreeObserver f3272c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Runnable f3273d;

    private y(View view, Runnable runnable) {
        this.f3271b = view;
        this.f3272c = view.getViewTreeObserver();
        this.f3273d = runnable;
    }

    public static y a(View view, Runnable runnable) {
        Objects.requireNonNull(view, "view == null");
        Objects.requireNonNull(runnable, "runnable == null");
        y yVar = new y(view, runnable);
        view.getViewTreeObserver().addOnPreDrawListener(yVar);
        view.addOnAttachStateChangeListener(yVar);
        return yVar;
    }

    public void b() {
        if (this.f3272c.isAlive()) {
            this.f3272c.removeOnPreDrawListener(this);
        } else {
            this.f3271b.getViewTreeObserver().removeOnPreDrawListener(this);
        }
        this.f3271b.removeOnAttachStateChangeListener(this);
    }

    @Override // android.view.ViewTreeObserver.OnPreDrawListener
    public boolean onPreDraw() {
        b();
        this.f3273d.run();
        return true;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public void onViewAttachedToWindow(View view) {
        this.f3272c = view.getViewTreeObserver();
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public void onViewDetachedFromWindow(View view) {
        b();
    }
}
