package androidx.navigation.fragment;

import android.content.Context;
import android.content.res.TypedArray;
import android.os.Bundle;
import android.util.AttributeSet;
import android.util.Log;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.n;
import androidx.lifecycle.g;
import androidx.lifecycle.i;
import androidx.lifecycle.k;
import androidx.navigation.j;
import androidx.navigation.o;
import androidx.navigation.r;
import java.util.HashSet;

/* JADX INFO: loaded from: classes.dex */
@r.b("dialog")
public final class DialogFragmentNavigator extends r<a> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f1829a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final n f1830b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f1831c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final HashSet<String> f1832d = new HashSet<>();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private i f1833e = new i() { // from class: androidx.navigation.fragment.DialogFragmentNavigator.1
        @Override // androidx.lifecycle.i
        public void d(k kVar, g.b bVar) {
            if (bVar == g.b.ON_STOP) {
                androidx.fragment.app.d dVar = (androidx.fragment.app.d) kVar;
                if (dVar.e2().isShowing()) {
                    return;
                }
                b.U1(dVar).m();
            }
        }
    };

    public static class a extends j implements androidx.navigation.b {
        private String k;

        public a(r<? extends a> rVar) {
            super(rVar);
        }

        @Override // androidx.navigation.j
        public void m(Context context, AttributeSet attributeSet) {
            super.m(context, attributeSet);
            TypedArray typedArrayObtainAttributes = context.getResources().obtainAttributes(attributeSet, d.f1843c);
            String string = typedArrayObtainAttributes.getString(d.f1844d);
            if (string != null) {
                t(string);
            }
            typedArrayObtainAttributes.recycle();
        }

        public final String s() {
            String str = this.k;
            if (str != null) {
                return str;
            }
            throw new IllegalStateException("DialogFragment class was not set");
        }

        public final a t(String str) {
            this.k = str;
            return this;
        }
    }

    public DialogFragmentNavigator(Context context, n nVar) {
        this.f1829a = context;
        this.f1830b = nVar;
    }

    @Override // androidx.navigation.r
    public void c(Bundle bundle) {
        if (bundle != null) {
            this.f1831c = bundle.getInt("androidx-nav-dialogfragment:navigator:count", 0);
            for (int i2 = 0; i2 < this.f1831c; i2++) {
                androidx.fragment.app.d dVar = (androidx.fragment.app.d) this.f1830b.h0("androidx-nav-fragment:navigator:dialog:" + i2);
                if (dVar != null) {
                    dVar.a().a(this.f1833e);
                } else {
                    this.f1832d.add("androidx-nav-fragment:navigator:dialog:" + i2);
                }
            }
        }
    }

    @Override // androidx.navigation.r
    public Bundle d() {
        if (this.f1831c == 0) {
            return null;
        }
        Bundle bundle = new Bundle();
        bundle.putInt("androidx-nav-dialogfragment:navigator:count", this.f1831c);
        return bundle;
    }

    @Override // androidx.navigation.r
    public boolean e() {
        if (this.f1831c == 0) {
            return false;
        }
        if (this.f1830b.J0()) {
            Log.i("DialogFragmentNavigator", "Ignoring popBackStack() call: FragmentManager has already saved its state");
            return false;
        }
        n nVar = this.f1830b;
        StringBuilder sb = new StringBuilder();
        sb.append("androidx-nav-fragment:navigator:dialog:");
        int i2 = this.f1831c - 1;
        this.f1831c = i2;
        sb.append(i2);
        Fragment fragmentH0 = nVar.h0(sb.toString());
        if (fragmentH0 != null) {
            fragmentH0.a().c(this.f1833e);
            ((androidx.fragment.app.d) fragmentH0).W1();
        }
        return true;
    }

    @Override // androidx.navigation.r
    /* JADX INFO: renamed from: f, reason: merged with bridge method [inline-methods] */
    public a a() {
        return new a(this);
    }

    @Override // androidx.navigation.r
    /* JADX INFO: renamed from: g, reason: merged with bridge method [inline-methods] */
    public j b(a aVar, Bundle bundle, o oVar, r.a aVar2) {
        if (this.f1830b.J0()) {
            Log.i("DialogFragmentNavigator", "Ignoring navigate() call: FragmentManager has already saved its state");
            return null;
        }
        String strS = aVar.s();
        if (strS.charAt(0) == '.') {
            strS = this.f1829a.getPackageName() + strS;
        }
        Fragment fragmentA = this.f1830b.p0().a(this.f1829a.getClassLoader(), strS);
        if (!androidx.fragment.app.d.class.isAssignableFrom(fragmentA.getClass())) {
            throw new IllegalArgumentException("Dialog destination " + aVar.s() + " is not an instance of DialogFragment");
        }
        androidx.fragment.app.d dVar = (androidx.fragment.app.d) fragmentA;
        dVar.D1(bundle);
        dVar.a().a(this.f1833e);
        n nVar = this.f1830b;
        StringBuilder sb = new StringBuilder();
        sb.append("androidx-nav-fragment:navigator:dialog:");
        int i2 = this.f1831c;
        this.f1831c = i2 + 1;
        sb.append(i2);
        dVar.g2(nVar, sb.toString());
        return aVar;
    }

    void h(Fragment fragment) {
        if (this.f1832d.remove(fragment.Y())) {
            fragment.a().a(this.f1833e);
        }
    }
}
