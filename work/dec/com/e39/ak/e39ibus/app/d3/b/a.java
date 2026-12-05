package com.e39.ak.e39ibus.app.d3.b;

/* JADX INFO: compiled from: AbstractWorkerThread.java */
/* JADX INFO: loaded from: classes.dex */
abstract class a extends Thread {
    boolean f4993b = true;
    private volatile boolean f4994c = true;
    private volatile Thread f4995d;

    a() {
    }

    abstract void a();

    void b() {
        this.f4994c = false;
        if (this.f4995d != null) {
            this.f4995d.interrupt();
        }
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() {
        try {
            if (this.f4994c) {
                this.f4995d = Thread.currentThread();
                while (this.f4994c && !this.f4995d.isInterrupted()) {
                    a();
                }
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }
}
