package b.g.i;

import android.graphics.Typeface;
import android.os.Handler;

/* JADX INFO: compiled from: CallbackWithHandler.java */
/* JADX INFO: loaded from: classes.dex */
class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final g.c f3043a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Handler f3044b;

    /* JADX INFO: compiled from: CallbackWithHandler.java */
    class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g.c f3045b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Typeface f3046c;

        a(g.c cVar, Typeface typeface) {
            this.f3045b = cVar;
            this.f3046c = typeface;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f3045b.b(this.f3046c);
        }
    }

    /* JADX INFO: renamed from: b.g.i.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: CallbackWithHandler.java */
    class RunnableC0049b implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ g.c f3048b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ int f3049c;

        RunnableC0049b(g.c cVar, int i2) {
            this.f3048b = cVar;
            this.f3049c = i2;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f3048b.a(this.f3049c);
        }
    }

    b(g.c cVar, Handler handler) {
        this.f3043a = cVar;
        this.f3044b = handler;
    }

    private void a(int i2) {
        this.f3044b.post(new RunnableC0049b(this.f3043a, i2));
    }

    private void c(Typeface typeface) {
        this.f3044b.post(new a(this.f3043a, typeface));
    }

    void b(f.e eVar) {
        if (eVar.a()) {
            c(eVar.f3072a);
        } else {
            a(eVar.f3073b);
        }
    }
}
