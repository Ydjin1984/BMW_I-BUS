package c.b.c.b;

import java.util.Map;
import java.util.Set;

/* JADX INFO: compiled from: HashMultimap.java */
/* JADX INFO: loaded from: classes.dex */
public final class m<K, V> extends n<K, V> {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    transient int f4219f;

    private m() {
        this(12, 2);
    }

    public static <K, V> m<K, V> s() {
        return new m<>();
    }

    @Override // c.b.c.b.i, c.b.c.b.h, c.b.c.b.r
    public /* bridge */ /* synthetic */ Map a() {
        return super.a();
    }

    @Override // c.b.c.b.i, c.b.c.b.h
    public /* bridge */ /* synthetic */ boolean equals(Object obj) {
        return super.equals(obj);
    }

    @Override // c.b.c.b.h
    public /* bridge */ /* synthetic */ Set f() {
        return super.f();
    }

    @Override // c.b.c.b.h
    public /* bridge */ /* synthetic */ int hashCode() {
        return super.hashCode();
    }

    @Override // c.b.c.b.f
    public /* bridge */ /* synthetic */ void n() {
        super.n();
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // c.b.c.b.f
    /* JADX INFO: renamed from: t, reason: merged with bridge method [inline-methods] */
    public Set<V> o() {
        return u.b(this.f4219f);
    }

    @Override // c.b.c.b.h
    public /* bridge */ /* synthetic */ String toString() {
        return super.toString();
    }

    private m(int i2, int i3) {
        super(u.a(i2));
        this.f4219f = 2;
        c.b.c.a.c.a(i3 >= 0);
        this.f4219f = i3;
    }
}
