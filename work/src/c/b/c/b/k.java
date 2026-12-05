package c.b.c.b;

import java.util.Spliterator;
import java.util.function.Consumer;
import java.util.function.Function;

/* JADX INFO: compiled from: CollectSpliterators.java */
/* JADX INFO: loaded from: classes.dex */
final class k {

    /* JADX INFO: Add missing generic type declarations: [OutElementT] */
    /* JADX INFO: compiled from: CollectSpliterators.java */
    class a<OutElementT> implements Spliterator<OutElementT> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ Spliterator f4217a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Function f4218b;

        a(Spliterator spliterator, Function function) {
            this.f4217a = spliterator;
            this.f4218b = function;
        }

        @Override // java.util.Spliterator
        public int characteristics() {
            return this.f4217a.characteristics() & (-262);
        }

        @Override // java.util.Spliterator
        public long estimateSize() {
            return this.f4217a.estimateSize();
        }

        @Override // java.util.Spliterator
        public void forEachRemaining(final Consumer<? super OutElementT> consumer) {
            Spliterator spliterator = this.f4217a;
            final Function function = this.f4218b;
            spliterator.forEachRemaining(new Consumer() { // from class: c.b.c.b.a
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    consumer.accept(function.apply(obj));
                }
            });
        }

        @Override // java.util.Spliterator
        public boolean tryAdvance(final Consumer<? super OutElementT> consumer) {
            Spliterator spliterator = this.f4217a;
            final Function function = this.f4218b;
            return spliterator.tryAdvance(new Consumer() { // from class: c.b.c.b.b
                @Override // java.util.function.Consumer
                public final void accept(Object obj) {
                    consumer.accept(function.apply(obj));
                }
            });
        }

        @Override // java.util.Spliterator
        public Spliterator<OutElementT> trySplit() {
            Spliterator spliteratorTrySplit = this.f4217a.trySplit();
            if (spliteratorTrySplit != null) {
                return k.a(spliteratorTrySplit, this.f4218b);
            }
            return null;
        }
    }

    static <InElementT, OutElementT> Spliterator<OutElementT> a(Spliterator<InElementT> spliterator, Function<? super InElementT, ? extends OutElementT> function) {
        c.b.c.a.c.b(spliterator);
        c.b.c.a.c.b(function);
        return new a(spliterator, function);
    }
}
