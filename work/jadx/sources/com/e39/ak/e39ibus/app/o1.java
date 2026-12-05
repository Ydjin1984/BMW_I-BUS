package com.e39.ak.e39ibus.app;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.CountDownTimer;
import android.os.Looper;
import android.util.Base64;
import android.util.Log;
import com.e39.ak.e39ibus.app.NotificationListener.NotificationService;
import java.io.UnsupportedEncodingException;
import java.lang.reflect.Array;
import java.nio.charset.StandardCharsets;
import java.text.Normalizer;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Collections;
import java.util.Locale;
import java.util.Objects;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: compiled from: IBUS.java */
/* JADX INFO: loaded from: classes.dex */
public class o1 {
    public static int B0;
    public static boolean C0;
    static Timer Y3;
    static boolean Y4;
    static TimerTask Z3;
    static boolean Z4;
    static Timer a4;
    static boolean a5;
    static TimerTask b4;
    static boolean b5;
    static Timer c4;
    static TimerTask d4;
    static Timer g4;
    static TimerTask h4;
    static Timer p2;
    static TimerTask q2;
    static int y2;
    static long y4;
    static long z4;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f5538a = d.a.a.a.a(3269240312503140645L);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f5539b = d.a.a.a.a(3269240260963533093L);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f5540c = d.a.a.a.a(3269240187949089061L);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final String f5541d = d.a.a.a.a(3269240132114514213L);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final String f5542e = d.a.a.a.a(3269240123524579621L);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final String f5543f = d.a.a.a.a(3269240067690004773L);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final String f5544g = d.a.a.a.a(3269240059100070181L);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final String f5545h = d.a.a.a.a(3269247708436824357L);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final String f5546i = d.a.a.a.a(3269247678372053285L);
    private static final String m = d.a.a.a.a(3269247480803557669L);
    private static final String n = d.a.a.a.a(3269247416379048229L);
    private static final String o = d.a.a.a.a(3269247390609244453L);
    private static final String p = d.a.a.a.a(3269247343364604197L);
    private static final String q = d.a.a.a.a(3269247283235062053L);
    static final int[] j = {208, 7, 191, 91, 64, 0, 4, 0, 119};
    static final int[] k = {208, 7, 191, 91, 32, 0, 4, 0, 119};
    static final int[] l = {171, 3, 170, 1, 3};
    public static boolean r = false;
    public static boolean s = false;
    public static boolean t = false;
    public static boolean u = false;
    public static boolean v = false;
    public static boolean w = false;
    public static boolean x = false;
    public static boolean y = false;
    public static int z = 64;
    public static boolean A = false;
    public static String B = d.a.a.a.a(3269247274645127461L);
    public static String C = d.a.a.a.a(3269247270350160165L);
    public static String D = d.a.a.a.a(3269247248875323685L);
    public static String E = d.a.a.a.a(3269247244580356389L);
    public static String F = d.a.a.a.a(3269247257465258277L);
    public static String G = d.a.a.a.a(3269247253170290981L);
    public static String H = d.a.a.a.a(3269247231695454501L);
    public static String I = d.a.a.a.a(3269247227400487205L);
    public static String J = d.a.a.a.a(3269247240285389093L);
    public static String K = d.a.a.a.a(3269247235990421797L);
    public static String L = d.a.a.a.a(3269247210220618021L);
    public static String M = d.a.a.a.a(3269247218810552613L);
    public static String N = d.a.a.a.a(3269247197335716133L);
    public static String O = d.a.a.a.a(3269247205925650725L);
    public static String P = d.a.a.a.a(3269247201630683429L);
    public static String Q = d.a.a.a.a(3269248275372507429L);
    public static String R = d.a.a.a.a(3269248288257409317L);
    public static int S = 0;
    public static int T = 500;
    public static boolean U = true;
    public static String V = d.a.a.a.a(3269248283962442021L);
    public static boolean W = true;
    public static String X = d.a.a.a.a(3269248245307736357L);
    public static int Y = 95;
    public static boolean Z = false;
    public static boolean a0 = true;
    public static double b0 = 1.0d;
    public static int c0 = 0;
    public static String d0 = d.a.a.a.a(3269248223832899877L);
    public static int e0 = 0;
    public static float f0 = 0.55f;
    public static float g0 = 0.15f;
    public static float h0 = 0.0f;
    public static boolean i0 = false;
    public static boolean j0 = false;
    public static int[] k0 = {63, 3, 208, 11, 231};
    public static int[] l0 = {63, 4, 91, 11, 1, 106};
    public static boolean m0 = false;
    public static int[] n0 = {104, 3, 0, 121, 18};
    public static int[] o0 = {104, 3, 128, 18, 249};
    public static int[] p0 = {192, 3, 128, 20, 87};
    public static String q0 = d.a.a.a.a(3269248198063096101L);
    public static String r0 = d.a.a.a.a(3269248176588259621L);
    public static String s0 = d.a.a.a.a(3269248172293292325L);
    public static String t0 = d.a.a.a.a(3269248185178194213L);
    public static String u0 = d.a.a.a.a(3269248180883226917L);
    public static String v0 = d.a.a.a.a(3269248159408390437L);
    public static String w0 = d.a.a.a.a(3269248155113423141L);
    public static String x0 = d.a.a.a.a(3269248167998325029L);
    public static String y0 = d.a.a.a.a(3269248163703357733L);
    public static String z0 = d.a.a.a.a(3269248142228521253L);
    public static String A0 = d.a.a.a.a(3269248137933553957L);
    public static int D0 = 0;
    public static int E0 = 0;
    public static int[] F0 = {128, 3, 208, 83, 0};
    public static int[] G0 = {128, 3, 0, 83, 208};
    public static String H0 = d.a.a.a.a(3269248150818455845L);
    public static String I0 = d.a.a.a.a(3269248146523488549L);
    public static String J0 = d.a.a.a.a(3269248125048652069L);
    public static boolean K0 = false;
    public static int L0 = 0;
    public static long M0 = 0;
    public static int[] N0 = {104, 3, 128, 16, 251};
    public static boolean O0 = false;
    public static boolean P0 = false;
    public static char Q0 = '0';
    public static boolean R0 = false;
    public static String S0 = d.a.a.a.a(3269248120753684773L);
    public static int T0 = 0;
    public static boolean U0 = false;
    public static boolean V0 = false;
    public static boolean W0 = false;
    public static boolean X0 = false;
    public static boolean Y0 = false;
    public static boolean Z0 = false;
    public static boolean a1 = false;
    public static int b1 = 0;
    public static int c1 = 0;
    public static int d1 = 0;
    public static boolean e1 = false;

    @Deprecated
    public static boolean f1 = false;
    public static String g1 = d.a.a.a.a(3269248133638586661L);
    public static int h1 = 0;
    public static boolean i1 = true;
    public static boolean j1 = true;
    public static boolean k1 = true;
    public static boolean l1 = true;
    public static boolean m1 = false;
    public static boolean n1 = false;
    public static String o1 = d.a.a.a.a(3269248129343619365L);
    public static String p1 = d.a.a.a.a(3269248082098979109L);
    public static String q1 = d.a.a.a.a(3269248017674469669L);
    public static boolean r1 = false;
    static boolean s1 = false;
    static boolean t1 = false;
    static int u1 = 0;
    static boolean v1 = false;
    static int w1 = -1;
    static boolean x1 = false;
    static boolean y1 = false;
    static boolean z1 = false;
    static boolean A1 = false;
    static boolean B1 = false;
    static boolean C1 = false;
    static boolean D1 = false;
    static boolean E1 = false;
    static boolean F1 = false;
    public static boolean G1 = false;
    public static boolean H1 = false;
    public static boolean I1 = false;
    static boolean J1 = false;
    public static boolean K1 = false;
    public static boolean L1 = false;
    static boolean M1 = false;
    static int N1 = 10;
    static int O1 = 3000;
    static String P1 = d.a.a.a.a(3269247991904665893L);
    static long Q1 = 0;
    static String R1 = d.a.a.a.a(3269247970429829413L);
    static String S1 = d.a.a.a.a(3269247966134862117L);
    static String T1 = d.a.a.a.a(3269247979019764005L);
    static String U1 = d.a.a.a.a(3269247974724796709L);
    static Double V1 = Double.valueOf(0.0d);
    static long W1 = 0;
    static String X1 = d.a.a.a.a(3269247948954992933L);
    static boolean Y1 = false;
    static int Z1 = 0;
    static boolean a2 = false;
    static boolean b2 = false;
    static int c2 = 500;
    static int d2 = 0;
    static int e2 = 0;
    static String f2 = d.a.a.a.a(3269247961839894821L);
    static String g2 = d.a.a.a.a(3269247936070091045L);
    static int h2 = 105;
    static int i2 = 75;
    static int j2 = 0;
    static int k2 = 0;
    static String l2 = d.a.a.a.a(3269247918890221861L);
    static int m2 = 4;
    static int[] n2 = {104, 5, 128, 26, 48, 0, 199};
    static boolean o2 = false;
    static String r2 = d.a.a.a.a(3269247914595254565L);
    public static String s2 = d.a.a.a.a(3269247901710352677L);
    public static boolean t2 = true;
    static String[] u2 = {d.a.a.a.a(3269247906005319973L), d.a.a.a.a(3269247867350614309L), d.a.a.a.a(3269247845875777829L), d.a.a.a.a(3269247837285843237L)};
    static double v2 = 1.0d;
    static int[] w2 = {255, 255, 255, 255};
    static int[] x2 = {208, 3, 63, 160, 76};
    static boolean z2 = false;
    static int A2 = 0;
    static int B2 = 0;
    static int[] C2 = {63, 3, 208, 159, 115};
    static boolean D2 = false;
    static boolean E2 = false;
    static boolean F2 = false;
    static boolean G2 = false;
    static int H2 = 1;
    static boolean I2 = false;
    static int J2 = 0;
    static boolean K2 = false;
    static boolean L2 = false;
    static boolean M2 = false;
    static boolean N2 = false;
    static boolean O2 = false;
    static boolean P2 = false;
    static boolean Q2 = false;
    static boolean R2 = true;
    static boolean S2 = true;
    static String T2 = d.a.a.a.a(3269247794336170277L);
    static boolean U2 = false;
    static boolean V2 = false;
    static boolean W2 = false;
    static long X2 = 0;
    static boolean Y2 = false;
    static int Z2 = 0;
    static int a3 = 0;
    static boolean b3 = true;
    static String c3 = d.a.a.a.a(3269247785746235685L);
    static boolean d3 = false;
    static boolean e3 = false;
    static boolean f3 = false;
    static boolean g3 = false;
    static int h3 = 110;
    static boolean i3 = false;
    static boolean j3 = false;
    public static boolean k3 = false;
    static int l3 = 0;
    static int m3 = 0;
    static int n3 = 0;
    static int o3 = 0;
    static int p3 = 0;
    static int q3 = 0;
    static int r3 = 0;
    static int s3 = 0;
    static int t3 = 0;
    static int u3 = 0;
    static int v3 = 0;
    static int w3 = 0;
    static int x3 = 0;
    static int y3 = 0;
    static int z3 = 0;
    static boolean A3 = false;
    static ArrayList<Integer> B3 = new ArrayList<>();
    static int[] C3 = {63, 4, 208, 8, 0, 227};
    static int D3 = 0;
    static boolean E3 = false;
    static boolean F3 = false;
    static boolean G3 = false;
    static boolean H3 = false;
    static char I3 = '0';
    static boolean J3 = false;
    static long K3 = 0;
    static boolean L3 = false;
    static boolean M3 = false;
    static long N3 = 0;
    static boolean O3 = false;
    static boolean P3 = false;
    static boolean Q3 = false;
    static boolean R3 = false;
    static long S3 = 0;
    static boolean T3 = false;
    static boolean U3 = false;
    static boolean V3 = false;
    static boolean W3 = false;
    static int[] X3 = {80, 4, 91, 58, 1, 52};
    static int e4 = 2000;
    static int f4 = 2000;
    static int[] i4 = {63, 6, 0, 12, 0, 0, 0, 53};
    static int[] j4 = {63, 6, 0, 12, 2, 60, 0, 11};
    static int[] k4 = {63, 6, 0, 12, 2, 59, 0, 12};
    static int[] l4 = {63, 6, 0, 12, 1, 60, 0, 8};
    static int[] m4 = {63, 6, 0, 12, 1, 59, 0, 15};
    static int[] n4 = {63, 6, 0, 12, 2, 60, 1, 10};
    static int[] o4 = {63, 6, 0, 12, 2, 59, 1, 13};
    static int[] p4 = {63, 6, 0, 12, 1, 59, 1, 14};
    static int[] q4 = {63, 6, 0, 12, 1, 60, 1, 9};
    static int[] r4 = {63, 5, 81, 12, 3, 0, 0};
    static int[] s4 = {63, 5, 155, 12, 3, 0, 0};
    static int[] t4 = {63, 5, 81, 12, 4, 0, 0};
    static int[] u4 = {63, 5, 155, 12, 4, 0, 0};
    static int[] v4 = {63, 5, 155, 12, 0, 0, 0};
    static int[] w4 = {63, 5, 81, 12, 0, 0, 0};
    static boolean x4 = false;
    static long A4 = 0;
    static long B4 = 0;
    static long C4 = 0;
    static long D4 = 0;
    static long E4 = 0;
    static long F4 = 0;
    static boolean G4 = false;
    static long H4 = 0;
    static int I4 = 0;
    static int J4 = 0;
    static int K4 = 0;
    static int[] L4 = {104, 26, 128, 35, 98, 48, 7};
    static boolean M4 = false;
    static boolean N4 = true;
    static boolean O4 = false;
    static long P4 = 0;
    static int[] Q4 = {128, 4, 255, 87, 2, 46};
    static boolean R4 = true;
    static boolean S4 = false;
    static boolean T4 = false;
    static boolean U4 = false;
    static boolean V4 = false;
    static boolean W4 = false;
    static boolean X4 = true;
    static int c5 = 3000;
    static int[] d5 = {63, 6, 0, 12, 0, 80, 1, 0};
    static int[] e5 = {63, 6, 0, 12, 0, 40, 1, 0};
    static int[] f5 = {63, 5, 0, 12, 97, 1, 86};
    static boolean g5 = false;
    static boolean h5 = false;
    static boolean i5 = false;
    static boolean j5 = false;
    static boolean k5 = false;
    static boolean l5 = false;
    static boolean m5 = false;
    static boolean n5 = true;
    static int[] o5 = {63, 3, 128, 48, 140};
    static int[] p5 = {63, 3, 128, 159, 35};
    static int[] q5 = {63, 5, 128, 12, 18, 1, 165};
    static int[] r5 = {63, 5, 128, 12, 18, 4, 160};
    static int[] s5 = {63, 5, 128, 12, 18, 2, 166};
    static boolean t5 = false;
    static boolean u5 = false;
    static boolean v5 = false;
    static boolean w5 = true;
    static boolean x5 = true;
    static int y5 = 0;
    static boolean z5 = false;
    static boolean A5 = false;
    static boolean B5 = false;
    static boolean C5 = false;
    static String D5 = d.a.a.a.a(3269247772861333797L);
    static String E5 = d.a.a.a.a(3269246630400033061L);
    static String F5 = d.a.a.a.a(3269246626105065765L);
    static String G5 = d.a.a.a.a(3269246608925196581L);
    static String H5 = d.a.a.a.a(3269246587450360101L);
    static String I5 = d.a.a.a.a(3269246527320817957L);
    static String J5 = d.a.a.a.a(3269246501551014181L);
    static boolean K5 = false;
    static int L5 = 0;
    static CountDownTimer M5 = new c(1200000, 20000);
    static CountDownTimer N5 = new d(60000, 15000);
    static int O5 = 1;
    static boolean P5 = false;
    static int Q5 = 0;
    static int[] R5 = {63, 3, 107, 158, 201};
    static int[] S5 = {63, 4, 107, 12, 0, 92};
    private static int T5 = 65;
    private static int U5 = 1;
    private static int V5 = 4;
    private static int W5 = 8;
    private static int X5 = 16;
    private static CountDownTimer Y5 = new e(800, 800);
    private static boolean Z5 = false;
    private static boolean a6 = false;

