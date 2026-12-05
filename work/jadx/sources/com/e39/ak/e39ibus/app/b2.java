package com.e39.ak.e39ibus.app;

import android.os.CountDownTimer;
import java.util.Objects;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: compiled from: MIDRequests.java */
/* JADX INFO: loaded from: classes.dex */
public class b2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static Timer f4868a = null;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    static boolean f4869b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    static boolean f4870c = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    static int f4871d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    static boolean f4872e = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    static TimerTask f4873f = null;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    static boolean f4874g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    static boolean f4875h = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    static String f4876i = "00:00";
    static String j = "00:00";
    static boolean k = false;
    static int l;
    static long m;
    static CountDownTimer n = new a(100, 100);
    int o = 1;
    boolean p = false;
    String[] q = new String[6];
    String r = "";
    int s = 0;
    boolean t;
    boolean u;
    boolean v;
    boolean w;
    boolean x;
    boolean y;

    /* JADX INFO: compiled from: MIDRequests.java */
    class a extends CountDownTimer {
        a(long j, long j2) {
            super(j, j2);
        }

        @Override // android.os.CountDownTimer
        public void onFinish() {
            if (b2.l <= 0) {
                b2.l = 1;
            }
            UsbService.w(o1.l0(new int[]{192, 4, 128, 34, b2.l - 1, 0}), false);
        }

        @Override // android.os.CountDownTimer
        public void onTick(long j) {
        }
    }

    /* JADX INFO: compiled from: MIDRequests.java */
    class b extends TimerTask {
        b() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            b2.this.h();
            try {
                Thread.sleep(500L);
            } catch (InterruptedException e2) {
                e2.printStackTrace();
            }
            b2.this.i();
            try {
                Thread.sleep(500L);
            } catch (InterruptedException e3) {
                e3.printStackTrace();
            }
            b2.this.l();
            try {
                Thread.sleep(500L);
            } catch (InterruptedException e4) {
                e4.printStackTrace();
            }
            b2.this.g();
        }
    }

    static void b(int i2) {
        UsbService.w(o1.l0(new int[]{192, 4, i2, 34, 0, 0}), true);
        m = System.currentTimeMillis();
    }

    void a() {
        UsbService.w(new int[]{192, 4, 191, 2, 1, 120}, false);
    }

    public String c(int[] iArr, String str) {
        int length;
        boolean z;
        int i2 = 0;
        while (true) {
            if (i2 >= iArr.length) {
                length = 13;
                z = false;
                break;
            }
            if (iArr[i2] == 3) {
                length = i2 + 1;
                z = true;
                break;
            }
            i2++;
        }
        StringBuilder sb = new StringBuilder();
        if (Objects.equals(str, "Consumption1")) {
            int i3 = length + 3;
            for (int i4 = length; i4 <= i3; i4++) {
                try {
                    sb.append((char) Integer.parseInt(Integer.toHexString(iArr[i4]), 16));
                } catch (ArrayIndexOutOfBoundsException e2) {
                    e2.printStackTrace();
                }
            }
            o1.C = sb.toString().replaceAll("[^\\d.+-]", "");
            this.t = false;
        }
        if (Objects.equals(str, "Consumption2")) {
            int i5 = length + 3;
            for (int i6 = length; i6 <= i5; i6++) {
                try {
                    sb.append((char) Integer.parseInt(Integer.toHexString(iArr[i6]), 16));
                } catch (ArrayIndexOutOfBoundsException e3) {
                    e3.printStackTrace();
                }
            }
            o1.D = sb.toString();
            this.u = false;
        }
        if (Objects.equals(str, "Range")) {
            int i7 = length + 2;
            for (int i8 = length; i8 <= i7; i8++) {
                try {
                    sb.append((char) Integer.parseInt(Integer.toHexString(iArr[i8]), 16));
                } catch (ArrayIndexOutOfBoundsException e4) {
                    e4.printStackTrace();
                }
            }
            o1.F = sb.toString().replaceAll("[^\\d.+-]", "");
            this.v = false;
        }
        if (Objects.equals(str, "AVGSpeed")) {
            int i9 = length + 3;
            for (int i10 = length; i10 <= i9; i10++) {
                try {
                    sb.append((char) Integer.parseInt(Integer.toHexString(iArr[i10]), 16));
                } catch (ArrayIndexOutOfBoundsException e5) {
                    e5.printStackTrace();
                }
            }
            o1.E = sb.toString().replaceAll("[^\\d.+-]", "");
            this.w = false;
        }
        if (Objects.equals(str, "Timer1") || Objects.equals(str, "Timer2")) {
            if (!z) {
                length = 14;
            }
            if (iArr[3] == 36) {
                length = iArr.length - 8;
            }
            int length2 = iArr.length - 1;
            while (length <= length2) {
                try {
                    sb.append((char) Integer.parseInt(Integer.toHexString(iArr[length]), 16));
                } catch (ArrayIndexOutOfBoundsException e6) {
                    e6.printStackTrace();
                }
                length++;
            }
        }
        String strReplaceAll = sb.toString().replaceAll("[^\\d.+:-]", "");
        return !Objects.equals(o1.S0, "en") ? strReplaceAll.replace(".", ",") : strReplaceAll;
    }

    void d(int i2) {
        int[] iArr;
        int i3;
        int i4;
        if (f4872e) {
            iArr = new int[]{192, 6, 128, 49, 1, 32, 0, 0};
            if (f4869b) {
                iArr[4] = 2;
            }
        } else {
            iArr = new int[]{192, 6, 91, 49, 0, 0, 0, 0};
        }
        int i5 = this.o;
        if (i5 == 1) {
            if (k) {
                iArr[2] = 128;
                iArr[4] = 3;
            } else if (i2 == 11 || !((i4 = o1.T0) == 1 || i4 == 3)) {
                iArr[2] = 128;
                iArr[4] = 2;
            } else {
                iArr[4] = 7;
            }
        } else if (i5 == 2) {
            if (k) {
                int i6 = o1.T0;
                if (i6 == 1 || i6 == 3) {
                    iArr[4] = 3;
                } else {
                    iArr[4] = 4;
                }
                iArr[2] = 128;
            } else if (i2 == 11 || !((i3 = o1.T0) == 1 || i3 == 3)) {
                iArr[2] = 128;
                iArr[4] = 2;
            } else {
                iArr[4] = 7;
            }
        } else if (i5 == 15) {
            if (k) {
                iArr[5] = 0;
                iArr[4] = 9;
            } else if (i2 == 11) {
                int i7 = o1.T0;
                if (i7 == 1 || i7 == 3) {
                    iArr[4] = 9;
                } else {
                    iArr[5] = 0;
                    iArr[4] = 2;
                }
            } else {
                int i8 = o1.T0;
                if (i8 == 1 || i8 == 3) {
                    iArr[4] = 7;
                } else {
                    iArr[4] = 2;
                }
            }
        } else if (i5 == 16) {
            if (k) {
                iArr[4] = 12;
                iArr[5] = 0;
            } else if (i2 == 11) {
                int i9 = o1.T0;
                if (i9 == 1 || i9 == 3) {
                    iArr[4] = 12;
                } else {
                    iArr[5] = 0;
                    iArr[4] = 2;
                }
            } else {
                int i10 = o1.T0;
                if (i10 == 1 || i10 == 3) {
                    iArr[4] = 7;
                } else {
                    iArr[4] = 2;
                }
            }
        }
        if (i2 == 11) {
            k = !k;
        }
        iArr[6] = i2;
        UsbService.w(o1.l0(iArr), false);
        try {
            Thread.sleep(300L);
        } catch (InterruptedException e2) {
            e2.printStackTrace();
        }
        int i11 = iArr[6] + 64;
        iArr[6] = i11;
        iArr[6] = i11;
        UsbService.w(o1.l0(iArr), false);
    }

    public int[] e(int i2, boolean z) {
        if (i2 == 11) {
            k = !k;
        }
        int[] iArr = !f4872e ? new int[]{192, 6, 91, 49, 7, 0, 0, 0} : new int[]{192, 6, 128, 49, 1, 32, 0, 0};
        if (f4870c && k) {
            iArr[4] = 8;
        }
        if (f4874g && k) {
            iArr[4] = 9;
        }
        if (f4875h && k) {
            iArr[4] = 12;
        }
        iArr[6] = i2;
        if (z) {
            int i3 = iArr[6] + 64;
            iArr[6] = i3;
            iArr[6] = i3;
        }
        return o1.l0(iArr);
    }

    public void f() {
        UsbService.w(e(11, false), false);
    }

    public void g() {
        this.w = true;
        UsbService.w(e(6, false), false);
    }

    public void h() {
        this.t = true;
        UsbService.w(e(0, false), false);
    }

    public void i() {
        this.u = true;
        UsbService.w(e(1, false), false);
    }

    public void j() {
        UsbService.w(e(8, false), false);
    }

    int[] k() {
        f4871d = 0;
        f4869b = false;
        return new int[]{192, 6, 255, 32, 16, 224, 192, 41};
    }

    void l() {
        this.v = true;
        UsbService.w(e(2, false), false);
    }

    void m() {
        this.x = true;
        d(4);
    }

    void n() {
        this.y = true;
        d(5);
    }

    int[] o() {
        f4869b = true;
        return o1.l0(new int[]{192, 6, 255, 32, 8, 224, 192, 0});
    }

    public void p(String str) {
        UsbService.w(k(), false);
        try {
            Thread.sleep(400L);
        } catch (InterruptedException e2) {
            e2.printStackTrace();
        }
        f4870c = true;
        j();
        try {
            Thread.sleep(400L);
        } catch (InterruptedException e3) {
            e3.printStackTrace();
        }
        f();
        try {
            Thread.sleep(400L);
        } catch (InterruptedException e4) {
            e4.printStackTrace();
        }
        k = true;
        if (Integer.valueOf(str).intValue() > 100) {
            int iIntValue = Integer.valueOf(str.substring(0, 1)).intValue();
            if (iIntValue == 0) {
                try {
                    Thread.sleep(400L);
                } catch (InterruptedException e5) {
                    e5.printStackTrace();
                }
                UsbService.w(e(9, false), false);
                try {
                    Thread.sleep(400L);
                } catch (InterruptedException e6) {
                    e6.printStackTrace();
                }
                UsbService.w(e(9, true), false);
            } else {
                try {
                    Thread.sleep(400L);
                } catch (InterruptedException e7) {
                    e7.printStackTrace();
                }
                int i2 = iIntValue - 1;
                UsbService.w(e(i2, false), false);
                try {
                    Thread.sleep(400L);
                } catch (InterruptedException e8) {
                    e8.printStackTrace();
                }
                UsbService.w(e(i2, true), false);
            }
        }
        if (Integer.valueOf(str).intValue() > 10) {
            int iIntValue2 = Integer.valueOf(str.substring(str.length() - 2, str.length() - 1)).intValue();
            if (iIntValue2 == 0) {
                try {
                    Thread.sleep(300L);
                } catch (InterruptedException e9) {
                    e9.printStackTrace();
                }
                UsbService.w(e(9, false), false);
                try {
                    Thread.sleep(300L);
                } catch (InterruptedException e10) {
                    e10.printStackTrace();
                }
                UsbService.w(e(9, true), false);
            } else {
                try {
                    Thread.sleep(300L);
                } catch (InterruptedException e11) {
                    e11.printStackTrace();
                }
                int i3 = iIntValue2 - 1;
                UsbService.w(e(i3, false), false);
                try {
                    Thread.sleep(300L);
                } catch (InterruptedException e12) {
                    e12.printStackTrace();
                }
                UsbService.w(e(i3, true), false);
            }
        }
        int iIntValue3 = Integer.valueOf(str.substring(str.length() - 1, str.length())).intValue();
        if (iIntValue3 == 0) {
            try {
                Thread.sleep(300L);
            } catch (InterruptedException e13) {
                e13.printStackTrace();
            }
            UsbService.w(e(9, false), false);
            try {
                Thread.sleep(300L);
            } catch (InterruptedException e14) {
                e14.printStackTrace();
            }
            UsbService.w(e(9, true), false);
        } else {
            try {
                Thread.sleep(300L);
            } catch (InterruptedException e15) {
                e15.printStackTrace();
            }
            int i4 = iIntValue3 - 1;
            UsbService.w(e(i4, false), false);
            try {
                Thread.sleep(300L);
            } catch (InterruptedException e16) {
                e16.printStackTrace();
            }
            UsbService.w(e(i4, true), false);
        }
        f();
        k = false;
        f4870c = false;
    }

    int[] q() {
        f4868a = new Timer();
        b bVar = new b();
        f4873f = bVar;
        f4868a.scheduleAtFixedRate(bVar, 500L, 5000L);
        return k();
    }

    void r() {
        f4871d = 1;
        a();
        try {
            Thread.sleep(300L);
        } catch (InterruptedException e2) {
            e2.printStackTrace();
        }
        UsbService.w(o(), false);
        try {
            Thread.sleep(300L);
        } catch (InterruptedException e3) {
            e3.printStackTrace();
        }
        UsbService.w(o(), false);
        try {
            Thread.sleep(300L);
        } catch (InterruptedException e4) {
            e4.printStackTrace();
        }
        f4869b = true;
    }

    public void s() {
        f4871d = 0;
        a();
        try {
            Thread.sleep(300L);
        } catch (InterruptedException e2) {
            e2.printStackTrace();
        }
        if (this.p) {
            return;
        }
        this.p = true;
        UsbService.w(q(), false);
    }

    public void t() {
        f4868a.cancel();
        f4868a.purge();
        this.p = false;
    }
}
