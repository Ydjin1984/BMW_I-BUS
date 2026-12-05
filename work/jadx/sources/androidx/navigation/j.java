package androidx.navigation;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.net.Uri;
import android.os.Bundle;
import android.util.AttributeSet;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: compiled from: NavDestination.java */
/* JADX INFO: loaded from: classes.dex */
public class j {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final HashMap<String, Class<?>> f1871b = new HashMap<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final String f1872c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private k f1873d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f1874e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f1875f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private CharSequence f1876g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private ArrayList<h> f1877h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private b.d.h<c> f1878i;
    private HashMap<String, d> j;

    /* JADX INFO: compiled from: NavDestination.java */
    static class a implements Comparable<a> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final j f1879b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final Bundle f1880c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final boolean f1881d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final boolean f1882e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private final int f1883f;

        a(j jVar, Bundle bundle, boolean z, boolean z2, int i2) {
            this.f1879b = jVar;
            this.f1880c = bundle;
            this.f1881d = z;
            this.f1882e = z2;
            this.f1883f = i2;
        }

        @Override // java.lang.Comparable
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compareTo(a aVar) {
            boolean z = this.f1881d;
            if (z && !aVar.f1881d) {
                return 1;
            }
            if (!z && aVar.f1881d) {
                return -1;
            }
            Bundle bundle = this.f1880c;
            if (bundle != null && aVar.f1880c == null) {
                return 1;
            }
            if (bundle == null && aVar.f1880c != null) {
                return -1;
            }
            if (bundle != null) {
                int size = bundle.size() - aVar.f1880c.size();
                if (size > 0) {
                    return 1;
                }
                if (size < 0) {
                    return -1;
                }
            }
            boolean z2 = this.f1882e;
            if (z2 && !aVar.f1882e) {
                return 1;
            }
            if (z2 || !aVar.f1882e) {
                return this.f1883f - aVar.f1883f;
            }
            return -1;
        }

        j b() {
            return this.f1879b;
        }

        Bundle c() {
            return this.f1880c;
        }
    }

    public j(r<? extends j> rVar) {
        this(s.c(rVar.getClass()));
    }

    static String h(Context context, int i2) {
        if (i2 <= 16777215) {
            return Integer.toString(i2);
        }
        try {
            return context.getResources().getResourceName(i2);
        } catch (Resources.NotFoundException unused) {
            return Integer.toString(i2);
        }
    }

    public final void a(String str, d dVar) {
        if (this.j == null) {
            this.j = new HashMap<>();
        }
        this.j.put(str, dVar);
    }

    public final void b(h hVar) {
        if (this.f1877h == null) {
            this.f1877h = new ArrayList<>();
        }
        this.f1877h.add(hVar);
    }

    Bundle d(Bundle bundle) {
        HashMap<String, d> map;
        if (bundle == null && ((map = this.j) == null || map.isEmpty())) {
            return null;
        }
        Bundle bundle2 = new Bundle();
        HashMap<String, d> map2 = this.j;
        if (map2 != null) {
            for (Map.Entry<String, d> entry : map2.entrySet()) {
                entry.getValue().c(entry.getKey(), bundle2);
            }
        }
        if (bundle != null) {
            bundle2.putAll(bundle);
            HashMap<String, d> map3 = this.j;
            if (map3 != null) {
                for (Map.Entry<String, d> entry2 : map3.entrySet()) {
                    if (!entry2.getValue().d(entry2.getKey(), bundle2)) {
                        throw new IllegalArgumentException("Wrong argument type for '" + entry2.getKey() + "' in argument bundle. " + entry2.getValue().a().c() + " expected.");
                    }
                }
            }
        }
        return bundle2;
    }

    int[] e() {
        ArrayDeque arrayDeque = new ArrayDeque();
        j jVar = this;
        while (true) {
            k kVarK = jVar.k();
            if (kVarK == null || kVarK.w() != jVar.i()) {
                arrayDeque.addFirst(jVar);
            }
            if (kVarK == null) {
                break;
            }
            jVar = kVarK;
        }
        int[] iArr = new int[arrayDeque.size()];
        int i2 = 0;
        Iterator it = arrayDeque.iterator();
        while (it.hasNext()) {
            iArr[i2] = ((j) it.next()).i();
            i2++;
        }
        return iArr;
    }

    public final Map<String, d> f() {
        HashMap<String, d> map = this.j;
        return map == null ? Collections.emptyMap() : Collections.unmodifiableMap(map);
    }

    public String g() {
        if (this.f1875f == null) {
            this.f1875f = Integer.toString(this.f1874e);
        }
        return this.f1875f;
    }

    public final int i() {
        return this.f1874e;
    }

    public final String j() {
        return this.f1872c;
    }

    public final k k() {
        return this.f1873d;
    }

    a l(i iVar) {
        ArrayList<h> arrayList = this.f1877h;
        if (arrayList == null) {
            return null;
        }
        a aVar = null;
        for (h hVar : arrayList) {
            Uri uriC = iVar.c();
            Bundle bundleC = uriC != null ? hVar.c(uriC, f()) : null;
            String strA = iVar.a();
            boolean z = strA != null && strA.equals(hVar.b());
            String strB = iVar.b();
            int iD = strB != null ? hVar.d(strB) : -1;
            if (bundleC != null || z || iD > -1) {
                a aVar2 = new a(this, bundleC, hVar.e(), z, iD);
                if (aVar == null || aVar2.compareTo(aVar) > 0) {
                    aVar = aVar2;
                }
            }
        }
        return aVar;
    }

    public void m(Context context, AttributeSet attributeSet) {
        TypedArray typedArrayObtainAttributes = context.getResources().obtainAttributes(attributeSet, androidx.navigation.v.a.A);
        o(typedArrayObtainAttributes.getResourceId(androidx.navigation.v.a.C, 0));
        this.f1875f = h(context, this.f1874e);
        p(typedArrayObtainAttributes.getText(androidx.navigation.v.a.B));
        typedArrayObtainAttributes.recycle();
    }

    public final void n(int i2, c cVar) {
        if (r()) {
            if (i2 == 0) {
                throw new IllegalArgumentException("Cannot have an action with actionId 0");
            }
            if (this.f1878i == null) {
                this.f1878i = new b.d.h<>();
            }
            this.f1878i.i(i2, cVar);
            return;
        }
        throw new UnsupportedOperationException("Cannot add action " + i2 + " to " + this + " as it does not support actions, indicating that it is a terminal destination in your navigation graph and will never trigger actions.");
    }

    public final void o(int i2) {
        this.f1874e = i2;
        this.f1875f = null;
    }

    public final void p(CharSequence charSequence) {
        this.f1876g = charSequence;
    }

    final void q(k kVar) {
        this.f1873d = kVar;
    }

    boolean r() {
        return true;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(getClass().getSimpleName());
        sb.append("(");
        String str = this.f1875f;
        if (str == null) {
            sb.append("0x");
            sb.append(Integer.toHexString(this.f1874e));
        } else {
            sb.append(str);
        }
        sb.append(")");
        if (this.f1876g != null) {
            sb.append(" label=");
            sb.append(this.f1876g);
        }
        return sb.toString();
    }

    public j(String str) {
        this.f1872c = str;
    }
}
