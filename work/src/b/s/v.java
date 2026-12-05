package b.s;

import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewGroupOverlay;

/* JADX INFO: compiled from: ViewGroupOverlayApi18.java */
/* JADX INFO: loaded from: classes.dex */
class v implements w {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final ViewGroupOverlay f3581a;

    v(ViewGroup viewGroup) {
        this.f3581a = viewGroup.getOverlay();
    }

    @Override // b.s.w
    public void a(View view) {
        this.f3581a.add(view);
    }

    @Override // b.s.b0
    public void b(Drawable drawable) {
        this.f3581a.add(drawable);
    }

    @Override // b.s.w
    public void c(View view) {
        this.f3581a.remove(view);
    }

    @Override // b.s.b0
    public void d(Drawable drawable) {
        this.f3581a.remove(drawable);
    }
}
