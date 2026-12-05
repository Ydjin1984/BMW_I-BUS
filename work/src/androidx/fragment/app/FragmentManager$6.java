package androidx.fragment.app;

import android.os.Bundle;

/* JADX INFO: loaded from: classes.dex */
class FragmentManager$6 implements androidx.lifecycle.i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    final /* synthetic */ String f1416a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final /* synthetic */ t f1417b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final /* synthetic */ androidx.lifecycle.g f1418c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final /* synthetic */ n f1419d;

    @Override // androidx.lifecycle.i
    public void d(androidx.lifecycle.k kVar, androidx.lifecycle.g.b bVar) {
        Bundle bundle;
        if (bVar == androidx.lifecycle.g.b.ON_START && (bundle = (Bundle) this.f1419d.l.get(this.f1416a)) != null) {
            this.f1417b.a(this.f1416a, bundle);
            this.f1419d.q(this.f1416a);
        }
        if (bVar == androidx.lifecycle.g.b.ON_DESTROY) {
            this.f1418c.c(this);
            this.f1419d.m.remove(this.f1416a);
        }
    }
}
