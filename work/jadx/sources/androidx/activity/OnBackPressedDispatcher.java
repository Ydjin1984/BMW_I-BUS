package androidx.activity;

import android.annotation.SuppressLint;
import androidx.lifecycle.g;
import androidx.lifecycle.i;
import androidx.lifecycle.k;
import java.util.ArrayDeque;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class OnBackPressedDispatcher {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Runnable f104a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    final ArrayDeque<b> f105b = new ArrayDeque<>();

    private class LifecycleOnBackPressedCancellable implements i, androidx.activity.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final g f106a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final b f107b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private androidx.activity.a f108c;

        LifecycleOnBackPressedCancellable(g gVar, b bVar) {
            this.f106a = gVar;
            this.f107b = bVar;
            gVar.a(this);
        }

        @Override // androidx.activity.a
        public void cancel() {
            this.f106a.c(this);
            this.f107b.e(this);
            androidx.activity.a aVar = this.f108c;
            if (aVar != null) {
                aVar.cancel();
                this.f108c = null;
            }
        }

        @Override // androidx.lifecycle.i
        public void d(k kVar, g.b bVar) {
            if (bVar == g.b.ON_START) {
                this.f108c = OnBackPressedDispatcher.this.b(this.f107b);
                return;
            }
            if (bVar != g.b.ON_STOP) {
                if (bVar == g.b.ON_DESTROY) {
                    cancel();
                }
            } else {
                androidx.activity.a aVar = this.f108c;
                if (aVar != null) {
                    aVar.cancel();
                }
            }
        }
    }

    private class a implements androidx.activity.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final b f110a;

        a(b bVar) {
            this.f110a = bVar;
        }

        @Override // androidx.activity.a
        public void cancel() {
            OnBackPressedDispatcher.this.f105b.remove(this.f110a);
            this.f110a.e(this);
        }
    }

    public OnBackPressedDispatcher(Runnable runnable) {
        this.f104a = runnable;
    }

    @SuppressLint({"LambdaLast"})
    public void a(k kVar, b bVar) {
        g gVarA = kVar.a();
        if (gVarA.b() == g.c.DESTROYED) {
            return;
        }
        bVar.a(new LifecycleOnBackPressedCancellable(gVarA, bVar));
    }

    androidx.activity.a b(b bVar) {
        this.f105b.add(bVar);
        a aVar = new a(bVar);
        bVar.a(aVar);
        return aVar;
    }

    public void c() {
        Iterator<b> itDescendingIterator = this.f105b.descendingIterator();
        while (itDescendingIterator.hasNext()) {
            b next = itDescendingIterator.next();
            if (next.c()) {
                next.b();
                return;
            }
        }
        Runnable runnable = this.f104a;
        if (runnable != null) {
            runnable.run();
        }
    }
}
