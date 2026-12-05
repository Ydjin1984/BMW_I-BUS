package b.g.h;

import android.os.Build;
import android.os.CancellationSignal;

/* JADX INFO: compiled from: CancellationSignal.java */
/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private boolean f3033a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private InterfaceC0048b f3034b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Object f3035c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f3036d;

    /* JADX INFO: compiled from: CancellationSignal.java */
    static class a {
        static void a(Object obj) {
            ((CancellationSignal) obj).cancel();
        }

        static CancellationSignal b() {
            return new CancellationSignal();
        }
    }

    /* JADX INFO: renamed from: b.g.h.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: CancellationSignal.java */
    public interface InterfaceC0048b {
        void a();
    }

    private void d() {
        while (this.f3036d) {
            try {
                wait();
            } catch (InterruptedException unused) {
            }
        }
    }

    public void a() {
        synchronized (this) {
            if (this.f3033a) {
                return;
            }
            this.f3033a = true;
            this.f3036d = true;
            InterfaceC0048b interfaceC0048b = this.f3034b;
            Object obj = this.f3035c;
            if (interfaceC0048b != null) {
                try {
                    interfaceC0048b.a();
                } catch (Throwable th) {
                    synchronized (this) {
                        this.f3036d = false;
                        notifyAll();
                        throw th;
                    }
                }
            }
            if (obj != null && Build.VERSION.SDK_INT >= 16) {
                a.a(obj);
            }
            synchronized (this) {
                this.f3036d = false;
                notifyAll();
            }
        }
    }

    public boolean b() {
        boolean z;
        synchronized (this) {
            z = this.f3033a;
        }
        return z;
    }

    public void c(InterfaceC0048b interfaceC0048b) {
        synchronized (this) {
            d();
            if (this.f3034b == interfaceC0048b) {
                return;
            }
            this.f3034b = interfaceC0048b;
            if (this.f3033a && interfaceC0048b != null) {
                interfaceC0048b.a();
            }
        }
    }
}
