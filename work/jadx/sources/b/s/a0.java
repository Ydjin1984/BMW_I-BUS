package b.s;

import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewOverlay;

/* JADX INFO: compiled from: ViewOverlayApi18.java */
/* JADX INFO: loaded from: classes.dex */
class a0 implements b0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final ViewOverlay f3453a;

    a0(View view) {
        this.f3453a = view.getOverlay();
    }

    @Override // b.s.b0
    public void b(Drawable drawable) {
        this.f3453a.add(drawable);
    }

    @Override // b.s.b0
    public void d(Drawable drawable) {
        this.f3453a.remove(drawable);
    }
}
