package androidx.emoji2.text;

import android.content.Context;
import android.os.Build;
import androidx.lifecycle.ProcessLifecycleInitializer;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.ThreadPoolExecutor;

/* JADX INFO: loaded from: classes.dex */
public class EmojiCompatInitializer implements androidx.startup.b<Boolean> {

    static class a extends f.c {
        protected a(Context context) {
            super(new b(context));
            b(1);
        }
    }

    static class b implements f.g {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Context f1305a;

        class a extends f.h {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            final /* synthetic */ f.h f1306a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ ThreadPoolExecutor f1307b;

            a(f.h hVar, ThreadPoolExecutor threadPoolExecutor) {
                this.f1306a = hVar;
                this.f1307b = threadPoolExecutor;
            }

            @Override // androidx.emoji2.text.f.h
            public void a(Throwable th) {
                try {
                    this.f1306a.a(th);
                } finally {
                    this.f1307b.shutdown();
                }
            }

            @Override // androidx.emoji2.text.f.h
            public void b(l lVar) {
                try {
                    this.f1306a.b(lVar);
                } finally {
                    this.f1307b.shutdown();
                }
            }
        }

        b(Context context) {
            this.f1305a = context.getApplicationContext();
        }

        @Override // androidx.emoji2.text.f.g
        public void a(final f.h hVar) {
            final ThreadPoolExecutor threadPoolExecutorA = d.a("EmojiCompatInitializer");
            threadPoolExecutorA.execute(new Runnable() { // from class: androidx.emoji2.text.c
                @Override // java.lang.Runnable
                public final void run() {
                    this.f1311b.d(hVar, threadPoolExecutorA);
                }
            });
        }

        /* JADX INFO: Access modifiers changed from: package-private */
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public void d(f.h hVar, ThreadPoolExecutor threadPoolExecutor) {
            try {
                j jVarA = e.a(this.f1305a);
                if (jVarA == null) {
                    throw new RuntimeException("EmojiCompat font provider not available on this device.");
                }
                jVarA.c(threadPoolExecutor);
                jVarA.a().a(new a(hVar, threadPoolExecutor));
            } catch (Throwable th) {
                hVar.a(th);
                threadPoolExecutor.shutdown();
            }
        }
    }

    static class c implements Runnable {
        c() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                b.g.h.e.a("EmojiCompat.EmojiCompatInitializer.run");
                if (f.h()) {
                    f.b().k();
                }
            } finally {
                b.g.h.e.b();
            }
        }
    }

    @Override // androidx.startup.b
    public List<Class<? extends androidx.startup.b<?>>> a() {
        return Collections.singletonList(ProcessLifecycleInitializer.class);
    }

    @Override // androidx.startup.b
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public Boolean create(Context context) {
        if (Build.VERSION.SDK_INT < 19) {
            return Boolean.FALSE;
        }
        f.g(new a(context));
        c(context);
        return Boolean.TRUE;
    }

    void c(Context context) {
        final androidx.lifecycle.g gVarA = ((androidx.lifecycle.k) androidx.startup.a.c(context).d(ProcessLifecycleInitializer.class)).a();
        gVarA.a(new androidx.lifecycle.c() { // from class: androidx.emoji2.text.EmojiCompatInitializer.1
            @Override // androidx.lifecycle.e
            public void a(androidx.lifecycle.k kVar) {
                EmojiCompatInitializer.this.d();
                gVarA.c(this);
            }

            @Override // androidx.lifecycle.e
            public /* synthetic */ void b(androidx.lifecycle.k kVar) {
                androidx.lifecycle.b.b(this, kVar);
            }

            @Override // androidx.lifecycle.e
            public /* synthetic */ void c(androidx.lifecycle.k kVar) {
                androidx.lifecycle.b.a(this, kVar);
            }

            @Override // androidx.lifecycle.e
            public /* synthetic */ void e(androidx.lifecycle.k kVar) {
                androidx.lifecycle.b.c(this, kVar);
            }

            @Override // androidx.lifecycle.e
            public /* synthetic */ void f(androidx.lifecycle.k kVar) {
                androidx.lifecycle.b.e(this, kVar);
            }

            @Override // androidx.lifecycle.e
            public /* synthetic */ void g(androidx.lifecycle.k kVar) {
                androidx.lifecycle.b.d(this, kVar);
            }
        });
    }

    void d() {
        d.c().postDelayed(new c(), 500L);
    }
}
