package androidx.navigation;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: compiled from: NavGraph.java */
/* JADX INFO: loaded from: classes.dex */
public class k extends j implements Iterable<j> {
    final b.d.h<j> k;
    private int l;
    private String m;

    /* JADX INFO: compiled from: NavGraph.java */
    class a implements Iterator<j> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f1884b = -1;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private boolean f1885c = false;

        a() {
        }

        @Override // java.util.Iterator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public j next() {
            if (!hasNext()) {
                throw new NoSuchElementException();
            }
            this.f1885c = true;
            b.d.h<j> hVar = k.this.k;
            int i2 = this.f1884b + 1;
            this.f1884b = i2;
            return hVar.m(i2);
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.f1884b + 1 < k.this.k.l();
        }

        @Override // java.util.Iterator
        public void remove() {
            if (!this.f1885c) {
                throw new IllegalStateException("You must call next() before you can remove an element");
            }
            k.this.k.m(this.f1884b).q(null);
            k.this.k.k(this.f1884b);
            this.f1884b--;
            this.f1885c = false;
        }
    }

    public k(r<? extends k> rVar) {
        super(rVar);
        this.k = new b.d.h<>();
    }

    @Override // androidx.navigation.j
    public String g() {
        return i() != 0 ? super.g() : "the root navigation";
    }

    @Override // java.lang.Iterable
    public final Iterator<j> iterator() {
        return new a();
    }

    @Override // androidx.navigation.j
    j.a l(i iVar) {
        j.a aVarL = super.l(iVar);
        Iterator<j> it = iterator();
        while (it.hasNext()) {
            j.a aVarL2 = it.next().l(iVar);
            if (aVarL2 != null && (aVarL == null || aVarL2.compareTo(aVarL) > 0)) {
                aVarL = aVarL2;
            }
        }
        return aVarL;
    }

    @Override // androidx.navigation.j
    public void m(Context context, AttributeSet attributeSet) {
        super.m(context, attributeSet);
        TypedArray typedArrayObtainAttributes = context.getResources().obtainAttributes(attributeSet, androidx.navigation.v.a.y);
        x(typedArrayObtainAttributes.getResourceId(androidx.navigation.v.a.z, 0));
        this.m = j.h(context, this.l);
        typedArrayObtainAttributes.recycle();
    }

    public final void s(j jVar) {
        int i2 = jVar.i();
        if (i2 == 0) {
            throw new IllegalArgumentException("Destinations must have an id. Call setId() or include an android:id in your navigation XML.");
        }
        if (i2 == i()) {
            throw new IllegalArgumentException("Destination " + jVar + " cannot have the same id as graph " + this);
        }
        j jVarE = this.k.e(i2);
        if (jVarE == jVar) {
            return;
        }
        if (jVar.k() != null) {
            throw new IllegalStateException("Destination already has a parent set. Call NavGraph.remove() to remove the previous parent.");
        }
        if (jVarE != null) {
            jVarE.q(null);
        }
        jVar.q(this);
        this.k.i(jVar.i(), jVar);
    }

    public final j t(int i2) {
        return u(i2, true);
    }

    @Override // androidx.navigation.j
    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(super.toString());
        sb.append(" startDestination=");
        j jVarT = t(w());
        if (jVarT == null) {
            String str = this.m;
            if (str == null) {
                sb.append("0x");
                sb.append(Integer.toHexString(this.l));
            } else {
                sb.append(str);
            }
        } else {
            sb.append("{");
            sb.append(jVarT.toString());
            sb.append("}");
        }
        return sb.toString();
    }

    final j u(int i2, boolean z) {
        j jVarE = this.k.e(i2);
        if (jVarE != null) {
            return jVarE;
        }
        if (!z || k() == null) {
            return null;
        }
        return k().t(i2);
    }

    String v() {
        if (this.m == null) {
            this.m = Integer.toString(this.l);
        }
        return this.m;
    }

    public final int w() {
        return this.l;
    }

    public final void x(int i2) {
        if (i2 != i()) {
            this.l = i2;
            this.m = null;
            return;
        }
        throw new IllegalArgumentException("Start destination " + i2 + " cannot use the same id as the graph " + this);
    }
}
