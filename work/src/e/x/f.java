package e.x;

import java.util.Iterator;

/* JADX INFO: Access modifiers changed from: package-private */
/* JADX INFO: compiled from: Sequences.kt */
/* JADX INFO: loaded from: classes.dex */
public class f extends e {

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: compiled from: Sequences.kt */
    public static final class a<T> implements b<T> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ Iterator f7310a;

        public a(Iterator it) {
            this.f7310a = it;
        }

        @Override // e.x.b
        public Iterator<T> iterator() {
            return this.f7310a;
        }
    }

    public static <T> b<T> a(Iterator<? extends T> it) {
        e.t.d.i.f(it, "<this>");
        return b(new a(it));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final <T> b<T> b(b<? extends T> bVar) {
        e.t.d.i.f(bVar, "<this>");
        return bVar instanceof e.x.a ? bVar : new e.x.a(bVar);
    }
}
