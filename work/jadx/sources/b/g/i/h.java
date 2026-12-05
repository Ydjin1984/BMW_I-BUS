package b.g.i;

import android.os.Handler;
import android.os.Process;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.Executor;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.LinkedBlockingDeque;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;

/* JADX INFO: compiled from: RequestExecutor.java */
/* JADX INFO: loaded from: classes.dex */
class h {

    /* JADX INFO: compiled from: RequestExecutor.java */
    private static class a implements ThreadFactory {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private String f3081a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f3082b;

        /* JADX INFO: renamed from: b.g.i.h$a$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: RequestExecutor.java */
        private static class C0050a extends Thread {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            private final int f3083b;

            C0050a(Runnable runnable, String str, int i2) {
                super(runnable, str);
                this.f3083b = i2;
            }

            @Override // java.lang.Thread, java.lang.Runnable
            public void run() {
                Process.setThreadPriority(this.f3083b);
                super.run();
            }
        }

        a(String str, int i2) {
            this.f3081a = str;
            this.f3082b = i2;
        }

        @Override // java.util.concurrent.ThreadFactory
        public Thread newThread(Runnable runnable) {
            return new C0050a(runnable, this.f3081a, this.f3082b);
        }
    }

    /* JADX INFO: compiled from: RequestExecutor.java */
    private static class b<T> implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private Callable<T> f3084b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private b.g.k.a<T> f3085c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private Handler f3086d;

        /* JADX INFO: compiled from: RequestExecutor.java */
        class a implements Runnable {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ b.g.k.a f3087b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            final /* synthetic */ Object f3088c;

            a(b.g.k.a aVar, Object obj) {
                this.f3087b = aVar;
                this.f3088c = obj;
            }

            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.lang.Runnable
            public void run() {
                this.f3087b.accept(this.f3088c);
            }
        }

        b(Handler handler, Callable<T> callable, b.g.k.a<T> aVar) {
            this.f3084b = callable;
            this.f3085c = aVar;
            this.f3086d = handler;
        }

        @Override // java.lang.Runnable
        public void run() {
            T tCall;
            try {
                tCall = this.f3084b.call();
            } catch (Exception unused) {
                tCall = null;
            }
            this.f3086d.post(new a(this.f3085c, tCall));
        }
    }

    static ThreadPoolExecutor a(String str, int i2, int i3) {
        ThreadPoolExecutor threadPoolExecutor = new ThreadPoolExecutor(0, 1, i3, TimeUnit.MILLISECONDS, new LinkedBlockingDeque(), new a(str, i2));
        threadPoolExecutor.allowCoreThreadTimeOut(true);
        return threadPoolExecutor;
    }

    static <T> void b(Executor executor, Callable<T> callable, b.g.k.a<T> aVar) {
        executor.execute(new b(c.a(), callable, aVar));
    }

    static <T> T c(ExecutorService executorService, Callable<T> callable, int i2) throws InterruptedException {
        try {
            return executorService.submit(callable).get(i2, TimeUnit.MILLISECONDS);
        } catch (InterruptedException e2) {
            throw e2;
        } catch (ExecutionException e3) {
            throw new RuntimeException(e3);
        } catch (TimeoutException unused) {
            throw new InterruptedException("timeout");
        }
    }
}
