package b.a.o;

import android.content.Context;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import androidx.appcompat.widget.ActionBarContextView;
import java.lang.ref.WeakReference;

/* JADX INFO: compiled from: StandaloneActionMode.java */
/* JADX INFO: loaded from: classes.dex */
public class e extends b implements androidx.appcompat.view.menu.g.a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Context f2563d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private ActionBarContextView f2564e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private b.a f2565f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private WeakReference<View> f2566g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f2567h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f2568i;
    private androidx.appcompat.view.menu.g j;

    public e(Context context, ActionBarContextView actionBarContextView, b.a aVar, boolean z) {
        this.f2563d = context;
        this.f2564e = actionBarContextView;
        this.f2565f = aVar;
        androidx.appcompat.view.menu.g gVarW = new androidx.appcompat.view.menu.g(actionBarContextView.getContext()).W(1);
        this.j = gVarW;
        gVarW.V(this);
        this.f2568i = z;
    }

    @Override // androidx.appcompat.view.menu.g.a
    public boolean a(androidx.appcompat.view.menu.g gVar, MenuItem menuItem) {
        return this.f2565f.b(this, menuItem);
    }

    @Override // androidx.appcompat.view.menu.g.a
    public void b(androidx.appcompat.view.menu.g gVar) {
        k();
        this.f2564e.l();
    }

    @Override // b.a.o.b
    public void c() {
        if (this.f2567h) {
            return;
        }
        this.f2567h = true;
        this.f2565f.d(this);
    }

    @Override // b.a.o.b
    public View d() {
        WeakReference<View> weakReference = this.f2566g;
        if (weakReference != null) {
            return weakReference.get();
        }
        return null;
    }

    @Override // b.a.o.b
    public Menu e() {
        return this.j;
    }

    @Override // b.a.o.b
    public MenuInflater f() {
        return new g(this.f2564e.getContext());
    }

    @Override // b.a.o.b
    public CharSequence g() {
        return this.f2564e.getSubtitle();
    }

    @Override // b.a.o.b
    public CharSequence i() {
        return this.f2564e.getTitle();
    }

    @Override // b.a.o.b
    public void k() {
        this.f2565f.a(this, this.j);
    }

    @Override // b.a.o.b
    public boolean l() {
        return this.f2564e.j();
    }

    @Override // b.a.o.b
    public void m(View view) {
        this.f2564e.setCustomView(view);
        this.f2566g = view != null ? new WeakReference<>(view) : null;
    }

    @Override // b.a.o.b
    public void n(int i2) {
        o(this.f2563d.getString(i2));
    }

    @Override // b.a.o.b
    public void o(CharSequence charSequence) {
        this.f2564e.setSubtitle(charSequence);
    }

    @Override // b.a.o.b
    public void q(int i2) {
        r(this.f2563d.getString(i2));
    }

    @Override // b.a.o.b
    public void r(CharSequence charSequence) {
        this.f2564e.setTitle(charSequence);
    }

    @Override // b.a.o.b
    public void s(boolean z) {
        super.s(z);
        this.f2564e.setTitleOptional(z);
    }
}
