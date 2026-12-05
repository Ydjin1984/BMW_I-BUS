package com.e39.ak.e39ibus.app;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.app.AlertDialog;
import android.appwidget.AppWidgetManager;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.ServiceConnection;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.location.LocationManager;
import android.net.NetworkInfo;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.IBinder;
import android.os.Message;
import android.preference.PreferenceManager;
import android.text.InputFilter;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.widget.Toolbar;
import androidx.drawerlayout.widget.DrawerLayout;
import androidx.fragment.app.Fragment;
import androidx.viewpager.widget.ViewPager;
import com.e39.ak.e39ibus.app.Widget.IBUSAppWidget;
import com.e39.ak.e39ibus.app.p028.TestActivity;
import com.google.android.material.appbar.AppBarLayout;
import com.google.android.material.navigation.NavigationView;
import java.io.File;
import java.lang.ref.WeakReference;
import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.Locale;
import java.util.Objects;
import java.util.Set;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: loaded from: classes.dex */
public class MainActivity extends androidx.appcompat.app.e implements com.e39.ak.e39ibus.app.j2.a.e2, NavigationView.c {
    static LocationManager A;
    static Context B;
    static SharedPreferences F;
    static Resources G;
    public static Resources v;
    public static String x;
    public static SharedPreferences y;
    static androidx.fragment.app.n z;
    DrawerLayout K;
    androidx.fragment.app.x L;
    com.e39.ak.e39ibus.app.p028.h M;
    com.e39.ak.e39ibus.app.p028.e N;
    x0 O;
    com.e39.ak.e39ibus.app.p2.a P;
    NavigationView R;
    com.e39.ak.e39ibus.app.p028.c V;
    Toolbar W;
    e1 X;
    Timer a0;
    CheckBox c0;
    CheckBox d0;
    LinearLayout g0;
    private UsbService h0;
    private h0 i0;
    private n2 k0;
    private com.e39.ak.e39ibus.app.d l0;
    private com.e39.ak.e39ibus.app.f3.b m0;
    private com.e39.ak.e39ibus.app.g3.a n0;
    private j1 o0;
    public static final String s = d.a.a.a.a(3269322277659017509L);
    private static final String u = d.a.a.a.a(3269322178874769701L);
    protected static final char[] t = d.a.a.a.a(3269322123040194853L).toCharArray();
    public static String w = d.a.a.a.a(3269322032845881637L);
    static String C = d.a.a.a.a(3269322028550914341L);
    static String D = d.a.a.a.a(3269322041435816229L);
    static String E = d.a.a.a.a(3269322024255947045L);
    static boolean H = false;
    public static boolean I = false;
    public static boolean J = false;
    long Q = 1000;
    boolean S = false;
    ArrayList<String> T = new ArrayList<>();
    boolean U = false;
    private final BroadcastReceiver Y = new a();
    boolean Z = false;
    TimerTask b0 = new j();
    float e0 = -1.0f;
    boolean f0 = false;
    private final ServiceConnection j0 = new a0();
    boolean p0 = false;
    private BroadcastReceiver q0 = new y();

    class a extends BroadcastReceiver {

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.MainActivity$a$a, reason: collision with other inner class name */
        class DialogInterfaceOnClickListenerC0091a implements DialogInterface.OnClickListener {
            DialogInterfaceOnClickListenerC0091a() {
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                dialogInterface.dismiss();
                Intent intent = new Intent(MainActivity.this, (Class<?>) ActivityA.class);
                intent.putExtra(d.a.a.a.a(3269297422683275557L), true);
                if (UsbService.w) {
                    MainActivity.this.startActivityForResult(intent, 7);
                } else {
                    MainActivity.this.startActivity(intent);
                }
            }
        }

        class b implements DialogInterface.OnClickListener {
            b() {
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                dialogInterface.dismiss();
            }
        }

        class c implements Runnable {
            c() {
            }

            @Override // java.lang.Runnable
            public void run() {
                try {
                    MainActivity.this.V = new com.e39.ak.e39ibus.app.p028.c(MainActivity.this.getApplicationContext(), MainActivity.this);
                    if (o1.h0()) {
                        MainActivity.this.V.f5601b = false;
                    }
                    MainActivity.this.V.p();
                    MainActivity.y.edit().putBoolean(d.a.a.a.a(3269297405503406373L), true).apply();
                    if (o1.a0()) {
                        o1.w();
                    }
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
        }

        class d implements Runnable {

            /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.MainActivity$a$d$a, reason: collision with other inner class name */
            class RunnableC0092a implements Runnable {
                RunnableC0092a() {
                }

                @Override // java.lang.Runnable
                public void run() {
                    try {
                        x2.e0.setCurrentItem(x2.g0);
                    } catch (Exception e2) {
                        e2.printStackTrace();
                    }
                }
            }

            d() {
            }

            @Override // java.lang.Runnable
            public void run() {
                try {
                    Thread.sleep(400L);
                } catch (InterruptedException e2) {
                    e2.printStackTrace();
                }
                if (MainActivity.this.isFinishing()) {
                    return;
                }
                MainActivity.this.runOnUiThread(new RunnableC0092a());
            }
        }

        class e implements DialogInterface.OnClickListener {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ Context f4367b;

            e(Context context) {
                this.f4367b = context;
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                com.e39.ak.e39ibus.app.t1.c.D(d.a.a.a.a(3269297328193995045L), null, this.f4367b);
                com.e39.ak.e39ibus.app.t1.c.f6089h = false;
            }
        }

        class f implements DialogInterface.OnClickListener {
            f() {
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                dialogInterface.dismiss();
            }
        }

        a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent != null) {
                if (Objects.equals(intent.getAction(), d.a.a.a.a(3269297323899027749L))) {
                    MainActivity mainActivity = MainActivity.this;
                    mainActivity.W(mainActivity.getResources().getString(R.string.USB_not_granted));
                }
                if (Objects.equals(intent.getAction(), d.a.a.a.a(3269304758487417125L))) {
                    MainActivity mainActivity2 = MainActivity.this;
                    mainActivity2.W(mainActivity2.getResources().getString(R.string.NO_USB));
                    if (intent.hasExtra(d.a.a.a.a(3269304582393757989L))) {
                        AlertDialog.Builder builder = new AlertDialog.Builder(MainActivity.this);
                        builder.setTitle(context.getString(R.string.Attention));
                        builder.setMessage(MainActivity.this.getResources().getString(R.string.USBNotSelected));
                        builder.setPositiveButton(MainActivity.this.getResources().getString(android.R.string.yes), new DialogInterfaceOnClickListenerC0091a());
                        builder.setNegativeButton(MainActivity.this.getResources().getString(android.R.string.cancel), new b());
                        builder.show();
                    }
                }
                if (Objects.equals(intent.getAction(), d.a.a.a.a(3269304513674281253L))) {
                    MainActivity mainActivity3 = MainActivity.this;
                    mainActivity3.W(mainActivity3.getResources().getString(R.string.USB_not_supported));
                }
                if (Objects.equals(intent.getAction(), d.a.a.a.a(3269305389847609637L))) {
                    Log.i(d.a.a.a.a(3269305153624408357L), d.a.a.a.a(3269305089199898917L));
                    if (!MainActivity.this.U) {
                        new Thread(new c()).start();
                    }
                }
                if (Objects.equals(intent.getAction(), d.a.a.a.a(3269305050545193253L)) && MainActivity.y.getBoolean(MainActivity.this.getString(R.string.Key_ShowPDCScreen), true)) {
                    Log.i(d.a.a.a.a(3269303770644939045L), d.a.a.a.a(3269303753465069861L));
                    if (MainActivity.y.getBoolean(context.getString(R.string.Key_PDCFrontViewSwitch), false)) {
                        Intent launchIntentForPackage = context.getPackageManager().getLaunchIntentForPackage(d.a.a.a.a(3269303710515396901L));
                        if (launchIntentForPackage != null) {
                            p1.I = true;
                            launchIntentForPackage.addFlags(268435456);
                            context.getApplicationContext().startActivity(launchIntentForPackage);
                            Log.i(d.a.a.a.a(3269303607436181797L), d.a.a.a.a(3269303590256312613L) + p1.I);
                        } else {
                            Log.e(d.a.a.a.a(3269303478587162917L), d.a.a.a.a(3269303461407293733L));
                        }
                    } else if (x2.e0 != null || MainActivity.this.isFinishing()) {
                        ViewPager viewPager = x2.e0;
                        if (viewPager != null) {
                            viewPager.setCurrentItem(x2.g0);
                        }
                    } else {
                        MainActivity.z.l().q(R.id.container, new x2()).i();
                        new Thread(new d()).start();
                    }
                }
                if (Objects.equals(intent.getAction(), d.a.a.a.a(3269303293903569189L)) && MainActivity.y.getBoolean(MainActivity.this.getString(R.string.Key_ShowPDCScreen), true)) {
                    Log.i(d.a.a.a.a(3269304195846701349L), d.a.a.a.a(3269304178666832165L));
                    if (o1.r) {
                        x2.e0.setCurrentItem(0);
                        if (Build.VERSION.SDK_INT < 24 || !MainActivity.this.isInMultiWindowMode()) {
                            MainActivity.this.moveTaskToBack(true);
                        }
                        o1.r = false;
                    } else {
                        x2.e0.setCurrentItem(0);
                    }
                }
                if (Objects.equals(intent.getAction(), d.a.a.a.a(3269304131422191909L)) && !MainActivity.this.isFinishing()) {
                    MainActivity mainActivity4 = MainActivity.this;
                    if (!mainActivity4.S) {
                        mainActivity4.h0();
                    }
                }
                if (Objects.equals(intent.getAction(), d.a.a.a.a(3269303972508401957L)) && !MainActivity.this.isFinishing()) {
                    MainActivity.this.j0();
                }
                if (Objects.equals(intent.getAction(), d.a.a.a.a(3269302701198082341L)) && !o1.s0()) {
                    MainActivity.this.R.getMenu().removeItem(R.id.nav_dsp);
                }
                if (Objects.equals(intent.getAction(), d.a.a.a.a(3269302649658474789L))) {
                    MainActivity.this.recreate();
                }
                if (intent.getAction().equals(d.a.a.a.a(3269302490744684837L))) {
                    AlertDialog.Builder builder2 = new AlertDialog.Builder(MainActivity.this);
                    builder2.setTitle(MainActivity.this.getString(R.string.Attention));
                    builder2.setMessage(MainActivity.this.getString(R.string.CarConfigDifferent));
                    builder2.setPositiveButton(MainActivity.this.getString(android.R.string.yes), new e(context));
                    builder2.setNegativeButton(MainActivity.this.getString(android.R.string.cancel), new f());
                    builder2.show();
                }
            }
        }
    }

