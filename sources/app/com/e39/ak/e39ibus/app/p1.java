package com.e39.ak.e39ibus.app;

import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.os.CountDownTimer;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.preference.PreferenceManager;
import android.util.Log;
import androidx.fragment.app.Fragment;
import com.e39.ak.e39ibus.app.Widget.IBUSAppWidget;
import java.util.Arrays;
import java.util.Locale;
import java.util.Objects;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: compiled from: IBUSMessageHandling.java */
/* JADX INFO: loaded from: classes.dex */
public class p1 {
    Handler J;
    Context K;
    SharedPreferences M;
    com.e39.ak.e39ibus.app.g3.a N;
    e1 O;
    int P;
    y1 Q;
    private com.e39.ak.e39ibus.app.f3.b S;
    public static final String f5695a = "com.e39.ak.e39ibus.app.NEW_TEMP_DATA";
    public static final String f5696b = "com.e39.ak.e39ibus.app.NEW_INT_TEMP_DATA";
    public static final String f5697c = "com.e39.ak.e39ibus.app.NEW_DSP_DATA";
    public static final String f5698d = "com.e39.ak.e39ibus.app.NEW_DSP_VOLUME";
    public static final String f5699e = "com.e39.ak.e39ibus.app.NEW_DSP_EQ_DATA";
    public static final String f5700f = "com.e39.ak.e39ibus.app.NEW_CCK_DATA";
    public static final String f5701g = "com.e39.ak.e39ibus.app.NEW_LOCATION_DATA";
    public static final String f5702h = "com.e39.ak.e39ibus.app.NEW_OBC_DATA";
    public static final String f5703i = "com.e39.ak.e39ibus.app.NEW_PDC_DATA";
    public static final String j = "com.e39.ak.e39ibus.app.NEW_DOOR_DATA";
    public static final String k = "com.e39.ak.e39ibus.app.NEW_LIGHT_DATA";
    public static final String l = "com.e39.ak.e39ibus.app.NEW_CONTROL_DATA";
    public static final String m = "com.e39.ak.e39ibus.app.NEW_VEHINF_DATA";
    public static final String n = "com.e39.ak.e39ibus.app.NEW_VEHINF";
    public static final String o = "com.e39.ak.e39ibus.app.NEW_COUNTRYCODE";
    public static final String p = "com.e39.ak.e39ibus.app.NEW_RANGE_DATA";
    public static final String q = "com.e39.ak.e39ibus.app.NEW_CONS1_DATA";
    public static final String r = "com.e39.ak.e39ibus.app.NEW_CONS2_DATA";
    public static final String s = "com.e39.ak.e39ibus.app.NEW_VOLTAGE_DATA";
    public static final String t = "com.e39.ak.e39ibus.app.NEW_COOLANT_DATA";
    public static final String u = "com.e39.ak.e39ibus.app.NEW_RPM_DATA";
    public static final String v = "com.e39.ak.e39ibus.app.NEW_SPEED_DATA";
    public static final String w = "com.e39.ak.e39ibus.app.NEW_OIL_DATA";
    public static final String x = "com.e39.ak.e39ibus.app.NEW_FUEL_DATA";
    public static final String y = "com.e39.ak.e39ibus.app.NEW_MILEAGE_DATA";
    public static final String z = "com.e39.ak.e39ibus.app.NEW_MOTOR_DATA";
    public static final String A = "com.e39.ak.e39ibus.app.NEW_POWER_DATA";
    public static final String B = "com.e39.ak.e39ibus.app.NEW_AVG_DATA";
    static final String C = "com.e39.ak.e39ibus.app.NEW_BFD_DATA";
    static final String D = "com.e39.ak.e39ibus.app.NEW_PDC_SWITCH";
    static final String E = "com.e39.ak.e39ibus.app.NEW_PDC_BACKSWITCH";
    static final String F = "com.e39.ak.e39ibus.app.NEW_IMMO_DATA";
    static final String G = "com.e39.ak.e39ibus.app.ERROR_LOAD_PREFS";
    static final String H = "com.e39.ak.e39ibus.app.RECREATE_ACTIVITY";
    public static boolean I = false;
    CountDownTimer R = new a(2000, 1000);
    String T = "Dark";
    x0 L = new x0();

    /* JADX INFO: compiled from: IBUSMessageHandling.java */
    class a extends CountDownTimer {
        a(long j, long j2) {
            super(j, j2);
        }

        @Override // android.os.CountDownTimer
        public void onFinish() {
            if (com.e39.ak.e39ibus.app.j2.e.e0) {
                com.e39.ak.e39ibus.app.j2.e.e0 = false;
                Intent intent = new Intent("com.e39.ak.e39ibus.app.NEW_PDC_BACKSWITCH");
                Log.i("PDC", "BACKSWITCH sent from Timer");
                b.o.a.a.b(p1.this.K).d(intent);
            }
        }

        @Override // android.os.CountDownTimer
        public void onTick(long j) {
        }
    }

    /* JADX INFO: compiled from: IBUSMessageHandling.java */
    class b implements Runnable {
        final /* synthetic */ String f5705b;

