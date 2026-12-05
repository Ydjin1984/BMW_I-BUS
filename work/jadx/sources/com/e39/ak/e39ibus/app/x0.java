package com.e39.ak.e39ibus.app;

import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: compiled from: CD_Changer.java */
/* JADX INFO: loaded from: classes.dex */
public class x0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static boolean f6234a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    static boolean f6235b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    boolean f6236c = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    String f6237d = "";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    int f6238e = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    int f6239f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    boolean[] f6240g = {false, false, false, false, false, false};

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    Timer f6241h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    TimerTask f6242i;

    /* JADX INFO: compiled from: CD_Changer.java */
    class a extends TimerTask {
        a() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            x0.this.g();
        }
    }

    public String a(int i2) {
        UsbService.w(o1.l0(new int[]{104, 5, 24, 56, 6, i2, 0}), false);
        return this.f6240g[i2 - 1] ? "" : "NO DISC";
    }

    public void b(int i2) {
        int i3 = 0;
        while (true) {
            boolean[] zArr = this.f6240g;
            if (i3 >= zArr.length) {
                return;
            }
            boolean z = true;
            int i4 = 1 << i3;
            if ((i2 & i4) != i4) {
                z = false;
            }
            zArr[i3] = z;
            i3++;
        }
    }

    public String c(int i2, int i3) {
        String str;
        this.f6239f = i2;
        this.f6238e = i3;
        String str2 = "CD " + String.valueOf(i2) + "-";
        int iIntValue = Integer.valueOf(Integer.toHexString(i3)).intValue();
        if (iIntValue < 10) {
            str = str2 + "0" + String.valueOf(iIntValue);
        } else {
            str = str2 + String.valueOf(iIntValue);
        }
        this.f6237d = str;
        return str;
    }

    public void d(int i2) {
        String hexString = Integer.toHexString(i2);
        if (hexString.length() == 1) {
            hexString = "0" + hexString;
        }
        if (hexString.charAt(1) == '9') {
            f6234a = true;
        } else {
            f6234a = false;
        }
        if (hexString.charAt(0) == '2') {
            this.f6236c = true;
        } else {
            this.f6236c = false;
        }
    }

    public void e() {
        UsbService.w(o1.l0(new int[]{104, 5, 24, 56, 4, 1, 0}), false);
    }

    public void f() {
        UsbService.w(o1.l0(new int[]{104, 5, 24, 56, 4, 0, 0}), false);
    }

    public void g() {
        UsbService.w(o1.l0(new int[]{104, 3, 24, 1, 0}), false);
    }

    public void h() {
        UsbService.w(o1.l0(new int[]{104, 5, 24, 56, 10, 0, 0}), false);
    }

    public void i() {
        UsbService.w(o1.l0(new int[]{104, 5, 24, 56, 2, 0, 0}), false);
    }

    public void j() {
        UsbService.w(o1.l0(new int[]{104, 5, 24, 56, 10, 1, 0}), false);
    }

    public void k() {
        UsbService.w(o1.l0(new int[]{104, 5, 24, 56, 8, 0, 0}), false);
    }

    public void l() {
        UsbService.w(o1.l0(new int[]{104, 5, 24, 56, 8, 1, 0}), false);
    }

    public void m() {
        UsbService.w(o1.l0(new int[]{104, 5, 24, 56, 3, 0, 0}), false);
    }

    public void n() {
        if (f6235b) {
            return;
        }
        this.f6241h = new Timer();
        a aVar = new a();
        this.f6242i = aVar;
        this.f6241h.scheduleAtFixedRate(aVar, 0L, 10000L);
        f6235b = true;
    }

    public void o() {
        UsbService.w(o1.l0(new int[]{104, 5, 24, 56, 0, 0, 0}), false);
    }

    public void p() {
        UsbService.w(o1.l0(new int[]{104, 5, 24, 56, 1, 0, 0}), false);
    }
}
