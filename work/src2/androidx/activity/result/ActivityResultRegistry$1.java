package androidx.activity.result;

import androidx.lifecycle.g;
import androidx.lifecycle.i;
import androidx.lifecycle.k;

/* JADX INFO: loaded from: classes.dex */
class ActivityResultRegistry$1 implements i {
    final /* synthetic */ String f116a;
    final /* synthetic */ b f117b;
    final /* synthetic */ androidx.activity.result.g.a f118c;
    final /* synthetic */ d f119d;

    @Override // androidx.lifecycle.i
    public void d(k kVar, g.b bVar) {
        if (!g.b.ON_START.equals(bVar)) {
            if (g.b.ON_STOP.equals(bVar)) {
                this.f119d.f127f.remove(this.f116a);
                return;
            } else {
                if (g.b.ON_DESTROY.equals(bVar)) {
                    this.f119d.k(this.f116a);
                    return;
                }
                return;
            }
        }
        this.f119d.f127f.put(this.f116a, new d.b<>(this.f117b, this.f118c));
        if (this.f119d.f128g.containsKey(this.f116a)) {
            Object obj = this.f119d.f128g.get(this.f116a);
            this.f119d.f128g.remove(this.f116a);
            this.f117b.a(obj);
        }
        a aVar = (a) this.f119d.f129h.getParcelable(this.f116a);
        if (aVar != null) {
            this.f119d.f129h.remove(this.f116a);
            this.f117b.a(this.f118c.c(aVar.k(), aVar.j()));
        }
    }
}
