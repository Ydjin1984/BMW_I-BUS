package com.google.android.material.snackbar;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import java.lang.ref.WeakReference;

/* JADX INFO: compiled from: SnackbarManager.java */
/* JADX INFO: loaded from: classes.dex */
class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static e f6876a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Object f6877b = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Handler f6878c = new Handler(Looper.getMainLooper(), new a());

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private c f6879d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private c f6880e;

    /* JADX INFO: compiled from: SnackbarManager.java */
    class a implements Handler.Callback {
        a() {
        }

        @Override // android.os.Handler.Callback
        public boolean handleMessage(Message message) {
            if (message.what != 0) {
                return false;
            }
            e.this.c((c) message.obj);
            return true;
        }
    }

    /* JADX INFO: compiled from: SnackbarManager.java */
    interface b {
        void a(int i2);
    }

    /* JADX INFO: compiled from: SnackbarManager.java */
    private static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final WeakReference<b> f6882a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f6883b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        boolean f6884c;

        boolean a(b bVar) {
            return bVar != null && this.f6882a.get() == bVar;
        }
    }

    private e() {
    }

    private boolean a(c cVar, int i2) {
        b bVar = cVar.f6882a.get();
        if (bVar == null) {
            return false;
        }
        this.f6878c.removeCallbacksAndMessages(cVar);
        bVar.a(i2);
        return true;
    }

    static e b() {
        if (f6876a == null) {
            f6876a = new e();
        }
        return f6876a;
    }

    private boolean d(b bVar) {
        c cVar = this.f6879d;
        return cVar != null && cVar.a(bVar);
    }

    private void g(c cVar) {
        int i2 = cVar.f6883b;
        if (i2 == -2) {
            return;
        }
        if (i2 <= 0) {
            i2 = i2 == -1 ? 1500 : 2750;
        }
        this.f6878c.removeCallbacksAndMessages(cVar);
        Handler handler = this.f6878c;
        handler.sendMessageDelayed(Message.obtain(handler, 0, cVar), i2);
    }

    void c(c cVar) {
        synchronized (this.f6877b) {
            if (this.f6879d == cVar || this.f6880e == cVar) {
                a(cVar, 2);
            }
        }
    }

    public void e(b bVar) {
        synchronized (this.f6877b) {
            if (d(bVar)) {
                c cVar = this.f6879d;
                if (!cVar.f6884c) {
                    cVar.f6884c = true;
                    this.f6878c.removeCallbacksAndMessages(cVar);
                }
            }
        }
    }

    public void f(b bVar) {
        synchronized (this.f6877b) {
            if (d(bVar)) {
                c cVar = this.f6879d;
                if (cVar.f6884c) {
                    cVar.f6884c = false;
                    g(cVar);
                }
            }
        }
    }
}