        /* JADX INFO: compiled from: IBUSMessageHandling.java */
        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                o1.g5 = true;
                o1.E();
            }
        }
        /* JADX INFO: compiled from: IBUSMessageHandling.java */
        class RunnableC0144b implements Runnable {
            RunnableC0144b() {
            }

            @Override // java.lang.Runnable
            public void run() {
                try {
                    if (!o1.R2) {
                        p1 p1Var = p1.this;
                        if (p1Var.M.getBoolean(p1Var.K.getString(R.string.key_automatic_open), false) && !o1.S2) {
                            o1.o();
                        }
                    }
                    Thread.sleep(1000L);
                    p1 p1Var2 = p1.this;
                    if (p1Var2.M.getBoolean(p1Var2.d(R.string.Key_StopAppIgnitionOff), false)) {
                        System.exit(0);
                    }
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
        }

        /* JADX INFO: compiled from: IBUSMessageHandling.java */
        class c implements Runnable {
            c() {
            }

            @Override // java.lang.Runnable
            public void run() {
                o1.c();
            }
        }

        /* JADX INFO: compiled from: IBUSMessageHandling.java */
        class d extends TimerTask {
            d() {
            }

            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                com.e39.ak.e39ibus.app.f1.a.a();
            }
        }

        /* JADX INFO: compiled from: IBUSMessageHandling.java */
        class e extends TimerTask {
            e() {
            }

            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                com.e39.ak.e39ibus.app.f1.a.a();
            }
        }

        b(String str) {
            this.f5705b = str;
        }
        @Override // java.lang.Runnable
        public void run() {
            Fragment fragmentH0;
            char c2;
            char c3;
            int i2;
            long j;
            boolean z;
            Intent intent;
            int i3;
            int[] iArrI = o1.i(this.f5705b);
            if (iArrI.length > 4) {
                try {
                    if (o1.R(iArrI) && iArrI.length == iArrI[1] + 2) {
                        try {
                            fragmentH0 = x2.e0 != null ? x2.h0.h0("android:switcher:2131297457:" + x2.e0.getCurrentItem()) : null;
                        } catch (Error | Exception e2) {
                            e2.printStackTrace();
                        }
                        if (o1.t && o1.f0()) {
                            if (!com.e39.ak.e39ibus.app.j2.a.J0) {
                                com.e39.ak.e39ibus.app.j2.a.W2();
                            }
                            if (!com.e39.ak.e39ibus.app.j2.a.L0) {
                                com.e39.ak.e39ibus.app.j2.a.V2();
                            }
                        }
                        int i4 = 5;
                        switch (iArrI[0]) {
                            case 0:
                                if (iArrI[2] == 128 && iArrI[3] == 84 && o1.q0.equals("Mini")) {
                                    o1.I0(iArrI);
                                    b.o.a.a.b(p1.this.K).d(new Intent("com.e39.ak.e39ibus.app.NEW_VEHINF_DATA"));
                                }
                                if (iArrI[2] == 63) {
                                    if (iArrI[3] == 160) {
                                        if (iArrI[1] == 3) {
                                            com.e39.ak.e39ibus.app.b1.b.f4798a = true;
                                        }
                                        if (c1.d0 && iArrI.length > 18) {
                                            Intent intent2 = new Intent(c1.k0);
                                            intent2.putExtra(c1.m0, iArrI);
                                            b.o.a.a.b(p1.this.K).d(intent2);
                                        }
                                        if (i1.f5171b && o1.K1 && iArrI.length < 18) {
                                            Intent intent3 = new Intent("IBUS_IDENTITY");
                                            intent3.putExtra("IDENT_DATA", iArrI);
                                            b.o.a.a.b(p1.this.K).d(intent3);
                                            o1.K1 = false;
                                        }
                                        if (com.e39.ak.e39ibus.app.r1.c.c0 && com.e39.ak.e39ibus.app.r1.c.i0) {
                                            int[] iArrCopyOfRange = Arrays.copyOfRange(iArrI, 4, iArrI.length - 1);
                                            int[] iArrCopyOfRange2 = Arrays.copyOfRange(iArrI, 5, iArrI.length - 1);
                                            if (iArrCopyOfRange.length % 2 != 0 && iArrI[4] == iArrCopyOfRange2.length / 2) {
                                                iArrCopyOfRange = iArrCopyOfRange2;
                                            }
                                            Log.i("faults", com.e39.ak.e39ibus.app.d3.c.a.b(iArrCopyOfRange));
                                            int i5 = 0;
                                            for (int i6 = 0; i6 < iArrCopyOfRange.length / 2; i6++) {
                                                Intent intent4 = new Intent("IBUS_FAULTS");
                                                int i7 = i5 + 1;
                                                intent4.putExtra("FAULTCODE", new int[]{iArrCopyOfRange[i5], iArrCopyOfRange[i7]});
                                                intent4.putExtra("NUMBER_OF_FAULTCODES", iArrCopyOfRange[i7] & 31);
                                                if (i7 == iArrCopyOfRange.length - 1) {
                                                    intent4.putExtra("LAST_FAULT", true);
                                                    b.o.a.a.b(p1.this.K).d(intent4);
                                                } else {
                                                    b.o.a.a.b(p1.this.K).d(intent4);
                                                    i5 = i7 + 1;
                                                }
                                            }
                                        }
                                        if (com.e39.ak.e39ibus.app.r1.c.d0 && com.e39.ak.e39ibus.app.r1.c.i0) {
                                            Intent intent5 = new Intent("IBUS_FAULTS");
                                            intent5.putExtra("FAULT_DELETED", true);
                                            b.o.a.a.b(p1.this.K).d(intent5);
                                            com.e39.ak.e39ibus.app.r1.c.d0 = false;
                                        }
                                    } else if (iArrI[3] == 176 && com.e39.ak.e39ibus.app.r1.c.i0) {
                                        Intent intent6 = new Intent("IBUS_FAULTS");
                                        intent6.putExtra("NUMBER_OF_FAULTCODES", 0);
                                        intent6.putExtra("LAST_FAULT", true);
                                        b.o.a.a.b(p1.this.K).d(intent6);
                                    }
                                }
                                if (iArrI[2] == 191) {
                                    if (iArrI[3] == 114) {
                                        o1.q(iArrI[4]);
                                    }
                                    if (iArrI[3] == 118 && iArrI[4] == 2 && o1.l5 && o1.s2.contains("4")) {
                                        o1.s1();
                                    }
                                    if (iArrI[3] == 122) {
                                        o1.w1 = 3;
                                        o1.K0(iArrI);
                                        p1 p1Var = p1.this;
                                        if (p1Var.M.getBoolean(p1Var.K.getString(R.string.Key_DoorVolume), false)) {
                                            if (k2.f5419b || k2.f5420c || k2.f5421d || k2.f5422e) {
                                                if (!o1.x) {
                                                    p1.this.N.f(o1.N1);
                                                    o1.x = true;
                                                }
                                            } else if (o1.x) {
                                                p1.this.N.e();
                                                o1.x = false;
                                            }
                                        }
                                        if (!o1.g5 && !o1.R4 && !o1.S2 && o1.L0 == 0 && !o1.a1 && o1.l5) {
                                            if (o1.U4 && !o1.V4) {
                                                o1.T4 = true;
                                                new o1.o().start();
                                            }
                                            new Thread(new a()).start();
                                        }
                                        b.o.a.a.b(p1.this.K).d(new Intent("com.e39.ak.e39ibus.app.NEW_DOOR_DATA"));
                                    }
                                }
                                if ((iArrI[0] != 128 || iArrI[0] == 91) && (iArrI[2] == 192 || iArrI[2] == 231)) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent7 = new Intent("MID_DATA");
                                    intent7.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent7);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0 && fragmentH0 != null && (Objects.equals(o1.a(iArrI), "OBC") || (iArrI[3] == 42 && iArrI[4] == 0))) {
                                    Intent intent8 = new Intent("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA");
                                    intent8.putExtra("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent8);
                                }
                                int i8 = iArrI[3];
                                break;
                            case 8:
                                if (iArrI[3] == 124) {
                                    k2.f5425h = true;
                                    p1.this.M.edit().putBoolean("SHDStatus", true).apply();
                                    o1.k1(iArrI);
                                    b.o.a.a.b(p1.this.K).d(new Intent("com.e39.ak.e39ibus.app.NEW_DOOR_DATA"));
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent9 = new Intent("MID_DATA");
                                    intent9.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent9);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent10 = new Intent("MID_DATA");
                                    intent10.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent10);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent11 = new Intent("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA");
                                    intent11.putExtra("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent11);
                                }
                                int i9 = iArrI[3];
                                break;
                            case 24:
                                p1.this.L.n();
                                if (iArrI[3] == 57) {
                                    Intent intent12 = new Intent("com.e39.ak.e39ibus.app.CD_CHANGER_STATE");
                                    p1.this.L.d(iArrI[5]);
                                    intent12.putExtra("Playing_State", x0.f6234a);
                                    intent12.putExtra("Random_State", p1.this.L.f6236c);
                                    p1.this.L.b(iArrI[7]);
                                    intent12.putExtra("CD_Slots", p1.this.L.f6240g);
                                    p1.this.L.c(iArrI[9], iArrI[10]);
                                    intent12.putExtra("Track_Number", p1.this.L.f6238e);
                                    intent12.putExtra("CD_Number", p1.this.L.f6239f);
                                    p1.this.K.sendBroadcast(intent12);
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent13 = new Intent("MID_DATA");
                                    intent13.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent13);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent14 = new Intent("MID_DATA");
                                    intent14.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent14);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent15 = new Intent("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA");
                                    intent15.putExtra("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent15);
                                }
                                int i10 = iArrI[3];
                                break;
                            case 48:
                                if (z2.d0 != null) {
                                    Fragment fragmentH1 = z2.e0.h0("android:switcher:2131297457:" + z2.d0.getCurrentItem());
                                    if (z2.d0.getCurrentItem() == 2 && fragmentH1 != null && iArrI.length > 8) {
                                        Intent intent16 = new Intent("com.e39.ak.e39ibus.app.NEW_CCK_DATA");
                                        intent16.putExtra("com.e39.ak.e39ibus.app.NEW_CCK_DATA", iArrI);
                                        b.o.a.a.b(p1.this.K).d(intent16);
                                    }
                                } else if (iArrI.length > 8) {
                                    com.e39.ak.e39ibus.app.r1.a.Y1(iArrI, p1.this.M);
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent17 = new Intent("MID_DATA");
                                    intent17.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent17);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent18 = new Intent("MID_DATA");
                                    intent18.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent18);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent19 = new Intent("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA");
                                    intent19.putExtra("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent19);
                                }
                                int i11 = iArrI[3];
                                break;
                            case 63:
                                int i12 = iArrI[2];
                                int i13 = iArrI[2];
                                int i14 = iArrI[2];
                                int i15 = iArrI[2];
                                if (iArrI[2] == 208) {
                                    if (iArrI[3] == 12) {
                                        o1.N(iArrI);
                                        p1.this.g(11, null);
                                    }
                                    if (iArrI[3] == 159) {
                                        o1.X();
                                        p1.this.g(11, null);
                                    }
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent110 = new Intent("MID_DATA");
                                    intent110.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent110);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent111 = new Intent("MID_DATA");
                                    intent111.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent112 = new Intent("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA");
                                    intent112.putExtra("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent112);
                                }
                                int i16 = iArrI[3];
                                break;
                            case 68:
                                if (iArrI[2] == 191 && iArrI[3] == 116) {
                                    o1.h(iArrI);
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent113 = new Intent("MID_DATA");
                                    intent113.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent113);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent114 = new Intent("MID_DATA");
                                    intent114.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent114);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent115 = new Intent("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA");
                                    intent115.putExtra("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent115);
                                }
                                int i17 = iArrI[3];
                                break;
                            case 80:
                                if (p1.this.Q == null) {
                                    Looper.prepare();
                                    p1.this.Q = new y1(p1.this.K);
                                }
                                if (o1.t0() && iArrI[2] == 106 && iArrI[3] == 50) {
                                    int i18 = iArrI[4];
                                    Looper.prepare();
                                    e1 e1Var = new e1(p1.this.K);
                                    p1 p1Var2 = p1.this;
                                    e1Var.d(p1Var2.Q.a(i18, p1Var2.K, false));
                                    Looper.loop();
                                } else if (o1.A5) {
                                    y1 y1Var = p1.this.Q;
                                    y1Var.c(y1Var.b(iArrI), p1.this.L);
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent116 = new Intent("MID_DATA");
                                    intent116.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent116);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent117 = new Intent("MID_DATA");
                                    intent117.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent117);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent118 = new Intent("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA");
                                    intent118.putExtra("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent118);
                                }
                                int i19 = iArrI[3];
                                break;
                            case 91:
                                if (iArrI[2] == 63 && iArrI[3] == 160 && iArrI.length > 13 && o1.q0.equals("E46")) {
                                    Intent intent20 = new Intent("com.e39.ak.e39ibus.app.NEW_OBC_DATA");
                                    intent20.putExtra("com.e39.ak.e39ibus.app.NEW_INT_TEMP_DATA", String.format(new Locale(o1.S0), "%.1f", Float.valueOf(o1.x0(iArrI))));
                                    b.o.a.a.b(p1.this.K).d(intent20);
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent119 = new Intent("MID_DATA");
                                    intent119.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent119);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent1110 = new Intent("MID_DATA");
                                    intent1110.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1110);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent1111 = new Intent("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA");
                                    intent1111.putExtra("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1111);
                                }
                                int i110 = iArrI[3];
                                break;
                            case 96:
                                if (iArrI[2] == 63) {
                                    c2 = 3;
                                    if (iArrI[3] == 160) {
                                        if (iArrI[1] == 3) {
                                            m2.f5475a = true;
                                        }
                                        if (o1.J1 && iArrI.length > 18) {
                                            Intent intent21 = new Intent(c1.n0);
                                            intent21.putExtra(c1.p0, iArrI);
                                            b.o.a.a.b(p1.this.K).d(intent21);
                                            o1.J1 = false;
                                        }
                                        if (o1.G1 && iArrI.length < 18) {
                                            Intent intent22 = new Intent(c1.n0);
                                            intent22.putExtra(c1.o0, iArrI);
                                            b.o.a.a.b(p1.this.K).d(intent22);
                                            Intent intent23 = new Intent("IBUS_IDENTITY");
                                            intent23.putExtra("IDENT_DATA", iArrI);
                                            b.o.a.a.b(p1.this.K).d(intent23);
                                            o1.G1 = false;
                                        }
                                        if (com.e39.ak.e39ibus.app.r1.c.c0 && com.e39.ak.e39ibus.app.r1.c.j0) {
                                            int[] iArrCopyOfRange3 = Arrays.copyOfRange(iArrI, 5, iArrI.length - 1);
                                            Log.i("faults", com.e39.ak.e39ibus.app.d3.c.a.b(iArrCopyOfRange3));
                                            int i20 = 0;
                                            int i21 = 0;
                                            for (int i22 = 0; i22 < iArrCopyOfRange3.length / 3; i22++) {
                                                Intent intent24 = new Intent("IBUS_FAULTS");
                                                intent24.putExtra("FAULTNUMBER", i20);
                                                int i23 = i21 + 1;
                                                intent24.putExtra("FAULTCODE", new int[]{iArrCopyOfRange3[i21], iArrCopyOfRange3[i23], iArrCopyOfRange3[i21 + 2]});
                                                int i24 = i23 + 1;
                                                intent24.putExtra("NUMBER_OF_FAULTCODES", iArrCopyOfRange3[i24]);
                                                i20++;
                                                if (i24 == iArrCopyOfRange3.length - 1) {
                                                    intent24.putExtra("LAST_FAULT", true);
                                                    b.o.a.a.b(p1.this.K).d(intent24);
                                                    if (iArrI[4] == 0) {
                                                        Intent intent25 = new Intent("IBUS_FAULTS");
                                                        intent25.putExtra("NUMBER_OF_FAULTCODES", 0);
                                                        intent25.putExtra("LAST_FAULT", true);
                                                        b.o.a.a.b(p1.this.K).d(intent25);
                                                    }
                                                } else {
                                                    b.o.a.a.b(p1.this.K).d(intent24);
                                                    i21 = i24 + 1;
                                                }
                                            }
                                            if (iArrI[4] == 0) {
                                                Intent intent26 = new Intent("IBUS_FAULTS");
                                                intent26.putExtra("NUMBER_OF_FAULTCODES", 0);
                                                intent26.putExtra("LAST_FAULT", true);
                                                b.o.a.a.b(p1.this.K).d(intent26);
                                            }
                                        }
                                        if (com.e39.ak.e39ibus.app.r1.c.d0 && com.e39.ak.e39ibus.app.r1.c.j0) {
                                            Intent intent27 = new Intent("IBUS_FAULTS");
                                            intent27.putExtra("FAULT_DELETED", true);
                                            b.o.a.a.b(p1.this.K).d(intent27);
                                            com.e39.ak.e39ibus.app.r1.c.d0 = false;
                                        }
                                        c2 = 3;
                                    }
                                } else {
                                    c2 = 3;
                                }
                                if (iArrI[c2] == 7 || iArrI[c2] == 90) {
                                    if (!com.e39.ak.e39ibus.app.j2.e.e0 && (o1.e1 || o1.M4)) {
                                        com.e39.ak.e39ibus.app.j2.e.e0 = true;
                                        com.e39.ak.e39ibus.app.j2.e.d0 = true;
                                        new com.e39.ak.e39ibus.app.j2.e.m().start();
                                    }
                                    if (o1.S3 + 10000 < System.currentTimeMillis() && o1.U0 && x2.e0.getCurrentItem() != x2.g0 && !o1.R3) {
                                        b.o.a.a.b(p1.this.K).d(new Intent("com.e39.ak.e39ibus.app.NEW_PDC_SWITCH"));
                                        Log.i("PDC", "SWITCH sent");
                                        o1.x1 = true;
                                        o1.S3 = System.currentTimeMillis();
                                        if (o1.v && !o1.w && o1.y && o1.N1 < p1.this.N.b()) {
                                            b.o.a.a.b(p1.this.K).d(new Intent("VOLUMEDOWN"));
                                        }
                                    }
                                    if (iArrI[3] == 90) {
                                        b.o.a.a.b(p1.this.K).d(new Intent("ACTIVATEREVERSEOPTIONS"));
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.g0 && fragmentH0 != null) {
                                    CountDownTimer countDownTimer = p1.this.R;
                                    if (countDownTimer != null) {
                                        countDownTimer.cancel();
                                    }
                                    Intent intent28 = new Intent("com.e39.ak.e39ibus.app.NEW_PDC_DATA");
                                    intent28.putExtra("com.e39.ak.e39ibus.app.NEW_PDC_DATA", iArrI);
                                    intent28.putExtra("VolumeLevel", p1.this.N.d());
                                    b.o.a.a.b(p1.this.K).d(intent28);
                                } else if (iArrI[3] == 7 && o1.e0()) {
                                    CountDownTimer countDownTimer2 = p1.this.R;
                                    if (countDownTimer2 != null) {
                                        countDownTimer2.cancel();
                                    }
                                    p1.this.R.start();
                                }
                                try {
                                    if (o1.M4 && iArrI[2] == 63 && iArrI[3] == 160 && iArrI.length > 13 && o1.f0()) {
                                        Intent intent29 = new Intent("com.e39.ak.e39ibus.app.PDC_distance");
                                        intent29.putExtra("data", iArrI);
                                        b.o.a.a.b(p1.this.K).d(intent29);
                                    }
                                    if (com.e39.ak.e39ibus.app.j2.e.e0 && o1.e1 && iArrI.length > 8 && iArrI[3] == 160) {
                                        String[] strArrC2 = com.e39.ak.e39ibus.app.j2.e.c2(iArrI);
                                        o1.p(strArrC2[1], strArrC2[0], Integer.valueOf(strArrC2[2]).intValue(), Integer.valueOf(strArrC2[3]).intValue());
                                    }
                                } catch (Exception e3) {
                                    e3.printStackTrace();
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent1112 = new Intent("MID_DATA");
                                    intent1112.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1112);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent1113 = new Intent("MID_DATA");
                                    intent1113.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1113);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent1114 = new Intent("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA");
                                    intent1114.putExtra("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1114);
                                }
                                int i111 = iArrI[3];
                                break;
                            case 104:
                                if (Objects.equals(o1.d0, "eKombi") && iArrI[3] == 35) {
                                    int iY0 = o1.y0(iArrI);
                                    o1.c1 = iY0;
                                    Intent intent30 = new Intent("com.e39.ak.e39ibus.app.NEW_OBC_DATA");
                                    intent30.putExtra("com.e39.ak.e39ibus.app.NEW_OIL_DATA", iY0);
                                    b.o.a.a.b(p1.this.K).d(intent30);
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent1115 = new Intent("MID_DATA");
                                    intent1115.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1115);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent1116 = new Intent("MID_DATA");
                                    intent1116.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1116);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent1117 = new Intent("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA");
                                    intent1117.putExtra("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1117);
                                }
                                int i112 = iArrI[3];
                                break;
                            case 106:
                                if (iArrI[3] == 2) {
                                    com.e39.ak.e39ibus.app.f1.a.u = true;
                                    if (iArrI[4] == 1) {
                                        com.e39.ak.e39ibus.app.f1.a.a();
                                    }
                                }
                                if (iArrI[2] == 63) {
                                    c3 = 3;
                                    if (iArrI[3] == 160) {
                                        if (iArrI[1] == 3) {
                                            com.e39.ak.e39ibus.app.b1.f.f4856g = true;
                                        }
                                        if (o1.q0() && o1.I1 && iArrI.length > 18) {
                                            Intent intent31 = new Intent(c1.e0);
                                            intent31.putExtra(c1.f0, iArrI);
                                            b.o.a.a.b(p1.this.K).d(intent31);
                                        }
                                        if (o1.o0() && o1.u && iArrI.length < 18 && iArrI.length > 5) {
                                            Intent intent32 = new Intent(c1.e0);
                                            intent32.putExtra(c1.g0, iArrI);
                                            b.o.a.a.b(p1.this.K).d(intent32);
                                            Intent intent33 = new Intent("IBUS_IDENTITY");
                                            intent33.putExtra("IDENT_DATA", iArrI);
                                            b.o.a.a.b(p1.this.K).d(intent33);
                                            o1.u = false;
                                        }
                                        if (com.e39.ak.e39ibus.app.r1.c.c0 && com.e39.ak.e39ibus.app.r1.c.k0) {
                                            for (int i25 = 0; i25 < iArrI[4]; i25++) {
                                                Intent intent34 = new Intent("IBUS_FAULTS");
                                                int i26 = i4 + 1;
                                                intent34.putExtra("FAULTCODE", new int[]{iArrI[i4], iArrI[i26]});
                                                intent34.putExtra("NUMBER_OF_FAULTCODES", iArrI[i26] & 31);
                                                i4 = i26 + 1;
                                                if (i25 == iArrI[4] - 1) {
                                                    intent34.putExtra("LAST_FAULT", true);
                                                }
                                                b.o.a.a.b(p1.this.K).d(intent34);
                                            }
                                            if (iArrI[4] == 0) {
                                                Intent intent35 = new Intent("IBUS_FAULTS");
                                                intent35.putExtra("NUMBER_OF_FAULTCODES", 0);
                                                intent35.putExtra("LAST_FAULT", true);
                                                b.o.a.a.b(p1.this.K).d(intent35);
                                            }
                                        }
                                        if (com.e39.ak.e39ibus.app.r1.c.d0 && com.e39.ak.e39ibus.app.r1.c.k0) {
                                            Intent intent36 = new Intent("IBUS_FAULTS");
                                            intent36.putExtra("FAULT_DELETED", true);
                                            b.o.a.a.b(p1.this.K).d(intent36);
                                            com.e39.ak.e39ibus.app.r1.c.d0 = false;
                                        }
                                        if (iArrI[1] == 7 && com.e39.ak.e39ibus.app.f1.a.f5063i && o1.m0()) {
                                            Fragment fragmentH2 = y2.f0.h0("android:switcher:2131297457:" + y2.d0.getCurrentItem());
                                            if (y2.d0.getCurrentItem() == 0 && fragmentH2 != null) {
                                                Intent intent37 = new Intent("com.e39.ak.e39ibus.app.NEW_DSP_DATA");
                                                intent37.putExtra("com.e39.ak.e39ibus.app.NEW_DSP_VOLUME", iArrI[4]);
                                                b.o.a.a.b(p1.this.K).d(intent37);
                                            }
                                        }
                                        c3 = 3;
                                    }
                                    if (iArrI[0] != 128) {
                                        if (iArrI[0] == 128) {
                                            b2.f4872e = false;
                                        } else {
                                            b2.f4872e = false;
                                        }
                                        Intent intent1118 = new Intent("MID_DATA");
                                        intent1118.putExtra("MID_MESSAGE", iArrI);
                                        b.o.a.a.b(p1.this.K).d(intent1118);
                                        if (iArrI[3] == 33) {
                                            b2.b(iArrI[0]);
                                        }
                                    } else {
                                        if (iArrI[0] == 128) {
                                            b2.f4872e = false;
                                        } else {
                                            b2.f4872e = false;
                                        }
                                        Intent intent1119 = new Intent("MID_DATA");
                                        intent1119.putExtra("MID_MESSAGE", iArrI);
                                        b.o.a.a.b(p1.this.K).d(intent1119);
                                        if (iArrI[3] == 33) {
                                            b2.b(iArrI[0]);
                                        }
                                    }
                                    if (x2.e0.getCurrentItem() == x2.j0) {
                                        Intent intent11110 = new Intent("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA");
                                        intent11110.putExtra("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA", iArrI);
                                        b.o.a.a.b(p1.this.K).d(intent11110);
                                    }
                                    int i113 = iArrI[3];
                                } else {
                                    c3 = 3;
                                }
                                if (iArrI[c3] == 53 && fragmentH0 == null) {
                                    Fragment fragmentH3 = y2.f0.h0("android:switcher:2131297457:" + y2.d0.getCurrentItem());
                                    if (y2.d0.getCurrentItem() == 0 && fragmentH3 != null) {
                                        Intent intent38 = new Intent("com.e39.ak.e39ibus.app.NEW_DSP_DATA");
                                        intent38.putExtra("com.e39.ak.e39ibus.app.NEW_DSP_EQ_DATA", iArrI);
                                        b.o.a.a.b(p1.this.K).d(intent38);
                                    }
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent11111 = new Intent("MID_DATA");
                                    intent11111.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent11111);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent11112 = new Intent("MID_DATA");
                                    intent11112.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent11112);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent11113 = new Intent("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA");
                                    intent11113.putExtra("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent11113);
                                }
                                int i114 = iArrI[3];
                                break;
                            case 118:
                                if (iArrI[3] == 57) {
                                    Intent intent39 = new Intent("com.e39.ak.e39ibus.app.CD_CHANGER_STATE");
                                    p1.this.L.d(iArrI[5]);
                                    String strA = "Playing_State";
                                    x0 x0Var = p1.this.L;
                                    intent39.putExtra(strA, x0.f6234a);
                                    intent39.putExtra("Random_State", p1.this.L.f6236c);
                                    p1.this.L.b(iArrI[7]);
                                    intent39.putExtra("CD_Slots", p1.this.L.f6240g);
                                    p1.this.L.c(iArrI[9], iArrI[10]);
                                    intent39.putExtra("Track_Number", p1.this.L.f6238e);
                                    intent39.putExtra("CD_Number", p1.this.L.f6239f);
                                    p1.this.K.sendBroadcast(intent39);
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent11114 = new Intent("MID_DATA");
                                    intent11114.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent11114);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent11115 = new Intent("MID_DATA");
                                    intent11115.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent11115);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent11116 = new Intent("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA");
                                    intent11116.putExtra("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent11116);
                                }
                                int i115 = iArrI[3];
                                break;
                            case 128:
                                if (iArrI[2] == 191 && iArrI[3] == 17) {
                                    o1.w1 = 35;
                                    o1.L0 = o1.w0(iArrI[4]);
                                    o1.R4 = false;
                                    if (o1.L0 == 1) {
                                        com.e39.ak.e39ibus.app.f1.a.f5056b = false;
                                    }
                                    if (o1.L0 > 0) {
                                        o1.b3 = false;
                                    }
                                    if (o1.L0 == 3) {
                                        if (o1.V4) {
                                            o1.T4 = true;
                                            new o1.o().start();
                                        }
                                        o1.M0 = System.currentTimeMillis();
                                    }
                                    if (o1.L0 == 1 && o1.a3 == 2) {
                                        p1 p1Var3 = p1.this;
                                        if (p1Var3.M.getBoolean(p1Var3.d(R.string.Key_DaytimeCalculationActive), false)) {
                                            String strA2 = "Daytime Calc";
                                            StringBuilder sb = new StringBuilder();
                                            sb.append("Underground park: ");
                                            p1 p1Var4 = p1.this;
                                            sb.append(p1Var4.M.getBoolean(p1Var4.K.getString(R.string.Key_CHLHUndergroundParking), false));
                                            sb.append(", gps fix:  ");
                                            sb.append(x1.f6244a);
                                            Log.i(strA2, sb.toString());
                                            p1 p1Var5 = p1.this;
                                            if (!p1Var5.M.getBoolean(p1Var5.K.getString(R.string.Key_CHLHUndergroundParking), false) || x1.f6244a) {
                                                com.e39.ak.e39ibus.app.t1.c.G(Double.parseDouble(p1.this.M.getString("GPSLongitude", "0")), Double.parseDouble(p1.this.M.getString("GPSLatitude", "0")));
                                            } else {
                                                com.e39.ak.e39ibus.app.t1.c.G(0.0d, 0.0d);
                                            }
                                        }
                                    }
                                    if (o1.L0 == 0 && !o1.R4 && o1.a3 > o1.L0) {
                                        String strA3 = "IGN off:";
                                        StringBuilder sb2 = new StringBuilder();
                                        sb2.append("cl unknown: ");
                                        sb2.append(String.valueOf(o1.S2));
                                        sb2.append(", auto open: ");
                                        p1 p1Var6 = p1.this;
                                        sb2.append(String.valueOf(p1Var6.M.getBoolean(p1Var6.K.getString(R.string.key_automatic_open), false)));
                                        sb2.append(", unlocked: ");
                                        sb2.append(String.valueOf(o1.R2));
                                        Log.i(strA3, sb2.toString());
                                        if (!o1.R2) {
                                            p1 p1Var7 = p1.this;
                                            if (p1Var7.M.getBoolean(p1Var7.K.getString(R.string.key_automatic_open), false) && !o1.S2) {
                                                o1.o();
                                            }
                                        }
                                        new Thread(new RunnableC0144b()).start();
                                        if (o1.z5) {
                                            try {
                                                o1.s(o1.y5);
                                            } catch (Error | Exception e4) {
                                                e4.printStackTrace();
                                            }
                                        }
                                        if (o1.Y4 && o1.a3 != 0) {
                                            new Thread(new c()).start();
                                        }
                                        if (o1.U4 && !o1.l5) {
                                            o1.T4 = false;
                                            new o1.m().start();
                                        }
                                        if (o1.l5 && o1.s2.contains("3") && o1.a1) {
                                            o1.s1();
                                        }
                                        if (com.e39.ak.e39ibus.app.j2.a.J0) {
                                            com.e39.ak.e39ibus.app.j2.a.Z2();
                                        }
                                        if (com.e39.ak.e39ibus.app.j2.a.L0) {
                                            com.e39.ak.e39ibus.app.j2.a.a3();
                                        }
                                        o1.b3 = true;
                                    }
                                }
                                if (Arrays.equals(iArrI, o1.Q4)) {
                                    try {
                                        o1.Q0();
                                    } catch (Error | Exception e5) {
                                        e5.printStackTrace();
                                    }
                                }
                                if (o1.L0 > 0 && !o1.R4) {
                                    if (o1.t5) {
                                        try {
                                            o1.N5.cancel();
                                        } catch (Error | Exception e6) {
                                            e6.printStackTrace();
                                        }
                                    }
                                    if (o1.o0() && o1.L0 == 3 && com.e39.ak.e39ibus.app.f1.a.f5055a && !com.e39.ak.e39ibus.app.f1.a.f5056b) {
                                        com.e39.ak.e39ibus.app.f1.a.f5056b = true;
                                        try {
                                            new Timer().schedule(new d(), com.e39.ak.e39ibus.app.f1.a.s * 1000);
                                        } catch (Error | Exception e7) {
                                            e7.printStackTrace();
                                        }
                                    }
                                    if (o1.b0() && !o1.a1) {
                                        try {
                                            if (!Objects.equals(o1.l2, "") && o1.m2 != 0) {
                                                UsbService.w(o1.j("", 0, true), true);
                                                o1.l1(o1.z1(0, true), true);
                                            }
                                            if (!com.e39.ak.e39ibus.app.j2.a.J0) {
                                                com.e39.ak.e39ibus.app.j2.a.W2();
                                            }
                                            if (!com.e39.ak.e39ibus.app.j2.a.L0) {
                                                com.e39.ak.e39ibus.app.j2.a.V2();
                                            }
                                            if (o1.r0()) {
                                                new Timer().schedule(new e(), com.e39.ak.e39ibus.app.f1.a.s * 1000);
                                            }
                                            o1.a1 = true;
                                        } catch (Error | Exception e8) {
                                            e8.printStackTrace();
                                        }
                                    }
                                }
                                if (o1.L0 >= o1.H2 && ((o1.e3 || o1.d3 || o1.i3 || o1.j3) && !o1.n.f5554d && !o1.k3)) {
                                    o1.f();
                                }
                                if (o1.L0 < o1.H2 && o1.k3) {
                                    o1.e();
                                }
                                o1.a3 = o1.L0;
                                if (iArrI[3] == 19) {
                                    o1.L0(iArrI, p1.this.K);
                                    if (o1.L3) {
                                        b.o.a.a.b(p1.this.K).d(new Intent("com.e39.ak.e39ibus.app.NEW_IMMO_DATA"));
                                    }
                                    if (o1.R0 && o1.n1 && x2.e0.getCurrentItem() != x2.g0) {
                                        b.o.a.a.b(p1.this.K).d(new Intent("com.e39.ak.e39ibus.app.NEW_PDC_SWITCH"));
                                        Log.i("PDC", "SWITCH BFD sent");
                                    }
                                    Intent intent40 = new Intent("com.e39.ak.e39ibus.app.NEW_LIGHT_DATA");
                                    intent40.putExtra("GearPos", true);
                                    b.o.a.a.b(p1.this.K).d(intent40);
                                    if (o1.Q0 == 'R') {
                                        boolean z2 = o1.J3;
                                    }
                                    if (o1.I3 == 'R' && o1.J3 && o1.Q0 != 'R' && x2.e0.getCurrentItem() == x2.g0 && fragmentH0 != null && o1.R3 && o1.x1) {
                                        Intent intent41 = new Intent("com.e39.ak.e39ibus.app.NEW_PDC_BACKSWITCH");
                                        Log.i("PDC", "BACKSWITCH sent from gear pos");
                                        b.o.a.a.b(p1.this.K).d(intent41);
                                        o1.x1 = false;
                                    }
                                    o1.I3 = o1.Q0;
                                }
                                if (iArrI[3] == 21) {
                                    o1.U(iArrI);
                                    if (z2.d0 != null) {
                                        Fragment fragmentH4 = z2.e0.h0("android:switcher:2131297457:" + z2.d0.getCurrentItem());
                                        if (z2.d0.getCurrentItem() == 0 && fragmentH4 != null && iArrI.length > 8) {
                                            b.o.a.a.b(p1.this.K).d(new Intent("com.e39.ak.e39ibus.app.NEW_VEHINF_DATA"));
                                        }
                                    }
                                }
                                if (iArrI[1] == 5 && iArrI[2] == 191 && iArrI[3] == 24) {
                                    int[] iArrH0 = o1.H0(iArrI);
                                    Intent intent42 = new Intent("com.e39.ak.e39ibus.app.NEW_OBC_DATA");
                                    p1 p1Var8 = p1.this;
                                    if (p1Var8.M.getBoolean(p1Var8.d(R.string.Key_LowBCCalc), false)) {
                                        try {
                                            p1 p1Var9 = p1.this;
                                            if (p1Var9.M.getString(p1Var9.d(R.string.Key_LowBCAVG), "").length() > 0) {
                                                p1 p1Var10 = p1.this;
                                                j = Long.parseLong(p1Var10.M.getString(p1Var10.d(R.string.Key_LowBCAVG), "0"));
                                                i2 = p1.this.M.getInt(p1.this.d(R.string.Key_LowBCAVG) + "_count", 0);
                                            } else {
                                                i2 = 0;
                                                j = 0;
                                            }
                                            int i27 = i2 + 1;
                                            long j2 = j + ((long) iArrH0[0]);
                                            p1.this.M.edit().putString(p1.this.d(R.string.Key_LowBCAVG), String.valueOf(j2)).apply();
                                            float f2 = ((10 * j2) / ((long) i27)) / 10.0f;
                                            intent42.putExtra("com.e39.ak.e39ibus.app.NEW_AVG_DATA", String.valueOf(f2));
                                            p1.this.M.edit().putString(p1.this.d(R.string.Key_LowBCAVG), String.valueOf(j2)).apply();
                                            p1.this.M.edit().putString("Latest_AVGSpeed", String.valueOf(f2)).apply();
                                            p1.this.M.edit().putInt(p1.this.d(R.string.Key_LowBCAVG) + "_count", i27).apply();
                                        } catch (Exception e9) {
                                            e9.printStackTrace();
                                        }
                                    }
                                    intent42.putExtra("com.e39.ak.e39ibus.app.NEW_SPEED_DATA", String.valueOf(iArrH0[0]));
                                    intent42.putExtra("com.e39.ak.e39ibus.app.NEW_RPM_DATA", String.valueOf(iArrH0[1]));
                                    b.o.a.a.b(p1.this.K).d(intent42);
                                    if (o1.P5) {
                                        o1.r(iArrH0[0], p1.this.N);
                                    }
                                    o1.K4 = iArrH0[0];
                                    if (!d2.f4965b && ((!com.e39.ak.e39ibus.app.j2.e.e0 || !o1.e1) && Objects.equals(com.e39.ak.e39ibus.app.j2.a.M0, "speed"))) {
                                        o1.v(o1.K4);
                                    }
                                    if (iArrH0[0] == 0 && o1.S4) {
                                        if (o1.s) {
                                            b.o.a.a.b(p1.this.K).d(new Intent("CURRENT_LOCATION"));
                                        }
                                        o1.S4 = false;
                                    } else if (iArrH0[0] > 0) {
                                        o1.S4 = true;
                                    }
                                }
                                if (iArrI[2] == 191 && iArrI[3] == 25) {
                                    o1.b1 = o1.E0(iArrI);
                                    Intent intent43 = new Intent("com.e39.ak.e39ibus.app.NEW_OBC_DATA");
                                    intent43.putExtra("com.e39.ak.e39ibus.app.NEW_COOLANT_DATA", o1.b1);
                                    b.o.a.a.b(p1.this.K).d(intent43);
                                    if (!d2.f4965b && ((!com.e39.ak.e39ibus.app.j2.e.e0 || !o1.e1) && o1.e0() && Objects.equals(com.e39.ak.e39ibus.app.j2.a.M0, "coolant"))) {
                                        o1.d(o1.b1);
                                    }
                                }
                                p1 p1Var11 = p1.this;
                                String strA4 = o1.a(iArrI);
                                p1 p1Var12 = p1.this;
                                p1Var11.h(strA4, iArrI, p1Var12.f(p1Var12.K));
                                if (o1.L0 < 2 || o1.S >= 20) {
                                    try {
                                        b.o.a.a.b(p1.this.K).d(new Intent("DEACTIVATEREVERSEOPTIONS"));
                                        if (o1.y) {
                                            b.o.a.a.b(p1.this.K).d(new Intent("VOLUMEUP"));
                                        }
                                    } catch (Exception e10) {
                                        e10.printStackTrace();
                                    }
                                    com.e39.ak.e39ibus.app.j2.e.e0 = false;
                                    if (x2.e0.getCurrentItem() == x2.g0 && fragmentH0 != null && o1.U0 && !o1.P0 && o1.x1) {
                                        b.o.a.a.b(p1.this.K).d(new Intent("com.e39.ak.e39ibus.app.NEW_PDC_BACKSWITCH"));
                                        Log.i("PDC", "BACKSWITCH sent from speed or ignition off");
                                        o1.x1 = false;
                                    }
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent11117 = new Intent("MID_DATA");
                                    intent11117.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent11117);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent11118 = new Intent("MID_DATA");
                                    intent11118.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent11118);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent11119 = new Intent("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA");
                                    intent11119.putExtra("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent11119);
                                }
                                int i116 = iArrI[3];
                                break;
                            case 138:
                                if (iArrI[2] == 139 && iArrI[1] >= 4) {
                                    Intent intent44 = new Intent("com.e39.ak.e39ibus.app.NEW_OBC_DATA");
                                    intent44.putExtra("FuelPressure", iArrI[4]);
                                    intent44.putExtra("OilPressure", iArrI[3]);
                                    b.o.a.a.b(p1.this.K).d(intent44);
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent111110 = new Intent("MID_DATA");
                                    intent111110.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111110);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent111111 = new Intent("MID_DATA");
                                    intent111111.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111111);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent111112 = new Intent("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA");
                                    intent111112.putExtra("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111112);
                                }
                                int i117 = iArrI[3];
                                break;
                            case 170:
                                char c4 = 1;
                                com.e39.ak.e39ibus.app.t1.c.f6088g = true;
                                if (iArrI[2] == 171) {
                                    if (com.e39.ak.e39ibus.app.t1.b.f6076d) {
                                        if (iArrI[1] == 3) {
                                            com.e39.ak.e39ibus.app.t1.b.f6077e = (byte) iArrI[3];
                                            Log.i("flash result", String.valueOf((int) com.e39.ak.e39ibus.app.t1.b.f6077e) + "   " + Arrays.toString(iArrI));
                                        } else {
                                            Log.e("wrong result", Arrays.toString(iArrI));
                                        }
                                        c4 = 1;
                                    }
                                    if (iArrI[c4] == 3 && iArrI[3] == 255) {
                                        Log.i("V7 Status", "bootloader ready");
                                        com.e39.ak.e39ibus.app.t1.d.f0 = false;
                                    }
                                    if (iArrI[3] == 8) {
                                        com.e39.ak.e39ibus.app.t1.d.e0 = false;
                                        com.e39.ak.e39ibus.app.t1.c.a(iArrI, p1.this.K);
                                        if (com.e39.ak.e39ibus.app.t1.c.f6089h) {
                                            Log.e("IBUS", "CarConfig is different!");
                                            b.o.a.a.b(p1.this.K).d(new Intent("CarConfigDifferent"));
                                        }
                                        if (com.e39.ak.e39ibus.app.t1.d.d0) {
                                            Intent intent45 = new Intent("com.e39.ak.e39ibus.app.V7_INFO");
                                            intent45.putExtra("V7_CC", com.e39.ak.e39ibus.app.d3.c.a.a(new byte[]{(byte) iArrI[4], (byte) iArrI[5], (byte) iArrI[6], (byte) iArrI[7], (byte) iArrI[8], (byte) iArrI[9], (byte) iArrI[10], (byte) iArrI[11], (byte) iArrI[12], (byte) iArrI[13], (byte) iArrI[14], (byte) iArrI[15]}));
                                            b.o.a.a.b(p1.this.K).d(intent45);
                                            com.e39.ak.e39ibus.app.t1.d.d0 = false;
                                        } else {
                                            Bundle bundle = new Bundle();
                                            String strA5 = "Start Time";
                                            p1 p1Var13 = p1.this;
                                            bundle.putString(strA5, p1Var13.M.getString(p1Var13.K.getString(R.string.Key_ComingHomeTimeEvening), "18:00"));
                                            String strA6 = "End Time";
                                            p1 p1Var14 = p1.this;
                                            bundle.putString(strA6, p1Var14.M.getString(p1Var14.K.getString(R.string.Key_ComingHomeTimeMorning), "08:00"));
                                            Intent intent46 = new Intent("com.e39.ak.e39ibus.app.V7_INFO");
                                            intent46.putExtra("V7_CHLH_ACTIVE_TIMES", bundle);
                                            b.o.a.a.b(p1.this.K).d(intent46);
                                            Log.i("V7 Status", "Active times " + bundle.toString());
                                        }
                                    }
                                    if (iArrI[3] == 209) {
                                        int i28 = (iArrI[4] * 256) + iArrI[5];
                                        com.e39.ak.e39ibus.app.t1.d.g0 = i28;
                                        if (i28 < 65535) {
                                            Bundle bundleM = com.e39.ak.e39ibus.app.t1.c.m(iArrI);
                                            Intent intent47 = new Intent("com.e39.ak.e39ibus.app.V7_INFO");
                                            intent47.putExtra("V7_CHLH", bundleM);
                                            b.o.a.a.b(p1.this.K).d(intent47);
                                            Log.i("V7 Status", "Sequences " + bundleM.toString());
                                        }
                                    }
                                    v1.h0 = true;
                                    if (iArrI[3] == 2 && iArrI[4] == 0) {
                                        b.o.a.a.b(p1.this.K).d(new Intent("ARDUINO_LIGHTS_RECEIVED"));
                                        com.e39.ak.e39ibus.app.t1.d.e0 = false;
                                    }
                                    int i29 = iArrI[3];
                                    if (iArrI[3] == 0 && iArrI.length > 8) {
                                        UsbService.T = true;
                                        String strY = com.e39.ak.e39ibus.app.t1.c.y(iArrI);
                                        com.e39.ak.e39ibus.app.t1.b.f6073a = strY;
                                        Intent intent48 = new Intent("com.e39.ak.e39ibus.app.V7_INFO");
                                        intent48.putExtra("V7_VERSION", strY);
                                        Log.i("V7 version", strY);
                                        b.o.a.a.b(p1.this.K).d(intent48);
                                    }
                                    if (iArrI[3] == 224) {
                                        UsbService.T = true;
                                        com.e39.ak.e39ibus.app.t1.d.e0 = false;
                                        if (iArrI.length > 10) {
                                            Bundle bundleV = com.e39.ak.e39ibus.app.t1.c.v(iArrI, p1.this.K);
                                            Intent intent49 = new Intent("com.e39.ak.e39ibus.app.V7_INFO");
                                            intent49.putExtra("V7_STATUS", bundleV);
                                            b.o.a.a.b(p1.this.K).d(intent49);
                                            Log.i("V7 status", bundleV.toString());
                                            if (!com.e39.ak.e39ibus.app.t1.c.f6087f) {
                                                bundleV.containsKey("timeWasSet");
                                            }
                                        }
                                    }
                                    if (iArrI[3] == 236) {
                                        Bundle bundleN = com.e39.ak.e39ibus.app.t1.c.n(iArrI);
                                        Intent intent50 = new Intent("com.e39.ak.e39ibus.app.V7_INFO");
                                        intent50.putExtra("V7_COUNTER_STATUS", bundleN);
                                        b.o.a.a.b(p1.this.K).d(intent50);
                                        Log.i("V7 counter status", bundleN.toString());
                                    }
                                    if (iArrI[3] == 33 && iArrI.length > 14) {
                                        com.e39.ak.e39ibus.app.t1.d.e0 = false;
                                        com.e39.ak.e39ibus.app.t1.c.b(iArrI, p1.this.K);
                                        Intent intent51 = new Intent("com.e39.ak.e39ibus.app.V7_INFO");
                                        intent51.putExtra("V7_DD", com.e39.ak.e39ibus.app.d3.c.a.a(new byte[]{(byte) iArrI[4], (byte) iArrI[5], (byte) iArrI[6], (byte) iArrI[7], (byte) iArrI[8], (byte) iArrI[9], (byte) iArrI[10], (byte) iArrI[11], (byte) iArrI[12], (byte) iArrI[13], (byte) iArrI[14]}));
                                        b.o.a.a.b(p1.this.K).d(intent51);
                                    }
                                    if (iArrI[3] == 49) {
                                        com.e39.ak.e39ibus.app.t1.c.c(p1.this.K, iArrI);
                                        Intent intent52 = new Intent("com.e39.ak.e39ibus.app.V7_INFO");
                                        intent52.putExtra("Timer", iArrI[4] + 1);
                                        intent52.putExtra("TimerData", com.e39.ak.e39ibus.app.d3.c.a.b(new int[]{iArrI[4], iArrI[5], iArrI[6], iArrI[7], iArrI[8], iArrI[9]}));
                                        b.o.a.a.b(p1.this.K).d(intent52);
                                    }
                                    if (iArrI[3] == 65) {
                                        com.e39.ak.e39ibus.app.t1.c.e(iArrI);
                                        Intent intent53 = new Intent("com.e39.ak.e39ibus.app.V7_INFO");
                                        intent53.putExtra("V7_LD", com.e39.ak.e39ibus.app.d3.c.a.a(new byte[]{(byte) iArrI[4], (byte) iArrI[5], (byte) iArrI[6], (byte) iArrI[7], (byte) iArrI[8], (byte) iArrI[9], (byte) iArrI[10], (byte) iArrI[11]}));
                                        b.o.a.a.b(p1.this.K).d(intent53);
                                    }
                                    if (iArrI[3] == 241) {
                                        com.e39.ak.e39ibus.app.t1.c.d(iArrI[4], p1.this.K);
                                    }
                                    if (iArrI[3] == 187) {
                                        Intent intent54 = new Intent("com.e39.ak.e39ibus.app.NEW_OBC_DATA");
                                        intent54.putExtra("OilTemperature", iArrI[5]);
                                        intent54.putExtra("OilPressure", iArrI[4]);
                                        b.o.a.a.b(p1.this.K).d(intent54);
                                    }
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent111113 = new Intent("MID_DATA");
                                    intent111113.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111113);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent111114 = new Intent("MID_DATA");
                                    intent111114.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111114);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent111115 = new Intent("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA");
                                    intent111115.putExtra("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111115);
                                }
                                int i118 = iArrI[3];
                                break;
                            case 200:
                                if (Objects.equals(o1.d0, "eKombi") && iArrI[3] == 35) {
                                    Intent intent55 = new Intent("com.e39.ak.e39ibus.app.NEW_OBC_DATA");
                                    if (com.e39.ak.e39ibus.app.j2.a.L1) {
                                        StringBuilder sb3 = new StringBuilder();
                                        while (i4 < iArrI.length - 1) {
                                            if (iArrI[i4] == 168) {
                                                sb3.append("°");
                                            } else if (iArrI[i4] == 162) {
                                                sb3.append("Ö");
                                            } else {
                                                sb3.append((char) iArrI[i4]);
                                            }
                                            i4++;
                                        }
                                        intent55.putExtra("EKOMBITEXT", sb3.toString());
                                    }
                                    int iV0 = o1.v0(iArrI);
                                    Log.i("oil temp", String.valueOf(iV0));
                                    o1.c1 = iV0;
                                    intent55.putExtra("com.e39.ak.e39ibus.app.NEW_OIL_DATA", iV0);
                                    b.o.a.a.b(p1.this.K).d(intent55);
                                }
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent111116 = new Intent("MID_DATA");
                                    intent111116.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111116);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent111117 = new Intent("MID_DATA");
                                    intent111117.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111117);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent111118 = new Intent("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA");
                                    intent111118.putExtra("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111118);
                                }
                                int i119 = iArrI[3];
                                break;
                            case 208:
                                if (iArrI[2] == 191 && iArrI[3] == 91) {
                                    o1.w1 = 40;
                                    o1.n.d(iArrI[4]);
                                    o1.n.c(iArrI[5]);
                                    o1.n.a(iArrI[6]);
                                    o1.n.b(iArrI[7]);
                                    p1.this.g(11, null);
                                    Log.i("LCM", "indic right: " + o1.n.v + " indicator left " + o1.n.w);
                                    if ((!o1.n.w && !o1.n.v) || (iArrI[6] & 4) == 4) {
                                        o1.k(iArrI[4]);
                                    }
                                    p1.this.c();
                                    if ((o1.e3 || o1.d3 || o1.i3 || o1.j3) && o1.L0 >= o1.H2 && !o1.n.f5554d && !o1.k3) {
                                        o1.f();
                                    }
                                    if ((o1.n.f5555e || o1.n.f5554d) && o1.k3) {
                                        o1.e();
                                    }
                                }
                                if (iArrI[2] == 63 && iArrI[3] == 162) {
                                    com.e39.ak.e39ibus.app.b1.c.f4810a = false;
                                }
                                if (iArrI[2] == 63 && iArrI[3] == 160) {
                                    com.e39.ak.e39ibus.app.b1.c.f4810a = true;
                                    try {
                                        if (z2.d0 != null) {
                                            Fragment fragmentH5 = z2.e0.h0("android:switcher:2131297457:" + z2.d0.getCurrentItem());
                                            p1 p1Var15 = p1.this;
                                            if (z2.d0.getCurrentItem() == (p1Var15.M.getString(p1Var15.K.getString(R.string.Key_BMWModel), "E39").equals("E46") ? 2 : 3) && fragmentH5 != null && iArrI.length > 20) {
                                                Intent intent56 = new Intent("com.e39.ak.e39ibus.app.NEW_LIGHT_DATA");
                                                intent56.putExtra("com.e39.ak.e39ibus.app.NEW_LIGHT_DATA", iArrI);
                                                b.o.a.a.b(p1.this.K).d(intent56);
                                            }
                                        }
                                    } catch (Exception e11) {
                                        e11.printStackTrace();
                                    }
                                    if (i1.f5171b && o1.H1 && iArrI.length < 18) {
                                        Intent intent57 = new Intent("IBUS_IDENTITY");
                                        intent57.putExtra("IDENT_DATA", iArrI);
                                        b.o.a.a.b(p1.this.K).d(intent57);
                                        o1.H1 = false;
                                    }
                                    if (com.e39.ak.e39ibus.app.r1.c.c0 && com.e39.ak.e39ibus.app.r1.c.g0) {
                                        for (int i30 = 0; i30 < iArrI[4]; i30++) {
                                            Log.i("Fault", iArrI[i4] + "");
                                            Intent intent58 = new Intent("IBUS_FAULTS");
                                            int i31 = i4 + 1;
                                            intent58.putExtra("FAULTCODE", new int[]{iArrI[i4], iArrI[i31]});
                                            intent58.putExtra("NUMBER_OF_FAULTCODES", iArrI[i31] & 31);
                                            i4 = i31 + 1;
                                            if (i30 == iArrI[4] - 1) {
                                                intent58.putExtra("LAST_FAULT", true);
                                            }
                                            b.o.a.a.b(p1.this.K).d(intent58);
                                        }
                                        if (iArrI[4] == 0) {
                                            Intent intent59 = new Intent("IBUS_FAULTS");
                                            intent59.putExtra("NUMBER_OF_FAULTCODES", 0);
                                            intent59.putExtra("LAST_FAULT", true);
                                            b.o.a.a.b(p1.this.K).d(intent59);
                                        }
                                    }
                                    if (com.e39.ak.e39ibus.app.r1.c.d0 && com.e39.ak.e39ibus.app.r1.c.g0) {
                                        Intent intent60 = new Intent("IBUS_FAULTS");
                                        intent60.putExtra("FAULT_DELETED", true);
                                        b.o.a.a.b(p1.this.K).d(intent60);
                                        com.e39.ak.e39ibus.app.r1.c.d0 = false;
                                    }
                                    if (iArrI.length > 20 && com.e39.ak.e39ibus.app.j2.a.I0) {
                                        o1.w1 = 10;
                                        o1.l(iArrI);
                                        if (iArrI.length <= 26 || o1.O0 || (!(Objects.equals(o1.d0, "logarithm") || Objects.equals(o1.d0, "LCM 4")) || Objects.equals(o1.q0, "E46"))) {
                                            if (o1.c1 <= 0) {
                                                z = false;
                                            }
                                            o1.d1 = o1.C0(iArrI);
                                            if (!d2.f4965b && (!com.e39.ak.e39ibus.app.j2.e.e0 || !o1.e1)) {
                                                if (iArrI.length > 26 && !o1.O0 && Objects.equals(com.e39.ak.e39ibus.app.j2.a.M0, "oiltemp")) {
                                                    i3 = o1.c1;
                                                    if (i3 == -500 && z) {
                                                        o1.n(i3);
                                                    } else {
                                                        o1.n(0);
                                                    }
                                                }
                                                if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.M0, "voltage")) {
                                                    o1.B(o1.d1);
                                                }
                                            }
                                            intent = new Intent("com.e39.ak.e39ibus.app.NEW_OBC_DATA");
                                            if (z) {
                                                intent.putExtra("com.e39.ak.e39ibus.app.NEW_OIL_DATA", o1.c1);
                                            }
                                            intent.putExtra("com.e39.ak.e39ibus.app.NEW_VOLTAGE_DATA", o1.d1);
                                            b.o.a.a.b(p1.this.K).d(intent);
                                            com.e39.ak.e39ibus.app.j2.a.I0 = false;
                                        } else {
                                            o1.c1 = o1.B0(iArrI);
                                        }
                                        z = true;
                                        o1.d1 = o1.C0(iArrI);
                                        if (!d2.f4965b) {
                                            if (iArrI.length > 26) {
                                                i3 = o1.c1;
                                                if (i3 == -500) {
                                                    o1.n(0);
                                                } else {
                                                    o1.n(0);
                                                }
                                            }
                                            if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.M0, "voltage")) {
                                                o1.B(o1.d1);
                                            }
                                        }
                                        intent = new Intent("com.e39.ak.e39ibus.app.NEW_OBC_DATA");
                                        if (z) {
                                            intent.putExtra("com.e39.ak.e39ibus.app.NEW_OIL_DATA", o1.c1);
                                        }
                                        intent.putExtra("com.e39.ak.e39ibus.app.NEW_VOLTAGE_DATA", o1.d1);
                                        b.o.a.a.b(p1.this.K).d(intent);
                                        com.e39.ak.e39ibus.app.j2.a.I0 = false;
                                    }
                                    if (c1.c0 && iArrI.length > 18) {
                                        Intent intent61 = new Intent(c1.h0);
                                        intent61.putExtra(c1.j0, iArrI);
                                        b.o.a.a.b(p1.this.K).d(intent61);
                                    }
                                }
                                if (iArrI[2] == 128 && iArrI[3] == 84) {
                                    String[] strArrI0 = o1.I0(iArrI);
                                    b.o.a.a.b(p1.this.K).d(new Intent("com.e39.ak.e39ibus.app.NEW_VEHINF_DATA"));
                                    if (com.e39.ak.e39ibus.app.j2.a.K0) {
                                        com.e39.ak.e39ibus.app.j2.a.K0 = false;
                                        if (!Objects.equals(strArrI0[0], o1.Q)) {
                                            o1.R = "";
                                        }
                                    }
                                }
                                o1.w1 = 34;
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent111119 = new Intent("MID_DATA");
                                    intent111119.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent111119);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent1111110 = new Intent("MID_DATA");
                                    intent1111110.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1111110);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent1111111 = new Intent("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA");
                                    intent1111111.putExtra("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1111111);
                                }
                                int i1110 = iArrI[3];
                                break;
                            default:
                                if (iArrI[0] != 128) {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent1111112 = new Intent("MID_DATA");
                                    intent1111112.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1111112);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    if (iArrI[0] == 128) {
                                        b2.f4872e = false;
                                    } else {
                                        b2.f4872e = false;
                                    }
                                    Intent intent1111113 = new Intent("MID_DATA");
                                    intent1111113.putExtra("MID_MESSAGE", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1111113);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    Intent intent1111114 = new Intent("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA");
                                    intent1111114.putExtra("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA", iArrI);
                                    b.o.a.a.b(p1.this.K).d(intent1111114);
                                }
                                int i1111 = iArrI[3];
                                break;
                        }
                    }
                } catch (Exception e12) {
                    e12.printStackTrace();
                }
            }
        }
    }

    public p1(Context context, Handler handler) {
        this.K = context;
        this.M = PreferenceManager.getDefaultSharedPreferences(context);
        com.e39.ak.e39ibus.app.f3.b bVar = new com.e39.ak.e39ibus.app.f3.b();
        this.S = bVar;
        this.N = new com.e39.ak.e39ibus.app.g3.a(bVar, context);
        this.J = handler;
        this.O = new e1(this.K);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c() {
        if (MainActivity.y.getBoolean(this.K.getString(R.string.Key_AutomaticThemeChange), false)) {
            if (!MainActivity.x.equals("Light") && !o1.n.f5554d && !o1.n.f5555e) {
                this.T = MainActivity.x;
                MainActivity.x = "Light";
                MainActivity.y.edit().putString(d(R.string.Key_Theme), "Light").apply();
                if (o1.s) {
                    com.e39.ak.e39ibus.app.j2.a.B0 = true;
                    return;
                } else {
                    b.o.a.a.b(this.K).d(new Intent("com.e39.ak.e39ibus.app.RECREATE_ACTIVITY"));
                    return;
                }
            }
            if (MainActivity.x.equals("Light")) {
                if (o1.n.f5554d || o1.n.f5555e) {
                    MainActivity.y.edit().putString(d(R.string.Key_Theme), this.T).apply();
                    MainActivity.x = this.T;
                    if (o1.s) {
                        com.e39.ak.e39ibus.app.j2.a.B0 = true;
                    } else {
                        b.o.a.a.b(this.K).d(new Intent("com.e39.ak.e39ibus.app.RECREATE_ACTIVITY"));
                    }
                }
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String d(int i2) {
        return this.K.getString(i2);
    }

    public void e(String str) {
        new Thread(new b(str)).start();
    }

    public boolean f(Context context) {
        return PreferenceManager.getDefaultSharedPreferences(context).getBoolean("WIDGET_ACTIVE", false);
    }

    public void g(int i2, int[] iArr) {
        if (this.J == null) {
            Log.e("mHandler", "is null");
            return;
        }
        Message message = new Message();
        message.obj = iArr;
        message.what = i2;
        this.J.sendMessage(message);
    }
    public void h(String str, int[] iArr, boolean z2) {
        byte b2;
        int i2;
        int iRound;
        int i3;
        try {
            try {
                Intent intent = new Intent("android.appwidget.action.APPWIDGET_UPDATE");
                intent.putExtra("appWidgetIds", AppWidgetManager.getInstance(this.K).getAppWidgetIds(new ComponentName(this.K, (Class<?>) IBUSAppWidget.class)));
                Intent intent2 = new Intent("com.e39.ak.e39ibus.app.NEW_OBC_DATA");
                if (z2) {
                    this.K.sendBroadcast(intent);
                }
                int iHashCode = str.hashCode();
                byte b3 = -1;
                if (iHashCode != -1567754070) {
                    if (iHashCode != 78032) {
                        if (iHashCode == 140201720 && str.equals("Sensor status")) {
                            b2 = 2;
                        } else {
                            b2 = -1;
                        }
                    } else if (str.equals("OBC")) {
                        b2 = 0;
                    } else {
                        b2 = -1;
                    }
                } else if (str.equals("Mileage")) {
                    b2 = 1;
                } else {
                    b2 = -1;
                }
                if (b2 == 0) {
                    String strM = o1.m(iArr);
                    b2 b2Var = new b2();
                    o1.W(iArr, strM);
                    switch (strM.hashCode()) {
                        case -1552781131:
                            if (strM.equals("AVGSpeed")) {
                                b3 = 4;
                            }
                            break;
                        case -359148522:
                            if (strM.equals("Consumption1")) {
                                b3 = 1;
                            }
                            break;
                        case -359148521:
                            if (strM.equals("Consumption2")) {
                                b3 = 2;
                            }
                            break;
                        case 78727453:
                            if (strM.equals("Range")) {
                                b3 = 3;
                            }
                            break;
                        case 1989569876:
                            if (strM.equals("Temperature")) {
                                b3 = 0;
                            }
                            break;
                    }
                    if (b3 != 0) {
                        try {
                            if (b3 == 1) {
                                String strC = com.e39.ak.e39ibus.app.j2.a.D0 ? b2Var.c(iArr, strM) : o1.W(iArr, strM);
                                intent2.putExtra("com.e39.ak.e39ibus.app.NEW_CONS1_DATA", strC);
                                if (!strC.isEmpty() && (strC.contains(".") || strC.contains(","))) {
                                    this.M.edit().putString("Latest_Consumption1", strC).apply();
                                }
                            } else if (b3 == 2) {
                                String strC2 = com.e39.ak.e39ibus.app.j2.a.D0 ? b2Var.c(iArr, strM) : o1.W(iArr, strM);
                                if (!strC2.isEmpty() && (strC2.contains(".") || strC2.contains(","))) {
                                    intent2.putExtra("com.e39.ak.e39ibus.app.NEW_CONS2_DATA", strC2);
                                    this.M.edit().putString("Latest_Consumption2", strC2).apply();
                                }
                            } else if (b3 == 3) {
                                String strC3 = com.e39.ak.e39ibus.app.j2.a.D0 ? b2Var.c(iArr, strM) : o1.W(iArr, strM);
                                if (!strC3.isEmpty()) {
                                    intent2.putExtra("com.e39.ak.e39ibus.app.NEW_RANGE_DATA", strC3);
                                    this.M.edit().putString("Latest_Range", strC3).apply();
                                }
                            } else if (b3 == 4) {
                                String strC4 = com.e39.ak.e39ibus.app.j2.a.D0 ? b2Var.c(iArr, strM) : o1.W(iArr, strM);
                                if (!strC4.isEmpty() && (strC4.contains(".") || strC4.contains(","))) {
                                    intent2.putExtra("com.e39.ak.e39ibus.app.NEW_AVG_DATA", strC4);
                                    this.M.edit().putString("Latest_AVGSpeed", strC4).apply();
                                }
                            }
                        } catch (Exception unused) {
                        }
                    } else if (com.e39.ak.e39ibus.app.j2.a.D0) {
                        intent2.putExtra("com.e39.ak.e39ibus.app.NEW_TEMP_DATA", String.valueOf(o1.e2));
                    } else {
                        intent2.putExtra("com.e39.ak.e39ibus.app.NEW_TEMP_DATA", o1.W(iArr, strM));
                    }
                } else if (b2 == 1) {
                    int iG0 = o1.G0(iArr);
                    intent2.putExtra("com.e39.ak.e39ibus.app.NEW_MILEAGE_DATA", iG0);
                    if (this.M.getBoolean(this.K.getString(R.string.Key_SaveLatestOBCData), false)) {
                        this.M.edit().putString("Latest_Mileage", String.valueOf(iG0)).apply();
                    }
                } else if (b2 == 2) {
                    if (iArr.length > 11) {
                        iRound = o1.F0(iArr);
                        int i4 = this.M.getInt(d(R.string.Key_Cons1UsedFuel), 0) > 0 ? this.M.getInt(d(R.string.Key_Cons1UsedFuel), 1) : 0;
                        int i5 = this.M.getInt(d(R.string.Key_Cons2UsedFuel), 0) > 0 ? this.M.getInt(d(R.string.Key_Cons2UsedFuel), 1) : 0;
                        int i6 = this.M.getInt(d(R.string.Key_AVGUsedFuel), 0) > 0 ? this.M.getInt(d(R.string.Key_AVGUsedFuel), 1) : 0;
                        int i7 = this.P;
                        if (iRound < i7) {
                            i4 += i7 - iRound;
                            i5 += i7 - iRound;
                            i6 += i7 - iRound;
                        }
                        this.M.edit().putInt(d(R.string.Key_Cons1UsedFuel), i4).apply();
                        this.M.edit().putInt(d(R.string.Key_Cons2UsedFuel), i5).apply();
                        this.M.edit().putInt(d(R.string.Key_AVGUsedFuel), i6).apply();
                        Log.i("fuel last", "" + this.P + " now " + iRound);
                        Log.i("used fuel", " " + i4 + ", " + i5 + ", " + i6);
                        if (this.M.getBoolean(d(R.string.Key_LowBCCalc), false)) {
                            if (i4 == 0 || i5 == 0) {
                                i4 = 1;
                                i5 = 1;
                            }
                            try {
                                int i8 = this.M.getInt(d(R.string.Key_Cons1DrivDistance), 1) > 1 ? this.M.getInt(d(R.string.Key_Cons1DrivDistance), 1) : 1;
                                i3 = this.M.getInt(d(R.string.Key_Cons2DrivDistance), 1) > 1 ? this.M.getInt(d(R.string.Key_Cons2DrivDistance), 1) : 1;
                                float fRound = Math.round((i4 / i8) * 1000.0f) / 10.0f;
                                float fRound2 = Math.round((i5 / i3) * 1000.0f) / 10.0f;
                                int i9 = (i8 / i4) * iRound;
                                String strValueOf = String.valueOf(fRound);
                                String strValueOf2 = String.valueOf(fRound2);
                                String strValueOf3 = String.valueOf(i9);
                                if (!Objects.equals(o1.S0, "") && !Objects.equals(o1.S0, "en")) {
                                    strValueOf = strValueOf.replace(".", ",");
                                    strValueOf2 = strValueOf2.replace(".", ",");
                                    strValueOf3 = strValueOf3.replace(".", ",");
                                }
                                intent2.putExtra("com.e39.ak.e39ibus.app.NEW_CONS1_DATA", strValueOf);
                                intent2.putExtra("com.e39.ak.e39ibus.app.NEW_CONS2_DATA", strValueOf2);
                                intent2.putExtra("com.e39.ak.e39ibus.app.NEW_RANGE_DATA", strValueOf3);
                                Log.i("low bc calc", "cons1 " + strValueOf + ", cons2 " + strValueOf2 + ", range " + strValueOf3);
                                this.M.edit().putString("Latest_Consumption1", String.valueOf(fRound)).apply();
                                this.M.edit().putString("Latest_Consumption2", String.valueOf(fRound2)).apply();
                                this.M.edit().putString("Latest_Range", String.valueOf(i9)).apply();
                            } catch (Exception e2) {
                                e2.printStackTrace();
                            }
                        }
                    } else {
                        try {
                            float fFloatValue = Float.valueOf(this.M.getString("Latest_Consumption1", "0").replace(",", ".")).floatValue();
                            int iIntValue = Integer.valueOf(this.M.getString("Latest_Range", "1")).intValue();
                            i2 = (int) ((fFloatValue / 100.0f) * iIntValue);
                            try {
                                Log.i("calc fuel", "c " + fFloatValue + " r " + iIntValue + " f " + i2);
                                iRound = Objects.equals(com.e39.ak.e39ibus.app.j2.a.y0, "gal") ? o1.t2 ? Math.round(i2 * 0.264172f) : Math.round(i2 * 0.219969f) : i2;
                                try {
                                    o1.J = String.valueOf(iRound);
                                    int i10 = this.M.getInt(d(R.string.Key_Cons1UsedFuel), 0) > 0 ? this.M.getInt(d(R.string.Key_Cons1UsedFuel), 1) : 1;
                                    int i11 = this.M.getInt(d(R.string.Key_Cons2UsedFuel), 0) > 0 ? this.M.getInt(d(R.string.Key_Cons2UsedFuel), 1) : 1;
                                    i3 = this.M.getInt(d(R.string.Key_AVGUsedFuel), 0) > 0 ? this.M.getInt(d(R.string.Key_AVGUsedFuel), 1) : 1;
                                    int i12 = this.P;
                                    if (iRound < i12) {
                                        i10 += i12 - iRound;
                                        i11 += i12 - iRound;
                                        i3 += i12 - iRound;
                                    }
                                    this.M.edit().putInt(d(R.string.Key_Cons1UsedFuel), i10).apply();
                                    this.M.edit().putInt(d(R.string.Key_Cons2UsedFuel), i11).apply();
                                    this.M.edit().putInt(d(R.string.Key_AVGUsedFuel), i3).apply();
                                } catch (Exception e3) {
                                    i2 = iRound;
                                    e = e3;
                                    e.printStackTrace();
                                    iRound = i2;
                                }
                            } catch (Exception e4) {
                                e = e4;
                            }
                        } catch (Exception e5) {
                            e = e5;
                            i2 = 0;
                        }
                    }
                    this.P = iRound;
                    int i13 = iRound + this.M.getInt("FuelLevelOffset", 0);
                    intent2.putExtra("com.e39.ak.e39ibus.app.NEW_FUEL_DATA", i13);
                    if (this.M.getBoolean(this.K.getString(R.string.Key_SaveLatestOBCData), false)) {
                        this.M.edit().putString("Latest_Fuellevel", String.valueOf(i13)).apply();
                    }
                }
                b.o.a.a.b(this.K).d(intent2);
            } catch (Exception e6) {
                e = e6;
                e.printStackTrace();
            }
        } catch (Error e7) {
            e = e7;
            e.printStackTrace();
        }
    }
}
