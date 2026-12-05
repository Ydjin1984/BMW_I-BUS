package androidx.navigation.fragment;

import android.content.Context;
import android.content.res.TypedArray;
import android.os.Bundle;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.n;
import androidx.fragment.app.x;
import androidx.navigation.j;
import androidx.navigation.o;
import androidx.navigation.r;
import java.util.ArrayDeque;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: compiled from: FragmentNavigator.java */
/* JADX INFO: loaded from: classes.dex */
@r.b("fragment")
public class a extends r<C0032a> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Context f1835a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final n f1836b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final int f1837c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private ArrayDeque<Integer> f1838d = new ArrayDeque<>();

    /* JADX INFO: renamed from: androidx.navigation.fragment.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: FragmentNavigator.java */
    public static class C0032a extends j {
        private String k;

        public C0032a(r<? extends C0032a> rVar) {
            super(rVar);
        }

        @Override // androidx.navigation.j
        public void m(Context context, AttributeSet attributeSet) {
            super.m(context, attributeSet);
            TypedArray typedArrayObtainAttributes = context.getResources().obtainAttributes(attributeSet, d.f1849i);
            String string = typedArrayObtainAttributes.getString(d.j);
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
            throw new IllegalStateException("Fragment class was not set");
        }

        public final C0032a t(String str) {
            this.k = str;
            return this;
        }

        @Override // androidx.navigation.j
        public String toString() {
            StringBuilder sb = new StringBuilder();
            sb.append(super.toString());
            sb.append(" class=");
            String str = this.k;
            if (str == null) {
                sb.append("null");
            } else {
                sb.append(str);
            }
            return sb.toString();
        }
    }

    /* JADX INFO: compiled from: FragmentNavigator.java */
    public static final class b implements r.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final LinkedHashMap<View, String> f1839a;

        public Map<View, String> a() {
            return Collections.unmodifiableMap(this.f1839a);
        }
    }

    public a(Context context, n nVar, int i2) {
        this.f1835a = context;
        this.f1836b = nVar;
        this.f1837c = i2;
    }

    private String g(int i2, int i3) {
        return i2 + "-" + i3;
    }

    @Override // androidx.navigation.r
    public void c(Bundle bundle) {
        int[] intArray;
        if (bundle == null || (intArray = bundle.getIntArray("androidx-nav-fragment:navigator:backStackIds")) == null) {
            return;
        }
        this.f1838d.clear();
        for (int i2 : intArray) {
            this.f1838d.add(Integer.valueOf(i2));
        }
    }

    @Override // androidx.navigation.r
    public Bundle d() {
        Bundle bundle = new Bundle();
        int[] iArr = new int[this.f1838d.size()];
        Iterator<Integer> it = this.f1838d.iterator();
        int i2 = 0;
        while (it.hasNext()) {
            iArr[i2] = it.next().intValue();
            i2++;
        }
        bundle.putIntArray("androidx-nav-fragment:navigator:backStackIds", iArr);
        return bundle;
    }

    @Override // androidx.navigation.r
    public boolean e() {
        if (this.f1838d.isEmpty()) {
            return false;
        }
        if (this.f1836b.J0()) {
            Log.i("FragmentNavigator", "Ignoring popBackStack() call: FragmentManager has already saved its state");
            return false;
        }
        this.f1836b.U0(g(this.f1838d.size(), this.f1838d.peekLast().intValue()), 1);
        this.f1838d.removeLast();
        return true;
    }

    @Override // androidx.navigation.r
    /* JADX INFO: renamed from: f, reason: merged with bridge method [inline-methods] */
    public C0032a a() {
        return new C0032a(this);
    }

    @Deprecated
    public Fragment h(Context context, n nVar, String str, Bundle bundle) {
        return nVar.p0().a(context.getClassLoader(), str);
    }

    @Override // androidx.navigation.r
    /* JADX INFO: renamed from: i, reason: merged with bridge method [inline-methods] */
    public j b(C0032a c0032a, Bundle bundle, o oVar, r.a aVar) {
        if (this.f1836b.J0()) {
            Log.i("FragmentNavigator", "Ignoring navigate() call: FragmentManager has already saved its state");
            return null;
        }
        String strS = c0032a.s();
        boolean z = false;
        if (strS.charAt(0) == '.') {
            strS = this.f1835a.getPackageName() + strS;
        }
        Fragment fragmentH = h(this.f1835a, this.f1836b, strS, bundle);
        fragmentH.D1(bundle);
        x xVarL = this.f1836b.l();
        int iA = oVar != null ? oVar.a() : -1;
        int iB = oVar != null ? oVar.b() : -1;
        int iC = oVar != null ? oVar.c() : -1;
        int iD = oVar != null ? oVar.d() : -1;
        if (iA != -1 || iB != -1 || iC != -1 || iD != -1) {
            if (iA == -1) {
                iA = 0;
            }
            if (iB == -1) {
                iB = 0;
            }
            if (iC == -1) {
                iC = 0;
            }
            if (iD == -1) {
                iD = 0;
            }
            xVarL.s(iA, iB, iC, iD);
        }
        xVarL.q(this.f1837c, fragmentH);
        xVarL.u(fragmentH);
        int i2 = c0032a.i();
        boolean zIsEmpty = this.f1838d.isEmpty();
        boolean z2 = oVar != null && !zIsEmpty && oVar.g() && this.f1838d.peekLast().intValue() == i2;
        if (zIsEmpty) {
            z = true;
        } else if (!z2) {
            xVarL.g(g(this.f1838d.size() + 1, i2));
            z = true;
        } else if (this.f1838d.size() > 1) {
            this.f1836b.U0(g(this.f1838d.size(), this.f1838d.peekLast().intValue()), 1);
            xVarL.g(g(this.f1838d.size(), i2));
        }
        if (aVar instanceof b) {
            for (Map.Entry<View, String> entry : ((b) aVar).a().entrySet()) {
                xVarL.f(entry.getKey(), entry.getValue());
            }
        }
        xVarL.v(true);
        xVarL.i();
        if (!z) {
            return null;
        }
        this.f1838d.add(Integer.valueOf(i2));
        return c0032a;
    }
}
