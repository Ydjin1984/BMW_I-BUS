package b.g.l;

import android.content.Context;
import android.util.Log;
import android.view.MenuItem;
import android.view.SubMenu;
import android.view.View;

/* JADX INFO: compiled from: ActionProvider.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f3173a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private a f3174b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private b f3175c;

    /* JADX INFO: compiled from: ActionProvider.java */
    public interface a {
    }

    /* JADX INFO: compiled from: ActionProvider.java */
    public interface b {
        void onActionProviderVisibilityChanged(boolean z);
    }

    public e(Context context) {
        this.f3173a = context;
    }

    public boolean a() {
        return false;
    }

    public boolean b() {
        return true;
    }

    public abstract View c();

    public View d(MenuItem menuItem) {
        return c();
    }

    public boolean e() {
        return false;
    }

    public void f(SubMenu subMenu) {
    }

    public boolean g() {
        return false;
    }

    public void h() {
        this.f3175c = null;
        this.f3174b = null;
    }

    public void i(a aVar) {
        this.f3174b = aVar;
    }

    public void j(b bVar) {
        if (this.f3175c != null && bVar != null) {
            Log.w("ActionProvider(support)", "setVisibilityListener: Setting a new ActionProvider.VisibilityListener when one is already set. Are you reusing this " + getClass().getSimpleName() + " instance while it is still in use somewhere else?");
        }
        this.f3175c = bVar;
    }
}
