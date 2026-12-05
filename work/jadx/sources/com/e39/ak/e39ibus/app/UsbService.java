package com.e39.ak.e39ibus.app;

import android.annotation.SuppressLint;
import android.annotation.TargetApi;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.graphics.BitmapFactory;
import android.hardware.usb.UsbDevice;
import android.hardware.usb.UsbDeviceConnection;
import android.hardware.usb.UsbManager;
import android.os.Binder;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.Looper;
import android.os.Message;
import android.preference.PreferenceManager;
import android.util.Log;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Objects;
import java.util.Timer;
import java.util.TimerTask;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes.dex */
public class UsbService extends Service {
    static boolean C;
    static Handler H;
    static long J;
    static AtomicBoolean O;
    private static Handler S;
    public static boolean u;
    public static long v;
    public static com.e39.ak.e39ibus.app.d3.b.i x;
    u0 A0;
    ArrayList<UsbDevice> C0;
    public Handler W;
    d1 X;
    p1 Y;
    d2 a0;
    h1 b0;
    s2 c0;
    c3 d0;
    q1 e0;
    SharedPreferences f0;
    x1 g0;
    e1 j0;
    private Context q0;
    private com.e39.ak.e39ibus.app.f3.b r0;
    private com.e39.ak.e39ibus.app.g3.a s0;
    private UsbManager t0;
    private UsbDevice u0;
    private UsbDeviceConnection v0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f4747b = d.a.a.a.a(3269158106829095205L);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f4748c = d.a.a.a.a(3269157870605893925L);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final String f4749d = d.a.a.a.a(3269157604317921573L);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final String f4750e = d.a.a.a.a(3269156298647863589L);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final String f4751f = d.a.a.a.a(3269156092489433381L);

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final String f4752g = d.a.a.a.a(3269156968662761765L);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final String f4753h = d.a.a.a.a(3269156792569102629L);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final String f4754i = d.a.a.a.a(3269156612180476197L);
    public static final String j = d.a.a.a.a(3269164098308473125L);
    public static final String k = d.a.a.a.a(3269163930804748581L);
    public static final String l = d.a.a.a.a(3269163733236252965L);
    public static final String m = d.a.a.a.a(3269164605114614053L);
    public static final String n = d.a.a.a.a(3269164325941739813L);
    public static final String o = d.a.a.a.a(3269163007386779941L);
    public static final String p = d.a.a.a.a(3269162672379330853L);
    public static final String q = d.a.a.a.a(3269163471243247909L);
    private static final String s = d.a.a.a.a(3269163312329457957L);
    protected static final char[] r = d.a.a.a.a(3269163131940831525L).toCharArray();
    public static boolean t = false;
    public static boolean w = false;
    static ArrayList<String> y = new ArrayList<>();
    static long z = 10;
    static int A = 1;
    static String B = d.a.a.a.a(3269161976594628901L);
    static byte D = 0;
    static byte E = 0;
    static int F = 0;
    static int G = 0;
    static byte[] I = new byte[0];
    static long K = 0;
    static int L = 0;
    static long M = System.currentTimeMillis();
    static int N = 100;
    static byte[] P = new byte[0];
    static boolean Q = false;
    private static int R = 9600;
    public static boolean T = false;
    long U = 0;
    k V = new k(d.a.a.a.a(3269153567048663333L), -2);
    h Z = new h();
    int h0 = 10;
    boolean i0 = false;
    Thread k0 = new Thread();
    boolean l0 = false;
    long m0 = 0;
    Timer n0 = new Timer();
    TimerTask o0 = new a();
    private IBinder p0 = new i();
    private final BroadcastReceiver w0 = new b();
    private com.e39.ak.e39ibus.app.d3.b.j.g x0 = new c();
    private com.e39.ak.e39ibus.app.d3.b.j.b y0 = new d();
    private int z0 = 1;
    boolean B0 = false;

