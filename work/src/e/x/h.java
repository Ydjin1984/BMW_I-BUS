package e.x;

import e.p.j;
import e.t.c.l;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: Access modifiers changed from: package-private */
/* JADX INFO: compiled from: _Sequences.kt */
/* JADX INFO: loaded from: classes.dex */
public class h extends g {

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: compiled from: Iterables.kt */
    public static final class a<T> implements Iterable<T> {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ b f7311b;

        public a(b bVar) {
            this.f7311b = bVar;
        }

        @Override // java.lang.Iterable
        public Iterator<T> iterator() {
            return this.f7311b.iterator();
        }
    }

    public static <T> Iterable<T> c(b<? extends T> bVar) {
        e.t.d.i.f(bVar, "<this>");
        return new a(bVar);
    }

    public static <T, R> b<R> d(b<? extends T> bVar, l<? super T, ? extends R> lVar) {
        e.t.d.i.f(bVar, "<this>");
        e.t.d.i.f(lVar, "transform");
        return new i(bVar, lVar);
    }

    public static final <T, C extends Collection<? super T>> C e(b<? extends T> bVar, C c2) {
        e.t.d.i.f(bVar, "<this>");
        e.t.d.i.f(c2, "destination");
        Iterator<? extends T> it = bVar.iterator();
        while (it.hasNext()) {
            c2.add(it.next());
        }
        return c2;
    }

    public static <T> List<T> f(b<? extends T> bVar) {
        e.t.d.i.f(bVar, "<this>");
        return j.g(g(bVar));
    }

    public static final <T> List<T> g(b<? extends T> bVar) {
        e.t.d.i.f(bVar, "<this>");
        return (List) e(bVar, new ArrayList());
    }
}
