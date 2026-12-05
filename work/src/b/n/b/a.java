package b.n.b;

import android.content.Context;
import android.os.Handler;
import android.os.SystemClock;
import b.g.h.d;
import b.g.k.i;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.Executor;

/* JADX INFO: compiled from: AsyncTaskLoader.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class a<D> extends b<D> {
    private final Executor j;
    volatile a<D>.RunnableC0067a k;
    volatile a<D>.RunnableC0067a l;
    long m;
    long n;
    Handler o;

    /* JADX INFO: renamed from: b.n.b.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: AsyncTaskLoader.java */
    final class RunnableC0067a extends c<Void, Void, D> implements Runnable {
        private final CountDownLatch l = new CountDownLatch(1);
        boolean m;

        RunnableC0067a() {
        }

        @Override // b.n.b.c
        protected void h(D d2) {
            try {
                a.this.y(this, d2);
            } finally {
                this.l.countDown();
            }
        }

        @Override // b.n.b.c
        protected void i(D d2) {
            try {
                a.this.z(this, d2);
            } finally {
                this.l.countDown();
            }
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // b.n.b.c
        /* JADX INFO: renamed from: n, reason: merged with bridge method [inline-methods] */
        public D b(Void... voidArr) {
            try {
                return (D) a.this.D();
            } catch (d e2) {
                if (f()) {
                    return null;
                }
                throw e2;
            }
        }

        @Override // java.lang.Runnable
        public void run() {
            this.m = false;
            a.this.A();
        }
    }

    public a(Context context) {
        this(context, c.f3390d);
    }

    void A() {
        if (this.l != null || this.k == null) {
            return;
        }
        if (this.k.m) {
            this.k.m = false;
            this.o.removeCallbacks(this.k);
        }
        if (this.m <= 0 || SystemClock.uptimeMillis() >= this.n + this.m) {
            this.k.c(this.j, null);
        } else {
            this.k.m = true;
            this.o.postAtTime(this.k, this.n + this.m);
        }
    }

    public abstract D B();

    public void C(D d2) {
    }

    protected D D() {
        return B();
    }

    @Override // b.n.b.b
    @Deprecated
    public void g(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        super.g(str, fileDescriptor, printWriter, strArr);
        if (this.k != null) {
            printWriter.print(str);
            printWriter.print("mTask=");
            printWriter.print(this.k);
            printWriter.print(" waiting=");
            printWriter.println(this.k.m);
        }
        if (this.l != null) {
            printWriter.print(str);
            printWriter.print("mCancellingTask=");
            printWriter.print(this.l);
            printWriter.print(" waiting=");
            printWriter.println(this.l.m);
        }
        if (this.m != 0) {
            printWriter.print(str);
            printWriter.print("mUpdateThrottle=");
            i.c(this.m, printWriter);
            printWriter.print(" mLastLoadCompleteTime=");
            i.b(this.n, SystemClock.uptimeMillis(), printWriter);
            printWriter.println();
        }
    }

    @Override // b.n.b.b
    protected boolean l() {
        if (this.k == null) {
            return false;
        }
        if (!this.f3383e) {
            this.f3386h = true;
        }
        if (this.l != null) {
            if (this.k.m) {
                this.k.m = false;
                this.o.removeCallbacks(this.k);
            }
            this.k = null;
            return false;
        }
        if (this.k.m) {
            this.k.m = false;
            this.o.removeCallbacks(this.k);
            this.k = null;
            return false;
        }
        boolean zA = this.k.a(false);
        if (zA) {
            this.l = this.k;
            x();
        }
        this.k = null;
        return zA;
    }

    @Override // b.n.b.b
    protected void n() {
        super.n();
        b();
        this.k = new RunnableC0067a();
        A();
    }

    public void x() {
    }

    void y(a<D>.RunnableC0067a runnableC0067a, D d2) {
        C(d2);
        if (this.l == runnableC0067a) {
            t();
            this.n = SystemClock.uptimeMillis();
            this.l = null;
            e();
            A();
        }
    }

    void z(a<D>.RunnableC0067a runnableC0067a, D d2) {
        if (this.k != runnableC0067a) {
            y(runnableC0067a, d2);
            return;
        }
        if (j()) {
            C(d2);
            return;
        }
        c();
        this.n = SystemClock.uptimeMillis();
        this.k = null;
        f(d2);
    }

    private a(Context context, Executor executor) {
        super(context);
        this.n = -10000L;
        this.j = executor;
    }
}