    class a extends TimerTask {
        a() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            String strA;
            if (UsbService.this.l0) {
                strA = d.a.a.a.a(3269137937662673189L);
                UsbService.this.l0 = false;
            } else {
                strA = d.a.a.a.a(3269140042196648229L);
                UsbService.this.l0 = true;
            }
            Intent intent = new Intent(d.a.a.a.a(3269150586341359909L));
            intent.putExtra(d.a.a.a.a(3269151496874426661L), strA);
            UsbService.this.sendBroadcast(intent);
            Intent intent2 = new Intent(d.a.a.a.a(3269151458219720997L));
            UsbService.this.m0++;
            intent2.putExtra(d.a.a.a.a(3269151312190832933L), d.a.a.a.a(3269151303600898341L) + UsbService.this.m0);
            intent2.putExtra(d.a.a.a.a(3269151230586454309L), d.a.a.a.a(3269151196226715941L) + UsbService.this.m0);
            UsbService.this.sendBroadcast(intent2);
        }
    }

    class b extends BroadcastReceiver {

        class a implements Runnable {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ Intent f4757b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            final /* synthetic */ Context f4758c;

            a(Intent intent, Context context) {
                this.f4757b = intent;
                this.f4758c = context;
            }

            /* JADX WARN: Code duplicated, block: B:97:0x0342 A[EDGE_INSN: B:97:0x0342->B:98:0x0343 BREAK  A[LOOP:1: B:88:0x0300->B:153:0x0300]] */
            @Override // java.lang.Runnable
            public void run() {
                boolean z;
                Bundle extras;
                try {
                    a aVar = null;
                    if (Objects.equals(this.f4757b.getAction(), d.a.a.a.a(3269151140392141093L))) {
                        if (!this.f4757b.getExtras().getBoolean(d.a.a.a.a(3269150994363253029L))) {
                            b.o.a.a.b(this.f4758c).d(new Intent(d.a.a.a.a(3269149847606984997L)));
                            return;
                        }
                        try {
                            UsbService usbService = UsbService.this;
                            usbService.v0 = usbService.t0.openDevice(UsbService.this.u0);
                            new g(UsbService.this, aVar).start();
                            return;
                        } catch (Error | Exception e2) {
                            e2.printStackTrace();
                            return;
                        }
                    }
                    if (Objects.equals(this.f4757b.getAction(), d.a.a.a.a(3269149568434110757L))) {
                        try {
                            if (this.f4757b.hasExtra(d.a.a.a.a(3269149353685745957L))) {
                                if (UsbService.u && !UsbService.this.i0) {
                                    UsbService.x.h();
                                    UsbService.u = false;
                                    UsbService.S.removeCallbacksAndMessages(null);
                                    UsbService.C = true;
                                    UsbService.this.n();
                                }
                            } else if (this.f4757b.hasExtra(d.a.a.a.a(3269150397362798885L))) {
                                if (UsbService.u && UsbService.this.U + 5000 < System.currentTimeMillis()) {
                                    UsbService.x.h();
                                    UsbService.u = false;
                                    UsbService.S.removeCallbacksAndMessages(null);
                                    UsbService.C = true;
                                    UsbService.this.U = System.currentTimeMillis();
                                    UsbService usbService2 = UsbService.this;
                                    usbService2.u0 = usbService2.t0.getDeviceList().get(UsbService.this.u0.getDeviceName());
                                    UsbService usbService3 = UsbService.this;
                                    usbService3.v0 = usbService3.t0.openDevice(UsbService.this.u0);
                                    new g(UsbService.this, aVar).start();
                                }
                            } else if (UsbService.x.m()) {
                                UsbService.u = true;
                            } else {
                                UsbService usbService4 = UsbService.this;
                                if (!usbService4.i0) {
                                    usbService4.n();
                                }
                            }
                            return;
                        } catch (Exception e3) {
                            e3.printStackTrace();
                            UsbService usbService5 = UsbService.this;
                            if (usbService5.i0) {
                                return;
                            }
                            usbService5.n();
                            return;
                        }
                    }
                    if (Objects.equals(this.f4757b.getAction(), d.a.a.a.a(3269150337233256741L))) {
                        try {
                            if (com.e39.ak.e39ibus.app.j2.a.J0) {
                                com.e39.ak.e39ibus.app.j2.a.Z2();
                            }
                            if (com.e39.ak.e39ibus.app.j2.a.L0) {
                                com.e39.ak.e39ibus.app.j2.a.a3();
                            }
                            if (UsbService.u) {
                                UsbService.x.h();
                            }
                            UsbService usbService6 = UsbService.this;
                            usbService6.v(usbService6.getResources().getString(R.string.USB_unplugged));
                            if (Build.VERSION.SDK_INT >= 26) {
                                UsbService usbService7 = UsbService.this;
                                ((NotificationManager) UsbService.this.getSystemService(d.a.a.a.a(3269150143959728421L))).notify(1, usbService7.o(usbService7.getString(R.string.Not_connected)));
                            } else {
                                UsbService.this.X.b();
                            }
                        } catch (Exception e4) {
                            e4.printStackTrace();
                        }
                        b.o.a.a.b(this.f4758c).d(new Intent(d.a.a.a.a(3269150105305022757L)));
                        UsbService.u = false;
                        return;
                    }
                    if (Objects.equals(this.f4757b.getAction(), d.a.a.a.a(3269148769570193701L))) {
                        if (!UsbService.u) {
                            UsbService usbService8 = UsbService.this;
                            if (!usbService8.i0) {
                                usbService8.n();
                            }
                        }
                        String action = this.f4757b.getAction();
                        if (this.f4757b.getExtras() != null && (extras = this.f4757b.getExtras()) != null) {
                            for (String str : extras.keySet()) {
                                Object obj = extras.get(str);
                                action = action + d.a.a.a.a(3269148563411763493L) + str;
                                if (obj != null && obj.toString() != null) {
                                    action = action + d.a.a.a.a(3269148481807384869L) + obj.toString() + d.a.a.a.a(3269148486102352165L) + obj.getClass().getName() + d.a.a.a.a(3269148473217450277L);
                                }
                            }
                        }
                        Log.i(d.a.a.a.a(3269148447447646501L), action);
                        return;
                    }
                    if (!Objects.equals(this.f4757b.getAction(), d.a.a.a.a(3269148391613071653L))) {
                        if (Objects.equals(this.f4757b.getAction(), d.a.a.a.a(3269149010088362277L))) {
                            if (UsbService.u) {
                                UsbService.x.c(true);
                                return;
                            }
                            return;
                        } else if (Objects.equals(this.f4757b.getAction(), d.a.a.a.a(3269148825404768549L))) {
                            if (UsbService.u) {
                                UsbService.x.c(false);
                                return;
                            }
                            return;
                        } else {
                            if (this.f4757b.equals(d.a.a.a.a(3269147562684383525L))) {
                                Log.i(d.a.a.a.a(3269147425245430053L), d.a.a.a.a(3269147360820920613L));
                                Intent intent = new Intent(this.f4758c, (Class<?>) MainActivity.class);
                                intent.setFlags(268435456);
                                this.f4758c.startActivity(intent);
                                return;
                            }
                            return;
                        }
                    }
                    try {
                        if (UsbService.this.u0 == null) {
                            z = false;
                            break;
                        }
                        HashMap<String, UsbDevice> deviceList = UsbService.this.t0.getDeviceList();
                        if (deviceList.isEmpty()) {
                            z = false;
                            break;
                        }
                        Iterator<Map.Entry<String, UsbDevice>> it = deviceList.entrySet().iterator();
                        while (true) {
                            if (!it.hasNext()) {
                                z = false;
                                break;
                            }
                            Map.Entry<String, UsbDevice> next = it.next();
                            if (UsbService.this.u0.getVendorId() == next.getValue().getVendorId() && UsbService.this.u0.getDeviceId() == next.getValue().getDeviceId()) {
                                z = true;
                                break;
                            }
                        }
                    } catch (Exception e5) {
                        e5.printStackTrace();
                    }
                    if (z) {
                        return;
                    }
                    try {
                        if (com.e39.ak.e39ibus.app.j2.a.J0) {
                            com.e39.ak.e39ibus.app.j2.a.Z2();
                        }
                        if (com.e39.ak.e39ibus.app.j2.a.L0) {
                            com.e39.ak.e39ibus.app.j2.a.a3();
                        }
                        if (UsbService.u) {
                            UsbService.x.h();
                        }
                        UsbService usbService9 = UsbService.this;
                        usbService9.v(usbService9.getResources().getString(R.string.USB_unplugged));
                        if (Build.VERSION.SDK_INT >= 26) {
                            UsbService usbService10 = UsbService.this;
                            ((NotificationManager) UsbService.this.getSystemService(d.a.a.a.a(3269149284966269221L))).notify(1, usbService10.o(usbService10.getString(R.string.USB_unplugged)));
                        } else {
                            UsbService.this.X.b();
                        }
                        b.o.a.a.b(this.f4758c).d(new Intent(d.a.a.a.a(3269149246311563557L)));
                    } catch (Exception e6) {
                        e6.printStackTrace();
                    }
                    UsbService.u = false;
                } catch (Error | Exception unused) {
                }
            }
        }

        b() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            try {
                new Thread(new a(intent, context)).start();
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    class c implements com.e39.ak.e39ibus.app.d3.b.j.g {
        c() {
        }

        @Override // com.e39.ak.e39ibus.app.d3.b.j.g
        public void a(byte[] bArr) {
            if (bArr.length > 0) {
                try {
                    if (!com.e39.ak.e39ibus.app.t1.b.f6076d) {
                        Message message = new Message();
                        message.obj = bArr;
                        Handler handler = UsbService.H;
                        if (handler != null) {
                            handler.sendMessage(message);
                        }
                    } else if (bArr[0] != -86 || bArr.length <= 3) {
                        Log.w(d.a.a.a.a(3269147180432294181L), d.a.a.a.a(3269148232699281701L) + UsbService.k(bArr));
                    } else if (bArr[1] == 3) {
                        com.e39.ak.e39ibus.app.t1.b.f6077e = bArr[3];
                        Log.i(d.a.a.a.a(3269147335051116837L), d.a.a.a.a(3269147287806476581L) + String.valueOf((int) com.e39.ak.e39ibus.app.t1.b.f6077e) + d.a.a.a.a(3269147210497065253L) + UsbService.k(bArr));
                    }
                    UsbService usbService = UsbService.this;
                    if (Integer.parseInt(usbService.f0.getString(usbService.getString(R.string.key_flowcontrol), d.a.a.a.a(3269148146799935781L))) == 0) {
                        UsbService.K = System.currentTimeMillis();
                        UsbService.O.set(false);
                    }
                } catch (Exception e2) {
                    Log.e(d.a.a.a.a(3269148121030132005L), d.a.a.a.a(3269148090965360933L) + e2.getMessage());
                }
            }
        }
    }

    class d implements com.e39.ak.e39ibus.app.d3.b.j.b {
        d() {
        }

        @Override // com.e39.ak.e39ibus.app.d3.b.j.b
        public void a(boolean z) {
            UsbService.O.set(z);
        }
    }

    class e implements Runnable {
        e() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                UsbService usbService = UsbService.this;
                if (!usbService.f0.getBoolean(usbService.getString(R.string.Key_AppLog), true)) {
                    Log.d(d.a.a.a.a(3269147893396865317L), d.a.a.a.a(3269147863332094245L));
                    return;
                }
                UsbService usbService2 = UsbService.this;
                if (usbService2.A0 == null) {
                    usbService2.A0 = new u0(usbService2.getApplicationContext());
                }
                u0 u0Var = UsbService.this.A0;
                if (u0Var.f6125b == null) {
                    u0Var.c();
                }
                if (UsbService.this.A0.f6126c) {
                    return;
                }
                Log.e(d.a.a.a.a(3269148022245884197L), d.a.a.a.a(3269147992181113125L));
                UsbService.this.A0.c();
            } catch (Error | Exception e2) {
                Log.e(d.a.a.a.a(3269147816087453989L), e2.getMessage());
            }
        }
    }

    class f implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String f4763b;

        f(String str) {
            this.f4763b = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (this.f4763b != null) {
                Looper.prepare();
                UsbService.this.j0.c(this.f4763b);
                Looper.loop();
            }
        }
    }

    private class g extends Thread {
        private g() {
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            try {
                if (UsbService.this.m()) {
                    if (UsbService.this.u0.getVendorId() == 6790) {
                        com.e39.ak.e39ibus.app.t1.d.f0 = true;
                        Log.i(d.a.a.a.a(3269147768842813733L), d.a.a.a.a(3269147704418304293L) + UsbService.this.u0.toString());
                        long jCurrentTimeMillis = 0;
                        int i2 = 0;
                        while (com.e39.ak.e39ibus.app.t1.d.f0) {
                            if (500 + jCurrentTimeMillis < System.currentTimeMillis()) {
                                com.e39.ak.e39ibus.app.t1.c.f6088g = false;
                                Log.i(d.a.a.a.a(3269155362344993061L), d.a.a.a.a(3269155297920483621L));
                                UsbService.s(true);
                                UsbService.s(false);
                                jCurrentTimeMillis = System.currentTimeMillis();
                                i2++;
                            }
                            if (i2 == 3 || !com.e39.ak.e39ibus.app.t1.d.f0) {
                                break;
                                break;
                            }
                        }
                        if (com.e39.ak.e39ibus.app.t1.d.f0) {
                            UsbService usbService = UsbService.this;
                            if (usbService.B0 && usbService.C0.size() > 1 && UsbService.this.u0 != UsbService.this.C0.get(1)) {
                                UsbService.x.h();
                                UsbService.u = false;
                                UsbService usbService2 = UsbService.this;
                                usbService2.u0 = usbService2.C0.get(1);
                                if (UsbService.this.t0.hasPermission(UsbService.this.u0)) {
                                    try {
                                        UsbService usbService3 = UsbService.this;
                                        usbService3.v0 = usbService3.t0.openDevice(UsbService.this.u0);
                                        UsbService.this.new g().start();
                                        return;
                                    } catch (Error | Exception e2) {
                                        e2.printStackTrace();
                                    }
                                } else {
                                    UsbService.this.q();
                                }
                            }
                        } else {
                            com.e39.ak.e39ibus.app.t1.c.f6088g = true;
                            com.e39.ak.e39ibus.app.t1.c.K(true);
                        }
                        UsbService.this.f0.edit().putBoolean(d.a.a.a.a(3269155267855712549L), UsbService.w).apply();
                    } else if (UsbService.this.u0.getVendorId() == 4292) {
                        UsbService.w = false;
                        UsbService.this.f0.edit().putBoolean(d.a.a.a.a(3269155246380876069L), UsbService.w).apply();
                    }
                    try {
                        if (UsbService.w) {
                            b.o.a.a.b(UsbService.this.q0).d(new Intent(d.a.a.a.a(3269155242085908773L)));
                        } else {
                            b.o.a.a.b(UsbService.this.q0).d(new Intent(d.a.a.a.a(3269154975797936421L)));
                        }
                    } catch (Exception e3) {
                        e3.printStackTrace();
                    }
                    if (Build.VERSION.SDK_INT < 26) {
                        try {
                            UsbService usbService4 = UsbService.this;
                            if (usbService4.X != null) {
                                usbService4.X = new d1(UsbService.this.getApplicationContext());
                                UsbService.this.X.a();
                            }
                        } catch (Exception e4) {
                            e4.printStackTrace();
                        }
                    } else {
                        try {
                            UsbService usbService5 = UsbService.this;
                            Notification notificationO = usbService5.o(usbService5.getString(R.string.ConnectNotification));
                            NotificationManager notificationManager = (NotificationManager) UsbService.this.getSystemService(d.a.a.a.a(3269155856266232101L));
                            if (notificationManager != null && notificationO != null) {
                                notificationManager.notify(1, notificationO);
                            }
                        } catch (Exception e5) {
                            e5.printStackTrace();
                        }
                    }
                    UsbService usbService6 = UsbService.this;
                    usbService6.v(usbService6.getString(R.string.USB_ready));
                }
            } catch (Error e6) {
                e6.printStackTrace();
            }
        }

        /* synthetic */ g(UsbService usbService, a aVar) {
            this();
        }
    }

    public class h extends Thread {

        class a extends Handler {
            a() {
            }

            @Override // android.os.Handler
            public void handleMessage(Message message) {
                if (UsbService.J + 50 < System.currentTimeMillis()) {
                    UsbService.E = (byte) 0;
                    if (UsbService.y.size() > 0) {
                        Log.e(d.a.a.a.a(3269155783251788069L), d.a.a.a.a(3269155753187016997L) + UsbService.y.toString());
                        UsbService.this.f0.edit().putInt(d.a.a.a.a(3269155684467540261L), UsbService.this.f0.getInt(d.a.a.a.a(3269155615748063525L), 0) + 1).apply();
                        if (com.e39.ak.e39ibus.app.m1.a.e0.booleanValue() && com.e39.ak.e39ibus.app.m1.a.f0.booleanValue()) {
                            Intent intent = new Intent(com.e39.ak.e39ibus.app.m1.a.d0);
                            intent.putExtra(d.a.a.a.a(3269155547028586789L), d.a.a.a.a(3269155495488979237L) + UsbService.y.toString());
                            b.o.a.a.b(UsbService.this.q0).d(intent);
                        }
                        UsbService.y.clear();
                    }
                    UsbService.G = 0;
                }
                UsbService.J = System.currentTimeMillis();
                Object obj = message.obj;
                if (((byte[]) obj).length > 3 && o1.Q((byte[]) obj)) {
                    Object obj2 = message.obj;
                    if (((byte[]) obj2).length == ((byte[]) obj2)[1] + 2) {
                        if (UsbService.y.size() > 0) {
                            Log.e(d.a.a.a.a(3269155418179567909L), d.a.a.a.a(3269154271423299877L) + UsbService.y.toString());
                            UsbService.this.f0.edit().putInt(d.a.a.a.a(3269154206998790437L), UsbService.this.f0.getInt(d.a.a.a.a(3269154138279313701L), 0) + 1).apply();
                            UsbService.y.clear();
                            UsbService.E = (byte) 0;
                            Intent intent2 = new Intent(com.e39.ak.e39ibus.app.m1.a.d0);
                            intent2.putExtra(d.a.a.a.a(3269154069559836965L), d.a.a.a.a(3269154018020229413L) + UsbService.y.toString());
                            b.o.a.a.b(UsbService.this.q0).d(intent2);
                        }
                        UsbService.y.add(UsbService.k((byte[]) message.obj));
                        UsbService.this.r();
                        return;
                    }
                }
                byte[] bArr = new byte[1];
                UsbService.I = (byte[]) message.obj;
                int i2 = 0;
                while (true) {
                    byte[] bArr2 = UsbService.I;
                    if (i2 >= bArr2.length) {
                        return;
                    }
                    bArr[0] = bArr2[i2];
                    int i3 = UsbService.G + 1;
                    UsbService.G = i3;
                    if (i3 == 2) {
                        int i4 = bArr[0] + 2;
                        UsbService.F = i4;
                        if (i4 == 0) {
                            UsbService.G = 0;
                            Log.e(d.a.a.a.a(3269153945005785381L), d.a.a.a.a(3269153914941014309L) + UsbService.y.toString());
                            UsbService.this.f0.edit().putInt(d.a.a.a.a(3269153850516504869L), UsbService.this.f0.getInt(d.a.a.a.a(3269153781797028133L), 0) + 1).apply();
                            UsbService.y.clear();
                            UsbService.E = (byte) 0;
                            Intent intent3 = new Intent(com.e39.ak.e39ibus.app.m1.a.d0);
                            intent3.putExtra(d.a.a.a.a(3269154812589179173L), d.a.a.a.a(3269154761049571621L) + UsbService.y.toString());
                            b.o.a.a.b(UsbService.this.q0).d(intent3);
                        }
                    }
                    UsbService.y.add(UsbService.k(bArr));
                    if (UsbService.E == bArr[0] && UsbService.F == UsbService.G) {
                        UsbService.this.r();
                        UsbService.E = (byte) 0;
                        UsbService.F = 0;
                        UsbService.G = 0;
                    } else {
                        if (UsbService.F == UsbService.G) {
                            UsbService.G = 0;
                            UsbService.F = 0;
                            Log.e(d.a.a.a.a(3269154705214996773L), d.a.a.a.a(3269154657970356517L) + UsbService.y.toString());
                            UsbService.this.f0.edit().putInt(d.a.a.a.a(3269154584955912485L), UsbService.this.f0.getInt(d.a.a.a.a(3269154516236435749L), 0) + 1).apply();
                            UsbService.y.clear();
                            UsbService.E = (byte) 0;
                            Intent intent4 = new Intent(com.e39.ak.e39ibus.app.m1.a.d0);
                            intent4.putExtra(d.a.a.a.a(3269154447516959013L), d.a.a.a.a(3269154395977351461L) + UsbService.y.toString());
                            b.o.a.a.b(UsbService.this.q0).d(intent4);
                        }
                        UsbService.E = UsbService.l(UsbService.E, bArr[0]);
                        UsbService.D = bArr[0];
                    }
                    i2++;
                }
            }
        }

        public h() {
        }

        @Override // java.lang.Thread, java.lang.Runnable
        @SuppressLint({"HandlerLeak"})
        public void run() {
            Looper.prepare();
            UsbService.H = new a();
            Looper.loop();
        }
    }

    public class i extends Binder {
        public i() {
        }

        public UsbService a() {
            return UsbService.this;
        }
    }

    public static class j extends Thread {
        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            UsbService.Q = true;
            while (true) {
                boolean z = false;
                if (!UsbService.u || !UsbService.Q) {
                    break;
                }
                AtomicBoolean atomicBoolean = UsbService.O;
                if (UsbService.K + 10 <= System.currentTimeMillis()) {
                    z = true;
                }
                atomicBoolean.set(z);
            }
            UsbService.Q = false;
        }
    }

    public class k extends HandlerThread {

        class a extends Handler {
            a() {
            }

            @Override // android.os.Handler
            public void handleMessage(Message message) {
                try {
                    Log.i(d.a.a.a.a(3269154322962907429L), d.a.a.a.a(3269154292898136357L));
                    UsbService.C = false;
                    long jCurrentTimeMillis = System.currentTimeMillis();
                    UsbService.B = UsbService.k((byte[]) message.obj);
                    int i2 = 0;
                    while (true) {
                        if (UsbService.O.get()) {
                            if (!UsbService.C && i2 != 3) {
                                if (UsbService.M + ((long) 50) < System.currentTimeMillis()) {
                                    UsbService.x.B((byte[]) message.obj);
                                    if (i2 > 0) {
                                        Log.w(d.a.a.a.a(3269153146141868325L), d.a.a.a.a(3269153081717358885L) + i2 + d.a.a.a.a(3269153038767685925L) + UsbService.B);
                                    } else {
                                        Log.i(d.a.a.a.a(3269152987228078373L), d.a.a.a.a(3269152939983438117L) + UsbService.B);
                                    }
                                    UsbService.M = System.currentTimeMillis();
                                    i2++;
                                    if (((byte[]) message.obj)[0] == -85) {
                                        UsbService.C = true;
                                    }
                                }
                            }
                            return;
                        }
                        if (500 + jCurrentTimeMillis < System.currentTimeMillis()) {
                            Log.w(d.a.a.a.a(3269152866968994085L), d.a.a.a.a(3269152819724353829L) + UsbService.B);
                            UsbService.C = true;
                            return;
                        }
                    }
                } catch (Error | Exception e2) {
                    Log.e(d.a.a.a.a(3269152647925661989L), d.a.a.a.a(3269153683012780325L) + e2.getMessage());
                    e2.printStackTrace();
                }
            }
        }

        public k(String str, int i2) {
            super(str, i2);
        }

        @Override // android.os.HandlerThread
        @SuppressLint({"HandlerLeak"})
        protected void onLooperPrepared() {
            Handler unused = UsbService.S = new a();
        }
    }

    public static String k(byte[] bArr) {
        char[] cArr = new char[bArr.length * 2];
        for (int i2 = 0; i2 < bArr.length; i2++) {
            int i3 = bArr[i2] & 255;
            int i4 = i2 * 2;
            char[] cArr2 = r;
            cArr[i4] = cArr2[i3 >>> 4];
            cArr[i4 + 1] = cArr2[i3 & 15];
        }
        return new String(cArr);
    }

    public static byte l(byte b2, byte b3) {
        return (byte) (b2 ^ b3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:55:0x0217  */
    /* JADX WARN: Code duplicated, block: B:90:0x0218 A[SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v1, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r3v6 */
    public void n() {
        boolean z2;
        int i2;
        int i3;
        ?? r3 = 0;
        if (this.f0.getBoolean(getString(R.string.Key_GarageMode), false)) {
            v(getString(R.string.GarageMode) + d.a.a.a.a(3269159580002877733L));
            return;
        }
        this.i0 = true;
        try {
            HashMap<String, UsbDevice> deviceList = this.t0.getDeviceList();
            if (deviceList.isEmpty()) {
                v(getString(R.string.NO_USB));
                b.o.a.a.b(this.q0).d(new Intent(d.a.a.a.a(3269159773276406053L)));
            } else {
                this.C0 = new ArrayList<>();
                this.B0 = false;
                for (Map.Entry<String, UsbDevice> entry : deviceList.entrySet()) {
                    if (entry.getValue().getVendorId() == 6790 && entry.getValue().getProductId() == 29987) {
                        Log.i(d.a.a.a.a(3269152613565923621L), d.a.a.a.a(3269152549141414181L) + entry.getKey());
                        this.C0.add(entry.getValue());
                    }
                }
                if (this.C0.size() > 1) {
                    this.B0 = true;
                }
                Iterator<Map.Entry<String, UsbDevice>> it = deviceList.entrySet().iterator();
                boolean z3 = false;
                while (true) {
                    if (it.hasNext()) {
                        UsbDevice value = it.next().getValue();
                        this.u0 = value;
                        int vendorId = value.getVendorId();
                        int productId = this.u0.getProductId();
                        int i4 = Integer.parseInt(String.valueOf(String.valueOf(this.u0.getDeviceId()).charAt(r3)));
                        String[] strArrSplit = this.f0.getString(getString(R.string.Key_USBDevice), d.a.a.a.a(3269152523371610405L)).split(d.a.a.a.a(3269152476126970149L));
                        Log.i(d.a.a.a.a(3269152450357166373L), Arrays.toString(strArrSplit));
                        Log.i(d.a.a.a.a(3269152411702460709L), d.a.a.a.a(3269152385932656933L) + vendorId + d.a.a.a.a(3269152373047755045L) + productId + d.a.a.a.a(3269152342982983973L) + i4 + d.a.a.a.a(3269152330098082085L));
                        if (strArrSplit.length == 3) {
                            i2 = Integer.parseInt(strArrSplit[1]);
                            if (!this.f0.getBoolean(getString(R.string.Key_IgnoreUSBPort), r3)) {
                                i3 = Integer.parseInt(strArrSplit[2]);
                            }
                            int i5 = Integer.parseInt(strArrSplit[r3]);
                            a aVar = null;
                            if (com.e39.ak.e39ibus.app.d3.b.i.n(this.u0) || !((i2 == productId && i5 == vendorId && i3 == i4) || (i5 == 4292 && i2 == 60000 && i3 == i4 && strArrSplit.length == 2))) {
                                if (com.e39.ak.e39ibus.app.d3.b.i.n(this.u0)) {
                                    z3 = true;
                                }
                                this.v0 = null;
                                this.u0 = null;
                                r3 = 0;
                            } else {
                                this.f0.edit().putString(getString(R.string.Key_USBDevice), i5 + d.a.a.a.a(3269152338688016677L) + i2 + d.a.a.a.a(3269152312918212901L) + i4).apply();
                                if (this.t0.hasPermission(this.u0)) {
                                    try {
                                        this.v0 = this.t0.openDevice(this.u0);
                                        new g(this, aVar).start();
                                    } catch (Error | Exception e2) {
                                        e2.printStackTrace();
                                    }
                                } else {
                                    q();
                                }
                                z2 = false;
                            }
                        } else {
                            i2 = strArrSplit.length == 2 ? Integer.parseInt(strArrSplit[1]) : productId;
                        }
                        i3 = i4;
                        int i6 = Integer.parseInt(strArrSplit[r3]);
                        a aVar2 = null;
                        if (com.e39.ak.e39ibus.app.d3.b.i.n(this.u0)) {
                        }
                        if (com.e39.ak.e39ibus.app.d3.b.i.n(this.u0)) {
                            z3 = true;
                        }
                        this.v0 = null;
                        this.u0 = null;
                        r3 = 0;
                    } else {
                        z2 = true;
                    }
                    if (z2 && !u && this.u0 == null) {
                        v(getString(R.string.NO_USB));
                        Intent intent = new Intent(d.a.a.a.a(3269152321508147493L));
                        if (z3) {
                            intent.putExtra(d.a.a.a.a(3269152145414488357L), true);
                        }
                        b.o.a.a.b(this.q0).d(intent);
                    }
                }
            }
        } catch (Error | Exception e3) {
            e3.printStackTrace();
        }
        this.i0 = false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Notification o(String str) {
        Intent intent = new Intent(this.q0, (Class<?>) MainActivity.class);
        if (Build.VERSION.SDK_INT >= 31) {
            return new Notification.Builder(this, MyApplication.f4455b).setSmallIcon(R.drawable.ic_bar_ibus).setLargeIcon(BitmapFactory.decodeResource(this.q0.getResources(), R.mipmap.ibus_icon)).setContentTitle(this.q0.getString(R.string.app_name)).setContentText(str).setContentIntent(PendingIntent.getActivity(this.q0, 0, intent, 201326592)).setForegroundServiceBehavior(1).build();
        }
        return new Notification.Builder(this, MyApplication.f4455b).setSmallIcon(R.drawable.ic_bar_ibus).setLargeIcon(BitmapFactory.decodeResource(this.q0.getResources(), R.mipmap.ibus_icon)).setContentTitle(this.q0.getString(R.string.app_name)).setContentText(str).setContentIntent(PendingIntent.getActivity(this.q0, 0, intent, 134217728)).build();
    }

    @TargetApi(26)
    private static void p(Context context, String str, int i2) {
        String string = context.getString(R.string.app_name);
        String strA = d.a.a.a.a(3269153515509055781L);
        NotificationManager notificationManager = (NotificationManager) context.getSystemService(d.a.a.a.a(3269153498329186597L));
        if (notificationManager == null || notificationManager.getNotificationChannel(str) != null) {
            return;
        }
        NotificationChannel notificationChannel = new NotificationChannel(str, string, i2);
        notificationChannel.setDescription(strA);
        notificationManager.createNotificationChannel(notificationChannel);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void q() {
        this.t0.requestPermission(this.u0, PendingIntent.getBroadcast(this, 0, new Intent(d.a.a.a.a(3269157299375243557L)), 0));
    }

    public static void s(boolean z2) {
        if (u) {
            x.b(z2);
            Handler handler = S;
            if (handler != null) {
                handler.removeCallbacksAndMessages(null);
            }
        }
    }

    private void t() {
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction(d.a.a.a.a(3269159588592812325L));
        intentFilter.addAction(d.a.a.a.a(3269159408204185893L));
        intentFilter.addAction(d.a.a.a.a(3269160301557383461L));
        intentFilter.addAction(d.a.a.a.a(3269160095398953253L));
        intentFilter.addAction(d.a.a.a.a(3269159927895228709L));
        intentFilter.addAction(d.a.a.a.a(3269158630815105317L));
        intentFilter.addAction(d.a.a.a.a(3269158450426478885L));
        intentFilter.addAction(d.a.a.a.a(3269158239973081381L));
        intentFilter.addAction(d.a.a.a.a(3269159150506148133L));
        intentFilter.addAction(d.a.a.a.a(3269158978707456293L));
        try {
            registerReceiver(this.w0, intentFilter);
            d2 d2Var = this.a0;
            registerReceiver(d2Var, d2Var.c());
            b.o.a.a aVarB = b.o.a.a.b(getApplicationContext());
            s2 s2Var = this.c0;
            aVarB.c(s2Var, s2Var.c());
            b.o.a.a.b(getApplicationContext()).c(this.d0, new IntentFilter(d.a.a.a.a(3269158841268502821L)));
            h1 h1Var = this.b0;
            registerReceiver(h1Var, h1Var.b());
            IntentFilter intentFilter2 = new IntentFilter();
            intentFilter2.addAction(d.a.a.a.a(3269157509828641061L));
            intentFilter2.addAction(d.a.a.a.a(3269157376684654885L));
            registerReceiver(this.e0, intentFilter2);
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    public static void w(int[] iArr, boolean z2) {
        Handler handler;
        try {
            if (iArr[1] + 2 != iArr.length) {
                Log.e(d.a.a.a.a(3269153442494611749L), Arrays.toString(iArr));
                Log.i(d.a.a.a.a(3269153403839906085L), d.a.a.a.a(3269153348005331237L) + Integer.toHexString(iArr.length - 2));
            }
            byte[] bArr = new byte[iArr.length];
            d.a.a.a.a(3269153326530494757L);
            for (int i2 = 0; i2 < iArr.length; i2++) {
                bArr[i2] = (byte) iArr[i2];
            }
            Message message = new Message();
            message.obj = bArr;
            if (w) {
                if (com.e39.ak.e39ibus.app.t1.b.f6076d) {
                    if (bArr[0] == -85 && bArr[2] == -86 && bArr[3] == -16) {
                        Log.i(d.a.a.a.a(3269153322235527461L), d.a.a.a.a(3269153300760690981L) + com.e39.ak.e39ibus.app.d3.c.a.a(bArr));
                        S.removeCallbacksAndMessages(null);
                        S.sendMessage(message);
                        return;
                    }
                    return;
                }
                if (bArr[0] == -85 && bArr[2] == -86 && com.e39.ak.e39ibus.app.t1.c.f6087f && bArr[3] != -32 && bArr[3] != -20) {
                    return;
                }
            }
            if (u) {
                if (Arrays.equals(iArr, o1.z0()) && !PrefsFragment.n0) {
                    S.removeCallbacksAndMessages(null);
                    u = false;
                }
                if (Arrays.equals(iArr, o1.F0)) {
                    message.what = 34;
                } else {
                    int i3 = ((iArr[0] - iArr[1]) + iArr[2]) - iArr[iArr.length - 1];
                    message.what = i3;
                    Handler handler2 = S;
                    if (handler2 != null && handler2.hasMessages(i3) && iArr[2] != 106) {
                        Log.i(d.a.a.a.a(3269153262105985317L), d.a.a.a.a(3269153214861345061L) + message.what + d.a.a.a.a(3269152076695011621L) + k(bArr));
                        return;
                    }
                }
                if (com.e39.ak.e39ibus.app.f1.a.r && iArr[2] != 106 && o1.h0() && !z2) {
                    Log.i(d.a.a.a.a(3269151995090632997L), d.a.a.a.a(3269151930666123557L) + k(bArr));
                    return;
                }
                if (o1.k0() && (handler = S) != null) {
                    if (z2) {
                        handler.sendMessageAtFrontOfQueue(message);
                    } else {
                        handler.sendMessage(message);
                    }
                }
                if (o1.g0()) {
                    return;
                }
                if (message.what == 34 || (bArr[0] == -85 && bArr[2] == -86 && !com.e39.ak.e39ibus.app.t1.c.f6087f)) {
                    if (z2) {
                        S.sendMessageAtFrontOfQueue(message);
                    } else {
                        S.sendMessage(message);
                    }
                }
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    public boolean m() {
        try {
            x = com.e39.ak.e39ibus.app.d3.b.i.i(this.u0, this.v0);
            if (this.q0 == null) {
                this.q0 = getApplicationContext();
            }
            x.v(this.q0);
            com.e39.ak.e39ibus.app.d3.b.i iVar = x;
            if (iVar == null) {
                v(getString(R.string.USB_not_supported));
            } else if (iVar.q()) {
                x.b(false);
                R = 9600;
                x.u(9600);
                x.w(8);
                x.z(1);
                x.y(2);
                x.r(this.x0);
                if (Integer.parseInt(this.f0.getString(getString(R.string.key_flowcontrol), d.a.a.a.a(3269158098239160613L))) == 0) {
                    new j().start();
                    x.x(0);
                } else {
                    x.x(1);
                    x.a(this.y0);
                }
                O.set(true);
                u = true;
                return true;
            }
            return false;
        } catch (Error | Exception e2) {
            e2.printStackTrace();
            return false;
        }
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return this.p0;
    }

    @Override // android.app.Service
    public void onCreate() {
        this.q0 = this;
        try {
            if (Build.VERSION.SDK_INT >= 26) {
                p(this, MyApplication.f4455b, 3);
                if (u) {
                    startForeground(this.z0, o(this.q0.getString(R.string.ConnectNotification)));
                } else {
                    startForeground(this.z0, o(this.q0.getString(R.string.Not_connected)));
                }
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        try {
            this.f0 = PreferenceManager.getDefaultSharedPreferences(this.q0);
        } catch (Exception e3) {
            e3.printStackTrace();
        }
        new Thread(new e()).start();
        try {
            MainActivity.y = PreferenceManager.getDefaultSharedPreferences(getApplicationContext());
            this.b0 = new h1();
            this.a0 = new d2();
            this.d0 = new c3();
            this.e0 = new q1();
            com.e39.ak.e39ibus.app.f3.b bVar = new com.e39.ak.e39ibus.app.f3.b();
            this.r0 = bVar;
            this.s0 = new com.e39.ak.e39ibus.app.g3.a(bVar, this.q0);
            this.Y = new p1(getApplicationContext(), null);
            this.c0 = new s2(this.s0);
            t();
            O = new AtomicBoolean();
            u = false;
            v = System.currentTimeMillis();
            t = true;
            this.t0 = (UsbManager) getSystemService(d.a.a.a.a(3269151574183837989L));
            if ((this.f0.getBoolean(d.a.a.a.a(3269151557003968805L), false) || o1.i0()) && !u && !this.i0) {
                n();
            }
            this.j0 = new e1(this);
            if (!this.Z.isAlive()) {
                this.Z.start();
            }
            if (!this.V.isAlive()) {
                this.V.start();
            }
            int iB = this.s0.b();
            this.h0 = iB;
            L = iB;
            x1 x1Var = new x1(getApplicationContext());
            this.g0 = x1Var;
            x1Var.e();
        } catch (Exception e4) {
            e4.printStackTrace();
        }
    }

    @Override // android.app.Service
    public void onDestroy() {
        super.onDestroy();
        t = false;
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i2, int i3) {
        try {
            if (Build.VERSION.SDK_INT >= 26) {
                p(this, MyApplication.f4455b, 3);
                if (u) {
                    startForeground(this.z0, o(this.q0.getString(R.string.ConnectNotification)));
                } else {
                    startForeground(this.z0, o(this.q0.getString(R.string.Not_connected)));
                }
            } else if (this.X == null) {
                this.X = new d1(getApplicationContext());
            }
            return 2;
        } catch (Exception e2) {
            e2.printStackTrace();
            return 2;
        }
    }

    @Override // android.app.Service
    public void onTaskRemoved(Intent intent) {
        super.onTaskRemoved(intent);
        unregisterReceiver(this.w0);
        unregisterReceiver(this.a0);
        unregisterReceiver(this.b0);
        Log.i(d.a.a.a.a(3269157118986617125L), d.a.a.a.a(3269157037382238501L));
        stopForeground(true);
        stopSelf();
        System.runFinalization();
        System.exit(0);
    }

    public void r() {
        String strA = d.a.a.a.a(3269151814702006565L);
        String strA2 = d.a.a.a.a(3269151810407039269L);
        for (String str : y) {
            if (str.length() <= 2 || str.length() % 2 != 0) {
                strA2 = strA2 + str + d.a.a.a.a(3269151797522137381L);
            } else {
                for (int i2 = 0; i2 < str.length(); i2++) {
                    if (i2 % 2 == 0) {
                        strA2 = strA2 + str.substring(i2, i2 + 2) + d.a.a.a.a(3269151823291941157L);
                    }
                }
            }
            strA = strA + str;
        }
        if (com.e39.ak.e39ibus.app.m1.a.e0.booleanValue() && com.e39.ak.e39ibus.app.m1.a.f0.booleanValue() && Objects.equals(com.e39.ak.e39ibus.app.m1.a.g0, d.a.a.a.a(3269151806112071973L))) {
            Intent intent = new Intent(com.e39.ak.e39ibus.app.m1.a.d0);
            intent.putExtra(d.a.a.a.a(3269151763162399013L), strA2);
            b.o.a.a.b(this).d(intent);
        }
        Log.i(d.a.a.a.a(3269151711622791461L), d.a.a.a.a(3269151681558020389L) + strA2);
        y.clear();
        if (this.Y != null) {
            if (!B.equals(strA)) {
                this.Y.e(strA);
                return;
            }
            C = true;
            o1.i(strA);
            this.Y.e(strA);
        }
    }

    public void u(Handler handler) {
        this.W = handler;
        this.Y = new p1(getApplicationContext(), this.W);
    }

    void v(String str) {
        try {
            if (this.j0 == null) {
                this.j0 = new e1(getApplicationContext());
            }
            new Thread(new f(str)).start();
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }
}
