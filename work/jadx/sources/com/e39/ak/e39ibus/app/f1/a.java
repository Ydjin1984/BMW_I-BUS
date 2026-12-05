package com.e39.ak.e39ibus.app.f1;

import android.util.Log;
import com.e39.ak.e39ibus.app.MainActivity;
import com.e39.ak.e39ibus.app.UsbService;
import com.e39.ak.e39ibus.app.o1;
import com.e39.ak.e39ibus.app.x0;

/* JADX INFO: compiled from: DSP_IBUS.java */
/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static boolean f5055a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static boolean f5056b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static int[] f5057c = {63, 3, 106, 0, 86};

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static int[] f5058d = {104, 4, 106, 54, 161, 0};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static int[] f5059e = {104, 4, 106, 54, 160, 0};

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static int f5060f = 5;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static int f5061g = 30;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static int f5062h = 0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static boolean f5063i = false;
    public static boolean j = false;
    public static int[] k = {59, 4, 106, 52, 40, 73};
    public static int[] l = {59, 4, 106, 52, 41, 72};
    public static int[] m = {59, 4, 106, 52, 42, 75};
    public static int[] n = {59, 4, 106, 52, 43, 74};
    public static int[] o = {59, 4, 106, 52, 44, 77};
    public static int[] p = {59, 4, 106, 52, 45, 76};
    public static int[] q = {59, 4, 106, 52, 46, 79};
    public static boolean r = false;
    public static int s = 0;
    public static boolean t = false;
    public static boolean u = false;
    static int[] v = {63, 5, 106, 27, 1, 1, 75};
    static int[] w = {104, 4, 106, 54, 48, 0};
    static int[] x = {104, 4, 106, 54, 226, 210};
    static int[] y = {104, 4, 106, 54, 175, 159};
    static int z = -1;
    static boolean A = false;

    public static void a() {
        Log.i(d.a.a.a.a(3269215659390861605L), d.a.a.a.a(3269215599261319461L));
        String string = MainActivity.y.getString(d.a.a.a.a(3269215534836810021L), d.a.a.a.a(3269215504772038949L));
        int i2 = 0;
        while (!u && i2 < 3) {
            long jCurrentTimeMillis = System.currentTimeMillis();
            int i3 = o1.T0;
            if (i3 == 1 || i3 == 3) {
                o1.h1(104, 106);
            } else {
                o1.h1(59, 106);
            }
            i2++;
            while (300 + jCurrentTimeMillis > System.currentTimeMillis()) {
            }
        }
        if (!r) {
            r = true;
            UsbService.w(y, false);
            try {
                Thread.sleep(30L);
            } catch (InterruptedException e2) {
                e2.printStackTrace();
            }
            UsbService.w(o(MainActivity.y.getInt(d.a.a.a.a(3269215461822365989L), 15)), false);
            try {
                Thread.sleep(30L);
            } catch (InterruptedException e3) {
                e3.printStackTrace();
            }
            UsbService.w(l(MainActivity.y.getInt(d.a.a.a.a(3269215453232431397L), 15)), false);
            try {
                Thread.sleep(30L);
            } catch (InterruptedException e4) {
                e4.printStackTrace();
            }
            UsbService.w(q(MainActivity.y.getInt(d.a.a.a.a(3269215418872693029L), 15)), false);
            try {
                Thread.sleep(30L);
            } catch (InterruptedException e5) {
                e5.printStackTrace();
            }
            UsbService.w(m(MainActivity.y.getInt(d.a.a.a.a(3269215388807921957L), 15)), false);
            try {
                Thread.sleep(30L);
            } catch (InterruptedException e6) {
                e6.printStackTrace();
            }
            UsbService.w(k, false);
            try {
                Thread.sleep(30L);
            } catch (InterruptedException e7) {
                e7.printStackTrace();
            }
            UsbService.w(w, false);
            try {
                Thread.sleep(30L);
            } catch (InterruptedException e8) {
                e8.printStackTrace();
            }
            UsbService.w(x, false);
            try {
                Thread.sleep(30L);
            } catch (InterruptedException e9) {
                e9.printStackTrace();
            }
            UsbService.w(y, false);
            try {
                Thread.sleep(30L);
            } catch (InterruptedException e10) {
                e10.printStackTrace();
            }
            if (string.equals(d.a.a.a.a(3269215367333085477L))) {
                UsbService.w(d(f5058d), false);
            } else if (string.equals(d.a.a.a.a(3269215324383412517L))) {
                UsbService.w(d(f5059e), false);
            }
            try {
                Thread.sleep(30L);
            } catch (InterruptedException e11) {
                e11.printStackTrace();
            }
            c(0);
            try {
                Thread.sleep(30L);
            } catch (InterruptedException e12) {
                e12.printStackTrace();
            }
            if (string.equals(d.a.a.a.a(3269215311498510629L))) {
                new x0().m();
            }
        }
        j = true;
        r = false;
    }

    public static int[] b(int i2, boolean z2) {
        if (z2) {
            Log.i(d.a.a.a.a(3269215835484520741L), d.a.a.a.a(3269215775354978597L) + i2);
        } else {
            Log.i(d.a.a.a.a(3269215749585174821L), d.a.a.a.a(3269215689455632677L) + i2);
        }
        int i3 = 17;
        switch (i2) {
            case 0:
                i3 = 1;
                break;
            case 2:
                i3 = 33;
                break;
            case 3:
                i3 = 49;
                break;
            case 4:
                i3 = 65;
                break;
            case 5:
                i3 = 81;
                break;
            case 6:
                i3 = 97;
                break;
            case 7:
                i3 = 113;
                break;
            case 8:
                i3 = 129;
                break;
            case 9:
                i3 = 145;
                break;
            case 10:
                i3 = 161;
                break;
            case 11:
                i3 = 177;
                break;
            case 12:
                i3 = 193;
                break;
            case 13:
                i3 = 209;
                break;
            case 14:
                i3 = 225;
                break;
            case 15:
                i3 = 241;
                break;
        }
        if (z2) {
            i3++;
        }
        return d(new int[]{104, 4, 106, 50, i3, 0});
    }

    public static void c(int i2) {
        f5062h = i2;
        System.out.println(f5062h + d.a.a.a.a(3269217192694186277L) + f5061g);
        int i3 = f5061g;
        if (i3 - i2 >= 5 || i2 - i3 >= 5) {
            if (f5062h < i3) {
                while (f5062h < f5061g) {
                    try {
                        Thread.sleep(30L);
                    } catch (InterruptedException e2) {
                        e2.printStackTrace();
                    }
                    UsbService.w(b(5, false), false);
                    f5062h += 5;
                    System.out.println(d.a.a.a.a(3269217175514317093L) + f5062h);
                }
            } else {
                while (f5062h > f5061g) {
                    try {
                        Thread.sleep(30L);
                    } catch (InterruptedException e3) {
                        e3.printStackTrace();
                    }
                    UsbService.w(b(5, true), false);
                    f5062h -= 5;
                    System.out.println(d.a.a.a.a(3269217098204905765L) + f5062h);
                }
            }
        }
        int i4 = f5062h;
        int i5 = f5061g;
        if (i4 < i5) {
            int i6 = i5 - i4;
            UsbService.w(b(i6, false), false);
            f5062h += i6;
            System.out.println(d.a.a.a.a(3269217055255232805L) + f5062h);
        }
        int i7 = f5062h;
        int i8 = f5061g;
        if (i7 > i8) {
            int i9 = i7 - i8;
            UsbService.w(b(i9, true), false);
            f5062h -= i9;
            System.out.println(d.a.a.a.a(3269216977945821477L) + f5062h);
        }
    }

    public static int[] d(int[] iArr) {
        int i2 = 0;
        if (iArr[iArr.length - 1] != 0) {
            iArr[iArr.length - 1] = 0;
        }
        int i3 = iArr[0];
        while (i2 < iArr.length - 1) {
            i2++;
            i3 ^= iArr[i2];
        }
        iArr[iArr.length - 1] = i3;
        return iArr;
    }

    public static int[] e(int i2) {
        int i3;
        switch (i2) {
            case 0:
                i3 = 218;
                break;
            case 5:
                i3 = 217;
                break;
            case 10:
                i3 = 216;
                break;
            case 15:
                i3 = 215;
                break;
            case 20:
                i3 = 214;
                break;
            case 25:
                i3 = 213;
                break;
            case 30:
                i3 = 212;
                break;
            case 35:
                i3 = 211;
                break;
            case 40:
                i3 = 210;
                break;
            case 45:
                i3 = 209;
                break;
            case 50:
                i3 = 192;
                break;
            case 55:
                i3 = 193;
                break;
            case 60:
                i3 = 194;
                break;
            case 65:
                i3 = 195;
                break;
            case 70:
                i3 = 196;
                break;
            case 75:
                i3 = 197;
                break;
            case 80:
                i3 = 198;
                break;
            case 85:
                i3 = 199;
                break;
            case 90:
                i3 = 200;
                break;
            case 95:
                i3 = 201;
                break;
            case 100:
                i3 = 202;
                break;
            default:
                i3 = 0;
                break;
        }
        return d(new int[]{59, 5, 106, 52, 20, i3, 0});
    }

    public static int[] f(int i2) {
        int i3;
        switch (i2) {
            case 0:
                i3 = 122;
                break;
            case 5:
                i3 = 121;
                break;
            case 10:
                i3 = 120;
                break;
            case 15:
                i3 = 119;
                break;
            case 20:
                i3 = 118;
                break;
            case 25:
                i3 = 117;
                break;
            case 30:
                i3 = 116;
                break;
            case 35:
                i3 = 115;
                break;
            case 40:
                i3 = 114;
                break;
            case 45:
                i3 = 113;
                break;
            case 50:
                i3 = 96;
                break;
            case 55:
                i3 = 97;
                break;
            case 60:
                i3 = 98;
                break;
            case 65:
                i3 = 99;
                break;
            case 70:
                i3 = 100;
                break;
            case 75:
                i3 = 101;
                break;
            case 80:
                i3 = 102;
                break;
            case 85:
                i3 = 103;
                break;
            case 90:
                i3 = 104;
                break;
            case 95:
                i3 = 105;
                break;
            case 100:
                i3 = 106;
                break;
            default:
                i3 = 0;
                break;
        }
        return d(new int[]{59, 5, 106, 52, 20, i3, 0});
    }

    public static int[] g(int i2) {
        int i3;
        switch (i2) {
            case 0:
                i3 = 58;
                break;
            case 5:
                i3 = 57;
                break;
            case 10:
                i3 = 56;
                break;
            case 15:
                i3 = 55;
                break;
            case 20:
                i3 = 54;
                break;
            case 25:
                i3 = 53;
                break;
            case 30:
                i3 = 52;
                break;
            case 35:
                i3 = 51;
                break;
            case 40:
                i3 = 50;
                break;
            case 45:
                i3 = 49;
                break;
            case 50:
                i3 = 32;
                break;
            case 55:
                i3 = 33;
                break;
            case 60:
                i3 = 34;
                break;
            case 65:
                i3 = 35;
                break;
            case 70:
                i3 = 36;
                break;
            case 75:
                i3 = 37;
                break;
            case 80:
                i3 = 38;
                break;
            case 85:
                i3 = 39;
                break;
            case 90:
                i3 = 40;
                break;
            case 95:
                i3 = 41;
                break;
            case 100:
                i3 = 42;
                break;
            default:
                i3 = 0;
                break;
        }
        return d(new int[]{59, 5, 106, 52, 20, i3, 0});
    }

    public static int[] h(int i2) {
        int i3;
        switch (i2) {
            case 0:
                i3 = 154;
                break;
            case 5:
                i3 = 153;
                break;
            case 10:
                i3 = 152;
                break;
            case 15:
                i3 = 151;
                break;
            case 20:
                i3 = 150;
                break;
            case 25:
                i3 = 149;
                break;
            case 30:
                i3 = 148;
                break;
            case 35:
                i3 = 147;
                break;
            case 40:
                i3 = 146;
                break;
            case 45:
                i3 = 145;
                break;
            case 50:
                i3 = 128;
                break;
            case 55:
                i3 = 129;
                break;
            case 60:
                i3 = 130;
                break;
            case 65:
                i3 = 131;
                break;
            case 70:
                i3 = 132;
                break;
            case 75:
                i3 = 133;
                break;
            case 80:
                i3 = 134;
                break;
            case 85:
                i3 = 135;
                break;
            case 90:
                i3 = 136;
                break;
            case 95:
                i3 = 137;
                break;
            case 100:
                i3 = 138;
                break;
            default:
                i3 = 0;
                break;
        }
        return d(new int[]{59, 5, 106, 52, 20, i3, 0});
    }

    public static int[] i(int i2) {
        int i3;
        switch (i2) {
            case 0:
                i3 = 90;
                break;
            case 5:
                i3 = 89;
                break;
            case 10:
                i3 = 88;
                break;
            case 15:
                i3 = 87;
                break;
            case 20:
                i3 = 86;
                break;
            case 25:
                i3 = 85;
                break;
            case 30:
                i3 = 84;
                break;
            case 35:
                i3 = 83;
                break;
            case 40:
                i3 = 82;
                break;
            case 45:
                i3 = 81;
                break;
            case 50:
                i3 = 64;
                break;
            case 55:
                i3 = 65;
                break;
            case 60:
                i3 = 66;
                break;
            case 65:
                i3 = 67;
                break;
            case 70:
                i3 = 68;
                break;
            case 75:
                i3 = 69;
                break;
            case 80:
                i3 = 70;
                break;
            case 85:
                i3 = 71;
                break;
            case 90:
                i3 = 72;
                break;
            case 95:
                i3 = 73;
                break;
            case 100:
                i3 = 74;
                break;
            default:
                i3 = 0;
                break;
        }
        return d(new int[]{59, 5, 106, 52, 20, i3, 0});
    }

    public static int[] j(int i2) {
        int i3;
        switch (i2) {
            case 0:
                i3 = 186;
                break;
            case 5:
                i3 = 185;
                break;
            case 10:
                i3 = 184;
                break;
            case 15:
                i3 = 183;
                break;
            case 20:
                i3 = 182;
                break;
            case 25:
                i3 = 181;
                break;
            case 30:
                i3 = 180;
                break;
            case 35:
                i3 = 179;
                break;
            case 40:
                i3 = 178;
                break;
            case 45:
                i3 = 177;
                break;
            case 50:
                i3 = 160;
                break;
            case 55:
                i3 = 161;
                break;
            case 60:
                i3 = 162;
                break;
            case 65:
                i3 = 163;
                break;
            case 70:
                i3 = 164;
                break;
            case 75:
                i3 = 165;
                break;
            case 80:
                i3 = 166;
                break;
            case 85:
                i3 = 167;
                break;
            case 90:
                i3 = 168;
                break;
            case 95:
                i3 = 169;
                break;
            case 100:
                i3 = 170;
                break;
            default:
                i3 = 0;
                break;
        }
        return d(new int[]{59, 5, 106, 52, 20, i3, 0});
    }

    public static int[] k(int i2) {
        int i3;
        switch (i2) {
            case 0:
                i3 = 26;
                break;
            case 5:
                i3 = 25;
                break;
            case 10:
                i3 = 24;
                break;
            case 15:
                i3 = 23;
                break;
            case 20:
                i3 = 22;
                break;
            case 25:
                i3 = 21;
                break;
            case 30:
                i3 = 20;
                break;
            case 35:
                i3 = 19;
                break;
            case 40:
                i3 = 18;
                break;
            case 45:
                i3 = 17;
                break;
            case 50:
            default:
                i3 = 0;
                break;
            case 55:
                i3 = 1;
                break;
            case 60:
                i3 = 2;
                break;
            case 65:
                i3 = 3;
                break;
            case 70:
                i3 = 4;
                break;
            case 75:
                i3 = 5;
                break;
            case 80:
                i3 = 6;
                break;
            case 85:
                i3 = 7;
                break;
            case 90:
                i3 = 8;
                break;
            case 95:
                i3 = 9;
                break;
            case 100:
                i3 = 10;
                break;
        }
        return d(new int[]{59, 5, 106, 52, 20, i3, 0});
    }

    public static int[] l(int i2) {
        int i3 = 64;
        switch (i2) {
            case 0:
                i3 = 79;
                break;
            case 1:
                i3 = 78;
                break;
            case 2:
                i3 = 77;
                break;
            case 3:
                i3 = 76;
                break;
            case 4:
                i3 = 75;
                break;
            case 5:
                i3 = 74;
                break;
            case 6:
                i3 = 73;
                break;
            case 7:
                i3 = 72;
                break;
            case 8:
                i3 = 71;
                break;
            case 9:
                i3 = 70;
                break;
            case 10:
                i3 = 69;
                break;
            case 11:
                i3 = 68;
                break;
            case 12:
                i3 = 67;
                break;
            case 13:
                i3 = 66;
                break;
            case 14:
                i3 = 65;
                break;
            case 16:
                i3 = 81;
                break;
            case 17:
                i3 = 82;
                break;
            case 18:
                i3 = 83;
                break;
            case 19:
                i3 = 84;
                break;
            case 20:
                i3 = 85;
                break;
            case 21:
                i3 = 86;
                break;
            case 22:
                i3 = 87;
                break;
            case 23:
                i3 = 88;
                break;
            case 24:
                i3 = 89;
                break;
            case 25:
                i3 = 90;
                break;
            case 26:
                i3 = 91;
                break;
            case 27:
                i3 = 92;
                break;
            case 28:
                i3 = 93;
                break;
            case 29:
                i3 = 94;
                break;
            case 30:
                i3 = 95;
                break;
        }
        return d(new int[]{104, 4, 106, 54, i3, 0});
    }

    public static int[] m(int i2) {
        int i3 = 96;
        switch (i2) {
            case 0:
                i3 = 127;
                break;
            case 1:
                i3 = 126;
                break;
            case 2:
                i3 = 125;
                break;
            case 3:
                i3 = 124;
                break;
            case 4:
                i3 = 123;
                break;
            case 5:
                i3 = 122;
                break;
            case 6:
                i3 = 121;
                break;
            case 7:
                i3 = 120;
                break;
            case 8:
                i3 = 119;
                break;
            case 9:
                i3 = 118;
                break;
            case 10:
                i3 = 117;
                break;
            case 11:
                i3 = 116;
                break;
            case 12:
                i3 = 115;
                break;
            case 13:
                i3 = 114;
                break;
            case 14:
                i3 = 113;
                break;
            case 16:
                i3 = 97;
                break;
            case 17:
                i3 = 98;
                break;
            case 18:
                i3 = 99;
                break;
            case 19:
                i3 = 100;
                break;
            case 20:
                i3 = 101;
                break;
            case 21:
                i3 = 102;
                break;
            case 22:
                i3 = 103;
                break;
            case 23:
                i3 = 104;
                break;
            case 24:
                i3 = 105;
                break;
            case 25:
                i3 = 106;
                break;
            case 26:
                i3 = 107;
                break;
            case 27:
                i3 = 108;
                break;
            case 28:
                i3 = 109;
                break;
            case 29:
                i3 = 110;
                break;
            case 30:
                i3 = 111;
                break;
        }
        return d(new int[]{104, 4, 106, 54, i3, 0});
    }

    public static int[] n(int i2) {
        int i3 = 36;
        switch (i2) {
            case 0:
                i3 = 32;
                break;
            case 1:
                i3 = 33;
                break;
            case 2:
                i3 = 34;
                break;
            case 3:
                i3 = 35;
                break;
            case 5:
                i3 = 37;
                break;
            case 6:
                i3 = 38;
                break;
            case 7:
                i3 = 39;
                break;
        }
        return d(new int[]{59, 5, 106, 52, 148, i3, 0});
    }

    public static int[] o(int i2) {
        int i3 = 128;
        switch (i2) {
            case 0:
                i3 = 159;
                break;
            case 1:
                i3 = 158;
                break;
            case 2:
                i3 = 157;
                break;
            case 3:
                i3 = 156;
                break;
            case 4:
                i3 = 155;
                break;
            case 5:
                i3 = 154;
                break;
            case 6:
                i3 = 153;
                break;
            case 7:
                i3 = 152;
                break;
            case 8:
                i3 = 151;
                break;
            case 9:
                i3 = 150;
                break;
            case 10:
                i3 = 149;
                break;
            case 11:
                i3 = 148;
                break;
            case 12:
                i3 = 147;
                break;
            case 13:
                i3 = 146;
                break;
            case 14:
                i3 = 145;
                break;
            case 16:
                i3 = 129;
                break;
            case 17:
                i3 = 130;
                break;
            case 18:
                i3 = 131;
                break;
            case 19:
                i3 = 132;
                break;
            case 20:
                i3 = 133;
                break;
            case 21:
                i3 = 134;
                break;
            case 22:
                i3 = 135;
                break;
            case 23:
                i3 = 136;
                break;
            case 24:
                i3 = 137;
                break;
            case 25:
                i3 = 138;
                break;
            case 26:
                i3 = 139;
                break;
            case 27:
                i3 = 140;
                break;
            case 28:
                i3 = 141;
                break;
            case 29:
                i3 = 142;
                break;
            case 30:
                i3 = 143;
                break;
        }
        return d(new int[]{104, 4, 106, 54, i3, 0});
    }

    public static int[] p(int i2) {
        int i3;
        switch (i2) {
            case 0:
                i3 = 0;
                break;
            case 1:
                i3 = 1;
                break;
            case 2:
                i3 = 2;
                break;
            case 3:
                i3 = 3;
                break;
            case 4:
            default:
                i3 = 4;
                break;
            case 5:
                i3 = 5;
                break;
            case 6:
                i3 = 6;
                break;
            case 7:
                i3 = 7;
                break;
        }
        return d(new int[]{59, 5, 106, 52, 148, i3, 0});
    }

    public static int[] q(int i2) {
        int i3 = 192;
        switch (i2) {
            case 0:
                i3 = 223;
                break;
            case 1:
                i3 = 222;
                break;
            case 2:
                i3 = 221;
                break;
            case 3:
                i3 = 220;
                break;
            case 4:
                i3 = 219;
                break;
            case 5:
                i3 = 218;
                break;
            case 6:
                i3 = 217;
                break;
            case 7:
                i3 = 216;
                break;
            case 8:
                i3 = 215;
                break;
            case 9:
                i3 = 214;
                break;
            case 10:
                i3 = 213;
                break;
            case 11:
                i3 = 212;
                break;
            case 12:
                i3 = 211;
                break;
            case 13:
                i3 = 210;
                break;
            case 14:
                i3 = 209;
                break;
            case 16:
                i3 = 193;
                break;
            case 17:
                i3 = 194;
                break;
            case 18:
                i3 = 195;
                break;
            case 19:
                i3 = 196;
                break;
            case 20:
                i3 = 197;
                break;
            case 21:
                i3 = 198;
                break;
            case 22:
                i3 = 199;
                break;
            case 23:
                i3 = 200;
                break;
            case 24:
                i3 = 201;
                break;
            case 25:
                i3 = 202;
                break;
            case 26:
                i3 = 203;
                break;
            case 27:
                i3 = 204;
                break;
            case 28:
                i3 = 205;
                break;
            case 29:
                i3 = 206;
                break;
            case 30:
                i3 = 207;
                break;
        }
        return d(new int[]{104, 4, 106, 54, i3, 0});
    }
}
