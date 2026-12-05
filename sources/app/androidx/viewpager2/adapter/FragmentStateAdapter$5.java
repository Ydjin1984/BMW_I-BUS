package androidx.viewpager2.adapter;

import android.os.Handler;
import androidx.lifecycle.g;
import androidx.lifecycle.i;
import androidx.lifecycle.k;

/* JADX INFO: loaded from: classes.dex */
class FragmentStateAdapter$5 implements i {
    final /* synthetic */ Handler f2429a;
    final /* synthetic */ Runnable f2430b;

    @Override // androidx.lifecycle.i
    public void d(k kVar, g.b bVar) {
        if (bVar == g.b.ON_DESTROY) {
            this.f2429a.removeCallbacks(this.f2430b);
            kVar.a().c(this);
        }
    }
}