    class a0 implements ServiceConnection {
        a0() {
        }

        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            if (MainActivity.this.h0 == null) {
                MainActivity.this.h0 = ((UsbService.i) iBinder).a();
                MainActivity.this.h0.u(MainActivity.this.i0);
            }
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            MainActivity.this.h0 = null;
        }
    }

    class b implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String f4371b;

        b(String str) {
            this.f4371b = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            MainActivity.this.X.c(this.f4371b);
        }
    }

    class b0 implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String f4373b;

        class a extends TimerTask {
            a() {
            }

            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                com.e39.ak.e39ibus.app.f1.a.a();
            }
        }

        class b extends TimerTask {
            b() {
            }

            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                com.e39.ak.e39ibus.app.f1.a.a();
            }
        }

        class c implements Runnable {
            c() {
            }

            @Override // java.lang.Runnable
            public void run() {
                if (MainActivity.this.isFinishing()) {
                    return;
                }
                try {
                    MainActivity.this.h0();
                } catch (Exception unused) {
                }
            }
        }

        class d implements Runnable {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ Fragment f4378b;

            d(Fragment fragment) {
                this.f4378b = fragment;
            }

            @Override // java.lang.Runnable
            public void run() {
                try {
                    if (o1.s) {
                        MainActivity.this.n0();
                    } else if (this.f4378b == null) {
                        MainActivity.z.l().q(R.id.container, new x2()).i();
                        x2.e0.setCurrentItem(x2.g0);
                    } else {
                        x2.e0.setCurrentItem(x2.g0);
                    }
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
        }

        class e implements Runnable {
            e() {
            }

            @Override // java.lang.Runnable
            public void run() {
                try {
                    new s0().a(MainActivity.this, x2.e0.getRootView(), false);
                    k2.a(x2.e0.getRootView());
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
        }

        class f implements Runnable {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ Fragment f4381b;

            f(Fragment fragment) {
                this.f4381b = fragment;
            }

            @Override // java.lang.Runnable
            public void run() {
                if (o1.s && !ActivityA.s && !ActivityE.f4334b && !TestActivity.f5572b && !o1.M4) {
                    MainActivity.this.n0();
                }
                if (this.f4381b != null || o1.s) {
                    x2.e0.setCurrentItem(x2.g0);
                } else {
                    MainActivity.z.l().q(R.id.container, new x2()).i();
                    x2.e0.setCurrentItem(x2.g0);
                }
                o1.x1 = true;
            }
        }

        class g implements Runnable {
            g() {
            }

            @Override // java.lang.Runnable
            public void run() {
                if (o1.r) {
                    x2.e0.setCurrentItem(0);
                    if (Build.VERSION.SDK_INT < 24 || !MainActivity.this.isInMultiWindowMode()) {
                        MainActivity.this.moveTaskToBack(true);
                    }
                    o1.r = false;
                } else {
                    x2.e0.setCurrentItem(0);
                }
                o1.x1 = false;
            }
        }

        class h implements Runnable {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ int[] f4384b;

            h(int[] iArr) {
                this.f4384b = iArr;
            }

            @Override // java.lang.Runnable
            public void run() {
                com.e39.ak.e39ibus.app.r1.g gVar = (com.e39.ak.e39ibus.app.r1.g) z2.e0.h0(MainActivity.t0(R.id.viewpager, 0));
                if (gVar.f0()) {
                    gVar.W1(this.f4384b);
                }
            }
        }

        class i implements Runnable {
            i() {
            }

            @Override // java.lang.Runnable
            public void run() {
                if (o1.r) {
                    x2.e0.setCurrentItem(0);
                    MainActivity.this.moveTaskToBack(true);
                    o1.r = false;
                } else {
                    x2.e0.setCurrentItem(0);
                }
                o1.x1 = false;
            }
        }

        class j implements Runnable {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ Fragment f4387b;

            j(Fragment fragment) {
                this.f4387b = fragment;
            }

            @Override // java.lang.Runnable
            public void run() {
                if (o1.s && !ActivityA.s && !ActivityE.f4334b && !TestActivity.f5572b && !o1.M4) {
                    MainActivity.this.n0();
                }
                if (this.f4387b != null || o1.s) {
                    x2.e0.setCurrentItem(x2.g0);
                } else {
                    MainActivity.z.l().q(R.id.container, new x2()).i();
                    x2.e0.setCurrentItem(x2.g0);
                }
            }
        }

        class k implements Runnable {
            k() {
            }

            @Override // java.lang.Runnable
            public void run() {
                o1.g5 = true;
                o1.E();
            }
        }

        class l implements Runnable {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ int[] f4390b;

            l(int[] iArr) {
                this.f4390b = iArr;
            }

            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.z();
                try {
                    com.e39.ak.e39ibus.app.j2.e eVar = (com.e39.ak.e39ibus.app.j2.e) x2.h0.h0(MainActivity.t0(R.id.viewpager, x2.g0));
                    if (eVar == null || !eVar.f0()) {
                        return;
                    }
                    eVar.U1(this.f4390b, MainActivity.this.n0.d());
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
        }

        class m implements Runnable {
            m() {
            }

            @Override // java.lang.Runnable
            public void run() {
                k2.a(x2.e0.getRootView());
                RelativeLayout relativeLayout = (RelativeLayout) x2.e0.getRootView().findViewById(R.id.track_layout);
                if (relativeLayout == null || com.e39.ak.e39ibus.app.j2.a.Q0) {
                    return;
                }
                if (!com.e39.ak.e39ibus.app.j2.a.O0 || com.e39.ak.e39ibus.app.j2.a.N0 || k2.f5419b || k2.f5420c || k2.f5422e || k2.f5421d || k2.f5423f || k2.f5418a || k2.f5424g) {
                    o1.m1 = PreferenceManager.getDefaultSharedPreferences(MainActivity.this).getBoolean(MainActivity.this.getString(R.string.Key_Popup_music_broadcasts), false);
                    relativeLayout.setVisibility(8);
                } else {
                    o1.m1 = false;
                    relativeLayout.setVisibility(0);
                    relativeLayout.setVisibility(0);
                }
            }
        }

        class n implements Runnable {
            n() {
            }

            @Override // java.lang.Runnable
            public void run() {
                k2.a(x2.e0.getRootView());
            }
        }

        class o implements Runnable {
            o() {
            }

            @Override // java.lang.Runnable
            public void run() {
                k2.a(x2.e0.getRootView());
                RelativeLayout relativeLayout = (RelativeLayout) x2.e0.getRootView().findViewById(R.id.track_layout);
                if (relativeLayout == null || com.e39.ak.e39ibus.app.j2.a.Q0) {
                    return;
                }
                if (!com.e39.ak.e39ibus.app.j2.a.O0 || com.e39.ak.e39ibus.app.j2.a.N0 || k2.f5419b || k2.f5420c || k2.f5422e || k2.f5421d || k2.f5423f || k2.f5418a || k2.f5424g) {
                    relativeLayout.setVisibility(8);
                } else {
                    relativeLayout.setVisibility(0);
                }
            }
        }

        class p implements Runnable {
            p() {
            }

            @Override // java.lang.Runnable
            public void run() {
                k2.a(x2.e0.getRootView());
            }
        }

        class q implements Runnable {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ int f4396b;

            q(int i2) {
                this.f4396b = i2;
            }

            @Override // java.lang.Runnable
            public void run() {
                y1 y1Var = new y1(MainActivity.this.getApplicationContext());
                MainActivity mainActivity = MainActivity.this;
                mainActivity.X.c(y1Var.a(this.f4396b, mainActivity.getApplicationContext(), false));
            }
        }

        class r implements Runnable {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ int[] f4398b;

            r(int[] iArr) {
                this.f4398b = iArr;
            }

            @Override // java.lang.Runnable
            public void run() {
                com.e39.ak.e39ibus.app.r1.g gVar = (com.e39.ak.e39ibus.app.r1.g) z2.e0.h0(MainActivity.t0(R.id.viewpager, 0));
                if (gVar.f0()) {
                    gVar.X1(this.f4398b);
                }
            }
        }

        class s implements Runnable {
            s() {
            }

            @Override // java.lang.Runnable
            public void run() {
                try {
                    new s0().a(MainActivity.this, x2.e0.getRootView(), true);
                    k2.a(x2.e0.getRootView());
                } catch (Exception unused) {
                }
            }
        }

        class t implements Runnable {
            t() {
            }

            @Override // java.lang.Runnable
            public void run() {
                o1.c();
            }
        }

        b0(String str) {
            this.f4373b = str;
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code duplicated, block: B:662:0x0dd4 A[Catch: Exception -> 0x0e7b, TryCatch #13 {Exception -> 0x0e7b, blocks: (B:4:0x000c, B:6:0x0012, B:12:0x0040, B:13:0x0052, B:660:0x0dce, B:662:0x0dd4, B:671:0x0e16, B:674:0x0e22, B:676:0x0e35, B:678:0x0e3b, B:680:0x0e40, B:682:0x0e57, B:683:0x0e5a, B:664:0x0dda, B:666:0x0de1, B:668:0x0de7, B:670:0x0e10, B:15:0x0058, B:17:0x0060, B:18:0x0062, B:20:0x0066, B:34:0x00da, B:36:0x00de, B:38:0x00e2, B:40:0x00e5, B:41:0x00fc, B:43:0x00ff, B:45:0x0103, B:47:0x010c, B:49:0x0110, B:52:0x0115, B:54:0x011a, B:56:0x011e, B:58:0x0135, B:60:0x013b, B:61:0x013f, B:62:0x0142, B:64:0x0159, B:65:0x015e, B:68:0x0168, B:70:0x017f, B:71:0x0182, B:72:0x0184, B:74:0x0188, B:76:0x018b, B:77:0x01a0, B:79:0x01a4, B:81:0x01aa, B:83:0x01ae, B:86:0x01dc, B:88:0x01e1, B:94:0x020b, B:89:0x01ec, B:91:0x01f4, B:93:0x0200, B:95:0x020f, B:97:0x0215, B:99:0x021b, B:101:0x023f, B:103:0x0243, B:105:0x0247, B:114:0x025c, B:116:0x0260, B:118:0x0264, B:120:0x0268, B:107:0x024b, B:109:0x0251, B:111:0x0255, B:113:0x0259, B:121:0x026d, B:123:0x027e, B:125:0x0284, B:128:0x028e, B:130:0x02a0, B:131:0x02a5, B:133:0x02ab, B:135:0x02b1, B:137:0x02b6, B:138:0x02c9, B:140:0x02cf, B:141:0x02d2, B:143:0x02d8, B:145:0x02dd, B:146:0x03d4, B:148:0x03db, B:150:0x03e1, B:152:0x03f5, B:153:0x03f7, B:155:0x03fb, B:156:0x03fd, B:158:0x0401, B:159:0x0407, B:161:0x040b, B:163:0x040f, B:165:0x0415, B:167:0x0480, B:169:0x0492, B:171:0x0496, B:172:0x0499, B:181:0x04aa, B:183:0x04ae, B:185:0x04b2, B:186:0x04bf, B:188:0x04c3, B:190:0x04c7, B:191:0x04d2, B:193:0x04d6, B:195:0x04e7, B:197:0x04eb, B:198:0x04ee, B:200:0x04f2, B:201:0x04f5, B:203:0x04f9, B:204:0x04fc, B:180:0x04a7, B:205:0x04fe, B:214:0x0511, B:216:0x0515, B:218:0x0519, B:227:0x052a, B:229:0x0530, B:231:0x0534, B:233:0x0538, B:235:0x053c, B:242:0x0555, B:243:0x0558, B:245:0x055e, B:267:0x05bc, B:226:0x0527, B:268:0x05bf, B:270:0x05c5, B:272:0x05c9, B:274:0x05cd, B:276:0x05d1, B:278:0x05d5, B:280:0x05d9, B:282:0x05dd, B:283:0x05e0, B:285:0x05e6, B:287:0x05ea, B:288:0x05ed, B:290:0x05f7, B:293:0x060e, B:295:0x0612, B:297:0x0616, B:299:0x0620, B:300:0x062a, B:302:0x0634, B:311:0x064e, B:313:0x0654, B:315:0x0658, B:317:0x065c, B:319:0x0660, B:321:0x0664, B:322:0x0670, B:324:0x067a, B:326:0x067e, B:328:0x068b, B:330:0x068f, B:331:0x069f, B:333:0x06a3, B:335:0x06a7, B:337:0x06ab, B:340:0x06b7, B:342:0x06bb, B:344:0x06bf, B:345:0x06c9, B:310:0x064b, B:346:0x06cd, B:348:0x06d3, B:350:0x06d7, B:353:0x0705, B:355:0x070a, B:356:0x0715, B:357:0x0718, B:359:0x071d, B:361:0x0724, B:363:0x072a, B:365:0x0732, B:366:0x073e, B:368:0x0747, B:370:0x074b, B:373:0x0750, B:375:0x0761, B:376:0x0766, B:378:0x076b, B:380:0x0772, B:382:0x0778, B:384:0x0782, B:386:0x0786, B:389:0x078b, B:391:0x0791, B:393:0x07a2, B:394:0x07a7, B:397:0x07b1, B:399:0x07b5, B:401:0x07d0, B:403:0x07e7, B:405:0x07ec, B:416:0x0814, B:418:0x0818, B:420:0x081c, B:421:0x081f, B:424:0x082b, B:426:0x082f, B:428:0x0833, B:430:0x0837, B:415:0x0811, B:402:0x07d4, B:213:0x050e, B:431:0x0843, B:433:0x0849, B:434:0x08dd, B:436:0x08e2, B:438:0x08e9, B:439:0x08ec, B:441:0x08f1, B:443:0x08f5, B:445:0x08f9, B:446:0x08fb, B:448:0x0901, B:450:0x0905, B:452:0x0908, B:453:0x0920, B:455:0x0926, B:457:0x092a, B:459:0x092d, B:460:0x0945, B:462:0x094a, B:464:0x094e, B:466:0x0954, B:469:0x0982, B:471:0x0998, B:472:0x099e, B:475:0x09a6, B:478:0x09d4, B:480:0x09ea, B:481:0x09ef, B:483:0x0a00, B:485:0x0a06, B:488:0x0a10, B:490:0x0a26, B:491:0x0a2b, B:493:0x0a30, B:495:0x0a34, B:497:0x0a38, B:498:0x0a3a, B:500:0x0a3e, B:502:0x0a41, B:503:0x0a59, B:505:0x0a5d, B:507:0x0a60, B:508:0x0a78, B:510:0x0a7d, B:526:0x0ac8, B:529:0x0ad4, B:549:0x0b46, B:512:0x0a83, B:514:0x0a87, B:516:0x0a8b, B:518:0x0a8f, B:519:0x0a9b, B:521:0x0aa8, B:523:0x0aac, B:525:0x0ab6, B:550:0x0b4b, B:552:0x0b51, B:554:0x0b58, B:556:0x0b5e, B:557:0x0b6b, B:559:0x0b6f, B:560:0x0b87, B:562:0x0b8e, B:564:0x0b94, B:565:0x0b99, B:567:0x0b9d, B:570:0x0bcc, B:572:0x0bd1, B:574:0x0be6, B:575:0x0beb, B:577:0x0bf0, B:578:0x0bf7, B:580:0x0c04, B:581:0x0c98, B:583:0x0c9e, B:587:0x0cad, B:592:0x0cb6, B:591:0x0cb3, B:593:0x0cc0, B:596:0x0ccc, B:597:0x0cd8, B:599:0x0cdd, B:601:0x0ce1, B:603:0x0ce5, B:604:0x0ce7, B:606:0x0ceb, B:608:0x0cee, B:609:0x0d03, B:611:0x0d07, B:613:0x0d0a, B:614:0x0d22, B:616:0x0d29, B:618:0x0d2f, B:619:0x0d35, B:621:0x0d3b, B:623:0x0d41, B:625:0x0d45, B:627:0x0d56, B:628:0x0d59, B:630:0x0d5f, B:632:0x0d68, B:634:0x0d6c, B:636:0x0d70, B:638:0x0d74, B:640:0x0d78, B:642:0x0d7c, B:644:0x0d80, B:645:0x0d8a, B:646:0x0d97, B:650:0x0da3, B:655:0x0dac, B:654:0x0da9, B:656:0x0db6, B:659:0x0dc2, B:407:0x07f0, B:409:0x07f4, B:411:0x07f8, B:530:0x0ade, B:532:0x0ae2, B:534:0x0ae7, B:536:0x0aeb, B:538:0x0af0, B:540:0x0af6, B:541:0x0b19, B:543:0x0b1d, B:545:0x0b21), top: B:709:0x000c, inners: #0, #8, #12, #20 }] */
        /* JADX WARN: Code duplicated, block: B:664:0x0dda A[Catch: Exception -> 0x0e7b, TryCatch #13 {Exception -> 0x0e7b, blocks: (B:4:0x000c, B:6:0x0012, B:12:0x0040, B:13:0x0052, B:660:0x0dce, B:662:0x0dd4, B:671:0x0e16, B:674:0x0e22, B:676:0x0e35, B:678:0x0e3b, B:680:0x0e40, B:682:0x0e57, B:683:0x0e5a, B:664:0x0dda, B:666:0x0de1, B:668:0x0de7, B:670:0x0e10, B:15:0x0058, B:17:0x0060, B:18:0x0062, B:20:0x0066, B:34:0x00da, B:36:0x00de, B:38:0x00e2, B:40:0x00e5, B:41:0x00fc, B:43:0x00ff, B:45:0x0103, B:47:0x010c, B:49:0x0110, B:52:0x0115, B:54:0x011a, B:56:0x011e, B:58:0x0135, B:60:0x013b, B:61:0x013f, B:62:0x0142, B:64:0x0159, B:65:0x015e, B:68:0x0168, B:70:0x017f, B:71:0x0182, B:72:0x0184, B:74:0x0188, B:76:0x018b, B:77:0x01a0, B:79:0x01a4, B:81:0x01aa, B:83:0x01ae, B:86:0x01dc, B:88:0x01e1, B:94:0x020b, B:89:0x01ec, B:91:0x01f4, B:93:0x0200, B:95:0x020f, B:97:0x0215, B:99:0x021b, B:101:0x023f, B:103:0x0243, B:105:0x0247, B:114:0x025c, B:116:0x0260, B:118:0x0264, B:120:0x0268, B:107:0x024b, B:109:0x0251, B:111:0x0255, B:113:0x0259, B:121:0x026d, B:123:0x027e, B:125:0x0284, B:128:0x028e, B:130:0x02a0, B:131:0x02a5, B:133:0x02ab, B:135:0x02b1, B:137:0x02b6, B:138:0x02c9, B:140:0x02cf, B:141:0x02d2, B:143:0x02d8, B:145:0x02dd, B:146:0x03d4, B:148:0x03db, B:150:0x03e1, B:152:0x03f5, B:153:0x03f7, B:155:0x03fb, B:156:0x03fd, B:158:0x0401, B:159:0x0407, B:161:0x040b, B:163:0x040f, B:165:0x0415, B:167:0x0480, B:169:0x0492, B:171:0x0496, B:172:0x0499, B:181:0x04aa, B:183:0x04ae, B:185:0x04b2, B:186:0x04bf, B:188:0x04c3, B:190:0x04c7, B:191:0x04d2, B:193:0x04d6, B:195:0x04e7, B:197:0x04eb, B:198:0x04ee, B:200:0x04f2, B:201:0x04f5, B:203:0x04f9, B:204:0x04fc, B:180:0x04a7, B:205:0x04fe, B:214:0x0511, B:216:0x0515, B:218:0x0519, B:227:0x052a, B:229:0x0530, B:231:0x0534, B:233:0x0538, B:235:0x053c, B:242:0x0555, B:243:0x0558, B:245:0x055e, B:267:0x05bc, B:226:0x0527, B:268:0x05bf, B:270:0x05c5, B:272:0x05c9, B:274:0x05cd, B:276:0x05d1, B:278:0x05d5, B:280:0x05d9, B:282:0x05dd, B:283:0x05e0, B:285:0x05e6, B:287:0x05ea, B:288:0x05ed, B:290:0x05f7, B:293:0x060e, B:295:0x0612, B:297:0x0616, B:299:0x0620, B:300:0x062a, B:302:0x0634, B:311:0x064e, B:313:0x0654, B:315:0x0658, B:317:0x065c, B:319:0x0660, B:321:0x0664, B:322:0x0670, B:324:0x067a, B:326:0x067e, B:328:0x068b, B:330:0x068f, B:331:0x069f, B:333:0x06a3, B:335:0x06a7, B:337:0x06ab, B:340:0x06b7, B:342:0x06bb, B:344:0x06bf, B:345:0x06c9, B:310:0x064b, B:346:0x06cd, B:348:0x06d3, B:350:0x06d7, B:353:0x0705, B:355:0x070a, B:356:0x0715, B:357:0x0718, B:359:0x071d, B:361:0x0724, B:363:0x072a, B:365:0x0732, B:366:0x073e, B:368:0x0747, B:370:0x074b, B:373:0x0750, B:375:0x0761, B:376:0x0766, B:378:0x076b, B:380:0x0772, B:382:0x0778, B:384:0x0782, B:386:0x0786, B:389:0x078b, B:391:0x0791, B:393:0x07a2, B:394:0x07a7, B:397:0x07b1, B:399:0x07b5, B:401:0x07d0, B:403:0x07e7, B:405:0x07ec, B:416:0x0814, B:418:0x0818, B:420:0x081c, B:421:0x081f, B:424:0x082b, B:426:0x082f, B:428:0x0833, B:430:0x0837, B:415:0x0811, B:402:0x07d4, B:213:0x050e, B:431:0x0843, B:433:0x0849, B:434:0x08dd, B:436:0x08e2, B:438:0x08e9, B:439:0x08ec, B:441:0x08f1, B:443:0x08f5, B:445:0x08f9, B:446:0x08fb, B:448:0x0901, B:450:0x0905, B:452:0x0908, B:453:0x0920, B:455:0x0926, B:457:0x092a, B:459:0x092d, B:460:0x0945, B:462:0x094a, B:464:0x094e, B:466:0x0954, B:469:0x0982, B:471:0x0998, B:472:0x099e, B:475:0x09a6, B:478:0x09d4, B:480:0x09ea, B:481:0x09ef, B:483:0x0a00, B:485:0x0a06, B:488:0x0a10, B:490:0x0a26, B:491:0x0a2b, B:493:0x0a30, B:495:0x0a34, B:497:0x0a38, B:498:0x0a3a, B:500:0x0a3e, B:502:0x0a41, B:503:0x0a59, B:505:0x0a5d, B:507:0x0a60, B:508:0x0a78, B:510:0x0a7d, B:526:0x0ac8, B:529:0x0ad4, B:549:0x0b46, B:512:0x0a83, B:514:0x0a87, B:516:0x0a8b, B:518:0x0a8f, B:519:0x0a9b, B:521:0x0aa8, B:523:0x0aac, B:525:0x0ab6, B:550:0x0b4b, B:552:0x0b51, B:554:0x0b58, B:556:0x0b5e, B:557:0x0b6b, B:559:0x0b6f, B:560:0x0b87, B:562:0x0b8e, B:564:0x0b94, B:565:0x0b99, B:567:0x0b9d, B:570:0x0bcc, B:572:0x0bd1, B:574:0x0be6, B:575:0x0beb, B:577:0x0bf0, B:578:0x0bf7, B:580:0x0c04, B:581:0x0c98, B:583:0x0c9e, B:587:0x0cad, B:592:0x0cb6, B:591:0x0cb3, B:593:0x0cc0, B:596:0x0ccc, B:597:0x0cd8, B:599:0x0cdd, B:601:0x0ce1, B:603:0x0ce5, B:604:0x0ce7, B:606:0x0ceb, B:608:0x0cee, B:609:0x0d03, B:611:0x0d07, B:613:0x0d0a, B:614:0x0d22, B:616:0x0d29, B:618:0x0d2f, B:619:0x0d35, B:621:0x0d3b, B:623:0x0d41, B:625:0x0d45, B:627:0x0d56, B:628:0x0d59, B:630:0x0d5f, B:632:0x0d68, B:634:0x0d6c, B:636:0x0d70, B:638:0x0d74, B:640:0x0d78, B:642:0x0d7c, B:644:0x0d80, B:645:0x0d8a, B:646:0x0d97, B:650:0x0da3, B:655:0x0dac, B:654:0x0da9, B:656:0x0db6, B:659:0x0dc2, B:407:0x07f0, B:409:0x07f4, B:411:0x07f8, B:530:0x0ade, B:532:0x0ae2, B:534:0x0ae7, B:536:0x0aeb, B:538:0x0af0, B:540:0x0af6, B:541:0x0b19, B:543:0x0b1d, B:545:0x0b21), top: B:709:0x000c, inners: #0, #8, #12, #20 }] */
        /* JADX WARN: Code duplicated, block: B:670:0x0e10 A[Catch: Exception -> 0x0e7b, TryCatch #13 {Exception -> 0x0e7b, blocks: (B:4:0x000c, B:6:0x0012, B:12:0x0040, B:13:0x0052, B:660:0x0dce, B:662:0x0dd4, B:671:0x0e16, B:674:0x0e22, B:676:0x0e35, B:678:0x0e3b, B:680:0x0e40, B:682:0x0e57, B:683:0x0e5a, B:664:0x0dda, B:666:0x0de1, B:668:0x0de7, B:670:0x0e10, B:15:0x0058, B:17:0x0060, B:18:0x0062, B:20:0x0066, B:34:0x00da, B:36:0x00de, B:38:0x00e2, B:40:0x00e5, B:41:0x00fc, B:43:0x00ff, B:45:0x0103, B:47:0x010c, B:49:0x0110, B:52:0x0115, B:54:0x011a, B:56:0x011e, B:58:0x0135, B:60:0x013b, B:61:0x013f, B:62:0x0142, B:64:0x0159, B:65:0x015e, B:68:0x0168, B:70:0x017f, B:71:0x0182, B:72:0x0184, B:74:0x0188, B:76:0x018b, B:77:0x01a0, B:79:0x01a4, B:81:0x01aa, B:83:0x01ae, B:86:0x01dc, B:88:0x01e1, B:94:0x020b, B:89:0x01ec, B:91:0x01f4, B:93:0x0200, B:95:0x020f, B:97:0x0215, B:99:0x021b, B:101:0x023f, B:103:0x0243, B:105:0x0247, B:114:0x025c, B:116:0x0260, B:118:0x0264, B:120:0x0268, B:107:0x024b, B:109:0x0251, B:111:0x0255, B:113:0x0259, B:121:0x026d, B:123:0x027e, B:125:0x0284, B:128:0x028e, B:130:0x02a0, B:131:0x02a5, B:133:0x02ab, B:135:0x02b1, B:137:0x02b6, B:138:0x02c9, B:140:0x02cf, B:141:0x02d2, B:143:0x02d8, B:145:0x02dd, B:146:0x03d4, B:148:0x03db, B:150:0x03e1, B:152:0x03f5, B:153:0x03f7, B:155:0x03fb, B:156:0x03fd, B:158:0x0401, B:159:0x0407, B:161:0x040b, B:163:0x040f, B:165:0x0415, B:167:0x0480, B:169:0x0492, B:171:0x0496, B:172:0x0499, B:181:0x04aa, B:183:0x04ae, B:185:0x04b2, B:186:0x04bf, B:188:0x04c3, B:190:0x04c7, B:191:0x04d2, B:193:0x04d6, B:195:0x04e7, B:197:0x04eb, B:198:0x04ee, B:200:0x04f2, B:201:0x04f5, B:203:0x04f9, B:204:0x04fc, B:180:0x04a7, B:205:0x04fe, B:214:0x0511, B:216:0x0515, B:218:0x0519, B:227:0x052a, B:229:0x0530, B:231:0x0534, B:233:0x0538, B:235:0x053c, B:242:0x0555, B:243:0x0558, B:245:0x055e, B:267:0x05bc, B:226:0x0527, B:268:0x05bf, B:270:0x05c5, B:272:0x05c9, B:274:0x05cd, B:276:0x05d1, B:278:0x05d5, B:280:0x05d9, B:282:0x05dd, B:283:0x05e0, B:285:0x05e6, B:287:0x05ea, B:288:0x05ed, B:290:0x05f7, B:293:0x060e, B:295:0x0612, B:297:0x0616, B:299:0x0620, B:300:0x062a, B:302:0x0634, B:311:0x064e, B:313:0x0654, B:315:0x0658, B:317:0x065c, B:319:0x0660, B:321:0x0664, B:322:0x0670, B:324:0x067a, B:326:0x067e, B:328:0x068b, B:330:0x068f, B:331:0x069f, B:333:0x06a3, B:335:0x06a7, B:337:0x06ab, B:340:0x06b7, B:342:0x06bb, B:344:0x06bf, B:345:0x06c9, B:310:0x064b, B:346:0x06cd, B:348:0x06d3, B:350:0x06d7, B:353:0x0705, B:355:0x070a, B:356:0x0715, B:357:0x0718, B:359:0x071d, B:361:0x0724, B:363:0x072a, B:365:0x0732, B:366:0x073e, B:368:0x0747, B:370:0x074b, B:373:0x0750, B:375:0x0761, B:376:0x0766, B:378:0x076b, B:380:0x0772, B:382:0x0778, B:384:0x0782, B:386:0x0786, B:389:0x078b, B:391:0x0791, B:393:0x07a2, B:394:0x07a7, B:397:0x07b1, B:399:0x07b5, B:401:0x07d0, B:403:0x07e7, B:405:0x07ec, B:416:0x0814, B:418:0x0818, B:420:0x081c, B:421:0x081f, B:424:0x082b, B:426:0x082f, B:428:0x0833, B:430:0x0837, B:415:0x0811, B:402:0x07d4, B:213:0x050e, B:431:0x0843, B:433:0x0849, B:434:0x08dd, B:436:0x08e2, B:438:0x08e9, B:439:0x08ec, B:441:0x08f1, B:443:0x08f5, B:445:0x08f9, B:446:0x08fb, B:448:0x0901, B:450:0x0905, B:452:0x0908, B:453:0x0920, B:455:0x0926, B:457:0x092a, B:459:0x092d, B:460:0x0945, B:462:0x094a, B:464:0x094e, B:466:0x0954, B:469:0x0982, B:471:0x0998, B:472:0x099e, B:475:0x09a6, B:478:0x09d4, B:480:0x09ea, B:481:0x09ef, B:483:0x0a00, B:485:0x0a06, B:488:0x0a10, B:490:0x0a26, B:491:0x0a2b, B:493:0x0a30, B:495:0x0a34, B:497:0x0a38, B:498:0x0a3a, B:500:0x0a3e, B:502:0x0a41, B:503:0x0a59, B:505:0x0a5d, B:507:0x0a60, B:508:0x0a78, B:510:0x0a7d, B:526:0x0ac8, B:529:0x0ad4, B:549:0x0b46, B:512:0x0a83, B:514:0x0a87, B:516:0x0a8b, B:518:0x0a8f, B:519:0x0a9b, B:521:0x0aa8, B:523:0x0aac, B:525:0x0ab6, B:550:0x0b4b, B:552:0x0b51, B:554:0x0b58, B:556:0x0b5e, B:557:0x0b6b, B:559:0x0b6f, B:560:0x0b87, B:562:0x0b8e, B:564:0x0b94, B:565:0x0b99, B:567:0x0b9d, B:570:0x0bcc, B:572:0x0bd1, B:574:0x0be6, B:575:0x0beb, B:577:0x0bf0, B:578:0x0bf7, B:580:0x0c04, B:581:0x0c98, B:583:0x0c9e, B:587:0x0cad, B:592:0x0cb6, B:591:0x0cb3, B:593:0x0cc0, B:596:0x0ccc, B:597:0x0cd8, B:599:0x0cdd, B:601:0x0ce1, B:603:0x0ce5, B:604:0x0ce7, B:606:0x0ceb, B:608:0x0cee, B:609:0x0d03, B:611:0x0d07, B:613:0x0d0a, B:614:0x0d22, B:616:0x0d29, B:618:0x0d2f, B:619:0x0d35, B:621:0x0d3b, B:623:0x0d41, B:625:0x0d45, B:627:0x0d56, B:628:0x0d59, B:630:0x0d5f, B:632:0x0d68, B:634:0x0d6c, B:636:0x0d70, B:638:0x0d74, B:640:0x0d78, B:642:0x0d7c, B:644:0x0d80, B:645:0x0d8a, B:646:0x0d97, B:650:0x0da3, B:655:0x0dac, B:654:0x0da9, B:656:0x0db6, B:659:0x0dc2, B:407:0x07f0, B:409:0x07f4, B:411:0x07f8, B:530:0x0ade, B:532:0x0ae2, B:534:0x0ae7, B:536:0x0aeb, B:538:0x0af0, B:540:0x0af6, B:541:0x0b19, B:543:0x0b1d, B:545:0x0b21), top: B:709:0x000c, inners: #0, #8, #12, #20 }] */
        /* JADX WARN: Code duplicated, block: B:673:0x0e20 A[ADDED_TO_REGION] */
        /* JADX WARN: Code duplicated, block: B:682:0x0e57 A[Catch: Exception -> 0x0e7b, TryCatch #13 {Exception -> 0x0e7b, blocks: (B:4:0x000c, B:6:0x0012, B:12:0x0040, B:13:0x0052, B:660:0x0dce, B:662:0x0dd4, B:671:0x0e16, B:674:0x0e22, B:676:0x0e35, B:678:0x0e3b, B:680:0x0e40, B:682:0x0e57, B:683:0x0e5a, B:664:0x0dda, B:666:0x0de1, B:668:0x0de7, B:670:0x0e10, B:15:0x0058, B:17:0x0060, B:18:0x0062, B:20:0x0066, B:34:0x00da, B:36:0x00de, B:38:0x00e2, B:40:0x00e5, B:41:0x00fc, B:43:0x00ff, B:45:0x0103, B:47:0x010c, B:49:0x0110, B:52:0x0115, B:54:0x011a, B:56:0x011e, B:58:0x0135, B:60:0x013b, B:61:0x013f, B:62:0x0142, B:64:0x0159, B:65:0x015e, B:68:0x0168, B:70:0x017f, B:71:0x0182, B:72:0x0184, B:74:0x0188, B:76:0x018b, B:77:0x01a0, B:79:0x01a4, B:81:0x01aa, B:83:0x01ae, B:86:0x01dc, B:88:0x01e1, B:94:0x020b, B:89:0x01ec, B:91:0x01f4, B:93:0x0200, B:95:0x020f, B:97:0x0215, B:99:0x021b, B:101:0x023f, B:103:0x0243, B:105:0x0247, B:114:0x025c, B:116:0x0260, B:118:0x0264, B:120:0x0268, B:107:0x024b, B:109:0x0251, B:111:0x0255, B:113:0x0259, B:121:0x026d, B:123:0x027e, B:125:0x0284, B:128:0x028e, B:130:0x02a0, B:131:0x02a5, B:133:0x02ab, B:135:0x02b1, B:137:0x02b6, B:138:0x02c9, B:140:0x02cf, B:141:0x02d2, B:143:0x02d8, B:145:0x02dd, B:146:0x03d4, B:148:0x03db, B:150:0x03e1, B:152:0x03f5, B:153:0x03f7, B:155:0x03fb, B:156:0x03fd, B:158:0x0401, B:159:0x0407, B:161:0x040b, B:163:0x040f, B:165:0x0415, B:167:0x0480, B:169:0x0492, B:171:0x0496, B:172:0x0499, B:181:0x04aa, B:183:0x04ae, B:185:0x04b2, B:186:0x04bf, B:188:0x04c3, B:190:0x04c7, B:191:0x04d2, B:193:0x04d6, B:195:0x04e7, B:197:0x04eb, B:198:0x04ee, B:200:0x04f2, B:201:0x04f5, B:203:0x04f9, B:204:0x04fc, B:180:0x04a7, B:205:0x04fe, B:214:0x0511, B:216:0x0515, B:218:0x0519, B:227:0x052a, B:229:0x0530, B:231:0x0534, B:233:0x0538, B:235:0x053c, B:242:0x0555, B:243:0x0558, B:245:0x055e, B:267:0x05bc, B:226:0x0527, B:268:0x05bf, B:270:0x05c5, B:272:0x05c9, B:274:0x05cd, B:276:0x05d1, B:278:0x05d5, B:280:0x05d9, B:282:0x05dd, B:283:0x05e0, B:285:0x05e6, B:287:0x05ea, B:288:0x05ed, B:290:0x05f7, B:293:0x060e, B:295:0x0612, B:297:0x0616, B:299:0x0620, B:300:0x062a, B:302:0x0634, B:311:0x064e, B:313:0x0654, B:315:0x0658, B:317:0x065c, B:319:0x0660, B:321:0x0664, B:322:0x0670, B:324:0x067a, B:326:0x067e, B:328:0x068b, B:330:0x068f, B:331:0x069f, B:333:0x06a3, B:335:0x06a7, B:337:0x06ab, B:340:0x06b7, B:342:0x06bb, B:344:0x06bf, B:345:0x06c9, B:310:0x064b, B:346:0x06cd, B:348:0x06d3, B:350:0x06d7, B:353:0x0705, B:355:0x070a, B:356:0x0715, B:357:0x0718, B:359:0x071d, B:361:0x0724, B:363:0x072a, B:365:0x0732, B:366:0x073e, B:368:0x0747, B:370:0x074b, B:373:0x0750, B:375:0x0761, B:376:0x0766, B:378:0x076b, B:380:0x0772, B:382:0x0778, B:384:0x0782, B:386:0x0786, B:389:0x078b, B:391:0x0791, B:393:0x07a2, B:394:0x07a7, B:397:0x07b1, B:399:0x07b5, B:401:0x07d0, B:403:0x07e7, B:405:0x07ec, B:416:0x0814, B:418:0x0818, B:420:0x081c, B:421:0x081f, B:424:0x082b, B:426:0x082f, B:428:0x0833, B:430:0x0837, B:415:0x0811, B:402:0x07d4, B:213:0x050e, B:431:0x0843, B:433:0x0849, B:434:0x08dd, B:436:0x08e2, B:438:0x08e9, B:439:0x08ec, B:441:0x08f1, B:443:0x08f5, B:445:0x08f9, B:446:0x08fb, B:448:0x0901, B:450:0x0905, B:452:0x0908, B:453:0x0920, B:455:0x0926, B:457:0x092a, B:459:0x092d, B:460:0x0945, B:462:0x094a, B:464:0x094e, B:466:0x0954, B:469:0x0982, B:471:0x0998, B:472:0x099e, B:475:0x09a6, B:478:0x09d4, B:480:0x09ea, B:481:0x09ef, B:483:0x0a00, B:485:0x0a06, B:488:0x0a10, B:490:0x0a26, B:491:0x0a2b, B:493:0x0a30, B:495:0x0a34, B:497:0x0a38, B:498:0x0a3a, B:500:0x0a3e, B:502:0x0a41, B:503:0x0a59, B:505:0x0a5d, B:507:0x0a60, B:508:0x0a78, B:510:0x0a7d, B:526:0x0ac8, B:529:0x0ad4, B:549:0x0b46, B:512:0x0a83, B:514:0x0a87, B:516:0x0a8b, B:518:0x0a8f, B:519:0x0a9b, B:521:0x0aa8, B:523:0x0aac, B:525:0x0ab6, B:550:0x0b4b, B:552:0x0b51, B:554:0x0b58, B:556:0x0b5e, B:557:0x0b6b, B:559:0x0b6f, B:560:0x0b87, B:562:0x0b8e, B:564:0x0b94, B:565:0x0b99, B:567:0x0b9d, B:570:0x0bcc, B:572:0x0bd1, B:574:0x0be6, B:575:0x0beb, B:577:0x0bf0, B:578:0x0bf7, B:580:0x0c04, B:581:0x0c98, B:583:0x0c9e, B:587:0x0cad, B:592:0x0cb6, B:591:0x0cb3, B:593:0x0cc0, B:596:0x0ccc, B:597:0x0cd8, B:599:0x0cdd, B:601:0x0ce1, B:603:0x0ce5, B:604:0x0ce7, B:606:0x0ceb, B:608:0x0cee, B:609:0x0d03, B:611:0x0d07, B:613:0x0d0a, B:614:0x0d22, B:616:0x0d29, B:618:0x0d2f, B:619:0x0d35, B:621:0x0d3b, B:623:0x0d41, B:625:0x0d45, B:627:0x0d56, B:628:0x0d59, B:630:0x0d5f, B:632:0x0d68, B:634:0x0d6c, B:636:0x0d70, B:638:0x0d74, B:640:0x0d78, B:642:0x0d7c, B:644:0x0d80, B:645:0x0d8a, B:646:0x0d97, B:650:0x0da3, B:655:0x0dac, B:654:0x0da9, B:656:0x0db6, B:659:0x0dc2, B:407:0x07f0, B:409:0x07f4, B:411:0x07f8, B:530:0x0ade, B:532:0x0ae2, B:534:0x0ae7, B:536:0x0aeb, B:538:0x0af0, B:540:0x0af6, B:541:0x0b19, B:543:0x0b1d, B:545:0x0b21), top: B:709:0x000c, inners: #0, #8, #12, #20 }] */
        /* JADX WARN: Code duplicated, block: B:688:0x0e71 A[Catch: Exception -> 0x0e80, TryCatch #11 {Exception -> 0x0e80, blocks: (B:686:0x0e60, B:688:0x0e71, B:690:0x0e77), top: B:705:0x0e60 }] */
        /* JADX WARN: Code duplicated, block: B:705:0x0e60 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        @Override // java.lang.Runnable
        public void run() {
            a2 a2Var;
            com.e39.ak.e39ibus.app.j2.b bVar;
            int[] iArrI = o1.i(this.f4373b);
            if (iArrI.length > 4) {
                try {
                    if (o1.R(iArrI) && iArrI.length == iArrI[1] + 2) {
                        Fragment fragmentH0 = null;
                        try {
                            fragmentH0 = x2.h0.h0(d.a.a.a.a(3269301644636127525L) + x2.e0.getCurrentItem());
                        } catch (Error | Exception unused) {
                        }
                        switch (iArrI[0]) {
                            case 0:
                                if (iArrI[2] == 63 && iArrI[3] == 160) {
                                    if (iArrI[1] == 3) {
                                        com.e39.ak.e39ibus.app.b1.b.f4798a = true;
                                    }
                                    if (c1.d0 && iArrI.length > 18) {
                                        Intent intent = new Intent(c1.k0);
                                        intent.putExtra(c1.m0, iArrI);
                                        b.o.a.a.b(MainActivity.this).d(intent);
                                    }
                                    if (o1.K1 && iArrI.length < 18) {
                                        Intent intent2 = new Intent(c1.k0);
                                        intent2.putExtra(c1.l0, iArrI);
                                        b.o.a.a.b(MainActivity.this).d(intent2);
                                        o1.K1 = false;
                                    }
                                }
                                if (iArrI[2] == 191) {
                                    if (iArrI[3] == 114) {
                                        o1.q(iArrI[4]);
                                    }
                                    if (iArrI[3] == 118 && iArrI[4] == 2 && o1.l5 && o1.s2.contains(d.a.a.a.a(3269309199483601189L))) {
                                        o1.s1();
                                    }
                                    if (iArrI[3] == 122) {
                                        o1.w1 = 3;
                                        o1.K0(iArrI);
                                        if (!o1.g5 && !o1.R4 && !o1.S2 && o1.L0 == 0 && !o1.a1 && o1.l5) {
                                            if (o1.U4) {
                                                o1.T4 = true;
                                                new o1.o().start();
                                            }
                                            new Thread(new k()).start();
                                        }
                                        if (x2.e0.getCurrentItem() == 0 && fragmentH0 != null) {
                                            try {
                                                Thread.sleep(20L);
                                            } catch (InterruptedException e2) {
                                                e2.printStackTrace();
                                            }
                                            MainActivity.this.runOnUiThread(new m());
                                        }
                                        if (x2.e0.getCurrentItem() == x2.g0 && fragmentH0 != null) {
                                            MainActivity.this.runOnUiThread(new n());
                                        }
                                    }
                                }
                                if ((iArrI[0] != 128 || iArrI[0] == 91) && (iArrI[2] == 192 || iArrI[2] == 231)) {
                                    Intent intent3 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent3.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent3);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0 && fragmentH0 != null && (Objects.equals(o1.a(iArrI), d.a.a.a.a(3269307524446355749L)) || (iArrI[3] == 42 && iArrI[4] == 0))) {
                                    bVar = (com.e39.ak.e39ibus.app.j2.b) x2.h0.h0(MainActivity.t0(R.id.viewpager, x2.j0));
                                    if (bVar.f0()) {
                                        bVar.U1(iArrI);
                                    }
                                }
                                if (iArrI[3] == 42) {
                                    try {
                                        a2Var = (a2) MainActivity.this.z().g0(R.id.container);
                                        if (a2Var == null && a2Var.f0()) {
                                            a2Var.T1(iArrI);
                                            break;
                                        }
                                    } catch (Exception unused2) {
                                        return;
                                    }
                                }
                                break;
                            case 8:
                                if (iArrI[3] == 124) {
                                    o1.k1(iArrI);
                                    if (x2.e0.getCurrentItem() == 0 && fragmentH0 != null) {
                                        try {
                                            Thread.sleep(20L);
                                        } catch (InterruptedException e3) {
                                            e3.printStackTrace();
                                        }
                                        MainActivity.this.runOnUiThread(new o());
                                    }
                                    if (x2.e0.getCurrentItem() == x2.g0 && fragmentH0 != null) {
                                        MainActivity.this.runOnUiThread(new p());
                                    }
                                }
                                if (iArrI[0] != 128) {
                                    Intent intent4 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent4.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent4);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    Intent intent5 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent5.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent5);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    bVar = (com.e39.ak.e39ibus.app.j2.b) x2.h0.h0(MainActivity.t0(R.id.viewpager, x2.j0));
                                    if (bVar.f0()) {
                                        bVar.U1(iArrI);
                                    }
                                }
                                if (iArrI[3] == 42) {
                                    a2Var = (a2) MainActivity.this.z().g0(R.id.container);
                                    if (a2Var == null) {
                                    }
                                }
                                break;
                            case 24:
                                MainActivity.this.O.n();
                                if (iArrI[3] == 57) {
                                    Intent intent6 = new Intent(d.a.a.a.a(3269309160828895525L));
                                    MainActivity.this.O.d(iArrI[5]);
                                    String strA = d.a.a.a.a(3269308989030203685L);
                                    x0 x0Var = MainActivity.this.O;
                                    intent6.putExtra(strA, x0.f6234a);
                                    intent6.putExtra(d.a.a.a.a(3269308946080530725L), MainActivity.this.O.f6236c);
                                    MainActivity.this.O.b(iArrI[7]);
                                    intent6.putExtra(d.a.a.a.a(3269308873066086693L), MainActivity.this.O.f6240g);
                                    MainActivity.this.O.c(iArrI[9], iArrI[10]);
                                    intent6.putExtra(d.a.a.a.a(3269308834411381029L), MainActivity.this.O.f6238e);
                                    intent6.putExtra(d.a.a.a.a(3269308795756675365L), MainActivity.this.O.f6239f);
                                    b.o.a.a.b(MainActivity.this).d(intent6);
                                }
                                if (iArrI[0] != 128) {
                                    Intent intent7 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent7.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent7);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    Intent intent8 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent8.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent8);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    bVar = (com.e39.ak.e39ibus.app.j2.b) x2.h0.h0(MainActivity.t0(R.id.viewpager, x2.j0));
                                    if (bVar.f0()) {
                                        bVar.U1(iArrI);
                                    }
                                }
                                if (iArrI[3] == 42) {
                                    a2Var = (a2) MainActivity.this.z().g0(R.id.container);
                                    if (a2Var == null) {
                                    }
                                }
                                break;
                            case 48:
                                if (z2.d0 != null) {
                                    Fragment fragmentH1 = z2.e0.h0(d.a.a.a.a(3269307086359691557L) + z2.d0.getCurrentItem());
                                    if (z2.d0.getCurrentItem() == 2 && fragmentH1 != null && iArrI.length > 8) {
                                        com.e39.ak.e39ibus.app.r1.a aVar = (com.e39.ak.e39ibus.app.r1.a) z2.e0.h0(MainActivity.t0(R.id.viewpager, 2));
                                        if (aVar.f0()) {
                                            aVar.X1(iArrI);
                                        }
                                    }
                                } else if (iArrI.length > 8) {
                                    com.e39.ak.e39ibus.app.r1.a.Y1(iArrI, MainActivity.y);
                                }
                                if (iArrI[0] != 128) {
                                    Intent intent9 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent9.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent9);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    Intent intent10 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent10.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent10);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    bVar = (com.e39.ak.e39ibus.app.j2.b) x2.h0.h0(MainActivity.t0(R.id.viewpager, x2.j0));
                                    if (bVar.f0()) {
                                        bVar.U1(iArrI);
                                    }
                                }
                                if (iArrI[3] == 42) {
                                    a2Var = (a2) MainActivity.this.z().g0(R.id.container);
                                    if (a2Var == null) {
                                    }
                                }
                                break;
                            case 68:
                                if (iArrI[2] == 191 && iArrI[3] == 116) {
                                    o1.h(iArrI);
                                }
                                if (iArrI[0] != 128) {
                                    Intent intent11 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent11.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent11);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    Intent intent12 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent12.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent12);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    bVar = (com.e39.ak.e39ibus.app.j2.b) x2.h0.h0(MainActivity.t0(R.id.viewpager, x2.j0));
                                    if (bVar.f0()) {
                                        bVar.U1(iArrI);
                                    }
                                }
                                if (iArrI[3] == 42) {
                                    a2Var = (a2) MainActivity.this.z().g0(R.id.container);
                                    if (a2Var == null) {
                                    }
                                }
                                break;
                            case 80:
                                if (o1.t0() && iArrI[2] == 106 && iArrI[3] == 50) {
                                    MainActivity.this.runOnUiThread(new q(iArrI[4]));
                                }
                                if (o1.A5) {
                                    y1 y1Var = new y1(MainActivity.this.getApplicationContext());
                                    y1Var.c(y1Var.b(iArrI), MainActivity.this.O);
                                }
                                if (iArrI[0] != 128) {
                                    Intent intent13 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent13.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent13);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    Intent intent14 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent14.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent14);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    bVar = (com.e39.ak.e39ibus.app.j2.b) x2.h0.h0(MainActivity.t0(R.id.viewpager, x2.j0));
                                    if (bVar.f0()) {
                                        bVar.U1(iArrI);
                                    }
                                }
                                if (iArrI[3] == 42) {
                                    a2Var = (a2) MainActivity.this.z().g0(R.id.container);
                                    if (a2Var == null) {
                                    }
                                }
                                break;
                            case 96:
                                if (iArrI[2] == 63 && iArrI[3] == 160) {
                                    if (iArrI[1] == 3) {
                                        m2.f5475a = true;
                                    }
                                    if (o1.J1 && iArrI.length > 18) {
                                        Intent intent15 = new Intent(c1.n0);
                                        intent15.putExtra(c1.p0, iArrI);
                                        b.o.a.a.b(MainActivity.this).d(intent15);
                                        o1.J1 = false;
                                    }
                                    if (o1.G1 && iArrI.length < 18) {
                                        Intent intent16 = new Intent(c1.n0);
                                        intent16.putExtra(c1.o0, iArrI);
                                        b.o.a.a.b(MainActivity.this).d(intent16);
                                        o1.G1 = false;
                                    }
                                }
                                if (iArrI[3] == 7 || iArrI[3] == 90) {
                                    if (!com.e39.ak.e39ibus.app.j2.e.e0 && (o1.e1 || o1.M4)) {
                                        com.e39.ak.e39ibus.app.j2.e.e0 = true;
                                        com.e39.ak.e39ibus.app.j2.e.d0 = true;
                                        new com.e39.ak.e39ibus.app.j2.e.m().start();
                                    }
                                    if (o1.S3 + 10000 < System.currentTimeMillis() && o1.U0 && x2.e0.getCurrentItem() != x2.g0) {
                                        MainActivity.this.runOnUiThread(new j(fragmentH0));
                                        o1.x1 = true;
                                        o1.S3 = System.currentTimeMillis();
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.g0 && fragmentH0 != null) {
                                    MainActivity.this.runOnUiThread(new l(iArrI));
                                }
                                try {
                                    if (o1.M4 && iArrI[2] == 63 && iArrI[3] == 160 && iArrI.length > 13 && o1.f0()) {
                                        Intent intent17 = new Intent(d.a.a.a.a(3269308611073081637L));
                                        intent17.putExtra(d.a.a.a.a(3269308456454258981L), iArrI);
                                        b.o.a.a.b(MainActivity.this).d(intent17);
                                    }
                                    if (com.e39.ak.e39ibus.app.j2.e.e0 && o1.e1) {
                                        String[] strArrC2 = com.e39.ak.e39ibus.app.j2.e.c2(iArrI);
                                        o1.p(strArrC2[1], strArrC2[0], Integer.valueOf(strArrC2[2]).intValue(), Integer.valueOf(strArrC2[3]).intValue());
                                    }
                                } catch (Exception e4) {
                                    e4.printStackTrace();
                                }
                                if (iArrI[0] != 128) {
                                    Intent intent18 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent18.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent18);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    Intent intent19 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent19.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent19);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    bVar = (com.e39.ak.e39ibus.app.j2.b) x2.h0.h0(MainActivity.t0(R.id.viewpager, x2.j0));
                                    if (bVar.f0()) {
                                        bVar.U1(iArrI);
                                    }
                                }
                                if (iArrI[3] == 42) {
                                    a2Var = (a2) MainActivity.this.z().g0(R.id.container);
                                    if (a2Var == null) {
                                    }
                                }
                                break;
                            case 104:
                                if (Objects.equals(o1.d0, d.a.a.a.a(3269309208073535781L)) && iArrI[3] == 35 && x2.e0.getCurrentItem() == 0 && fragmentH0 != null) {
                                    com.e39.ak.e39ibus.app.j2.a aVar2 = (com.e39.ak.e39ibus.app.j2.a) x2.h0.h0(MainActivity.t0(R.id.viewpager, 0));
                                    if (aVar2.f0()) {
                                        aVar2.Z1(iArrI);
                                    }
                                }
                                if (iArrI[0] != 128) {
                                    Intent intent110 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent110.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent110);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    Intent intent111 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent111.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent111);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    bVar = (com.e39.ak.e39ibus.app.j2.b) x2.h0.h0(MainActivity.t0(R.id.viewpager, x2.j0));
                                    if (bVar.f0()) {
                                        bVar.U1(iArrI);
                                    }
                                }
                                if (iArrI[3] == 42) {
                                    a2Var = (a2) MainActivity.this.z().g0(R.id.container);
                                    if (a2Var == null) {
                                    }
                                }
                                break;
                            case 106:
                                if (iArrI[3] == 2) {
                                    com.e39.ak.e39ibus.app.f1.a.u = true;
                                    if (iArrI[4] == 1) {
                                        com.e39.ak.e39ibus.app.f1.a.a();
                                    }
                                }
                                if (iArrI[2] == 63 && iArrI[3] == 160) {
                                    if (iArrI[1] == 3) {
                                        com.e39.ak.e39ibus.app.b1.f.f4856g = true;
                                    }
                                    if (o1.q0() && o1.I1 && iArrI.length > 18) {
                                        Intent intent20 = new Intent(c1.e0);
                                        intent20.putExtra(c1.f0, iArrI);
                                        b.o.a.a.b(MainActivity.this).d(intent20);
                                        o1.I1 = false;
                                    }
                                    if (o1.o0() && o1.u && iArrI.length < 18) {
                                        Intent intent21 = new Intent(c1.e0);
                                        intent21.putExtra(c1.g0, iArrI);
                                        b.o.a.a.b(MainActivity.this).d(intent21);
                                        o1.u = false;
                                    }
                                    if (iArrI[1] == 7 && com.e39.ak.e39ibus.app.f1.a.f5063i && o1.m0()) {
                                        Fragment fragmentH2 = y2.f0.h0(d.a.a.a.a(3269308452159291685L) + y2.d0.getCurrentItem());
                                        if (y2.d0.getCurrentItem() == 0 && fragmentH2 != null) {
                                            com.e39.ak.e39ibus.app.f1.b.a aVar3 = (com.e39.ak.e39ibus.app.f1.b.a) y2.f0.h0(MainActivity.t0(R.id.viewpager, 0));
                                            if (aVar3.f0()) {
                                                aVar3.b2(iArrI[4]);
                                            }
                                        }
                                    }
                                }
                                if (iArrI[3] == 53 && fragmentH0 == null) {
                                    Fragment fragmentH3 = y2.f0.h0(d.a.a.a.a(3269308327605240101L) + y2.d0.getCurrentItem());
                                    if (y2.d0.getCurrentItem() == 0 && fragmentH3 != null) {
                                        com.e39.ak.e39ibus.app.f1.b.a aVar4 = (com.e39.ak.e39ibus.app.f1.b.a) y2.f0.h0(MainActivity.t0(R.id.viewpager, 0));
                                        if (aVar4.f0()) {
                                            aVar4.W1(iArrI);
                                        }
                                    }
                                }
                                if (iArrI[0] != 128) {
                                    Intent intent112 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent112.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent112);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    Intent intent113 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent113.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent113);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    bVar = (com.e39.ak.e39ibus.app.j2.b) x2.h0.h0(MainActivity.t0(R.id.viewpager, x2.j0));
                                    if (bVar.f0()) {
                                        bVar.U1(iArrI);
                                    }
                                }
                                if (iArrI[3] == 42) {
                                    a2Var = (a2) MainActivity.this.z().g0(R.id.container);
                                    if (a2Var == null) {
                                    }
                                }
                                break;
                            case 118:
                                if (iArrI[3] == 57) {
                                    Intent intent22 = new Intent(d.a.a.a.a(3269309835138760997L));
                                    MainActivity.this.O.d(iArrI[5]);
                                    String strA2 = d.a.a.a.a(3269309663340069157L);
                                    x0 x0Var2 = MainActivity.this.O;
                                    intent22.putExtra(strA2, x0.f6234a);
                                    intent22.putExtra(d.a.a.a.a(3269309620390396197L), MainActivity.this.O.f6236c);
                                    MainActivity.this.O.b(iArrI[7]);
                                    intent22.putExtra(d.a.a.a.a(3269309564555821349L), MainActivity.this.O.f6240g);
                                    MainActivity.this.O.c(iArrI[9], iArrI[10]);
                                    intent22.putExtra(d.a.a.a.a(3269309508721246501L), MainActivity.this.O.f6238e);
                                    intent22.putExtra(d.a.a.a.a(3269309452886671653L), MainActivity.this.O.f6239f);
                                    b.o.a.a.b(MainActivity.this).d(intent22);
                                }
                                if (iArrI[0] != 128) {
                                    Intent intent114 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent114.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent114);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    Intent intent115 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent115.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent115);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    bVar = (com.e39.ak.e39ibus.app.j2.b) x2.h0.h0(MainActivity.t0(R.id.viewpager, x2.j0));
                                    if (bVar.f0()) {
                                        bVar.U1(iArrI);
                                    }
                                }
                                if (iArrI[3] == 42) {
                                    a2Var = (a2) MainActivity.this.z().g0(R.id.container);
                                    if (a2Var == null) {
                                    }
                                }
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
                                        o1.M0 = System.currentTimeMillis();
                                    }
                                    if (o1.L0 == 0 && !o1.R4 && o1.a3 > o1.L0) {
                                        Log.i(d.a.a.a.a(3269307923878314277L), d.a.a.a.a(3269307902403477797L) + String.valueOf(o1.S2) + d.a.a.a.a(3269307846568902949L) + String.valueOf(MainActivity.y.getBoolean(MainActivity.this.getString(R.string.key_automatic_open), false)) + d.a.a.a.a(3269307769259491621L) + String.valueOf(o1.R2));
                                        Thread.sleep(200L);
                                        if (!o1.R2 && MainActivity.y.getBoolean(MainActivity.this.getString(R.string.key_automatic_open), false) && !o1.S2) {
                                            o1.o();
                                        }
                                        if (o1.z5) {
                                            try {
                                                o1.s(o1.y5);
                                            } catch (Error | Exception e5) {
                                                e5.printStackTrace();
                                            }
                                        }
                                        if (o1.Y4 && o1.a3 != 0) {
                                            new Thread(new t()).start();
                                        }
                                        if (o1.U4 && !o1.l5) {
                                            o1.T4 = false;
                                            new o1.m().start();
                                        }
                                        if (o1.l5 && o1.s2.contains(d.a.a.a.a(3269307730604785957L)) && o1.a1) {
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
                                    } catch (Error | Exception e6) {
                                        e6.printStackTrace();
                                    }
                                }
                                if (o1.L0 > 0 && !o1.R4) {
                                    if (o1.t5) {
                                        try {
                                            o1.N5.cancel();
                                        } catch (Error | Exception e7) {
                                            e7.printStackTrace();
                                        }
                                    }
                                    if (o1.o0() && o1.L0 == 3 && com.e39.ak.e39ibus.app.f1.a.f5055a && !com.e39.ak.e39ibus.app.f1.a.f5056b) {
                                        com.e39.ak.e39ibus.app.f1.a.f5056b = true;
                                        try {
                                            new Timer().schedule(new a(), com.e39.ak.e39ibus.app.f1.a.s * 1000);
                                        } catch (Error | Exception e8) {
                                            e8.printStackTrace();
                                        }
                                    }
                                    if (o1.b0() && !o1.a1) {
                                        try {
                                            if (!Objects.equals(o1.l2, d.a.a.a.a(3269307704834982181L)) && o1.m2 != 0) {
                                                UsbService.w(o1.j(d.a.a.a.a(3269307700540014885L), 0, true), true);
                                                o1.l1(o1.z1(0, true), true);
                                            }
                                            if (!com.e39.ak.e39ibus.app.j2.a.J0) {
                                                com.e39.ak.e39ibus.app.j2.a.W2();
                                            }
                                            if (!com.e39.ak.e39ibus.app.j2.a.L0) {
                                                com.e39.ak.e39ibus.app.j2.a.V2();
                                            }
                                            if (o1.r0()) {
                                                new Timer().schedule(new b(), com.e39.ak.e39ibus.app.f1.a.s * 1000);
                                            }
                                            o1.a1 = true;
                                        } catch (Error | Exception e9) {
                                            e9.printStackTrace();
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
                                    o1.L0(iArrI, MainActivity.this.getApplicationContext());
                                    if (o1.L3) {
                                        try {
                                            MainActivity.this.runOnUiThread(new c());
                                            break;
                                        } catch (Exception unused3) {
                                        }
                                    }
                                    if (o1.R0 && o1.n1 && x2.e0.getCurrentItem() != x2.g0) {
                                        MainActivity.this.runOnUiThread(new d(fragmentH0));
                                    }
                                    if (x2.e0.getCurrentItem() == x2.g0 || x2.e0.getCurrentItem() == 0) {
                                        try {
                                            MainActivity.this.runOnUiThread(new e());
                                        } catch (Error | Exception e10) {
                                            e10.printStackTrace();
                                        }
                                    }
                                    if (o1.Q0 == 'R' && o1.J3) {
                                        if (!com.e39.ak.e39ibus.app.j2.e.e0 && (o1.e1 || o1.M4)) {
                                            com.e39.ak.e39ibus.app.j2.e.e0 = true;
                                            com.e39.ak.e39ibus.app.j2.e.d0 = true;
                                            new com.e39.ak.e39ibus.app.j2.e.m().start();
                                        }
                                        if (x2.e0.getCurrentItem() != x2.g0 && o1.U0 && o1.S3 + 10000 < System.currentTimeMillis() && !o1.P0) {
                                            o1.S3 = System.currentTimeMillis();
                                            MainActivity.this.runOnUiThread(new f(fragmentH0));
                                        }
                                    }
                                    if (o1.I3 == 'R' && o1.J3 && o1.Q0 != 'R' && x2.e0.getCurrentItem() == x2.g0 && fragmentH0 != null && o1.R3 && o1.x1) {
                                        MainActivity.this.runOnUiThread(new g());
                                    }
                                    o1.I3 = o1.Q0;
                                }
                                if (iArrI[3] == 21) {
                                    if (z2.d0 != null) {
                                        Fragment fragmentH4 = z2.e0.h0(d.a.a.a.a(3269307713424916773L) + z2.d0.getCurrentItem());
                                        if (z2.d0.getCurrentItem() == 0 && fragmentH4 != null && iArrI.length > 8) {
                                            MainActivity.this.runOnUiThread(new h(iArrI));
                                        }
                                    } else {
                                        o1.U(iArrI);
                                    }
                                }
                                if (iArrI[1] == 5 && iArrI[2] == 191 && iArrI[3] == 24) {
                                    int[] iArrH0 = o1.H0(iArrI);
                                    if (o1.P5) {
                                        o1.r(iArrH0[0], MainActivity.this.n0);
                                    }
                                    o1.K4 = iArrH0[0];
                                    if (!d2.f4965b && ((!com.e39.ak.e39ibus.app.j2.e.e0 || !o1.e1) && Objects.equals(com.e39.ak.e39ibus.app.j2.a.M0, d.a.a.a.a(3269308688382492965L)))) {
                                        o1.v(o1.K4);
                                    }
                                }
                                if (iArrI[1] == 6 && iArrI[2] == 191 && iArrI[3] == 25) {
                                    o1.b1 = o1.E0(iArrI);
                                    if (!d2.f4965b && ((!com.e39.ak.e39ibus.app.j2.e.e0 || !o1.e1) && o1.e0() && Objects.equals(com.e39.ak.e39ibus.app.j2.a.M0, d.a.a.a.a(3269308645432820005L)))) {
                                        o1.d(o1.b1);
                                    }
                                }
                                if (x2.e0.getCurrentItem() != 0 || fragmentH0 == null || o1.s) {
                                    MainActivity mainActivity = MainActivity.this;
                                    String strA3 = o1.a(iArrI);
                                    MainActivity mainActivity2 = MainActivity.this;
                                    mainActivity.C0(strA3, iArrI, mainActivity2.q0(mainActivity2.getApplicationContext()));
                                } else {
                                    MainActivity.this.z();
                                    com.e39.ak.e39ibus.app.j2.a aVar5 = (com.e39.ak.e39ibus.app.j2.a) x2.h0.h0(MainActivity.t0(R.id.viewpager, 0));
                                    if (aVar5.f0()) {
                                        aVar5.V1(iArrI);
                                    }
                                }
                                if (o1.L0 < 2 || o1.S >= 20) {
                                    try {
                                        if (o1.v && o1.w) {
                                            MainActivity.this.n0.f(MainActivity.this.n0.d());
                                            o1.w = false;
                                        }
                                    } catch (Exception e11) {
                                        e11.printStackTrace();
                                    }
                                    if (o1.e1 && com.e39.ak.e39ibus.app.j2.e.e0) {
                                        com.e39.ak.e39ibus.app.j2.e.e0 = false;
                                    }
                                    if (x2.e0.getCurrentItem() == x2.g0 && fragmentH0 != null && o1.U0 && !o1.P0 && o1.x1) {
                                        MainActivity.this.runOnUiThread(new i());
                                    }
                                }
                                if (iArrI[0] != 128) {
                                    Intent intent116 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent116.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent116);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    Intent intent117 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent117.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent117);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    bVar = (com.e39.ak.e39ibus.app.j2.b) x2.h0.h0(MainActivity.t0(R.id.viewpager, x2.j0));
                                    if (bVar.f0()) {
                                        bVar.U1(iArrI);
                                    }
                                }
                                if (iArrI[3] == 42) {
                                    a2Var = (a2) MainActivity.this.z().g0(R.id.container);
                                    if (a2Var == null) {
                                    }
                                }
                                break;
                            case 170:
                                if (iArrI[2] == 171) {
                                    v1.h0 = true;
                                    if (iArrI[3] == 2 && iArrI[4] == 0) {
                                        MainActivity.this.sendBroadcast(new Intent(d.a.a.a.a(3269306961805639973L)));
                                    }
                                    if (iArrI[3] == 204) {
                                        o1.B0(iArrI);
                                    }
                                    if (iArrI[3] == 224 && iArrI.length > 19) {
                                        int i2 = (iArrI[4] * 256) + iArrI[5];
                                        int i3 = (iArrI[6] * 256) + iArrI[7];
                                        int i4 = (iArrI[8] * 256) + iArrI[9];
                                        int i5 = (iArrI[10] * 256) + iArrI[11];
                                        int i6 = (iArrI[12] * 256) + iArrI[13];
                                        int i7 = (iArrI[14] * 256) + iArrI[15];
                                        long j2 = (iArrI[16] * 256 * 256 * 256) + (iArrI[17] * 256 * 256) + (iArrI[18] * 256) + iArrI[19];
                                        Log.e(d.a.a.a.a(3269306858726424869L), d.a.a.a.a(3269306832956621093L) + String.valueOf(i2) + d.a.a.a.a(3269306772827078949L) + String.valueOf(i3) + d.a.a.a.a(3269306738467340581L) + String.valueOf(i4) + d.a.a.a.a(3269306674042831141L) + String.valueOf(i5) + d.a.a.a.a(3269306626798190885L) + String.valueOf(i6) + d.a.a.a.a(3269306592438452517L) + String.valueOf(i7) + d.a.a.a.a(3269307644705440037L) + String.valueOf(j2));
                                    }
                                }
                                if (iArrI[0] != 128) {
                                    Intent intent118 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent118.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent118);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    Intent intent119 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent119.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent119);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    bVar = (com.e39.ak.e39ibus.app.j2.b) x2.h0.h0(MainActivity.t0(R.id.viewpager, x2.j0));
                                    if (bVar.f0()) {
                                        bVar.U1(iArrI);
                                    }
                                }
                                if (iArrI[3] == 42) {
                                    a2Var = (a2) MainActivity.this.z().g0(R.id.container);
                                    if (a2Var == null) {
                                    }
                                }
                                break;
                            case 200:
                                if (Objects.equals(o1.d0, d.a.a.a.a(3269309427116867877L)) && iArrI[3] == 35 && x2.e0.getCurrentItem() == 0 && fragmentH0 != null) {
                                    com.e39.ak.e39ibus.app.j2.a aVar6 = (com.e39.ak.e39ibus.app.j2.a) x2.h0.h0(MainActivity.t0(R.id.viewpager, 0));
                                    if (aVar6.f0()) {
                                        aVar6.c2(iArrI);
                                    }
                                }
                                if (iArrI[0] != 128) {
                                    Intent intent1110 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent1110.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent1110);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    Intent intent1111 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent1111.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent1111);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    bVar = (com.e39.ak.e39ibus.app.j2.b) x2.h0.h0(MainActivity.t0(R.id.viewpager, x2.j0));
                                    if (bVar.f0()) {
                                        bVar.U1(iArrI);
                                    }
                                }
                                if (iArrI[3] == 42) {
                                    a2Var = (a2) MainActivity.this.z().g0(R.id.container);
                                    if (a2Var == null) {
                                    }
                                }
                                break;
                            case 208:
                                if (Arrays.equals(iArrI, o1.x2)) {
                                    com.e39.ak.e39ibus.app.b1.c.f4810a = true;
                                }
                                if (iArrI[2] == 63 && iArrI[3] == 160) {
                                    try {
                                        Fragment fragmentH5 = z2.e0.h0(d.a.a.a.a(3269309397052096805L) + z2.d0.getCurrentItem());
                                        int i8 = MainActivity.y.getString(MainActivity.this.getString(R.string.Key_BMWModel), d.a.a.a.a(3269308172986417445L)).equals(d.a.a.a.a(3269308155806548261L)) ? 2 : 3;
                                        if (z2.d0.getCurrentItem() == i8 && fragmentH5 != null && iArrI.length > 20) {
                                            com.e39.ak.e39ibus.app.r1.d dVar = (com.e39.ak.e39ibus.app.r1.d) z2.e0.h0(MainActivity.t0(R.id.viewpager, i8));
                                            if (dVar.f0()) {
                                                dVar.X1(iArrI);
                                            }
                                        }
                                        break;
                                    } catch (Exception unused4) {
                                    }
                                    if (i1.f5171b && o1.H1 && iArrI.length < 18) {
                                        Intent intent23 = new Intent(c1.h0);
                                        intent23.putExtra(c1.i0, iArrI);
                                        b.o.a.a.b(MainActivity.this).d(intent23);
                                        o1.H1 = false;
                                    }
                                    if (iArrI.length > 20 && com.e39.ak.e39ibus.app.j2.a.I0) {
                                        o1.w1 = 10;
                                        o1.l(iArrI);
                                        if (!d2.f4965b && (!com.e39.ak.e39ibus.app.j2.e.e0 || !o1.e1)) {
                                            if (iArrI.length > 26 && !o1.O0) {
                                                o1.c1 = o1.B0(iArrI);
                                                if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.M0, d.a.a.a.a(3269308138626679077L))) {
                                                    int i9 = o1.c1;
                                                    if (i9 != -500) {
                                                        o1.n(i9);
                                                    } else {
                                                        o1.n(0);
                                                    }
                                                }
                                            }
                                            o1.d1 = o1.C0(iArrI);
                                            if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.M0, d.a.a.a.a(3269308104266940709L))) {
                                                o1.B(o1.d1);
                                            }
                                        }
                                        if (x2.e0.getCurrentItem() == 0 && fragmentH0 != null) {
                                            MainActivity.this.z();
                                            com.e39.ak.e39ibus.app.j2.a aVar7 = (com.e39.ak.e39ibus.app.j2.a) x2.h0.h0(MainActivity.t0(R.id.viewpager, 0));
                                            if (aVar7.f0()) {
                                                aVar7.X1(iArrI);
                                            }
                                        }
                                        com.e39.ak.e39ibus.app.j2.a.I0 = false;
                                    }
                                    if (c1.c0 && iArrI.length > 18) {
                                        Intent intent24 = new Intent(c1.h0);
                                        intent24.putExtra(c1.j0, iArrI);
                                        b.o.a.a.b(MainActivity.this).d(intent24);
                                    }
                                }
                                if (iArrI[2] == 128 && iArrI[3] == 84) {
                                    if (z2.d0 != null) {
                                        Fragment fragmentH6 = z2.e0.h0(d.a.a.a.a(3269308069907202341L) + z2.d0.getCurrentItem());
                                        if (z2.d0.getCurrentItem() == 0 && fragmentH6 != null && iArrI.length > 8) {
                                            MainActivity.this.runOnUiThread(new r(iArrI));
                                        }
                                    } else {
                                        String[] strArrI0 = o1.I0(iArrI);
                                        if (com.e39.ak.e39ibus.app.j2.a.K0) {
                                            com.e39.ak.e39ibus.app.j2.a.K0 = false;
                                            if (!Objects.equals(strArrI0[0], o1.Q)) {
                                                o1.R = d.a.a.a.a(3269307928173281573L);
                                            }
                                        }
                                    }
                                    o1.w1 = 34;
                                }
                                if (iArrI[2] == 191 && iArrI[3] == 91) {
                                    o1.w1 = 40;
                                    o1.n.d(iArrI[4]);
                                    o1.n.a(iArrI[6]);
                                    MainActivity.this.runOnUiThread(new s());
                                    o1.k(iArrI[4]);
                                    if ((o1.e3 || o1.d3 || o1.i3 || o1.j3) && o1.L0 >= o1.H2 && !o1.n.f5554d && !o1.k3) {
                                        o1.f();
                                    }
                                    if ((o1.n.f5555e || o1.n.f5554d) && o1.k3) {
                                        o1.e();
                                    }
                                }
                                if (iArrI[0] != 128) {
                                    Intent intent1112 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent1112.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent1112);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    Intent intent1113 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent1113.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent1113);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    bVar = (com.e39.ak.e39ibus.app.j2.b) x2.h0.h0(MainActivity.t0(R.id.viewpager, x2.j0));
                                    if (bVar.f0()) {
                                        bVar.U1(iArrI);
                                    }
                                }
                                if (iArrI[3] == 42) {
                                    a2Var = (a2) MainActivity.this.z().g0(R.id.container);
                                    if (a2Var == null) {
                                    }
                                }
                                break;
                            default:
                                if (iArrI[0] != 128) {
                                    Intent intent1114 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent1114.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent1114);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                } else {
                                    Intent intent1115 = new Intent(d.a.a.a.a(3269307597460799781L));
                                    intent1115.putExtra(d.a.a.a.a(3269307575985963301L), iArrI);
                                    b.o.a.a.b(MainActivity.this).d(intent1115);
                                    if (iArrI[3] == 33) {
                                        b2.b(iArrI[0]);
                                    }
                                }
                                if (x2.e0.getCurrentItem() == x2.j0) {
                                    bVar = (com.e39.ak.e39ibus.app.j2.b) x2.h0.h0(MainActivity.t0(R.id.viewpager, x2.j0));
                                    if (bVar.f0()) {
                                        bVar.U1(iArrI);
                                    }
                                }
                                if (iArrI[3] == 42) {
                                    a2Var = (a2) MainActivity.this.z().g0(R.id.container);
                                    if (a2Var == null) {
                                    }
                                }
                                break;
                        }
                    }
                } catch (Exception e12) {
                    e12.printStackTrace();
                }
            }
        }
    }

    class c implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ CheckBox f4402b;

        c(CheckBox checkBox) {
            this.f4402b = checkBox;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            if (this.f4402b.isChecked()) {
                MainActivity.y.edit().putBoolean(d.a.a.a.a(3269302391960437029L), true).apply();
            }
            dialogInterface.dismiss();
            MainActivity.this.startActivity(new Intent(d.a.a.a.a(3269302353305731365L)));
        }
    }

    class c0 implements Runnable {
        c0() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (MainActivity.H || MainActivity.this.isFinishing()) {
                return;
            }
            MainActivity.this.k0();
            MainActivity.H = true;
        }
    }

    class d implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ CheckBox f4405b;

        d(CheckBox checkBox) {
            this.f4405b = checkBox;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            if (this.f4405b.isChecked()) {
                MainActivity.y.edit().putBoolean(d.a.a.a.a(3269303255248863525L), true).apply();
            }
            MainActivity.H = true;
            dialogInterface.dismiss();
        }
    }

    class d0 implements Runnable {
        d0() {
        }

        @Override // java.lang.Runnable
        public void run() {
            MainActivity.this.P.a();
            File file = new File(Environment.getExternalStorageDirectory(), Environment.getExternalStorageDirectory().toString() + d.a.a.a.a(3269307507266486565L) + MainActivity.this.getPackageName() + d.a.a.a.a(3269307425662107941L));
            if (file.exists()) {
                Log.d(MainActivity.this.getPackageName(), d.a.a.a.a(3269307391302369573L) + file.toString());
                return;
            }
            try {
                if (file.mkdir()) {
                    Log.d(MainActivity.this.getPackageName(), d.a.a.a.a(3269307348352696613L) + file.toString());
                } else {
                    Log.d(MainActivity.this.getPackageName(), d.a.a.a.a(3269307279633219877L) + file.toString());
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    class e implements CompoundButton.OnCheckedChangeListener {
        e() {
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            if (z) {
                MainActivity.y.edit().putBoolean(MainActivity.E, true).apply();
            }
        }
    }

    class e0 implements Runnable {
        e0() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                MainActivity.this.l0.e();
            } catch (Error | Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    class f implements CompoundButton.OnCheckedChangeListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ Button f4410a;

        f(Button button) {
            this.f4410a = button;
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            if (z) {
                this.f4410a.setEnabled(true);
                this.f4410a.setVisibility(0);
            } else {
                this.f4410a.setEnabled(false);
                this.f4410a.setVisibility(4);
            }
        }
    }

    class f0 implements Runnable {
        f0() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                MainActivity.this.w0();
                MainActivity mainActivity = MainActivity.this;
                mainActivity.A0(UsbService.class, mainActivity.j0, null);
                Locale locale = new Locale(o1.S0);
                Configuration configuration = new Configuration();
                configuration.locale = locale;
                MainActivity.this.getResources().updateConfiguration(configuration, MainActivity.this.getResources().getDisplayMetrics());
            } catch (Error | Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    class g implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ AlertDialog f4413b;

        g(AlertDialog alertDialog) {
            this.f4413b = alertDialog;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            this.f4413b.dismiss();
            if (!Objects.equals(o1.q0, d.a.a.a.a(3269303199414288677L)) || MainActivity.this.isFinishing()) {
                return;
            }
            MainActivity.this.l0();
        }
    }

    class g0 implements Runnable {
        g0() {
        }

        @Override // java.lang.Runnable
        public void run() {
            b.o.a.a.b(MainActivity.this.getApplicationContext()).e(MainActivity.this.k0);
        }
    }

    class h implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String[] f4416b;

        h(String[] strArr) {
            this.f4416b = strArr;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            String str = this.f4416b[i2];
            o1.r0 = str;
            System.out.println(str);
            switch (i2) {
                case 0:
                    o1.q0 = str;
                    MainActivity.C = d.a.a.a.a(3269303156464615717L);
                    o1.T2 = d.a.a.a.a(3269303126399844645L);
                    o1.L5 = 0;
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_PDC_image), MainActivity.C).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_OpenCloseTelegram), o1.T2).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_Shutdown_telegram), String.valueOf(o1.L5)).apply();
                    com.e39.ak.e39ibus.app.j2.a.H0 = 70;
                    q2.j = 0.29d;
                    q2.k = 2.17d;
                    q2.u = 1600;
                    q2.r = 250;
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_FuelLevel_Max), String.valueOf(com.e39.ak.e39ibus.app.j2.a.H0)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_CWValue), String.valueOf(q2.j)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_FrontalArea), String.valueOf(q2.k)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_CarWeight), String.valueOf(q2.u)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_MaximumPower), String.valueOf(q2.r)).apply();
                    break;
                case 1:
                    o1.q0 = str;
                    MainActivity.C = d.a.a.a.a(3269303083450171685L);
                    o1.T2 = d.a.a.a.a(3269303070565269797L);
                    o1.L5 = 0;
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_PDC_image), MainActivity.C).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_OpenCloseTelegram), o1.T2).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_Shutdown_telegram), String.valueOf(o1.L5)).apply();
                    com.e39.ak.e39ibus.app.j2.a.H0 = 70;
                    q2.j = 0.29d;
                    q2.k = 2.17d;
                    q2.u = 1600;
                    q2.r = 250;
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_FuelLevel_Max), String.valueOf(com.e39.ak.e39ibus.app.j2.a.H0)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_CWValue), String.valueOf(q2.j)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_FrontalArea), String.valueOf(q2.k)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_CarWeight), String.valueOf(q2.u)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_MaximumPower), String.valueOf(q2.r)).apply();
                    break;
                case 2:
                    o1.q0 = str;
                    MainActivity.C = d.a.a.a.a(3269303027615596837L);
                    o1.T2 = d.a.a.a.a(3269302997550825765L);
                    o1.L5 = 6;
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_PDC_image), MainActivity.C).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_OpenCloseTelegram), o1.T2).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_Shutdown_telegram), String.valueOf(o1.L5)).apply();
                    com.e39.ak.e39ibus.app.j2.a.H0 = 65;
                    q2.j = 0.29d;
                    q2.k = 2.06d;
                    q2.u = 1500;
                    q2.r = 192;
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_FuelLevel_Max), String.valueOf(com.e39.ak.e39ibus.app.j2.a.H0)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_CWValue), String.valueOf(q2.j)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_FrontalArea), String.valueOf(q2.k)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_CarWeight), String.valueOf(q2.u)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_MaximumPower), String.valueOf(q2.r)).apply();
                    break;
                case 3:
                    o1.q0 = str;
                    MainActivity.C = d.a.a.a.a(3269302980370956581L);
                    o1.T2 = d.a.a.a.a(3269302971781021989L);
                    o1.L5 = 3;
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_PDC_image), MainActivity.C).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_OpenCloseTelegram), o1.T2).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_Shutdown_telegram), String.valueOf(o1.L5)).apply();
                    com.e39.ak.e39ibus.app.j2.a.H0 = 93;
                    q2.j = 0.36d;
                    q2.k = 2.7d;
                    q2.u = 2200;
                    q2.r = 300;
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_FuelLevel_Max), String.valueOf(com.e39.ak.e39ibus.app.j2.a.H0)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_CWValue), String.valueOf(q2.j)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_FrontalArea), String.valueOf(q2.k)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_CarWeight), String.valueOf(q2.u)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_MaximumPower), String.valueOf(q2.r)).apply();
                    break;
                case 4:
                    o1.q0 = d.a.a.a.a(3269302928831349029L);
                    MainActivity.C = d.a.a.a.a(3269302911651479845L);
                    o1.T2 = d.a.a.a.a(3269302903061545253L);
                    o1.L5 = 6;
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_PDC_image), MainActivity.C).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_OpenCloseTelegram), o1.T2).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_Shutdown_telegram), String.valueOf(o1.L5)).apply();
                    com.e39.ak.e39ibus.app.j2.a.H0 = 85;
                    q2.j = 0.35d;
                    q2.k = 2.5d;
                    q2.u = 1900;
                    q2.r = 250;
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_FuelLevel_Max), String.valueOf(com.e39.ak.e39ibus.app.j2.a.H0)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_CWValue), String.valueOf(q2.j)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_FrontalArea), String.valueOf(q2.k)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_CarWeight), String.valueOf(q2.u)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_MaximumPower), String.valueOf(q2.r)).apply();
                    break;
                case 5:
                    o1.q0 = d.a.a.a.a(3269302885881676069L);
                    MainActivity.C = d.a.a.a.a(3269302868701806885L);
                    o1.T2 = d.a.a.a.a(3269302851521937701L);
                    o1.L5 = 6;
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_PDC_image), MainActivity.C).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_OpenCloseTelegram), o1.T2).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_Shutdown_telegram), String.valueOf(o1.L5)).apply();
                    com.e39.ak.e39ibus.app.j2.a.H0 = 85;
                    q2.j = 0.36d;
                    q2.k = 1.91d;
                    q2.u = 1600;
                    q2.r = 200;
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_FuelLevel_Max), String.valueOf(com.e39.ak.e39ibus.app.j2.a.H0)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_CWValue), String.valueOf(q2.j)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_FrontalArea), String.valueOf(q2.k)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_CarWeight), String.valueOf(q2.u)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_MaximumPower), String.valueOf(q2.r)).apply();
                    break;
                case 6:
                    o1.q0 = d.a.a.a.a(3269302834342068517L);
                    MainActivity.C = d.a.a.a.a(3269302817162199333L);
                    o1.T2 = d.a.a.a.a(3269302752737689893L);
                    o1.L5 = 3;
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_PDC_image), MainActivity.C).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_OpenCloseTelegram), o1.T2).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_Shutdown_telegram), String.valueOf(o1.L5)).apply();
                    com.e39.ak.e39ibus.app.j2.a.H0 = 100;
                    q2.j = 0.37d;
                    q2.k = 2.99d;
                    q2.u = 2500;
                    q2.r = 300;
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_FuelLevel_Max), String.valueOf(com.e39.ak.e39ibus.app.j2.a.H0)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_CWValue), String.valueOf(q2.j)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_FrontalArea), String.valueOf(q2.k)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_CarWeight), String.valueOf(q2.u)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_MaximumPower), String.valueOf(q2.r)).apply();
                    break;
                case 7:
                    o1.q0 = d.a.a.a.a(3269302744147755301L);
                    MainActivity.C = d.a.a.a.a(3269301605981421861L);
                    o1.T2 = d.a.a.a.a(3269301571621683493L);
                    o1.L5 = 3;
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_PDC_image), MainActivity.C).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_OpenCloseTelegram), o1.T2).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_Shutdown_telegram), String.valueOf(o1.L5)).apply();
                    com.e39.ak.e39ibus.app.j2.a.H0 = 50;
                    q2.j = 0.36d;
                    q2.k = 1.98d;
                    q2.u = 1300;
                    q2.r = 150;
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_FuelLevel_Max), String.valueOf(com.e39.ak.e39ibus.app.j2.a.H0)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_CWValue), String.valueOf(q2.j)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_FrontalArea), String.valueOf(q2.k)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_CarWeight), String.valueOf(q2.u)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_MaximumPower), String.valueOf(q2.r)).apply();
                    break;
                default:
                    o1.q0 = str;
                    MainActivity.C = d.a.a.a.a(3269303212299190565L);
                    o1.T2 = d.a.a.a.a(3269303165054550309L);
                    o1.L5 = 0;
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_PDC_image), MainActivity.C).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_OpenCloseTelegram), o1.T2).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_Shutdown_telegram), String.valueOf(o1.L5)).apply();
                    com.e39.ak.e39ibus.app.j2.a.H0 = 85;
                    q2.j = 0.31d;
                    q2.k = 2.21d;
                    q2.u = 1850;
                    q2.r = 286;
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_FuelLevel_Max), String.valueOf(com.e39.ak.e39ibus.app.j2.a.H0)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_CWValue), String.valueOf(q2.j)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_FrontalArea), String.valueOf(q2.k)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_CarWeight), String.valueOf(q2.u)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_MaximumPower), String.valueOf(q2.r)).apply();
                    MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_PDC_image), MainActivity.C).apply();
                    break;
            }
        }
    }

    private class h0 extends Handler {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final WeakReference<MainActivity> f4418a;

        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                Fragment fragmentH0;
                try {
                    fragmentH0 = x2.h0.h0(d.a.a.a.a(3269307193733873957L) + x2.e0.getCurrentItem());
                } catch (Error | Exception unused) {
                    fragmentH0 = null;
                }
                try {
                    if (x2.e0.getCurrentItem() == 0 && fragmentH0 != null) {
                        com.e39.ak.e39ibus.app.j2.a aVar = (com.e39.ak.e39ibus.app.j2.a) x2.h0.h0(MainActivity.t0(R.id.viewpager, 0));
                        if (aVar.f0()) {
                            aVar.f2.a(MainActivity.this, aVar.a0(), true);
                        }
                    }
                    if (x2.e0.getCurrentItem() != x2.g0 || fragmentH0 == null) {
                        return;
                    }
                    com.e39.ak.e39ibus.app.j2.e eVar = (com.e39.ak.e39ibus.app.j2.e) x2.h0.h0(MainActivity.t0(R.id.viewpager, x2.g0));
                    if (eVar.f0()) {
                        eVar.m0.a(MainActivity.this, eVar.a0(), true);
                    }
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
        }

        public h0(MainActivity mainActivity) {
            this.f4418a = new WeakReference<>(mainActivity);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            WeakReference<MainActivity> weakReference;
            int i2 = message.what;
            if (i2 != 0) {
                if (i2 == 11 && !MainActivity.this.isFinishing()) {
                    MainActivity.this.runOnUiThread(new a());
                    return;
                }
                return;
            }
            try {
                String str = (String) message.obj;
                if (Objects.equals(str, d.a.a.a.a(3269305952488325413L)) || (weakReference = this.f4418a) == null) {
                    return;
                }
                weakReference.get().u0(str);
            } catch (Exception unused) {
            }
        }
    }

    class i implements DialogInterface.OnClickListener {
        i() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            if (Objects.equals(o1.q0, d.a.a.a.a(3269301554441814309L))) {
                o1.q0 = d.a.a.a.a(3269301550146847013L);
                o1.r0 = d.a.a.a.a(3269301532966977829L);
            }
            if (Objects.equals(o1.q0, d.a.a.a.a(3269301515787108645L))) {
                o1.s1 = false;
                o1.y2 = 0;
            }
            Log.i(d.a.a.a.a(3269301498607239461L), o1.q0 + d.a.a.a.a(3269301494312272165L) + o1.r0);
            MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_BMWModel), o1.r0).apply();
            MainActivity.y.edit().putString(MainActivity.this.getString(R.string.Key_BMWModel) + d.a.a.a.a(3269301447067631909L), o1.q0).apply();
            if (UsbService.w) {
                com.e39.ak.e39ibus.app.t1.c.D(null, null, MainActivity.this);
            }
            MainActivity.this.P.c();
        }
    }

    class j extends TimerTask {

        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.P.a();
                if (Build.VERSION.SDK_INT >= 30) {
                    MainActivity.this.P.b();
                }
            }
        }

        class b implements Runnable {
            b() {
            }

            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.s0();
            }
        }

        j() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            if (!MainActivity.this.isFinishing()) {
                MainActivity.this.runOnUiThread(new a());
            }
            if (androidx.core.content.a.a(MainActivity.this.getApplication(), d.a.a.a.a(3269301442772664613L)) == 0 || androidx.core.content.a.a(MainActivity.this.getApplication(), d.a.a.a.a(3269301270973972773L)) == 0) {
                MainActivity.this.runOnUiThread(new b());
            }
            MainActivity.this.Z = true;
        }
    }

    class k implements DialogInterface.OnClickListener {
        k() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            MainActivity.this.startActivity(new Intent(MainActivity.this, (Class<?>) TestActivity.class));
        }
    }

    class l implements DialogInterface.OnClickListener {
        l() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
        }
    }

    class m implements DialogInterface.OnDismissListener {
        m() {
        }

        @Override // android.content.DialogInterface.OnDismissListener
        public void onDismiss(DialogInterface dialogInterface) {
            MainActivity.this.S = false;
        }
    }

    class n implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ EditText f4428b;

        n(EditText editText) {
            this.f4428b = editText;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            try {
                o1.s(Integer.valueOf(this.f4428b.getText().toString()).intValue());
            } catch (Exception e2) {
                e2.printStackTrace();
                MainActivity.this.z0(d.a.a.a.a(3269301073405477157L));
            }
            dialogInterface.dismiss();
        }
    }

    class o implements Runnable {
        o() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                if (MainActivity.this.isFinishing()) {
                    MainActivity.this.j0();
                }
            } catch (Error | Exception unused) {
            }
        }
    }

    class p implements DialogInterface.OnClickListener {
        p() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
            MainActivity.y.edit().clear().apply();
            com.e39.ak.e39ibus.app.j2.a.B0 = true;
            MainActivity.this.U();
        }
    }

    class q implements DialogInterface.OnClickListener {
        q() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    class r extends AnimatorListenerAdapter {
        r() {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            super.onAnimationEnd(animator);
            MainActivity.this.g0.setVisibility(8);
        }
    }

    class s extends AnimatorListenerAdapter {
        s() {
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            super.onAnimationEnd(animator);
            MainActivity.this.g0.setVisibility(8);
        }
    }

    class t implements View.OnTouchListener {
        t() {
        }

        @Override // android.view.View.OnTouchListener
        public boolean onTouch(View view, MotionEvent motionEvent) {
            if (motionEvent.getAction() == 0) {
                MainActivity.this.f0 = true;
            }
            if (motionEvent.getAction() == 1) {
                MainActivity.this.f0 = false;
            }
            return false;
        }
    }

    class u implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String f4436b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ PackageManager f4437c;

        u(String str, PackageManager packageManager) {
            this.f4436b = str;
            this.f4437c = packageManager;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (this.f4436b.equals(MainActivity.this.getString(R.string.AppOverview))) {
                MainActivity.this.z().l().q(R.id.container, new com.e39.ak.e39ibus.app.s1.a()).i();
                return;
            }
            if (this.f4436b.equals(MainActivity.this.getString(R.string.AppSwitcher))) {
                Intent intent = new Intent(d.a.a.a.a(3269302112787562789L));
                intent.putExtra(d.a.a.a.a(3269302009708347685L), 365);
                MainActivity.this.sendBroadcast(intent);
            } else {
                Intent launchIntentForPackage = this.f4437c.getLaunchIntentForPackage(this.f4436b);
                launchIntentForPackage.addFlags(268435456);
                MainActivity.this.startActivity(launchIntentForPackage);
            }
        }
    }

    class v implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ v0 f4439b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ int f4440c;

        class a extends AnimatorListenerAdapter {
            a() {
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                super.onAnimationEnd(animator);
                MainActivity.this.g0.setVisibility(8);
            }
        }

        v(v0 v0Var, int i2) {
            this.f4439b = v0Var;
            this.f4440c = i2;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            this.f4439b.c(this.f4440c);
            if (MainActivity.this.g0.getVisibility() == 0) {
                MainActivity.this.g0.animate().translationY(0.0f).alpha(0.0f).setListener(new a());
            }
        }
    }

    class w implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ v0 f4443b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ int f4444c;

        class a extends AnimatorListenerAdapter {
            a() {
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                super.onAnimationEnd(animator);
                MainActivity.this.g0.setVisibility(8);
            }
        }

        w(v0 v0Var, int i2) {
            this.f4443b = v0Var;
            this.f4444c = i2;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            this.f4443b.c(this.f4444c);
            if (MainActivity.this.g0.getVisibility() == 0) {
                MainActivity.this.g0.animate().translationY(0.0f).alpha(0.0f).setListener(new a());
            }
        }
    }

    class x implements View.OnLongClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ImageView f4447b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ int f4448c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ v0 f4449d;

        class a implements View.OnClickListener {

            /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.MainActivity$x$a$a, reason: collision with other inner class name */
            class C0093a extends AnimatorListenerAdapter {
                C0093a() {
                }

                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator) {
                    super.onAnimationEnd(animator);
                    MainActivity.this.g0.setVisibility(8);
                }
            }

            a() {
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                x xVar = x.this;
                xVar.f4449d.c(xVar.f4448c);
                if (MainActivity.this.g0.getVisibility() == 0) {
                    MainActivity.this.g0.animate().translationY(0.0f).alpha(0.0f).setListener(new C0093a());
                }
            }
        }

        x(ImageView imageView, int i2, v0 v0Var) {
            this.f4447b = imageView;
            this.f4448c = i2;
            this.f4449d = v0Var;
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            this.f4447b.setImageResource(android.R.drawable.btn_plus);
            MainActivity.y.edit().putString(d.a.a.a.a(3269301975348609317L) + String.valueOf(this.f4448c - 2), d.a.a.a.a(3269301919514034469L)).apply();
            this.f4447b.setOnClickListener(new a());
            return true;
        }
    }

    class y extends BroadcastReceiver {
        y() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent.getAction().equals(d.a.a.a.a(3269301898039197989L))) {
                boolean zIsConnectedOrConnecting = ((NetworkInfo) intent.getParcelableExtra(d.a.a.a.a(3269301786370048293L))).isConnectedOrConnecting();
                MainActivity mainActivity = MainActivity.this;
                if (zIsConnectedOrConnecting != mainActivity.p0) {
                    if (zIsConnectedOrConnecting && MainActivity.y.getBoolean(mainActivity.getString(R.string.Key_UpdateCheck), true)) {
                        com.e39.ak.e39ibus.app.p028.h hVar = MainActivity.this.M;
                        if (!hVar.f5660b) {
                            hVar.f5660b = true;
                            hVar.j();
                            if (UsbService.w) {
                                com.e39.ak.e39ibus.app.p028.e eVar = MainActivity.this.N;
                                eVar.f5626b = true;
                                eVar.n();
                            }
                        }
                    }
                    Log.i(d.a.a.a.a(3269301734830440741L), d.a.a.a.a(3269301674700898597L) + zIsConnectedOrConnecting);
                }
                MainActivity.this.p0 = zIsConnectedOrConnecting;
            }
        }
    }

    class z implements Runnable {
        z() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                z2.d0.setCurrentItem(1);
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void A0(Class<?> cls, ServiceConnection serviceConnection, Bundle bundle) {
        if (!UsbService.t) {
            Intent intent = new Intent(this, cls);
            if (bundle != null && !bundle.isEmpty()) {
                for (String str : bundle.keySet()) {
                    intent.putExtra(str, bundle.getString(str));
                }
            }
            if (Build.VERSION.SDK_INT >= 26) {
                startForegroundService(intent);
            } else {
                startService(intent);
            }
        }
        bindService(new Intent(this, cls), serviceConnection, 1);
    }

    private void B0(Intent intent) {
        if (intent == null || !intent.hasExtra(d.a.a.a.a(3269322333493592357L))) {
            return;
        }
        z.l().q(R.id.container, new z2()).i();
        new Handler().postDelayed(new z(), 400L);
    }

    public static Resources p0(Context context, Locale locale) {
        Configuration configuration = new Configuration(context.getResources().getConfiguration());
        configuration.setLocale(locale);
        return context.createConfigurationContext(configuration).getResources();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String t0(int i2, int i3) {
        return d.a.a.a.a(3269305948193358117L) + i2 + d.a.a.a.a(3269305888063815973L) + i3;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void w0() {
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction(d.a.a.a.a(3269311042024571173L));
        intentFilter.addAction(d.a.a.a.a(3269311879543193893L));
        intentFilter.addAction(d.a.a.a.a(3269311703449534757L));
        intentFilter.addAction(d.a.a.a.a(3269310384894574885L));
        intentFilter.addAction(d.a.a.a.a(3269310161556275493L));
        intentFilter.addAction(d.a.a.a.a(3269309882383401253L));
        intentFilter.addAction(d.a.a.a.a(3269310745671827749L));
        intentFilter.addAction(d.a.a.a.a(3269310599642939685L));
        intentFilter.addAction(d.a.a.a.a(3269318098655838501L));
        intentFilter.addAction(d.a.a.a.a(3269317939742048549L));
        intentFilter.addAction(d.a.a.a.a(3269317767943356709L));
        intentFilter.addAction(d.a.a.a.a(3269317716403749157L));
        intentFilter.addAction(d.a.a.a.a(3269318657001586981L));
        b.o.a.a.b(this).c(this.Y, intentFilter);
        registerReceiver(this.q0, new IntentFilter(d.a.a.a.a(3269318558217339173L)));
    }

    private void x0(String str, ImageView imageView, int i2) {
        PackageManager packageManager = getPackageManager();
        v0 v0Var = new v0(this);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        int iIntValue = 60;
        try {
            iIntValue = Integer.valueOf(y.getString(getString(R.string.Key_QuickLaunchSize), d.a.a.a.a(3269315066408927525L))).intValue() * 60;
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        layoutParams.height = iIntValue;
        layoutParams.width = iIntValue;
        layoutParams.rightMargin = 20;
        layoutParams.leftMargin = 20;
        imageView.setLayoutParams(layoutParams);
        if (str.equals(d.a.a.a.a(3269315040639123749L))) {
            imageView.setImageResource(android.R.drawable.btn_plus);
            imageView.setOnClickListener(new w(v0Var, i2));
        } else {
            try {
                if (str.equals(getString(R.string.AppOverview))) {
                    imageView.setImageDrawable(getResources().getDrawable(android.R.drawable.ic_dialog_dialer));
                } else if (str.equals(getString(R.string.AppSwitcher))) {
                    imageView.setImageDrawable(getResources().getDrawable(android.R.drawable.checkbox_off_background));
                } else {
                    imageView.setImageDrawable(getPackageManager().getApplicationIcon(str));
                }
                imageView.setOnClickListener(new u(str, packageManager));
            } catch (Exception e3) {
                e3.printStackTrace();
                imageView.setImageResource(android.R.drawable.btn_plus);
                imageView.setOnClickListener(new v(v0Var, i2));
            }
        }
        imageView.setOnLongClickListener(new x(imageView, i2, v0Var));
    }

    public void C0(String str, int[] iArr, boolean z2) {
        try {
            Intent intent = new Intent(d.a.a.a.a(3269314551012852005L));
            intent.putExtra(d.a.a.a.a(3269314353444356389L), AppWidgetManager.getInstance(this).getAppWidgetIds(new ComponentName(this, (Class<?>) IBUSAppWidget.class)));
            if (z2) {
                sendBroadcast(intent);
            }
            byte b2 = -1;
            switch (str.hashCode()) {
                case -2066552760:
                    if (str.equals(d.a.a.a.a(3269315345581801765L))) {
                        b2 = 2;
                    }
                    break;
                case -1678094375:
                    if (str.equals(d.a.a.a.a(3269315324106965285L))) {
                        b2 = 3;
                    }
                    break;
                case -1567754070:
                    if (str.equals(d.a.a.a.a(3269314280429912357L))) {
                        b2 = 1;
                    }
                    break;
                case 78032:
                    if (str.equals(d.a.a.a.a(3269314297609781541L))) {
                        b2 = 0;
                    }
                    break;
                case 140201720:
                    if (str.equals(d.a.a.a.a(3269315289747226917L))) {
                        b2 = 4;
                    }
                    break;
            }
            if (b2 == 0) {
                o1.W(iArr, o1.m(iArr));
                return;
            }
            if (b2 == 1) {
                o1.G0(iArr);
                return;
            }
            if (b2 == 2) {
                o1.H0(iArr);
                return;
            }
            if (b2 != 3) {
                if (b2 != 4) {
                    return;
                }
                o1.F0(iArr);
            } else {
                o1.E0(iArr);
                System.out.println(d.a.a.a.a(3269315212437815589L) + o1.G);
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    void U() {
        if (o1.P3 || com.e39.ak.e39ibus.app.j2.a.B0) {
            o1.P3 = false;
            com.e39.ak.e39ibus.app.j2.a.B0 = false;
            com.e39.ak.e39ibus.app.j2.a.i0 = false;
            recreate();
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:26:0x0080  */
    public void V(String str) {
        byte b2;
        switch (str.hashCode()) {
            case -1650372460:
                if (!str.equals(d.a.a.a.a(3269316887475061029L))) {
                    b2 = -1;
                } else {
                    b2 = 6;
                }
                break;
            case 82033:
                if (!str.equals(d.a.a.a.a(3269316951899570469L))) {
                    b2 = -1;
                } else {
                    b2 = 3;
                }
                break;
            case 2073722:
                if (!str.equals(d.a.a.a.a(3269316934719701285L))) {
                    b2 = -1;
                } else {
                    b2 = 4;
                }
                break;
            case 2122646:
                if (!str.equals(d.a.a.a.a(3269318124425642277L))) {
                    b2 = -1;
                } else {
                    b2 = 0;
                }
                break;
            case 69066467:
                if (!str.equals(d.a.a.a.a(3269316896064995621L))) {
                    b2 = -1;
                } else {
                    b2 = 5;
                }
                break;
            case 73417974:
                if (!str.equals(d.a.a.a.a(3269317003439178021L))) {
                    b2 = -1;
                } else {
                    b2 = 1;
                }
                break;
            case 83549193:
                if (!str.equals(d.a.a.a.a(3269316960489505061L))) {
                    b2 = -1;
                } else {
                    b2 = 2;
                }
                break;
            default:
                b2 = -1;
                break;
        }
        switch (b2) {
            case 0:
                setTheme(R.style.AppTheme_Dark);
                break;
            case 1:
                setTheme(R.style.AppTheme_Light);
                break;
            case 2:
                setTheme(R.style.AppTheme_White);
                break;
            case 3:
                setTheme(R.style.AppTheme_Red);
                break;
            case 4:
                setTheme(R.style.AppTheme_Blue);
                break;
            case 5:
                setTheme(R.style.AppTheme_Green);
                break;
            case 6:
                setTheme(R.style.AppTheme_Yellow);
                break;
        }
    }

    public void W(String str) {
        runOnUiThread(new b(str));
    }

    @Override // androidx.appcompat.app.e, android.app.Activity, android.view.ContextThemeWrapper, android.content.ContextWrapper
    protected void attachBaseContext(Context context) {
        try {
            if (Build.VERSION.SDK_INT >= 25) {
                Configuration configuration = context.getResources().getConfiguration();
                String string = PreferenceManager.getDefaultSharedPreferences(context).getString(context.getString(R.string.Key_language), Locale.getDefault().getLanguage());
                Locale.setDefault(new Locale(string));
                configuration.setLocale(new Locale(string));
                context = context.createConfigurationContext(configuration);
            }
        } catch (NumberFormatException e2) {
            e2.printStackTrace();
        }
        super.attachBaseContext(context);
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        LinearLayout linearLayout;
        float f2 = this.e0;
        if (f2 != -1.0f && this.g0 != null) {
            if (f2 > motionEvent.getY() + 10.0f) {
                if (this.g0.getVisibility() == 8 && !c1.q0 && !com.e39.ak.e39ibus.app.m1.a.f0.booleanValue() && !o1.C1 && !com.e39.ak.e39ibus.app.s1.a.c0 && !y2.e0 && !com.e39.ak.e39ibus.app.t1.d.c0 && !com.e39.ak.e39ibus.app.r1.c.e0) {
                    this.f0 = true;
                    v0();
                    o0();
                    this.g0.setVisibility(0);
                    this.g0.animate().translationY(0.0f).alpha(1.0f).setListener(null);
                }
            } else if (motionEvent.getY() > this.e0 + 10.0f && this.g0.getVisibility() == 0) {
                this.g0.animate().translationY(0.0f).alpha(0.0f).setListener(new r());
            }
        }
        if (motionEvent.getAction() == 1) {
            if (!this.f0 && (linearLayout = this.g0) != null && linearLayout.getVisibility() == 0) {
                this.g0.animate().translationY(0.0f).alpha(0.0f).setListener(new s());
            }
            this.f0 = false;
        }
        if (motionEvent.getAction() == 2) {
            this.e0 = motionEvent.getY();
        } else {
            this.e0 = -1.0f;
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    @Override // com.google.android.material.navigation.NavigationView.c
    public boolean g(MenuItem menuItem) {
        try {
            this.K.h();
            int itemId = menuItem.getItemId();
            if (itemId == R.id.nav_mainscreen) {
                o1.z1 = false;
                o1.t = true;
                o1.A1 = false;
                o1.C1 = false;
                o1.D1 = false;
                o1.E1 = false;
                o1.F1 = false;
                o1.B1 = false;
                z.l().q(R.id.container, new x2()).i();
            } else if (itemId == R.id.nav_sportmode) {
                o1.z1 = false;
                o1.t = false;
                o1.A1 = false;
                o1.C1 = false;
                o1.D1 = false;
                o1.E1 = false;
                o1.F1 = false;
                o1.B1 = false;
                com.e39.ak.e39ibus.app.j2.a.j0 = true;
                z().l().q(R.id.container, new u2()).i();
            } else if (itemId == R.id.nav_faultmemory) {
                o1.z1 = false;
                o1.t = false;
                o1.A1 = false;
                o1.C1 = false;
                o1.D1 = false;
                o1.E1 = false;
                o1.F1 = false;
                o1.B1 = false;
                if (o1.A) {
                    com.e39.ak.e39ibus.app.r1.c cVar = new com.e39.ak.e39ibus.app.r1.c();
                    androidx.fragment.app.x xVarL = z().l();
                    xVarL.q(R.id.container, cVar);
                    xVarL.i();
                } else {
                    Toast.makeText(getApplicationContext(), d.a.a.a.a(3269312429299007781L), 0).show();
                }
            } else if (itemId == R.id.nav_coding) {
                o1.z1 = false;
                o1.t = false;
                o1.A1 = true;
                o1.C1 = false;
                o1.D1 = false;
                o1.E1 = false;
                o1.F1 = false;
                o1.B1 = false;
                c1 c1Var = new c1();
                androidx.fragment.app.x xVarL2 = z().l();
                xVarL2.q(R.id.container, c1Var);
                xVarL2.i();
            } else if (itemId == R.id.nav_vehicle_info) {
                o1.z1 = false;
                o1.t = false;
                o1.A1 = false;
                o1.C1 = false;
                o1.D1 = false;
                o1.E1 = false;
                o1.F1 = false;
                o1.B1 = true;
                z.l().q(R.id.container, new z2()).i();
            } else if (itemId == R.id.nav_light_control) {
                o1.z1 = false;
                o1.t = false;
                o1.A1 = false;
                o1.C1 = true;
                o1.D1 = false;
                o1.E1 = false;
                o1.F1 = false;
                o1.B1 = false;
                v1 v1Var = new v1();
                androidx.fragment.app.x xVarL3 = z().l();
                xVarL3.q(R.id.container, v1Var);
                xVarL3.i();
            } else if (itemId == R.id.nav_dsp) {
                o1.z1 = true;
                o1.t = false;
                o1.A1 = false;
                o1.C1 = false;
                o1.D1 = false;
                o1.E1 = false;
                o1.F1 = false;
                o1.B1 = false;
                if (!o1.d0()) {
                    W(getResources().getString(R.string.App_not_activated));
                } else if (o1.p0()) {
                    z.l().q(R.id.container, new y2()).i();
                } else if (!isFinishing()) {
                    i0();
                }
            } else if (itemId == R.id.nav_update) {
                this.M.j();
            } else if (itemId == R.id.nav_v7update) {
                this.N.n();
            } else if (itemId == R.id.nav_settings) {
                o1.z1 = false;
                o1.t = false;
                o1.A1 = false;
                o1.C1 = false;
                o1.D1 = true;
                o1.E1 = false;
                o1.F1 = false;
                o1.B1 = false;
                Intent intent = new Intent(this, (Class<?>) ActivityA.class);
                if (UsbService.w) {
                    startActivityForResult(intent, 7);
                } else {
                    startActivity(intent);
                }
            } else if (itemId == R.id.nav_unlock) {
                startActivity(new Intent(this, (Class<?>) TestActivity.class));
            } else if (itemId == R.id.nav_expert) {
                com.e39.ak.e39ibus.app.m1.a aVar = new com.e39.ak.e39ibus.app.m1.a();
                androidx.fragment.app.x xVarL4 = z().l();
                xVarL4.q(R.id.container, aVar);
                xVarL4.i();
                o1.z1 = false;
                o1.t = false;
                o1.A1 = false;
                o1.C1 = false;
                o1.D1 = false;
                o1.E1 = false;
                o1.F1 = false;
                o1.B1 = false;
            } else if (itemId == R.id.nav_about) {
                o1.z1 = false;
                o1.t = false;
                o1.A1 = false;
                o1.C1 = false;
                o1.D1 = false;
                o1.E1 = false;
                o1.F1 = true;
                o1.B1 = false;
                startActivity(new Intent(this, (Class<?>) ActivityE.class));
            }
            DrawerLayout drawerLayout = (DrawerLayout) findViewById(R.id.drawer_layout);
            this.K = drawerLayout;
            drawerLayout.d(8388611);
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        return true;
    }

    void h0() {
        this.S = true;
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setOnDismissListener(new m());
        builder.setTitle(getResources().getString(R.string.title_Code));
        EditText editText = new EditText(this);
        editText.setInputType(16);
        editText.setRawInputType(3);
        builder.setCancelable(true);
        editText.setFilters(new InputFilter[]{new InputFilter.LengthFilter(4)});
        builder.setView(editText);
        editText.setTextColor(getResources().getColor(R.color.white));
        builder.setPositiveButton(getResources().getString(R.string.ok), new n(editText));
        builder.show();
    }

    public void i0() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        LayoutInflater.from(this);
        builder.setTitle(getResources().getString(R.string.DSP_alert_title));
        builder.setMessage(getResources().getString(R.string.DSP_not_activated));
        builder.setIcon(R.drawable.lautsprecher_icon);
        builder.setPositiveButton(getResources().getString(R.string.updateyes), new k());
        builder.setNegativeButton(getResources().getString(R.string.updateno), new l());
        builder.show();
    }

    public void j0() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setMessage(getResources().getString(R.string.ErrorSettings));
        builder.setPositiveButton(getResources().getString(R.string.updateyes), new p());
        builder.setNegativeButton(getResources().getString(R.string.updateno), new q());
        builder.show();
    }

    public void k0() {
        if (o1.s) {
            return;
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setMessage(getResources().getString(R.string.GPSIsDisabled));
        CheckBox checkBox = new CheckBox(this);
        checkBox.setText(getString(R.string.dont_show_again));
        builder.setView(checkBox);
        builder.setPositiveButton(getResources().getString(R.string.updateyes), new c(checkBox));
        builder.setNegativeButton(getResources().getString(R.string.updateno), new d(checkBox));
        builder.show();
    }

    public void l0() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        LayoutInflater.from(this);
        builder.setCancelable(false);
        builder.setTitle(getResources().getString(R.string.SelectModel));
        String[] strArr = {d.a.a.a.a(3269318420778385701L), d.a.a.a.a(3269318403598516517L), d.a.a.a.a(3269318386418647333L), d.a.a.a.a(3269318369238778149L), d.a.a.a.a(3269318352058908965L), d.a.a.a.a(3269318334879039781L), d.a.a.a.a(3269318317699170597L), d.a.a.a.a(3269318266159563045L)};
        builder.setSingleChoiceItems(strArr, 1, new h(strArr));
        builder.setNeutralButton(R.string.ok, new i());
        builder.show();
    }

    public void m0() {
        AlertDialog alertDialogCreate = new AlertDialog.Builder(this).create();
        View viewInflate = LayoutInflater.from(this).inflate(R.layout.checkbox, (ViewGroup) null);
        this.c0 = (CheckBox) viewInflate.findViewById(R.id.checkboxdisable);
        this.d0 = (CheckBox) viewInflate.findViewById(R.id.checkboxaccept);
        Button button = (Button) viewInflate.findViewById(R.id.buttonattention);
        alertDialogCreate.setView(viewInflate);
        alertDialogCreate.setCancelable(false);
        button.setEnabled(false);
        button.setVisibility(4);
        ((TextView) viewInflate.findViewById(R.id.starttext)).setText(getResources().getString(R.string.Attentiontext) + d.a.a.a.a(3269318446548189477L) + getResources().getString(R.string.AttentionText2));
        this.c0.setOnCheckedChangeListener(new e());
        this.d0.setOnCheckedChangeListener(new f(button));
        button.setOnClickListener(new g(alertDialogCreate));
        alertDialogCreate.setTitle(getResources().getString(R.string.Attention));
        alertDialogCreate.show();
    }

    public void n0() {
        Intent intent = new Intent(getBaseContext(), (Class<?>) MainActivity.class);
        intent.addFlags(268435456);
        getBaseContext().startActivity(intent);
        o1.y1 = true;
    }

    public void o0() {
        if (y.getString(getString(R.string.Key_QuickLaunchSize), d.a.a.a.a(3269315156603240741L)).equals(d.a.a.a.a(3269315165193175333L))) {
            return;
        }
        FrameLayout frameLayout = (FrameLayout) findViewById(R.id.container);
        LinearLayout linearLayout = new LinearLayout(getApplicationContext());
        this.g0 = linearLayout;
        linearLayout.setOrientation(0);
        this.g0.setGravity(1);
        if (x.equals(d.a.a.a.a(3269315139423371557L))) {
            this.g0.setBackgroundColor(getResources().getColor(R.color.grey));
        } else {
            this.g0.setBackgroundColor(getResources().getColor(R.color.darkdarkgrey));
        }
        this.g0.setVisibility(8);
        String[] strArr = new String[10];
        ImageView[] imageViewArr = new ImageView[10];
        int i2 = 0;
        boolean z2 = false;
        while (i2 < 10) {
            SharedPreferences sharedPreferences = y;
            StringBuilder sb = new StringBuilder();
            sb.append(d.a.a.a.a(3269315130833436965L));
            int i3 = i2 + 1;
            sb.append(String.valueOf(i3));
            strArr[i2] = sharedPreferences.getString(sb.toString(), d.a.a.a.a(3269315057818992933L));
            imageViewArr[i2] = new ImageView(getApplicationContext());
            x0(strArr[i2], imageViewArr[i2], i2 + 3);
            this.g0.addView(imageViewArr[i2]);
            imageViewArr[i2].setVisibility(8);
            if (!strArr[i2].equals(d.a.a.a.a(3269315053524025637L))) {
                imageViewArr[i2].setVisibility(0);
            } else if (!z2) {
                imageViewArr[i2].setVisibility(0);
                z2 = true;
            }
            i2 = i3;
        }
        this.g0.setOnTouchListener(new t());
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -2);
        this.g0.setPadding(0, 10, 0, 10);
        layoutParams.gravity = 81;
        frameLayout.addView(this.g0, layoutParams);
    }

    @Override // androidx.fragment.app.e, androidx.activity.ComponentActivity, android.app.Activity
    protected void onActivityResult(int i2, int i3, Intent intent) {
        super.onActivityResult(i2, i3, intent);
        if (i2 == 7 && intent != null) {
            if (intent.getAction().equals(d.a.a.a.a(3269314868840431909L))) {
                z().l().q(R.id.container, new com.e39.ak.e39ibus.app.t1.d()).i();
            } else if (intent.getAction().equals(d.a.a.a.a(3269322479522480421L))) {
                z().l().q(R.id.container, new x2()).i();
            } else if (intent.getAction().equals(d.a.a.a.a(3269322419392938277L))) {
                z().l().q(R.id.container, new v1()).i();
            }
        }
        if (i2 != 2296 || Build.VERSION.SDK_INT < 30 || Environment.isExternalStorageManager()) {
            return;
        }
        z0(getString(R.string.PermissionStorage));
    }

    @Override // androidx.fragment.app.e, androidx.activity.ComponentActivity, androidx.core.app.g, android.app.Activity
    protected void onCreate(Bundle bundle) throws Throwable {
        setTheme(R.style.AppTheme_Dark);
        super.onCreate(bundle);
        Log.i(d.a.a.a.a(3269306463589433637L), d.a.a.a.a(3269306424934727973L));
        try {
            try {
                y = PreferenceManager.getDefaultSharedPreferences(getBaseContext());
                Intent intent = getIntent();
                if (intent != null && intent.getAction() != null && intent.getAction().equals(d.a.a.a.a(3269306390574989605L)) && !y.getBoolean(getString(R.string.Key_USBAppStart), true)) {
                    Log.i(d.a.a.a.a(3269306184416559397L), d.a.a.a.a(3269306128581984549L));
                    finish();
                    System.runFinalization();
                    System.exit(0);
                }
                com.e39.ak.e39ibus.app.f3.b bVar = new com.e39.ak.e39ibus.app.f3.b();
                this.m0 = bVar;
                this.n0 = new com.e39.ak.e39ibus.app.g3.a(bVar, getApplicationContext());
                this.O = new x0();
                this.P = new com.e39.ak.e39ibus.app.p2.a(this);
                new u1(this.O, this.m0, getApplicationContext());
                try {
                    this.M = new com.e39.ak.e39ibus.app.p028.h(this, this);
                    this.N = new com.e39.ak.e39ibus.app.p028.e(this, this);
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
                v = getResources();
                F = getSharedPreferences(com.e39.ak.e39ibus.app.p028.f.f5656h, 0);
                setContentView(R.layout.activity_main);
                this.X = new e1(this);
                this.l0 = new com.e39.ak.e39ibus.app.d(this);
                o1.r0 = y.getString(getString(R.string.Key_BMWModel), d.a.a.a.a(3269306016912834853L));
                String string = y.getString(getString(R.string.Key_BMWModel) + d.a.a.a.a(3269306029797736741L), d.a.a.a.a(3269313704904294693L));
                o1.q0 = string;
                if (string.isEmpty()) {
                    o1.q0 = o1.r0;
                }
                try {
                    if (!y.getBoolean(E, false) && !isFinishing()) {
                        m0();
                    } else if (Objects.equals(o1.q0, d.a.a.a.a(3269313683429458213L)) && !isFinishing()) {
                        l0();
                    }
                } catch (WindowManager.BadTokenException e3) {
                    e3.printStackTrace();
                }
                if (Objects.equals(o1.q0, d.a.a.a.a(3269313679134490917L))) {
                    o1.s1 = false;
                    o1.y2 = 0;
                }
                r0(y);
                this.i0 = new h0(this);
                if (this.k0 == null) {
                    this.k0 = new n2();
                }
                androidx.fragment.app.n nVarZ = z();
                z = nVarZ;
                androidx.fragment.app.x xVarL = nVarZ.l();
                this.L = xVarL;
                xVarL.q(R.id.container, new x2()).i();
                AppBarLayout appBarLayout = (AppBarLayout) findViewById(R.id.appbar);
                ViewGroup.LayoutParams layoutParams = appBarLayout.getLayoutParams();
                layoutParams.height = x2.f0;
                int i2 = Build.VERSION.SDK_INT;
                if (i2 >= 24 && (isInPictureInPictureMode() || isInMultiWindowMode())) {
                    x2.f0 = 0;
                }
                appBarLayout.setMinimumHeight(x2.f0);
                appBarLayout.setLayoutParams(layoutParams);
                Toolbar toolbar = (Toolbar) findViewById(R.id.toolbar);
                this.W = toolbar;
                ViewGroup.LayoutParams layoutParams2 = toolbar.getLayoutParams();
                int i3 = x2.f0;
                layoutParams2.height = i3;
                this.W.setMinimumHeight(i3);
                this.W.setLayoutParams(layoutParams2);
                new Thread(new e0()).start();
                if (Objects.equals(x, d.a.a.a.a(3269313661954621733L))) {
                    if (i2 >= 23) {
                        appBarLayout.setBackgroundColor(getColor(R.color.grey));
                    } else {
                        appBarLayout.setBackgroundColor(getResources().getColor(R.color.grey));
                    }
                }
                R(this.W);
                this.W.setTitle(d.a.a.a.a(3269313653364687141L));
                getVolumeControlStream();
                DrawerLayout drawerLayout = (DrawerLayout) findViewById(R.id.drawer_layout);
                this.K = drawerLayout;
                androidx.appcompat.app.b bVar2 = new androidx.appcompat.app.b(this, drawerLayout, this.W, R.string.navigation_drawer_open, R.string.navigation_drawer_close);
                this.K.setDrawerListener(bVar2);
                bVar2.i();
                if (androidx.core.content.a.a(this, d.a.a.a.a(3269313631889850661L)) != 0) {
                    File file = new File(Environment.getExternalStorageDirectory(), Environment.getExternalStorageDirectory().toString() + d.a.a.a.a(3269313464386126117L) + getPackageName() + d.a.a.a.a(3269313399961616677L));
                    if (file.exists()) {
                        Log.d(getPackageName(), d.a.a.a.a(3269313365601878309L) + file.toString());
                    } else {
                        try {
                            if (file.mkdir()) {
                                Log.d(getPackageName(), d.a.a.a.a(3269313288292466981L) + file.toString());
                            } else {
                                Log.d(getPackageName(), d.a.a.a.a(3269313219572990245L) + file.toString());
                            }
                        } catch (Exception e4) {
                            e4.printStackTrace();
                        }
                    }
                }
                NavigationView navigationView = (NavigationView) findViewById(R.id.nav_view);
                this.R = navigationView;
                navigationView.h(R.menu.activity_main_drawer_expert);
                this.R.setVerticalScrollBarEnabled(false);
                this.R.setHorizontalScrollBarEnabled(false);
                try {
                    if (x.equals(d.a.a.a.a(3269314233185272101L))) {
                        this.R.setBackgroundColor(androidx.core.content.a.c(this, R.color.white));
                        findViewById(R.id.container).getRootView().setBackgroundColor(getResources().getColor(R.color.lightgrey));
                    } else {
                        this.R.setBackgroundColor(androidx.core.content.a.c(this, R.color.black));
                        findViewById(R.id.container).getRootView().setBackgroundColor(getResources().getColor(R.color.black));
                    }
                } catch (Exception unused) {
                }
                y0();
                this.R.setNavigationItemSelectedListener(this);
                this.l0.c();
                this.R.canScrollVertically(0);
                if (!o1.A) {
                    this.R.getMenu().removeItem(R.id.nav_faultmemory);
                }
                if (!Objects.equals(o1.q0, d.a.a.a.a(3269314224595337509L))) {
                    if (androidx.core.content.a.a(this, d.a.a.a.a(3269314220300370213L)) == 0 || androidx.core.content.a.a(this, d.a.a.a.a(3269314048501678373L)) == 0) {
                        this.a0.schedule(this.b0, 2000L);
                    } else {
                        this.a0.schedule(this.b0, 2000L);
                    }
                }
                try {
                    if (getPackageManager().getPackageInfo(getPackageName(), 0).versionName.contains(d.a.a.a.a(3269313850933182757L)) || getPackageManager().getPackageInfo(getPackageName(), 0).versionName.contains(d.a.a.a.a(3269313846638215461L))) {
                        org.acra.a.b().a(d.a.a.a.a(3269313803688542501L), d.a.a.a.a(3269313726379131173L));
                    } else {
                        org.acra.a.b().a(d.a.a.a.a(3269312601097699621L), d.a.a.a.a(3269312523788288293L));
                    }
                    org.acra.a.b().a(d.a.a.a.a(3269312498018484517L), o1.H0);
                    if (o1.H0.isEmpty()) {
                        org.acra.a.b().a(d.a.a.a.a(3269312480838615333L), o1.Q);
                    }
                    org.acra.a.b().a(d.a.a.a.a(3269312463658746149L), o1.r0);
                } catch (PackageManager.NameNotFoundException e5) {
                    e5.printStackTrace();
                }
                B = getApplicationContext();
                o1.z1 = false;
                o1.t = true;
                o1.A1 = false;
                o1.C1 = false;
                o1.D1 = false;
                o1.E1 = false;
                o1.F1 = false;
                o1.B1 = false;
            } catch (Exception e6) {
                e = e6;
                e.printStackTrace();
            }
        } catch (Error e7) {
            e = e7;
            e.printStackTrace();
        }
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.menu_main, menu);
        return true;
    }

    @Override // androidx.appcompat.app.e, androidx.fragment.app.e, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        Log.i(d.a.a.a.a(3269316840230420773L), d.a.a.a.a(3269316801575715109L));
        o1.s = true;
    }

    @Override // androidx.appcompat.app.e, android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i2, KeyEvent keyEvent) {
        if (i2 == 4) {
            try {
                if (!o1.t && !com.e39.ak.e39ibus.app.t1.d.c0) {
                    z.l().q(R.id.container, new x2()).i();
                    return true;
                }
                if (!com.e39.ak.e39ibus.app.t1.d.c0) {
                    onBackPressed();
                    return true;
                }
                startActivityForResult(new Intent(this, (Class<?>) ActivityA.class), 7);
                Intent intent = new Intent(this, (Class<?>) ActivityA.class);
                intent.putExtra(d.a.a.a.a(3269318261864595749L), d.a.a.a.a(3269318210324988197L));
                intent.putExtra(d.a.a.a.a(3269318206030020901L), d.a.a.a.a(3269318111540740389L));
                startActivityForResult(intent, 7);
                return true;
            } catch (Exception unused) {
            }
        }
        return super.onKeyDown(i2, keyEvent);
    }

    @Override // android.app.Activity
    public void onMultiWindowModeChanged(boolean z2, Configuration configuration) {
        super.onMultiWindowModeChanged(z2, configuration);
        if (z2) {
            return;
        }
        com.e39.ak.e39ibus.app.j2.a.B0 = true;
    }

    @Override // androidx.fragment.app.e, android.app.Activity
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        B0(intent);
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        switch (menuItem.getItemId()) {
            case android.R.id.home:
                androidx.core.app.h.e(this);
                return true;
            case R.id.action_info /* 2131296438 */:
                startActivity(new Intent(this, (Class<?>) ActivityE.class));
                return true;
            case R.id.action_settings /* 2131296444 */:
                Intent intent = new Intent(this, (Class<?>) ActivityA.class);
                if (UsbService.w) {
                    startActivityForResult(intent, 7);
                } else {
                    startActivity(intent);
                }
                return true;
            case R.id.action_unlock /* 2131296446 */:
                startActivity(new Intent(this, (Class<?>) TestActivity.class));
                return true;
            default:
                return super.onOptionsItemSelected(menuItem);
        }
    }

    @Override // androidx.fragment.app.e, android.app.Activity
    public void onPause() {
        super.onPause();
        try {
            o1.s = true;
            Log.i(d.a.a.a.a(3269312854500770085L), d.a.a.a.a(3269312815846064421L));
            v0();
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        try {
            this.a0.cancel();
            unbindService(this.j0);
            unregisterReceiver(this.q0);
            b.o.a.a.b(this).e(this.Y);
            try {
                if (Build.VERSION.SDK_INT >= 24 ? isInMultiWindowMode() : false) {
                    return;
                }
                IntentFilter intentFilter = new IntentFilter();
                intentFilter.addAction(d.a.a.a.a(3269312768601424165L));
                intentFilter.addAction(d.a.a.a.a(3269312613982601509L));
                intentFilter.addAction(d.a.a.a.a(3269311385621954853L));
                intentFilter.addAction(d.a.a.a.a(3269311205233328421L));
                b.o.a.a.b(getApplicationContext()).c(this.k0, intentFilter);
            } catch (Exception e3) {
                e3.printStackTrace();
            }
        } catch (Exception e4) {
            e4.printStackTrace();
        }
    }

    @Override // androidx.fragment.app.e, androidx.activity.ComponentActivity, android.app.Activity
    public void onRequestPermissionsResult(int i2, String[] strArr, int[] iArr) {
        super.onRequestPermissionsResult(i2, strArr, iArr);
        if (i2 != 1) {
            if (i2 != 2) {
                return;
            }
            sendBroadcast(new Intent(d.a.a.a.a(3269305578826170661L)));
            if (iArr.length <= 0 || iArr[0] != 0) {
                return;
            }
            s0();
            return;
        }
        if (!isFinishing()) {
            runOnUiThread(new d0());
        }
        if (iArr.length <= 0 || iArr[0] != 0) {
            return;
        }
        com.e39.ak.e39ibus.app.p028.h hVar = this.M;
        if (hVar.f5661c) {
            hVar.i();
            this.M.f5661c = false;
        }
    }

    @Override // androidx.fragment.app.e, android.app.Activity
    public void onResume() {
        super.onResume();
        J = true;
        try {
            Log.i(d.a.a.a.a(3269312343399661861L), d.a.a.a.a(3269312287565087013L));
            o0();
            new Thread(new f0()).start();
            U();
            if (o1.y1) {
                x2.e0.setCurrentItem(x2.g0);
                o1.y1 = false;
                if (o1.n1 && o1.R0) {
                    com.e39.ak.e39ibus.app.j2.e eVar = (com.e39.ak.e39ibus.app.j2.e) x2.h0.h0(t0(R.id.viewpager, x2.g0));
                    if (eVar != null && eVar.f0()) {
                        eVar.Z1();
                    }
                } else {
                    o1.r = true;
                }
            }
            if (androidx.core.content.a.a(this, d.a.a.a.a(3269312253205348645L)) == 0 || androidx.core.content.a.a(this, d.a.a.a.a(3269312081406656805L)) == 0) {
                s0();
            }
            p1.I = false;
            o1.s = false;
            com.e39.ak.e39ibus.app.Widget.b.f4774a = true;
            b.o.a.a.b(getApplicationContext()).d(new Intent(d.a.a.a.a(3269313017709527333L)));
            new Handler().postDelayed(new g0(), 500L);
            invalidateOptionsMenu();
            this.R.getMenu().findItem(R.id.nav_expert).setVisible(com.e39.ak.e39ibus.app.m1.a.e0.booleanValue());
            this.R.getMenu().findItem(R.id.nav_v7update).setVisible(UsbService.w);
            if (y.getBoolean(getString(R.string.Key_UpdateCheck), true)) {
                com.e39.ak.e39ibus.app.p028.h hVar = this.M;
                if (!hVar.f5660b) {
                    hVar.f5660b = true;
                    hVar.j();
                    if (UsbService.w) {
                        com.e39.ak.e39ibus.app.p028.e eVar2 = this.N;
                        eVar2.f5626b = true;
                        eVar2.n();
                    }
                }
            }
            if (I) {
                I = false;
                if (!o1.t) {
                    z.l().q(R.id.container, new x2()).i();
                }
            }
            if (!y.getBoolean(getResources().getString(R.string.Key_Fullscreen), false)) {
                getWindow().clearFlags(1024);
            } else if (Build.VERSION.SDK_INT < 24 || !isInMultiWindowMode()) {
                getWindow().setFlags(1024, 1024);
            }
            if (y.getBoolean(getResources().getString(R.string.Key_ForceLandscapeMode), true)) {
                setRequestedOrientation(0);
            } else {
                setRequestedOrientation(-1);
            }
            B0(getIntent());
        } catch (Error | Exception e2) {
            e2.printStackTrace();
        }
    }

    @Override // com.e39.ak.e39ibus.app.j2.a.e2
    public void p(String str) {
    }

    public boolean q0(Context context) {
        return PreferenceManager.getDefaultSharedPreferences(context).getBoolean(d.a.a.a.a(3269314593962524965L), false);
    }

    void r0(SharedPreferences sharedPreferences) throws Throwable {
        try {
            new com.e39.ak.e39ibus.app.t2.a(this).c(new File(Environment.getExternalStorageDirectory().toString() + d.a.a.a.a(3269316599712252197L)));
            String string = sharedPreferences.getString(getString(R.string.Key_Theme), d.a.a.a.a(3269317514540286245L));
            x = string;
            V(string);
            this.a0 = new Timer();
            this.o0 = new j1();
            G = p0(getApplicationContext(), Locale.ENGLISH);
            o1.m2 = Integer.parseInt(sharedPreferences.getString(getString(R.string.key_texttime), d.a.a.a.a(3269317493065449765L)));
            o1.S0 = sharedPreferences.getString(getString(R.string.Key_language), Locale.getDefault().getLanguage());
            o1.T0 = Integer.parseInt(sharedPreferences.getString(getString(R.string.Key_BC), d.a.a.a.a(3269317501655384357L)));
            String string2 = sharedPreferences.getString(getString(R.string.key_bc_screen), d.a.a.a.a(3269317475885580581L));
            com.e39.ak.e39ibus.app.j2.a.M0 = string2;
            o1.O4 = !Objects.equals(string2, d.a.a.a.a(3269317454410744101L));
            UsbService.A = Integer.parseInt(sharedPreferences.getString(getString(R.string.key_flowcontrol), d.a.a.a.a(3269317415756038437L)));
            int i2 = Integer.parseInt(sharedPreferences.getString(getString(R.string.Key_Comfort_number), d.a.a.a.a(3269317389986234661L)));
            o1.u1 = i2;
            if (i2 == 0) {
                o1.v1 = false;
            } else {
                o1.v1 = true;
            }
            int i3 = Integer.parseInt(sharedPreferences.getString(getString(R.string.Key_Turn_Light), d.a.a.a.a(3269317398576169253L)));
            o1.y2 = i3;
            if (i3 == 0) {
                o1.s1 = false;
            } else {
                o1.s1 = true;
            }
            C = sharedPreferences.getString(getString(R.string.Key_PDC_image), d.a.a.a.a(3269317372806365477L));
            int i4 = Integer.parseInt(sharedPreferences.getString(getString(R.string.Key_automatic_close), d.a.a.a.a(3269317385691267365L)));
            o1.Z1 = i4;
            if (i4 == 0) {
                o1.Y1 = false;
            } else {
                o1.Y1 = true;
            }
            o1.U4 = sharedPreferences.getBoolean(getString(R.string.Key_mirrorfold), false);
            k2.j = sharedPreferences.getBoolean(getString(R.string.key_showsunroof), true);
            o1.l5 = sharedPreferences.getBoolean(getString(R.string.Key_ShutDown), false);
            o1.I4 = Integer.parseInt(sharedPreferences.getString(getString(R.string.Key_ComingHomeMemo), d.a.a.a.a(3269317359921463589L)));
            o1.J4 = Integer.parseInt(sharedPreferences.getString(getString(R.string.Key_LeavingHomeMemo), d.a.a.a.a(3269317368511398181L)));
            String string3 = getString(R.string.Key_ComingHome);
            o1.j5 = sharedPreferences.getBoolean(getString(R.string.Key_LeavingHome), false);
            o1.i5 = sharedPreferences.getBoolean(string3, false);
            com.e39.ak.e39ibus.app.j2.a.l0 = sharedPreferences.getBoolean(getString(R.string.Key_ShowResetButtons), false);
            o1.z5 = sharedPreferences.getBoolean(getString(R.string.Key_automatic_Code), false);
            try {
                o1.y5 = Integer.parseInt(sharedPreferences.getString(getString(R.string.Key_Code), d.a.a.a.a(3269317342741594405L)));
                com.e39.ak.e39ibus.app.j2.a.H0 = Integer.parseInt(sharedPreferences.getString(getString(R.string.Key_FuelLevel_Max), d.a.a.a.a(3269317351331528997L)));
            } catch (NumberFormatException e2) {
                e2.printStackTrace();
            }
            o1.W4 = sharedPreferences.getBoolean(getString(R.string.Key_showvolume), false);
            o1.v5 = sharedPreferences.getBoolean(getString(R.string.Key_OBDScreenOn), false);
            o1.Y4 = sharedPreferences.getBoolean(getString(R.string.Key_comfortclose), false);
            o1.b0 = Double.parseDouble(sharedPreferences.getString(getString(R.string.key_oil_factor), d.a.a.a.a(3269317321266757925L)));
            o1.v2 = Double.parseDouble(sharedPreferences.getString(getString(R.string.Key_VoltageCalc), d.a.a.a.a(3269317304086888741L)));
            getString(R.string.Key_Code);
            o1.z5 = sharedPreferences.getBoolean(getString(R.string.Key_automatic_Code), false);
            String string4 = getString(R.string.Key_Mileage_Req);
            HashSet hashSet = new HashSet();
            if (sharedPreferences.getBoolean(string4, true)) {
                hashSet.add(getString(R.string.Mileage_Req_title));
                hashSet.add(getString(R.string.IgnitionRequest));
                hashSet.add(getString(R.string.CoolantRequest));
                hashSet.add(getString(R.string.IKE_StatusRequest));
                sharedPreferences.edit().putStringSet(getString(R.string.Key_IKERequests), hashSet).apply();
            }
            o1.g1 = sharedPreferences.getStringSet(getString(R.string.Key_IKERequests), hashSet).toString();
            o1.b2 = sharedPreferences.getBoolean(getString(R.string.key_automatic_open), false);
            o1.G3 = sharedPreferences.getBoolean(getString(R.string.key_automatic_open2), false);
            com.e39.ak.e39ibus.app.j2.a.N0 = sharedPreferences.getBoolean(getString(R.string.key_doorsopen), true);
            o1.V0 = sharedPreferences.getBoolean(getString(R.string.key_automatic_mirror_driver), false);
            boolean z2 = sharedPreferences.getBoolean(getString(R.string.key_automatic_mirror), false);
            o1.G4 = z2;
            o1.X0 = z2;
            o1.e4 = Integer.parseInt(sharedPreferences.getString(getString(R.string.key_mirror_time), d.a.a.a.a(3269317286907019557L)));
            o1.f4 = Integer.parseInt(sharedPreferences.getString(getString(R.string.key_mirror_time_driver), d.a.a.a.a(3269317282612052261L)));
            o1.l2 = sharedPreferences.getString(getString(R.string.Key_ike_text), d.a.a.a.a(3269317261137215781L));
            o1.k2 = Integer.parseInt(sharedPreferences.getString(getString(R.string.Key_ike_gong), d.a.a.a.a(3269317205302640933L)));
            o1.W3 = sharedPreferences.getBoolean(getString(R.string.Key_auc), false);
            o1.P0 = sharedPreferences.getBoolean(d.a.a.a.a(3269317213892575525L), false);
            com.e39.ak.e39ibus.app.j2.e.c0 = sharedPreferences.getBoolean(getString(R.string.Key_PDC_front), true);
            o1.U0 = sharedPreferences.getBoolean(getString(R.string.Key_PDC_switch), false);
            o1.R3 = sharedPreferences.getBoolean(getString(R.string.Key_PDC_switch2), false);
            o1.d0 = sharedPreferences.getString(getString(R.string.key_oil_calc), d.a.a.a.a(3269317196712706341L));
            com.e39.ak.e39ibus.app.j2.a.r0 = sharedPreferences.getString(getString(R.string.Key_unit_speed), d.a.a.a.a(3269317136583164197L));
            com.e39.ak.e39ibus.app.j2.a.A0 = sharedPreferences.getString(getString(R.string.Key_unit_time), d.a.a.a.a(3269317115108327717L));
            com.e39.ak.e39ibus.app.j2.a.v0 = sharedPreferences.getString(getString(R.string.Key_unit_consumption), d.a.a.a.a(3269317097928458533L));
            com.e39.ak.e39ibus.app.j2.a.t0 = sharedPreferences.getString(getString(R.string.Key_unit_range), d.a.a.a.a(3269317089338523941L));
            com.e39.ak.e39ibus.app.j2.a.w0 = sharedPreferences.getString(getString(R.string.Key_unit_temperature), d.a.a.a.a(3269317076453622053L));
            boolean z3 = sharedPreferences.getBoolean(getString(R.string.Key_Coolant_Colors), true);
            o1.U = z3;
            o1.W = z3;
            int i5 = Integer.parseInt(sharedPreferences.getString(getString(R.string.Key_Coolant_temperature), d.a.a.a.a(3269317046388850981L)));
            o1.h2 = i5;
            o1.Y = i5;
            o1.h2 = i5 + 15;
            o1.i2 = o1.Y - 15;
            o1.i1 = sharedPreferences.getBoolean(getString(R.string.Key_SetClockDate), true);
            o1.e1 = sharedPreferences.getBoolean(getString(R.string.Key_PDCToIKE), false);
            o1.j1 = sharedPreferences.getBoolean(getString(R.string.Key_ShowVoltage), true);
            o1.k1 = sharedPreferences.getBoolean(getString(R.string.Key_ShowFuelLevel), true);
            o1.w5 = sharedPreferences.getBoolean(getString(R.string.Key_ShowPower), true);
            o1.I2 = sharedPreferences.getBoolean(getString(R.string.Key_CorneringComfortBlink), false);
            o1.t1 = sharedPreferences.getBoolean(getString(R.string.Key_CorneringLightAlwaysOn), false);
            com.e39.ak.e39ibus.app.f1.a.f5055a = sharedPreferences.getBoolean(getString(R.string.key_DSPStartAtEngineStart), false);
            o1.h1 = sharedPreferences.getInt(d.a.a.a.a(3269317033503949093L), 0);
            Set<String> setEmptySet = Collections.emptySet();
            String string5 = getString(R.string.Key_DRL);
            try {
                o1.c3 = sharedPreferences.getStringSet(getString(R.string.Key_DRL), setEmptySet).toString();
                w = sharedPreferences.getStringSet(getString(R.string.key_GPS_data), setEmptySet).toString();
                System.out.println(w);
                if (Objects.equals(w, d.a.a.a.a(3269315878157746469L)) && !sharedPreferences.getBoolean(d.a.a.a.a(3269315865272844581L), false)) {
                    HashSet hashSet2 = new HashSet();
                    hashSet2.add(d.a.a.a.a(3269315822323171621L));
                    hashSet2.add(d.a.a.a.a(3269315783668465957L));
                    sharedPreferences.edit().putStringSet(getString(R.string.key_GPS_data), hashSet2).apply();
                    w = d.a.a.a.a(3269315740718792997L);
                }
            } catch (ClassCastException e3) {
                e3.printStackTrace();
                o1.c3 = sharedPreferences.getString(getString(R.string.Key_DRL), d.a.a.a.a(3269315684884218149L));
            }
            if (!o1.c3.contains(d.a.a.a.a(3269315680589250853L))) {
                sharedPreferences.edit().putStringSet(string5, setEmptySet).apply();
            }
            o1.H2 = Integer.parseInt(sharedPreferences.getString(getString(R.string.key_DRL_ignition), d.a.a.a.a(3269315654819447077L)));
            String str = o1.c3;
            if (str.contains(d.a.a.a.a(3269315663409381669L))) {
                o1.d3 = true;
            } else {
                o1.d3 = false;
            }
            if (str.contains(d.a.a.a.a(3269315603279839525L))) {
                o1.i3 = true;
            } else {
                o1.i3 = false;
            }
            if (str.contains(d.a.a.a.a(3269315581805003045L))) {
                o1.e3 = true;
            } else {
                o1.e3 = false;
            }
            if (str.contains(d.a.a.a.a(3269315564625133861L))) {
                o1.j3 = true;
            } else {
                o1.j3 = false;
            }
            if (!o1.d3 && !o1.i3 && !o1.e3 && !o1.j3) {
                o1.e();
            } else if (!o1.n.f5554d && o1.L0 >= o1.H2) {
                o1.f();
            }
            o1.Z = sharedPreferences.getBoolean(getString(R.string.Key_AuxHeat), false);
            com.e39.ak.e39ibus.app.f1.a.f5061g = sharedPreferences.getInt(getString(R.string.Key_DSP_start_level), 30);
            k1.f5412b = Float.parseFloat(sharedPreferences.getString(getString(R.string.Key_FuelFactor), d.a.a.a.a(3269315530265395493L)));
            if (sharedPreferences.getBoolean(getString(R.string.Key_MmodelFactor), false)) {
                k1.f5413c = 1.2f;
            } else {
                k1.f5413c = 1.0f;
            }
            k1.f5414d = Float.parseFloat(sharedPreferences.getString(getString(R.string.Key_OilAmFactor), d.a.a.a.a(3269315504495591717L)));
            k1.f5415e = Float.parseFloat(sharedPreferences.getString(getString(R.string.Key_ViscoFactor), d.a.a.a.a(3269315487315722533L)));
            if (sharedPreferences.getBoolean(getString(R.string.Key_OdoFactor), false)) {
                k1.f5416f = 1.05f;
            } else {
                k1.f5416f = 1.0f;
            }
            if (sharedPreferences.getBoolean(getString(R.string.Key_GearboxFactor), false)) {
                k1.f5417g = 1.05f;
            } else {
                k1.f5417g = 1.0f;
            }
            com.e39.ak.e39ibus.app.j2.a.m0 = sharedPreferences.getString(getString(R.string.Key_OBC_margin), d.a.a.a.a(3269315465840886053L));
            com.e39.ak.e39ibus.app.j2.a.n0 = Integer.parseInt(sharedPreferences.getString(getString(R.string.Key_Progress_transparency), d.a.a.a.a(3269315444366049573L)));
            q2.p = sharedPreferences.getBoolean(getString(R.string.Key_PowerUnit), true);
            q2.j = Double.parseDouble(sharedPreferences.getString(getString(R.string.Key_CWValue), d.a.a.a.a(3269315418596245797L)));
            q2.k = Double.parseDouble(sharedPreferences.getString(getString(R.string.Key_FrontalArea), d.a.a.a.a(3269315397121409317L)));
            q2.l = Double.parseDouble(sharedPreferences.getString(getString(R.string.Key_AirDensity), d.a.a.a.a(3269315392826442021L)));
            q2.n = Double.parseDouble(sharedPreferences.getString(getString(R.string.Key_RollingResistance), d.a.a.a.a(3269315375646572837L)));
            q2.o = Double.parseDouble(sharedPreferences.getString(getString(R.string.Key_EarthAcceleration), d.a.a.a.a(3269316432208527653L)));
            q2.u = Integer.parseInt(sharedPreferences.getString(getString(R.string.Key_CarWeight), d.a.a.a.a(3269316410733691173L)));
            q2.r = Integer.parseInt(sharedPreferences.getString(getString(R.string.Key_MaximumPower), d.a.a.a.a(3269316406438723877L)));
            com.e39.ak.e39ibus.app.j2.a.E0 = Integer.parseInt(sharedPreferences.getString(getString(R.string.Key_Enginge_speed_max), d.a.a.a.a(3269316389258854693L)));
            com.e39.ak.e39ibus.app.j2.a.G0 = Integer.parseInt(sharedPreferences.getString(getString(R.string.Key_RPM_gong), d.a.a.a.a(3269316367784018213L)));
            o1.L5 = Integer.parseInt(sharedPreferences.getString(getString(R.string.Key_Shutdown_telegram), d.a.a.a.a(3269316329129312549L)));
            o1.O5 = Integer.parseInt(sharedPreferences.getString(getString(R.string.Key_SunroofTelegram), d.a.a.a.a(3269316337719247141L)));
            o1.T2 = sharedPreferences.getString(getString(R.string.Key_OpenCloseTelegram), d.a.a.a.a(3269316311949443365L));
            q2.q = sharedPreferences.getBoolean(getString(R.string.Key_HeightCalc), false);
            com.e39.ak.e39ibus.app.j2.a.F0 = sharedPreferences.getBoolean(getString(R.string.Key_Warning_Gong), false);
            com.e39.ak.e39ibus.app.j2.a.D0 = sharedPreferences.getBoolean(getString(R.string.Key_MIDRequests), false);
            o1.A5 = sharedPreferences.getBoolean(getString(R.string.Key_SWBap), false);
            com.e39.ak.e39ibus.app.m1.a.e0 = Boolean.valueOf(sharedPreferences.getBoolean(getString(R.string.Key_ExpertMode), false));
            o1.R0 = sharedPreferences.getBoolean(getString(R.string.Key_BFD), false);
            o1.m1 = sharedPreferences.getBoolean(getString(R.string.Key_Popup_music_broadcasts), false);
            o1.B5 = sharedPreferences.getBoolean(getString(R.string.Key_IKE_music_broadcasts), false);
            com.e39.ak.e39ibus.app.j2.a.o0 = sharedPreferences.getString(getString(R.string.Key_FontSize), d.a.a.a.a(3269316303359508773L));
            o1.c2 = sharedPreferences.getInt(getString(R.string.Key_TurnLight_OT), 1000);
            o1.T = sharedPreferences.getInt(getString(R.string.Key_IKE_scroll_speed), 500);
            o1.d2 = sharedPreferences.getInt(getString(R.string.Key_CloseWindows), 0);
            v1.F0 = (boolean[][]) Array.newInstance((Class<?>) boolean.class, 100, 23);
            v1.G0 = new int[100];
            o1.Y2 = sharedPreferences.getBoolean(d.a.a.a.a(3269316256114868517L), false);
            o1.Z2 = sharedPreferences.getInt(d.a.a.a.a(3269316230345064741L) + String.valueOf(0) + d.a.a.a.a(3269316144445718821L), 0);
            o1.v = sharedPreferences.getBoolean(getString(R.string.Key_ReverseVolumeActive), false);
            o1.N1 = sharedPreferences.getInt(getString(R.string.Key_ReverseVolume), 10);
            com.e39.ak.e39ibus.app.f1.a.t = sharedPreferences.getBoolean(getString(R.string.Key_FixedRadioVolume), false);
            o1.O1 = sharedPreferences.getInt(getString(R.string.Key_BFDOnTime), 3000);
            com.e39.ak.e39ibus.app.f1.a.s = sharedPreferences.getInt(getString(R.string.Key_DSP_second_start_delay), 3);
            o1.D5 = sharedPreferences.getStringSet(getString(R.string.Key_DABBroadcasts), setEmptySet).toString();
            o1.Q2 = sharedPreferences.getBoolean(getString(R.string.Key_MirrorDoors), false);
            o1.r2 = sharedPreferences.getStringSet(getString(R.string.Key_ConvertOBCUnits), setEmptySet).toString();
            o1.t2 = sharedPreferences.getBoolean(getString(R.string.Key_MPGUSA), true);
            String string6 = sharedPreferences.getStringSet(getString(R.string.Key_CHStart), setEmptySet).toString();
            o1.s2 = string6;
            if (Objects.equals(string6, d.a.a.a.a(3269316101496045861L)) && !sharedPreferences.getBoolean(d.a.a.a.a(3269316088611143973L), false)) {
                HashSet hashSet3 = new HashSet();
                hashSet3.add(d.a.a.a.a(3269316045661471013L));
                sharedPreferences.edit().putStringSet(getString(R.string.Key_CHStart), hashSet3).apply();
                o1.s2 = d.a.a.a.a(3269316019891667237L);
            }
            com.e39.ak.e39ibus.app.j2.a.y0 = sharedPreferences.getString(getString(R.string.Key_FuelLevelUnit), d.a.a.a.a(3269316002711798053L));
            DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
            double d2 = (sharedPreferences.getInt(getString(R.string.Key_ToolbarSize), 60) * displayMetrics.heightPixels) / displayMetrics.densityDpi;
            Double.isNaN(d2);
            x2.f0 = (int) (d2 / 2.5d);
            o1.l1 = sharedPreferences.getBoolean(getString(R.string.Key_ShowWarmUp), true);
            o1.c5 = sharedPreferences.getInt(getString(R.string.Key_ComfortCloseDuration), 3000);
            o1.y = sharedPreferences.getBoolean(getString(R.string.Key_ReverseVolumePDC), false);
            o1.P5 = sharedPreferences.getBoolean(getString(R.string.Key_SDVC), false);
            k2.f5426i = sharedPreferences.getBoolean(getString(R.string.Key_Bonnet), true);
            com.e39.ak.e39ibus.app.j2.a.R0 = sharedPreferences.getBoolean(getString(R.string.Key_ShowWarnings), true);
            o1.N4 = sharedPreferences.getBoolean(getString(R.string.Key_PDCDisplay), true);
            o1.C5 = sharedPreferences.getBoolean(getString(R.string.Key_SwitchTitleArtist), false);
            o1.X4 = sharedPreferences.getBoolean(getString(R.string.Key_VolumeSpeaker), true);
            o1.a5 = sharedPreferences.getBoolean(getString(R.string.Key_SunroofComfortClose), true);
            com.e39.ak.e39ibus.app.j2.a.Q0 = Objects.equals(sharedPreferences.getString(getString(R.string.Key_TrackInfoPosition), d.a.a.a.a(3269316011301732645L)), d.a.a.a.a(3269315994121863461L));
            com.e39.ak.e39ibus.app.j2.a.O0 = !Objects.equals(sharedPreferences.getString(getString(R.string.Key_TrackInfoPosition), d.a.a.a.a(3269315976941994277L)), d.a.a.a.a(3269315959762125093L)) && sharedPreferences.getBoolean(getString(R.string.Key_TrackInfo), true);
            com.e39.ak.e39ibus.app.j2.a.P0 = sharedPreferences.getBoolean(getString(R.string.Key_TrackControlButtons), true);
            o1.Z4 = sharedPreferences.getBoolean(getString(R.string.Key_E46ComfortCloseTest), false);
            o1.x5 = sharedPreferences.getBoolean(getString(R.string.Key_ShowMileage), true);
            o1.H3 = sharedPreferences.getBoolean(getString(R.string.key_automatic_open3), false);
            o1.b5 = sharedPreferences.getBoolean(getString(R.string.Key_ComfortCloseWindows), true);
            o1.M4 = sharedPreferences.getBoolean(getString(R.string.Key_PDCPopUp), false);
            o1.j2 = Integer.valueOf(sharedPreferences.getString(getString(R.string.Key_MileageAdaption), d.a.a.a.a(3269315921107419429L))).intValue();
            o1.O0 = sharedPreferences.getBoolean(getString(R.string.Key_E38LM), false);
            o1.m5 = sharedPreferences.getBoolean(getString(R.string.Key_ExternVA), false);
            o1.f3 = sharedPreferences.getBoolean(getString(R.string.Key_HighWayLights), false);
            o1.h3 = sharedPreferences.getInt(getString(R.string.Key_HighWayLights_value), Objects.equals(com.e39.ak.e39ibus.app.j2.a.r0, d.a.a.a.a(3269314795825987877L)) ? 70 : 110);
            k2.l = sharedPreferences.getBoolean(getString(R.string.Key_ShowOpenRearWindows), true);
            q2.f5722a = Integer.parseInt(sharedPreferences.getString(getString(R.string.Key_MaximumTorque), d.a.a.a.a(3269314778646118693L)));
            if (sharedPreferences.getBoolean(d.a.a.a.a(3269314761466249509L), false)) {
                UsbService.w = true;
                com.e39.ak.e39ibus.app.t1.c.K(true);
            }
            o1.f0 = sharedPreferences.getFloat(d.a.a.a.a(3269314757171282213L), 0.55f);
            o1.g0 = sharedPreferences.getFloat(d.a.a.a.a(3269314705631674661L), 0.15f);
            k2.f5425h = sharedPreferences.getBoolean(d.a.a.a.a(3269314654092067109L), false);
            o1.V4 = sharedPreferences.getBoolean(getString(R.string.Key_MirrorUnfoldingEngine), false);
        } catch (Exception e4) {
            e4.printStackTrace();
            runOnUiThread(new o());
        }
    }

    public void s0() {
        try {
            if (!Objects.equals(w, d.a.a.a.a(3269305711970156837L)) || o1.w5) {
                if (A == null) {
                    A = (LocationManager) getSystemService(d.a.a.a.a(3269305673315451173L));
                }
                boolean zIsProviderEnabled = true;
                try {
                    zIsProviderEnabled = A.isProviderEnabled(d.a.a.a.a(3269305651840614693L));
                } catch (Exception unused) {
                }
                if (zIsProviderEnabled || y.getBoolean(d.a.a.a.a(3269305634660745509L), false)) {
                    return;
                }
                try {
                    new Handler().postDelayed(new c0(), 2000L);
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
        } catch (Error | Exception unused2) {
        }
    }

    public void sendViewToBack(View view) {
        ViewGroup viewGroup = (ViewGroup) view.getParent();
        if (viewGroup != null) {
            viewGroup.removeView(view);
            viewGroup.addView(view, 0);
        }
    }

    public void u0(String str) {
        if (Objects.equals(str, d.a.a.a.a(3269305862294012197L))) {
            return;
        }
        new Thread(new b0(str)).start();
    }

    public void v0() {
        try {
            if (y.getString(getString(R.string.Key_QuickLaunchSize), d.a.a.a.a(3269315173783109925L)).equals(d.a.a.a.a(3269315182373044517L))) {
                return;
            }
            ((FrameLayout) findViewById(R.id.container)).removeView(this.g0);
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:23:0x008a  */
    public void y0() {
        byte b2;
        String string = y.getString(getString(R.string.Key_Theme), d.a.a.a.a(3269315036344156453L));
        switch (string.hashCode()) {
            case -1650372460:
                if (!string.equals(d.a.a.a.a(3269314898905202981L))) {
                    b2 = -1;
                } else {
                    b2 = 5;
                }
                break;
            case 82033:
                if (!string.equals(d.a.a.a.a(3269314980509581605L))) {
                    b2 = -1;
                } else {
                    b2 = 2;
                }
                break;
            case 2073722:
                if (!string.equals(d.a.a.a.a(3269314963329712421L))) {
                    b2 = -1;
                } else {
                    b2 = 3;
                }
                break;
            case 69066467:
                if (!string.equals(d.a.a.a.a(3269314941854875941L))) {
                    b2 = -1;
                } else {
                    b2 = 4;
                }
                break;
            case 73417974:
                if (!string.equals(d.a.a.a.a(3269315032049189157L))) {
                    b2 = -1;
                } else {
                    b2 = 0;
                }
                break;
            case 83549193:
                if (!string.equals(d.a.a.a.a(3269314989099516197L))) {
                    b2 = -1;
                } else {
                    b2 = 1;
                }
                break;
            default:
                b2 = -1;
                break;
        }
        int i2 = R.color.color_amber;
        int i3 = R.color.white;
        if (b2 == 0) {
            i3 = R.color.black;
        } else if (b2 == 1) {
            i2 = R.color.white;
        } else if (b2 == 2) {
            i2 = R.color.red;
        } else if (b2 == 3) {
            i2 = R.color.blue;
        } else if (b2 == 4) {
            i2 = R.color.green;
        } else if (b2 == 5) {
            i2 = R.color.yellow;
        }
        int iC = androidx.core.content.a.c(this, i3);
        int iC2 = androidx.core.content.a.c(this, i2);
        ColorStateList colorStateList = new ColorStateList(new int[][]{new int[]{android.R.attr.state_checked}, new int[]{android.R.attr.state_enabled}, new int[]{android.R.attr.state_pressed}, new int[]{android.R.attr.state_focused}, new int[]{android.R.attr.state_pressed}}, new int[]{iC, iC, iC, iC, iC});
        ColorStateList colorStateList2 = new ColorStateList(new int[][]{new int[]{android.R.attr.state_checked}, new int[]{android.R.attr.state_enabled}, new int[]{android.R.attr.state_pressed}, new int[]{android.R.attr.state_focused}, new int[]{android.R.attr.state_pressed}}, new int[]{iC2, iC2, iC2, iC2, iC2});
        this.R.setItemTextColor(colorStateList);
        this.R.setItemIconTintList(colorStateList2);
    }

    void z0(String str) {
        View viewInflate = getLayoutInflater().inflate(R.layout.custom_toast, (ViewGroup) findViewById(R.id.custom_toast_container));
        ((TextView) viewInflate.findViewById(R.id.text)).setText(str);
        Toast toast = new Toast(this);
        toast.setGravity(16, 0, 150);
        toast.setDuration(1);
        toast.setView(viewInflate);
        toast.show();
    }
}
