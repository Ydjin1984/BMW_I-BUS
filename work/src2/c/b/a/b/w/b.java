package c.b.a.b.w;

import android.os.Bundle;
import android.view.View;
import android.view.ViewParent;
import androidx.coordinatorlayout.widget.CoordinatorLayout;

/* JADX INFO: compiled from: ExpandableWidgetHelper.java */
/* JADX INFO: loaded from: classes.dex */
public final class b {
    private final View f4160a;
    private boolean f4161b = false;
    private int f4162c = 0;
    public b(a aVar) {
        this.f4160a = (View) aVar;
    }

    private void a() {
        ViewParent parent = this.f4160a.getParent();
        if (parent instanceof CoordinatorLayout) {
            ((CoordinatorLayout) parent).f(this.f4160a);
        }
    }

    public int b() {
        return this.f4162c;
    }

    public boolean c() {
        return this.f4161b;
    }

    public void d(Bundle bundle) {
        this.f4161b = bundle.getBoolean("expanded", false);
        this.f4162c = bundle.getInt("expandedComponentIdHint", 0);
        if (this.f4161b) {
            a();
        }
    }

    public Bundle e() {
        Bundle bundle = new Bundle();
        bundle.putBoolean("expanded", this.f4161b);
        bundle.putInt("expandedComponentIdHint", this.f4162c);
        return bundle;
    }

    public void f(int i2) {
        this.f4162c = i2;
    }
}