    /* JADX INFO: compiled from: IBUS.java */
    class a extends TimerTask {
        a() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            if (Objects.equals(o1.q0, d.a.a.a.a(3269232950929195301L))) {
                UsbService.w(o1.l0(o1.v4), false);
            } else {
                UsbService.w(o1.l4, false);
            }
            o1.E4 = System.currentTimeMillis() - o1.E4;
            System.out.println(d.a.a.a.a(3269232933749326117L) + o1.E4);
            System.out.println(d.a.a.a.a(3269233964541477157L) + String.valueOf(o1.E4 - o1.C4));
        }
    }

    /* JADX INFO: compiled from: IBUS.java */
    class b extends TimerTask {
        b() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            com.e39.ak.e39ibus.app.f1.a.a();
        }
    }

    /* JADX INFO: compiled from: IBUS.java */
    class c extends CountDownTimer {
        c(long j, long j2) {
            super(j, j2);
        }

        @Override // android.os.CountDownTimer
        public void onFinish() {
        }

        @Override // android.os.CountDownTimer
        public void onTick(long j) {
            UsbService.u = true;
            UsbService.w(o1.z0(), false);
        }
    }

    /* JADX INFO: compiled from: IBUS.java */
    class d extends CountDownTimer {
        d(long j, long j2) {
            super(j, j2);
        }

        @Override // android.os.CountDownTimer
        public void onFinish() {
            UsbService.w(o1.z0(), false);
        }

        @Override // android.os.CountDownTimer
        public void onTick(long j) {
            o1.t5 = true;
            UsbService.w(o1.N0, false);
        }
    }

    /* JADX INFO: compiled from: IBUS.java */
    class e extends CountDownTimer {
        e(long j, long j2) {
            super(j, j2);
        }

        @Override // android.os.CountDownTimer
        public void onFinish() {
            o1.B2 = 0;
            o1.A2 = 0;
            o1.E2 = false;
            o1.D2 = false;
            o1.m0 = false;
            o1.F2 = false;
        }

        @Override // android.os.CountDownTimer
        public void onTick(long j) {
        }
    }

    /* JADX INFO: compiled from: IBUS.java */
    class f extends TimerTask {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ boolean f5547b;

        f(boolean z) {
            this.f5547b = z;
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            try {
                if (this.f5547b) {
                    o1.o2 = false;
                    UsbService.w(o1.n2, true);
                    UsbService.w(o1.n2, false);
                    try {
                        Thread.sleep(100L);
                    } catch (InterruptedException e2) {
                        e2.printStackTrace();
                    }
                }
                if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.M0, d.a.a.a.a(3269233861462262053L))) {
                    UsbService.w(o1.n2, false);
                } else {
                    String str = com.e39.ak.e39ibus.app.j2.a.M0;
                    byte b2 = -1;
                    switch (str.hashCode()) {
                        case -1456949082:
                            if (str.equals(d.a.a.a.a(3269233762678014245L))) {
                                b2 = 2;
                            }
                            break;
                        case 109641799:
                            if (str.equals(d.a.a.a.a(3269233839987425573L))) {
                                b2 = 0;
                            }
                            break;
                        case 632380254:
                            if (str.equals(d.a.a.a.a(3269233728318275877L))) {
                                b2 = 3;
                            }
                            break;
                        case 952211966:
                            if (str.equals(d.a.a.a.a(3269233797037752613L))) {
                                b2 = 1;
                            }
                            break;
                    }
                    if (b2 == 0) {
                        o1.v(o1.K4);
                    } else if (b2 == 1) {
                        o1.d(o1.b1);
                    } else if (b2 == 2) {
                        int i2 = o1.c1;
                        if (i2 == -500) {
                            o1.n(0);
                        } else {
                            o1.n(i2);
                        }
                    } else if (b2 == 3) {
                        o1.B(o1.d1);
                    }
                }
                NotificationService.f4459b = false;
            } catch (Error | Exception unused) {
            }
        }
    }

    /* JADX INFO: compiled from: IBUS.java */
    class g implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ int f5548b;

        g(int i2) {
            this.f5548b = i2;
        }

        @Override // java.lang.Runnable
        public void run() {
            v1.F0 = (boolean[][]) Array.newInstance((Class<?>) boolean.class, 100, 23);
            v1.G0 = new int[100];
            v1.l2(this.f5548b, MainActivity.y);
            o1.Z2 = MainActivity.y.getInt(d.a.a.a.a(3269233693958537509L) + String.valueOf(this.f5548b) + d.a.a.a.a(3269233608059191589L), this.f5548b);
            Log.d(d.a.a.a.a(3269233599469256997L), String.valueOf(o1.Z2));
            for (int i2 = 0; i2 < o1.Z2; i2++) {
                v1.k2(i2, this.f5548b, MainActivity.y);
                v1.q2(i2);
            }
            v1.f0 = true;
            int i3 = 0;
            while (v1.f0) {
                long jCurrentTimeMillis = System.currentTimeMillis();
                long jCurrentTimeMillis2 = System.currentTimeMillis();
                boolean z = true;
                for (long jCurrentTimeMillis3 = 0; jCurrentTimeMillis3 < v1.G0[i3] * 100; jCurrentTimeMillis3 = System.currentTimeMillis() - jCurrentTimeMillis2) {
                    if (jCurrentTimeMillis3 == 0 && z) {
                        o1.y(v1.F0[i3]);
                        z = false;
                    }
                    if (System.currentTimeMillis() - jCurrentTimeMillis == 2000) {
                        o1.y(v1.F0[i3]);
                        jCurrentTimeMillis = System.currentTimeMillis();
                    }
                }
                if (i3 == o1.Z2) {
                    UsbService.w(o1.C2, true);
                    break;
                }
                i3++;
            }
            v1.f2();
            v1.f0 = false;
        }
    }

    /* JADX INFO: compiled from: IBUS.java */
    class h implements Runnable {
        h() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                o1.r1();
            } catch (InterruptedException e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: IBUS.java */
    class i extends TimerTask {
        i() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            if (Objects.equals(o1.q0, d.a.a.a.a(3269233500685009189L))) {
                UsbService.w(o1.l0(o1.w4), false);
            } else {
                UsbService.w(o1.k4, false);
            }
            long jCurrentTimeMillis = System.currentTimeMillis();
            o1.C4 = jCurrentTimeMillis - o1.C4;
            o1.D4 = jCurrentTimeMillis - o1.D4;
            System.out.println(d.a.a.a.a(3269233483505140005L) + o1.D4);
            o1.A4 = 0L;
            o1.H4 = System.currentTimeMillis();
        }
    }

    /* JADX INFO: compiled from: IBUS.java */
    class j extends TimerTask {
        j() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            if (Objects.equals(o1.q0, d.a.a.a.a(3269232310979068197L))) {
                UsbService.w(o1.l0(o1.w4), false);
            } else {
                UsbService.w(o1.j4, false);
            }
            o1.F4 = System.currentTimeMillis() - o1.F4;
            System.out.println(d.a.a.a.a(3269232293799199013L) + o1.F4);
            System.out.println(d.a.a.a.a(3269232195014951205L) + String.valueOf(o1.F4 - o1.D4));
        }
    }

    /* JADX INFO: compiled from: IBUS.java */
    class k extends TimerTask {
        k() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            if (Objects.equals(o1.q0, d.a.a.a.a(3269232079050834213L))) {
                UsbService.w(o1.l0(o1.v4), false);
            } else {
                UsbService.w(o1.m4, false);
            }
            o1.C4 = System.currentTimeMillis() - o1.C4;
            System.out.println(d.a.a.a.a(3269232061870965029L) + o1.C4);
            o1.B4 = 0L;
            o1.H4 = System.currentTimeMillis();
        }
    }

    /* JADX INFO: compiled from: IBUS.java */
    static class l extends Thread {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        boolean f5549b = false;

        l() {
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            this.f5549b = true;
            while (this.f5549b) {
                if (!o1.k3) {
                    this.f5549b = false;
                    break;
                }
                if (!o1.m0 && !o1.A1 && !o1.z2) {
                    if (!o1.d3 && (!o1.f3 || !o1.g3)) {
                        o1.l3 = 0;
                        o1.m3 = 0;
                    } else if (Objects.equals(o1.q0, d.a.a.a.a(3269232001741422885L))) {
                        o1.l3 = 8;
                        o1.m3 = 2;
                    } else if (Objects.equals(o1.q0, d.a.a.a.a(3269231984561553701L))) {
                        o1.l3 = 16;
                        o1.m3 = 32;
                    } else if (o1.O0) {
                        o1.l3 = 2;
                        o1.m3 = 64;
                    } else {
                        o1.l3 = 1;
                        o1.m3 = 32;
                    }
                    if (!o1.i3 && (!o1.f3 || !o1.g3)) {
                        o1.n3 = 0;
                        o1.o3 = 0;
                        if (o1.d3 && !Objects.equals(o1.q0, d.a.a.a.a(3269231838532665637L)) && !o1.q0.equals(d.a.a.a.a(3269231821352796453L))) {
                            o1.l3 = 1;
                        }
                        if (!Objects.equals(o1.q0, d.a.a.a.a(3269231799877959973L)) && !o1.d3) {
                            o1.l3 = 0;
                        }
                    } else if (Objects.equals(o1.q0, d.a.a.a.a(3269231963086717221L))) {
                        o1.n3 = 64;
                        o1.o3 = 8;
                        o1.q3 = 4;
                        o1.p3 = 129;
                    } else if (Objects.equals(o1.q0, d.a.a.a.a(3269231945906848037L))) {
                        o1.l3 = 16;
                        o1.m3 = 32;
                    } else if (o1.O0) {
                        o1.o3 = 12;
                        o1.n3 = 48;
                    } else {
                        o1.n3 = 8;
                        o1.o3 = 16;
                        if (MainActivity.y.getBoolean(d.a.a.a.a(3269231907252142373L), true)) {
                            o1.o3 += 8;
                            o1.l3 += 2;
                        }
                    }
                    if (!o1.e3 || (o1.f3 && o1.g3)) {
                        o1.r3 = 0;
                    } else if (Objects.equals(o1.q0, d.a.a.a.a(3269232882209718565L))) {
                        o1.r3 = 1;
                    } else if (Objects.equals(o1.q0, d.a.a.a.a(3269232865029849381L))) {
                        o1.r3 = 16;
                    } else if (o1.O0) {
                        o1.r3 = 12;
                    } else {
                        o1.r3 = 68;
                    }
                    if (!o1.j3 && (!o1.f3 || !o1.g3)) {
                        o1.s3 = 0;
                    } else if (o1.O0) {
                        o1.s3 = 1;
                    } else {
                        o1.s3 = 2;
                    }
                    if (!o1.f3 || !o1.g3) {
                        o1.t3 = 0;
                        o1.u3 = 0;
                    } else if (Objects.equals(o1.q0, d.a.a.a.a(3269232860734882085L))) {
                        o1.u3 = 4;
                        o1.t3 = 2;
                    } else if (o1.O0) {
                        o1.u3 = 1;
                        o1.t3 = 128;
                    } else {
                        o1.u3 = 16;
                        o1.t3 = 32;
                    }
                    UsbService.w(o1.g(), false);
                    try {
                        Thread.sleep(2000L);
                    } catch (InterruptedException e2) {
                        e2.printStackTrace();
                    }
                }
            }
            o1.k3 = false;
        }
    }

    /* JADX INFO: compiled from: IBUS.java */
    public static class m extends Thread {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f5550b = 0;

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            for (int i2 = 0; i2 < 4; i2++) {
                try {
                    Thread.sleep(400L);
                } catch (InterruptedException e2) {
                    e2.printStackTrace();
                }
                if (Objects.equals(o1.q0, d.a.a.a.a(3269232843555012901L)) || Objects.equals(o1.q0, d.a.a.a.a(3269232826375143717L))) {
                    UsbService.w(com.e39.ak.e39ibus.app.j2.b.g0, true);
                    try {
                        Thread.sleep(300L);
                    } catch (InterruptedException e3) {
                        e3.printStackTrace();
                    }
                    UsbService.w(com.e39.ak.e39ibus.app.j2.b.e0, true);
                } else if (Objects.equals(o1.q0, d.a.a.a.a(3269232809195274533L))) {
                    UsbService.w(o1.l0(com.e39.ak.e39ibus.app.j2.b.k0), true);
                    try {
                        Thread.sleep(300L);
                    } catch (InterruptedException e4) {
                        e4.printStackTrace();
                    }
                    UsbService.w(o1.l0(com.e39.ak.e39ibus.app.j2.b.i0), true);
                } else {
                    UsbService.w(o1.l0(com.e39.ak.e39ibus.app.j2.b.o0), true);
                    try {
                        Thread.sleep(300L);
                    } catch (InterruptedException e5) {
                        e5.printStackTrace();
                    }
                    UsbService.w(o1.l0(com.e39.ak.e39ibus.app.j2.b.m0), true);
                }
            }
        }
    }

    /* JADX INFO: compiled from: IBUS.java */
    public static class n {
        static boolean A = false;
        static boolean B = false;
        static boolean C = false;
        static boolean D = false;
        static boolean E = false;
        static boolean F = false;
        static boolean G = false;
        static boolean H = false;
        static boolean I = false;
        static boolean J = false;
        static boolean K = false;
        static boolean L = false;
        static boolean M = false;
        static boolean N = false;
        static boolean O = false;
        static boolean P = false;
        static boolean Q = false;
        static boolean R = false;
        static boolean S = false;
        static boolean T = false;
        static boolean U = false;
        static boolean V = false;
        static boolean W = false;
        static boolean X = false;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static boolean f5551a = true;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static int[] f5552b = {104, 3, 208, 90, 225};

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static long f5553c = 0;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        static boolean f5554d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        static boolean f5555e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        static boolean f5556f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        static boolean f5557g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        static boolean f5558h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        static boolean f5559i;
        static boolean j;
        static boolean k;
        static boolean l;
        static boolean m;
        static boolean n;
        static boolean o;
        static boolean p;
        static boolean q;
        static boolean r;
        static boolean s;
        static boolean t;
        static boolean u;
        static boolean v;
        static boolean w;
        static boolean x;
        static boolean y;
        static boolean z;

        public static void a(int i2) {
            N = o1.D0(i2, 1, 2) == 1;
            P = o1.D0(i2, 0, 2) == 1;
            O = o1.D0(i2, 0, 0) == 1;
        }

        public static void b(int i2) {
            S = o1.D0(i2, 0, 3) == 1;
            T = o1.D0(i2, 0, 2) == 1;
            L = o1.D0(i2, 0, 1) == 1;
            Q = o1.D0(i2, 0, 0) == 1;
            X = o1.D0(i2, 1, 3) == 1;
            W = o1.D0(i2, 1, 2) == 1;
            V = o1.D0(i2, 1, 1) == 1;
            U = o1.D0(i2, 1, 0) == 1;
        }

        public static void c(int i2) {
            K = o1.D0(i2, 0, 3) == 1;
            M = o1.D0(i2, 0, 2) == 1;
            L = o1.D0(i2, 0, 1) == 1;
            R = o1.D0(i2, 0, 0) == 1;
            G = o1.D0(i2, 1, 3) == 1;
            H = o1.D0(i2, 1, 2) == 1;
            I = o1.D0(i2, 1, 1) == 1;
            J = o1.D0(i2, 1, 0) == 1;
        }

        public static void d(int i2) {
            f5551a = false;
            if (o1.b0()) {
                String hexString = Integer.toHexString(i2);
                if (hexString.length() == 1) {
                    hexString = d.a.a.a.a(3269232792015405349L) + hexString;
                }
                hexString.charAt(0);
                hexString.charAt(1);
                if (i2 == 0) {
                    r = true;
                    s = false;
                    w = false;
                    v = false;
                    f5554d = false;
                    f5555e = false;
                    f5556f = false;
                    o = false;
                    F = false;
                } else {
                    r = false;
                    s = o1.D0(i2, 0, 3) == 1;
                    w = o1.D0(i2, 0, 2) == 1;
                    v = o1.D0(i2, 0, 1) == 1;
                    F = o1.D0(i2, 0, 0) == 1;
                    f5554d = o1.D0(i2, 1, 3) == 1;
                    f5555e = o1.D0(i2, 1, 2) == 1;
                    f5556f = o1.D0(i2, 1, 1) == 1;
                    o = o1.D0(i2, 1, 0) == 1;
                }
                if (v || w) {
                    f5553c = System.currentTimeMillis();
                }
            }
            if (!f5556f) {
                o1.W2 = false;
            }
            if (f5556f) {
                if (o1.Y2) {
                    if (o1.X2 + 2000 >= System.currentTimeMillis() && !v1.f0 && !o1.W2) {
                        o1.x(0);
                    }
                    o1.X2 = System.currentTimeMillis();
                }
                o1.W2 = true;
            }
        }
    }

    /* JADX INFO: compiled from: IBUS.java */
    public static class o extends Thread {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f5560b = 0;

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            for (int i2 = 0; i2 < 4; i2++) {
                try {
                    Thread.sleep(400L);
                } catch (InterruptedException e2) {
                    e2.printStackTrace();
                }
                if (Objects.equals(o1.q0, d.a.a.a.a(3269232766245601573L)) || Objects.equals(o1.q0, d.a.a.a.a(3269232749065732389L))) {
                    UsbService.w(com.e39.ak.e39ibus.app.j2.b.h0, true);
                    try {
                        Thread.sleep(300L);
                    } catch (InterruptedException e3) {
                        e3.printStackTrace();
                    }
                    UsbService.w(com.e39.ak.e39ibus.app.j2.b.f0, true);
                } else if (Objects.equals(o1.q0, d.a.a.a.a(3269232731885863205L)) || Objects.equals(o1.q0, d.a.a.a.a(3269232714705994021L))) {
                    UsbService.w(o1.l0(com.e39.ak.e39ibus.app.j2.b.l0), true);
                    try {
                        Thread.sleep(300L);
                    } catch (InterruptedException e4) {
                        e4.printStackTrace();
                    }
                    UsbService.w(o1.l0(com.e39.ak.e39ibus.app.j2.b.j0), true);
                } else {
                    UsbService.w(o1.l0(com.e39.ak.e39ibus.app.j2.b.p0), true);
                    try {
                        Thread.sleep(300L);
                    } catch (InterruptedException e5) {
                        e5.printStackTrace();
                    }
                    UsbService.w(o1.l0(com.e39.ak.e39ibus.app.j2.b.n0), true);
                }
            }
        }
    }

    static int[] A() {
        return l0(new int[]{59, 5, 128, 65, 12, 7, 0});
    }

    public static String A0() {
        return H0;
    }

    public static void A1(String str) {
        if (Q.equals(d.a.a.a.a(3269231026783846693L)) || o1.equals(d.a.a.a.a(3269231039668748581L))) {
            return;
        }
        try {
            R = new com.e39.ak.e39ibus.app.p028.a(com.e39.ak.e39ibus.app.d.i0H73mKs94rT(new String[]{str, J0().substring(9, 13), Q})).b(d.a.a.a.a(3269231035373781285L));
        } catch (Exception e6) {
            e6.printStackTrace();
        }
    }

    public static void B(int i6) {
        int i7;
        int i8;
        if (NotificationService.f4459b) {
            return;
        }
        String string = MainActivity.v.getString(R.string.Voltage);
        if (!Objects.equals(S0, d.a.a.a.a(3269243718412206373L)) && !Objects.equals(S0, d.a.a.a.a(3269243688347435301L))) {
            string = (Objects.equals(S0, d.a.a.a.a(3269243701232337189L)) || Objects.equals(S0, d.a.a.a.a(3269243671167566117L)) || Objects.equals(S0, d.a.a.a.a(3269243658282664229L))) ? MainActivity.G.getString(R.string.Voltage) : R0(string);
        }
        if (i6 < 100) {
            string = string + d.a.a.a.a(3269243662577631525L);
            if (i6 < 10) {
                string = string + d.a.a.a.a(3269243636807827749L);
            }
        }
        StringBuffer stringBuffer = new StringBuffer(String.valueOf(i6));
        stringBuffer.insert(stringBuffer.length() - 1, d.a.a.a.a(3269243645397762341L));
        String str = string + d.a.a.a.a(3269243619627958565L) + stringBuffer.toString() + d.a.a.a.a(3269243628217893157L) + MainActivity.v.getString(R.string.Voltage_unit);
        if (str.length() < 20) {
            while (str.length() < 20) {
                int length = 20 - str.length();
                if (length % 2 == 0) {
                    i8 = length / 2;
                    i7 = i8;
                } else {
                    int i9 = length / 2;
                    i7 = i9;
                    i8 = i9 + 1;
                }
                for (int i10 = 0; i10 < i8; i10++) {
                    str = d.a.a.a.a(3269243602448089381L) + str;
                }
                for (int i11 = 0; i11 < i7; i11++) {
                    str = str + d.a.a.a.a(3269243611038023973L);
                }
            }
        }
        byte[] bytes = new byte[str.length()];
        try {
            bytes = str.getBytes(d.a.a.a.a(3269243585268220197L));
        } catch (UnsupportedEncodingException e6) {
            e6.printStackTrace();
        }
        int length2 = str.length();
        int[] iArr = new int[length2];
        for (int i12 = 0; i12 < bytes.length; i12++) {
            iArr[i12] = bytes[i12];
        }
        ArrayList arrayList = new ArrayList();
        for (int i13 : L4) {
            arrayList.add(Integer.valueOf(i13));
        }
        for (int i14 = 0; i14 < length2; i14++) {
            arrayList.add(Integer.valueOf(iArr[i14]));
        }
        arrayList.add(0);
        int[] iArr2 = new int[arrayList.size()];
        for (int i15 = 0; i15 < arrayList.size(); i15++) {
            iArr2[i15] = ((Integer) arrayList.get(i15)).intValue();
        }
        UsbService.w(l0(iArr2), false);
    }

    public static int B0(int[] iArr) {
        double d6;
        double d7;
        double d8;
        int i6 = iArr[0] == 170 ? 4 : 23;
        int i7 = i6 + 3;
        if (iArr.length <= i7) {
            return -500;
        }
        int i8 = iArr[i6];
        int i9 = iArr[i6 + 1];
        int i10 = iArr[i6 + 2];
        int i11 = iArr[i7];
        double d9 = 0.0d;
        if (i8 > 0 || i9 > 0) {
            double d10 = i8;
            Double.isNaN(d10);
            double d11 = i9;
            Double.isNaN(d11);
            d6 = (d10 * 5.0E-5d) + (d11 * 0.01275d);
            if (Objects.equals(d0, d.a.a.a.a(3269237370450542885L))) {
                double dLog = (b0 * 67.2529d * Math.log(d6)) + 310.0d;
                double d12 = c0;
                Double.isNaN(d12);
                d7 = dLog + d12;
            } else {
                d7 = 0.0d;
            }
            if (Objects.equals(d0, d.a.a.a.a(3269237344680739109L))) {
                double dLog2 = (b0 * 67.2529d * Math.log(d6)) + 510.0d;
                double d13 = c0;
                Double.isNaN(d13);
                d7 = dLog2 + d13;
            }
            d8 = d7;
        } else {
            d6 = 0.0d;
            d8 = 0.0d;
        }
        if (d6 == 0.0d) {
            return -500;
        }
        if (i10 > 0 || i11 > 0) {
            double d14 = i10;
            Double.isNaN(d14);
            double d15 = i11;
            Double.isNaN(d15);
            d9 = (d14 * 5.0E-5d) + (d15 * 0.01275d);
            if (d9 > f0) {
                e0 = 0;
                i0 = true;
            } else {
                float f6 = g0;
                if (d9 < f6) {
                    e0 = 100;
                } else {
                    double d16 = f6;
                    Double.isNaN(d16);
                    int i12 = (int) (((d9 - d16) * 100.0d) / 0.4d);
                    e0 = i12;
                    e0 = 100 - i12;
                }
            }
            h0 = (float) d9;
        }
        Log.i(d.a.a.a.a(3269237301731066149L), d.a.a.a.a(3269238362587988261L) + d6 + d.a.a.a.a(3269238345408119077L) + d9 + d.a.a.a.a(3269238336818184485L) + e0 + d.a.a.a.a(3269238293868511525L) + d8);
        j1((int) d8);
        if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.w0, d.a.a.a.a(3269238285278576933L))) {
            d8 = (d8 * 1.8d) + 32.0d;
        }
        if (d8 < e2 - 10) {
            return -500;
        }
        int i13 = (int) d8;
        H = String.valueOf(i13);
        return i13;
    }

    public static void B1(String str) {
        A = str.equals(J0().substring(9, 13));
    }

    static void C(int i6, boolean z6) {
        if (NotificationService.f4459b) {
            return;
        }
        String string = MainActivity.v.getString(R.string.volume);
        if (com.e39.ak.e39ibus.app.f1.a.t) {
            string = MainActivity.v.getString(R.string.DSPLevel);
        }
        if (!Objects.equals(S0, d.a.a.a.a(3269242610310644005L)) && !Objects.equals(S0, d.a.a.a.a(3269242614605611301L))) {
            if (Objects.equals(S0, d.a.a.a.a(3269242593130774821L)) || Objects.equals(S0, d.a.a.a.a(3269242597425742117L)) || Objects.equals(S0, d.a.a.a.a(3269242584540840229L))) {
                string = MainActivity.G.getString(R.string.volume);
                if (com.e39.ak.e39ibus.app.f1.a.t) {
                    string = MainActivity.G.getString(R.string.DSPLevel);
                }
            } else {
                string = R0(string);
            }
        }
        int i7 = X4 ? 18 : 20;
        if (i6 < 10) {
            string = string + d.a.a.a.a(3269242554476069157L);
        }
        String str = d.a.a.a.a(3269242563066003749L) + string + d.a.a.a.a(3269242545886134565L) + i6;
        if (str.length() < i7) {
            while (str.length() < i7) {
                str = str + d.a.a.a.a(3269242520116330789L);
            }
        }
        byte[] bytes = new byte[str.length()];
        try {
            bytes = str.getBytes(d.a.a.a.a(3269242528706265381L));
        } catch (UnsupportedEncodingException e6) {
            e6.printStackTrace();
        }
        int length = str.length();
        int[] iArr = new int[length];
        for (int i8 = 0; i8 < bytes.length; i8++) {
            iArr[i8] = bytes[i8];
            if (iArr[i8] == -80) {
                iArr[i8] = 168;
            }
            if (iArr[i8] == -28) {
                iArr[i8] = 164;
            }
            if (iArr[i8] == -4) {
                iArr[i8] = 166;
            }
            if (iArr[i8] == -42) {
                iArr[i8] = 162;
            }
        }
        ArrayList arrayList = new ArrayList();
        for (int i9 : L4) {
            arrayList.add(Integer.valueOf(i9));
        }
        if (X4) {
            arrayList.add(198);
        }
        for (int i10 = 0; i10 < length; i10++) {
            arrayList.add(Integer.valueOf(iArr[i10]));
        }
        if (X4) {
            if (z6) {
                arrayList.add(173);
            } else {
                arrayList.add(174);
            }
        }
        arrayList.add(0);
        int[] iArr2 = new int[arrayList.size()];
        for (int i11 = 0; i11 < arrayList.size(); i11++) {
            iArr2[i11] = ((Integer) arrayList.get(i11)).intValue();
        }
        UsbService.w(l0(iArr2), false);
        l1(1500, false);
    }

    public static int C0(int[] iArr) {
        Double dValueOf;
        if (iArr.length <= 13) {
            return 0;
        }
        if (O0) {
            double d6 = iArr[10] * 10;
            double d7 = v2 * 13.6d;
            Double.isNaN(d6);
            dValueOf = Double.valueOf(d6 / d7);
        } else if (Objects.equals(q0, d.a.a.a.a(3269238272393675045L))) {
            double d8 = iArr[13] * 10;
            double d9 = v2 * 13.2d;
            Double.isNaN(d8);
            dValueOf = Double.valueOf(d8 / d9);
        } else {
            double d10 = iArr[13] * 10;
            double d11 = v2 * 13.6d;
            Double.isNaN(d10);
            dValueOf = Double.valueOf(d10 / d11);
        }
        return dValueOf.intValue();
    }

    public static void C1(String str) {
        if (Q.equals(d.a.a.a.a(3269241734137315621L)) || p1.equals(d.a.a.a.a(3269241729842348325L))) {
            return;
        }
        try {
            P1 = new com.e39.ak.e39ibus.app.p028.a(com.e39.ak.e39ibus.app.d.i0H73mKs94rT(new String[]{str, J0().substring(9, 13), Q})).b(d.a.a.a.a(3269241742727250213L) + q1);
        } catch (Exception e6) {
            e6.printStackTrace();
        }
    }

    static void D() {
        I4 = Integer.parseInt(MainActivity.y.getString(MainActivity.v.getString(R.string.Key_ComingHomeMemo), d.a.a.a.a(3269241034057646373L))) - 1;
        System.out.println(d.a.a.a.a(3269241008287842597L));
        boolean z6 = O(MainActivity.y.getString(MainActivity.v.getString(R.string.Key_ComingHomeTimeEvening), d.a.a.a.a(3269240982518038821L))) > 0;
        if (O(MainActivity.y.getString(MainActivity.v.getString(R.string.Key_ComingHomeTimeMorning), d.a.a.a.a(3269240939568365861L))) < 0) {
            z6 = true;
        }
        if (I4 != 0 && i5 && z6) {
            System.out.println(d.a.a.a.a(3269240930978431269L) + I4);
            System.out.println(d.a.a.a.a(3269240913798562085L) + J4);
            System.out.println(d.a.a.a.a(3269240896618692901L));
            v1.F0 = (boolean[][]) Array.newInstance((Class<?>) boolean.class, 100, 23);
            v1.G0 = new int[100];
            v1.l2(I4, MainActivity.y);
            int i6 = MainActivity.y.getInt(d.a.a.a.a(3269240819309281573L) + String.valueOf(I4) + d.a.a.a.a(3269240733409935653L), 0);
            for (int i7 = 0; i7 < i6; i7++) {
                v1.k2(i7, I4, MainActivity.y);
                v1.q2(i7);
            }
            v1.f0 = true;
            int i8 = 0;
            while (v1.f0) {
                long jCurrentTimeMillis = System.currentTimeMillis();
                long jCurrentTimeMillis2 = System.currentTimeMillis();
                boolean z7 = true;
                for (long jCurrentTimeMillis3 = 0; jCurrentTimeMillis3 < v1.G0[i8] * 100; jCurrentTimeMillis3 = System.currentTimeMillis() - jCurrentTimeMillis2) {
                    if (jCurrentTimeMillis3 == 0 && z7) {
                        y(v1.F0[i8]);
                        z7 = false;
                    }
                    if (System.currentTimeMillis() - jCurrentTimeMillis == 2000) {
                        y(v1.F0[i8]);
                        jCurrentTimeMillis = System.currentTimeMillis();
                    }
                }
                if (i8 == i6) {
                    UsbService.w(C2, true);
                    break;
                }
                i8++;
            }
            v1.f2();
            v1.f0 = false;
        }
        u();
    }

    public static int D0(int i6, int i7, int i8) {
        int i9 = 1 << ((4 - (i7 * 4)) + (3 - i8));
        return (i6 & i9) == i9 ? 1 : 0;
    }

    public static void D1(String str) {
        Log.i(d.a.a.a.a(3269239625308373285L), str);
        if (str.length() == 20) {
            com.e39.ak.e39ibus.app.t1.c.f6086e = str;
        } else {
            com.e39.ak.e39ibus.app.t1.c.f6086e = d.a.a.a.a(3269239573768765733L);
        }
    }

    static void E() {
        J4 = Integer.parseInt(MainActivity.y.getString(MainActivity.v.getString(R.string.Key_LeavingHomeMemo), d.a.a.a.a(3269240724820001061L))) - 1;
        boolean z6 = O(MainActivity.y.getString(MainActivity.v.getString(R.string.Key_ComingHomeTimeEvening), d.a.a.a.a(3269240699050197285L))) > 0;
        if (O(MainActivity.y.getString(MainActivity.v.getString(R.string.Key_ComingHomeTimeMorning), d.a.a.a.a(3269240690460262693L))) < 0) {
            z6 = true;
        }
        System.out.println(d.a.a.a.a(3269240647510589733L) + j5 + d.a.a.a.a(3269240604560916773L) + J4);
        if (J4 != 0 && j5 && z6) {
            System.out.println(d.a.a.a.a(3269241678302740773L) + I4);
            System.out.println(d.a.a.a.a(3269241661122871589L) + J4);
            System.out.println(d.a.a.a.a(3269241643943002405L));
            v1.F0 = (boolean[][]) Array.newInstance((Class<?>) boolean.class, 100, 23);
            v1.G0 = new int[100];
            v1.l2(J4, MainActivity.y);
            int i6 = MainActivity.y.getInt(d.a.a.a.a(3269241600993329445L) + String.valueOf(J4) + d.a.a.a.a(3269241515093983525L), 0);
            for (int i7 = 0; i7 < i6; i7++) {
                v1.k2(i7, J4, MainActivity.y);
                v1.q2(i7);
            }
            v1.f0 = true;
            int i8 = 0;
            while (v1.f0) {
                long jCurrentTimeMillis = System.currentTimeMillis();
                long jCurrentTimeMillis2 = System.currentTimeMillis();
                long jCurrentTimeMillis3 = 0;
                boolean z7 = true;
                while (jCurrentTimeMillis3 < v1.G0[i8] * 100) {
                    if (jCurrentTimeMillis3 == 0 && z7) {
                        y(v1.F0[i8]);
                        z7 = false;
                    }
                    if (System.currentTimeMillis() - jCurrentTimeMillis == 2000) {
                        y(v1.F0[i8]);
                        jCurrentTimeMillis = System.currentTimeMillis();
                    }
                    jCurrentTimeMillis3 = System.currentTimeMillis() - jCurrentTimeMillis2;
                    if (i8 == i6 || k2.f5420c || k2.f5421d || k2.f5422e || k2.f5419b) {
                        UsbService.w(C2, true);
                        break;
                    }
                }
                if (i8 == i6) {
                    UsbService.w(C2, true);
                    break;
                }
                i8++;
            }
            v1.f2();
            v1.f0 = false;
        }
    }

    /* JADX WARN: Code duplicated, block: B:38:0x013d  */
    /* JADX WARN: Code duplicated, block: B:40:0x0149  */
    public static int E0(int[] iArr) {
        int i6;
        double d6;
        if (iArr[4] < 128) {
            if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.w0, d.a.a.a.a(3269232637396582693L))) {
                double d7 = iArr[4];
                Double.isNaN(d7);
                e2 = Integer.parseInt(String.valueOf((int) ((d7 * 1.8d) + 32.0d)));
            } else {
                e2 = Integer.parseInt(String.valueOf(iArr[4]));
            }
        } else if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.w0, d.a.a.a.a(3269232607331811621L))) {
            double d8 = iArr[4] - 256;
            Double.isNaN(d8);
            e2 = Integer.parseInt(String.valueOf((int) ((d8 * 1.8d) + 32.0d)));
        } else {
            e2 = Integer.parseInt(String.valueOf(iArr[4])) - 256;
        }
        if (a0) {
            B = String.valueOf(e2);
        }
        if (iArr[5] < 128) {
            if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.w0, d.a.a.a.a(3269232594446909733L))) {
                double d9 = iArr[5];
                Double.isNaN(d9);
                i6 = Integer.parseInt(String.valueOf((int) ((d9 * 1.8d) + 32.0d)));
            } else {
                i6 = Integer.parseInt(String.valueOf(iArr[5]));
            }
        } else if (iArr[5] <= 128) {
            i6 = -128;
        } else if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.w0, d.a.a.a.a(3269232598741877029L))) {
            double d10 = iArr[5] - 256;
            Double.isNaN(d10);
            i6 = Integer.parseInt(String.valueOf((int) ((d10 * 1.8d) + 32.0d)));
        } else {
            i6 = Integer.parseInt(String.valueOf(iArr[5])) - 256;
        }
        if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.w0, d.a.a.a.a(3269232585856975141L))) {
            int i7 = i2;
            double d11 = i7;
            Double.isNaN(d11);
            if (i6 <= ((int) ((d11 * 1.8d) + 32.0d))) {
                X = d.a.a.a.a(3269232555792204069L);
            } else {
                double d12 = i7;
                Double.isNaN(d12);
                if (i6 > ((int) ((d12 * 1.8d) + 32.0d))) {
                    double d13 = h2;
                    Double.isNaN(d13);
                    if (i6 < ((int) ((d13 * 1.8d) + 32.0d))) {
                        X = d.a.a.a.a(3269232551497236773L);
                    } else {
                        d6 = h2;
                        Double.isNaN(d6);
                        if (i6 >= ((int) ((d6 * 1.8d) + 32.0d))) {
                            X = d.a.a.a.a(3269232530022400293L);
                        }
                    }
                } else {
                    d6 = h2;
                    Double.isNaN(d6);
                    if (i6 >= ((int) ((d6 * 1.8d) + 32.0d))) {
                        X = d.a.a.a.a(3269232530022400293L);
                    }
                }
            }
        } else {
            int i8 = i2;
            if (i6 <= i8) {
                X = d.a.a.a.a(3269232512842531109L);
            } else if (i6 > i8 && i6 < h2) {
                X = d.a.a.a.a(3269232474187825445L);
            } else if (i6 >= h2) {
                X = d.a.a.a.a(3269232452712988965L);
            }
        }
        if (i6 == -128) {
            X = d.a.a.a.a(3269232435533119781L);
        }
        if (com.e39.ak.e39ibus.app.j2.a.p0) {
            double d14 = i6;
            Double.isNaN(d14);
            i6 = (int) ((d14 * 1.8d) + 32.0d);
        }
        G = String.valueOf(i6);
        return i6;
    }

    public static void F(boolean z6, int i6, int i7) {
        int i8 = i6 + i7;
        if (i8 > 255) {
            i8 -= 256;
        }
        UsbService.w(l0(new int[]{63, 6, 172, 65, i6, i7, i8, 0}), false);
    }

    public static int F0(int[] iArr) {
        int iRound = 0;
        if (iArr.length > 10) {
            if (iArr[10] > 128 && iArr[10] < 200) {
                iRound = iArr[10] - 128;
            } else if (iArr[10] < 128) {
                iRound = iArr[10];
            }
            if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.y0, d.a.a.a.a(3269236893709173029L))) {
                iRound = t2 ? Math.round(iRound * 0.264172f) : Math.round(iRound * 0.219969f);
            }
            J = String.valueOf(iRound);
        }
        return iRound;
    }

    static void G() {
        if (W3) {
            UsbService.w(X3, true);
        }
    }

    public static int G0(int[] iArr) {
        int iRound = (Integer.parseInt(String.valueOf(iArr[6])) * 65536) + (Integer.parseInt(String.valueOf(iArr[5])) * 256) + Integer.parseInt(String.valueOf(iArr[4]));
        if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.t0, d.a.a.a.a(3269232431238152485L))) {
            double d6 = iRound;
            Double.isNaN(d6);
            iRound = (int) Math.round(d6 * 0.621371d);
        }
        int i6 = iRound - j2;
        SharedPreferences sharedPreferences = MainActivity.y;
        try {
            if (Integer.parseInt(K) < i6 && Integer.parseInt(K) != 0 && Integer.parseInt(K) + 50 > i6) {
                h1 += i6 - Integer.valueOf(K).intValue();
                MainActivity.y.edit().putInt(d.a.a.a.a(3269232414058283301L), h1).apply();
                int i7 = sharedPreferences.getInt(MainActivity.v.getString(R.string.Key_Cons1DrivDistance), 0);
                int i8 = sharedPreferences.getInt(MainActivity.v.getString(R.string.Key_Cons2DrivDistance), 0);
                int i9 = sharedPreferences.getInt(MainActivity.v.getString(R.string.Key_AVGDrivDistance), 0);
                int iIntValue = i7 + (i6 - Integer.valueOf(K).intValue());
                int iIntValue2 = i8 + (i6 - Integer.valueOf(K).intValue());
                int iIntValue3 = i9 + (i6 - Integer.valueOf(K).intValue());
                sharedPreferences.edit().putInt(MainActivity.v.getString(R.string.Key_Cons1DrivDistance), iIntValue).apply();
                sharedPreferences.edit().putInt(MainActivity.v.getString(R.string.Key_Cons2DrivDistance), iIntValue2).apply();
                sharedPreferences.edit().putInt(MainActivity.v.getString(R.string.Key_AVGDrivDistance), iIntValue3).apply();
                int[] iArr2 = {R.id.next_alert_brakefluid, R.id.next_alert_brakepads_front, R.id.next_alert_brakepads_rear, R.id.next_alert_coolant, R.id.next_alert_engine_oil, R.id.next_alert_vehicle_check, R.id.next_alert_vehicle_inspection, R.id.next_alert_gearbox_service};
                for (int i10 = 0; i10 < 8; i10++) {
                    String resourceEntryName = MainActivity.v.getResourceEntryName(iArr2[i10]);
                    Log.d(d.a.a.a.a(3269232358223708453L), resourceEntryName);
                    if (sharedPreferences.getBoolean(d.a.a.a.a(3269231181402669349L) + resourceEntryName, true)) {
                        String string = sharedPreferences.getString(resourceEntryName + d.a.a.a.a(3269231155632865573L), d.a.a.a.a(3269231142747963685L));
                        sharedPreferences.edit().putString(resourceEntryName + d.a.a.a.a(3269231116978159909L), String.valueOf(Integer.valueOf(string).intValue() - (i6 - Integer.valueOf(K).intValue()))).apply();
                    }
                }
            }
            MainActivity.y.edit().putInt(d.a.a.a.a(3269231121273127205L), i6).apply();
            K = String.valueOf(i6);
        } catch (Exception e6) {
            e6.printStackTrace();
        }
        return i6;
    }

    private static void H() {
        UsbService.w(S0(false), true);
        a2 = true;
    }

    public static int[] H0(int[] iArr) {
        int i6 = Integer.parseInt(String.valueOf(iArr[4]));
        int i7 = Integer.parseInt(String.valueOf(iArr[5]));
        int[] iArr2 = new int[2];
        iArr2[0] = i6 * 2;
        if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.r0, d.a.a.a.a(3269232663166386469L))) {
            double d6 = iArr2[0];
            Double.isNaN(d6);
            iArr2[0] = (int) (d6 * 0.6214d);
        }
        iArr2[1] = i7 * 100;
        S = iArr2[0];
        if (f3) {
            boolean z6 = n.f5555e;
            if (!z6 && S > h3) {
                g3 = true;
                if (!k3) {
                    f();
                }
            } else if (S < h3 - 20 || z6) {
                if (g3 && !e3 && !d3 && !i3 && !j3) {
                    e();
                }
                g3 = false;
            }
        }
        if (i7 != 0) {
            try {
                SharedPreferences sharedPreferences = MainActivity.y;
                if (Q1 < System.currentTimeMillis() && Q1 != 0) {
                    long j6 = Long.parseLong(sharedPreferences.getString(MainActivity.v.getString(R.string.Key_Cons1DrivTime), d.a.a.a.a(3269232645986517285L)));
                    long j7 = Long.parseLong(sharedPreferences.getString(MainActivity.v.getString(R.string.Key_Cons2DrivTime), d.a.a.a.a(3269232654576451877L)));
                    long j8 = Long.parseLong(sharedPreferences.getString(MainActivity.v.getString(R.string.Key_AVGDrivTime), d.a.a.a.a(3269232628806648101L)));
                    long jCurrentTimeMillis = j6 + (System.currentTimeMillis() - Q1);
                    long jCurrentTimeMillis2 = j7 + (System.currentTimeMillis() - Q1);
                    long jCurrentTimeMillis3 = j8 + (System.currentTimeMillis() - Q1);
                    sharedPreferences.edit().putString(MainActivity.v.getString(R.string.Key_Cons1DrivTime), String.valueOf(jCurrentTimeMillis)).apply();
                    sharedPreferences.edit().putString(MainActivity.v.getString(R.string.Key_Cons2DrivTime), String.valueOf(jCurrentTimeMillis2)).apply();
                    sharedPreferences.edit().putString(MainActivity.v.getString(R.string.Key_AVGDrivTime), String.valueOf(jCurrentTimeMillis3)).apply();
                }
            } catch (Exception e6) {
                e6.printStackTrace();
            }
        }
        Q1 = System.currentTimeMillis();
        int i8 = d2;
        if (i8 == 0 || S <= i8) {
            K5 = false;
        } else if (!K5) {
            c();
            K5 = true;
        }
        if (S >= Z1 && R2 && !S2 && !a2 && Y1) {
            H();
        }
        N = String.valueOf(iArr2[1]);
        return iArr2;
    }

    public static int[] I() {
        return l0(new int[]{59, 4, 128, T5, 17, 0});
    }

    public static String[] I0(int[] iArr) {
        String strV = V(Arrays.copyOfRange(iArr, 4, 9));
        org.acra.a.b().a(d.a.a.a.a(3269235381880684837L), strV);
        String strValueOf = String.valueOf(iArr[12] * 10);
        String strValueOf2 = String.valueOf((iArr[15] * 256) + iArr[16]);
        H0 = strV;
        I0 = strValueOf2;
        J0 = strValueOf;
        String[] strArr = {strV, strValueOf, strValueOf2};
        K0 = true;
        return strArr;
    }

    public static int[] J() {
        return l0(new int[]{59, 4, 128, T5, 18, 0});
    }

    static String J0() {
        String strA = d.a.a.a.a(3269241244511043877L);
        try {
            new com.e39.ak.e39ibus.app.p028.a(d.a.a.a.a(3269241240216076581L).toLowerCase() + d.a.a.a.a(3269241214446272805L) + d.a.a.a.a(3269241223036207397L).toLowerCase() + d.a.a.a.a(3269241197266403621L).toLowerCase() + d.a.a.a.a(3269241205856338213L) + d.a.a.a.a(3269241180086534437L) + d.a.a.a.a(3269241188676469029L) + d.a.a.a.a(3269241162906665253L).toLowerCase() + d.a.a.a.a(3269241171496599845L)).b(d.a.a.a.a(3269241145726796069L));
            strA = Base64.encodeToString(Base64.decode(d.a.a.a.a(3269239848646672677L), 0), 0);
        } catch (Exception e6) {
            e6.printStackTrace();
        }
        return q1.substring(0, 9) + new StringBuilder(strA.substring(30, 31) + strA.substring(34, 35) + strA.substring(12, 13) + strA.substring(21, 22)).reverse().toString() + q1.substring(5);
    }

    public static int[] K() {
        return l0(new int[]{59, 4, 128, T5, 19, 0});
    }

    public static void K0(int[] iArr) {
        String hexString = Integer.toHexString(iArr[4]);
        if (hexString.length() == 1) {
            hexString = d.a.a.a.a(3269236305298653477L) + hexString;
        }
        String strValueOf = String.valueOf(hexString.charAt(0));
        boolean z6 = R2;
        if (Integer.parseInt(strValueOf, 16) % 2 == 0) {
            R2 = false;
            a2 = true;
        } else {
            R2 = true;
            a2 = false;
        }
        Log.i(d.a.a.a.a(3269236313888588069L), d.a.a.a.a(3269236249464078629L) + String.valueOf(R2) + d.a.a.a.a(3269236202219438373L) + String.valueOf(z6) + d.a.a.a.a(3269237271666295077L) + String.valueOf(S2));
        S2 = false;
        if (!R2 && !k5 && ((K2 || L0 == 0) && l5 && s2.contains(d.a.a.a.a(3269237202946818341L)))) {
            s1();
        }
        k2.f5419b = D0(iArr[4], 1, 3) == 1;
        k2.f5420c = D0(iArr[4], 1, 2) == 1;
        k2.f5421d = D0(iArr[4], 1, 1) == 1;
        k2.f5422e = D0(iArr[4], 1, 0) == 1;
        if (!k2.f5425h) {
            k2.f5423f = D0(iArr[5], 0, 3) == 1;
        }
        k2.f5424g = D0(iArr[5], 0, 2) == 1;
        k2.f5418a = D0(iArr[5], 0, 1) == 1;
        L2 = D0(iArr[5], 1, 3) == 1;
        M2 = D0(iArr[5], 1, 2) == 1;
        N2 = D0(iArr[5], 1, 1) == 1;
        O2 = D0(iArr[5], 1, 0) == 1;
        if (Q2) {
            boolean z7 = k2.f5419b;
            k2.f5419b = k2.f5420c;
            k2.f5420c = z7;
            boolean z8 = k2.f5421d;
            k2.f5421d = k2.f5422e;
            k2.f5422e = z8;
            boolean z9 = L2;
            L2 = M2;
            M2 = z9;
            boolean z10 = N2;
            N2 = O2;
            O2 = z10;
        }
        if (L0 == 0 && v1.f0) {
            if (k2.f5419b || k2.f5420c || k2.f5422e || k2.f5421d) {
                v1.f0 = false;
                UsbService.w(C2, true);
            }
        }
    }

    public static int[] L() {
        return l0(new int[]{59, 4, 128, T5, 20, 0});
    }

    static void L0(int[] iArr, Context context) {
        try {
            if (D0(iArr[6], 1, 2) == 1) {
                L3 = true;
            } else {
                L3 = false;
            }
            if (iArr[4] % 2 != 0) {
                F3 = true;
                if (!R2 && !S2 && G3) {
                    o();
                }
            } else {
                F3 = false;
            }
        } catch (Exception e6) {
            e6.printStackTrace();
        }
        String hexString = Integer.toHexString(iArr[5]);
        if (hexString.length() == 1) {
            hexString = d.a.a.a.a(3269235313161208101L) + hexString;
        }
        char cCharAt = hexString.charAt(0);
        if (cCharAt == '4') {
            Q0 = '2';
        } else if (cCharAt == '7') {
            Q0 = 'N';
        } else if (cCharAt != '8') {
            switch (cCharAt) {
                case '0':
                    Q0 = 'N';
                    break;
                case '1':
                    Q0 = 'R';
                    break;
                case '2':
                    Q0 = '1';
                    break;
                default:
                    switch (cCharAt) {
                        case 'b':
                            Q0 = 'P';
                            if (!R2 && !S2 && H3) {
                                o();
                                if (V0 || G4) {
                                    try {
                                        Thread.sleep(200L);
                                    } catch (InterruptedException e7) {
                                        e7.printStackTrace();
                                    }
                                }
                            }
                            break;
                        case 'c':
                            Q0 = '4';
                            break;
                        case 'd':
                            Q0 = '3';
                            break;
                        case 'e':
                            Q0 = '5';
                            break;
                        default:
                            Q0 = '0';
                            break;
                    }
                    break;
            }
        } else {
            Q0 = 'D';
        }
        J3 = I3 != Q0;
        Log.i(d.a.a.a.a(3269235287391404325L), d.a.a.a.a(3269235283096437029L) + Q0);
        try {
            if (Q0 == 'R' && !O3) {
                O3 = true;
                b.o.a.a.b(context).d(new Intent(d.a.a.a.a(3269235278801469733L)));
            } else if (I3 == 'R' && J3) {
                O3 = false;
                b.o.a.a.b(context).d(new Intent(d.a.a.a.a(3269235180017221925L)));
            }
        } catch (Error | Exception e8) {
            e8.printStackTrace();
        }
        if (iArr.length <= 10 || D0(iArr[9], 0, 2) != 1 || N3 + 5000 >= System.currentTimeMillis() || !R0) {
            return;
        }
        N3 = System.currentTimeMillis();
        n1 = true;
        new Thread(new h()).start();
    }

    static void M() {
        UsbService.w(l0(new int[]{59, 4, 191, 2, 1, 0}), false);
    }

    static boolean M0(int i6, int i7) {
        int i8 = 1 << i6;
        return (i7 & i8) == i8;
    }

    public static void N(int[] iArr) {
        if (Objects.equals(q0, d.a.a.a.a(3269240329683009829L))) {
            n.y = (iArr[8] & 32) == 32 || (iArr[10] & 32) == 32;
            n.x = (iArr[8] & 64) == 64 || (iArr[10] & 128) == 128;
            n.f5557g = (iArr[9] & 8) == 8;
            n.f5558h = (iArr[8] & 2) == 2;
            n.f5559i = (iArr[8] & 4) == 4 || (iArr[9] & 64) == 64;
            n.j = (iArr[9] & 1) == 1 || (iArr[9] & 128) == 128 || (iArr[10] & 8) == 8;
            n.m = (iArr[9] & 16) == 16;
            n.n = (iArr[9] & 32) == 32;
            n.k = (iArr[9] & 4) == 4;
            n.l = (iArr[9] & 2) == 2;
            n.q = (iArr[10] & 1) == 1;
            n.p = (iArr[10] & 1) == 1;
            n.t = (iArr[10] & 16) == 16;
            n.A = (iArr[8] & 8) == 8;
            n.C = (iArr[8] & 16) == 16;
            n.B = (iArr[8] & 1) == 1;
            return;
        }
        if (O0) {
            n.y = (iArr[7] & 2) == 2 || (iArr[6] & 64) == 64;
            n.x = (iArr[6] & 32) == 32 || (iArr[7] & 4) == 4;
            n.f5557g = (iArr[6] & 2) == 2;
            n.f5558h = (iArr[7] & 64) == 64;
            n.f5559i = (iArr[7] & 32) == 32 || (iArr[6] & 8) == 8;
            n.j = (iArr[6] & 4) == 4 || (iArr[7] & 16) == 16;
            n.m = (iArr[8] & 1) == 1;
            n.n = (iArr[8] & 2) == 2;
            n.k = (iArr[6] & 1) == 1;
            n.l = (iArr[7] & 128) == 128;
            n.q = (iArr[8] & 4) == 4;
            n.p = (iArr[8] & 8) == 8;
            n.t = (iArr[8] & 16) == 16;
            n.u = (iArr[8] & 32) == 32;
            n.A = (iArr[6] & 128) == 128;
            n.C = (iArr[7] & 1) == 1;
            n.B = (iArr[8] & 64) == 64;
            n.D = (iArr[6] & 16) == 16;
            n.E = (iArr[6] & 16) == 16;
            return;
        }
        n.y = (iArr[11] & 64) == 64 || (iArr[10] & 128) == 128;
        n.x = (iArr[10] & 64) == 64 || (iArr[11] & 2) == 2;
        n.f5557g = (iArr[9] & 1) == 1;
        n.f5558h = (iArr[10] & 32) == 32;
        n.f5559i = (iArr[10] & 8) == 8 || (iArr[9] & 2) == 2;
        n.j = (iArr[11] & 16) == 16 || (iArr[11] & 8) == 8;
        n.m = (iArr[8] & 64) == 64;
        n.n = (iArr[8] & 32) == 32;
        n.k = (iArr[9] & 16) == 16;
        n.l = (iArr[9] & 32) == 32;
        n.q = (iArr[9] & 4) == 4;
        n.p = (iArr[9] & 64) == 64;
        n.t = (iArr[11] & 4) == 4;
        n.u = (iArr[9] & 128) == 128;
        n.A = (iArr[8] & 8) == 8;
        n.C = (iArr[8] & 16) == 16;
        n.B = (iArr[10] & 16) == 16;
        n.D = (iArr[9] & 8) == 8;
        n.E = (iArr[11] & 128) == 128;
    }

    public static boolean N0() {
        return K0;
    }

    static int O(String str) {
        String str2 = new SimpleDateFormat(d.a.a.a.a(3269241446374506789L)).format(Calendar.getInstance().getTime());
        System.out.println(str2 + d.a.a.a.a(3269241403424833829L) + str + d.a.a.a.a(3269241399129866533L) + str2.compareTo(str));
        return str2.compareTo(str);
    }

    static int[] O0(boolean z6) {
        int[] iArrG = g();
        if (z6) {
            if (O0) {
                iArrG[8] = 4;
            } else {
                iArrG[9] = iArrG[9] | 4;
            }
        } else if (Objects.equals(q0, d.a.a.a.a(3269236709025579301L))) {
            iArrG[7] = 80;
        } else if (q0.equals(d.a.a.a.a(3269236691845710117L))) {
            iArrG[7] = 64;
        } else {
            if (O0) {
                iArrG[4] = 1;
            } else {
                iArrG[6] = 128;
            }
            if (I2 && G2 && S <= y2 && (n.f5554d || t1)) {
                if (O0) {
                    iArrG[8] = 4;
                } else {
                    iArrG[9] = iArrG[9] | 4;
                }
            }
        }
        iArrG[iArrG.length - 1] = 0;
        return l0(iArrG);
    }

    static int P(char c6) {
        if (c6 == 176) {
            return 168;
        }
        if (c6 == 196) {
            return 161;
        }
        if (c6 == 214) {
            return 162;
        }
        if (c6 == 220) {
            return 163;
        }
        if (c6 == 223) {
            return 160;
        }
        if (c6 == 228) {
            return 164;
        }
        if (c6 != 246) {
            return c6 != 252 ? 0 : 166;
        }
        return 165;
    }

    static int[] P0(boolean z6) {
        int[] iArrG = g();
        if (z6) {
            if (O0) {
                iArrG[8] = 8;
            } else {
                iArrG[9] = iArrG[9] | 64;
            }
        } else if (Objects.equals(q0, d.a.a.a.a(3269236730500415781L))) {
            iArrG[7] = 128;
        } else if (q0.equals(d.a.a.a.a(3269236713320546597L))) {
            iArrG[7] = 32;
        } else {
            if (O0) {
                iArrG[4] = 2;
            } else {
                iArrG[6] = 64;
            }
            if (I2 && G2 && S <= y2 && (n.f5554d || t1)) {
                if (O0) {
                    iArrG[8] = 8;
                } else {
                    iArrG[9] = iArrG[9] | 64;
                }
            }
        }
        iArrG[iArrG.length - 1] = 0;
        return l0(iArrG);
    }

    public static boolean Q(byte[] bArr) {
        byte b6 = bArr[bArr.length - 1];
        int i6 = 0;
        int i7 = bArr[0];
        while (i6 < bArr.length - 2) {
            i6++;
            i7 ^= bArr[i6];
        }
        return b6 == i7;
    }

    static void Q0() {
        if (O4) {
            if (P4 + 1000 < System.currentTimeMillis()) {
                if (!Objects.equals(com.e39.ak.e39ibus.app.j2.a.M0, d.a.a.a.a(3269242223763587365L))) {
                    String str = com.e39.ak.e39ibus.app.j2.a.M0;
                    byte b6 = -1;
                    switch (str.hashCode()) {
                        case -1456949082:
                            if (str.equals(d.a.a.a.a(3269242107799470373L))) {
                                b6 = 2;
                            }
                            break;
                        case 109641799:
                            if (str.equals(d.a.a.a.a(3269242185108881701L))) {
                                b6 = 0;
                            }
                            break;
                        case 632380254:
                            if (str.equals(d.a.a.a.a(3269242073439732005L))) {
                                b6 = 3;
                            }
                            break;
                        case 952211966:
                            if (str.equals(d.a.a.a.a(3269242142159208741L))) {
                                b6 = 1;
                            }
                            break;
                    }
                    if (b6 == 0) {
                        com.e39.ak.e39ibus.app.j2.a.M0 = d.a.a.a.a(3269242039079993637L);
                        d(b1);
                    } else if (b6 != 1) {
                        if (b6 == 2) {
                            com.e39.ak.e39ibus.app.j2.a.M0 = d.a.a.a.a(3269241914525942053L);
                            B(d1);
                        } else if (b6 == 3) {
                            com.e39.ak.e39ibus.app.j2.a.M0 = d.a.a.a.a(3269241880166203685L);
                            v(K4);
                        }
                    } else if (Objects.equals(d0, d.a.a.a.a(3269242004720255269L))) {
                        com.e39.ak.e39ibus.app.j2.a.M0 = d.a.a.a.a(3269241948885680421L);
                        B(d1);
                    } else {
                        com.e39.ak.e39ibus.app.j2.a.M0 = d.a.a.a.a(3269241983245418789L);
                        int i6 = c1;
                        if (i6 == -500) {
                            n(0);
                        } else {
                            n(i6);
                        }
                    }
                }
            } else if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.M0, d.a.a.a.a(3269241837216530725L))) {
                com.e39.ak.e39ibus.app.j2.a.M0 = d.a.a.a.a(3269241777086988581L);
                v(K4);
            } else {
                com.e39.ak.e39ibus.app.j2.a.M0 = d.a.a.a.a(3269241798561825061L);
                UsbService.w(n2, true);
            }
            P4 = System.currentTimeMillis();
        }
    }

    public static boolean R(int[] iArr) {
        int i6 = iArr[iArr.length - 1];
        int i7 = iArr[0];
        int i8 = 0;
        while (i8 < iArr.length - 2) {
            i8++;
            i7 ^= iArr[i8];
        }
        return i6 == i7;
    }

    public static String R0(String str) {
        String strReplace = str.replace(d.a.a.a.a(3269240441352159525L), d.a.a.a.a(3269240449942094117L)).replace(d.a.a.a.a(3269240424172290341L), d.a.a.a.a(3269240432762224933L));
        String strA = d.a.a.a.a(3269240406992421157L);
        for (int i6 = 0; i6 < strReplace.length(); i6++) {
            char cCharAt = strReplace.charAt(i6);
            strA = (cCharAt == 196 || cCharAt == 214 || cCharAt == 220 || cCharAt == 223 || cCharAt == 228 || cCharAt == 246 || cCharAt == 252) ? strA + strReplace.charAt(i6) : strA + Normalizer.normalize(String.valueOf(strReplace.charAt(i6)), Normalizer.Form.NFD).replaceAll(d.a.a.a.a(3269240419877323045L), d.a.a.a.a(3269240364042748197L));
        }
        return strA;
    }

    public static int[] S(String str) {
        String str2 = str + d.a.a.a.a(3269235373290750245L);
        int[] iArrI = i(str2.substring(2));
        return new int[]{str2.charAt(0), str2.charAt(1), iArrI[0], iArrI[1], iArrI[2]};
    }

    public static int[] S0(boolean z6) {
        int[] iArr;
        if (q0.equals(d.a.a.a.a(3269237177177014565L))) {
            iArr = new int[]{63, 12, 0, 12, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0};
            Log.i(d.a.a.a.a(3269237172882047269L), d.a.a.a.a(3269237104162570533L));
        } else {
            if (Objects.equals(T2, d.a.a.a.a(3269237082687734053L))) {
                iArr = new int[]{63, 5, 0, 12, 3, 1, 0};
            } else if (Objects.equals(T2, d.a.a.a.a(3269237065507864869L))) {
                iArr = new int[]{63, 6, 0, 12, 0, 11, 1, 0};
            } else if (Objects.equals(T2, d.a.a.a.a(3269237022558191909L))) {
                iArr = new int[]{63, 6, 0, 12, 0, 20, 1, 0};
            } else {
                iArr = (!Objects.equals(T2, d.a.a.a.a(3269237013968257317L)) && Objects.equals(T2, d.a.a.a.a(3269236971018584357L))) ? new int[]{63, 6, 0, 12, 0, 20, 1, 0} : new int[]{63, 6, 0, 12, 0, 11, 1, 0};
            }
            Log.i(d.a.a.a.a(3269236962428649765L), T2);
        }
        return l0(iArr);
    }

    static int[] T() {
        if (k3) {
            return g();
        }
        UsbService.w(g(), false);
        return C2;
    }

    public static void T0() {
        if (!X0 || Y0) {
            return;
        }
        Timer timer = a4;
        if (timer != null) {
            try {
                timer.cancel();
            } catch (Exception e6) {
                e6.printStackTrace();
            }
        }
        System.out.println(d.a.a.a.a(3269236172154667301L));
        if (Objects.equals(q0, d.a.a.a.a(3269236060485517605L))) {
            UsbService.w(l0(t4), false);
        } else {
            UsbService.w(o4, false);
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        D4 = jCurrentTimeMillis;
        Y0 = true;
        A4 = jCurrentTimeMillis;
        Y3 = new Timer();
        i iVar = new i();
        Z3 = iVar;
        Y3.schedule(iVar, e4);
    }

    public static void U(int[] iArr) {
        w1 = 42;
        B0 = iArr[4];
        String hexString = Integer.toHexString(iArr[4]);
        if (hexString.length() == 1) {
            hexString = d.a.a.a.a(3269236876529303845L) + hexString;
        }
        char cCharAt = hexString.charAt(1);
        if (cCharAt != 'a') {
            switch (cCharAt) {
                case '0':
                    s0 = MainActivity.v.getString(R.string.German);
                    break;
                case '1':
                    s0 = MainActivity.v.getString(R.string.EnglishGB);
                    break;
                case '2':
                    s0 = MainActivity.v.getString(R.string.EnglishUS);
                    break;
                case '3':
                    s0 = MainActivity.v.getString(R.string.Italian);
                    break;
                case '4':
                    s0 = MainActivity.v.getString(R.string.Spanish);
                    break;
                case '5':
                    s0 = MainActivity.v.getString(R.string.EnglishJP);
                    break;
                case '6':
                    s0 = MainActivity.v.getString(R.string.France);
                    break;
                case '7':
                    s0 = MainActivity.v.getString(R.string.EnglishCDN);
                    break;
                case '8':
                    s0 = MainActivity.v.getString(R.string.EnglishAUS);
                    break;
                case '9':
                    s0 = MainActivity.v.getString(R.string.Dutch);
                    break;
                default:
                    s0 = MainActivity.v.getString(R.string.Unknown);
                    break;
            }
        } else {
            s0 = MainActivity.v.getString(R.string.Russian);
        }
        D0 = Integer.parseInt(String.valueOf(hexString.charAt(0)) + d.a.a.a.a(3269236850759500069L), 16);
        String hexString2 = Integer.toHexString(iArr[5]);
        if (hexString2.length() == 1) {
            String str = d.a.a.a.a(3269236859349434661L) + hexString2;
        }
        if (D0(iArr[5], 0, 3) == 0) {
            t0 = d.a.a.a.a(3269236833579630885L);
        } else {
            t0 = d.a.a.a.a(3269236829284663589L);
        }
        if (D0(iArr[5], 0, 2) == 0) {
            x0 = d.a.a.a.a(3269236812104794405L);
        } else {
            x0 = d.a.a.a.a(3269236782040023333L);
        }
        if (D0(iArr[5], 0, 1) == 0) {
            v0 = d.a.a.a.a(3269236764860154149L);
        } else {
            v0 = d.a.a.a.a(3269236751975252261L);
        }
        if (D0(iArr[5], 1, 3) == 0) {
            u0 = d.a.a.a.a(3269235635283755301L);
        } else {
            u0 = d.a.a.a.a(3269235618103886117L);
        }
        if (D0(iArr[5], 1, 2) == 0) {
            w0 = d.a.a.a.a(3269235600924016933L);
        } else {
            w0 = d.a.a.a.a(3269235605218984229L);
        }
        String hexString3 = Integer.toHexString(iArr[6]);
        if (hexString3.length() == 1) {
            hexString3 = d.a.a.a.a(3269235592334082341L) + hexString3;
        }
        char cCharAt2 = hexString3.charAt(1);
        if (cCharAt2 == '0') {
            y0 = d.a.a.a.a(3269235566564278565L);
            z0 = d.a.a.a.a(3269235557974343973L);
        } else if (cCharAt2 == '1') {
            y0 = d.a.a.a.a(3269235532204540197L);
            z0 = d.a.a.a.a(3269235515024671013L);
        } else if (cCharAt2 != 'F') {
            y0 = d.a.a.a.a(3269235484959899941L);
            z0 = d.a.a.a.a(3269235442010226981L);
        } else {
            y0 = d.a.a.a.a(3269235497844801829L);
            z0 = d.a.a.a.a(3269235476369965349L);
        }
        E0 = iArr[7];
        if (D0(iArr[7], 1, 0) == 0) {
            U2 = false;
        } else {
            U2 = true;
        }
        SharedPreferences sharedPreferences = MainActivity.y;
        if (sharedPreferences != null) {
            sharedPreferences.edit().putBoolean(d.a.a.a.a(3269235450600161573L), U2).apply();
        }
        C0 = true;
    }

    public static void U0() {
        if (X0 && Y0) {
            try {
                Timer timer = Y3;
                if (timer != null) {
                    try {
                        timer.cancel();
                    } catch (Exception e6) {
                        e6.printStackTrace();
                    }
                }
                if (A4 != 0) {
                    Log.i(d.a.a.a.a(3269236043305648421L), d.a.a.a.a(3269236008945910053L) + (System.currentTimeMillis() - A4));
                    if (Objects.equals(q0, d.a.a.a.a(3269235987471073573L))) {
                        UsbService.w(l0(w4), false);
                    } else {
                        UsbService.w(m4, false);
                        UsbService.w(k4, false);
                    }
                    D4 = System.currentTimeMillis() - D4;
                    System.out.println(d.a.a.a.a(3269235970291204389L) + D4);
                    try {
                        Thread.sleep(100L);
                    } catch (InterruptedException e7) {
                        e7.printStackTrace();
                    }
                }
                System.out.println(d.a.a.a.a(3269235880096891173L));
                if (Objects.equals(q0, d.a.a.a.a(3269235794197545253L))) {
                    UsbService.w(l0(r4), false);
                } else {
                    UsbService.w(n4, false);
                }
                Y0 = false;
                F4 = System.currentTimeMillis();
                b4 = new j();
                long j6 = A4;
                if (j6 == 0) {
                    Timer timer2 = new Timer();
                    Y3 = timer2;
                    timer2.schedule(b4, e4);
                } else {
                    y4 = F4 - j6;
                    Timer timer3 = new Timer();
                    Y3 = timer3;
                    timer3.schedule(b4, y4);
                }
            } catch (Exception e8) {
                e8.printStackTrace();
            }
        }
    }

    static String V(int[] iArr) {
        String hexString;
        String strValueOf = String.valueOf(Character.toChars(iArr[0]));
        String strValueOf2 = String.valueOf(Character.toChars(iArr[1]));
        if (iArr[2] < 10) {
            hexString = d.a.a.a.a(3269235416240423205L) + Integer.toHexString(iArr[2]);
        } else {
            hexString = Integer.toHexString(iArr[2]);
        }
        String hexString2 = Integer.toHexString(iArr[3]);
        if (hexString2.length() == 1) {
            hexString2 = d.a.a.a.a(3269235390470619429L) + hexString2;
        }
        String hexString3 = Integer.toHexString(iArr[4]);
        if (hexString3.length() == 1) {
            hexString3 = d.a.a.a.a(3269235399060554021L) + hexString3;
        }
        return strValueOf + strValueOf2 + hexString + hexString2 + String.valueOf(hexString3.charAt(0));
    }

    public static int[] V0() {
        return l0(new int[]{59, 5, 128, T5, 10, U5, 0});
    }

    public static String W(int[] iArr, String str) {
        int iRound;
        long jRound;
        long jRound2;
        long jRound3;
        long jRound4;
        StringBuilder sb = new StringBuilder();
        String strA = d.a.a.a.a(3269231786993058085L);
        int i6 = 6;
        if (Objects.equals(str, d.a.a.a.a(3269231782698090789L))) {
            for (int i7 = 6; i7 <= 10; i7++) {
                if (iArr[i7] == 168) {
                    sb.append(d.a.a.a.a(3269231731158483237L));
                } else if (iArr[i7] == 162) {
                    sb.append(d.a.a.a.a(3269231739748417829L));
                } else {
                    sb.append((char) Integer.parseInt(Integer.toHexString(iArr[i7]), 16));
                }
            }
            if (sb.length() > 6) {
                sb.delete(5, sb.length());
                i6 = 5;
            }
            String strReplaceAll = sb.toString().replaceAll(d.a.a.a.a(3269231713978614053L), d.a.a.a.a(3269231692503777573L));
            if (r2.contains(d.a.a.a.a(3269231688208810277L))) {
                try {
                    boolean zContains = strReplaceAll.contains(d.a.a.a.a(3269231649554104613L));
                    String strReplaceAll2 = sb.toString().replaceAll(d.a.a.a.a(3269231658144039205L), d.a.a.a.a(3269231610899398949L));
                    if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.w0, d.a.a.a.a(3269231623784300837L))) {
                        if (zContains) {
                            double d6 = Float.parseFloat(strReplaceAll2) * 10.0f;
                            Double.isNaN(d6);
                            jRound4 = Math.round((d6 * 1.8d) + 320.0d);
                        } else {
                            double d7 = Float.parseFloat(strReplaceAll2) * 10.0f * (-1.0f);
                            Double.isNaN(d7);
                            jRound4 = Math.round((d7 * 1.8d) + 320.0d);
                        }
                    } else if (zContains) {
                        double d8 = (Float.parseFloat(strReplaceAll2) * 10.0f) - 320.0f;
                        Double.isNaN(d8);
                        jRound4 = Math.round(d8 / 1.8d);
                    } else {
                        double d9 = ((Float.parseFloat(strReplaceAll2) * 10.0f) * (-1.0f)) - 320.0f;
                        Double.isNaN(d9);
                        jRound4 = Math.round(d9 / 1.8d);
                    }
                    StringBuilder sb2 = new StringBuilder(String.valueOf((int) jRound4));
                    sb2.insert(sb2.length() - 1, d.a.a.a.a(3269231593719529765L));
                    strReplaceAll = sb2.toString();
                } catch (Exception e6) {
                    e6.printStackTrace();
                }
            }
            strA = (Objects.equals(S0, d.a.a.a.a(3269231602309464357L)) || Objects.equals(S0, d.a.a.a.a(3269231580834627877L))) ? strReplaceAll : strReplaceAll.replace(d.a.a.a.a(3269231585129595173L), d.a.a.a.a(3269231559359791397L));
            a0 = false;
            B = strA;
        }
        int i8 = 8;
        if (Objects.equals(str, d.a.a.a.a(3269231567949725989L))) {
            for (int i9 = i6; i9 <= 8; i9++) {
                if (iArr[i9] == 168) {
                    sb.append(d.a.a.a.a(3269231525000053029L));
                } else if (iArr[i9] == 162) {
                    sb.append(d.a.a.a.a(3269231533589987621L));
                } else {
                    sb.append((char) Integer.parseInt(Integer.toHexString(iArr[i9]), 16));
                }
            }
            strA = sb.toString().replaceAll(d.a.a.a.a(3269231507820183845L), d.a.a.a.a(3269231486345347365L));
            if (!Objects.equals(S0, d.a.a.a.a(3269231482050380069L)) && !Objects.equals(S0, d.a.a.a.a(3269231460575543589L))) {
                strA = strA.replace(d.a.a.a.a(3269231464870510885L), d.a.a.a.a(3269231439100707109L));
            }
            P = strA;
        }
        if (Objects.equals(str, d.a.a.a.a(3269231447690641701L)) || Objects.equals(str, d.a.a.a.a(3269231374676197669L))) {
            for (int i10 = i6; i10 <= 9; i10++) {
                if (iArr[i10] == 168) {
                    sb.append(d.a.a.a.a(3269231318841622821L));
                } else if (iArr[i10] == 162) {
                    sb.append(d.a.a.a.a(3269231327431557413L));
                } else {
                    sb.append((char) Integer.parseInt(Integer.toHexString(iArr[i10]), 16));
                }
            }
            if (sb.length() > 4) {
                sb.delete(4, sb.length());
                i6 = 4;
            }
            String strReplaceAll3 = sb.toString().replaceAll(d.a.a.a.a(3269231301661753637L), d.a.a.a.a(3269231280186917157L));
            if (r2.contains(d.a.a.a.a(3269231275891949861L))) {
                try {
                    String strReplaceAll4 = sb.toString().replaceAll(d.a.a.a.a(3269238933818638629L), d.a.a.a.a(3269238920933736741L));
                    if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.v0, d.a.a.a.a(3269238899458900261L))) {
                        iRound = Math.round(1000.0f / Float.parseFloat(strReplaceAll4));
                    } else {
                        if (t2) {
                            double d10 = Float.parseFloat(strReplaceAll4);
                            Double.isNaN(d10);
                            jRound = Math.round(2351.954d / d10);
                        } else {
                            double d11 = Float.parseFloat(strReplaceAll4);
                            Double.isNaN(d11);
                            jRound = Math.round(2824.8309999999997d / d11);
                        }
                        iRound = (int) jRound;
                    }
                    StringBuilder sb3 = new StringBuilder(String.valueOf(iRound));
                    sb3.insert(sb3.length() - 1, d.a.a.a.a(3269238877984063781L));
                    strReplaceAll3 = sb3.toString();
                } catch (Exception e7) {
                    e7.printStackTrace();
                }
            }
            strA = (Objects.equals(S0, d.a.a.a.a(3269238886573998373L)) || Objects.equals(S0, d.a.a.a.a(3269238865099161893L))) ? strReplaceAll3 : strReplaceAll3.replace(d.a.a.a.a(3269238869394129189L), d.a.a.a.a(3269238843624325413L));
            if (Objects.equals(str, d.a.a.a.a(3269238852214260005L))) {
                C = strA;
            }
            if (Objects.equals(str, d.a.a.a.a(3269238779199815973L))) {
                D = strA;
            }
        }
        if (Objects.equals(str, d.a.a.a.a(3269238723365241125L))) {
            if (iArr[i6] == 32) {
                i6++;
                i8 = 9;
            }
            if (iArr[i8] != 32) {
                i8++;
            }
            for (int i11 = i6; i11 <= i8; i11++) {
                if (iArr[i11] == 168) {
                    sb.append(d.a.a.a.a(3269238714775306533L));
                } else if (iArr[i11] == 162) {
                    sb.append(d.a.a.a.a(3269238689005502757L));
                } else {
                    sb.append((char) Integer.parseInt(Integer.toHexString(iArr[i11]), 16));
                }
            }
            String strReplaceAll5 = sb.toString().replaceAll(d.a.a.a.a(3269238697595437349L), d.a.a.a.a(3269238641760862501L));
            if (r2.contains(d.a.a.a.a(3269238637465895205L))) {
                try {
                    strReplaceAll5 = sb.toString().replaceAll(d.a.a.a.a(3269238628875960613L), d.a.a.a.a(3269238598811189541L));
                    if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.t0, d.a.a.a.a(3269238594516222245L))) {
                        double d12 = Float.parseFloat(strReplaceAll5);
                        Double.isNaN(d12);
                        jRound3 = Math.round(d12 * 0.621371d);
                    } else {
                        double d13 = Float.parseFloat(strReplaceAll5);
                        Double.isNaN(d13);
                        jRound3 = Math.round(d13 / 0.621371d);
                    }
                    strA = String.valueOf((int) jRound3);
                } catch (Exception e8) {
                    e8.printStackTrace();
                    strA = strReplaceAll5;
                }
            } else {
                strA = strReplaceAll5;
            }
            F = sb.toString().replaceAll(d.a.a.a.a(3269238577336353061L), d.a.a.a.a(3269238521501778213L));
        }
        if (Objects.equals(str, d.a.a.a.a(3269238517206810917L))) {
            while (i6 <= 9) {
                if (iArr[i6] == 168) {
                    sb.append(d.a.a.a.a(3269238495731974437L));
                } else if (iArr[i6] == 162) {
                    sb.append(d.a.a.a.a(3269238469962170661L));
                } else {
                    sb.append((char) Integer.parseInt(Integer.toHexString(iArr[i6]), 16));
                }
                i6++;
            }
            if (sb.length() > 5) {
                sb.delete(5, sb.length());
            }
            String strReplaceAll6 = sb.toString().replaceAll(d.a.a.a.a(3269238478552105253L), d.a.a.a.a(3269238439897399589L));
            if (r2.contains(d.a.a.a.a(3269238418422563109L))) {
                try {
                    String strReplaceAll7 = sb.toString().replaceAll(d.a.a.a.a(3269238409832628517L), d.a.a.a.a(3269239462099616037L));
                    if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.r0, d.a.a.a.a(3269239474984517925L))) {
                        double d14 = Float.parseFloat(strReplaceAll7);
                        Double.isNaN(d14);
                        jRound2 = Math.round((d14 / 0.6214d) * 10.0d);
                    } else {
                        double d15 = Float.parseFloat(strReplaceAll7);
                        Double.isNaN(d15);
                        jRound2 = Math.round(d15 * 0.6214d * 10.0d);
                    }
                    StringBuilder sb4 = new StringBuilder(String.valueOf((int) jRound2));
                    sb4.insert(sb4.length() - 1, d.a.a.a.a(3269239453509681445L));
                    strReplaceAll6 = sb4.toString();
                } catch (Exception e9) {
                    e9.printStackTrace();
                }
            }
            strA = (Objects.equals(S0, d.a.a.a.a(3269239427739877669L)) || Objects.equals(S0, d.a.a.a.a(3269239440624779557L))) ? strReplaceAll6 : strReplaceAll6.replace(d.a.a.a.a(3269239410560008485L), d.a.a.a.a(3269239419149943077L));
            E = strA;
        }
        return strA;
    }

    public static int[] W0() {
        return l0(new int[]{59, 5, 128, T5, 4, U5, 0});
    }

    public static void X() {
        n.y = false;
        n.x = false;
        n.f5557g = false;
        n.f5558h = false;
        n.f5559i = false;
        n.j = false;
        n.m = false;
        n.n = false;
        n.k = false;
        n.l = false;
        n.q = false;
        n.p = false;
        n.t = false;
        n.u = false;
        n.A = false;
        n.C = false;
        n.B = false;
        n.D = false;
        n.E = false;
    }

    public static int[] X0() {
        return l0(new int[]{59, 5, 128, T5, 5, U5, 0});
    }

    public static void Y() {
        if (!V0 || Z0) {
            return;
        }
        Timer timer = c4;
        if (timer != null) {
            try {
                timer.cancel();
            } catch (Exception e6) {
                e6.printStackTrace();
            }
        }
        System.out.println(d.a.a.a.a(3269235777017676069L));
        if (Objects.equals(q0, d.a.a.a.a(3269235695413297445L))) {
            UsbService.w(l0(u4), false);
        } else {
            UsbService.w(p4, false);
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        C4 = jCurrentTimeMillis;
        Z0 = true;
        B4 = jCurrentTimeMillis;
        g4 = new Timer();
        k kVar = new k();
        h4 = kVar;
        g4.schedule(kVar, f4);
    }

    public static int[] Y0() {
        return l0(new int[]{191, 3, 128, 29, 0});
    }

    public static void Z() {
        if (V0 && Z0) {
            try {
                Timer timer = g4;
                if (timer != null) {
                    try {
                        timer.cancel();
                    } catch (Exception e6) {
                        e6.printStackTrace();
                    }
                }
                if (B4 != 0) {
                    Log.i(d.a.a.a.a(3269235678233428261L), d.a.a.a.a(3269243297505411365L) + (System.currentTimeMillis() - B4));
                    if (Objects.equals(q0, d.a.a.a.a(3269243258850705701L))) {
                        UsbService.w(l0(v4), false);
                    } else {
                        UsbService.w(m4, false);
                    }
                    C4 = System.currentTimeMillis() - C4;
                    System.out.println(d.a.a.a.a(3269243241670836517L) + C4);
                    try {
                        Thread.sleep(100L);
                    } catch (InterruptedException e7) {
                        e7.printStackTrace();
                    }
                }
                System.out.println(d.a.a.a.a(3269243181541294373L));
                if (Objects.equals(q0, d.a.a.a.a(3269243091346981157L))) {
                    UsbService.w(l0(s4), false);
                } else {
                    UsbService.w(q4, false);
                }
                Z0 = false;
                E4 = System.currentTimeMillis();
                d4 = new a();
                long j6 = B4;
                if (j6 == 0) {
                    Timer timer2 = new Timer();
                    c4 = timer2;
                    timer2.schedule(d4, f4);
                } else {
                    z4 = E4 - j6;
                    Timer timer3 = new Timer();
                    c4 = timer3;
                    timer3.schedule(d4, z4);
                }
            } catch (Exception e8) {
                e8.printStackTrace();
            }
        }
    }

    public static int[] Z0() {
        return l0(new int[]{191, 3, 128, 22, 0});
    }

    public static String a(int[] iArr) {
        int i6 = iArr[0];
        int i7 = iArr[2];
        int i8 = iArr[1];
        String strA = d.a.a.a.a(3269237714047926565L);
        if (i6 != 128 && i6 != 91) {
            return strA;
        }
        if ((i7 == 231 || i7 == 255 || i7 == 192) && iArr.length > 6 && iArr[3] == 36) {
            strA = d.a.a.a.a(3269237709752959269L);
        }
        if (i7 == 192 && iArr.length > 6 && (iArr[3] == 35 || iArr[3] == 36)) {
            strA = d.a.a.a.a(3269237692573090085L);
        }
        if (i7 != 191) {
            return strA;
        }
        int i9 = iArr[3];
        if (i9 == 19) {
            String strA2 = d.a.a.a.a(3269237675393220901L);
            w1 = 33;
            return strA2;
        }
        switch (i9) {
            case 23:
                if (i8 < 6 || iArr.length <= 5) {
                    return strA;
                }
                String strA3 = d.a.a.a.a(3269237632443547941L);
                w1 = 12;
                return strA3;
            case 24:
                return (i8 != 5 || iArr.length <= 5) ? strA : d.a.a.a.a(3269237598083809573L);
            case 25:
                if (i8 != 6 || iArr.length <= 5) {
                    return strA;
                }
                String strA4 = d.a.a.a.a(3269237542249234725L);
                w1 = 14;
                return strA4;
            default:
                return strA;
        }
    }

    public static boolean a0() {
        try {
            return R.equals(o1);
        } catch (Error | Exception e6) {
            e6.printStackTrace();
            return false;
        }
    }

    public static int[] a1() {
        return l0(new int[]{59, 5, 128, T5, 6, U5, 0});
    }

    public static void b(String str) {
        int i6;
        int i7;
        String strR0 = R0(str);
        if (strR0.length() < 20) {
            int length = 20 - strR0.length();
            if (length % 2 == 0) {
                i6 = length / 2;
                i7 = i6;
            } else {
                int i8 = length / 2;
                i6 = i8 + 1;
                i7 = i8;
            }
            for (int i9 = 0; i9 < i6; i9++) {
                strR0 = d.a.a.a.a(3269241463554375973L) + strR0;
            }
            for (int i10 = 0; i10 < i7; i10++) {
                strR0 = strR0 + d.a.a.a.a(3269241437784572197L);
            }
        }
        int length2 = strR0.length();
        int[] iArr = new int[length2];
        for (int i11 = 0; i11 < strR0.length(); i11++) {
            try {
                char cCharAt = strR0.charAt(i11);
                if (P(cCharAt) == 0) {
                    iArr[i11] = String.valueOf(cCharAt).getBytes(StandardCharsets.ISO_8859_1)[0];
                } else {
                    iArr[i11] = P(cCharAt);
                }
            } catch (Exception e6) {
                e6.printStackTrace();
            }
        }
        ArrayList arrayList = new ArrayList();
        for (int i12 : L4) {
            arrayList.add(Integer.valueOf(i12));
        }
        for (int i13 = 0; i13 < length2; i13++) {
            arrayList.add(Integer.valueOf(iArr[i13]));
        }
        arrayList.add(0);
        int[] iArr2 = new int[arrayList.size()];
        for (int i14 = 0; i14 < arrayList.size(); i14++) {
            iArr2[i14] = ((Integer) arrayList.get(i14)).intValue();
        }
        UsbService.w(l0(iArr2), false);
        l1(3000, false);
    }

    public static boolean b0() {
        try {
            return R.equals(o1);
        } catch (Exception e6) {
            e6.printStackTrace();
            return false;
        }
    }

    public static int[] b1() {
        return l0(new int[]{59, 5, 128, T5, 3, U5, 0});
    }

    public static void c() {
        Log.i(d.a.a.a.a(3269242305367965989L), d.a.a.a.a(3269241128546926885L));
        try {
            long jCurrentTimeMillis = System.currentTimeMillis();
            while (((long) c5) + jCurrentTimeMillis > System.currentTimeMillis()) {
                if (b5) {
                    if (Objects.equals(q0, d.a.a.a.a(3269241119956992293L))) {
                        if (N2) {
                            UsbService.w(l0(com.e39.ak.e39ibus.app.j2.b.B0), true);
                            Thread.sleep(100L);
                        }
                        if (O2) {
                            UsbService.w(l0(com.e39.ak.e39ibus.app.j2.b.A0), true);
                            Thread.sleep(100L);
                        }
                        if (L2) {
                            UsbService.w(l0(com.e39.ak.e39ibus.app.j2.b.y0), true);
                            Thread.sleep(100L);
                        }
                        if (M2) {
                            UsbService.w(l0(com.e39.ak.e39ibus.app.j2.b.z0), true);
                            Thread.sleep(100L);
                        }
                    } else if (Objects.equals(q0, d.a.a.a.a(3269241102777123109L)) || Objects.equals(q0, d.a.a.a.a(3269241085597253925L))) {
                        if (N2) {
                            UsbService.w(l0(com.e39.ak.e39ibus.app.j2.b.F0), true);
                            Thread.sleep(100L);
                        }
                        if (O2) {
                            UsbService.w(l0(com.e39.ak.e39ibus.app.j2.b.E0), true);
                            Thread.sleep(100L);
                        }
                        if (L2) {
                            UsbService.w(l0(com.e39.ak.e39ibus.app.j2.b.C0), true);
                            Thread.sleep(100L);
                        }
                        if (M2) {
                            UsbService.w(l0(com.e39.ak.e39ibus.app.j2.b.D0), true);
                            Thread.sleep(100L);
                        }
                    } else {
                        if (N2) {
                            UsbService.w(l0(com.e39.ak.e39ibus.app.j2.b.v0), true);
                            Thread.sleep(100L);
                        }
                        if (O2) {
                            UsbService.w(l0(com.e39.ak.e39ibus.app.j2.b.u0), true);
                            Thread.sleep(100L);
                        }
                        if (L2) {
                            UsbService.w(l0(com.e39.ak.e39ibus.app.j2.b.s0), true);
                            Thread.sleep(100L);
                        }
                        if (M2) {
                            UsbService.w(l0(com.e39.ak.e39ibus.app.j2.b.t0), true);
                            Thread.sleep(100L);
                        }
                    }
                }
                if (k2.f5423f && k2.j && a5) {
                    int i6 = O5;
                    if (i6 == 1) {
                        UsbService.w(l0(com.e39.ak.e39ibus.app.j2.b.q0), true);
                    } else if (i6 == 2) {
                        UsbService.w(l0(com.e39.ak.e39ibus.app.j2.b.r0), true);
                    } else if (i6 == 3) {
                        UsbService.w(l0(com.e39.ak.e39ibus.app.j2.b.x0), true);
                    } else if (i6 != 4) {
                        UsbService.w(l0(com.e39.ak.e39ibus.app.j2.b.q0), true);
                    } else {
                        UsbService.w(l0(com.e39.ak.e39ibus.app.j2.b.w0), true);
                    }
                }
                Thread.sleep(300L);
            }
        } catch (InterruptedException e6) {
            e6.printStackTrace();
        }
    }

    public static boolean c0() {
        try {
            return R.equals(o1);
        } catch (Exception e6) {
            e6.printStackTrace();
            return false;
        }
    }

    public static int[] c1() {
        return l0(new int[]{59, 5, 128, T5, 15, U5, 0});
    }

    static void d(int i6) {
        int i7;
        int i8;
        if (NotificationService.f4459b) {
            return;
        }
        String string = MainActivity.v.getString(R.string.Cooling_Temperature);
        if (!Objects.equals(S0, d.a.a.a.a(3269242919548289317L)) && !Objects.equals(S0, d.a.a.a.a(3269242923843256613L))) {
            string = (Objects.equals(S0, d.a.a.a.a(3269242902368420133L)) || Objects.equals(S0, d.a.a.a.a(3269242906663387429L)) || Objects.equals(S0, d.a.a.a.a(3269242893778485541L))) ? MainActivity.G.getString(R.string.Cooling_Temperature) : R0(string);
        }
        if (i6 < 100 && i6 > 0) {
            string = string + d.a.a.a.a(3269242863713714469L);
            if (i6 < 10) {
                string = string + d.a.a.a.a(3269242872303649061L);
            }
        } else if (i6 < 0 && i6 > -10) {
            string = string + d.a.a.a.a(3269242846533845285L);
        }
        String strSubstring = string + d.a.a.a.a(3269242855123779877L) + String.valueOf(i6) + d.a.a.a.a(3269242829353976101L) + com.e39.ak.e39ibus.app.j2.a.w0;
        if (strSubstring.length() < 20) {
            int length = 20 - strSubstring.length();
            if (length % 2 == 0) {
                i8 = length / 2;
                i7 = i8;
            } else {
                int i9 = length / 2;
                i7 = i9;
                i8 = i9 + 1;
            }
            for (int i10 = 0; i10 < i8; i10++) {
                strSubstring = d.a.a.a.a(3269242837943910693L) + strSubstring;
            }
            for (int i11 = 0; i11 < i7; i11++) {
                strSubstring = strSubstring + d.a.a.a.a(3269242812174106917L);
            }
        }
        if (strSubstring.length() > 20) {
            while (strSubstring.length() > 20) {
                strSubstring = strSubstring.substring(0, strSubstring.length() - 1);
            }
        }
        byte[] bytes = new byte[strSubstring.length()];
        try {
            bytes = strSubstring.getBytes(d.a.a.a.a(3269242820764041509L));
        } catch (UnsupportedEncodingException e6) {
            e6.printStackTrace();
        }
        int length2 = strSubstring.length();
        int[] iArr = new int[length2];
        for (int i12 = 0; i12 < bytes.length; i12++) {
            iArr[i12] = bytes[i12];
            if (iArr[i12] == -80) {
                iArr[i12] = 168;
            }
            if (iArr[i12] == -4) {
                iArr[i12] = 166;
            }
            if (iArr[i12] == -42) {
                iArr[i12] = 162;
            }
        }
        ArrayList arrayList = new ArrayList();
        for (int i13 : L4) {
            arrayList.add(Integer.valueOf(i13));
        }
        for (int i14 = 0; i14 < length2; i14++) {
            arrayList.add(Integer.valueOf(iArr[i14]));
        }
        arrayList.add(0);
        int[] iArr2 = new int[arrayList.size()];
        for (int i15 = 0; i15 < arrayList.size(); i15++) {
            iArr2[i15] = ((Integer) arrayList.get(i15)).intValue();
        }
        UsbService.w(l0(iArr2), false);
    }

    public static boolean d0() {
        try {
            return R.equals(o1);
        } catch (Exception e6) {
            e6.printStackTrace();
            return false;
        }
    }

    public static int[] d1() {
        return l0(new int[]{59, 5, 128, T5, 16, U5, 0});
    }

    public static void e() {
        if (!f3 || S <= h3) {
            u3 = 0;
            t3 = 0;
            l3 = 0;
            m3 = 0;
            o3 = 0;
            n3 = 0;
            s3 = 0;
            r3 = 0;
            k3 = false;
            UsbService.w(g(), false);
            UsbService.w(C2, false);
        }
    }

    public static boolean e0() {
        try {
            return R.equals(o1);
        } catch (Exception e6) {
            e6.printStackTrace();
            return false;
        }
    }

    public static int[] e1() {
        return l0(new int[]{59, 5, 128, T5, 10, X5, 0});
    }

    static void f() {
        if (k3 || !e0()) {
            return;
        }
        if (!c3.equals(d.a.a.a.a(3269235308866240805L)) || g3) {
            k3 = true;
            new l().start();
        }
    }

    public static boolean f0() {
        try {
            return R.equals(o1);
        } catch (Exception e6) {
            e6.printStackTrace();
            return false;
        }
    }

    public static int[] f1() {
        return l0(new int[]{59, 5, 128, T5, 4, X5, 0});
    }

    static int[] g() {
        int[] iArr;
        if (k3) {
            w2[0] = 255;
        }
        if (Objects.equals(q0, d.a.a.a.a(3269235364700815653L))) {
            int[] iArr2 = w2;
            iArr = new int[]{63, 18, 208, 12, 0, 0, 255, 255, m3 + q3, u3 + t3 + l3 + n3 + p3, r3 + o3, iArr2[2], s3, iArr2[0], iArr2[1], iArr2[3], 0, 0, 0, 0};
        } else if (q0.equals(d.a.a.a.a(3269235347520946469L))) {
            iArr = new int[]{63, 12, 0, 12, 0, 0, 0, 0, l3 + m3, r3, 0, 0, 0, 0};
        } else if (O0) {
            iArr = new int[]{63, 15, 208, 12, 0, 0, u3 + o3 + l3, t3 + n3 + m3, r3, s3, 0, w2[0], 0, 0, 0, 0, 0};
        } else {
            int[] iArr3 = w2;
            iArr = new int[]{63, 15, 208, 12, 0, 0, 0, 0, 0, t3 + u3 + r3 + l3, m3 + n3, o3, s3, iArr3[0], iArr3[1], 0, 0};
        }
        return l0(iArr);
    }

    public static boolean g0() {
        try {
            return R.equals(o1);
        } catch (Exception e6) {
            e6.printStackTrace();
            return false;
        }
    }

    public static int[] g1() {
        return l0(new int[]{59, 5, 128, T5, 5, X5, 0});
    }

    static void h(int[] iArr) {
        if (D0(iArr[4], 1, 1) == 1) {
            K2 = false;
        }
        if (iArr[4] == 0) {
            K2 = true;
        }
        if (!k5 && K2 && iArr[5] == 255 && L0 == 0 && l5 && s2.contains(d.a.a.a.a(3269236331068457253L))) {
            s1();
        }
    }

    public static boolean h0() {
        try {
            return R.equals(o1);
        } catch (Exception e6) {
            e6.printStackTrace();
            return false;
        }
    }

    public static void h1(int i6, int i7) {
        UsbService.w(l0(new int[]{i6, 3, i7, 1, 0}), false);
    }

    public static int[] i(String str) {
        if (str.length() % 2 != 0) {
            str = d.a.a.a.a(3269237726932828453L) + str;
        }
        int[] iArr = new int[str.length() / 2];
        d.a.a.a.a(3269237735522763045L);
        int i6 = 0;
        int i7 = 0;
        while (i6 <= str.length() - 1) {
            int i8 = i6 + 2;
            iArr[i7] = Integer.parseInt(str.substring(i6, i8), 16);
            i7++;
            i6 = i8;
        }
        return iArr;
    }

    public static boolean i0() {
        try {
            return R.equals(o1);
        } catch (Exception e6) {
            e6.printStackTrace();
            return false;
        }
    }

    public static void i1(boolean z6) {
        K0 = z6;
    }

    /* JADX WARN: Code duplicated, block: B:34:0x00d2  */
    public static int[] j(String str, int i6, boolean z6) {
        int i7;
        int i8;
        if (z6) {
            str = l2;
            i6 = k2;
        }
        if (!Objects.equals(S0, d.a.a.a.a(3269230803445547301L)) && !Objects.equals(Locale.getDefault().getDisplayLanguage(), d.a.a.a.a(3269230790560645413L)) && !Objects.equals(S0, d.a.a.a.a(3269230794855612709L))) {
            Log.i(d.a.a.a.a(3269230773380776229L), S0);
            str = R0(str);
        }
        if (str.length() < 20) {
            int length = 20 - str.length();
            if (length % 2 == 0) {
                i8 = length / 2;
                i7 = i8;
            } else {
                int i9 = length / 2;
                i7 = i9;
                i8 = i9 + 1;
            }
            for (int i10 = 0; i10 < i8; i10++) {
                str = d.a.a.a.a(3269230751905939749L) + str;
            }
            for (int i11 = 0; i11 < i7; i11++) {
                str = str + d.a.a.a.a(3269230760495874341L);
            }
        }
        int[] iArr = {104, 25, 128, 26};
        ArrayList arrayList = new ArrayList();
        int i12 = 53;
        int i13 = 3;
        if (i6 == 0) {
            i13 = 0;
        } else if (i6 == 1) {
            i12 = 55;
            i13 = 4;
        } else if (i6 != 2) {
            if (i6 != 3) {
                if (i6 != 4) {
                    i13 = 0;
                } else {
                    i13 = 5;
                }
            }
            i12 = 55;
        } else {
            i12 = 55;
            i13 = 1;
        }
        for (int i14 = 0; i14 < 4; i14++) {
            arrayList.add(Integer.valueOf(iArr[i14]));
        }
        arrayList.add(Integer.valueOf(i12));
        arrayList.add(Integer.valueOf(i13));
        byte[] bytes = new byte[20];
        try {
            bytes = str.getBytes(d.a.a.a.a(3269230734726070565L));
        } catch (UnsupportedEncodingException e6) {
            e6.printStackTrace();
        }
        for (byte b6 : bytes) {
            arrayList.add(Integer.valueOf(b6));
        }
        arrayList.add(0);
        int[] iArr2 = new int[arrayList.size()];
        for (int i15 = 0; i15 < arrayList.size(); i15++) {
            iArr2[i15] = ((Integer) arrayList.get(i15)).intValue();
        }
        return l0(iArr2);
    }

    public static boolean j0() {
        try {
            return R.equals(o1);
        } catch (Exception e6) {
            e6.printStackTrace();
            return false;
        }
    }

    public static void j1(int i6) {
        if (U) {
            if (i6 < 70) {
                V = d.a.a.a.a(3269237447759954213L);
                return;
            }
            if (i6 >= 70 && i6 < 130) {
                V = d.a.a.a.a(3269237426285117733L);
            } else if (i6 >= 130) {
                V = d.a.a.a.a(3269237387630412069L);
            }
        }
    }

    public static void k(int i6) {
        boolean z6;
        boolean z7;
        if (s1 || v1) {
            Y5.cancel();
            Y5.start();
            if (i6 < 32 || i6 >= 64) {
                z6 = false;
            } else {
                A2++;
                E2 = true;
                J2++;
                z6 = true;
            }
            if (i6 < 64 || i6 >= 96) {
                z7 = false;
            } else {
                B2++;
                D2 = true;
                J2++;
                z7 = true;
            }
            if (!z6 && !z7) {
                if ((B2 == 1 || A2 == 1) && v1 && !z2) {
                    if (D2) {
                        UsbService.w(P0(false), true);
                        m0 = true;
                    }
                    if (E2) {
                        UsbService.w(O0(false), true);
                        m0 = true;
                    }
                }
                boolean z8 = m0;
                if (!z8) {
                    B2 = 0;
                    A2 = 0;
                }
                E2 = false;
                D2 = false;
                F2 = false;
                J2 = 0;
                if ((z2 || (G2 && (A2 > 1 || B2 > 1))) && !z8) {
                    z2 = false;
                    G2 = false;
                    try {
                        Thread.sleep(c2);
                    } catch (InterruptedException e6) {
                        e6.printStackTrace();
                    }
                    UsbService.w(T(), true);
                }
            }
            if (J2 > 1 && !m0 && s1 && S <= y2 && (n.f5554d || t1)) {
                if (z6) {
                    UsbService.w(O0(true), true);
                    z2 = true;
                }
                if (z7) {
                    UsbService.w(P0(true), true);
                    z2 = true;
                }
            }
            if (z6) {
                if (F2) {
                    B2 = 0;
                    A2 = 0;
                    m0 = false;
                    UsbService.w(T(), true);
                }
                if (A2 >= u1 && m0) {
                    if (G2) {
                        UsbService.w(O0(true), true);
                        G2 = false;
                        try {
                            Thread.sleep(c2);
                        } catch (InterruptedException e7) {
                            e7.printStackTrace();
                        }
                        UsbService.w(T(), true);
                    } else {
                        UsbService.w(T(), true);
                    }
                    B2 = 0;
                    A2 = 0;
                    E2 = false;
                    D2 = false;
                    m0 = false;
                    F2 = true;
                }
                if (D2) {
                    UsbService.w(T(), true);
                    D2 = false;
                    E2 = false;
                }
                if (A2 == 1 && I2 && S <= y2 && (n.f5554d || t1)) {
                    UsbService.w(O0(true), true);
                    G2 = true;
                }
            }
            if (z7) {
                if (F2) {
                    B2 = 0;
                    A2 = 0;
                    m0 = false;
                    UsbService.w(T(), true);
                }
                if (B2 >= u1 && m0) {
                    if (G2) {
                        UsbService.w(P0(true), true);
                        G2 = false;
                        try {
                            Thread.sleep(c2);
                        } catch (InterruptedException e8) {
                            e8.printStackTrace();
                        }
                        UsbService.w(T(), true);
                    } else {
                        UsbService.w(T(), true);
                    }
                    B2 = 0;
                    A2 = 0;
                    E2 = false;
                    D2 = false;
                    m0 = false;
                    F2 = true;
                }
                if (E2) {
                    UsbService.w(T(), true);
                    E2 = false;
                    D2 = false;
                }
                if (B2 == 1 && I2 && S <= y2) {
                    if (n.f5554d || t1) {
                        UsbService.w(P0(true), true);
                        G2 = true;
                    }
                }
            }
        }
    }

    public static boolean k0() {
        try {
            return R.equals(o1);
        } catch (Exception e6) {
            e6.printStackTrace();
            return false;
        }
    }

    static void k1(int[] iArr) {
        if (iArr.length <= 6 || !k2.j) {
            return;
        }
        if (iArr[5] == 1) {
            k2.f5423f = true;
        } else if (iArr[5] == 0) {
            k2.f5423f = false;
        }
    }

    public static void l(int[] iArr) {
        if (iArr.length > 20) {
            if (O0) {
                w2[0] = iArr[23];
            } else {
                w2[0] = iArr[19];
                Log.i(d.a.a.a.a(3269238255213805861L), d.a.a.a.a(3269238233738969381L) + Integer.toHexString(iArr[19]));
                w2[1] = iArr[20];
                Log.i(d.a.a.a.a(3269238177904394533L), d.a.a.a.a(3269238156429558053L) + Integer.toHexString(iArr[20]));
                if (q0.equals(d.a.a.a.a(3269238147839623461L)) && iArr.length > 21) {
                    w2[2] = iArr[11];
                    Log.i(d.a.a.a.a(3269238130659754277L), d.a.a.a.a(3269238092005048613L) + Integer.toHexString(iArr[11]));
                    w2[3] = iArr[22];
                    Log.i(d.a.a.a.a(3269238006105702693L), d.a.a.a.a(3269237984630866213L) + Integer.toHexString(iArr[22]));
                }
            }
            j0 = true;
        }
    }

    public static int[] l0(int[] iArr) {
        int i6 = 0;
        if (iArr[iArr.length - 1] != 0) {
            iArr[iArr.length - 1] = 0;
        }
        int i7 = iArr[0];
        while (i6 < iArr.length - 1) {
            i6++;
            i7 ^= iArr[i6];
        }
        iArr[iArr.length - 1] = i7;
        return iArr;
    }

    static void l1(int i6, boolean z6) {
        try {
            if (o2) {
                return;
            }
            o2 = z6;
            Timer timer = p2;
            if (timer != null && q2 != null) {
                timer.cancel();
                q2.cancel();
            }
            p2 = new Timer();
            f fVar = new f(z6);
            q2 = fVar;
            try {
                p2.schedule(fVar, i6);
            } catch (Exception e6) {
                e6.printStackTrace();
            }
        } catch (Exception unused) {
        }
    }

    public static String m(int[] iArr) {
        String strA = d.a.a.a.a(3269239393380139301L);
        switch (iArr[4]) {
            case 1:
                w1 = 5;
                return strA;
            case 2:
                w1 = 4;
                return strA;
            case 3:
                String strA2 = d.a.a.a.a(3269239406265041189L);
                w1 = 17;
                return strA2;
            case 4:
                String strA3 = d.a.a.a.a(3269239354725433637L);
                w1 = 19;
                return strA3;
            case 5:
                String strA4 = d.a.a.a.a(3269239298890858789L);
                w1 = 18;
                return strA4;
            case 6:
                String strA5 = d.a.a.a.a(3269239225876414757L);
                w1 = 11;
                return strA5;
            case 7:
            case 8:
            case 11:
            case 12:
            case 13:
            case 14:
            default:
                return d.a.a.a.a(3269237795652305189L);
            case 9:
                String strA6 = d.a.a.a.a(3269239217286480165L);
                w1 = 16;
                return strA6;
            case 10:
                String strA7 = d.a.a.a.a(3269239174336807205L);
                w1 = 16;
                return strA7;
            case 15:
                String strA8 = d.a.a.a.a(3269239135682101541L);
                w1 = 15;
                return strA8;
            case 16:
                String strA9 = d.a.a.a.a(3269239105617330469L);
                w1 = 20;
                return strA9;
            case 17:
                String strA10 = d.a.a.a.a(3269239092732428581L);
                w1 = 21;
                return strA10;
            case 18:
                String strA11 = d.a.a.a.a(3269239045487788325L);
                w1 = 22;
                return strA11;
            case 19:
                String strA12 = d.a.a.a.a(3269238985358246181L);
                w1 = 23;
                return strA12;
            case 20:
                String strA13 = d.a.a.a.a(3269238955293475109L);
                w1 = 24;
                return strA13;
        }
    }

    public static boolean m0() {
        try {
            return P1.equals(p1);
        } catch (Exception e6) {
            e6.printStackTrace();
            return false;
        }
    }

    public static int[] m1() {
        Calendar calendar = Calendar.getInstance();
        return l0(new int[]{59, 7, 128, z, 2, calendar.get(5), calendar.get(2) + 1, calendar.get(1) - 2000, 0});
    }

    public static void n(int i6) {
        int i7;
        int i8;
        if (NotificationService.f4459b) {
            return;
        }
        String string = MainActivity.v.getString(R.string.Oil_Temp);
        if (!Objects.equals(S0, d.a.a.a.a(3269243873031029029L)) && !Objects.equals(S0, d.a.a.a.a(3269243842966257957L))) {
            string = (Objects.equals(S0, d.a.a.a.a(3269243855851159845L)) || Objects.equals(S0, d.a.a.a.a(3269243825786388773L)) || Objects.equals(S0, d.a.a.a.a(3269243812901486885L))) ? MainActivity.G.getString(R.string.Oil_Temp) : R0(string);
        }
        if (i6 < 100) {
            string = string + d.a.a.a.a(3269243817196454181L);
            if (i6 < 10) {
                string = string + d.a.a.a.a(3269243791426650405L);
            }
        }
        String str = string + d.a.a.a.a(3269243800016584997L) + String.valueOf(i6) + d.a.a.a.a(3269243774246781221L) + com.e39.ak.e39ibus.app.j2.a.w0;
        if (str.length() < 20) {
            int length = 20 - str.length();
            if (length % 2 == 0) {
                i7 = length / 2;
                i8 = i7;
            } else {
                int i9 = length / 2;
                i7 = i9 + 1;
                i8 = i9;
            }
            for (int i10 = 0; i10 < i7; i10++) {
                str = d.a.a.a.a(3269243782836715813L) + str;
            }
            for (int i11 = 0; i11 < i8; i11++) {
                str = str + d.a.a.a.a(3269243757066912037L);
            }
        }
        byte[] bytes = new byte[str.length()];
        try {
            bytes = str.getBytes(d.a.a.a.a(3269243765656846629L));
        } catch (UnsupportedEncodingException e6) {
            e6.printStackTrace();
        }
        int length2 = str.length();
        int[] iArr = new int[length2];
        for (int i12 = 0; i12 < bytes.length; i12++) {
            iArr[i12] = bytes[i12];
            if (iArr[i12] == -80) {
                iArr[i12] = 168;
            }
            if (iArr[i12] == -4) {
                iArr[i12] = 166;
            }
            if (iArr[i12] == -42) {
                iArr[i12] = 162;
            }
        }
        ArrayList arrayList = new ArrayList();
        for (int i13 : L4) {
            arrayList.add(Integer.valueOf(i13));
        }
        for (int i14 = 0; i14 < length2; i14++) {
            arrayList.add(Integer.valueOf(iArr[i14]));
        }
        arrayList.add(0);
        int[] iArr2 = new int[arrayList.size()];
        for (int i15 = 0; i15 < arrayList.size(); i15++) {
            iArr2[i15] = ((Integer) arrayList.get(i15)).intValue();
        }
        UsbService.w(l0(iArr2), false);
    }

    public static boolean n0() {
        try {
            return P1.equals(p1);
        } catch (Exception e6) {
            e6.printStackTrace();
            return false;
        }
    }

    public static int[] n1(int i6) {
        return l0(new int[]{59, 6, 128, z, 9, 0, i6, 0});
    }

    public static void o() {
        UsbService.w(S0(true), false);
        a2 = false;
    }

    public static boolean o0() {
        try {
            return P1.equals(p1);
        } catch (Exception e6) {
            e6.printStackTrace();
            return false;
        }
    }

    public static int[] o1() {
        Calendar calendar = Calendar.getInstance();
        int i6 = calendar.get(11);
        calendar.get(9);
        return l0(new int[]{59, 6, 128, z, 1, i6, calendar.get(12), 0});
    }

    static void p(String str, String str2, int i6, int i7) {
        int[] iArr;
        int i8;
        int i9;
        int i10;
        int i11;
        int i12;
        int i13;
        d.a.a.a.a(3269243538023579941L);
        if (N4) {
            String strReplaceAll = str.replaceAll(d.a.a.a.a(3269243477894037797L), d.a.a.a.a(3269243452124234021L));
            String strReplaceAll2 = str2.replaceAll(d.a.a.a.a(3269243447829266725L), d.a.a.a.a(3269243456419201317L));
            if (strReplaceAll.length() < 6) {
                int length = 6 - strReplaceAll.length();
                if (length % 2 == 0) {
                    i11 = length / 2;
                    i10 = i11;
                } else {
                    int i14 = length / 2;
                    i10 = i14;
                    i11 = i14 + 1;
                }
                for (int i15 = 0; i15 < i11; i15++) {
                    strReplaceAll = d.a.a.a.a(3269243434944364837L) + strReplaceAll;
                }
                for (int i16 = 0; i16 < i10; i16++) {
                    strReplaceAll = strReplaceAll + d.a.a.a.a(3269243443534299429L);
                }
            }
            if (strReplaceAll2.length() < 6) {
                int length2 = 6 - strReplaceAll2.length();
                if (length2 % 2 == 0) {
                    i8 = length2 / 2;
                    i9 = i8;
                } else {
                    i8 = length2 / 2;
                    i9 = i8 + 1;
                }
                for (int i17 = 0; i17 < i8; i17++) {
                    strReplaceAll2 = d.a.a.a.a(3269243417764495653L) + strReplaceAll2;
                }
                for (int i18 = 0; i18 < i9; i18++) {
                    strReplaceAll2 = strReplaceAll2 + d.a.a.a.a(3269243426354430245L);
                }
            }
            byte[] bytes = new byte[strReplaceAll.length()];
            try {
                bytes = strReplaceAll.getBytes(d.a.a.a.a(3269243400584626469L));
            } catch (UnsupportedEncodingException e6) {
                e6.printStackTrace();
            }
            int length3 = strReplaceAll.length();
            int[] iArr2 = new int[length3];
            for (int i19 = 0; i19 < bytes.length; i19++) {
                iArr2[i19] = bytes[i19];
            }
            byte[] bytes2 = new byte[strReplaceAll2.length()];
            try {
                bytes2 = strReplaceAll2.getBytes(d.a.a.a.a(3269243370519855397L));
            } catch (UnsupportedEncodingException e7) {
                e7.printStackTrace();
            }
            int length4 = strReplaceAll2.length();
            int[] iArr3 = new int[length4];
            for (int i20 = 0; i20 < bytes2.length; i20++) {
                iArr3[i20] = bytes2[i20];
            }
            ArrayList arrayList = new ArrayList();
            for (int i21 : L4) {
                arrayList.add(Integer.valueOf(i21));
            }
            for (int i22 = 0; i22 < length3; i22++) {
                arrayList.add(Integer.valueOf(iArr2[i22]));
            }
            if (i6 >= 1) {
                arrayList.add(178);
                if (i6 >= 2) {
                    arrayList.add(181);
                    if (i6 >= 3) {
                        arrayList.add(183);
                    } else {
                        arrayList.add(32);
                    }
                } else {
                    arrayList.add(32);
                    arrayList.add(32);
                }
                arrayList.add(173);
            } else {
                arrayList.add(32);
                arrayList.add(32);
                arrayList.add(32);
                arrayList.add(32);
            }
            if (i7 >= 1) {
                arrayList.add(174);
                if (i7 >= 2) {
                    if (i7 >= 3) {
                        arrayList.add(183);
                    } else {
                        arrayList.add(32);
                    }
                    arrayList.add(181);
                } else {
                    arrayList.add(32);
                    arrayList.add(32);
                }
                arrayList.add(178);
            } else {
                arrayList.add(32);
                arrayList.add(32);
                arrayList.add(32);
                arrayList.add(32);
            }
            for (int i23 = 0; i23 < length4; i23++) {
                arrayList.add(Integer.valueOf(iArr3[i23]));
            }
            arrayList.add(0);
            iArr = new int[arrayList.size()];
            for (int i24 = 0; i24 < arrayList.size(); i24++) {
                iArr[i24] = ((Integer) arrayList.get(i24)).intValue();
            }
        } else {
            String str3 = str + d.a.a.a.a(3269243533728612645L) + str2;
            if (str3.length() < 20) {
                int length5 = 20 - str3.length();
                if (length5 % 2 == 0) {
                    i12 = length5 / 2;
                    i13 = i12;
                } else {
                    int i25 = length5 / 2;
                    i12 = i25 + 1;
                    i13 = i25;
                }
                for (int i26 = 0; i26 < i12; i26++) {
                    str3 = d.a.a.a.a(3269243542318547237L) + str3;
                }
                for (int i27 = 0; i27 < i13; i27++) {
                    str3 = str3 + d.a.a.a.a(3269243516548743461L);
                }
            }
            byte[] bytes3 = new byte[str3.length()];
            try {
                bytes3 = str3.getBytes(d.a.a.a.a(3269243525138678053L));
            } catch (UnsupportedEncodingException e8) {
                e8.printStackTrace();
            }
            int length6 = str3.length();
            int[] iArr4 = new int[length6];
            for (int i28 = 0; i28 < bytes3.length; i28++) {
                iArr4[i28] = bytes3[i28];
            }
            ArrayList arrayList2 = new ArrayList();
            for (int i29 : L4) {
                arrayList2.add(Integer.valueOf(i29));
            }
            for (int i30 = 0; i30 < length6; i30++) {
                arrayList2.add(Integer.valueOf(iArr4[i30]));
            }
            arrayList2.add(0);
            iArr = new int[arrayList2.size()];
            for (int i31 = 0; i31 < arrayList2.size(); i31++) {
                iArr[i31] = ((Integer) arrayList2.get(i31)).intValue();
            }
        }
        UsbService.w(l0(iArr), false);
        l1(1500, false);
    }

    public static boolean p0() {
        try {
            return P1.equals(p1);
        } catch (Exception e6) {
            e6.printStackTrace();
            return false;
        }
    }

    public static int[] p1(int i6, int i7) {
        return l0(new int[]{59, 6, 128, z, 15, i6, i7, 0});
    }

    static void q(int i6) {
        String hexString = Integer.toHexString(i6);
        if (hexString.length() == 1) {
            String str = d.a.a.a.a(3269241472144310565L) + hexString;
        }
        if (D0(i6, 0, 3) == 1) {
            if (!k5 && s2.contains(d.a.a.a.a(3269241480734245157L)) && l5) {
                s1();
            }
            h5 = true;
        }
        if (D0(i6, 0, 2) == 1) {
            h5 = false;
            UsbService.u = true;
            try {
                CountDownTimer countDownTimer = N5;
                if (countDownTimer != null) {
                    countDownTimer.cancel();
                }
            } catch (Error | Exception unused) {
            }
            E();
        }
        if (D0(i6, 0, 1) == 1) {
            h5 = false;
        }
    }

    public static boolean q0() {
        try {
            return P1.equals(p1);
        } catch (Exception e6) {
            e6.printStackTrace();
            return false;
        }
    }

    public static int[] q1(int i6, int i7) {
        return l0(new int[]{59, 6, 128, z, 16, i6, i7, 0});
    }

    static void r(int i6, com.e39.ak.e39ibus.app.g3.a aVar) {
        try {
            int[] iArr = {70, 90, 110, 130, 150, 180, 400};
            if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.r0, d.a.a.a.a(3269239552293929253L))) {
                double d6 = i6;
                Double.isNaN(d6);
                i6 = (int) (d6 / 0.6214d);
            }
            aVar.b();
            int i7 = Q5;
            if (i6 >= iArr[i7]) {
                if (i7 != 7) {
                    Q5 = i7 + 1;
                }
                aVar.f(aVar.c() + 1);
            } else {
                if (i7 <= 0 || i6 >= iArr[i7 - 1]) {
                    return;
                }
                Q5 = i7 - 1;
                aVar.f(aVar.c() - 1);
            }
        } catch (Exception unused) {
        }
    }

    public static boolean r0() {
        try {
            return P1.equals(p1);
        } catch (Exception e6) {
            e6.printStackTrace();
            return false;
        }
    }

    static void r1() throws InterruptedException {
        int[] iArr;
        UsbService.w(j(MainActivity.v.getString(R.string.EmergenyBraking), 3, false), true);
        l1(z1(O1 + 3000, false), true);
        int i6 = O1 / 150;
        int i7 = 0;
        while (i7 < i6) {
            String strValueOf = String.valueOf(MainActivity.y.getStringSet(MainActivity.v.getString(R.string.Key_BFDLights), Collections.emptySet()));
            if (Objects.equals(q0, d.a.a.a.a(3269241373360062757L))) {
                int[] iArr2 = w2;
                iArr = new int[]{63, 18, 208, 12, 0, 0, 255, 255, 0, 0, 0, 0, 0, iArr2[0], iArr2[1], 0, 0, 0, 0, 0};
                if (strValueOf.contains(d.a.a.a.a(3269241356180193573L))) {
                    iArr[4] = iArr[4] + 32;
                }
                if (i7 % 2 == 0) {
                    if (strValueOf.contains(d.a.a.a.a(3269241364770128165L))) {
                        iArr[8] = iArr[8] + 32;
                    }
                    if (strValueOf.contains(d.a.a.a.a(3269241339000324389L))) {
                        iArr[8] = iArr[8] + 64;
                    }
                    if (strValueOf.contains(d.a.a.a.a(3269241347590258981L))) {
                        iArr[10] = iArr[10] + 32;
                    }
                    if (strValueOf.contains(d.a.a.a.a(3269241321820455205L))) {
                        iArr[10] = iArr[10] + 128;
                    }
                    if (strValueOf.contains(d.a.a.a.a(3269241330410389797L))) {
                        iArr[10] = iArr[10] + 16;
                    }
                }
            } else {
                int[] iArr3 = w2;
                iArr = new int[]{63, 15, 208, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, iArr3[0], iArr3[1], 0, 0};
                if (strValueOf.contains(d.a.a.a.a(3269241304640586021L))) {
                    iArr[5] = iArr[5] + 16;
                }
                if (i7 % 2 == 0) {
                    if (strValueOf.contains(d.a.a.a.a(3269241313230520613L))) {
                        iArr[11] = iArr[11] + 64;
                    }
                    if (strValueOf.contains(d.a.a.a.a(3269241287460716837L))) {
                        iArr[10] = iArr[10] + 64;
                    }
                    if (strValueOf.contains(d.a.a.a.a(3269241296050651429L))) {
                        iArr[10] = iArr[10] + 128;
                    }
                    if (strValueOf.contains(d.a.a.a.a(3269241270280847653L))) {
                        iArr[11] = iArr[11] + 2;
                    }
                    if (strValueOf.contains(d.a.a.a.a(3269241278870782245L))) {
                        iArr[11] = iArr[11] + 4;
                    }
                    if (strValueOf.contains(d.a.a.a.a(3269241253100978469L))) {
                        iArr[9] = iArr[9] + 128;
                    }
                    if (strValueOf.contains(d.a.a.a.a(3269241261690913061L))) {
                        iArr[9] = iArr[9] + 8;
                    }
                    if (strValueOf.contains(d.a.a.a.a(3269241235921109285L))) {
                        iArr[11] = iArr[11] + 128;
                    }
                }
            }
            i7++;
            Thread.sleep(150L);
            UsbService.w(l0(iArr), true);
        }
        UsbService.w(C2, true);
        n1 = false;
    }

    static void s(int i6) {
        int i7 = T0;
        if (i7 == 1 || i7 == 3) {
            return;
        }
        int[] iArr = {59, 6, 128, 64, 13, 0, 0, 0};
        String hexString = Integer.toHexString(i6);
        while (hexString.length() < 4) {
            hexString = d.a.a.a.a(3269241454964441381L) + hexString;
        }
        String strSubstring = hexString.substring(0, 2);
        String strSubstring2 = hexString.substring(2, 4);
        iArr[5] = Integer.parseInt(strSubstring, 16);
        iArr[6] = Integer.parseInt(strSubstring2, 16);
        UsbService.w(l0(iArr), false);
    }

    public static boolean s0() {
        try {
            return P1.equals(p1);
        } catch (Exception e6) {
            e6.printStackTrace();
            return false;
        }
    }

    static void s1() {
        k5 = true;
        if (i5) {
            if (U4) {
                new m().start();
            }
            D();
        } else {
            if (U4) {
                new m().start();
            }
            u();
        }
    }

    public static void t(String[] strArr) {
        int[] iArr = {255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255};
        String[] stringArray = MainActivity.v.getStringArray(R.array.listvalues_prog);
        for (int i6 = 0; i6 < strArr.length; i6++) {
            if (Objects.equals(strArr[i6], stringArray[0])) {
                iArr[i6] = 1;
            } else if (Objects.equals(strArr[i6], stringArray[1])) {
                iArr[i6] = 2;
            } else if (Objects.equals(strArr[i6], stringArray[2])) {
                iArr[i6] = 4;
            } else if (Objects.equals(strArr[i6], stringArray[3])) {
                iArr[i6] = 5;
            } else if (Objects.equals(strArr[i6], stringArray[4])) {
                iArr[i6] = 6;
            } else if (Objects.equals(strArr[i6], stringArray[5])) {
                iArr[i6] = 7;
            } else if (Objects.equals(strArr[i6], stringArray[6])) {
                iArr[i6] = 8;
            } else if (Objects.equals(strArr[i6], stringArray[7])) {
                iArr[i6] = 9;
            } else if (Objects.equals(strArr[i6], stringArray[8])) {
                iArr[i6] = 10;
            } else if (Objects.equals(strArr[i6], stringArray[9])) {
                iArr[i6] = 14;
            } else if (Objects.equals(strArr[i6], stringArray[10])) {
                iArr[i6] = 15;
            } else if (Objects.equals(strArr[i6], stringArray[11])) {
                iArr[i6] = 16;
            }
        }
        int[] iArr2 = {59, 15, 128, 66, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 0};
        for (int i7 = 0; i7 < 12; i7++) {
            if (iArr[i7] != 255) {
                iArr2[i7 + 4] = iArr[i7];
            }
        }
        UsbService.w(l0(iArr2), false);
    }

    public static boolean t0() {
        try {
            return P1.equals(p1);
        } catch (Exception e6) {
            e6.printStackTrace();
            return false;
        }
    }

    public static int[] t1() {
        return l0(new int[]{59, 5, 128, T5, 9, W5, 0});
    }

    static void u() {
        if (m5) {
            return;
        }
        try {
            Thread.sleep(2000L);
            UsbService.w(z0(), false);
            if (Looper.myLooper() == null) {
                Looper.prepare();
                M5.cancel();
                M5.start();
                Looper.loop();
            } else {
                M5.cancel();
                M5.start();
            }
        } catch (Error | Exception e6) {
            e6.printStackTrace();
        }
    }

    public static int u0(int[] iArr) {
        StringBuilder sb = new StringBuilder();
        if (iArr[6] == 214 && iArr[7] == 76 && iArr[8] == 32 && iArr[9] == 84 && iArr[10] == 69 && iArr[11] == 77 && iArr[12] == 80) {
            for (int i6 = 14; i6 <= 16; i6++) {
                if (iArr[i6] != 32) {
                    try {
                        sb.append((char) Integer.parseInt(Integer.toHexString(iArr[i6]), 16));
                    } catch (NumberFormatException e6) {
                        e6.printStackTrace();
                    }
                }
            }
        }
        String strReplaceAll = sb.toString().replaceAll(d.a.a.a.a(3269237469234790693L), d.a.a.a.a(3269237439170019621L));
        if (Objects.equals(strReplaceAll, d.a.a.a.a(3269237434875052325L))) {
            return -500;
        }
        j1(Integer.valueOf(strReplaceAll).intValue());
        return Integer.valueOf(strReplaceAll).intValue();
    }

    public static int[] u1() {
        return l0(new int[]{59, 5, 128, T5, 9, V5, 0});
    }

    static void v(int i6) {
        int i7;
        int i8;
        if (NotificationService.f4459b) {
            return;
        }
        String string = MainActivity.v.getString(R.string.Speed);
        if (!Objects.equals(S0, d.a.a.a.a(3269243074167111973L)) && !Objects.equals(S0, d.a.a.a.a(3269243078462079269L))) {
            string = (Objects.equals(S0, d.a.a.a.a(3269243056987242789L)) || Objects.equals(S0, d.a.a.a.a(3269243061282210085L)) || Objects.equals(S0, d.a.a.a.a(3269243048397308197L))) ? MainActivity.G.getString(R.string.Speed) : R0(string);
        }
        if (i6 < 100) {
            string = string + d.a.a.a.a(3269243018332537125L);
            if (i6 < 10) {
                string = string + d.a.a.a.a(3269243026922471717L);
            }
        }
        String str = string + d.a.a.a.a(3269243001152667941L) + String.valueOf(i6) + d.a.a.a.a(3269243009742602533L) + com.e39.ak.e39ibus.app.j2.a.r0;
        if (str.length() < 20) {
            int length = 20 - str.length();
            if (length % 2 == 0) {
                i7 = length / 2;
                i8 = i7;
            } else {
                int i9 = length / 2;
                i7 = i9 + 1;
                i8 = i9;
            }
            for (int i10 = 0; i10 < i7; i10++) {
                str = d.a.a.a.a(3269242983972798757L) + str;
            }
            for (int i11 = 0; i11 < i8; i11++) {
                str = str + d.a.a.a.a(3269242992562733349L);
            }
        }
        byte[] bytes = new byte[str.length()];
        try {
            bytes = str.getBytes(d.a.a.a.a(3269242966792929573L));
        } catch (UnsupportedEncodingException e6) {
            e6.printStackTrace();
        }
        int length2 = str.length();
        int[] iArr = new int[length2];
        for (int i12 = 0; i12 < bytes.length; i12++) {
            iArr[i12] = bytes[i12];
        }
        ArrayList arrayList = new ArrayList();
        for (int i13 : L4) {
            arrayList.add(Integer.valueOf(i13));
        }
        for (int i14 = 0; i14 < length2; i14++) {
            arrayList.add(Integer.valueOf(iArr[i14]));
        }
        arrayList.add(0);
        int[] iArr2 = new int[arrayList.size()];
        for (int i15 = 0; i15 < arrayList.size(); i15++) {
            iArr2[i15] = ((Integer) arrayList.get(i15)).intValue();
        }
        UsbService.w(l0(iArr2), false);
    }

    public static int v0(int[] iArr) {
        StringBuilder sb = new StringBuilder();
        for (int i6 = 3; i6 < iArr.length - 3; i6++) {
            try {
                if (iArr[i6] == 162 && iArr[i6 + 1] == 76) {
                    for (int i7 = i6 + 3; i7 <= i6 + 5; i7++) {
                        if (iArr[i7] != 32) {
                            try {
                                sb.append((char) Integer.parseInt(Integer.toHexString(iArr[i7]), 16));
                            } catch (NumberFormatException e6) {
                                e6.printStackTrace();
                            }
                        }
                    }
                }
            } catch (Exception unused) {
            }
        }
        String strReplaceAll = sb.toString().replaceAll(d.a.a.a.a(3269237507889496357L), d.a.a.a.a(3269237495004594469L));
        if (!Objects.equals(strReplaceAll, d.a.a.a.a(3269237473529757989L))) {
            j1(Integer.valueOf(strReplaceAll).intValue());
            return Integer.valueOf(strReplaceAll).intValue();
        }
        return -500;
    }

    public static int[] v1() {
        return l0(new int[]{59, 5, 128, T5, 15, W5, 0});
    }

    public static void w() {
        int i6;
        r1 = true;
        if (l5) {
            UsbService.w(N0, true);
            try {
                Thread.sleep(100L);
            } catch (InterruptedException e6) {
                e6.printStackTrace();
            }
            UsbService.w(n0, false);
            try {
                if (m5) {
                    return;
                }
                N5.start();
                return;
            } catch (Error | Exception unused) {
                return;
            }
        }
        a1 = true;
        if (!Objects.equals(l2, d.a.a.a.a(3269239616718438693L)) && m2 != 0 && (i6 = T0) != 1 && i6 != 3) {
            UsbService.w(j(d.a.a.a.a(3269239629603340581L), 0, true), true);
            l1(z1(0, true), true);
        }
        if (d0()) {
            if (!com.e39.ak.e39ibus.app.j2.a.J0) {
                com.e39.ak.e39ibus.app.j2.a.W2();
            }
            if (!com.e39.ak.e39ibus.app.j2.a.L0) {
                com.e39.ak.e39ibus.app.j2.a.V2();
            }
        }
        if (U4 && !V4) {
            T4 = true;
            new o().start();
        }
        if (o0()) {
            new Timer().schedule(new b(), com.e39.ak.e39ibus.app.f1.a.s * 1000);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v2 */
    /* JADX WARN: Type inference failed for: r0v3, types: [int] */
    /* JADX WARN: Type inference failed for: r0v4 */
    /* JADX WARN: Type inference failed for: r0v5 */
    /* JADX WARN: Type inference failed for: r0v6 */
    /* JADX WARN: Type inference failed for: r0v7 */
    public static int w0(int i6) {
        ?? M6 = M0(0, i6);
        if (M0(1, i6)) {
            M6 = 2;
        }
        ?? r6 = M6;
        if (M0(2, i6)) {
            r6 = 3;
        }
        Log.i(d.a.a.a.a(3269239535114060069L), d.a.a.a.a(3269240583086080293L) + String.valueOf((int) r6) + d.a.a.a.a(3269240574496145701L) + String.valueOf(L0) + d.a.a.a.a(3269240510071636261L) + String.valueOf(R4));
        return r6;
    }

    public static int[] w1() {
        return l0(new int[]{59, 5, 128, T5, 15, V5, 0});
    }

    public static synchronized void x(int i6) {
        new Thread(new g(i6)).start();
    }

    public static float x0(int[] iArr) {
        float f6 = q0.equals(d.a.a.a.a(3269240342567911717L)) ? 10.0f + (iArr[8] / 6.0f) : 10.0f;
        return com.e39.ak.e39ibus.app.j2.a.w0.equals(d.a.a.a.a(3269240325388042533L)) ? (f6 * 1.8f) + 32.0f : f6;
    }

    public static int[] x1() {
        return l0(new int[]{59, 5, 128, T5, 16, W5, 0});
    }

    /* JADX WARN: Code duplicated, block: B:200:0x0344  */
    /* JADX WARN: Code duplicated, block: B:202:0x034a  */
    /* JADX WARN: Code duplicated, block: B:205:0x0355  */
    static void y(boolean[] zArr) {
        int i6;
        if (Objects.equals(q0, d.a.a.a.a(3269242481461625125L))) {
            int[] iArr = w2;
            int[] iArr2 = {63, 18, 208, 12, 0, 0, 255, 255, 0, 0, 0, 0, 0, iArr[0], iArr[1], 0, 0, 0, 0, 0};
            if (zArr[0]) {
                iArr2[8] = iArr2[8] + 32;
            }
            if (zArr[1]) {
                iArr2[8] = iArr2[8] + 64;
            }
            if (zArr[2]) {
                iArr2[10] = iArr2[10] + 32;
            }
            if (zArr[3]) {
                iArr2[10] = iArr2[10] + 128;
            }
            if (zArr[4]) {
                iArr2[9] = iArr2[9] + 8;
            }
            if (zArr[5]) {
                iArr2[8] = iArr2[8] + 2;
            }
            if (zArr[6]) {
                iArr2[8] = iArr2[8] + 4;
                iArr2[9] = iArr2[9] + 64;
            }
            if (zArr[7]) {
                iArr2[9] = iArr2[9] + 1;
                iArr2[9] = iArr2[9] + 128;
                iArr2[10] = iArr2[10] + 8;
            }
            if (zArr[8]) {
                iArr2[9] = iArr2[9] + 16;
            }
            if (zArr[9]) {
                iArr2[9] = iArr2[9] + 32;
            }
            if (zArr[10]) {
                iArr2[9] = iArr2[9] + 4;
            }
            if (zArr[11]) {
                iArr2[9] = iArr2[9] + 2;
            }
            if (zArr[12] || zArr[13]) {
                iArr2[10] = iArr2[10] + 1;
            }
            if (zArr[14] || zArr[15]) {
                iArr2[10] = iArr2[10] + 16;
            }
            if (zArr[16]) {
                iArr2[8] = iArr2[8] + 8;
            }
            if (zArr[17]) {
                iArr2[8] = iArr2[8] + 16;
            }
            if (zArr[18]) {
                iArr2[8] = iArr2[8] + 1;
            }
            boolean z6 = zArr[19];
            boolean z7 = zArr[20];
            if (zArr.length > 20) {
                if (zArr[21]) {
                    iArr2[10] = iArr2[10] + 2;
                }
                if (zArr[22]) {
                    iArr2[12] = iArr2[12] + 2;
                }
            }
            UsbService.w(l0(iArr2), true);
            return;
        }
        if (Objects.equals(q0, d.a.a.a.a(3269242464281755941L))) {
            int[] iArr3 = {63, 12, 0, 12, 0, 0, 255, 255, 0, 0, 0, 0, 0, 0};
            if (zArr[0]) {
                iArr3[8] = iArr3[8] + 32;
            }
            if (zArr[1]) {
                iArr3[8] = iArr3[8] + 64;
            }
            if (zArr[2]) {
                iArr3[10] = iArr3[10] + 32;
            }
            if (zArr[3]) {
                iArr3[10] = iArr3[10] + 128;
            }
            if (zArr[4] || zArr[6]) {
                iArr3[8] = iArr3[8] + 16;
            }
            if (zArr[5] || zArr[7]) {
                iArr3[8] = iArr3[8] + 32;
            }
            if (zArr[8]) {
                iArr3[9] = iArr3[9] + 16;
            }
            if (zArr[9]) {
                iArr3[9] = iArr3[9] + 32;
            }
            if (zArr[10]) {
                iArr3[9] = iArr3[9] + 4;
            }
            if (zArr[11]) {
                iArr3[9] = iArr3[9] + 2;
            }
            if (zArr[12] || zArr[13]) {
                iArr3[10] = iArr3[10] + 1;
            }
            if (zArr[14] || zArr[15]) {
                iArr3[6] = iArr3[6] + 64;
            }
            if (zArr[16]) {
                iArr3[8] = iArr3[8] + 8;
            }
            if (zArr[17]) {
                iArr3[8] = iArr3[8] + 16;
            }
            if (zArr[18]) {
                iArr3[8] = iArr3[8] + 1;
            }
            boolean z8 = zArr[19];
            boolean z9 = zArr[20];
            if (zArr.length > 20) {
                if (zArr[21]) {
                    iArr3[10] = iArr3[10] + 2;
                }
                if (zArr[22]) {
                    iArr3[12] = iArr3[12] + 2;
                }
            }
            UsbService.w(l0(iArr3), true);
            return;
        }
        if (!O0) {
            int[] iArr4 = w2;
            int[] iArr5 = {63, 15, 208, 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, iArr4[0], iArr4[1], 0, 0};
            if (zArr[0]) {
                iArr5[11] = iArr5[11] + 64;
            }
            if (zArr[1]) {
                iArr5[10] = iArr5[10] + 64;
            }
            if (zArr[2]) {
                iArr5[10] = iArr5[10] + 128;
            }
            if (zArr[3]) {
                iArr5[11] = iArr5[11] + 2;
            }
            if (zArr[4]) {
                iArr5[9] = iArr5[9] + 1;
            }
            if (zArr[5]) {
                iArr5[10] = iArr5[10] + 32;
            }
            if (zArr[6]) {
                iArr5[10] = iArr5[10] + 8;
                if (MainActivity.y.getBoolean(d.a.a.a.a(3269242442806919461L), true)) {
                    iArr5[9] = iArr5[9] + 2;
                }
            }
            if (zArr[7]) {
                iArr5[11] = iArr5[11] + 16;
                if (MainActivity.y.getBoolean(d.a.a.a.a(3269242374087442725L), true)) {
                    iArr5[11] = iArr5[11] + 8;
                }
            }
            if (zArr[8]) {
                iArr5[8] = iArr5[8] + 64;
            }
            if (zArr[9]) {
                iArr5[8] = iArr5[8] + 32;
            }
            if (zArr[10]) {
                iArr5[9] = iArr5[9] + 16;
            }
            if (zArr[11]) {
                iArr5[9] = iArr5[9] + 32;
            }
            if (zArr[12]) {
                iArr5[9] = iArr5[9] + 4;
            }
            if (zArr[13]) {
                iArr5[9] = iArr5[9] + 64;
            }
            if (zArr[14]) {
                iArr5[11] = iArr5[11] + 4;
            }
            if (zArr[15]) {
                iArr5[9] = iArr5[9] + 128;
            }
            if (zArr[16]) {
                iArr5[8] = iArr5[8] + 8;
            }
            if (zArr[17]) {
                iArr5[8] = iArr5[8] + 16;
            }
            if (zArr[18]) {
                iArr5[10] = iArr5[10] + 16;
            }
            if (zArr[19]) {
                iArr5[9] = iArr5[9] + 8;
            }
            if (zArr[20]) {
                iArr5[11] = iArr5[11] + 128;
            }
            if (zArr.length > 20) {
                if (zArr[21]) {
                    iArr5[8] = iArr5[8] + 4;
                    iArr5[10] = iArr5[10] + 4;
                }
                if (zArr[22]) {
                    iArr5[12] = iArr5[12] + 2;
                }
            }
            UsbService.w(l0(iArr5), true);
            return;
        }
        int[] iArr6 = {63, 15, 208, 12, 0, 0, 0, 0, 0, 0, 0, w2[0], 0, 0, 0, 0, 0};
        if (zArr[0]) {
            iArr6[7] = iArr6[7] + 2;
        }
        if (zArr[1]) {
            iArr6[6] = iArr6[6] + 32;
        }
        if (zArr[2]) {
            iArr6[6] = iArr6[6] + 64;
        }
        if (zArr[3]) {
            iArr6[7] = iArr6[7] + 4;
        }
        if (zArr[4]) {
            iArr6[6] = iArr6[6] + 2;
        }
        if (zArr[5]) {
            iArr6[7] = iArr6[7] + 64;
        }
        if (zArr[6]) {
            iArr6[7] = iArr6[7] + 32;
            iArr6[6] = iArr6[6] + 8;
        }
        if (zArr[7]) {
            iArr6[6] = iArr6[6] + 4;
            iArr6[7] = iArr6[7] + 16;
        }
        if (zArr[8]) {
            iArr6[8] = iArr6[8] + 1;
        }
        if (zArr[9]) {
            iArr6[8] = iArr6[8] + 2;
        }
        if (zArr[10]) {
            iArr6[6] = iArr6[6] + 1;
        }
        if (zArr[11]) {
            iArr6[7] = iArr6[7] + 128;
        }
        if (zArr[12]) {
            iArr6[8] = iArr6[8] + 4;
        }
        if (zArr[13]) {
            iArr6[8] = iArr6[8] + 8;
        }
        if (zArr[14]) {
            iArr6[8] = iArr6[8] + 16;
        }
        if (zArr[15]) {
            iArr6[8] = iArr6[8] + 32;
        }
        if (zArr[16]) {
            iArr6[6] = iArr6[6] + 128;
        }
        if (zArr[17]) {
            iArr6[7] = iArr6[7] + 1;
        }
        if (zArr[18]) {
            iArr6[8] = iArr6[8] + 64;
        }
        if (!zArr[19]) {
            i6 = 20;
            if (zArr[20]) {
            }
            if (zArr.length > i6) {
                if (zArr[21]) {
                    iArr6[6] = iArr6[6] + 16;
                }
                if (zArr[22]) {
                    iArr6[9] = iArr6[9] + 1;
                }
            }
            UsbService.w(l0(iArr6), true);
        }
        i6 = 20;
        iArr6[8] = iArr6[8] + 128;
        if (zArr.length > i6) {
            if (zArr[21]) {
                iArr6[6] = iArr6[6] + 16;
            }
            if (zArr[22]) {
                iArr6[9] = iArr6[9] + 1;
            }
        }
        UsbService.w(l0(iArr6), true);
    }

    public static int y0(int[] iArr) {
        try {
            StringBuilder sb = new StringBuilder();
            if (iArr[9] == 77 && iArr[10] == 79 && iArr[11] == 84 && iArr[12] == 79 && iArr[13] == 82 && iArr[14] == 162 && iArr[15] == 76) {
                for (int i6 = 18; i6 <= 20; i6++) {
                    if (iArr[i6] != 32) {
                        try {
                            sb.append((char) Integer.parseInt(Integer.toHexString(iArr[i6]), 16));
                        } catch (NumberFormatException e6) {
                            e6.printStackTrace();
                        }
                    }
                }
            }
            String strReplaceAll = sb.toString().replaceAll(d.a.a.a.a(3269231065438552357L), d.a.a.a.a(3269231052553650469L));
            if (!Objects.equals(strReplaceAll, d.a.a.a.a(3269231031078813989L))) {
                j1(Integer.valueOf(strReplaceAll).intValue());
                return Integer.valueOf(strReplaceAll).intValue();
            }
        } catch (Exception unused) {
        }
        return -500;
    }

    public static int[] y1() {
        return l0(new int[]{59, 5, 128, T5, 16, V5, 0});
    }

    static int[] z() {
        return l0(new int[]{59, 5, 128, 65, 12, 8, 0});
    }

    public static int[] z0() {
        int[] iArr;
        switch (L5) {
            case 0:
                iArr = new int[]{63, 6, 0, 12, 0, 80, 1, 0};
                break;
            case 1:
                iArr = new int[]{63, 6, 0, 12, 0, 40, 1, 0};
                break;
            case 2:
                iArr = new int[]{63, 6, 0, 12, 0, 62, 1, 0};
                break;
            case 3:
                iArr = new int[]{63, 6, 0, 12, 0, 80, 1, 0};
                break;
            case 4:
                iArr = new int[]{63, 6, 0, 12, 0, 75, 1, 0};
                break;
            case 5:
                iArr = new int[]{63, 6, 0, 12, 0, 70, 1, 0};
                break;
            case 6:
                iArr = new int[]{63, 5, 0, 12, 97, 1, 0};
                break;
            case 7:
                iArr = new int[]{63, 5, 0, 12, 81, 1, 0};
                break;
            case 8:
                iArr = new int[]{63, 5, 0, 12, 95, 1, 0};
                break;
            default:
                iArr = new int[]{63, 6, 0, 12, 0, 80, 1, 0};
                break;
        }
        return l0(iArr);
    }

    public static int z1(int i6, boolean z6) {
        return z6 ? m2 * 1000 : i6;
    }
}
