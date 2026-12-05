package com.e39.ak.e39ibus.app;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

/* JADX INFO: compiled from: USBReadyReceiver.java */
/* JADX INFO: loaded from: classes.dex */
public class c3 extends BroadcastReceiver {

    /* JADX INFO: compiled from: USBReadyReceiver.java */
    class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Context f4953b;

        a(Context context) {
            this.f4953b = context;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                Thread.sleep(500L);
            } catch (InterruptedException e2) {
                e2.printStackTrace();
            }
            if (UsbService.w) {
                UsbService.T = false;
                System.currentTimeMillis();
                com.e39.ak.e39ibus.app.t1.c.w();
                try {
                    Thread.sleep(100L);
                } catch (InterruptedException e3) {
                    e3.printStackTrace();
                }
                com.e39.ak.e39ibus.app.t1.c.z();
                try {
                    Thread.sleep(100L);
                } catch (InterruptedException e4) {
                    e4.printStackTrace();
                }
                com.e39.ak.e39ibus.app.t1.c.p();
            }
            b.o.a.a.b(this.f4953b).d(new Intent("com.e39.ak.e39ibus.app..connectivityservices.USB_READY"));
        }
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        if (intent.getAction().equals("com.e39.ak.e39ibus.app..connectivityservices.USB_READY_V7")) {
            new Thread(new a(context)).start();
        }
    }
}
