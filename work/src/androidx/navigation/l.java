package androidx.navigation;

import android.os.Bundle;

/* JADX INFO: compiled from: NavGraphNavigator.java */
/* JADX INFO: loaded from: classes.dex */
@r.b("navigation")
public class l extends r<k> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final s f1887a;

    public l(s sVar) {
        this.f1887a = sVar;
    }

    @Override // androidx.navigation.r
    public boolean e() {
        return true;
    }

    @Override // androidx.navigation.r
    /* JADX INFO: renamed from: f, reason: merged with bridge method [inline-methods] */
    public k a() {
        return new k(this);
    }

    @Override // androidx.navigation.r
    /* JADX INFO: renamed from: g, reason: merged with bridge method [inline-methods] */
    public j b(k kVar, Bundle bundle, o oVar, r.a aVar) {
        int iW = kVar.w();
        if (iW == 0) {
            throw new IllegalStateException("no start destination defined via app:startDestination for " + kVar.g());
        }
        j jVarU = kVar.u(iW, false);
        if (jVarU != null) {
            return this.f1887a.e(jVarU.j()).b(jVarU, jVarU.d(bundle), oVar, aVar);
        }
        throw new IllegalArgumentException("navigation destination " + kVar.v() + " is not a direct child of this NavGraph");
    }
}
