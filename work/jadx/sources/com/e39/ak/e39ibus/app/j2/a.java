package com.e39.ak.e39ibus.app.j2;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.ClipData;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Point;
import android.graphics.PorterDuff;
import android.graphics.drawable.BitmapDrawable;
import android.media.MediaPlayer;
import android.os.Build;
import android.os.Bundle;
import android.os.CountDownTimer;
import android.os.Handler;
import android.preference.PreferenceManager;
import android.text.TextUtils;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.Display;
import android.view.DragEvent;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.AlphaAnimation;
import android.view.animation.Animation;
import android.view.animation.TranslateAnimation;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.FrameLayout;
import android.widget.GridView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import android.widget.Space;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.Switch;
import android.widget.TableLayout;
import android.widget.TableRow;
import android.widget.TextClock;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import com.e39.ak.e39ibus.app.MainActivity;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.UsbService;
import com.e39.ak.e39ibus.app.k2;
import com.e39.ak.e39ibus.app.q2;
import com.e39.ak.e39ibus.app.u2;
import com.e39.ak.e39ibus.app.v2;
import com.e39.ak.e39ibus.app.x2;
import com.e39.ak.e39ibus.app.y2;
import java.io.FileInputStream;
import java.io.IOException;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.security.cert.CertificateException;
import java.text.DateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Collections;
import java.util.HashSet;
import java.util.Locale;
import java.util.Objects;
import java.util.Set;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: compiled from: Bordcomputer.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends Fragment implements View.OnClickListener {
    static TimerTask A1;
    static Timer B1;
    static TimerTask C1;
    public static boolean D0;
    static Timer D1;
    static TimerTask E1;
    static int J1;
    static CountDownTimer M1;
    static com.e39.ak.e39ibus.app.b2 W0;
    static Timer Z0;
    static TimerTask a1;
    static Timer b1;
    static TimerTask c1;
    static Timer d1;
    static TimerTask e1;
    static Timer f1;
    static TimerTask g1;
    static Timer h1;
    public static boolean i0;
    static TimerTask i1;
    static Timer j1;
    static TimerTask k1;
    static Timer l1;
    static TimerTask m1;
    static Timer n1;
    static TimerTask o1;
    static Timer p1;
    static TimerTask q1;
    static Timer r1;
    static TimerTask s1;
    static Timer t1;
    static TimerTask u1;
    static Timer v1;
    static TimerTask w1;
    static Timer x1;
    static TimerTask y1;
    static Timer z1;
    ImageView A3;
    TableLayout B2;
    ProgressBar B3;
    ProgressBar C3;
    ProgressBar D3;
    ProgressBar E3;
    ArrayList<String> E4;
    TextView F2;
    ProgressBar F3;
    TextView G2;
    ProgressBar G3;
    TextView H2;
    ProgressBar H3;
    TextView I2;
    ProgressBar I3;
    TextView J2;
    ProgressBar J3;
    TextView K2;
    RelativeLayout K3;
    TextView L2;
    RelativeLayout L3;
    TextView M2;
    RelativeLayout M3;
    TextView N2;
    RelativeLayout N3;
    private com.e39.ak.e39ibus.app.j1 N4;
    Timer O1;
    TextView O2;
    RelativeLayout O3;
    private com.e39.ak.e39ibus.app.g1 O4;
    TimerTask P1;
    TextView P2;
    RelativeLayout P3;
    Timer Q1;
    TextView Q2;
    RelativeLayout Q3;
    TimerTask R1;
    TextView R2;
    RelativeLayout R3;
    private e2 R4;
    TextView S2;
    RelativeLayout S3;
    Timer S4;
    TextView T2;
    RelativeLayout T3;
    TimerTask T4;
    TextView U2;
    RelativeLayout U3;
    com.e39.ak.e39ibus.app.j2.c.a.b U4;
    TextView V2;
    RelativeLayout V3;
    TextView W2;
    RelativeLayout W3;
    TextView X2;
    RelativeLayout X3;
    TextView Y2;
    RelativeLayout Y3;
    TextView Z2;
    RelativeLayout Z3;
    TextView a3;
    Button a4;
    TextView b3;
    Button b4;
    v2 c2;
    TextView c3;
    Button c4;
    long d2;
    TextView d3;
    Button d4;
    TextView e3;
    ImageView e4;
    public com.e39.ak.e39ibus.app.s0 f2;
    TextView f3;
    ImageView f4;
    boolean g2;
    TextView g3;
    boolean g4;
    TextView h3;
    Animation i2;
    TextView i3;
    TextView j3;
    TextView j4;
    TextView k3;
    TextView l3;
    int l4;
    TextView m3;
    TextView n3;
    TextView o3;
    TextView p3;
    TextView q3;
    TextView r3;
    TextView s3;
    TextView t3;
    TextView u3;
    com.e39.ak.e39ibus.app.e1 u4;
    TextView v3;
    String w2;
    TextView w3;
    ArrayList<TextView> x2;
    TextClock x3;
    ArrayList<RelativeLayout> y2;
    ImageView y3;
    SharedPreferences y4;
    ImageView z3;
    Context z4;
    public static final String c0 = d.a.a.a.a(3269091852663587109L);
    public static final String d0 = d.a.a.a.a(3269091706634699045L);
    public static final String e0 = d.a.a.a.a(3269090443914314021L);
    static final String g0 = d.a.a.a.a(3269090439619346725L);
    static final String h0 = d.a.a.a.a(3269090383784771877L);
    static final String f0 = MainActivity.class.getSimpleName();
    public static boolean j0 = false;
    public static boolean k0 = false;
    public static boolean l0 = false;
    public static String m0 = d.a.a.a.a(3269090216281047333L);
    public static int n0 = 0;
    public static String o0 = d.a.a.a.a(3269090177626341669L);
    public static boolean p0 = false;
    public static String q0 = d.a.a.a.a(3269090147561570597L);
    public static String r0 = d.a.a.a.a(3269090126086734117L);
    public static String s0 = d.a.a.a.a(3269090087432028453L);
    public static String t0 = d.a.a.a.a(3269090091726995749L);
    public static String u0 = d.a.a.a.a(3269090078842093861L);
    public static String v0 = d.a.a.a.a(3269090035892420901L);
    public static String w0 = d.a.a.a.a(3269090027302486309L);
    public static String x0 = d.a.a.a.a(3269089997237715237L);
    public static String y0 = d.a.a.a.a(3269089984352813349L);
    public static String z0 = d.a.a.a.a(3269089992942747941L);
    public static String A0 = d.a.a.a.a(3269089971467911461L);
    public static boolean B0 = false;
    public static boolean C0 = false;
    public static int E0 = 6500;
    public static boolean F0 = false;
    public static int G0 = 3000;
    public static int H0 = 65;
    public static boolean I0 = false;
    public static boolean J0 = false;
    public static boolean K0 = false;
    public static boolean L0 = false;
    public static String M0 = d.a.a.a.a(3269091053799670053L);
    public static boolean N0 = true;
    public static boolean O0 = true;
    public static boolean P0 = true;
    public static boolean Q0 = true;
    public static boolean R0 = true;
    static String S0 = d.a.a.a.a(3269090997965095205L);
    static boolean T0 = false;
    static boolean U0 = false;
    static boolean V0 = false;
    static int X0 = 0;
    static boolean Y0 = false;
    static boolean F1 = false;
    static boolean G1 = true;
    static boolean H1 = false;
    public static boolean I1 = false;
    private static boolean K1 = false;
    public static boolean L1 = false;
    public static boolean N1 = false;
    final String S1 = d.a.a.a.a(3269080707223453989L);
    final String T1 = d.a.a.a.a(3269080681453650213L);
    final String U1 = d.a.a.a.a(3269080621324108069L);
    final String V1 = d.a.a.a.a(3269079500337643813L);
    final String W1 = d.a.a.a.a(3269079444503068965L);
    final String X1 = d.a.a.a.a(3269079362898690341L);
    final String Y1 = d.a.a.a.a(3269079307064115493L);
    final String Z1 = d.a.a.a.a(3269079225459736869L);
    boolean a2 = false;
    boolean b2 = false;
    long e2 = 0;
    int h2 = 0;
    ArrayList<String> j2 = new ArrayList<>();
    long k2 = 0;
    int l2 = 0;
    boolean m2 = false;
    boolean n2 = false;
    boolean o2 = false;
    boolean p2 = false;
    boolean q2 = false;
    boolean r2 = false;
    boolean s2 = false;
    boolean t2 = false;
    boolean u2 = false;
    int v2 = 0;
    String z2 = d.a.a.a.a(3269079165330194725L);
    String A2 = d.a.a.a.a(3269079118085554469L);
    ArrayList<Integer> C2 = new ArrayList<>();
    boolean D2 = false;
    boolean E2 = false;
    boolean h4 = true;
    boolean i4 = false;
    boolean k4 = false;
    int m4 = 36;
    long n4 = 100;
    boolean o4 = false;
    int p4 = 0;
    CountDownTimer q4 = new CountDownTimerC0113a(com.e39.ak.e39ibus.app.k1.c() * 1000, 2000);
    boolean r4 = false;
    CountDownTimer s4 = new l(10000, 500);
    CountDownTimer t4 = new w(5000, 500);
    boolean v4 = false;
    boolean w4 = false;
    CharSequence x4 = d.a.a.a.a(3269079066545946917L);
    int A4 = 0;
    int B4 = 0;
    boolean C4 = false;
    boolean D4 = false;
    int F4 = 0;
    boolean G4 = false;
    View H4 = null;
    int I4 = -1;
    long J4 = 0;
    private final BroadcastReceiver K4 = new h0();
    private final BroadcastReceiver L4 = new s0();
    private final BroadcastReceiver M4 = new d1();
    private float P4 = 0.0f;
    private float Q4 = 0.0f;

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: Bordcomputer.java */
    class CountDownTimerC0113a extends CountDownTimer {

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$a$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: Bordcomputer.java */
        class RunnableC0114a implements Runnable {
            RunnableC0114a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                try {
                    int i2 = a.J1 + 2;
                    a.J1 = i2;
                    a aVar = a.this;
                    ProgressBar progressBar = aVar.B3;
                    if (progressBar == null || aVar.q2 || aVar.r2) {
                        return;
                    }
                    progressBar.setProgress((((i2 * 100) / com.e39.ak.e39ibus.app.k1.c()) / 2) + 50);
                } catch (Exception unused) {
                }
            }
        }

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$a$b */
        /* JADX INFO: compiled from: Bordcomputer.java */
        class b implements Runnable {
            b() {
            }

            @Override // java.lang.Runnable
            public void run() {
                try {
                    a aVar = a.this;
                    ProgressBar progressBar = aVar.B3;
                    if (progressBar != null && !aVar.q2 && !aVar.r2) {
                        progressBar.setProgress(100);
                    }
                    ImageView imageView = a.this.y3;
                    if (imageView != null) {
                        imageView.setImageResource(R.drawable.engine_icon);
                    }
                    a aVar2 = a.this;
                    if (aVar2.K2 == null || aVar2.q2 || aVar2.r2) {
                        return;
                    }
                    if (MainActivity.x.equals(d.a.a.a.a(3269055229477454117L))) {
                        a aVar3 = a.this;
                        aVar3.K2.setTextColor(aVar3.R().getColor(R.color.black));
                    } else {
                        a aVar4 = a.this;
                        aVar4.K2.setTextColor(aVar4.R().getColor(R.color.white));
                    }
                    a aVar5 = a.this;
                    aVar5.K2.setText(aVar5.R().getString(R.string.Engine_ready));
                    a.this.K2.setTypeface(null, 0);
                    com.e39.ak.e39ibus.app.o1.O = a.this.R().getString(R.string.Engine_ready);
                } catch (Exception unused) {
                }
            }
        }

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$a$c */
        /* JADX INFO: compiled from: Bordcomputer.java */
        class c implements Runnable {
            c() {
            }

            @Override // java.lang.Runnable
            public void run() {
                try {
                    a aVar = a.this;
                    ProgressBar progressBar = aVar.B3;
                    if (progressBar == null || aVar.q2 || aVar.r2) {
                        return;
                    }
                    progressBar.setVisibility(4);
                } catch (Exception unused) {
                }
            }
        }

        CountDownTimerC0113a(long j, long j2) {
            super(j, j2);
        }

        @Override // android.os.CountDownTimer
        public void onFinish() {
            try {
                a.I1 = true;
                if (!a.this.f0() || a.this.o() == null) {
                    return;
                }
                a.this.o().runOnUiThread(new b());
                Thread.sleep(5000L);
                if (a.this.o() != null) {
                    a.this.o().runOnUiThread(new c());
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }

        @Override // android.os.CountDownTimer
        public void onTick(long j) {
            try {
                if (!a.this.f0() || a.this.o() == null) {
                    return;
                }
                a.this.o().runOnUiThread(new RunnableC0114a());
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class a0 implements View.OnClickListener {
        a0() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            com.e39.ak.e39ibus.app.o1.S0(false);
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class a1 implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ TextView f5196b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ String f5197c;

        a1(TextView textView, String str) {
            this.f5196b = textView;
            this.f5197c = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                this.f5196b.setText(this.f5197c);
                Log.i(d.a.a.a.a(3269063681973092645L), d.a.a.a.a(3269063626138517797L) + this.f5197c + d.a.a.a.a(3269063578893877541L) + a.this.R().getResourceEntryName(this.f5196b.getId()));
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class a2 extends TimerTask {

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$a2$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: Bordcomputer.java */
        class RunnableC0115a implements Runnable {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ int f5200b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            final /* synthetic */ String f5201c;

            RunnableC0115a(int i2, String str) {
                this.f5200b = i2;
                this.f5201c = str;
            }

            @Override // java.lang.Runnable
            public void run() {
                try {
                    if (a.this.a0() != null) {
                        TextView textView = (TextView) a.this.a0().findViewById(R.id.cpu_info);
                        ImageView imageView = (ImageView) a.this.a0().findViewById(R.id.cpu_icon);
                        if (MainActivity.x.equals(d.a.a.a.a(3269080509654958373L))) {
                            imageView.setColorFilter(androidx.core.content.a.c(a.this.v(), R.color.black), PorterDuff.Mode.SRC_IN);
                        }
                        if (textView == null || imageView == null) {
                            return;
                        }
                        textView.setVisibility(0);
                        imageView.setVisibility(0);
                        a.this.G2(textView, this.f5200b);
                        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) imageView.getLayoutParams();
                        layoutParams.height = (int) a.s2(this.f5200b);
                        imageView.setLayoutParams(layoutParams);
                        textView.setText(this.f5201c);
                    }
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
        }

        a2() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            try {
                if (!a.this.f0()) {
                    a.this.Y2();
                    return;
                }
                float fA = new com.e39.ak.e39ibus.app.j2.c.a.a().a();
                String strA = d.a.a.a.a(3269080466705285413L);
                String strA2 = d.a.a.a.a(3269080462410318117L);
                if (fA > 0.0f && fA < 150.0f) {
                    if (a.w0.equals(d.a.a.a.a(3269080475295220005L))) {
                        fA = (fA * 1.8f) + 32.0f;
                    }
                    strA2 = Math.round(fA) + d.a.a.a.a(3269080445230448933L) + a.x0;
                }
                a aVar = a.this;
                if (aVar.U4 == null) {
                    aVar.U4 = new com.e39.ak.e39ibus.app.j2.c.a.b();
                }
                int iD = a.this.U4.d();
                if (iD > 0) {
                    strA = Math.round(iD) + d.a.a.a.a(3269080453820383525L);
                }
                String str = d.a.a.a.a(3269080440935481637L) + strA2 + d.a.a.a.a(3269080415165677861L) + strA;
                a aVar2 = a.this;
                if (aVar2.x3 != null) {
                    DisplayMetrics displayMetrics = aVar2.R().getDisplayMetrics();
                    a aVar3 = a.this;
                    double d2 = (Integer.parseInt(aVar3.y4.getString(aVar3.X(R.string.Key_FontSize2), d.a.a.a.a(3269080419460645157L))) * displayMetrics.heightPixels) / displayMetrics.densityDpi;
                    Double.isNaN(d2);
                    int i2 = (int) (d2 / 2.5d);
                    if (!a.this.f0() || a.this.o() == null) {
                        return;
                    }
                    a.this.o().runOnUiThread(new RunnableC0115a(i2, str));
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class b extends TimerTask {
        b() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            UsbService.w(com.e39.ak.e39ibus.app.o1.a1(), false);
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class b0 implements View.OnLongClickListener {
        b0() {
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            if (!com.e39.ak.e39ibus.app.o1.m0()) {
                return true;
            }
            a.this.o().z().l().q(R.id.container, new y2()).i();
            return true;
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class b1 implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ProgressBar f5204b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ int f5205c;

        b1(ProgressBar progressBar, int i2) {
            this.f5204b = progressBar;
            this.f5205c = i2;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f5204b.setProgress(this.f5205c);
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class b2 extends TimerTask {
        b2() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            UsbService.w(com.e39.ak.e39ibus.app.o1.N0, false);
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class c extends TimerTask {
        c() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            UsbService.w(com.e39.ak.e39ibus.app.o1.W0(), false);
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class c0 implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ com.e39.ak.e39ibus.app.y1 f5207b;

        c0(com.e39.ak.e39ibus.app.y1 y1Var) {
            this.f5207b = y1Var;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            this.f5207b.c(d.a.a.a.a(3269062165849637157L), new com.e39.ak.e39ibus.app.x0());
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class c1 implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ TextView f5209b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ int f5210c;

        c1(TextView textView, int i2) {
            this.f5209b = textView;
            this.f5210c = i2;
        }

        @Override // java.lang.Runnable
        public void run() {
            TextView textView = this.f5209b;
            if (textView != null) {
                textView.setTextColor(a.this.R().getColor(this.f5210c));
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class c2 extends TimerTask {
        c2() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            UsbService.w(com.e39.ak.e39ibus.app.o1.n0, false);
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class d extends TimerTask {
        d() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            UsbService.w(com.e39.ak.e39ibus.app.o1.X0(), false);
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class d0 implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ com.e39.ak.e39ibus.app.y1 f5212b;

        d0(com.e39.ak.e39ibus.app.y1 y1Var) {
            this.f5212b = y1Var;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            this.f5212b.c(d.a.a.a.a(3269062157259702565L), new com.e39.ak.e39ibus.app.x0());
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class d1 extends BroadcastReceiver {

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$d1$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: Bordcomputer.java */
        class RunnableC0116a implements Runnable {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ Intent f5215b;

            /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$d1$a$a, reason: collision with other inner class name */
            /* JADX INFO: compiled from: Bordcomputer.java */
            class RunnableC0117a implements Runnable {

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                final /* synthetic */ String f5217b;

                RunnableC0117a(String str) {
                    this.f5217b = str;
                }

                @Override // java.lang.Runnable
                public void run() {
                    try {
                        if (a.I1) {
                            ProgressBar progressBar = a.this.D3;
                            if (progressBar != null) {
                                progressBar.setSecondaryProgress(0);
                                return;
                            }
                            return;
                        }
                        com.e39.ak.e39ibus.app.o1.O = a.this.R().getString(R.string.Engine_cold);
                        if (Objects.equals(com.e39.ak.e39ibus.app.o1.X, d.a.a.a.a(3269064622570930469L))) {
                            ProgressBar progressBar2 = a.this.D3;
                            if (progressBar2 != null) {
                                progressBar2.setSecondaryProgress((a.G0 * 100) / a.E0);
                            }
                            if (Integer.parseInt(this.f5217b) > a.G0) {
                                a aVar = a.this;
                                aVar.I2.setAnimation(aVar.i2);
                                a aVar2 = a.this;
                                aVar2.H2.setAnimation(aVar2.i2);
                                a aVar3 = a.this;
                                aVar3.H2.setTextColor(aVar3.R().getColor(R.color.red));
                                a aVar4 = a.this;
                                aVar4.I2.setTextColor(aVar4.R().getColor(R.color.red));
                                a.this.X2();
                                return;
                            }
                            if (MainActivity.x.equals(d.a.a.a.a(3269064618275963173L))) {
                                a aVar5 = a.this;
                                aVar5.H2.setTextColor(aVar5.R().getColor(R.color.black));
                                a aVar6 = a.this;
                                aVar6.I2.setTextColor(aVar6.R().getColor(R.color.black));
                            } else {
                                a aVar7 = a.this;
                                aVar7.H2.setTextColor(aVar7.R().getColor(R.color.white));
                                a aVar8 = a.this;
                                aVar8.I2.setTextColor(aVar8.R().getColor(R.color.white));
                            }
                            a.this.I2.clearAnimation();
                            a.this.H2.clearAnimation();
                            return;
                        }
                        ProgressBar progressBar3 = a.this.D3;
                        if (progressBar3 != null) {
                            progressBar3.setSecondaryProgress(((a.G0 + 1000) * 100) / a.E0);
                        }
                        if (Integer.valueOf(this.f5217b).intValue() > a.G0 + 1000) {
                            a aVar9 = a.this;
                            aVar9.I2.setAnimation(aVar9.i2);
                            a aVar10 = a.this;
                            aVar10.H2.setAnimation(aVar10.i2);
                            a aVar11 = a.this;
                            aVar11.H2.setTextColor(aVar11.R().getColor(R.color.red));
                            a aVar12 = a.this;
                            aVar12.I2.setTextColor(aVar12.R().getColor(R.color.red));
                            a.this.X2();
                            return;
                        }
                        if (MainActivity.x.equals(d.a.a.a.a(3269064575326290213L))) {
                            a aVar13 = a.this;
                            aVar13.H2.setTextColor(aVar13.R().getColor(R.color.black));
                            a aVar14 = a.this;
                            aVar14.I2.setTextColor(aVar14.R().getColor(R.color.black));
                        } else {
                            a aVar15 = a.this;
                            aVar15.H2.setTextColor(aVar15.R().getColor(R.color.white));
                            a aVar16 = a.this;
                            aVar16.I2.setTextColor(aVar16.R().getColor(R.color.white));
                        }
                        a.this.I2.clearAnimation();
                        a.this.H2.clearAnimation();
                    } catch (Exception e2) {
                        e2.printStackTrace();
                    }
                }
            }

            /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$d1$a$b */
            /* JADX INFO: compiled from: Bordcomputer.java */
            class b implements Runnable {
                b() {
                }

                @Override // java.lang.Runnable
                public void run() {
                    TextView textView;
                    try {
                        if (a.this.f0()) {
                            if (!Objects.equals(com.e39.ak.e39ibus.app.o1.X, d.a.a.a.a(3269064566736355621L))) {
                                if (Objects.equals(com.e39.ak.e39ibus.app.o1.X, d.a.a.a.a(3269064515196748069L)) || (textView = a.this.K2) == null) {
                                    return;
                                }
                                textView.clearAnimation();
                                if (MainActivity.x.equals(d.a.a.a.a(3269064493721911589L))) {
                                    a aVar = a.this;
                                    aVar.K2.setTextColor(aVar.R().getColor(R.color.black));
                                    return;
                                } else {
                                    a aVar2 = a.this;
                                    aVar2.K2.setTextColor(aVar2.R().getColor(R.color.white));
                                    return;
                                }
                            }
                            ImageView imageView = a.this.y3;
                            if (imageView != null) {
                                imageView.setImageResource(R.drawable.icon_engine_red);
                            }
                            a aVar3 = a.this;
                            TextView textView2 = aVar3.K2;
                            if (textView2 != null) {
                                textView2.setText(aVar3.R().getString(R.string.Engine_hot));
                                a.this.K2.setTypeface(null, 1);
                                if (MainActivity.x.equals(d.a.a.a.a(3269064549556486437L))) {
                                    a aVar4 = a.this;
                                    aVar4.K2.setTextColor(aVar4.R().getColor(R.color.color_amber));
                                } else {
                                    a aVar5 = a.this;
                                    aVar5.K2.setTextColor(aVar5.R().getColor(R.color.red));
                                }
                                a.this.r4 = true;
                            }
                            a aVar6 = a.this;
                            aVar6.K2.setAnimation(aVar6.i2);
                            a aVar7 = a.this;
                            if (aVar7.K2 == null || aVar7.q2 || aVar7.r2) {
                                return;
                            }
                            if (MainActivity.x.equals(d.a.a.a.a(3269064532376617253L))) {
                                a aVar8 = a.this;
                                aVar8.K2.setTextColor(aVar8.R().getColor(R.color.color_amber));
                            } else {
                                a aVar9 = a.this;
                                aVar9.K2.setTextColor(aVar9.R().getColor(R.color.red));
                            }
                        }
                    } catch (Exception e2) {
                        e2.printStackTrace();
                    }
                }
            }

            /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$d1$a$c */
            /* JADX INFO: compiled from: Bordcomputer.java */
            class c implements Runnable {
                c() {
                }

                @Override // java.lang.Runnable
                public void run() {
                    try {
                        String str = com.e39.ak.e39ibus.app.o1.X;
                        byte b2 = -1;
                        int iHashCode = str.hashCode();
                        if (iHashCode != 103501) {
                            if (iHashCode != 3059428) {
                                if (iHashCode == 3641989 && str.equals(d.a.a.a.a(3269064446477271333L))) {
                                    b2 = 1;
                                }
                            } else if (str.equals(d.a.a.a.a(3269064450772238629L))) {
                                b2 = 0;
                            }
                        } else if (str.equals(d.a.a.a.a(3269064425002434853L))) {
                            b2 = 2;
                        }
                        if (b2 == 0) {
                            if (Objects.equals(MainActivity.x, d.a.a.a.a(3269064407822565669L))) {
                                return;
                            }
                            a.this.i3.setTypeface(null, 1);
                            a.this.h3.setTypeface(null, 1);
                            a aVar = a.this;
                            aVar.i3.setTextColor(aVar.R().getColor(R.color.blue));
                            a aVar2 = a.this;
                            aVar2.h3.setTextColor(aVar2.R().getColor(R.color.blue));
                            return;
                        }
                        if (b2 == 1) {
                            a.this.i3.setTypeface(null, 0);
                            a.this.h3.setTypeface(null, 0);
                            a aVar3 = a.this;
                            aVar3.i3.setTextColor(aVar3.R().getColor(R.color.white));
                            a aVar4 = a.this;
                            aVar4.h3.setTextColor(aVar4.R().getColor(R.color.white));
                            return;
                        }
                        if (b2 == 2 && !Objects.equals(MainActivity.x, d.a.a.a.a(3269064369167860005L))) {
                            a.this.i3.setTypeface(null, 1);
                            a.this.h3.setTypeface(null, 1);
                            a aVar5 = a.this;
                            aVar5.i3.setTextColor(aVar5.R().getColor(R.color.red));
                            a aVar6 = a.this;
                            aVar6.h3.setTextColor(aVar6.R().getColor(R.color.red));
                            a.this.X2();
                        }
                    } catch (Exception unused) {
                    }
                }
            }

            /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$d1$a$d */
            /* JADX INFO: compiled from: Bordcomputer.java */
            class d implements Runnable {
                d() {
                }

                @Override // java.lang.Runnable
                public void run() {
                    RunnableC0116a runnableC0116a = RunnableC0116a.this;
                    a.this.F2.setText(runnableC0116a.f5215b.getStringExtra(d.a.a.a.a(3269064351987990821L)));
                }
            }

            /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$d1$a$e */
            /* JADX INFO: compiled from: Bordcomputer.java */
            class e implements Runnable {
                e() {
                }

                @Override // java.lang.Runnable
                public void run() {
                    try {
                        a aVar = a.this;
                        aVar.N2.setTextColor(aVar.R().getColor(R.color.red));
                        a aVar2 = a.this;
                        aVar2.M2.setTextColor(aVar2.R().getColor(R.color.red));
                    } catch (Exception unused) {
                    }
                }
            }

            /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$d1$a$f */
            /* JADX INFO: compiled from: Bordcomputer.java */
            class f implements Runnable {
                f() {
                }

                @Override // java.lang.Runnable
                public void run() {
                    try {
                        if (MainActivity.x.equals(d.a.a.a.a(3269064321923219749L))) {
                            a aVar = a.this;
                            aVar.N2.setTextColor(aVar.R().getColor(R.color.black));
                            a aVar2 = a.this;
                            aVar2.M2.setTextColor(aVar2.R().getColor(R.color.black));
                        } else {
                            a aVar3 = a.this;
                            aVar3.N2.setTextColor(aVar3.R().getColor(R.color.white));
                            a aVar4 = a.this;
                            aVar4.M2.setTextColor(aVar4.R().getColor(R.color.white));
                        }
                    } catch (Exception unused) {
                    }
                }
            }

            /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$d1$a$g */
            /* JADX INFO: compiled from: Bordcomputer.java */
            class g implements Runnable {

                /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$d1$a$g$a, reason: collision with other inner class name */
                /* JADX INFO: compiled from: Bordcomputer.java */
                class CountDownTimerC0118a extends CountDownTimer {
                    CountDownTimerC0118a(long j, long j2) {
                        super(j, j2);
                    }

                    @Override // android.os.CountDownTimer
                    public void onFinish() {
                        if (a.this.f0()) {
                            a aVar = a.this;
                            aVar.Y1(aVar.I3, aVar.B4);
                            a aVar2 = a.this;
                            aVar2.Y1(aVar2.J3, aVar2.B4);
                        }
                    }

                    @Override // android.os.CountDownTimer
                    public void onTick(long j) {
                        ProgressBar progressBar;
                        if (a.this.f0()) {
                            if (!a.Q0 || (progressBar = a.this.I3) == null) {
                                ProgressBar progressBar2 = a.this.J3;
                                if (progressBar2 != null) {
                                    progressBar2.setVisibility(0);
                                    a aVar = a.this;
                                    aVar.J3.setMax(aVar.B4);
                                }
                            } else {
                                progressBar.setVisibility(0);
                                a aVar2 = a.this;
                                aVar2.I3.setMax(aVar2.B4);
                            }
                            a aVar3 = a.this;
                            aVar3.Y1(aVar3.I3, (int) (((long) aVar3.B4) - j));
                            a aVar4 = a.this;
                            aVar4.Y1(aVar4.J3, (int) (((long) aVar4.B4) - j));
                        }
                    }
                }

                g() {
                }

                @Override // java.lang.Runnable
                public void run() {
                    ProgressBar progressBar;
                    if (!a.Q0 || (progressBar = a.this.I3) == null) {
                        ProgressBar progressBar2 = a.this.J3;
                        if (progressBar2 != null) {
                            progressBar2.setVisibility(0);
                            a aVar = a.this;
                            aVar.J3.setMax(aVar.B4);
                        }
                    } else {
                        progressBar.setVisibility(0);
                        a aVar2 = a.this;
                        aVar2.I3.setMax(aVar2.B4);
                    }
                    a aVar3 = a.this;
                    aVar3.Y1(aVar3.I3, aVar3.A4);
                    a aVar4 = a.this;
                    aVar4.Y1(aVar4.J3, aVar4.A4);
                    CountDownTimer countDownTimer = a.M1;
                    if (countDownTimer != null) {
                        countDownTimer.cancel();
                    }
                    a aVar5 = a.this;
                    a.M1 = new CountDownTimerC0118a(aVar5.B4 - aVar5.A4, 100L).start();
                    Log.d(d.a.a.a.a(3269064278973546789L), d.a.a.a.a(3269064270383612197L));
                }
            }

            /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$d1$a$h */
            /* JADX INFO: compiled from: Bordcomputer.java */
            class h implements Runnable {
                h() {
                }

                @Override // java.lang.Runnable
                public void run() {
                    ProgressBar progressBar;
                    if (a.Q0 && (progressBar = a.this.I3) != null) {
                        progressBar.setVisibility(8);
                        a aVar = a.this;
                        aVar.Y1(aVar.I3, aVar.A4);
                    } else {
                        ProgressBar progressBar2 = a.this.J3;
                        if (progressBar2 != null) {
                            progressBar2.setVisibility(8);
                            a aVar2 = a.this;
                            aVar2.Y1(aVar2.J3, aVar2.A4);
                        }
                    }
                }
            }

            RunnableC0116a(Intent intent) {
                this.f5215b = intent;
            }

            /* JADX WARN: Code duplicated, block: B:125:0x0531  */
            /* JADX WARN: Code duplicated, block: B:34:0x0163  */
            /* JADX WARN: Code duplicated, block: B:72:0x02ac  */
            @Override // java.lang.Runnable
            public void run() {
                CountDownTimer countDownTimer;
                byte b2;
                double d2;
                double d3;
                byte b3;
                double d4;
                double d5;
                byte b4;
                double d6;
                double d7;
                try {
                    if (a.this.f0()) {
                        if (Objects.equals(this.f5215b.getAction(), d.a.a.a.a(3269064236023873829L))) {
                            if (this.f5215b.hasExtra(d.a.a.a.a(3269071777986445605L))) {
                                a aVar = a.this;
                                aVar.b3(aVar.e3, this.f5215b.getStringExtra(d.a.a.a.a(3269071601892786469L)));
                            }
                            if (this.f5215b.hasExtra(d.a.a.a.a(3269071442978996517L))) {
                                if (a.G1) {
                                    a aVar2 = a.this;
                                    aVar2.b3(aVar2.j4, this.f5215b.getStringExtra(d.a.a.a.a(3269071284065206565L)) + d.a.a.a.a(3269072207483175205L) + a.x0);
                                } else {
                                    a aVar3 = a.this;
                                    aVar3.b3(aVar3.j4, d.a.a.a.a(3269072181713371429L));
                                }
                            }
                            if (this.f5215b.hasExtra(d.a.a.a.a(3269072194598273317L))) {
                                if (a.this.y4.getBoolean(d.a.a.a.a(3269072014209646885L), false)) {
                                    try {
                                        float f2 = Float.parseFloat(this.f5215b.getStringExtra(d.a.a.a.a(3269071988439843109L)).replace(d.a.a.a.a(3269070708539588901L), d.a.a.a.a(3269070717129523493L)));
                                        a aVar4 = a.this;
                                        String string = aVar4.y4.getString(aVar4.X(R.string.Key_FuelFactor), d.a.a.a.a(3269070691359719717L));
                                        int iHashCode = string.hashCode();
                                        if (iHashCode != 49) {
                                            if (iHashCode != 48564) {
                                                if (iHashCode == 1505537 && string.equals(d.a.a.a.a(3269070656999981349L))) {
                                                    b4 = 2;
                                                } else {
                                                    b4 = -1;
                                                }
                                            } else if (string.equals(d.a.a.a.a(3269070674179850533L))) {
                                                b4 = 1;
                                            } else {
                                                b4 = -1;
                                            }
                                        } else if (string.equals(d.a.a.a.a(3269070699949654309L))) {
                                            b4 = 0;
                                        } else {
                                            b4 = -1;
                                        }
                                        if (b4 != 0) {
                                            if (b4 != 1) {
                                                if (b4 == 2) {
                                                    double d8 = f2;
                                                    Double.isNaN(d8);
                                                    f2 = (float) (d8 * 17.9d);
                                                }
                                                d6 = f2;
                                                Double.isNaN(d6);
                                            } else {
                                                double d9 = f2;
                                                Double.isNaN(d9);
                                                d7 = d9 * 26.5d;
                                            }
                                            float f3 = (float) d7;
                                            a aVar5 = a.this;
                                            aVar5.b3(aVar5.W2, String.valueOf((int) f3));
                                        } else {
                                            d6 = f2;
                                            Double.isNaN(d6);
                                        }
                                        d7 = d6 * 23.3d;
                                        float f4 = (float) d7;
                                        a aVar6 = a.this;
                                        aVar6.b3(aVar6.W2, String.valueOf((int) f4));
                                    } catch (NumberFormatException e2) {
                                        Log.e(d.a.a.a.a(3269070635525144869L), e2.getMessage());
                                    }
                                } else {
                                    a aVar7 = a.this;
                                    aVar7.b3(aVar7.W2, this.f5215b.getStringExtra(d.a.a.a.a(3269070571100635429L)));
                                }
                                a aVar8 = a.this;
                                if (aVar8.D4) {
                                    aVar8.y4.edit().putString(a.this.X(R.string.Key_Cons1LastReset) + d.a.a.a.a(3269070425071747365L), String.valueOf(System.currentTimeMillis())).apply();
                                }
                            }
                            if (this.f5215b.hasExtra(d.a.a.a.a(3269070386417041701L))) {
                                if (a.this.y4.getBoolean(d.a.a.a.a(3269070206028415269L), false)) {
                                    try {
                                        float f5 = Float.parseFloat(this.f5215b.getStringExtra(d.a.a.a.a(3269070180258611493L)).replace(d.a.a.a.a(3269071099381612837L), d.a.a.a.a(3269071107971547429L)));
                                        a aVar9 = a.this;
                                        String string2 = aVar9.y4.getString(aVar9.X(R.string.Key_FuelFactor), d.a.a.a.a(3269071082201743653L));
                                        int iHashCode2 = string2.hashCode();
                                        if (iHashCode2 != 49) {
                                            if (iHashCode2 != 48564) {
                                                if (iHashCode2 == 1505537 && string2.equals(d.a.a.a.a(3269071047842005285L))) {
                                                    b3 = 2;
                                                } else {
                                                    b3 = -1;
                                                }
                                            } else if (string2.equals(d.a.a.a.a(3269071065021874469L))) {
                                                b3 = 1;
                                            } else {
                                                b3 = -1;
                                            }
                                        } else if (string2.equals(d.a.a.a.a(3269071090791678245L))) {
                                            b3 = 0;
                                        } else {
                                            b3 = -1;
                                        }
                                        if (b3 != 0) {
                                            if (b3 != 1) {
                                                if (b3 == 2) {
                                                    double d10 = f5;
                                                    Double.isNaN(d10);
                                                    f5 = (float) (d10 * 17.9d);
                                                }
                                                d4 = f5;
                                                Double.isNaN(d4);
                                            } else {
                                                double d11 = f5;
                                                Double.isNaN(d11);
                                                d5 = d11 * 26.5d;
                                            }
                                            float f6 = (float) d5;
                                            a aVar10 = a.this;
                                            aVar10.b3(aVar10.Y2, String.valueOf((int) f6));
                                        } else {
                                            d4 = f5;
                                            Double.isNaN(d4);
                                        }
                                        d5 = d4 * 23.3d;
                                        float f7 = (float) d5;
                                        a aVar11 = a.this;
                                        aVar11.b3(aVar11.Y2, String.valueOf((int) f7));
                                    } catch (NumberFormatException e3) {
                                        Log.e(d.a.a.a.a(3269071043547037989L), e3.getMessage());
                                    }
                                } else {
                                    a aVar12 = a.this;
                                    aVar12.b3(aVar12.Y2, this.f5215b.getStringExtra(d.a.a.a.a(3269070961942659365L)));
                                }
                                a aVar13 = a.this;
                                if (aVar13.D4) {
                                    aVar13.y4.edit().putString(a.this.X(R.string.Key_Cons2LastReset) + d.a.a.a.a(3269070815913771301L), String.valueOf(System.currentTimeMillis())).apply();
                                }
                            }
                            if (this.f5215b.hasExtra(d.a.a.a.a(3269070760079196453L))) {
                                a aVar14 = a.this;
                                aVar14.b3(aVar14.b3, this.f5215b.getStringExtra(d.a.a.a.a(3269069505948746021L)));
                                a aVar15 = a.this;
                                if (aVar15.D4) {
                                    aVar15.y4.edit().putString(a.this.X(R.string.Key_AVGLastReset) + d.a.a.a.a(3269069351329923365L), String.valueOf(System.currentTimeMillis())).apply();
                                }
                            }
                            if (this.f5215b.hasExtra(d.a.a.a.a(3269069312675217701L))) {
                                a aVar16 = a.this;
                                aVar16.b3(aVar16.S2, this.f5215b.getStringExtra(d.a.a.a.a(3269069166646329637L)));
                            }
                            if (this.f5215b.hasExtra(d.a.a.a.a(3269070085769330981L))) {
                                String strValueOf = String.valueOf(this.f5215b.getIntExtra(d.a.a.a.a(3269069913970639141L), 0));
                                if (a.U0) {
                                    a aVar17 = a.this;
                                    aVar17.b3(aVar17.q3, aVar17.I2(String.valueOf(com.e39.ak.e39ibus.app.o1.h1)));
                                } else if (a.V0) {
                                    try {
                                        int intExtra = this.f5215b.getIntExtra(d.a.a.a.a(3269069742171947301L), 0);
                                        float f8 = a.this.y4.getBoolean(d.a.a.a.a(3269068470861627685L), true) ? Float.parseFloat(a.this.y4.getString(d.a.a.a.a(3269068419322020133L), d.a.a.a.a(3269068333422674213L)).replace(d.a.a.a.a(3269068316242805029L), d.a.a.a.a(3269068324832739621L))) : Float.parseFloat(a.this.y4.getString(d.a.a.a.a(3269068299062935845L), d.a.a.a.a(3269068213163589925L)).replace(d.a.a.a.a(3269068195983720741L), d.a.a.a.a(3269068204573655333L)));
                                        Log.i(d.a.a.a.a(3269068178803851557L), intExtra + d.a.a.a.a(3269068127264244005L) + f8);
                                        a aVar18 = a.this;
                                        String string3 = aVar18.y4.getString(aVar18.X(R.string.Key_FuelFactor), d.a.a.a.a(3269068084314571045L));
                                        int iHashCode3 = string3.hashCode();
                                        if (iHashCode3 != 49) {
                                            if (iHashCode3 != 48564) {
                                                if (iHashCode3 == 1505537 && string3.equals(d.a.a.a.a(3269068049954832677L))) {
                                                    b2 = 2;
                                                } else {
                                                    b2 = -1;
                                                }
                                            } else if (string3.equals(d.a.a.a.a(3269068067134701861L))) {
                                                b2 = 1;
                                            } else {
                                                b2 = -1;
                                            }
                                        } else if (string3.equals(d.a.a.a.a(3269068058544767269L))) {
                                            b2 = 0;
                                        } else {
                                            b2 = -1;
                                        }
                                        if (b2 == 0) {
                                            d2 = f8;
                                            double d12 = intExtra;
                                            Double.isNaN(d12);
                                            d3 = d12 * 0.0233d;
                                            Double.isNaN(d2);
                                        } else if (b2 == 1) {
                                            d2 = f8;
                                            double d13 = intExtra;
                                            Double.isNaN(d13);
                                            d3 = d13 * 0.0265d;
                                            Double.isNaN(d2);
                                        } else if (b2 != 2) {
                                            d2 = f8;
                                            double d14 = intExtra;
                                            Double.isNaN(d14);
                                            d3 = d14 * 0.0233d;
                                            Double.isNaN(d2);
                                        } else {
                                            d2 = f8;
                                            double d15 = intExtra;
                                            Double.isNaN(d15);
                                            d3 = d15 * 0.0179d;
                                            Double.isNaN(d2);
                                        }
                                        float f9 = (float) (d2 * d3);
                                        Log.i(d.a.a.a.a(3269068011300127013L), String.valueOf(f9));
                                        a aVar19 = a.this;
                                        aVar19.b3(aVar19.q3, aVar19.I2(String.valueOf((int) f9)));
                                    } catch (NumberFormatException e4) {
                                        Log.e(d.a.a.a.a(3269067985530323237L), e4.getMessage());
                                    }
                                } else {
                                    a aVar20 = a.this;
                                    aVar20.b3(aVar20.q3, aVar20.I2(strValueOf));
                                }
                            }
                            if (this.f5215b.hasExtra(d.a.a.a.a(3269069003437572389L))) {
                                String stringExtra = this.f5215b.getStringExtra(d.a.a.a.a(3269068857408684325L));
                                a aVar21 = a.this;
                                if (!aVar21.j2.contains(aVar21.X(R.string.Speed))) {
                                    a aVar22 = a.this;
                                    aVar22.b3(aVar22.j3, stringExtra);
                                }
                            }
                            if (this.f5215b.hasExtra(d.a.a.a.a(3269068677020057893L))) {
                                String stringExtra2 = this.f5215b.getStringExtra(d.a.a.a.a(3269068522401235237L));
                                a aVar23 = a.this;
                                if (!aVar23.j2.contains(aVar23.X(R.string.RPM))) {
                                    com.e39.ak.e39ibus.app.o1.N = stringExtra2;
                                    a aVar24 = a.this;
                                    aVar24.Y1(aVar24.D3, (Integer.valueOf(stringExtra2).intValue() * 100) / a.E0);
                                    a aVar25 = a.this;
                                    aVar25.b3(aVar25.I2, aVar25.I2(stringExtra2));
                                }
                                a.this.o().runOnUiThread(new RunnableC0117a(stringExtra2));
                            }
                            if (this.f5215b.hasExtra(d.a.a.a.a(3269076064363807013L)) && com.e39.ak.e39ibus.app.o1.e0() && a.this.h3 != null) {
                                int intExtra2 = this.f5215b.getIntExtra(d.a.a.a.a(3269075892565115173L), 0);
                                String strValueOf2 = String.valueOf(intExtra2);
                                if (intExtra2 == -128) {
                                    strValueOf2 = d.a.a.a.a(3269075720766423333L);
                                }
                                a aVar26 = a.this;
                                if (aVar26.h4) {
                                    aVar26.h4 = false;
                                    if (intExtra2 > 0) {
                                        aVar26.l4 = intExtra2;
                                    } else {
                                        aVar26.l4 = 0;
                                    }
                                }
                                if (intExtra2 > 0) {
                                    aVar26.Y1(aVar26.G3, intExtra2);
                                } else {
                                    aVar26.Y1(aVar26.G3, 0);
                                }
                                if (a.this.B3 == null || !com.e39.ak.e39ibus.app.o1.d0()) {
                                    strValueOf2 = strValueOf2;
                                } else if (com.e39.ak.e39ibus.app.o1.c1 > 0) {
                                    try {
                                        if (Objects.equals(a.w0, d.a.a.a.a(3269075703586554149L))) {
                                            if (com.e39.ak.e39ibus.app.o1.c1 > 167.0d && !a.I1) {
                                                a.this.q4.onFinish();
                                            } else if (!a.I1) {
                                                a aVar27 = a.this;
                                                if (!aVar27.q2 && !aVar27.r2) {
                                                    aVar27.N2(aVar27.K2);
                                                    a aVar28 = a.this;
                                                    ProgressBar progressBar = aVar28.B3;
                                                    double d16 = com.e39.ak.e39ibus.app.o1.c1 * 100;
                                                    Double.isNaN(d16);
                                                    aVar28.Y1(progressBar, (int) (d16 / 167.0d));
                                                }
                                            }
                                        } else if (com.e39.ak.e39ibus.app.o1.c1 > 75 && !a.I1) {
                                            a.this.q4.onFinish();
                                        } else if (!a.I1) {
                                            a aVar29 = a.this;
                                            if (!aVar29.q2 && !aVar29.r2) {
                                                aVar29.N2(aVar29.K2);
                                                a aVar30 = a.this;
                                                aVar30.Y1(aVar30.B3, (com.e39.ak.e39ibus.app.o1.c1 * 100) / 75);
                                            }
                                        }
                                    } catch (Exception unused) {
                                    }
                                    strValueOf2 = strValueOf2;
                                } else {
                                    try {
                                        if (Objects.equals(a.w0, d.a.a.a.a(3269075690701652261L))) {
                                            a aVar31 = a.this;
                                            if (aVar31.l4 < 167.0d) {
                                                if (intExtra2 <= 176.0d && !a.Y0 && !aVar31.q2 && !aVar31.r2) {
                                                    aVar31.N2(aVar31.K2);
                                                    a aVar32 = a.this;
                                                    ProgressBar progressBar2 = aVar32.B3;
                                                    int i2 = aVar32.l4;
                                                    double d17 = (intExtra2 - i2) * 100;
                                                    double d18 = i2;
                                                    Double.isNaN(d18);
                                                    Double.isNaN(d17);
                                                    aVar32.Y1(progressBar2, (int) ((d17 / (176.0d - d18)) / 2.0d));
                                                }
                                                if (com.e39.ak.e39ibus.app.k1.a(intExtra2) && !a.Y0) {
                                                    a.this.q4.start();
                                                    a.Y0 = true;
                                                }
                                            } else {
                                                strValueOf2 = strValueOf2;
                                                aVar31.q4.onFinish();
                                            }
                                        } else {
                                            strValueOf2 = strValueOf2;
                                            a aVar33 = a.this;
                                            if (aVar33.l4 < 75) {
                                                if (intExtra2 <= 80 && !a.Y0 && !aVar33.q2 && !aVar33.r2) {
                                                    aVar33.N2(aVar33.K2);
                                                    a aVar34 = a.this;
                                                    ProgressBar progressBar3 = aVar34.B3;
                                                    int i3 = aVar34.l4;
                                                    aVar34.Y1(progressBar3, (((intExtra2 - i3) * 100) / (80 - i3)) / 2);
                                                }
                                                if (com.e39.ak.e39ibus.app.k1.a(intExtra2) && !a.Y0) {
                                                    a.this.q4.start();
                                                    a.Y0 = true;
                                                }
                                            } else {
                                                aVar33.q4.onFinish();
                                            }
                                        }
                                    } catch (Exception unused2) {
                                    }
                                }
                                a aVar35 = a.this;
                                if (!aVar35.q2 && !aVar35.r2) {
                                    aVar35.o().runOnUiThread(new b());
                                }
                                if (com.e39.ak.e39ibus.app.o1.a0) {
                                    a aVar36 = a.this;
                                    aVar36.b3(aVar36.e3, com.e39.ak.e39ibus.app.o1.B);
                                }
                                if (com.e39.ak.e39ibus.app.o1.W) {
                                    try {
                                        if (a.this.o() != null && a.this.f0()) {
                                            a.this.o().runOnUiThread(new c());
                                        }
                                    } catch (Exception e5) {
                                        e5.printStackTrace();
                                    }
                                }
                                a aVar37 = a.this;
                                aVar37.b3(aVar37.h3, strValueOf2);
                            }
                            if (this.f5215b.hasExtra(d.a.a.a.a(3269075694996619557L)) && com.e39.ak.e39ibus.app.o1.g0()) {
                                a aVar38 = a.this;
                                if (!aVar38.j2.contains(aVar38.X(R.string.fuellevel))) {
                                    int intExtra3 = this.f5215b.getIntExtra(d.a.a.a.a(3269076618414588197L), 0);
                                    String strValueOf3 = String.valueOf(intExtra3);
                                    int i4 = a.H0;
                                    if (i4 != 0) {
                                        a aVar39 = a.this;
                                        aVar39.Y1(aVar39.E3, (intExtra3 * 100) / i4);
                                    }
                                    a aVar40 = a.this;
                                    aVar40.b3(aVar40.P2, strValueOf3);
                                }
                            }
                            if (this.f5215b.hasExtra(d.a.a.a.a(3269076459500798245L))) {
                                int intExtra4 = this.f5215b.getIntExtra(d.a.a.a.a(3269076313471910181L), 0);
                                a aVar41 = a.this;
                                if (!aVar41.j2.contains(aVar41.X(R.string.Power))) {
                                    a aVar42 = a.this;
                                    if (aVar42.u2) {
                                        if (q2.p) {
                                            double d19 = intExtra4;
                                            Double.isNaN(d19);
                                            intExtra4 = (int) (d19 / 1.36d);
                                        }
                                        int iIntValue = (com.e39.ak.e39ibus.app.o1.N.equals(d.a.a.a.a(3269075033571655973L)) || Integer.valueOf(com.e39.ak.e39ibus.app.o1.N).intValue() == 0) ? (intExtra4 * 9550) / 2000 : (intExtra4 * 9550) / Integer.valueOf(com.e39.ak.e39ibus.app.o1.N).intValue();
                                        a aVar43 = a.this;
                                        if (!aVar43.y4.getBoolean(aVar43.X(R.string.Key_TorqueUnit), true)) {
                                            double d20 = iIntValue;
                                            Double.isNaN(d20);
                                            iIntValue = (int) (d20 / 1.355817d);
                                        }
                                        a aVar44 = a.this;
                                        aVar44.b3(aVar44.t3, String.valueOf(iIntValue));
                                        int i5 = q2.f5722a;
                                        if (i5 != 0) {
                                            a aVar45 = a.this;
                                            aVar45.Y1(aVar45.H3, (iIntValue * 100) / i5);
                                        }
                                    } else if (!a.k0) {
                                        aVar42.b3(aVar42.t3, String.valueOf(intExtra4));
                                        int i6 = q2.r;
                                        if (i6 != 0) {
                                            a aVar46 = a.this;
                                            aVar46.Y1(aVar46.H3, (intExtra4 * 100) / i6);
                                        }
                                    }
                                }
                            }
                            if (this.f5215b.hasExtra(d.a.a.a.a(3269075046456557861L))) {
                                a.this.o().runOnUiThread(new d());
                            }
                            if (this.f5215b.hasExtra(d.a.a.a.a(3269074982032048421L))) {
                                int intExtra5 = this.f5215b.getIntExtra(d.a.a.a.a(3269074827413225765L), -500);
                                if (com.e39.ak.e39ibus.app.o1.i0) {
                                    a aVar47 = a.this;
                                    if (!aVar47.v4) {
                                        aVar47.w2(aVar47.X(R.string.WarningOilLevel), 2);
                                    }
                                }
                                if (intExtra5 != -500) {
                                    a aVar48 = a.this;
                                    if (!aVar48.a2 && aVar48.n3 != null && aVar48.o3 != null) {
                                        aVar48.Y1(aVar48.F3, intExtra5);
                                        a aVar49 = a.this;
                                        aVar49.b3(aVar49.n3, String.valueOf(intExtra5));
                                        a.this.J2();
                                    }
                                }
                                a aVar50 = a.this;
                                if (aVar50.a2 && !aVar50.b2) {
                                    aVar50.Y1(aVar50.F3, com.e39.ak.e39ibus.app.o1.e0);
                                    a aVar51 = a.this;
                                    aVar51.b3(aVar51.n3, String.valueOf(com.e39.ak.e39ibus.app.o1.e0));
                                    com.e39.ak.e39ibus.app.o1.V = d.a.a.a.a(3269074672794403109L);
                                    a.this.J2();
                                }
                            }
                            if (this.f5215b.hasExtra(d.a.a.a.a(3269074668499435813L))) {
                                int intExtra6 = this.f5215b.getIntExtra(d.a.a.a.a(3269075596212371749L), 0);
                                if (intExtra6 < 110) {
                                    if (com.e39.ak.e39ibus.app.o1.L0 != 3 && com.e39.ak.e39ibus.app.o1.M0 + 10000 < System.currentTimeMillis()) {
                                        a aVar52 = a.this;
                                        if (!aVar52.w4 && aVar52.d2 + 10000 < System.currentTimeMillis()) {
                                            a aVar53 = a.this;
                                            aVar53.w2(aVar53.X(R.string.WarningVoltage), 3);
                                        }
                                    }
                                    if (a.this.f0() && a.this.o() != null) {
                                        a.this.o().runOnUiThread(new e());
                                    }
                                } else {
                                    if (a.this.f0() && a.this.o() != null) {
                                        a.this.o().runOnUiThread(new f());
                                    }
                                    a.this.w4 = false;
                                }
                                String strA = d.a.a.a.a(3269075424413679909L);
                                if (!Objects.equals(com.e39.ak.e39ibus.app.o1.S0, d.a.a.a.a(3269075398643876133L)) && !Objects.equals(com.e39.ak.e39ibus.app.o1.S0, d.a.a.a.a(3269075394348908837L))) {
                                    strA = d.a.a.a.a(3269075381464006949L);
                                }
                                StringBuffer stringBuffer = new StringBuffer(String.valueOf(intExtra6));
                                stringBuffer.insert(stringBuffer.length() - 1, strA);
                                com.e39.ak.e39ibus.app.o1.I = String.valueOf(stringBuffer);
                                a aVar54 = a.this;
                                if (!aVar54.j2.contains(aVar54.X(R.string.Voltage))) {
                                    a aVar55 = a.this;
                                    aVar55.b3(aVar55.M2, String.valueOf(stringBuffer));
                                }
                            }
                            if (this.f5215b.hasExtra(d.a.a.a.a(3269075390053941541L)) && a.this.b2) {
                                int intExtra7 = this.f5215b.getIntExtra(d.a.a.a.a(3269075338514333989L), 0);
                                StringBuilder sb = new StringBuilder();
                                String strA2 = d.a.a.a.a(3269075286974726437L);
                                if (!Objects.equals(com.e39.ak.e39ibus.app.o1.S0, d.a.a.a.a(3269075261204922661L)) && !Objects.equals(com.e39.ak.e39ibus.app.o1.S0, d.a.a.a.a(3269075256909955365L))) {
                                    strA2 = d.a.a.a.a(3269075244025053477L);
                                }
                                sb.append(intExtra7);
                                if (intExtra7 < 10) {
                                    sb.insert(sb.length() - 1, d.a.a.a.a(3269075252614988069L));
                                }
                                sb.insert(sb.length() - 1, strA2);
                                sb.append(d.a.a.a.a(3269075226845184293L));
                                if (this.f5215b.hasExtra(d.a.a.a.a(3269075205370347813L))) {
                                    sb.append(d.a.a.a.a(3269075140945838373L));
                                    int intExtra8 = this.f5215b.getIntExtra(d.a.a.a.a(3269075123765969189L), 0);
                                    if (intExtra8 < 20) {
                                        sb.append(d.a.a.a.a(3269073977009701157L));
                                    } else {
                                        sb.append(intExtra8);
                                    }
                                    sb.append(d.a.a.a.a(3269073959829831973L));
                                }
                                a aVar56 = a.this;
                                aVar56.b3(aVar56.n3, sb.toString());
                            }
                        }
                        if (Objects.equals(this.f5215b.getAction(), d.a.a.a.a(3269073942649962789L)) && !a.L1) {
                            a aVar57 = a.this;
                            aVar57.b3(aVar57.F2, this.f5215b.getStringExtra(d.a.a.a.a(3269073749376434469L)));
                        }
                        if (Objects.equals(this.f5215b.getAction(), d.a.a.a.a(3269073573282775333L))) {
                            if (this.f5215b.hasExtra(d.a.a.a.a(3269074526765515045L))) {
                                a aVar58 = a.this;
                                aVar58.b3(aVar58.v3, this.f5215b.getStringExtra(d.a.a.a.a(3269074363556757797L)));
                                a aVar59 = a.this;
                                aVar59.b3(aVar59.w3, this.f5215b.getStringExtra(d.a.a.a.a(3269074234707738917L)));
                            }
                            if (this.f5215b.hasExtra(d.a.a.a.a(3269074071498981669L)) && this.f5215b.hasExtra(d.a.a.a.a(3269074041434210597L))) {
                                a.this.B4 = this.f5215b.getIntExtra(d.a.a.a.a(3269072903267877157L), 0);
                                a.this.A4 = this.f5215b.getIntExtra(d.a.a.a.a(3269072873203106085L), 0);
                                a.this.o().runOnUiThread(new g());
                            }
                            if (this.f5215b.hasExtra(d.a.a.a.a(3269072834548400421L)) && (countDownTimer = a.M1) != null) {
                                countDownTimer.cancel();
                                a.this.o().runOnUiThread(new h());
                            }
                        }
                        if (Objects.equals(this.f5215b.getAction(), d.a.a.a.a(3269072825958465829L))) {
                            try {
                                if (this.f5215b.hasExtra(d.a.a.a.a(3269072654159773989L)) && this.f5215b.hasExtra(d.a.a.a.a(3269072581145329957L)) && this.f5215b.hasExtra(d.a.a.a.a(3269072555375526181L)) && this.f5215b.hasExtra(d.a.a.a.a(3269072478066114853L)) && this.f5215b.getBooleanExtra(d.a.a.a.a(3269072422231540005L), false)) {
                                    String strC = new com.e39.ak.e39ibus.app.x0().c(this.f5215b.getIntExtra(d.a.a.a.a(3269072379281867045L), 0), this.f5215b.getIntExtra(d.a.a.a.a(3269073418663952677L), 0));
                                    if (this.f5215b.getBooleanExtra(d.a.a.a.a(3269073380009247013L), false)) {
                                        strC = strC + d.a.a.a.a(3269073324174672165L);
                                    }
                                    a aVar60 = a.this;
                                    aVar60.b3(aVar60.v3, strC);
                                    a aVar61 = a.this;
                                    aVar61.b3(aVar61.w3, strC);
                                    return;
                                }
                                return;
                            } catch (Exception e6) {
                                Log.e(d.a.a.a.a(3269073285519966501L), d.a.a.a.a(3269073255455195429L) + e6.getMessage());
                                return;
                            }
                            e.printStackTrace();
                        }
                    }
                } catch (Exception e7) {
                    e7.printStackTrace();
                }
            }
        }

        d1() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent.getAction() != null) {
                new Thread(new RunnableC0116a(intent)).start();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class d2 implements View.OnDragListener {
        d2() {
        }

        @Override // android.view.View.OnDragListener
        public boolean onDrag(View view, DragEvent dragEvent) {
            boolean z;
            View view2 = (View) dragEvent.getLocalState();
            try {
                int action = dragEvent.getAction();
                int i2 = 0;
                if (action == 2) {
                    if (view2 == view) {
                        return true;
                    }
                    a aVar = a.this;
                    if (aVar.H4 != view) {
                        aVar.H4 = view;
                        z = true;
                    } else {
                        z = false;
                    }
                    if (view != aVar.f4 && view != aVar.e4 && aVar.x2.contains(view2) && a.this.x2.contains(view)) {
                        String[] strArrSplit = a.this.y4.getString(a.this.z2 + d.a.a.a.a(3269080406575743269L) + String.valueOf(com.e39.ak.e39ibus.app.o1.T0), a.this.w2).split(d.a.a.a.a(3269080380805939493L));
                        if (strArrSplit.length < 1) {
                            a.this.y4.edit().putString(a.this.z2 + d.a.a.a.a(3269080389395874085L) + String.valueOf(com.e39.ak.e39ibus.app.o1.T0), a.this.w2).apply();
                            strArrSplit = a.this.y4.getString(a.this.z2 + d.a.a.a.a(3269080363626070309L) + String.valueOf(com.e39.ak.e39ibus.app.o1.T0), a.this.w2).split(d.a.a.a.a(3269080372216004901L));
                        }
                        a aVar2 = a.this;
                        if (!aVar2.G4) {
                            aVar2.E4 = new ArrayList<>();
                            a.this.E4.addAll(Arrays.asList(strArrSplit));
                            a.this.G4 = true;
                        }
                        Log.i(d.a.a.a.a(3269080346446201125L), d.a.a.a.a(3269080303496528165L) + System.currentTimeMillis());
                        a aVar3 = a.this;
                        int iIndexOf = aVar3.E4.indexOf(aVar3.R().getResourceEntryName(view.getId()));
                        a aVar4 = a.this;
                        int iIndexOf2 = aVar4.E4.indexOf(aVar4.R().getResourceEntryName(view2.getId()));
                        if (z || iIndexOf != a.this.I4) {
                            Log.e(d.a.a.a.a(3269080260546855205L), d.a.a.a.a(3269080226187116837L) + a.this.R().getResourceEntryName(view2.getId()) + d.a.a.a.a(3269080191827378469L) + a.this.R().getResourceEntryName(view.getId()) + d.a.a.a.a(3269080178942476581L) + iIndexOf2 + d.a.a.a.a(3269080123107901733L) + iIndexOf + d.a.a.a.a(3269080084453196069L));
                            a aVar5 = a.this;
                            aVar5.E4.remove(aVar5.R().getResourceEntryName(view2.getId()));
                            a aVar6 = a.this;
                            aVar6.E4.add(iIndexOf, aVar6.R().getResourceEntryName(view2.getId()));
                            String[] strArr = new String[a.this.E4.size()];
                            for (int i3 = 0; i3 < a.this.E4.size(); i3++) {
                                strArr[i3] = a.this.E4.get(i3);
                            }
                            a.this.F2(strArr);
                        }
                    }
                    a aVar7 = a.this;
                    if (view == aVar7.e4 && z) {
                        aVar7.G4 = true;
                        String[] strArrSplit2 = aVar7.y4.getString(a.this.z2 + d.a.a.a.a(3269080093043130661L) + String.valueOf(com.e39.ak.e39ibus.app.o1.T0), a.this.w2).split(d.a.a.a.a(3269080067273326885L));
                        a.this.E4 = new ArrayList<>();
                        a.this.E4.addAll(Arrays.asList(strArrSplit2));
                        if (a.this.E4.size() > 1) {
                            a aVar8 = a.this;
                            aVar8.E4.remove(aVar8.R().getResourceEntryName(view2.getId()));
                        }
                        String[] strArr2 = new String[a.this.E4.size()];
                        while (i2 < a.this.E4.size()) {
                            strArr2[i2] = a.this.E4.get(i2);
                            i2++;
                        }
                        a.this.F2(strArr2);
                    }
                } else if (action == 3) {
                    try {
                        view2.setVisibility(0);
                        a.this.e4.setVisibility(4);
                        a.this.f4.setVisibility(4);
                        a aVar9 = a.this;
                        aVar9.e4.setBackground(aVar9.R().getDrawable(R.drawable.button_border));
                        a aVar10 = a.this;
                        aVar10.f4.setBackground(aVar10.R().getDrawable(R.drawable.button_border));
                        a aVar11 = a.this;
                        aVar11.H4 = null;
                        if (aVar11.G4) {
                            aVar11.G4 = false;
                            if (view != aVar11.f4) {
                                Log.e(d.a.a.a.a(3269081158195020069L), String.valueOf(a.this.E4.size()) + d.a.a.a.a(3269081110950379813L) + String.valueOf(a.this.G4));
                                StringBuilder sb = new StringBuilder();
                                Log.i(d.a.a.a.a(3269081063705739557L), d.a.a.a.a(3269081037935935781L) + System.currentTimeMillis());
                                while (i2 < a.this.E4.size()) {
                                    sb.append(a.this.E4.get(i2));
                                    sb.append(d.a.a.a.a(3269080994986262821L));
                                    i2++;
                                }
                                a.this.y4.edit().putString(a.this.z2 + d.a.a.a.a(3269081003576197413L) + String.valueOf(com.e39.ak.e39ibus.app.o1.T0), sb.toString()).apply();
                            } else if (!aVar11.o().isFinishing()) {
                                a aVar12 = a.this;
                                aVar12.j2(aVar12.y4.getString(a.this.z2 + d.a.a.a.a(3269080075863261477L) + String.valueOf(com.e39.ak.e39ibus.app.o1.T0), a.this.w2).split(d.a.a.a.a(3269081149605085477L)));
                            }
                        }
                    } catch (Exception e2) {
                        e2.printStackTrace();
                    }
                } else if (action == 4) {
                    try {
                        view2.setVisibility(0);
                        a.this.e4.setVisibility(4);
                        a.this.f4.setVisibility(4);
                        a aVar13 = a.this;
                        aVar13.e4.setBackground(aVar13.R().getDrawable(R.drawable.button_border));
                        a aVar14 = a.this;
                        aVar14.f4.setBackground(aVar14.R().getDrawable(R.drawable.button_border));
                        a aVar15 = a.this;
                        aVar15.H4 = null;
                        if (aVar15.G4) {
                            aVar15.G4 = false;
                            Log.e(d.a.a.a.a(3269080977806393637L), String.valueOf(a.this.E4.size()) + d.a.a.a.a(3269080930561753381L) + String.valueOf(a.this.G4));
                            StringBuilder sb2 = new StringBuilder();
                            Log.i(d.a.a.a.a(3269080917676851493L), d.a.a.a.a(3269080870432211237L) + System.currentTimeMillis());
                            while (i2 < a.this.E4.size()) {
                                sb2.append(a.this.E4.get(i2));
                                sb2.append(d.a.a.a.a(3269080827482538277L));
                                i2++;
                            }
                            a.this.y4.edit().putString(a.this.z2 + d.a.a.a.a(3269080836072472869L) + String.valueOf(com.e39.ak.e39ibus.app.o1.T0), sb2.toString()).apply();
                        }
                    } catch (Exception e3) {
                        e3.printStackTrace();
                    }
                } else if (action == 5) {
                    a aVar16 = a.this;
                    if (view == aVar16.e4) {
                        view.setBackgroundColor(aVar16.R().getColor(R.color.red));
                    }
                    a aVar17 = a.this;
                    if (view == aVar17.f4) {
                        view.setBackgroundColor(aVar17.R().getColor(R.color.green));
                        a.this.G4 = true;
                    }
                } else if (action == 6) {
                    a aVar18 = a.this;
                    ImageView imageView = aVar18.e4;
                    if (view == imageView) {
                        imageView.setBackground(aVar18.R().getDrawable(R.drawable.button_border));
                        String[] strArrSplit3 = a.this.y4.getString(a.this.z2 + d.a.a.a.a(3269080810302669093L) + String.valueOf(com.e39.ak.e39ibus.app.o1.T0), a.this.w2).split(d.a.a.a.a(3269080818892603685L));
                        a.this.E4 = new ArrayList<>();
                        Log.i(d.a.a.a.a(3269080793122799909L), d.a.a.a.a(3269080741583192357L) + System.currentTimeMillis());
                        a.this.E4.addAll(Arrays.asList(strArrSplit3));
                        a aVar19 = a.this;
                        aVar19.G4 = true;
                        aVar19.F2(strArrSplit3);
                        a.this.H4 = null;
                    }
                    a aVar20 = a.this;
                    ImageView imageView2 = aVar20.f4;
                    if (view == imageView2) {
                        imageView2.setBackground(aVar20.R().getDrawable(R.drawable.button_border));
                    }
                }
            } catch (Exception e4) {
                e4.printStackTrace();
            }
            return true;
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class e extends TimerTask {
        e() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            UsbService.w(com.e39.ak.e39ibus.app.o1.b1(), false);
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class e0 implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ com.e39.ak.e39ibus.app.y1 f5228b;

        e0(com.e39.ak.e39ibus.app.y1 y1Var) {
            this.f5228b = y1Var;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            this.f5228b.c(d.a.a.a.a(3269062114310029605L), new com.e39.ak.e39ibus.app.x0());
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class e1 implements Runnable {
        e1() {
        }

        @Override // java.lang.Runnable
        public void run() {
            com.e39.ak.e39ibus.app.f1.a.a();
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    public interface e2 {
        void p(String str);
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class f extends TimerTask {
        f() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            UsbService.w(com.e39.ak.e39ibus.app.o1.V0(), false);
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class f0 implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ com.e39.ak.e39ibus.app.y1 f5231b;

        f0(com.e39.ak.e39ibus.app.y1 y1Var) {
            this.f5231b = y1Var;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            this.f5231b.c(d.a.a.a.a(3269062092835193125L), new com.e39.ak.e39ibus.app.x0());
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class f1 implements Runnable {
        f1() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                if (a.this.f0()) {
                    a.this.o3.setTypeface(null, 1);
                    a.this.n3.setTypeface(null, 1);
                    a aVar = a.this;
                    aVar.o3.setTextColor(aVar.R().getColor(R.color.blue));
                    a aVar2 = a.this;
                    aVar2.n3.setTextColor(aVar2.R().getColor(R.color.blue));
                }
            } catch (Exception unused) {
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class f2 implements View.OnLongClickListener {
        f2() {
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            a aVar = a.this;
            aVar.y2.get(aVar.x2.indexOf((TextView) view));
            view.startDrag(ClipData.newPlainText(d.a.a.a.a(3269080732993257765L), d.a.a.a.a(3269080728698290469L)), new View.DragShadowBuilder(view), view, 0);
            view.setVisibility(4);
            a.this.e4.setVisibility(0);
            a.this.f4.setVisibility(0);
            return true;
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class g extends TimerTask {
        g() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            UsbService.w(com.e39.ak.e39ibus.app.o1.Z0(), false);
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class g0 implements View.OnClickListener {
        g0() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            a aVar = a.this;
            if (aVar.n2) {
                aVar.n2 = false;
            }
            com.e39.ak.e39ibus.app.o1.j0 = true;
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class g1 implements Runnable {
        g1() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                if (a.this.f0()) {
                    a.this.o3.setTypeface(null, 0);
                    a.this.n3.setTypeface(null, 0);
                    a aVar = a.this;
                    aVar.o3.setTextColor(aVar.R().getColor(R.color.white));
                    a aVar2 = a.this;
                    aVar2.n3.setTextColor(aVar2.R().getColor(R.color.white));
                }
            } catch (Exception unused) {
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class h extends TimerTask {
        h() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            Log.i(d.a.a.a.a(3269055220887519525L), d.a.a.a.a(3269055165052944677L));
            UsbService.w(com.e39.ak.e39ibus.app.o1.Y0(), false);
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class h0 extends BroadcastReceiver {

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$h0$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: Bordcomputer.java */
        class RunnableC0119a implements Runnable {
            RunnableC0119a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                if (a.this.a0() != null) {
                    try {
                        k2.a(a.this.a0());
                        a aVar = a.this;
                        RelativeLayout relativeLayout = aVar.Y3;
                        ImageView imageView = (ImageView) aVar.a0().findViewById(R.id.Open_Doors);
                        if (relativeLayout == null || a.Q0) {
                            return;
                        }
                        if (!a.O0 || (imageView.getVisibility() == 0 && !a.this.i4)) {
                            a aVar2 = a.this;
                            com.e39.ak.e39ibus.app.o1.m1 = aVar2.y4.getBoolean(aVar2.X(R.string.Key_Popup_music_broadcasts), false);
                            relativeLayout.setVisibility(8);
                        } else {
                            com.e39.ak.e39ibus.app.o1.m1 = false;
                            relativeLayout.setVisibility(0);
                            relativeLayout.setVisibility(0);
                        }
                    } catch (Exception e2) {
                        e2.printStackTrace();
                    }
                }
            }
        }

        /* JADX INFO: compiled from: Bordcomputer.java */
        class b implements Runnable {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ Intent f5239b;

            b(Intent intent) {
                this.f5239b = intent;
            }

            @Override // java.lang.Runnable
            public void run() {
                if (a.this.a0() != null) {
                    if (this.f5239b.hasExtra(d.a.a.a.a(3269062071360356645L))) {
                        a aVar = a.this;
                        aVar.f2.a(aVar.o(), a.this.a0(), false);
                    } else {
                        a aVar2 = a.this;
                        aVar2.f2.a(aVar2.o(), a.this.a0(), true);
                    }
                }
            }
        }

        h0() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            try {
                if (a.this.f0()) {
                    if (intent.getAction().equals(d.a.a.a.a(3269062037000618277L)) && a.this.o() != null && x2.e0.getCurrentItem() == 0) {
                        a.this.o().runOnUiThread(new RunnableC0119a());
                    }
                    if (!intent.getAction().equals(d.a.a.a.a(3269060761395331365L)) || intent.hasExtra(d.a.a.a.a(3269060615366443301L)) || a.this.o() == null || x2.e0.getCurrentItem() != 0) {
                        return;
                    }
                    a.this.o().runOnUiThread(new b(intent));
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class h1 implements Runnable {
        h1() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                if (a.this.f0()) {
                    a.this.o3.setTypeface(null, 1);
                    a.this.n3.setTypeface(null, 1);
                    a aVar = a.this;
                    aVar.o3.setTextColor(aVar.R().getColor(R.color.red));
                    a aVar2 = a.this;
                    aVar2.n3.setTextColor(aVar2.R().getColor(R.color.red));
                }
            } catch (Exception unused) {
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class i extends TimerTask {
        i() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            Log.i(d.a.a.a.a(3269055113513337125L), d.a.a.a.a(3269055040498893093L));
            UsbService.w(com.e39.ak.e39ibus.app.o1.o0, false);
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class i0 implements View.OnClickListener {
        i0() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            a aVar = a.this;
            if (aVar.o2) {
                aVar.o2 = false;
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class i1 implements Runnable {
        i1() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                a aVar = a.this;
                aVar.N2.setTextColor(aVar.R().getColor(R.color.red));
                a aVar2 = a.this;
                aVar2.M2.setTextColor(aVar2.R().getColor(R.color.red));
            } catch (Exception unused) {
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class j extends TimerTask {
        j() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            if (com.e39.ak.e39ibus.app.o1.m0) {
                return;
            }
            UsbService.w(com.e39.ak.e39ibus.app.o1.n.f5552b, false);
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class j0 implements View.OnClickListener {
        j0() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            a aVar = a.this;
            if (aVar.p2) {
                aVar.p2 = false;
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class j1 implements Runnable {
        j1() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                if (MainActivity.x.equals(d.a.a.a.a(3269073169555849509L))) {
                    a aVar = a.this;
                    aVar.N2.setTextColor(aVar.R().getColor(R.color.black));
                    a aVar2 = a.this;
                    aVar2.M2.setTextColor(aVar2.R().getColor(R.color.black));
                } else {
                    a aVar3 = a.this;
                    aVar3.N2.setTextColor(aVar3.R().getColor(R.color.white));
                    a aVar4 = a.this;
                    aVar4.M2.setTextColor(aVar4.R().getColor(R.color.white));
                }
            } catch (Exception unused) {
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class k extends TimerTask {
        k() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            if (com.e39.ak.e39ibus.app.o1.i1) {
                UsbService.w(com.e39.ak.e39ibus.app.o1.o1(), false);
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class k0 implements View.OnClickListener {
        k0() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            a aVar = a.this;
            boolean z = aVar.q2;
            if (!z && !aVar.r2) {
                aVar.b3(aVar.J2, aVar.X(R.string.OBDBoost));
                a aVar2 = a.this;
                aVar2.b3(aVar2.K2, d.a.a.a.a(3269060434977816869L));
                try {
                    a.this.C3.setProgress(0);
                    a.this.C3.setMax(2800);
                    a.this.C3.setVisibility(0);
                    a.this.B3.setProgress(0);
                    a.this.B3.setMax(2800);
                    a.this.K2.setTypeface(null, 0);
                    if (MainActivity.x.equals(d.a.a.a.a(3269060396323111205L))) {
                        a aVar3 = a.this;
                        aVar3.K2.setTextColor(aVar3.R().getColor(R.color.black));
                    } else {
                        a aVar4 = a.this;
                        aVar4.K2.setTextColor(aVar4.R().getColor(R.color.white));
                    }
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
                a aVar5 = a.this;
                aVar5.q2 = true;
                aVar5.r2 = false;
            } else if (aVar.r2 || !z) {
                aVar.b3(aVar.J2, aVar.R().getString(R.string.Engine));
                a aVar6 = a.this;
                aVar6.q2 = false;
                aVar6.r2 = false;
                try {
                    aVar6.B3.setProgress(0);
                    a.this.B3.setMax(100);
                    a.this.C3.setVisibility(8);
                    if (a.I1) {
                        a aVar7 = a.this;
                        aVar7.b3(aVar7.K2, aVar7.R().getString(R.string.Engine_ready));
                        if (MainActivity.x.equals(d.a.a.a.a(3269060306128797989L))) {
                            a aVar8 = a.this;
                            aVar8.K2.setTextColor(aVar8.R().getColor(R.color.black));
                        } else {
                            a aVar9 = a.this;
                            aVar9.K2.setTextColor(aVar9.R().getColor(R.color.white));
                        }
                    } else {
                        a aVar10 = a.this;
                        aVar10.b3(aVar10.K2, aVar10.R().getString(R.string.Engine_cold));
                        a.this.K2.setTypeface(null, 1);
                        if (MainActivity.x.equals(d.a.a.a.a(3269060310423765285L))) {
                            a aVar11 = a.this;
                            aVar11.K2.setTextColor(aVar11.R().getColor(R.color.grey));
                        } else {
                            a aVar12 = a.this;
                            aVar12.K2.setTextColor(aVar12.R().getColor(R.color.blue));
                        }
                    }
                } catch (Exception e3) {
                    e3.printStackTrace();
                }
            } else {
                aVar.b3(aVar.J2, aVar.X(R.string.Gearbox));
                a aVar13 = a.this;
                aVar13.b3(aVar13.K2, d.a.a.a.a(3269060387733176613L) + a.x0);
                try {
                    a.this.B3.setProgress(0);
                    if (a.w0.equals(d.a.a.a.a(3269060349078470949L))) {
                        a.this.B3.setMax(100);
                    } else {
                        a.this.B3.setMax(212);
                    }
                    a.this.C3.setVisibility(8);
                    a.this.K2.setTypeface(null, 0);
                    if (MainActivity.x.equals(d.a.a.a.a(3269060353373438245L))) {
                        a aVar14 = a.this;
                        aVar14.K2.setTextColor(aVar14.R().getColor(R.color.black));
                    } else {
                        a aVar15 = a.this;
                        aVar15.K2.setTextColor(aVar15.R().getColor(R.color.white));
                    }
                } catch (Exception e4) {
                    e4.printStackTrace();
                }
                a aVar16 = a.this;
                aVar16.r2 = true;
                aVar16.q2 = false;
            }
            a.this.y4.edit().putBoolean(d.a.a.a.a(3269061362690752805L), a.this.q2).apply();
            a.this.y4.edit().putBoolean(d.a.a.a.a(3269061306856177957L), a.this.r2).apply();
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class k1 implements Runnable {
        k1() {
        }

        @Override // java.lang.Runnable
        public void run() {
            ImageView imageView = a.this.y3;
            if (imageView != null) {
                imageView.setImageResource(R.drawable.icon_engine_red);
            }
            a aVar = a.this;
            TextView textView = aVar.K2;
            if (textView == null || aVar.q2 || aVar.r2) {
                return;
            }
            textView.setText(aVar.R().getString(R.string.Engine_hot));
            a.this.K2.setTypeface(null, 1);
            if (MainActivity.x.equals(d.a.a.a.a(3269073126606176549L))) {
                a aVar2 = a.this;
                aVar2.K2.setTextColor(aVar2.R().getColor(R.color.color_amber));
            } else {
                a aVar3 = a.this;
                aVar3.K2.setTextColor(aVar3.R().getColor(R.color.red));
            }
            a.this.r4 = true;
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class l extends CountDownTimer {

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$l$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: Bordcomputer.java */
        class RunnableC0120a implements Runnable {
            RunnableC0120a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                try {
                    a aVar = a.this;
                    if (aVar.r4) {
                        ImageView imageView = aVar.y3;
                        if (imageView != null) {
                            imageView.setImageResource(R.drawable.engine_icon);
                        }
                        a aVar2 = a.this;
                        if (aVar2.K2 != null && !aVar2.q2 && !aVar2.r2) {
                            if (MainActivity.x.equals(d.a.a.a.a(3269055010434122021L))) {
                                a aVar3 = a.this;
                                aVar3.K2.setTextColor(aVar3.R().getColor(R.color.black));
                            } else {
                                a aVar4 = a.this;
                                aVar4.K2.setTextColor(aVar4.R().getColor(R.color.white));
                            }
                        }
                        a.this.r4 = false;
                        return;
                    }
                    ImageView imageView2 = aVar.y3;
                    if (imageView2 != null) {
                        imageView2.setImageResource(R.drawable.icon_engine_red);
                    }
                    a aVar5 = a.this;
                    if (aVar5.K2 != null && !aVar5.q2 && !aVar5.r2) {
                        if (MainActivity.x.equals(d.a.a.a.a(3269054967484449061L))) {
                            a aVar6 = a.this;
                            aVar6.K2.setTextColor(aVar6.R().getColor(R.color.color_amber));
                        } else {
                            a aVar7 = a.this;
                            aVar7.K2.setTextColor(aVar7.R().getColor(R.color.red));
                        }
                    }
                    a.this.r4 = true;
                } catch (Exception unused) {
                }
            }
        }

        /* JADX INFO: compiled from: Bordcomputer.java */
        class b implements Runnable {
            b() {
            }

            @Override // java.lang.Runnable
            public void run() {
                try {
                    ImageView imageView = a.this.y3;
                    if (imageView != null) {
                        imageView.setImageResource(R.drawable.icon_engine_red);
                    }
                    a aVar = a.this;
                    if (aVar.K2 == null || aVar.q2 || aVar.r2) {
                        return;
                    }
                    if (MainActivity.x.equals(d.a.a.a.a(3269054950304579877L))) {
                        a aVar2 = a.this;
                        aVar2.K2.setTextColor(aVar2.R().getColor(R.color.color_amber));
                    } else {
                        a aVar3 = a.this;
                        aVar3.K2.setTextColor(aVar3.R().getColor(R.color.red));
                    }
                } catch (Exception unused) {
                }
            }
        }

        l(long j, long j2) {
            super(j, j2);
        }

        @Override // android.os.CountDownTimer
        public void onFinish() {
            try {
                if (a.this.f0()) {
                    a.this.o().runOnUiThread(new b());
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }

        @Override // android.os.CountDownTimer
        public void onTick(long j) {
            try {
                if (a.this.f0()) {
                    a.this.o().runOnUiThread(new RunnableC0120a());
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class l0 implements View.OnClickListener {
        l0() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            try {
                a.k0 = false;
                a aVar = a.this;
                boolean z = aVar.t2;
                if (!z && !aVar.u2) {
                    aVar.u2 = true;
                } else if (aVar.u2 && !z) {
                    aVar.u2 = false;
                    aVar.t2 = true;
                } else if (z) {
                    aVar.u2 = false;
                    aVar.t2 = false;
                }
                aVar.y4.edit().putBoolean(d.a.a.a.a(3269061225251799333L), a.this.t2).apply();
                a.this.y4.edit().putBoolean(d.a.a.a.a(3269061182302126373L), a.this.u2).apply();
                a aVar2 = a.this;
                if (aVar2.t2) {
                    a.k0 = true;
                    aVar2.b3(aVar2.s3, aVar2.X(R.string.OBDLambda));
                    a aVar3 = a.this;
                    aVar3.b3(aVar3.u3, d.a.a.a.a(3269061104992715045L));
                } else if (aVar2.u2) {
                    a.k0 = true;
                    aVar2.b3(aVar2.s3, aVar2.R().getString(R.string.Torque));
                    a aVar4 = a.this;
                    if (aVar4.y4.getBoolean(aVar4.X(R.string.Key_TorqueUnit), true)) {
                        a aVar5 = a.this;
                        aVar5.b3(aVar5.u3, aVar5.R().getString(R.string.TorqueUnit1));
                    } else {
                        a aVar6 = a.this;
                        aVar6.b3(aVar6.u3, aVar6.R().getString(R.string.TorqueUnit2));
                    }
                } else {
                    a.k0 = false;
                    aVar2.b3(aVar2.s3, aVar2.R().getString(R.string.Power));
                    if (q2.p) {
                        a aVar7 = a.this;
                        aVar7.b3(aVar7.u3, aVar7.R().getString(R.string.Power_unit_PS));
                    } else {
                        a aVar8 = a.this;
                        aVar8.b3(aVar8.u3, aVar8.R().getString(R.string.Power_unit_KW));
                    }
                }
                a aVar9 = a.this;
                aVar9.b3(aVar9.t3, d.a.a.a.a(3269061100697747749L));
                a aVar10 = a.this;
                aVar10.Y1(aVar10.H3, 0);
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class l1 implements Runnable {
        l1() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                String str = com.e39.ak.e39ibus.app.o1.X;
                byte b2 = -1;
                int iHashCode = str.hashCode();
                if (iHashCode != 103501) {
                    if (iHashCode != 3059428) {
                        if (iHashCode == 3641989 && str.equals(d.a.a.a.a(3269073105131340069L))) {
                            b2 = 1;
                        }
                    } else if (str.equals(d.a.a.a.a(3269073109426307365L))) {
                        b2 = 0;
                    }
                } else if (str.equals(d.a.a.a.a(3269073083656503589L))) {
                    b2 = 2;
                }
                if (b2 == 0) {
                    if (Objects.equals(MainActivity.x, d.a.a.a.a(3269073066476634405L))) {
                        return;
                    }
                    a.this.i3.setTypeface(null, 1);
                    a.this.h3.setTypeface(null, 1);
                    a aVar = a.this;
                    aVar.i3.setTextColor(aVar.R().getColor(R.color.blue));
                    a aVar2 = a.this;
                    aVar2.h3.setTextColor(aVar2.R().getColor(R.color.blue));
                    return;
                }
                if (b2 == 1) {
                    a.this.i3.setTypeface(null, 0);
                    a.this.h3.setTypeface(null, 0);
                    a aVar3 = a.this;
                    aVar3.i3.setTextColor(aVar3.R().getColor(R.color.white));
                    a aVar4 = a.this;
                    aVar4.h3.setTextColor(aVar4.R().getColor(R.color.white));
                    return;
                }
                if (b2 == 2 && !Objects.equals(MainActivity.x, d.a.a.a.a(3269073027821928741L))) {
                    a.this.i3.setTypeface(null, 1);
                    a.this.h3.setTypeface(null, 1);
                    a aVar5 = a.this;
                    aVar5.i3.setTextColor(aVar5.R().getColor(R.color.red));
                    a aVar6 = a.this;
                    aVar6.h3.setTextColor(aVar6.R().getColor(R.color.red));
                    a.this.X2();
                }
            } catch (Exception unused) {
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class m extends TimerTask {
        m() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            if (com.e39.ak.e39ibus.app.o1.i1) {
                UsbService.w(com.e39.ak.e39ibus.app.o1.m1(), false);
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class m0 implements View.OnClickListener {
        m0() {
        }

        /* JADX WARN: Code duplicated, block: B:27:0x0144  */
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            float f2;
            double d2;
            double d3;
            double d4;
            double d5;
            double d6;
            byte b2 = 0;
            if (a.U0 && !a.V0) {
                a.U0 = false;
                a.V0 = true;
                a aVar = a.this;
                aVar.b3(aVar.p3, d.a.a.a.a(3269061083517878565L));
                try {
                    int i2 = Integer.parseInt(com.e39.ak.e39ibus.app.o1.K);
                    if (a.this.y4.getBoolean(d.a.a.a.a(3269061070632976677L), true)) {
                        a aVar2 = a.this;
                        aVar2.b3(aVar2.r3, d.a.a.a.a(3269061019093369125L));
                        f2 = Float.parseFloat(a.this.y4.getString(d.a.a.a.a(3269060967553761573L), d.a.a.a.a(3269060881654415653L)).replace(d.a.a.a.a(3269060864474546469L), d.a.a.a.a(3269060873064481061L)));
                    } else {
                        a aVar3 = a.this;
                        aVar3.b3(aVar3.r3, d.a.a.a.a(3269060847294677285L));
                        f2 = Float.parseFloat(a.this.y4.getString(d.a.a.a.a(3269059696243441957L), d.a.a.a.a(3269059610344096037L)).replace(d.a.a.a.a(3269059593164226853L), d.a.a.a.a(3269059601754161445L)));
                    }
                    String strA = d.a.a.a.a(3269059575984357669L);
                    a aVar4 = a.this;
                    Log.e(strA, String.valueOf(aVar4.y4.getString(aVar4.X(R.string.Key_FuelFactor), d.a.a.a.a(3269059524444750117L))));
                    a aVar5 = a.this;
                    String string = aVar5.y4.getString(aVar5.X(R.string.Key_FuelFactor), d.a.a.a.a(3269059533034684709L));
                    int iHashCode = string.hashCode();
                    if (iHashCode != 49) {
                        if (iHashCode != 48564) {
                            if (iHashCode == 1505537 && string.equals(d.a.a.a.a(3269059498674946341L))) {
                                b2 = 2;
                            } else {
                                b2 = -1;
                            }
                        } else if (string.equals(d.a.a.a.a(3269059515854815525L))) {
                            b2 = 1;
                        } else {
                            b2 = -1;
                        }
                    } else if (!string.equals(d.a.a.a.a(3269059507264880933L))) {
                        b2 = -1;
                    }
                    if (b2 != 0) {
                        if (b2 == 1) {
                            d5 = f2;
                            double d7 = i2;
                            Double.isNaN(d7);
                            d6 = d7 * 0.0265d;
                            Double.isNaN(d5);
                        } else if (b2 != 2) {
                            d2 = f2;
                            double d8 = i2;
                            Double.isNaN(d8);
                            d3 = d8 * 0.0233d;
                            Double.isNaN(d2);
                        } else {
                            d5 = f2;
                            double d9 = i2;
                            Double.isNaN(d9);
                            d6 = d9 * 0.0179d;
                            Double.isNaN(d5);
                        }
                        d4 = d5 * d6;
                        float f3 = (float) d4;
                        a aVar6 = a.this;
                        aVar6.b3(aVar6.q3, aVar6.I2(String.valueOf((int) f3)));
                    } else {
                        d2 = f2;
                        double d10 = i2;
                        Double.isNaN(d10);
                        d3 = d10 * 0.0233d;
                        Double.isNaN(d2);
                    }
                    d4 = d2 * d3;
                    float f4 = (float) d4;
                    a aVar7 = a.this;
                    aVar7.b3(aVar7.q3, aVar7.I2(String.valueOf((int) f4)));
                } catch (NumberFormatException e2) {
                    Log.e(d.a.a.a.a(3269059477200109861L), e2.getMessage());
                }
            } else if (a.U0 || !a.V0) {
                a aVar8 = a.this;
                aVar8.b3(aVar8.r3, aVar8.X(R.string.Trip));
                a.U0 = true;
                a.V0 = false;
                a aVar9 = a.this;
                aVar9.b3(aVar9.q3, aVar9.I2(String.valueOf(com.e39.ak.e39ibus.app.o1.h1)));
            } else {
                a aVar10 = a.this;
                aVar10.b3(aVar10.r3, aVar10.X(R.string.Mileage));
                a.U0 = false;
                a.V0 = false;
                a aVar11 = a.this;
                aVar11.b3(aVar11.p3, a.t0);
                a aVar12 = a.this;
                aVar12.b3(aVar12.q3, aVar12.I2(String.valueOf(com.e39.ak.e39ibus.app.o1.K)));
            }
            a.this.y4.edit().putBoolean(a.this.A2, a.U0).apply();
            a.this.y4.edit().putBoolean(d.a.a.a.a(3269059412775600421L), a.V0).apply();
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class m1 implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ TextView f5254b;

        m1(TextView textView) {
            this.f5254b = textView;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f5254b.setTypeface(null, 1);
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class n extends TimerTask {
        n() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            UsbService.w(com.e39.ak.e39ibus.app.o1.l0, false);
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class n0 implements View.OnClickListener {
        n0() {
        }

        /* JADX WARN: Code duplicated, block: B:27:0x01c1  */
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            float f2;
            double d2;
            double d3;
            double d4;
            double d5;
            double d6;
            try {
                byte b2 = 0;
                if (a.U0) {
                    com.e39.ak.e39ibus.app.o1.h1 = 0;
                    a aVar = a.this;
                    aVar.q3.setText(aVar.I2(String.valueOf(0)));
                    a.this.y4.edit().putInt(d.a.a.a.a(3269059361235992869L), com.e39.ak.e39ibus.app.o1.h1).apply();
                    a.this.T2(a.this.X(R.string.Trip) + d.a.a.a.a(3269059305401418021L) + a.this.X(R.string.reset));
                    return;
                }
                if (!a.V0) {
                    a aVar2 = a.this;
                    aVar2.q3.setText(aVar2.I2(String.valueOf(com.e39.ak.e39ibus.app.o1.K)));
                    return;
                }
                int i2 = Integer.parseInt(com.e39.ak.e39ibus.app.o1.K);
                if (a.this.y4.getBoolean(d.a.a.a.a(3269059279631614245L), true)) {
                    a aVar3 = a.this;
                    aVar3.b3(aVar3.r3, d.a.a.a.a(3269060104265335077L));
                    f2 = Float.parseFloat(a.this.y4.getString(d.a.a.a.a(3269060052725727525L), d.a.a.a.a(3269059966826381605L)).replace(d.a.a.a.a(3269059949646512421L), d.a.a.a.a(3269059958236447013L)));
                    a.this.y4.edit().putBoolean(d.a.a.a.a(3269059932466643237L), false).apply();
                } else {
                    a aVar4 = a.this;
                    aVar4.b3(aVar4.r3, d.a.a.a.a(3269059228092006693L));
                    f2 = Float.parseFloat(a.this.y4.getString(d.a.a.a.a(3269059176552399141L), d.a.a.a.a(3269060190164680997L)).replace(d.a.a.a.a(3269060172984811813L), d.a.a.a.a(3269060181574746405L)));
                    a.this.y4.edit().putBoolean(d.a.a.a.a(3269060155804942629L), true).apply();
                }
                Log.i(d.a.a.a.a(3269059880927035685L), i2 + d.a.a.a.a(3269059829387428133L) + f2);
                a aVar5 = a.this;
                String string = aVar5.y4.getString(aVar5.X(R.string.Key_FuelFactor), d.a.a.a.a(3269059786437755173L));
                int iHashCode = string.hashCode();
                if (iHashCode != 49) {
                    if (iHashCode != 48564) {
                        if (iHashCode == 1505537 && string.equals(d.a.a.a.a(3269059752078016805L))) {
                            b2 = 2;
                        } else {
                            b2 = -1;
                        }
                    } else if (string.equals(d.a.a.a.a(3269059769257885989L))) {
                        b2 = 1;
                    } else {
                        b2 = -1;
                    }
                } else if (!string.equals(d.a.a.a.a(3269059760667951397L))) {
                    b2 = -1;
                }
                if (b2 != 0) {
                    if (b2 == 1) {
                        d5 = f2;
                        double d7 = i2;
                        Double.isNaN(d7);
                        d6 = d7 * 0.0265d;
                        Double.isNaN(d5);
                    } else if (b2 != 2) {
                        d2 = f2;
                        double d8 = i2;
                        Double.isNaN(d8);
                        d3 = d8 * 0.0233d;
                        Double.isNaN(d2);
                    } else {
                        d5 = f2;
                        double d9 = i2;
                        Double.isNaN(d9);
                        d6 = d9 * 0.0179d;
                        Double.isNaN(d5);
                    }
                    d4 = d5 * d6;
                    float f3 = (float) d4;
                    Log.i(d.a.a.a.a(3269067410004705573L), String.valueOf(f3));
                    a aVar6 = a.this;
                    aVar6.b3(aVar6.p3, d.a.a.a.a(3269067384234901797L));
                    a aVar7 = a.this;
                    aVar7.b3(aVar7.q3, aVar7.I2(String.valueOf((int) f3)));
                }
                d2 = f2;
                double d10 = i2;
                Double.isNaN(d10);
                d3 = d10 * 0.0233d;
                Double.isNaN(d2);
                d4 = d2 * d3;
                float f4 = (float) d4;
                Log.i(d.a.a.a.a(3269067410004705573L), String.valueOf(f4));
                a aVar8 = a.this;
                aVar8.b3(aVar8.p3, d.a.a.a.a(3269067384234901797L));
                a aVar9 = a.this;
                aVar9.b3(aVar9.q3, aVar9.I2(String.valueOf((int) f4)));
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class n1 implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ TextView f5257b;

        n1(TextView textView) {
            this.f5257b = textView;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f5257b.setTypeface(null, 0);
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class o extends TimerTask {
        o() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            a.I0 = true;
            if (System.currentTimeMillis() > com.e39.ak.e39ibus.app.o1.n.f5553c + 2000) {
                UsbService.w(com.e39.ak.e39ibus.app.o1.k0, false);
                return;
            }
            if (com.e39.ak.e39ibus.app.d2.f4965b) {
                return;
            }
            if (com.e39.ak.e39ibus.app.j2.e.e0 && com.e39.ak.e39ibus.app.o1.e1) {
                return;
            }
            if (Objects.equals(a.M0, d.a.a.a.a(3269054933124710693L))) {
                int i2 = com.e39.ak.e39ibus.app.o1.c1;
                if (i2 != -500) {
                    com.e39.ak.e39ibus.app.o1.n(i2);
                } else {
                    com.e39.ak.e39ibus.app.o1.n(0);
                }
            }
            if (Objects.equals(a.M0, d.a.a.a.a(3269054898764972325L))) {
                com.e39.ak.e39ibus.app.o1.B(com.e39.ak.e39ibus.app.o1.d1);
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class o0 implements View.OnClickListener {
        o0() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (a.U0) {
                a aVar = a.this;
                aVar.b3(aVar.r3, aVar.X(R.string.Mileage));
                a.U0 = false;
                a aVar2 = a.this;
                aVar2.b3(aVar2.q3, aVar2.I2(String.valueOf(com.e39.ak.e39ibus.app.o1.K)));
                return;
            }
            a aVar3 = a.this;
            aVar3.r3.setText(aVar3.X(R.string.Trip));
            a.U0 = true;
            a aVar4 = a.this;
            aVar4.b3(aVar4.q3, aVar4.I2(String.valueOf(com.e39.ak.e39ibus.app.o1.h1)));
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class o1 implements MediaPlayer.OnPreparedListener {
        o1() {
        }

        @Override // android.media.MediaPlayer.OnPreparedListener
        public void onPrepared(MediaPlayer mediaPlayer) {
            mediaPlayer.start();
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class p implements View.OnLongClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ View f5261b;

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$p$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: Bordcomputer.java */
        class RunnableC0121a implements Runnable {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ String f5263b;

            RunnableC0121a(String str) {
                this.f5263b = str;
            }

            @Override // java.lang.Runnable
            public void run() {
                if (com.e39.ak.e39ibus.app.v1.f0) {
                    return;
                }
                if (this.f5263b.equals(d.a.a.a.a(3269054864405233957L))) {
                    com.e39.ak.e39ibus.app.o1.x(0);
                } else {
                    com.e39.ak.e39ibus.app.o1.x(Integer.parseInt(this.f5263b.replaceAll(d.a.a.a.a(3269054834340462885L), d.a.a.a.a(3269054825750528293L))) - 1);
                }
            }
        }

        /* JADX INFO: compiled from: Bordcomputer.java */
        class b implements Animation.AnimationListener {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            final /* synthetic */ RelativeLayout f5265a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ ViewGroup f5266b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            final /* synthetic */ LinearLayout f5267c;

            /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$p$b$a, reason: collision with other inner class name */
            /* JADX INFO: compiled from: Bordcomputer.java */
            class AnimationAnimationListenerC0122a implements Animation.AnimationListener {
                AnimationAnimationListenerC0122a() {
                }

                @Override // android.view.animation.Animation.AnimationListener
                public void onAnimationEnd(Animation animation) {
                    k2.m = false;
                    k2.a(p.this.f5261b);
                    com.e39.ak.e39ibus.app.o1.n.d(0);
                    com.e39.ak.e39ibus.app.o1.n.a(0);
                    a aVar = a.this;
                    aVar.f2.a(aVar.o(), p.this.f5261b, false);
                    b bVar = b.this;
                    bVar.f5266b.removeView(bVar.f5267c);
                }

                @Override // android.view.animation.Animation.AnimationListener
                public void onAnimationRepeat(Animation animation) {
                }

                @Override // android.view.animation.Animation.AnimationListener
                public void onAnimationStart(Animation animation) {
                }
            }

            b(RelativeLayout relativeLayout, ViewGroup viewGroup, LinearLayout linearLayout) {
                this.f5265a = relativeLayout;
                this.f5266b = viewGroup;
                this.f5267c = linearLayout;
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationEnd(Animation animation) {
                a aVar = a.this;
                if (aVar.i4) {
                    float f2 = aVar.y4.getFloat(d.a.a.a.a(3269054821455560997L), 3.0f);
                    Display defaultDisplay = a.this.o().getWindowManager().getDefaultDisplay();
                    Point point = new Point();
                    defaultDisplay.getSize(point);
                    int i2 = point.y;
                    float f3 = f2 >= 4.0f ? 2.0f : f2 + 0.5f;
                    a.this.y4.edit().putFloat(d.a.a.a.a(3269055839362810149L), f3).apply();
                    a aVar2 = a.this;
                    aVar2.F2(aVar2.y4.getString(a.this.z2 + d.a.a.a.a(3269055740578562341L) + String.valueOf(com.e39.ak.e39ibus.app.o1.T0), a.this.w2).split(d.a.a.a.a(3269055749168496933L)));
                    RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, (int) (((float) i2) / f3));
                    layoutParams.addRule(13, -1);
                    this.f5265a.setLayoutParams(layoutParams);
                    this.f5265a.startAnimation(a.this.x2());
                } else {
                    this.f5265a.startAnimation(aVar.y2());
                }
                this.f5265a.getAnimation().setAnimationListener(new AnimationAnimationListenerC0122a());
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationRepeat(Animation animation) {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationStart(Animation animation) {
            }
        }

        /* JADX INFO: compiled from: Bordcomputer.java */
        class c implements Runnable {
            c() {
            }

            @Override // java.lang.Runnable
            public void run() {
                com.e39.ak.e39ibus.app.o1.c();
            }
        }

        p(View view) {
            this.f5261b = view;
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code duplicated, block: B:36:0x00fc  */
        /* JADX WARN: Code duplicated, block: B:52:0x0190  */
        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            byte b2;
            a aVar = a.this;
            String string = aVar.y4.getString(aVar.X(R.string.Key_LongPressVehicleOptions), d.a.a.a.a(3269055723398693157L));
            Log.i(d.a.a.a.a(3269055714808758565L), d.a.a.a.a(3269055641794314533L) + string);
            int iHashCode = string.hashCode();
            switch (iHashCode) {
                case -1102877155:
                    if (!string.equals(d.a.a.a.a(3269055461405688101L))) {
                        b2 = -1;
                    } else {
                        b2 = 2;
                    }
                    break;
                case 100384:
                    if (!string.equals(d.a.a.a.a(3269055478585557285L))) {
                        b2 = -1;
                    } else {
                        b2 = 1;
                    }
                    break;
                case 3029746:
                    if (!string.equals(d.a.a.a.a(3269062938943750437L))) {
                        b2 = -1;
                    } else {
                        b2 = 8;
                    }
                    break;
                case 109651828:
                    if (!string.equals(d.a.a.a.a(3269055487175491877L))) {
                        b2 = -1;
                    } else {
                        b2 = 0;
                    }
                    break;
                case 950199756:
                    if (!string.equals(d.a.a.a.a(3269062934648783141L))) {
                        b2 = -1;
                    } else {
                        b2 = 9;
                    }
                    break;
                default:
                    switch (iHashCode) {
                        case 170546613:
                            if (!string.equals(d.a.a.a.a(3269055414161047845L))) {
                                b2 = -1;
                            } else {
                                b2 = 3;
                            }
                            break;
                        case 170546614:
                            if (!string.equals(d.a.a.a.a(3269055379801309477L))) {
                                b2 = -1;
                            } else {
                                b2 = 4;
                            }
                            break;
                        case 170546615:
                            if (!string.equals(d.a.a.a.a(3269055345441571109L))) {
                                b2 = -1;
                            } else {
                                b2 = 5;
                            }
                            break;
                        case 170546616:
                            if (!string.equals(d.a.a.a.a(3269063007663227173L))) {
                                b2 = -1;
                            } else {
                                b2 = 6;
                            }
                            break;
                        case 170546617:
                            if (!string.equals(d.a.a.a.a(3269062973303488805L))) {
                                b2 = -1;
                            } else {
                                b2 = 7;
                            }
                            break;
                        default:
                            b2 = -1;
                            break;
                    }
                    break;
            }
            switch (b2) {
                case 0:
                    a.j0 = true;
                    a.this.o().z().l().q(R.id.container, new u2()).i();
                    return true;
                case 1:
                    a.this.o().z().l().q(R.id.container, new com.e39.ak.e39ibus.app.n1()).i();
                    return true;
                case 2:
                case 3:
                case 4:
                case 5:
                case 6:
                case 7:
                    new Thread(new RunnableC0121a(string)).start();
                    ViewGroup viewGroup = (ViewGroup) this.f5261b;
                    LinearLayout linearLayout = (LinearLayout) a.this.o().getLayoutInflater().inflate(R.layout.snowfall, (ViewGroup) null);
                    if (a.N0) {
                        a aVar2 = a.this;
                        if (aVar2.y4.getBoolean(aVar2.X(R.string.Key_ChristmasMode), false)) {
                            try {
                                k2.m = true;
                                k2.a(this.f5261b);
                                com.e39.ak.e39ibus.app.o1.n.d(255);
                                com.e39.ak.e39ibus.app.o1.n.a(0);
                                a aVar3 = a.this;
                                aVar3.f2.a(aVar3.o(), this.f5261b, false);
                                break;
                            } catch (Exception unused) {
                            }
                            viewGroup.addView(linearLayout);
                        }
                        RelativeLayout relativeLayout = (RelativeLayout) this.f5261b.findViewById(R.id.doorLayout);
                        if (relativeLayout != null) {
                            a aVar4 = a.this;
                            if (aVar4.i4) {
                                relativeLayout.startAnimation(aVar4.C2());
                            } else {
                                relativeLayout.startAnimation(aVar4.B2());
                            }
                            relativeLayout.getAnimation().setAnimationListener(new b(relativeLayout, viewGroup, linearLayout));
                        }
                    }
                    return true;
                case 8:
                    if (k2.f5424g) {
                        UsbService.w(com.e39.ak.e39ibus.app.o1.l0(new int[]{63, 5, 36, 12, 0, 1, 0}), false);
                        a aVar5 = a.this;
                        aVar5.T2(aVar5.X(R.string.CautionTailgate));
                    } else if (com.e39.ak.e39ibus.app.o1.S == 0) {
                        a aVar6 = a.this;
                        if (aVar6.y4.getString(aVar6.X(R.string.Key_OpenCloseTelegram), d.a.a.a.a(3269062900289044773L)).equals(d.a.a.a.a(3269062857339371813L))) {
                            UsbService.w(com.e39.ak.e39ibus.app.o1.l0(new int[]{63, 6, 0, 12, 0, 8, 1, 0}), false);
                        } else {
                            a aVar7 = a.this;
                            if (aVar7.y4.getString(aVar7.X(R.string.Key_OpenCloseTelegram), d.a.a.a.a(3269062848749437221L)).equals(d.a.a.a.a(3269062805799764261L))) {
                                UsbService.w(com.e39.ak.e39ibus.app.o1.l0(new int[]{63, 6, 0, 12, 0, 8, 1, 0}), false);
                            } else {
                                UsbService.w(com.e39.ak.e39ibus.app.o1.l0(new int[]{63, 6, 0, 12, 0, 16, 1, 0}), false);
                            }
                        }
                    } else {
                        a aVar8 = a.this;
                        aVar8.T2(aVar8.X(R.string.MovingVehicle));
                    }
                    return true;
                case 9:
                    new Thread(new c()).start();
                    return true;
                default:
                    return true;
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class p0 implements View.OnClickListener {
        p0() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (!a.U0) {
                a aVar = a.this;
                aVar.b3(aVar.q3, aVar.I2(String.valueOf(com.e39.ak.e39ibus.app.o1.K)));
                return;
            }
            com.e39.ak.e39ibus.app.o1.h1 = 0;
            a aVar2 = a.this;
            aVar2.b3(aVar2.q3, aVar2.I2(String.valueOf(0)));
            MainActivity.y.edit().putInt(d.a.a.a.a(3269067354170130725L), com.e39.ak.e39ibus.app.o1.h1).apply();
            a.this.T2(a.this.X(R.string.Trip) + d.a.a.a.a(3269067315515425061L) + a.this.X(R.string.reset));
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class p1 implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String f5272b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ byte f5273c;

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$p1$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: Bordcomputer.java */
        class ViewOnClickListenerC0123a implements View.OnClickListener {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ AlertDialog f5275b;

            /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$p1$a$a, reason: collision with other inner class name */
            /* JADX INFO: compiled from: Bordcomputer.java */
            class DialogInterfaceOnClickListenerC0124a implements DialogInterface.OnClickListener {

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                final /* synthetic */ Switch f5277b;

                /* JADX INFO: renamed from: c, reason: collision with root package name */
                final /* synthetic */ Spinner f5278c;

                DialogInterfaceOnClickListenerC0124a(Switch r2, Spinner spinner) {
                    this.f5277b = r2;
                    this.f5278c = spinner;
                }

                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i2) {
                    if (this.f5277b.isChecked()) {
                        int selectedItemPosition = this.f5278c.getSelectedItemPosition();
                        int i3 = 3;
                        if (selectedItemPosition != 0) {
                            if (selectedItemPosition == 1) {
                                i3 = 1;
                            } else if (selectedItemPosition != 2) {
                                i3 = selectedItemPosition != 3 ? 5 : 15;
                            } else {
                                i3 = 10;
                            }
                        }
                        a.H1 = true;
                        a.this.y4.edit().putInt(a.this.X(R.string.Key_AutoResetCons) + ((int) p1.this.f5273c), i3).apply();
                        p1 p1Var = p1.this;
                        a.this.E2(p1Var.f5273c, ((long) i3) * 1000 * 60);
                    } else {
                        a.H1 = false;
                        a.this.y4.edit().putInt(a.this.X(R.string.Key_AutoResetCons) + ((int) p1.this.f5273c), 0).apply();
                        p1 p1Var2 = p1.this;
                        if (p1Var2.f5273c == 1) {
                            a.this.u2();
                        } else {
                            a.this.v2();
                        }
                    }
                    dialogInterface.dismiss();
                }
            }

            /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$p1$a$b */
            /* JADX INFO: compiled from: Bordcomputer.java */
            class b implements DialogInterface.OnClickListener {
                b() {
                }

                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i2) {
                    dialogInterface.dismiss();
                }
            }

            /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$p1$a$c */
            /* JADX INFO: compiled from: Bordcomputer.java */
            class c implements DialogInterface.OnClickListener {
                c() {
                }

                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i2) {
                    a.this.y4.edit().putString(a.this.X(R.string.Key_ConsumptionMonitor) + String.valueOf((int) p1.this.f5273c), d.a.a.a.a(3269073010642059557L)).apply();
                    a.this.y4.edit().putString(a.this.X(R.string.Key_ConsumptionMonitorTimes) + String.valueOf((int) p1.this.f5273c), d.a.a.a.a(3269073006347092261L)).apply();
                    dialogInterface.dismiss();
                    ViewOnClickListenerC0123a.this.f5275b.dismiss();
                }
            }

            ViewOnClickListenerC0123a(AlertDialog alertDialog) {
                this.f5275b = alertDialog;
            }

            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                AlertDialog.Builder builder = new AlertDialog.Builder(a.this.v());
                builder.setTitle(p1.this.f5272b + d.a.a.a.a(3269073019231994149L) + a.this.X(R.string.Monitor) + d.a.a.a.a(3269072993462190373L) + a.this.X(R.string.action_settings));
                ScrollView scrollView = new ScrollView(a.this.v());
                TextView textView = new TextView(a.this.v());
                textView.setText(a.this.X(R.string.AutoReset_summary));
                textView.setTextSize(a.this.R().getDimension(R.dimen.font_button_12));
                LinearLayout linearLayout = new LinearLayout(a.this.v());
                Switch r3 = new Switch(a.this.v());
                r3.setText(a.this.X(R.string.AutoReset));
                Spinner spinner = new Spinner(a.this.v());
                if (MainActivity.x.equals(d.a.a.a.a(3269073002052124965L))) {
                    spinner.setPopupBackgroundResource(R.color.grey);
                }
                ArrayAdapter arrayAdapter = new ArrayAdapter(a.this.o(), android.R.layout.select_dialog_item);
                arrayAdapter.add(d.a.a.a.a(3269072959102452005L));
                arrayAdapter.add(d.a.a.a.a(3269072950512517413L));
                arrayAdapter.add(d.a.a.a.a(3269080604144238885L));
                arrayAdapter.add(d.a.a.a.a(3269080591259336997L));
                spinner.setAdapter((SpinnerAdapter) arrayAdapter);
                int i2 = a.this.y4.getInt(a.this.X(R.string.Key_AutoResetCons) + ((int) p1.this.f5273c), 0);
                if (i2 == 0) {
                    spinner.setSelection(1);
                    r3.setChecked(false);
                } else if (i2 == 3) {
                    spinner.setSelection(0);
                    r3.setChecked(true);
                } else if (i2 == 5) {
                    spinner.setSelection(1);
                    r3.setChecked(true);
                } else if (i2 == 10) {
                    spinner.setSelection(2);
                    r3.setChecked(true);
                } else if (i2 == 15) {
                    spinner.setSelection(3);
                    r3.setChecked(true);
                }
                linearLayout.addView(r3);
                linearLayout.addView(spinner);
                LinearLayout linearLayout2 = new LinearLayout(a.this.v());
                linearLayout2.setOrientation(1);
                linearLayout2.addView(textView);
                linearLayout2.addView(linearLayout);
                scrollView.addView(linearLayout2);
                scrollView.setPadding(10, 0, 10, 0);
                builder.setView(scrollView);
                builder.setPositiveButton(a.this.X(android.R.string.ok), new DialogInterfaceOnClickListenerC0124a(r3, spinner));
                builder.setNegativeButton(a.this.X(android.R.string.cancel), new b());
                builder.setNeutralButton(a.this.X(R.string.DeleteData), new c());
                builder.show();
            }
        }

        p1(String str, byte b2) {
            this.f5272b = str;
            this.f5273c = b2;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            AlertDialog alertDialogCreate = new AlertDialog.Builder(a.this.o()).create();
            alertDialogCreate.setTitle(this.f5272b + d.a.a.a.a(3269080561194565925L) + a.this.X(R.string.Monitor));
            RelativeLayout relativeLayout = new RelativeLayout(a.this.v());
            relativeLayout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -1));
            com.e39.ak.e39ibus.app.z0.a aVar = new com.e39.ak.e39ibus.app.z0.a(a.this.o());
            View viewB = aVar.b(this.f5273c);
            viewB.setLayoutParams(new ViewGroup.LayoutParams(-1, -1));
            relativeLayout.addView(viewB);
            relativeLayout.addView(aVar.f6287g);
            relativeLayout.addView(aVar.f6288h);
            ImageView imageView = new ImageView(a.this.v());
            if (Build.VERSION.SDK_INT >= 21) {
                imageView.setImageDrawable(a.this.v().getDrawable(android.R.drawable.ic_menu_preferences));
            } else {
                imageView.setImageDrawable(a.this.R().getDrawable(android.R.drawable.ic_menu_preferences));
            }
            imageView.setPadding(0, 0, 50, 0);
            imageView.setOnClickListener(new ViewOnClickListenerC0123a(alertDialogCreate));
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
            layoutParams.addRule(10);
            layoutParams.addRule(21);
            imageView.setLayoutParams(layoutParams);
            relativeLayout.addView(imageView);
            alertDialogCreate.setView(relativeLayout);
            alertDialogCreate.show();
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class q implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ View f5282b;

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$q$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: Bordcomputer.java */
        class RunnableC0125a implements Runnable {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ String f5284b;

            RunnableC0125a(String str) {
                this.f5284b = str;
            }

            @Override // java.lang.Runnable
            public void run() {
                if (com.e39.ak.e39ibus.app.v1.f0) {
                    return;
                }
                if (this.f5284b.equals(d.a.a.a.a(3269062797209829669L))) {
                    com.e39.ak.e39ibus.app.o1.x(0);
                } else {
                    com.e39.ak.e39ibus.app.o1.x(Integer.parseInt(this.f5284b.replaceAll(d.a.a.a.a(3269062749965189413L), d.a.a.a.a(3269062741375254821L))) - 1);
                }
            }
        }

        /* JADX INFO: compiled from: Bordcomputer.java */
        class b implements Animation.AnimationListener {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            final /* synthetic */ RelativeLayout f5286a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ ViewGroup f5287b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            final /* synthetic */ LinearLayout f5288c;

            /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$q$b$a, reason: collision with other inner class name */
            /* JADX INFO: compiled from: Bordcomputer.java */
            class AnimationAnimationListenerC0126a implements Animation.AnimationListener {
                AnimationAnimationListenerC0126a() {
                }

                @Override // android.view.animation.Animation.AnimationListener
                public void onAnimationEnd(Animation animation) {
                    k2.m = false;
                    k2.a(q.this.f5282b);
                    com.e39.ak.e39ibus.app.o1.n.d(0);
                    com.e39.ak.e39ibus.app.o1.n.a(0);
                    a aVar = a.this;
                    aVar.f2.a(aVar.o(), q.this.f5282b, false);
                    b bVar = b.this;
                    bVar.f5287b.removeView(bVar.f5288c);
                }

                @Override // android.view.animation.Animation.AnimationListener
                public void onAnimationRepeat(Animation animation) {
                }

                @Override // android.view.animation.Animation.AnimationListener
                public void onAnimationStart(Animation animation) {
                }
            }

            b(RelativeLayout relativeLayout, ViewGroup viewGroup, LinearLayout linearLayout) {
                this.f5286a = relativeLayout;
                this.f5287b = viewGroup;
                this.f5288c = linearLayout;
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationEnd(Animation animation) {
                a aVar = a.this;
                if (aVar.i4) {
                    float f2 = aVar.y4.getFloat(d.a.a.a.a(3269062719900418341L), 3.0f);
                    Display defaultDisplay = a.this.o().getWindowManager().getDefaultDisplay();
                    Point point = new Point();
                    defaultDisplay.getSize(point);
                    int i2 = point.y;
                    float f3 = f2 >= 4.0f ? 2.0f : f2 + 0.5f;
                    a.this.y4.edit().putFloat(d.a.a.a.a(3269062655475908901L), f3).apply();
                    a aVar2 = a.this;
                    aVar2.F2(aVar2.y4.getString(a.this.z2 + d.a.a.a.a(3269062573871530277L) + String.valueOf(com.e39.ak.e39ibus.app.o1.T0), a.this.w2).split(d.a.a.a.a(3269062548101726501L)));
                    RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, (int) (((float) i2) / f3));
                    layoutParams.addRule(13, -1);
                    this.f5286a.setLayoutParams(layoutParams);
                    this.f5286a.startAnimation(a.this.x2());
                } else {
                    this.f5286a.startAnimation(aVar.y2());
                }
                this.f5286a.getAnimation().setAnimationListener(new AnimationAnimationListenerC0126a());
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationRepeat(Animation animation) {
            }

            @Override // android.view.animation.Animation.AnimationListener
            public void onAnimationStart(Animation animation) {
            }
        }

        /* JADX INFO: compiled from: Bordcomputer.java */
        class c implements Runnable {
            c() {
            }

            @Override // java.lang.Runnable
            public void run() {
                com.e39.ak.e39ibus.app.o1.c();
            }
        }

        q(View view) {
            this.f5282b = view;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (a.this.k2 + 1000 > System.currentTimeMillis()) {
                a aVar = a.this;
                String string = aVar.y4.getString(aVar.X(R.string.Key_DoubleClickVehicleOptions), d.a.a.a.a(3269062556691661093L));
                Log.i(d.a.a.a.a(3269062513741988133L), d.a.a.a.a(3269063557419041061L) + string);
                byte b2 = -1;
                int iHashCode = string.hashCode();
                switch (iHashCode) {
                    case -1102877155:
                        if (string.equals(d.a.a.a.a(3269063351260610853L))) {
                            b2 = 2;
                        }
                        break;
                    case 100384:
                        if (string.equals(d.a.a.a.a(3269063368440480037L))) {
                            b2 = 1;
                        }
                        break;
                    case 3029746:
                        if (string.equals(d.a.a.a.a(3269063149397147941L))) {
                            b2 = 8;
                        }
                        break;
                    case 109651828:
                        if (string.equals(d.a.a.a.a(3269063411390152997L))) {
                            b2 = 0;
                        }
                        break;
                    case 950199756:
                        if (string.equals(d.a.a.a.a(3269063127922311461L))) {
                            b2 = 9;
                        }
                        break;
                    default:
                        switch (iHashCode) {
                            case 170546613:
                                if (string.equals(d.a.a.a.a(3269063321195839781L))) {
                                    b2 = 3;
                                }
                                break;
                            case 170546614:
                                if (string.equals(d.a.a.a.a(3269063286836101413L))) {
                                    b2 = 4;
                                }
                                break;
                            case 170546615:
                                if (string.equals(d.a.a.a.a(3269063252476363045L))) {
                                    b2 = 5;
                                }
                                break;
                            case 170546616:
                                if (string.equals(d.a.a.a.a(3269063218116624677L))) {
                                    b2 = 6;
                                }
                                break;
                            case 170546617:
                                if (string.equals(d.a.a.a.a(3269063183756886309L))) {
                                    b2 = 7;
                                }
                                break;
                        }
                        break;
                }
                switch (b2) {
                    case 0:
                        a.j0 = true;
                        a.this.o().z().l().q(R.id.container, new u2()).i();
                        break;
                    case 1:
                        a.this.o().z().l().q(R.id.container, new com.e39.ak.e39ibus.app.n1()).i();
                        break;
                    case 2:
                    case 3:
                    case 4:
                    case 5:
                    case 6:
                    case 7:
                        new Thread(new RunnableC0125a(string)).start();
                        ViewGroup viewGroup = (ViewGroup) this.f5282b;
                        LinearLayout linearLayout = (LinearLayout) a.this.o().getLayoutInflater().inflate(R.layout.snowfall, (ViewGroup) null);
                        if (a.N0) {
                            a aVar2 = a.this;
                            if (aVar2.y4.getBoolean(aVar2.X(R.string.Key_ChristmasMode), false)) {
                                try {
                                    k2.m = true;
                                    k2.a(this.f5282b);
                                    com.e39.ak.e39ibus.app.o1.n.d(255);
                                    com.e39.ak.e39ibus.app.o1.n.a(0);
                                    a aVar3 = a.this;
                                    aVar3.f2.a(aVar3.o(), this.f5282b, false);
                                    break;
                                } catch (Exception unused) {
                                }
                                viewGroup.addView(linearLayout);
                            }
                            RelativeLayout relativeLayout = (RelativeLayout) this.f5282b.findViewById(R.id.doorLayout);
                            if (relativeLayout != null) {
                                a aVar4 = a.this;
                                if (aVar4.i4) {
                                    relativeLayout.startAnimation(aVar4.C2());
                                } else {
                                    relativeLayout.startAnimation(aVar4.B2());
                                }
                                relativeLayout.getAnimation().setAnimationListener(new b(relativeLayout, viewGroup, linearLayout));
                            }
                        }
                        break;
                    case 8:
                        if (k2.f5424g) {
                            UsbService.w(com.e39.ak.e39ibus.app.o1.l0(new int[]{63, 5, 36, 12, 0, 1, 0}), false);
                            a aVar5 = a.this;
                            aVar5.T2(aVar5.X(R.string.CautionTailgate));
                        } else if (com.e39.ak.e39ibus.app.o1.S != 0) {
                            a aVar6 = a.this;
                            aVar6.T2(aVar6.X(R.string.MovingVehicle));
                        } else {
                            UsbService.w(com.e39.ak.e39ibus.app.o1.l0(new int[]{63, 6, 0, 12, 0, 8, 1, 0}), false);
                        }
                        break;
                    case 9:
                        new Thread(new c()).start();
                        break;
                }
                a.this.l2 = 0;
            }
            a.this.k2 = System.currentTimeMillis();
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class q0 implements View.OnClickListener {
        q0() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            a aVar = a.this;
            boolean z = !aVar.a2;
            aVar.a2 = z;
            aVar.b2 = false;
            try {
                if (z) {
                    aVar.m3.setText(aVar.R().getString(R.string.Oillevel));
                    a.this.o3.setVisibility(8);
                    a.this.n3.setText(String.valueOf(com.e39.ak.e39ibus.app.o1.e0));
                    a aVar2 = a.this;
                    aVar2.Y1(aVar2.F3, com.e39.ak.e39ibus.app.o1.e0);
                } else {
                    aVar.m3.setText(aVar.R().getString(R.string.Oil_Temp));
                    a.this.o3.setVisibility(0);
                    if (com.e39.ak.e39ibus.app.o1.H.isEmpty()) {
                        a.this.n3.setText(d.a.a.a.a(3269067289745621285L));
                    } else {
                        a.this.n3.setText(com.e39.ak.e39ibus.app.o1.H);
                        a aVar3 = a.this;
                        aVar3.Y1(aVar3.F3, Integer.parseInt(com.e39.ak.e39ibus.app.o1.H));
                    }
                }
                a.this.y4.edit().putBoolean(d.a.a.a.a(3269067272565752101L), a.this.a2).apply();
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class q1 implements CompoundButton.OnCheckedChangeListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ byte f5293a;

        q1(byte b2) {
            this.f5293a = b2;
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            byte b2 = this.f5293a;
            if (b2 == 1) {
                a.this.y4.edit().putBoolean(a.this.X(R.string.Key_AutomaticCons1Reset), z).apply();
            } else if (b2 == 2) {
                a.this.y4.edit().putBoolean(a.this.X(R.string.Key_AutomaticCons2Reset), z).apply();
            } else if (b2 == 3) {
                a.this.y4.edit().putBoolean(a.this.X(R.string.Key_AutomaticAVGReset), z).apply();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class r implements View.OnLongClickListener {
        r() {
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            a.this.o2(true);
            return true;
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class r0 implements View.OnLongClickListener {
        r0() {
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            a aVar = a.this;
            aVar.a2 = true;
            aVar.b2 = true;
            try {
                aVar.m3.setText(d.a.a.a.a(3269067221026144549L));
                a.this.o3.setVisibility(8);
                a.this.n3.setText(d.a.a.a.a(3269067225321111845L));
                a.this.o3.setTypeface(null, 0);
                a.this.n3.setTypeface(null, 0);
                a aVar2 = a.this;
                aVar2.O2(aVar2.n3, R.color.white);
                a aVar3 = a.this;
                aVar3.O2(aVar3.o3, R.color.white);
                a aVar4 = a.this;
                aVar4.Y1(aVar4.F3, 0);
            } catch (Exception e2) {
                e2.printStackTrace();
            }
            return true;
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class r1 implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ AlertDialog f5297b;

        r1(AlertDialog alertDialog) {
            this.f5297b = alertDialog;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            this.f5297b.dismiss();
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class s implements View.OnLongClickListener {
        s() {
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            a.this.q2(true);
            return true;
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class s0 extends BroadcastReceiver {

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$s0$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: Bordcomputer.java */
        class RunnableC0127a implements Runnable {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ int f5301b;

            RunnableC0127a(int i2) {
                this.f5301b = i2;
            }

            @Override // java.lang.Runnable
            public void run() {
                a aVar = a.this;
                TextView textView = aVar.n3;
                if (textView == null || aVar.o3 == null) {
                    return;
                }
                if (aVar.a2) {
                    textView.setText(String.valueOf(com.e39.ak.e39ibus.app.o1.e0));
                    a aVar2 = a.this;
                    aVar2.Y1(aVar2.F3, com.e39.ak.e39ibus.app.o1.e0);
                    return;
                }
                int i2 = this.f5301b;
                if (i2 >= -100) {
                    aVar.Y1(aVar.F3, i2);
                    a aVar3 = a.this;
                    aVar3.b3(aVar3.n3, String.valueOf(this.f5301b));
                    a.this.J2();
                }
            }
        }

        /* JADX INFO: compiled from: Bordcomputer.java */
        class b implements Runnable {
            b() {
            }

            @Override // java.lang.Runnable
            public void run() {
                a aVar = a.this;
                aVar.b3(aVar.j4, d.a.a.a.a(3269067160896602405L));
            }
        }

        s0() {
        }

        /* JADX WARN: Code duplicated, block: B:181:0x06be  */
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            boolean z;
            boolean z2;
            boolean z3;
            int i2;
            int i3;
            try {
                if (a.this.f0() && Objects.equals(intent.getAction(), d.a.a.a.a(3269067156601635109L))) {
                    int iLog = -500;
                    if (intent.hasExtra(d.a.a.a.a(3269066963328106789L))) {
                        a aVar = a.this;
                        if (!aVar.j2.contains(aVar.X(R.string.Oil_Temp))) {
                            a aVar2 = a.this;
                            aVar2.j2.add(aVar2.X(R.string.Oil_Temp));
                        }
                        try {
                            i3 = Integer.parseInt(intent.getStringExtra(d.a.a.a.a(3269066907493531941L)));
                        } catch (Exception e2) {
                            e2.printStackTrace();
                            try {
                                i3 = (int) Double.parseDouble(intent.getStringExtra(d.a.a.a.a(3269067968350454053L)));
                            } catch (Exception e3) {
                                e3.printStackTrace();
                                i3 = -500;
                            }
                        }
                        com.e39.ak.e39ibus.app.o1.c1 = i3;
                        if (i3 != -500) {
                            a aVar3 = a.this;
                            if (aVar3.n3 != null && aVar3.o3 != null && !aVar3.a2) {
                                com.e39.ak.e39ibus.app.o1.j1(i3);
                                if (a.w0.equals(d.a.a.a.a(3269067912515879205L))) {
                                    double d2 = i3;
                                    Double.isNaN(d2);
                                    i3 = ((int) (d2 * 1.8d)) + 32;
                                }
                                a aVar4 = a.this;
                                aVar4.Y1(aVar4.F3, i3);
                                a aVar5 = a.this;
                                aVar5.b3(aVar5.n3, String.valueOf(i3));
                                a.this.J2();
                            }
                        }
                        z = true;
                    } else {
                        z = false;
                    }
                    if (intent.hasExtra(d.a.a.a.a(3269067899630977317L)) && intent.hasExtra(d.a.a.a.a(3269067818026598693L))) {
                        a aVar6 = a.this;
                        if (!aVar6.j2.contains(aVar6.X(R.string.Oil_Temp))) {
                            a aVar7 = a.this;
                            aVar7.j2.add(aVar7.X(R.string.Oil_Temp));
                        }
                        if (!z) {
                            try {
                                int i4 = Integer.parseInt(intent.getStringExtra(d.a.a.a.a(3269067775076925733L)));
                                if (!intent.hasExtra(d.a.a.a.a(3269067710652416293L))) {
                                    iLog = (int) ((com.e39.ak.e39ibus.app.o1.b0 * 67.2529d * Math.log(i4 / 1000.0f)) + 310.0d);
                                }
                            } catch (Exception e4) {
                                e4.printStackTrace();
                            }
                        }
                        float f2 = Integer.parseInt(intent.getStringExtra(d.a.a.a.a(3269067654817841445L)));
                        com.e39.ak.e39ibus.app.o1.h0 = f2 / 1000.0f;
                        if (f2 > com.e39.ak.e39ibus.app.o1.f0 * 1000.0f) {
                            com.e39.ak.e39ibus.app.o1.i0 = true;
                            i2 = 0;
                        } else {
                            float f3 = com.e39.ak.e39ibus.app.o1.g0;
                            i2 = f2 < f3 * 1000.0f ? 100 : 100 - ((int) (((f2 - (f3 * 1000.0f)) * 100.0f) / 400.0f));
                        }
                        com.e39.ak.e39ibus.app.o1.e0 = i2;
                        if (!z) {
                            com.e39.ak.e39ibus.app.o1.j1(iLog);
                            if (a.w0.equals(d.a.a.a.a(3269067577508430117L))) {
                                double d3 = iLog;
                                Double.isNaN(d3);
                                iLog = ((int) (d3 * 1.8d)) + 32;
                            }
                            com.e39.ak.e39ibus.app.o1.H = String.valueOf(iLog);
                        }
                        a.this.o().runOnUiThread(new RunnableC0127a(iLog));
                    }
                    try {
                        int i5 = intent.hasExtra(d.a.a.a.a(3269067564623528229L)) ? (int) Double.parseDouble(intent.getStringExtra(d.a.a.a.a(3269067508788953381L))) : 0;
                        if (intent.hasExtra(d.a.a.a.a(3269067470134247717L)) && a.this.q2) {
                            int i6 = ((int) Double.parseDouble(intent.getStringExtra(d.a.a.a.a(3269066310493077797L)))) - i5;
                            a aVar8 = a.this;
                            aVar8.Y1(aVar8.B3, i6);
                            a aVar9 = a.this;
                            aVar9.P2(aVar9.K2);
                            a aVar10 = a.this;
                            aVar10.b3(aVar10.K2, a.this.I2(String.valueOf(i6)) + d.a.a.a.a(3269066284723274021L));
                            if (i5 != 0) {
                                a.this.B3.setMax(2800 - i5);
                            }
                        }
                        if (intent.hasExtra(d.a.a.a.a(3269066241773601061L)) && a.this.q2) {
                            int i7 = ((int) Double.parseDouble(intent.getStringExtra(d.a.a.a.a(3269066168759157029L)))) - i5;
                            a aVar11 = a.this;
                            aVar11.Y1(aVar11.C3, i7);
                            if (i5 != 0) {
                                a.this.C3.setMax(2800 - i5);
                            }
                        }
                        if (intent.hasExtra(d.a.a.a.a(3269066112924582181L))) {
                            a aVar12 = a.this;
                            if (!aVar12.j2.contains(aVar12.X(R.string.RPM))) {
                                a aVar13 = a.this;
                                aVar13.j2.add(aVar13.X(R.string.RPM));
                            }
                            a aVar14 = a.this;
                            aVar14.b3(aVar14.I2, aVar14.I2(intent.getStringExtra(d.a.a.a.a(3269066078564843813L)).replace(d.a.a.a.a(3269066044205105445L), d.a.a.a.a(3269066018435301669L))));
                            a.this.v2 = (int) Double.parseDouble(intent.getStringExtra(d.a.a.a.a(3269066014140334373L)));
                            com.e39.ak.e39ibus.app.o1.N = String.valueOf(a.this.v2);
                            a aVar15 = a.this;
                            aVar15.Y1(aVar15.D3, (aVar15.v2 * 100) / a.E0);
                        }
                        if (intent.hasExtra(d.a.a.a.a(3269065979780596005L))) {
                            a aVar16 = a.this;
                            if (!aVar16.j2.contains(aVar16.X(R.string.Speed))) {
                                a aVar17 = a.this;
                                aVar17.j2.add(aVar17.X(R.string.Speed));
                            }
                            if (a.r0.equals(d.a.a.a.a(3269065954010792229L))) {
                                try {
                                    a aVar18 = a.this;
                                    TextView textView = aVar18.j3;
                                    double d4 = Float.parseFloat(intent.getStringExtra(d.a.a.a.a(3269065936830923045L)));
                                    Double.isNaN(d4);
                                    aVar18.b3(textView, String.valueOf((int) (d4 * 0.621371d)));
                                } catch (NumberFormatException e5) {
                                    Log.e(d.a.a.a.a(3269065876701380901L), e5.getMessage());
                                }
                            } else {
                                a aVar19 = a.this;
                                aVar19.b3(aVar19.j3, intent.getStringExtra(d.a.a.a.a(3269065850931577125L)));
                            }
                        }
                        if (intent.hasExtra(d.a.a.a.a(3269065790802034981L))) {
                            a aVar20 = a.this;
                            if (!aVar20.j2.contains(aVar20.X(R.string.Voltage))) {
                                a aVar21 = a.this;
                                aVar21.j2.add(aVar21.X(R.string.Voltage));
                            }
                            String stringExtra = intent.getStringExtra(d.a.a.a.a(3269066838774055205L));
                            if (!Objects.equals(com.e39.ak.e39ibus.app.o1.S0, d.a.a.a.a(3269066787234447653L))) {
                                stringExtra = stringExtra.replace(d.a.a.a.a(3269066774349545765L), d.a.a.a.a(3269066782939480357L));
                            }
                            a aVar22 = a.this;
                            aVar22.b3(aVar22.M2, stringExtra);
                        }
                        if (intent.hasExtra(d.a.a.a.a(3269066757169676581L))) {
                            a aVar23 = a.this;
                            if (!aVar23.j2.contains(aVar23.X(R.string.Power))) {
                                a aVar24 = a.this;
                                aVar24.j2.add(aVar24.X(R.string.Power));
                            }
                            a aVar25 = a.this;
                            if (aVar25.t2 || aVar25.u2) {
                                z2 = false;
                            } else {
                                int i8 = q2.p ? (((int) (Double.parseDouble(intent.getStringExtra(d.a.a.a.a(3269066727104905509L))) * 1.36d)) * a.this.v2) / 9550 : (((int) Double.parseDouble(intent.getStringExtra(d.a.a.a.a(3269066679860265253L)))) * a.this.v2) / 9550;
                                a aVar26 = a.this;
                                aVar26.b3(aVar26.t3, String.valueOf(i8));
                                a.this.H3.setMax(100);
                                a aVar27 = a.this;
                                aVar27.Y1(aVar27.H3, (i8 * 100) / q2.r);
                                z2 = true;
                            }
                            if (a.this.u2) {
                                double d5 = Double.parseDouble(intent.getStringExtra(d.a.a.a.a(3269066615435755813L)));
                                a aVar28 = a.this;
                                if (!aVar28.y4.getBoolean(aVar28.X(R.string.Key_TorqueUnit), true)) {
                                    d5 /= 1.355817d;
                                }
                                a aVar29 = a.this;
                                int i9 = (int) d5;
                                aVar29.b3(aVar29.t3, String.valueOf(i9));
                                a.this.H3.setMax(100);
                                a aVar30 = a.this;
                                aVar30.Y1(aVar30.H3, (i9 * 100) / q2.f5722a);
                            }
                        } else {
                            z2 = false;
                        }
                        int i10 = intent.hasExtra(d.a.a.a.a(3269066568191115557L)) ? (int) Double.parseDouble(intent.getStringExtra(d.a.a.a.a(3269066533831377189L))) : 100;
                        if (intent.hasExtra(d.a.a.a.a(3269066499471638821L)) && !z2) {
                            a aVar31 = a.this;
                            if (!aVar31.j2.contains(aVar31.X(R.string.Torque))) {
                                a aVar32 = a.this;
                                aVar32.j2.add(aVar32.X(R.string.Torque));
                            }
                            int i11 = (((100 - i10) * 240) / 100) + 200;
                            double d6 = (Double.parseDouble(intent.getStringExtra(d.a.a.a.a(3269066460816933157L))) / 14.7d) * 0.76d;
                            a aVar33 = a.this;
                            int i12 = aVar33.v2;
                            double d7 = i12;
                            Double.isNaN(d7);
                            double d8 = d6 * d7;
                            double d9 = 6;
                            Double.isNaN(d9);
                            double d10 = d8 * d9 * 30.0d;
                            double d11 = i11;
                            Double.isNaN(d11);
                            double d12 = (d10 / d11) / 1000.0d;
                            if (!aVar33.t2) {
                                if (aVar33.u2) {
                                    double d13 = i12;
                                    Double.isNaN(d13);
                                    double d14 = (d12 * 9550.0d) / d13;
                                    if (!aVar33.y4.getBoolean(aVar33.X(R.string.Key_TorqueUnit), true)) {
                                        d14 /= 1.355817d;
                                    }
                                    a aVar34 = a.this;
                                    int i13 = (int) d14;
                                    aVar34.b3(aVar34.t3, String.valueOf(i13));
                                    a.this.H3.setMax(100);
                                    a aVar35 = a.this;
                                    aVar35.Y1(aVar35.H3, (i13 * 100) / q2.f5722a);
                                } else {
                                    if (q2.p) {
                                        d12 *= 1.36d;
                                    }
                                    int i14 = (int) d12;
                                    aVar33.b3(aVar33.t3, String.valueOf(i14));
                                    a.this.H3.setMax(100);
                                    a aVar36 = a.this;
                                    aVar36.Y1(aVar36.H3, (i14 * 100) / q2.r);
                                }
                            }
                        }
                        if (intent.hasExtra(d.a.a.a.a(3269066439342096677L)) && intent.hasExtra(d.a.a.a.a(3269066383507521829L))) {
                            try {
                                if (a.this.t2) {
                                    String stringExtra2 = intent.getStringExtra(d.a.a.a.a(3269065210981450021L));
                                    String stringExtra3 = intent.getStringExtra(d.a.a.a.a(3269065155146875173L));
                                    int i15 = (int) (Double.parseDouble(stringExtra2) * 100.0d);
                                    int i16 = (int) (Double.parseDouble(stringExtra3) * 100.0d);
                                    if (!Objects.equals(com.e39.ak.e39ibus.app.o1.S0, d.a.a.a.a(3269065116492169509L)) && !Objects.equals(com.e39.ak.e39ibus.app.o1.S0, d.a.a.a.a(3269065112197202213L))) {
                                        stringExtra2 = stringExtra2.replace(d.a.a.a.a(3269065099312300325L), d.a.a.a.a(3269065073542496549L));
                                        stringExtra3 = stringExtra3.replace(d.a.a.a.a(3269065082132431141L), d.a.a.a.a(3269065056362627365L));
                                    }
                                    a aVar37 = a.this;
                                    aVar37.b3(aVar37.t3, stringExtra2 + d.a.a.a.a(3269065064952561957L) + stringExtra3);
                                    a aVar38 = a.this;
                                    aVar38.Y1(aVar38.H3, (i15 + i16) / 2);
                                    a.this.H3.setMax(1000);
                                    z3 = true;
                                } else {
                                    z3 = false;
                                }
                            } catch (Exception e6) {
                                e6.printStackTrace();
                            }
                        } else {
                            z3 = false;
                        }
                        if (intent.hasExtra(d.a.a.a.a(3269065039182758181L)) && intent.hasExtra(d.a.a.a.a(3269064987643150629L)) && a.this.t2 && !z3) {
                            int i17 = (int) ((Double.parseDouble(intent.getStringExtra(d.a.a.a.a(3269064936103543077L))) * 100.0d) / ((Double.parseDouble(intent.getStringExtra(d.a.a.a.a(3269064884563935525L))) * 0.85d) * 14.5d));
                            if (i17 > 1000) {
                                a aVar39 = a.this;
                                aVar39.b3(aVar39.t3, d.a.a.a.a(3269064833024327973L));
                            } else {
                                String strA = d.a.a.a.a(3269064815844458789L);
                                if (!Objects.equals(com.e39.ak.e39ibus.app.o1.S0, d.a.a.a.a(3269064824434393381L)) && !Objects.equals(com.e39.ak.e39ibus.app.o1.S0, d.a.a.a.a(3269064820139426085L))) {
                                    strA = d.a.a.a.a(3269064807254524197L);
                                }
                                String strValueOf = String.valueOf(i17);
                                while (strValueOf.length() < 3) {
                                    strValueOf = d.a.a.a.a(3269064781484720421L) + strValueOf;
                                }
                                StringBuilder sb = new StringBuilder(strValueOf);
                                sb.insert(sb.length() - 2, strA);
                                a aVar40 = a.this;
                                aVar40.b3(aVar40.t3, String.valueOf(sb.toString()));
                            }
                            a aVar41 = a.this;
                            aVar41.Y1(aVar41.H3, i17);
                            a.this.H3.setMax(1000);
                        }
                        if (intent.hasExtra(d.a.a.a.a(3269064790074655013L)) && a.this.r2) {
                            int i18 = (int) Double.parseDouble(intent.getStringExtra(d.a.a.a.a(3269064734240080165L)));
                            if (i18 < 70 && !Objects.equals(MainActivity.x, d.a.a.a.a(3269065760737263909L))) {
                                a aVar42 = a.this;
                                aVar42.O2(aVar42.K2, R.color.blue);
                            } else if (i18 < 70 || i18 >= 130) {
                                if (i18 >= 130 && !Objects.equals(MainActivity.x, d.a.a.a.a(3269065730672492837L))) {
                                    a aVar43 = a.this;
                                    aVar43.O2(aVar43.K2, R.color.red);
                                }
                            } else if (Objects.equals(MainActivity.x, d.a.a.a.a(3269065739262427429L))) {
                                a aVar44 = a.this;
                                aVar44.O2(aVar44.K2, R.color.black);
                            } else {
                                a aVar45 = a.this;
                                aVar45.O2(aVar45.K2, R.color.white);
                            }
                            if (a.w0.equals(d.a.a.a.a(3269065713492623653L))) {
                                double d15 = i18;
                                Double.isNaN(d15);
                                i18 = ((int) (d15 * 1.8d)) + 32;
                            }
                            a aVar46 = a.this;
                            aVar46.P2(aVar46.K2);
                            if (intent.hasExtra(d.a.a.a.a(3269065700607721765L))) {
                                char c2 = com.e39.ak.e39ibus.app.o1.Q0;
                                if (c2 == 'P' || c2 == 'N' || (!intent.getStringExtra(d.a.a.a.a(3269065661953016101L)).contains(d.a.a.a.a(3269065606118441253L)) && com.e39.ak.e39ibus.app.o1.Q0 == 'R')) {
                                    a aVar47 = a.this;
                                    aVar47.b3(aVar47.K2, String.valueOf(i18) + d.a.a.a.a(3269065533103997221L) + a.x0 + d.a.a.a.a(3269065541693931813L) + com.e39.ak.e39ibus.app.o1.Q0);
                                } else {
                                    a aVar48 = a.this;
                                    aVar48.b3(aVar48.K2, String.valueOf(i18) + d.a.a.a.a(3269065614708375845L) + a.x0 + d.a.a.a.a(3269065588938572069L) + intent.getStringExtra(d.a.a.a.a(3269065571758702885L)));
                                }
                            } else {
                                a aVar49 = a.this;
                                aVar49.b3(aVar49.K2, String.valueOf(i18) + d.a.a.a.a(3269065524514062629L) + a.x0);
                            }
                        }
                        if (intent.hasExtra(d.a.a.a.a(3269065498744258853L))) {
                            if (a.G1) {
                                if (a.w0.equals(d.a.a.a.a(3269065434319749413L))) {
                                    float f4 = Float.parseFloat(intent.getStringExtra(d.a.a.a.a(3269065438614716709L)));
                                    a aVar50 = a.this;
                                    TextView textView2 = aVar50.j4;
                                    StringBuilder sb2 = new StringBuilder();
                                    Locale locale = Locale.getDefault();
                                    String strA2 = d.a.a.a.a(3269065374190207269L);
                                    Object[] objArr = new Object[1];
                                    double d16 = f4;
                                    Double.isNaN(d16);
                                    objArr[0] = Double.valueOf((d16 * 1.8d) + 32.0d);
                                    sb2.append(String.format(locale, strA2, objArr));
                                    sb2.append(d.a.a.a.a(3269065352715370789L));
                                    sb2.append(a.x0);
                                    aVar50.b3(textView2, sb2.toString());
                                } else {
                                    a aVar51 = a.this;
                                    aVar51.b3(aVar51.j4, intent.getStringExtra(d.a.a.a.a(3269065326945567013L)) + d.a.a.a.a(3269065262521057573L) + a.x0);
                                }
                            } else if (a.this.o() != null && a.this.f0()) {
                                a.this.o().runOnUiThread(new b());
                            }
                        }
                        if (intent.hasExtra(d.a.a.a.a(3269065271110992165L))) {
                            a aVar52 = a.this;
                            if (!aVar52.j2.contains(aVar52.X(R.string.fuellevel))) {
                                a aVar53 = a.this;
                                aVar53.j2.add(aVar53.X(R.string.fuellevel));
                            }
                            int iRound = Integer.parseInt(intent.getStringExtra(d.a.a.a.a(3269064094289953061L)));
                            if (Objects.equals(a.y0, d.a.a.a.a(3269064051340280101L))) {
                                iRound = com.e39.ak.e39ibus.app.o1.t2 ? Math.round(iRound * 0.264172f) : Math.round(iRound * 0.219969f);
                            }
                            com.e39.ak.e39ibus.app.o1.J = String.valueOf(iRound);
                            a aVar54 = a.this;
                            aVar54.b3(aVar54.P2, String.valueOf(iRound));
                            int i19 = a.H0;
                            if (i19 != 0) {
                                a aVar55 = a.this;
                                aVar55.Y1(aVar55.E3, (iRound * 100) / i19);
                                return;
                            }
                            return;
                        }
                        return;
                    } catch (Exception e7) {
                        e7.printStackTrace();
                        return;
                    }
                    e.printStackTrace();
                }
            } catch (Exception e8) {
                e8.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class s1 implements Runnable {
        s1() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                a.Z2();
            } catch (Exception e2) {
                e2.printStackTrace();
            }
            try {
                Thread.sleep(300L);
            } catch (InterruptedException e3) {
                e3.printStackTrace();
            }
            a.W0.h();
            try {
                Thread.sleep(300L);
            } catch (InterruptedException e4) {
                e4.printStackTrace();
            }
            a.W0.f();
            try {
                a.W2();
            } catch (Exception e5) {
                e5.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class t implements View.OnLongClickListener {
        t() {
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            a.this.l2(true);
            return true;
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class t0 implements View.OnClickListener {
        t0() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (Objects.equals(com.e39.ak.e39ibus.app.o1.d0, d.a.a.a.a(3269064034160410917L))) {
                a.L1 = !a.L1;
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class t1 implements Runnable {
        t1() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                a.Z2();
            } catch (Exception e2) {
                e2.printStackTrace();
            }
            try {
                Thread.sleep(300L);
            } catch (InterruptedException e3) {
                e3.printStackTrace();
            }
            a.W0.i();
            try {
                Thread.sleep(300L);
            } catch (InterruptedException e4) {
                e4.printStackTrace();
            }
            a.W0.f();
            try {
                a.W2();
            } catch (Exception e5) {
                e5.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class u implements View.OnClickListener {
        u() {
        }

        /* JADX WARN: Code duplicated, block: B:20:0x00d0  */
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            double d2;
            double d3;
            try {
                byte b2 = 0;
                if (a.this.y4.getBoolean(d.a.a.a.a(3269063093562573093L), false)) {
                    a aVar = a.this;
                    aVar.b3(aVar.V2, a.u0);
                    a aVar2 = a.this;
                    aVar2.b3(aVar2.U2, aVar2.X(R.string.Consumption1));
                    a.this.y4.edit().putBoolean(d.a.a.a.a(3269061693403234597L), false).apply();
                    a aVar3 = a.this;
                    aVar3.b3(aVar3.W2, aVar3.y4.getString(d.a.a.a.a(3269061633273692453L), d.a.a.a.a(3269061547374346533L)));
                    return;
                }
                a aVar4 = a.this;
                aVar4.b3(aVar4.V2, d.a.a.a.a(3269063067792769317L));
                a.this.y4.edit().putBoolean(d.a.a.a.a(3269063029138063653L), true).apply();
                float f2 = Float.parseFloat(a.this.y4.getString(d.a.a.a.a(3269061903856632101L), d.a.a.a.a(3269061817957286181L)).replace(d.a.a.a.a(3269061800777416997L), d.a.a.a.a(3269061775007613221L)));
                a aVar5 = a.this;
                String string = aVar5.y4.getString(aVar5.X(R.string.Key_FuelFactor), d.a.a.a.a(3269061783597547813L));
                int iHashCode = string.hashCode();
                if (iHashCode != 49) {
                    if (iHashCode != 48564) {
                        if (iHashCode == 1505537 && string.equals(d.a.a.a.a(3269061749237809445L))) {
                            b2 = 2;
                        } else {
                            b2 = -1;
                        }
                    } else if (string.equals(d.a.a.a.a(3269061766417678629L))) {
                        b2 = 1;
                    } else {
                        b2 = -1;
                    }
                } else if (!string.equals(d.a.a.a.a(3269061757827744037L))) {
                    b2 = -1;
                }
                if (b2 != 0) {
                    if (b2 != 1) {
                        if (b2 == 2) {
                            double d4 = f2;
                            Double.isNaN(d4);
                            f2 = (float) (d4 * 17.9d);
                        }
                        d2 = f2;
                        Double.isNaN(d2);
                    } else {
                        double d5 = f2;
                        Double.isNaN(d5);
                        d3 = d5 * 26.5d;
                    }
                    float f3 = (float) d3;
                    a aVar6 = a.this;
                    aVar6.b3(aVar6.U2, d.a.a.a.a(3269061727762972965L));
                    a aVar7 = a.this;
                    aVar7.b3(aVar7.W2, String.valueOf((int) f3));
                }
                d2 = f2;
                Double.isNaN(d2);
                d3 = d2 * 23.3d;
                float f4 = (float) d3;
                a aVar8 = a.this;
                aVar8.b3(aVar8.U2, d.a.a.a.a(3269061727762972965L));
                a aVar9 = a.this;
                aVar9.b3(aVar9.W2, String.valueOf((int) f4));
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class u0 implements View.OnClickListener {
        u0() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            try {
                int i2 = Integer.parseInt(a.this.P2.getText().toString());
                if (a.H0 > i2) {
                    a.this.y4.edit().putInt(d.a.a.a.a(3269063986915770661L), a.H0 - i2).apply();
                    a aVar = a.this;
                    aVar.b3(aVar.P2, String.valueOf(a.H0));
                    a aVar2 = a.this;
                    aVar2.Y1(aVar2.E3, 100);
                    a.this.T2(a.this.X(R.string.FuelLevel_Max) + d.a.a.a.a(3269063918196293925L) + a.this.X(R.string.set));
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class u1 implements Runnable {
        u1() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                a.Z2();
            } catch (Exception e2) {
                e2.printStackTrace();
            }
            try {
                Thread.sleep(300L);
            } catch (InterruptedException e3) {
                e3.printStackTrace();
            }
            a.W0.g();
            try {
                Thread.sleep(300L);
            } catch (InterruptedException e4) {
                e4.printStackTrace();
            }
            a.W0.f();
            try {
                a.W2();
            } catch (Exception e5) {
                e5.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class v implements View.OnClickListener {
        v() {
        }

        /* JADX WARN: Code duplicated, block: B:20:0x00d0  */
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            double d2;
            double d3;
            try {
                byte b2 = 0;
                if (a.this.y4.getBoolean(d.a.a.a.a(3269061530194477349L), false)) {
                    a aVar = a.this;
                    aVar.b3(aVar.Z2, a.u0);
                    a aVar2 = a.this;
                    aVar2.b3(aVar2.X2, aVar2.X(R.string.Consumption2));
                    a.this.y4.edit().putBoolean(d.a.a.a.a(3269062329058394405L), false).apply();
                    a aVar3 = a.this;
                    aVar3.b3(aVar3.Y2, aVar3.y4.getString(d.a.a.a.a(3269062268928852261L), d.a.a.a.a(3269062183029506341L)));
                    return;
                }
                a aVar4 = a.this;
                aVar4.b3(aVar4.Z2, d.a.a.a.a(3269061504424673573L));
                a.this.y4.edit().putBoolean(d.a.a.a.a(3269061465769967909L), true).apply();
                float f2 = Float.parseFloat(a.this.y4.getString(d.a.a.a.a(3269061440000164133L), d.a.a.a.a(3269062453612445989L)).replace(d.a.a.a.a(3269062436432576805L), d.a.a.a.a(3269062410662773029L)));
                a aVar5 = a.this;
                String string = aVar5.y4.getString(aVar5.X(R.string.Key_FuelFactor), d.a.a.a.a(3269062419252707621L));
                int iHashCode = string.hashCode();
                if (iHashCode != 49) {
                    if (iHashCode != 48564) {
                        if (iHashCode == 1505537 && string.equals(d.a.a.a.a(3269062384892969253L))) {
                            b2 = 2;
                        } else {
                            b2 = -1;
                        }
                    } else if (string.equals(d.a.a.a.a(3269062402072838437L))) {
                        b2 = 1;
                    } else {
                        b2 = -1;
                    }
                } else if (!string.equals(d.a.a.a.a(3269062393482903845L))) {
                    b2 = -1;
                }
                if (b2 != 0) {
                    if (b2 != 1) {
                        if (b2 == 2) {
                            double d4 = f2;
                            Double.isNaN(d4);
                            f2 = (float) (d4 * 17.9d);
                        }
                        d2 = f2;
                        Double.isNaN(d2);
                    } else {
                        double d5 = f2;
                        Double.isNaN(d5);
                        d3 = d5 * 26.5d;
                    }
                    float f3 = (float) d3;
                    a aVar6 = a.this;
                    aVar6.b3(aVar6.X2, d.a.a.a.a(3269062363418132773L));
                    a aVar7 = a.this;
                    aVar7.b3(aVar7.Y2, String.valueOf((int) f3));
                }
                d2 = f2;
                Double.isNaN(d2);
                d3 = d2 * 23.3d;
                float f4 = (float) d3;
                a aVar8 = a.this;
                aVar8.b3(aVar8.X2, d.a.a.a.a(3269062363418132773L));
                a aVar9 = a.this;
                aVar9.b3(aVar9.Y2, String.valueOf((int) f4));
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class v0 implements View.OnLongClickListener {
        v0() {
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            try {
                int i2 = Integer.parseInt(a.this.P2.getText().toString()) - a.this.y4.getInt(d.a.a.a.a(3269063926786228517L), 0);
                a.this.y4.edit().putInt(d.a.a.a.a(3269063858066751781L), 0).apply();
                a aVar = a.this;
                aVar.b3(aVar.P2, String.valueOf(i2));
                int i3 = a.H0;
                if (i3 > 0) {
                    a aVar2 = a.this;
                    aVar2.Y1(aVar2.E3, i2 / i3);
                }
                a.this.T2(a.this.X(R.string.FuelLevel_Max) + d.a.a.a.a(3269063789347275045L) + a.this.X(R.string.reset));
                return true;
            } catch (Exception e2) {
                e2.printStackTrace();
                return true;
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class v1 implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String[] f5313b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ String[] f5314c;

        v1(String[] strArr, String[] strArr2) {
            this.f5313b = strArr;
            this.f5314c = strArr2;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
            a.this.E4 = new ArrayList<>();
            if (i2 == 0) {
                a.this.y4.edit().putString(a.this.z2 + d.a.a.a.a(3269080535424762149L) + String.valueOf(com.e39.ak.e39ibus.app.o1.T0), a.this.w2).apply();
                a aVar = a.this;
                aVar.F2(aVar.y4.getString(a.this.z2 + d.a.a.a.a(3269080544014696741L) + String.valueOf(com.e39.ak.e39ibus.app.o1.T0), a.this.w2).split(d.a.a.a.a(3269080518244892965L)));
                return;
            }
            a.this.E4.addAll(Arrays.asList(this.f5313b));
            a.this.E4.add(this.f5314c[i2 - 1]);
            StringBuilder sb = new StringBuilder();
            String[] strArr = new String[a.this.E4.size()];
            for (int i3 = 0; i3 < a.this.E4.size(); i3++) {
                strArr[i3] = a.this.E4.get(i3);
                sb.append(a.this.E4.get(i3));
                sb.append(d.a.a.a.a(3269080526834827557L));
            }
            a.this.y4.edit().putString(a.this.z2 + d.a.a.a.a(3269080501065023781L) + String.valueOf(com.e39.ak.e39ibus.app.o1.T0), sb.toString()).apply();
            a.this.F2(strArr);
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class w extends CountDownTimer {

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$w$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: Bordcomputer.java */
        class RunnableC0128a implements Runnable {
            RunnableC0128a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                a aVar = a.this;
                TextView textView = aVar.H2;
                if (textView == null || aVar.I2 == null) {
                    return;
                }
                try {
                    if (aVar.r4) {
                        textView.setTextColor(aVar.R().getColor(R.color.white));
                        a aVar2 = a.this;
                        aVar2.I2.setTextColor(aVar2.R().getColor(R.color.white));
                        a.this.r4 = false;
                    } else {
                        textView.setTextColor(aVar.R().getColor(R.color.red));
                        a aVar3 = a.this;
                        aVar3.I2.setTextColor(aVar3.R().getColor(R.color.red));
                        a.this.r4 = true;
                    }
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
        }

        /* JADX INFO: compiled from: Bordcomputer.java */
        class b implements Runnable {
            b() {
            }

            @Override // java.lang.Runnable
            public void run() {
                try {
                    a aVar = a.this;
                    aVar.r4 = false;
                    TextView textView = aVar.H2;
                    if (textView == null || aVar.I2 == null) {
                        return;
                    }
                    textView.setTextColor(aVar.R().getColor(R.color.white));
                    a aVar2 = a.this;
                    aVar2.I2.setTextColor(aVar2.R().getColor(R.color.white));
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
        }

        w(long j, long j2) {
            super(j, j2);
        }

        @Override // android.os.CountDownTimer
        public void onFinish() {
            try {
                if (!a.this.f0() || a.this.o() == null) {
                    return;
                }
                a.this.o().runOnUiThread(new b());
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }

        @Override // android.os.CountDownTimer
        public void onTick(long j) {
            try {
                if (!a.this.f0() || a.this.o() == null) {
                    return;
                }
                a.this.o().runOnUiThread(new RunnableC0128a());
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class w0 implements Runnable {
        w0() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (a.I1 && com.e39.ak.e39ibus.app.o1.l1) {
                try {
                    a.this.q4.onFinish();
                } catch (Exception unused) {
                }
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class w1 implements MediaPlayer.OnPreparedListener {
        w1() {
        }

        @Override // android.media.MediaPlayer.OnPreparedListener
        public void onPrepared(MediaPlayer mediaPlayer) {
            try {
                mediaPlayer.start();
                a.this.J4 = System.currentTimeMillis();
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class x implements View.OnClickListener {
        x() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (a.this.o().isFinishing()) {
                return;
            }
            a.this.k2((byte) 1);
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class x0 implements Runnable {
        x0() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                a aVar = a.this;
                if (aVar.C4) {
                    return;
                }
                aVar.U1();
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class x1 extends TimerTask {
        x1() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            try {
                if (Integer.parseInt(com.e39.ak.e39ibus.app.o1.N) > 0) {
                    a.this.o2(false);
                }
            } catch (NumberFormatException unused) {
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class y implements View.OnClickListener {
        y() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (a.this.o().isFinishing()) {
                return;
            }
            a.this.k2((byte) 2);
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class y0 implements Runnable {

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.a$y0$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: Bordcomputer.java */
        class RunnableC0129a implements Runnable {
            RunnableC0129a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                if (com.e39.ak.e39ibus.app.o1.h0() && !a.J0 && UsbService.u && com.e39.ak.e39ibus.app.o1.a1 && x2.e0.getCurrentItem() == 0) {
                    if (!a.J0) {
                        a.W2();
                    }
                    if (a.L0) {
                        return;
                    }
                    a.V2();
                }
            }
        }

        y0() {
        }

        @Override // java.lang.Runnable
        public void run() {
            a.N1 = true;
            Log.d(d.a.a.a.a(3269063763577471269L), d.a.a.a.a(3269063724922765605L));
            try {
                if (a.this.f0()) {
                    int i2 = a.this.y4.getInt(a.this.X(R.string.Key_AutoResetCons) + 1, 0);
                    if (i2 > 0) {
                        a.H1 = true;
                        a.this.E2(1, ((long) i2) * 60 * 1000);
                    } else {
                        a.H1 = false;
                    }
                    int i3 = a.this.y4.getInt(a.this.X(R.string.Key_AutoResetCons) + 2, 0);
                    if (i3 > 0) {
                        a.H1 = true;
                        a.this.E2(2, ((long) i3) * 60 * 1000);
                    } else {
                        a.H1 = false;
                    }
                    new Thread(new RunnableC0129a()).start();
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class y1 extends TimerTask {
        y1() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            UsbService.w(com.e39.ak.e39ibus.app.o1.F0, true);
            a.K0 = true;
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class z implements View.OnClickListener {
        z() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (a.this.o().isFinishing()) {
                return;
            }
            a.this.k2((byte) 3);
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class z0 implements Runnable {
        z0() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (com.e39.ak.e39ibus.app.o1.h0() && !a.J0 && UsbService.u && com.e39.ak.e39ibus.app.o1.a1 && x2.e0.getCurrentItem() == 0) {
                if (!a.J0) {
                    a.W2();
                }
                if (a.L0) {
                    return;
                }
                a.V2();
            }
        }
    }

    /* JADX INFO: compiled from: Bordcomputer.java */
    class z1 extends TimerTask {
        z1() {
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            try {
                if (Integer.parseInt(com.e39.ak.e39ibus.app.o1.N) > 0) {
                    a.this.q2(false);
                }
            } catch (NumberFormatException unused) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Animation B2() {
        TranslateAnimation translateAnimation = new TranslateAnimation(2, 0.0f, 2, -1.0f, 2, 0.0f, 2, 0.0f);
        translateAnimation.setDuration(3000L);
        translateAnimation.setInterpolator(new AccelerateInterpolator(1.0f));
        return translateAnimation;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Animation C2() {
        TranslateAnimation translateAnimation = new TranslateAnimation(2, 0.0f, 2, 0.0f, 2, 0.0f, 2, -1.0f);
        translateAnimation.setDuration(3000L);
        translateAnimation.setInterpolator(new AccelerateInterpolator(1.0f));
        return translateAnimation;
    }

    private void U2() {
        if (this.S4 == null) {
            this.S4 = new Timer();
            a2 a2Var = new a2();
            this.T4 = a2Var;
            this.S4.scheduleAtFixedRate(a2Var, 0L, 2000L);
        }
    }

    public static void V2() {
        if (N1) {
            n1 = new Timer();
            L0 = true;
            o oVar = new o();
            o1 = oVar;
            try {
                n1.scheduleAtFixedRate(oVar, 1300L, 6000L);
            } catch (IllegalStateException | NullPointerException e3) {
                e3.printStackTrace();
            }
        }
    }

    public static void W2() {
        com.e39.ak.e39ibus.app.b2 b2Var;
        TimerTask timerTask;
        TimerTask timerTask2;
        TimerTask timerTask3;
        TimerTask timerTask4;
        TimerTask timerTask5;
        if (!N1 || J0) {
            Log.i(d.a.a.a.a(3269079921244438821L), d.a.a.a.a(3269079848229994789L));
            return;
        }
        J0 = true;
        Log.i(d.a.a.a.a(3269080058683392293L), d.a.a.a.a(3269079985668948261L));
        int i2 = com.e39.ak.e39ibus.app.o1.T0;
        if ((i2 == 0 || i2 == 2 || i2 == 4 || i2 == 5) && !F1) {
            Z0 = new Timer();
            b1 = new Timer();
            d1 = new Timer();
            f1 = new Timer();
            h1 = new Timer();
            if (D0 && (b2Var = W0) != null) {
                b2Var.s();
            }
        }
        B1 = new Timer();
        j1 = new Timer();
        l1 = new Timer();
        p1 = new Timer();
        r1 = new Timer();
        t1 = new Timer();
        v1 = new Timer();
        x1 = new Timer();
        z1 = new Timer();
        C1 = new y1();
        w1 = new b2();
        A1 = new c2();
        int i3 = com.e39.ak.e39ibus.app.o1.T0;
        if ((i3 == 0 || i3 == 2 || i3 == 4 || i3 == 5) && !F1) {
            a1 = new b();
            c1 = new c();
            e1 = new d();
            g1 = new e();
            i1 = new f();
        }
        k1 = new g();
        m1 = new h();
        q1 = new i();
        y1 = new j();
        s1 = new k();
        u1 = new m();
        try {
            B1.schedule(C1, 0L);
            z1.scheduleAtFixedRate(A1, 500L, 10000L);
            int i4 = com.e39.ak.e39ibus.app.o1.T0;
            if ((i4 == 0 || i4 == 2 || i4 == 4 || i4 == 5) && !D0 && !F1) {
                Timer timer = Z0;
                if (timer != null && (timerTask5 = a1) != null) {
                    timer.scheduleAtFixedRate(timerTask5, 2700L, 6000L);
                }
                Timer timer2 = b1;
                if (timer2 != null && (timerTask4 = c1) != null) {
                    timer2.scheduleAtFixedRate(timerTask4, 800L, 5000L);
                }
                Timer timer3 = d1;
                if (timer3 != null && (timerTask3 = e1) != null) {
                    timer3.scheduleAtFixedRate(timerTask3, 1000L, 5000L);
                }
                Timer timer4 = f1;
                if (timer4 != null && (timerTask2 = g1) != null) {
                    timer4.scheduleAtFixedRate(timerTask2, 1600L, 10000L);
                }
                Timer timer5 = h1;
                if (timer5 != null && (timerTask = i1) != null) {
                    timer5.scheduleAtFixedRate(timerTask, 2200L, 5000L);
                }
            }
            if (com.e39.ak.e39ibus.app.o1.q0.equals(d.a.a.a.a(3269079938424308005L)) && G1) {
                D1 = new Timer();
                n nVar = new n();
                E1 = nVar;
                D1.scheduleAtFixedRate(nVar, 1200L, 9000L);
            }
            if (com.e39.ak.e39ibus.app.o1.g1.contains(MainActivity.v.getString(R.string.Mileage_Req_title))) {
                j1.scheduleAtFixedRate(k1, 1300L, 10000L);
            }
            if (com.e39.ak.e39ibus.app.o1.g1.contains(MainActivity.v.getString(R.string.IKE_StatusRequest))) {
                p1.scheduleAtFixedRate(q1, 1400L, 15000L);
            }
            if (com.e39.ak.e39ibus.app.o1.g1.contains(MainActivity.v.getString(R.string.IgnitionRequest))) {
                v1.scheduleAtFixedRate(w1, 700L, 60000L);
            }
            if (com.e39.ak.e39ibus.app.o1.g1.contains(MainActivity.v.getString(R.string.CoolantRequest))) {
                l1.scheduleAtFixedRate(m1, 800L, 4000L);
            }
            if (com.e39.ak.e39ibus.app.o1.n.f5551a) {
                x1.schedule(y1, 1000L);
            }
            int i5 = com.e39.ak.e39ibus.app.o1.T0;
            if ((i5 == 0 || i5 == 2 || i5 == 4 || i5 == 5) && !D0) {
                r1.schedule(s1, 2000L);
                t1.schedule(u1, 2200L);
            }
        } catch (IllegalStateException e3) {
            e3.printStackTrace();
        }
        UsbService.w(com.e39.ak.e39ibus.app.o1.p0, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Y2() {
        Timer timer = this.S4;
        if (timer != null) {
            timer.cancel();
            this.S4.purge();
            this.S4 = null;
        }
    }

    public static void Z2() {
        if (H1) {
            return;
        }
        J0 = false;
        try {
            Log.i(d.a.a.a.a(3269079663546401061L), d.a.a.a.a(3269079590531957029L));
            int i2 = com.e39.ak.e39ibus.app.o1.T0;
            if ((i2 == 0 || i2 == 2 || i2 == 4 || i2 == 5) && !F1) {
                try {
                    Z0.cancel();
                    Z0.purge();
                    b1.cancel();
                    b1.purge();
                    d1.cancel();
                    d1.purge();
                    f1.cancel();
                    f1.purge();
                    h1.cancel();
                    h1.purge();
                } catch (Exception e3) {
                    e3.printStackTrace();
                }
                try {
                    if (D0) {
                        W0.t();
                    }
                } catch (Exception e4) {
                    e4.printStackTrace();
                }
            }
            l1.cancel();
            l1.purge();
            j1.cancel();
            j1.purge();
            r1.cancel();
            r1.purge();
            t1.cancel();
            t1.purge();
            v1.cancel();
            v1.purge();
            x1.cancel();
            x1.purge();
            z1.cancel();
            z1.purge();
            p1.cancel();
            p1.purge();
            Timer timer = D1;
            if (timer != null) {
                timer.cancel();
                D1.purge();
            }
        } catch (IllegalStateException | NullPointerException e5) {
            e5.printStackTrace();
        }
    }

    public static void a3() {
        L0 = false;
        Timer timer = n1;
        if (timer != null) {
            try {
                timer.cancel();
                n1.purge();
            } catch (IllegalStateException e3) {
                e3.printStackTrace();
            }
        }
    }

    public static float s2(float f3) {
        return f3 * (MainActivity.v.getDisplayMetrics().densityDpi / 160.0f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void w2(String str, int i2) {
        try {
            if (R0) {
                Intent intent = new Intent(v(), o().getClass());
                if (i2 == 20) {
                    intent.putExtra(d.a.a.a.a(3269089035165040933L), true);
                }
                PendingIntent activity = PendingIntent.getActivity(v(), 0, intent, 134217728);
                androidx.core.app.i.c cVar = new androidx.core.app.i.c(v(), d.a.a.a.a(3269088996510335269L));
                cVar.e(true).i(-1).o(System.currentTimeMillis()).m(R.drawable.ibus_icon_nobg).n(d.a.a.a.a(3269088975035498789L)).h(X(R.string.Attention)).g(str).e(true).i(-1).f(activity).l(1);
                if (i2 == 20) {
                    cVar.k(BitmapFactory.decodeResource(this.z4.getResources(), android.R.drawable.ic_menu_preferences));
                } else {
                    cVar.k(BitmapFactory.decodeResource(this.z4.getResources(), android.R.drawable.stat_sys_warning));
                }
                NotificationManager notificationManager = (NotificationManager) o().getSystemService(d.a.a.a.a(3269088914905956645L));
                if (i2 == 2) {
                    this.v4 = true;
                } else if (i2 == 3) {
                    this.w4 = true;
                }
                if (notificationManager != null) {
                    notificationManager.notify(i2, cVar.a());
                }
                MediaPlayer.create(o(), R.raw.bmw_gong).setOnPreparedListener(new o1());
            }
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Animation x2() {
        TranslateAnimation translateAnimation = new TranslateAnimation(2, 0.0f, 2, 0.0f, 2, 1.0f, 2, 0.0f);
        translateAnimation.setDuration(5000L);
        translateAnimation.setInterpolator(new AccelerateInterpolator(1.0f));
        return translateAnimation;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Animation y2() {
        TranslateAnimation translateAnimation = new TranslateAnimation(2, 1.0f, 2, 0.0f, 2, 0.0f, 2, 0.0f);
        translateAnimation.setDuration(5000L);
        translateAnimation.setInterpolator(new AccelerateInterpolator(1.0f));
        return translateAnimation;
    }

    public static boolean z2(Context context) {
        return PreferenceManager.getDefaultSharedPreferences(context).getBoolean(d.a.a.a.a(3269078344991441189L), false);
    }

    public void A2() {
        this.O2.getLayoutParams();
        this.P2.getLayoutParams();
        this.Q2.getLayoutParams();
        this.O2.setLayoutParams(this.m3.getLayoutParams());
        this.P2.setLayoutParams(this.n3.getLayoutParams());
        this.Q2.setLayoutParams(this.o3.getLayoutParams());
        this.m3.setVisibility(8);
        this.n3.setVisibility(8);
        this.o3.setVisibility(8);
        this.D2 = true;
    }

    @Override // androidx.fragment.app.Fragment
    public void D0() {
        this.R4 = null;
        super.D0();
        this.g4 = false;
    }

    public void D2() {
        TextView textView;
        if (this.y4.getBoolean(X(R.string.Key_SaveLatestOBCData), false)) {
            com.e39.ak.e39ibus.app.o1.J = this.y4.getString(d.a.a.a.a(3269084001463370021L), d.a.a.a.a(3269083945628795173L));
            com.e39.ak.e39ibus.app.o1.K = this.y4.getString(d.a.a.a.a(3269083941333827877L), d.a.a.a.a(3269082777397690661L));
            com.e39.ak.e39ibus.app.o1.F = this.y4.getString(d.a.a.a.a(3269082751627886885L), d.a.a.a.a(3269082695793312037L));
            com.e39.ak.e39ibus.app.o1.C = this.y4.getString(d.a.a.a.a(3269082708678213925L), d.a.a.a.a(3269082622778868005L));
            com.e39.ak.e39ibus.app.o1.D = this.y4.getString(d.a.a.a.a(3269082618483900709L), d.a.a.a.a(3269082532584554789L));
            com.e39.ak.e39ibus.app.o1.E = this.y4.getString(d.a.a.a.a(3269082511109718309L), d.a.a.a.a(3269082442390241573L));
        }
        if (!com.e39.ak.e39ibus.app.o1.J.equals(d.a.a.a.a(3269082438095274277L))) {
            b3(this.P2, String.valueOf(com.e39.ak.e39ibus.app.o1.J));
        }
        int i2 = com.e39.ak.e39ibus.app.o1.T0;
        if (i2 == 0 || i2 == 2 || i2 == 4 || i2 == 5) {
            if (!com.e39.ak.e39ibus.app.o1.F.equals(d.a.a.a.a(3269082450980176165L))) {
                b3(this.S2, com.e39.ak.e39ibus.app.o1.F);
            }
            if (!com.e39.ak.e39ibus.app.o1.C.equals(d.a.a.a.a(3269082446685208869L)) && !this.y4.getBoolean(d.a.a.a.a(3269082425210372389L), false)) {
                b3(this.W2, String.valueOf(com.e39.ak.e39ibus.app.o1.C));
            }
            if (!com.e39.ak.e39ibus.app.o1.D.equals(d.a.a.a.a(3269082399440568613L)) && !this.y4.getBoolean(d.a.a.a.a(3269082395145601317L), false)) {
                b3(this.Y2, String.valueOf(com.e39.ak.e39ibus.app.o1.D));
            }
            if (!com.e39.ak.e39ibus.app.o1.B.equals(d.a.a.a.a(3269082335016059173L))) {
                b3(this.e3, String.valueOf(com.e39.ak.e39ibus.app.o1.B));
            }
            if (!com.e39.ak.e39ibus.app.o1.E.equals(d.a.a.a.a(3269082347900961061L))) {
                b3(this.b3, String.valueOf(com.e39.ak.e39ibus.app.o1.E));
            }
        }
        if (!com.e39.ak.e39ibus.app.o1.G.equals(d.a.a.a.a(3269082343605993765L))) {
            b3(this.h3, String.valueOf(com.e39.ak.e39ibus.app.o1.G));
        }
        if (!com.e39.ak.e39ibus.app.o1.I.equals(d.a.a.a.a(3269082322131157285L))) {
            b3(this.M2, String.valueOf(com.e39.ak.e39ibus.app.o1.I));
        }
        if (!com.e39.ak.e39ibus.app.o1.H.equals(d.a.a.a.a(3269082317836189989L))) {
            b3(this.n3, String.valueOf(com.e39.ak.e39ibus.app.o1.H));
        }
        if (!com.e39.ak.e39ibus.app.o1.K.equals(d.a.a.a.a(3269082330721091877L)) && !V0) {
            if (U0) {
                b3(this.q3, I2(String.valueOf(com.e39.ak.e39ibus.app.o1.h1)));
            } else {
                b3(this.q3, I2(String.valueOf(com.e39.ak.e39ibus.app.o1.K)));
            }
        }
        if (!Objects.equals(MainActivity.w, d.a.a.a.a(3269082304951288101L)) || (textView = (TextView) o().findViewById(R.id.location)) == null) {
            return;
        }
        textView.setText(d.a.a.a.a(3269082266296582437L));
    }

    public void E2(int i2, long j2) {
        if (i2 == 1) {
            p2(j2);
        } else {
            r2(j2);
        }
        Log.i(d.a.a.a.a(3269091277137969445L), d.a.a.a.a(3269091204123525413L) + i2 + d.a.a.a.a(3269091182648688933L) + j2);
    }

    synchronized void F2(String[] strArr) {
        if (strArr.length > 0) {
            for (int i2 = 0; i2 < this.B2.getChildCount(); i2++) {
                ((TableRow) this.B2.getChildAt(i2)).removeAllViews();
            }
            int i3 = 4;
            int i4 = (o().getResources().getConfiguration().orientation == 1 || com.e39.ak.e39ibus.app.o1.T0 == 4 || (Build.VERSION.SDK_INT >= 24 && o().isInMultiWindowMode())) ? 2 : 4;
            int i5 = 0;
            int i6 = 0;
            for (int i7 = 0; i7 < this.B2.getChildCount(); i7++) {
                TableRow tableRow = (TableRow) this.B2.getChildAt(i7);
                int i8 = i5;
                while (i5 < strArr.length) {
                    if (i6 != i7) {
                        i8 = i5 + 1;
                    }
                    Display defaultDisplay = o().getWindowManager().getDefaultDisplay();
                    Point point = new Point();
                    defaultDisplay.getSize(point);
                    int i9 = point.y;
                    if (!strArr[i5].equals(d.a.a.a.a(3269092874865803557L))) {
                        int i10 = 0;
                        while (i10 < this.x2.size()) {
                            if (R().getResourceEntryName(this.x2.get(i10).getId()).equals(strArr[i5])) {
                                if (tableRow.getChildCount() >= i4) {
                                    break;
                                }
                                try {
                                    tableRow.addView(this.x2.get(i10));
                                    tableRow.addView(this.y2.get(i10));
                                    if (tableRow.getChildCount() < i4) {
                                        tableRow.getChildAt(0).setPadding(0, 0, 0, 0);
                                    } else if (i4 == i3) {
                                        float f3 = this.y4.getFloat(d.a.a.a.a(3269092853390967077L), 3.0f);
                                        int dimension = (int) R().getDimension(R.dimen.font_bc_22);
                                        if (this.i4) {
                                            dimension = (int) ((dimension * 2) + (i9 / (f3 + 1.0f)));
                                        }
                                        tableRow.getChildAt(2).setPadding(dimension, 0, 0, 0);
                                        m2((RelativeLayout) tableRow.getChildAt(1), (RelativeLayout) tableRow.getChildAt(3));
                                    } else {
                                        m2((RelativeLayout) tableRow.getChildAt(1), (RelativeLayout) tableRow.getChildAt(1));
                                    }
                                } catch (Exception unused) {
                                    Log.e(strArr[i5], d.a.a.a.a(3269092788966457637L) + i7 + d.a.a.a.a(3269092746016784677L) + i5);
                                }
                                throw th;
                            }
                            i10++;
                            i3 = 4;
                        }
                        if (tableRow.getChildCount() == i4) {
                            break;
                        }
                    }
                    i5++;
                    i3 = 4;
                }
                if (i7 == 0) {
                    i8 += 2;
                }
                i5 = i8;
                if (strArr.length % 2 != 0) {
                    i3 = 4;
                    if (i4 == 4 && i7 == strArr.length / 2) {
                        Space space = new Space(v());
                        Space space2 = new Space(v());
                        tableRow.addView(space);
                        tableRow.addView(space2);
                        break;
                    }
                } else {
                    i3 = 4;
                }
                i6 = i7;
            }
        }
    }

    void G2(TextView textView, int i2) {
        if (textView != null) {
            textView.setTextSize(2, i2);
        }
    }

    public void H2() {
        int i2 = com.e39.ak.e39ibus.app.o1.T0;
        if ((i2 == 0 || i2 == 1 || i2 == 5) && a0() != null) {
            View viewFindViewById = a0().findViewById(R.id.OBC_layout);
            String[] strArrSplit = m0.split(d.a.a.a.a(3269078692883792165L));
            int iIntValue = strArrSplit.length > 0 ? Integer.valueOf(strArrSplit[0]).intValue() : 0;
            int iIntValue2 = strArrSplit.length > 1 ? Integer.valueOf(strArrSplit[1]).intValue() : 0;
            int iIntValue3 = strArrSplit.length > 2 ? Integer.valueOf(strArrSplit[2]).intValue() : 0;
            if (this.i4) {
                iIntValue2 -= 5;
            }
            viewFindViewById.setPadding((int) s2(iIntValue2), (int) s2(iIntValue), (int) s2(iIntValue3), 0);
        }
    }

    public String I2(String str) {
        String strA = d.a.a.a.a(3269089164014059813L);
        if (Objects.equals(com.e39.ak.e39ibus.app.o1.S0, d.a.a.a.a(3269089138244256037L)) || Objects.equals(com.e39.ak.e39ibus.app.o1.S0, d.a.a.a.a(3269089151129157925L))) {
            strA = d.a.a.a.a(3269089121064386853L);
        }
        if (str.length() <= 3) {
            return str;
        }
        String strSubstring = str.substring(0, str.length() - 3);
        String strSubstring2 = str.substring(str.length() - 3, str.length());
        if (strSubstring.length() > 3) {
            strSubstring = strSubstring.substring(0, strSubstring.length() - 3) + strA + strSubstring.substring(strSubstring.length() - 3, strSubstring.length());
        }
        return strSubstring + strA + strSubstring2;
    }

    public void J2() {
        try {
            if (com.e39.ak.e39ibus.app.o1.U && f0() && o() != null) {
                String str = com.e39.ak.e39ibus.app.o1.V;
                byte b3 = -1;
                int iHashCode = str.hashCode();
                if (iHashCode != 103501) {
                    if (iHashCode != 3059428) {
                        if (iHashCode == 3641989 && str.equals(d.a.a.a.a(3269081312813842725L))) {
                            b3 = 1;
                        }
                    } else if (str.equals(d.a.a.a.a(3269081334288679205L))) {
                        b3 = 0;
                    }
                } else if (str.equals(d.a.a.a.a(3269081274159137061L))) {
                    b3 = 2;
                }
                if (b3 == 0) {
                    if (Objects.equals(MainActivity.x, d.a.a.a.a(3269081256979267877L))) {
                        return;
                    }
                    o().runOnUiThread(new f1());
                } else if (b3 == 1) {
                    o().runOnUiThread(new g1());
                } else {
                    if (b3 != 2) {
                        return;
                    }
                    if (!Objects.equals(MainActivity.x, d.a.a.a.a(3269081235504431397L))) {
                        o().runOnUiThread(new h1());
                    }
                    X2();
                }
            }
        } catch (Exception unused) {
        }
    }

    void K2(RelativeLayout relativeLayout, int i2) {
        if (relativeLayout != null) {
            relativeLayout.setBackgroundColor(R().getColor(i2));
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void L0() {
        super.L0();
        Y2();
        Log.i(d.a.a.a.a(3269084224801669413L), d.a.a.a.a(3269084186146963749L));
        com.e39.ak.e39ibus.app.o1.t = false;
        if (com.e39.ak.e39ibus.app.o1.d0()) {
            if (J0 && !z2(o()) && !j0) {
                if (Build.VERSION.SDK_INT < 24) {
                    Z2();
                    if (L0 && !Objects.equals(M0, d.a.a.a.a(3269084070182846757L)) && !Objects.equals(M0, d.a.a.a.a(3269084035823108389L))) {
                        a3();
                    }
                } else if (!o().isInMultiWindowMode()) {
                    Z2();
                    if (L0 && !Objects.equals(M0, d.a.a.a.a(3269084138902323493L)) && !Objects.equals(M0, d.a.a.a.a(3269084104542585125L))) {
                        a3();
                    }
                }
            }
            j0 = false;
        }
        try {
            if (Build.VERSION.SDK_INT < 24 || !o().isInMultiWindowMode()) {
                b.o.a.a.b(o()).e(this.M4);
                b.o.a.a.b(o()).e(this.K4);
                b.o.a.a.b(o()).e(this.L4);
            }
        } catch (Exception unused) {
        }
        com.e39.ak.e39ibus.app.o1.m1 = this.y4.getBoolean(X(R.string.Key_Popup_music_broadcasts), false);
    }

    void L2(int i2) {
        for (int i3 = 0; i3 < this.B2.getChildCount(); i3++) {
            if (this.B2.getChildAt(i3) instanceof TableRow) {
                TableRow tableRow = (TableRow) this.B2.getChildAt(i3);
                for (int i4 = 0; i4 < tableRow.getChildCount(); i4++) {
                    if (tableRow.getChildAt(i4) instanceof RelativeLayout) {
                        K2((RelativeLayout) tableRow.getChildAt(i4), i2);
                    }
                }
            }
        }
    }

    void M2() {
        if (l0) {
            this.b4.setOnClickListener(this);
            this.c4.setOnClickListener(this);
            this.d4.setOnClickListener(this);
            this.b4.setVisibility(0);
            this.c4.setVisibility(0);
            this.d4.setVisibility(0);
        } else {
            this.b4.setVisibility(8);
            this.c4.setVisibility(8);
            this.d4.setVisibility(8);
            this.W2.setOnLongClickListener(new r());
            this.Y2.setOnLongClickListener(new s());
            this.b3.setOnLongClickListener(new t());
            this.V2.setOnClickListener(new u());
            this.Z2.setOnClickListener(new v());
        }
        this.U2.setOnClickListener(new x());
        this.X2.setOnClickListener(new y());
        this.a3.setOnClickListener(new z());
    }

    void N2(TextView textView) {
        o().runOnUiThread(new m1(textView));
    }

    void O2(TextView textView, int i2) {
        if (f0()) {
            o().runOnUiThread(new c1(textView, i2));
        }
    }

    void P2(TextView textView) {
        o().runOnUiThread(new n1(textView));
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0337 A[Catch: Exception -> 0x03cb, TryCatch #3 {Exception -> 0x03cb, blocks: (B:42:0x0151, B:44:0x016f, B:45:0x0176, B:47:0x0188, B:49:0x018c, B:51:0x01bd, B:53:0x0206, B:55:0x020c, B:57:0x021d, B:59:0x0223, B:62:0x0228, B:66:0x0268, B:68:0x0287, B:93:0x030e, B:63:0x0233, B:64:0x023e, B:65:0x0249, B:94:0x0311, B:100:0x0337, B:102:0x033d, B:103:0x0340, B:110:0x034e, B:112:0x0375, B:115:0x03af, B:109:0x034b, B:99:0x0334, B:70:0x028b, B:72:0x0291, B:73:0x0293, B:75:0x029b, B:76:0x02a2, B:78:0x02a8, B:80:0x02b0, B:84:0x02b9, B:86:0x02cc, B:88:0x02e0, B:90:0x02f6, B:96:0x0324), top: B:153:0x0151, inners: #2, #6 }] */
    /* JADX WARN: Code duplicated, block: B:102:0x033d A[Catch: Exception -> 0x03cb, TryCatch #3 {Exception -> 0x03cb, blocks: (B:42:0x0151, B:44:0x016f, B:45:0x0176, B:47:0x0188, B:49:0x018c, B:51:0x01bd, B:53:0x0206, B:55:0x020c, B:57:0x021d, B:59:0x0223, B:62:0x0228, B:66:0x0268, B:68:0x0287, B:93:0x030e, B:63:0x0233, B:64:0x023e, B:65:0x0249, B:94:0x0311, B:100:0x0337, B:102:0x033d, B:103:0x0340, B:110:0x034e, B:112:0x0375, B:115:0x03af, B:109:0x034b, B:99:0x0334, B:70:0x028b, B:72:0x0291, B:73:0x0293, B:75:0x029b, B:76:0x02a2, B:78:0x02a8, B:80:0x02b0, B:84:0x02b9, B:86:0x02cc, B:88:0x02e0, B:90:0x02f6, B:96:0x0324), top: B:153:0x0151, inners: #2, #6 }] */
    /* JADX WARN: Code duplicated, block: B:105:0x0344 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:109:0x034b A[Catch: Exception -> 0x03cb, TryCatch #3 {Exception -> 0x03cb, blocks: (B:42:0x0151, B:44:0x016f, B:45:0x0176, B:47:0x0188, B:49:0x018c, B:51:0x01bd, B:53:0x0206, B:55:0x020c, B:57:0x021d, B:59:0x0223, B:62:0x0228, B:66:0x0268, B:68:0x0287, B:93:0x030e, B:63:0x0233, B:64:0x023e, B:65:0x0249, B:94:0x0311, B:100:0x0337, B:102:0x033d, B:103:0x0340, B:110:0x034e, B:112:0x0375, B:115:0x03af, B:109:0x034b, B:99:0x0334, B:70:0x028b, B:72:0x0291, B:73:0x0293, B:75:0x029b, B:76:0x02a2, B:78:0x02a8, B:80:0x02b0, B:84:0x02b9, B:86:0x02cc, B:88:0x02e0, B:90:0x02f6, B:96:0x0324), top: B:153:0x0151, inners: #2, #6 }] */
    /* JADX WARN: Code duplicated, block: B:112:0x0375 A[Catch: Exception -> 0x03cb, TryCatch #3 {Exception -> 0x03cb, blocks: (B:42:0x0151, B:44:0x016f, B:45:0x0176, B:47:0x0188, B:49:0x018c, B:51:0x01bd, B:53:0x0206, B:55:0x020c, B:57:0x021d, B:59:0x0223, B:62:0x0228, B:66:0x0268, B:68:0x0287, B:93:0x030e, B:63:0x0233, B:64:0x023e, B:65:0x0249, B:94:0x0311, B:100:0x0337, B:102:0x033d, B:103:0x0340, B:110:0x034e, B:112:0x0375, B:115:0x03af, B:109:0x034b, B:99:0x0334, B:70:0x028b, B:72:0x0291, B:73:0x0293, B:75:0x029b, B:76:0x02a2, B:78:0x02a8, B:80:0x02b0, B:84:0x02b9, B:86:0x02cc, B:88:0x02e0, B:90:0x02f6, B:96:0x0324), top: B:153:0x0151, inners: #2, #6 }] */
    /* JADX WARN: Code duplicated, block: B:114:0x03ad A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:158:0x0324 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:94:0x0311 A[Catch: Exception -> 0x03cb, TRY_LEAVE, TryCatch #3 {Exception -> 0x03cb, blocks: (B:42:0x0151, B:44:0x016f, B:45:0x0176, B:47:0x0188, B:49:0x018c, B:51:0x01bd, B:53:0x0206, B:55:0x020c, B:57:0x021d, B:59:0x0223, B:62:0x0228, B:66:0x0268, B:68:0x0287, B:93:0x030e, B:63:0x0233, B:64:0x023e, B:65:0x0249, B:94:0x0311, B:100:0x0337, B:102:0x033d, B:103:0x0340, B:110:0x034e, B:112:0x0375, B:115:0x03af, B:109:0x034b, B:99:0x0334, B:70:0x028b, B:72:0x0291, B:73:0x0293, B:75:0x029b, B:76:0x02a2, B:78:0x02a8, B:80:0x02b0, B:84:0x02b9, B:86:0x02cc, B:88:0x02e0, B:90:0x02f6, B:96:0x0324), top: B:153:0x0151, inners: #2, #6 }] */
    @Override // androidx.fragment.app.Fragment
    public void Q0() {
        int i2;
        int iS2;
        TextClock textClock;
        TextView textView;
        ImageView imageView;
        super.Q0();
        Log.i(d.a.a.a.a(3269084937766240549L), d.a.a.a.a(3269084864751796517L));
        com.e39.ak.e39ibus.app.o1.t = true;
        F1 = this.y4.getBoolean(X(R.string.Key_LowBCCalc), false);
        boolean z2 = this.y4.getBoolean(X(R.string.Key_IndoorTemperature), true);
        G1 = z2;
        if (!z2) {
            b3(this.j4, d.a.a.a.a(3269084830392058149L));
        } else if (this.j4 != null && !this.y4.getString(X(R.string.Key_IndoorTemperaturePosition), d.a.a.a.a(3269084826097090853L)).isEmpty()) {
            try {
                int i3 = Integer.parseInt(this.y4.getString(X(R.string.Key_IndoorTemperaturePosition), d.a.a.a.a(3269084834687025445L)));
                if (this.i4) {
                    if (i3 > 0) {
                        this.j4.setPadding(0, (int) s2(i3), 0, 0);
                    } else {
                        this.j4.setPadding(0, 0, 0, (int) s2(i3 * (-1)));
                    }
                } else if (i3 > 0) {
                    this.j4.setPadding((int) s2(i3), 0, 0, 0);
                } else {
                    this.j4.setPadding(0, 0, (int) s2(i3 * (-1)), 0);
                }
            } catch (Exception e3) {
                e3.printStackTrace();
            }
        }
        if (com.e39.ak.e39ibus.app.o1.b1 < 60) {
            I1 = false;
            try {
                if (this.K2 != null && !this.y4.getBoolean(d.a.a.a.a(3269084808917221669L), false) && !this.y4.getBoolean(d.a.a.a.a(3269084770262516005L), false)) {
                    this.K2.setText(X(R.string.Engine_cold));
                    this.K2.setTextColor(R().getColor(R.color.blue));
                }
            } catch (Exception e4) {
                e4.printStackTrace();
            }
        }
        new Thread(new w0()).start();
        Button button = this.a4;
        if (button != null) {
            button.setEnabled(false);
            this.a4.setVisibility(4);
            if (this.y4.getBoolean(X(R.string.Key_DSPButtonBC), true) && com.e39.ak.e39ibus.app.o1.n0() && com.e39.ak.e39ibus.app.o1.g0()) {
                this.a4.setEnabled(true);
                this.a4.setVisibility(0);
            }
        }
        try {
            N0 = MainActivity.y.getBoolean(X(R.string.key_doorsopen), true);
            a2();
            T1();
            H2();
            if (a0() != null) {
                k2.a(a0());
            }
            this.f2.a(o(), a0(), false);
            if (this.Y3 == null || this.Z3 == null) {
                this.m2 = false;
                if (Objects.equals(MainActivity.w, d.a.a.a.a(3269084650003431717L))) {
                    if (com.e39.ak.e39ibus.app.o1.j0()) {
                        D2();
                    }
                    i2 = com.e39.ak.e39ibus.app.o1.T0;
                    if (i2 != 0) {
                        M2();
                    } else {
                        M2();
                    }
                    R2();
                    iS2 = (int) s2(Integer.parseInt(this.y4.getString(X(R.string.Key_SpaceBottom), d.a.a.a.a(3269084589873889573L))));
                    textClock = this.x3;
                    if (textClock != null) {
                        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) textClock.getLayoutParams();
                        layoutParams.bottomMargin = iS2;
                        this.x3.setLayoutParams(layoutParams);
                        RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) this.F2.getLayoutParams();
                        layoutParams2.bottomMargin = iS2;
                        this.F2.setLayoutParams(layoutParams2);
                        textView = (TextView) a0().findViewById(R.id.cpu_info);
                        imageView = (ImageView) a0().findViewById(R.id.cpu_icon);
                        if (textView != null) {
                            RelativeLayout.LayoutParams layoutParams3 = (RelativeLayout.LayoutParams) textView.getLayoutParams();
                            layoutParams3.bottomMargin = iS2;
                            textView.setLayoutParams(layoutParams3);
                            RelativeLayout.LayoutParams layoutParams4 = (RelativeLayout.LayoutParams) imageView.getLayoutParams();
                            layoutParams4.bottomMargin = iS2;
                            layoutParams4.addRule(13);
                            imageView.setLayoutParams(layoutParams4);
                        }
                    }
                } else {
                    try {
                        this.R4.p(d.a.a.a.a(3269084611348726053L));
                    } catch (Exception e5) {
                        e5.printStackTrace();
                    }
                    if (com.e39.ak.e39ibus.app.o1.j0()) {
                        D2();
                    }
                    i2 = com.e39.ak.e39ibus.app.o1.T0;
                    if (i2 != 0 || i2 == 2 || i2 == 4 || i2 == 5) {
                        M2();
                    }
                    R2();
                    iS2 = (int) s2(Integer.parseInt(this.y4.getString(X(R.string.Key_SpaceBottom), d.a.a.a.a(3269084589873889573L))));
                    textClock = this.x3;
                    if (textClock != null) {
                        RelativeLayout.LayoutParams layoutParams5 = (RelativeLayout.LayoutParams) textClock.getLayoutParams();
                        layoutParams5.bottomMargin = iS2;
                        this.x3.setLayoutParams(layoutParams5);
                        RelativeLayout.LayoutParams layoutParams6 = (RelativeLayout.LayoutParams) this.F2.getLayoutParams();
                        layoutParams6.bottomMargin = iS2;
                        this.F2.setLayoutParams(layoutParams6);
                        textView = (TextView) a0().findViewById(R.id.cpu_info);
                        imageView = (ImageView) a0().findViewById(R.id.cpu_icon);
                        if (textView != null && imageView != null) {
                            RelativeLayout.LayoutParams layoutParams7 = (RelativeLayout.LayoutParams) textView.getLayoutParams();
                            layoutParams7.bottomMargin = iS2;
                            textView.setLayoutParams(layoutParams7);
                            RelativeLayout.LayoutParams layoutParams8 = (RelativeLayout.LayoutParams) imageView.getLayoutParams();
                            layoutParams8.bottomMargin = iS2;
                            layoutParams8.addRule(13);
                            imageView.setLayoutParams(layoutParams8);
                        }
                    }
                }
            } else {
                DisplayMetrics displayMetrics = R().getDisplayMetrics();
                double d3 = (Integer.parseInt(this.y4.getString(X(R.string.Key_FontSize2), d.a.a.a.a(3269084671478268197L))) * displayMetrics.heightPixels) / displayMetrics.densityDpi;
                Double.isNaN(d3);
                int i4 = (int) (d3 / 2.5d);
                RelativeLayout.LayoutParams layoutParams9 = (RelativeLayout.LayoutParams) this.Z3.getLayoutParams();
                float f3 = i4 + 6;
                layoutParams9.height = (int) s2(f3);
                layoutParams9.topMargin = (a0().findViewById(R.id.OBC_layout).getPaddingTop() / 2) - i4;
                this.Z3.setLayoutParams(layoutParams9);
                RelativeLayout.LayoutParams layoutParams10 = (RelativeLayout.LayoutParams) this.Y3.getLayoutParams();
                layoutParams10.height = (int) s2(f3);
                this.Y3.setLayoutParams(layoutParams10);
                this.Y3.setMinimumHeight(i4);
                if (!O0 || a0() == null) {
                    com.e39.ak.e39ibus.app.o1.m1 = PreferenceManager.getDefaultSharedPreferences(o()).getBoolean(X(R.string.Key_Popup_music_broadcasts), false);
                    this.Y3.setVisibility(8);
                    this.Z3.setVisibility(8);
                } else {
                    ImageView imageView2 = (ImageView) a0().findViewById(R.id.Open_Doors);
                    if (Q0) {
                        this.Y3.setVisibility(4);
                        this.Z3.setVisibility(0);
                    } else if (imageView2.getVisibility() != 0 || this.i4) {
                        this.Y3.setVisibility(0);
                        this.Z3.setVisibility(4);
                    } else {
                        this.Y3.setVisibility(8);
                        this.Z3.setVisibility(8);
                    }
                }
                b3(this.v3, com.e39.ak.e39ibus.app.d2.f4964a);
                b3(this.w3, com.e39.ak.e39ibus.app.d2.f4964a);
                if (MainActivity.x.equals(d.a.a.a.a(3269084658593366309L)) || this.k4) {
                    try {
                        RelativeLayout relativeLayout = this.Z3;
                        if (!Q0) {
                            relativeLayout = this.Y3;
                        }
                        if (relativeLayout.getChildAt(0) instanceof LinearLayout) {
                            LinearLayout linearLayout = (LinearLayout) relativeLayout.getChildAt(0);
                            for (int i5 = 0; i5 < linearLayout.getChildCount(); i5++) {
                                if (linearLayout.getChildAt(i5) instanceof FrameLayout) {
                                    if (this.k4) {
                                        if (i5 == 0) {
                                            ((FrameLayout) linearLayout.getChildAt(i5)).setBackgroundColor(androidx.core.content.a.c(v(), R.color.transparent));
                                        }
                                        if (i5 == 1) {
                                            ((FrameLayout) linearLayout.getChildAt(i5)).setBackgroundColor(androidx.core.content.a.c(v(), R.color.transparent));
                                        }
                                    } else {
                                        if (i5 == 0) {
                                            ((FrameLayout) linearLayout.getChildAt(i5)).setBackground(R().getDrawable(R.drawable.gradient_left_light));
                                        }
                                        if (i5 == 1) {
                                            ((FrameLayout) linearLayout.getChildAt(i5)).setBackground(R().getDrawable(R.drawable.gradient_right_light));
                                        }
                                    }
                                }
                            }
                            this.m2 = false;
                            if (Objects.equals(MainActivity.w, d.a.a.a.a(3269084650003431717L))) {
                                this.R4.p(d.a.a.a.a(3269084611348726053L));
                                if (com.e39.ak.e39ibus.app.o1.j0()) {
                                    D2();
                                }
                                i2 = com.e39.ak.e39ibus.app.o1.T0;
                                if (i2 != 0) {
                                    M2();
                                } else {
                                    M2();
                                }
                                R2();
                                iS2 = (int) s2(Integer.parseInt(this.y4.getString(X(R.string.Key_SpaceBottom), d.a.a.a.a(3269084589873889573L))));
                                textClock = this.x3;
                                if (textClock != null) {
                                    RelativeLayout.LayoutParams layoutParams11 = (RelativeLayout.LayoutParams) textClock.getLayoutParams();
                                    layoutParams11.bottomMargin = iS2;
                                    this.x3.setLayoutParams(layoutParams11);
                                    RelativeLayout.LayoutParams layoutParams12 = (RelativeLayout.LayoutParams) this.F2.getLayoutParams();
                                    layoutParams12.bottomMargin = iS2;
                                    this.F2.setLayoutParams(layoutParams12);
                                    textView = (TextView) a0().findViewById(R.id.cpu_info);
                                    imageView = (ImageView) a0().findViewById(R.id.cpu_icon);
                                    if (textView != null) {
                                        RelativeLayout.LayoutParams layoutParams13 = (RelativeLayout.LayoutParams) textView.getLayoutParams();
                                        layoutParams13.bottomMargin = iS2;
                                        textView.setLayoutParams(layoutParams13);
                                        RelativeLayout.LayoutParams layoutParams14 = (RelativeLayout.LayoutParams) imageView.getLayoutParams();
                                        layoutParams14.bottomMargin = iS2;
                                        layoutParams14.addRule(13);
                                        imageView.setLayoutParams(layoutParams14);
                                    }
                                }
                            } else {
                                if (com.e39.ak.e39ibus.app.o1.j0()) {
                                    D2();
                                }
                                i2 = com.e39.ak.e39ibus.app.o1.T0;
                                if (i2 != 0) {
                                    M2();
                                } else {
                                    M2();
                                }
                                R2();
                                iS2 = (int) s2(Integer.parseInt(this.y4.getString(X(R.string.Key_SpaceBottom), d.a.a.a.a(3269084589873889573L))));
                                textClock = this.x3;
                                if (textClock != null) {
                                    RelativeLayout.LayoutParams layoutParams15 = (RelativeLayout.LayoutParams) textClock.getLayoutParams();
                                    layoutParams15.bottomMargin = iS2;
                                    this.x3.setLayoutParams(layoutParams15);
                                    RelativeLayout.LayoutParams layoutParams16 = (RelativeLayout.LayoutParams) this.F2.getLayoutParams();
                                    layoutParams16.bottomMargin = iS2;
                                    this.F2.setLayoutParams(layoutParams16);
                                    textView = (TextView) a0().findViewById(R.id.cpu_info);
                                    imageView = (ImageView) a0().findViewById(R.id.cpu_icon);
                                    if (textView != null) {
                                        RelativeLayout.LayoutParams layoutParams17 = (RelativeLayout.LayoutParams) textView.getLayoutParams();
                                        layoutParams17.bottomMargin = iS2;
                                        textView.setLayoutParams(layoutParams17);
                                        RelativeLayout.LayoutParams layoutParams18 = (RelativeLayout.LayoutParams) imageView.getLayoutParams();
                                        layoutParams18.bottomMargin = iS2;
                                        layoutParams18.addRule(13);
                                        imageView.setLayoutParams(layoutParams18);
                                    }
                                }
                            }
                        } else {
                            this.m2 = false;
                            if (Objects.equals(MainActivity.w, d.a.a.a.a(3269084650003431717L))) {
                                this.R4.p(d.a.a.a.a(3269084611348726053L));
                                if (com.e39.ak.e39ibus.app.o1.j0()) {
                                    D2();
                                }
                                i2 = com.e39.ak.e39ibus.app.o1.T0;
                                if (i2 != 0) {
                                    M2();
                                } else {
                                    M2();
                                }
                                R2();
                                iS2 = (int) s2(Integer.parseInt(this.y4.getString(X(R.string.Key_SpaceBottom), d.a.a.a.a(3269084589873889573L))));
                                textClock = this.x3;
                                if (textClock != null) {
                                    RelativeLayout.LayoutParams layoutParams19 = (RelativeLayout.LayoutParams) textClock.getLayoutParams();
                                    layoutParams19.bottomMargin = iS2;
                                    this.x3.setLayoutParams(layoutParams19);
                                    RelativeLayout.LayoutParams layoutParams110 = (RelativeLayout.LayoutParams) this.F2.getLayoutParams();
                                    layoutParams110.bottomMargin = iS2;
                                    this.F2.setLayoutParams(layoutParams110);
                                    textView = (TextView) a0().findViewById(R.id.cpu_info);
                                    imageView = (ImageView) a0().findViewById(R.id.cpu_icon);
                                    if (textView != null) {
                                        RelativeLayout.LayoutParams layoutParams111 = (RelativeLayout.LayoutParams) textView.getLayoutParams();
                                        layoutParams111.bottomMargin = iS2;
                                        textView.setLayoutParams(layoutParams111);
                                        RelativeLayout.LayoutParams layoutParams112 = (RelativeLayout.LayoutParams) imageView.getLayoutParams();
                                        layoutParams112.bottomMargin = iS2;
                                        layoutParams112.addRule(13);
                                        imageView.setLayoutParams(layoutParams112);
                                    }
                                }
                            } else {
                                if (com.e39.ak.e39ibus.app.o1.j0()) {
                                    D2();
                                }
                                i2 = com.e39.ak.e39ibus.app.o1.T0;
                                if (i2 != 0) {
                                    M2();
                                } else {
                                    M2();
                                }
                                R2();
                                iS2 = (int) s2(Integer.parseInt(this.y4.getString(X(R.string.Key_SpaceBottom), d.a.a.a.a(3269084589873889573L))));
                                textClock = this.x3;
                                if (textClock != null) {
                                    RelativeLayout.LayoutParams layoutParams113 = (RelativeLayout.LayoutParams) textClock.getLayoutParams();
                                    layoutParams113.bottomMargin = iS2;
                                    this.x3.setLayoutParams(layoutParams113);
                                    RelativeLayout.LayoutParams layoutParams114 = (RelativeLayout.LayoutParams) this.F2.getLayoutParams();
                                    layoutParams114.bottomMargin = iS2;
                                    this.F2.setLayoutParams(layoutParams114);
                                    textView = (TextView) a0().findViewById(R.id.cpu_info);
                                    imageView = (ImageView) a0().findViewById(R.id.cpu_icon);
                                    if (textView != null) {
                                        RelativeLayout.LayoutParams layoutParams115 = (RelativeLayout.LayoutParams) textView.getLayoutParams();
                                        layoutParams115.bottomMargin = iS2;
                                        textView.setLayoutParams(layoutParams115);
                                        RelativeLayout.LayoutParams layoutParams116 = (RelativeLayout.LayoutParams) imageView.getLayoutParams();
                                        layoutParams116.bottomMargin = iS2;
                                        layoutParams116.addRule(13);
                                        imageView.setLayoutParams(layoutParams116);
                                    }
                                }
                            }
                        }
                    } catch (Exception e6) {
                        e6.printStackTrace();
                    }
                } else {
                    this.m2 = false;
                    if (Objects.equals(MainActivity.w, d.a.a.a.a(3269084650003431717L))) {
                        this.R4.p(d.a.a.a.a(3269084611348726053L));
                        if (com.e39.ak.e39ibus.app.o1.j0()) {
                            D2();
                        }
                        i2 = com.e39.ak.e39ibus.app.o1.T0;
                        if (i2 != 0) {
                            M2();
                        } else {
                            M2();
                        }
                        R2();
                        iS2 = (int) s2(Integer.parseInt(this.y4.getString(X(R.string.Key_SpaceBottom), d.a.a.a.a(3269084589873889573L))));
                        textClock = this.x3;
                        if (textClock != null) {
                            RelativeLayout.LayoutParams layoutParams117 = (RelativeLayout.LayoutParams) textClock.getLayoutParams();
                            layoutParams117.bottomMargin = iS2;
                            this.x3.setLayoutParams(layoutParams117);
                            RelativeLayout.LayoutParams layoutParams118 = (RelativeLayout.LayoutParams) this.F2.getLayoutParams();
                            layoutParams118.bottomMargin = iS2;
                            this.F2.setLayoutParams(layoutParams118);
                            textView = (TextView) a0().findViewById(R.id.cpu_info);
                            imageView = (ImageView) a0().findViewById(R.id.cpu_icon);
                            if (textView != null) {
                                RelativeLayout.LayoutParams layoutParams119 = (RelativeLayout.LayoutParams) textView.getLayoutParams();
                                layoutParams119.bottomMargin = iS2;
                                textView.setLayoutParams(layoutParams119);
                                RelativeLayout.LayoutParams layoutParams1110 = (RelativeLayout.LayoutParams) imageView.getLayoutParams();
                                layoutParams1110.bottomMargin = iS2;
                                layoutParams1110.addRule(13);
                                imageView.setLayoutParams(layoutParams1110);
                            }
                        }
                    } else {
                        if (com.e39.ak.e39ibus.app.o1.j0()) {
                            D2();
                        }
                        i2 = com.e39.ak.e39ibus.app.o1.T0;
                        if (i2 != 0) {
                            M2();
                        } else {
                            M2();
                        }
                        R2();
                        iS2 = (int) s2(Integer.parseInt(this.y4.getString(X(R.string.Key_SpaceBottom), d.a.a.a.a(3269084589873889573L))));
                        textClock = this.x3;
                        if (textClock != null) {
                            RelativeLayout.LayoutParams layoutParams1111 = (RelativeLayout.LayoutParams) textClock.getLayoutParams();
                            layoutParams1111.bottomMargin = iS2;
                            this.x3.setLayoutParams(layoutParams1111);
                            RelativeLayout.LayoutParams layoutParams1112 = (RelativeLayout.LayoutParams) this.F2.getLayoutParams();
                            layoutParams1112.bottomMargin = iS2;
                            this.F2.setLayoutParams(layoutParams1112);
                            textView = (TextView) a0().findViewById(R.id.cpu_info);
                            imageView = (ImageView) a0().findViewById(R.id.cpu_icon);
                            if (textView != null) {
                                RelativeLayout.LayoutParams layoutParams1113 = (RelativeLayout.LayoutParams) textView.getLayoutParams();
                                layoutParams1113.bottomMargin = iS2;
                                textView.setLayoutParams(layoutParams1113);
                                RelativeLayout.LayoutParams layoutParams1114 = (RelativeLayout.LayoutParams) imageView.getLayoutParams();
                                layoutParams1114.bottomMargin = iS2;
                                layoutParams1114.addRule(13);
                                imageView.setLayoutParams(layoutParams1114);
                            }
                        }
                    }
                }
            }
        } catch (Exception e7) {
            e7.printStackTrace();
        }
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction(d.a.a.a.a(3269084598463824165L));
        intentFilter.addAction(d.a.a.a.a(3269085517586825509L));
        intentFilter.addAction(d.a.a.a.a(3269085367262970149L));
        intentFilter.addAction(d.a.a.a.a(3269085212644147493L));
        try {
            b.o.a.a.b(o()).c(this.M4, intentFilter);
            IntentFilter intentFilter2 = new IntentFilter();
            intentFilter2.addAction(d.a.a.a.a(3269085019370619173L));
            intentFilter2.addAction(d.a.a.a.a(3269083760945201445L));
            b.o.a.a.b(o()).c(this.K4, intentFilter2);
            b.o.a.a.b(o()).c(this.L4, new IntentFilter(d.a.a.a.a(3269083614916313381L)));
        } catch (Exception e8) {
            e8.printStackTrace();
        }
        new Thread(new x0()).start();
        if (this.y4.getBoolean(d.a.a.a.a(3269083421642785061L), false) || com.e39.ak.e39ibus.app.o1.i0()) {
            o().sendBroadcast(new Intent(d.a.a.a.a(3269083378693112101L)));
        }
        ProgressBar progressBar = this.I3;
        if (progressBar != null) {
            progressBar.setVisibility(4);
        }
        ProgressBar progressBar2 = this.J3;
        if (progressBar2 != null) {
            progressBar2.setVisibility(4);
        }
        if (this.y4.getBoolean(X(R.string.Key_CPUInfo), false)) {
            U2();
        }
        try {
            if (this.c2.f6205a) {
                new Thread(new z0()).start();
                return;
            }
            new Handler().postDelayed(new y0(), 2000L);
            this.d2 = System.currentTimeMillis();
            this.c2.a();
        } catch (Exception e9) {
            e9.printStackTrace();
        }
    }

    void Q2() {
        this.x2 = new ArrayList<>();
        this.y2 = new ArrayList<>();
        this.w2 = d.a.a.a.a(3269077095155958053L);
        for (int i2 = 0; i2 < this.B2.getChildCount(); i2++) {
            TableRow tableRow = (TableRow) this.B2.getChildAt(i2);
            for (int i3 = 0; i3 < tableRow.getChildCount(); i3++) {
                if (tableRow.getChildAt(i3) instanceof TextView) {
                    TextView textView = (TextView) tableRow.getChildAt(i3);
                    this.w2 += R().getResourceEntryName(textView.getId()) + d.a.a.a.a(3269077108040859941L);
                    this.x2.add(textView);
                    textView.setOnDragListener(new d2());
                    textView.setOnLongClickListener(new f2());
                }
                if (tableRow.getChildAt(i3) instanceof RelativeLayout) {
                    this.y2.add((RelativeLayout) tableRow.getChildAt(i3));
                }
            }
        }
        String[] strArrSplit = this.y4.getString(this.z2 + d.a.a.a.a(3269077082271056165L) + String.valueOf(com.e39.ak.e39ibus.app.o1.T0), this.w2).split(d.a.a.a.a(3269077090860990757L));
        try {
            if (strArrSplit.length < 1 || strArrSplit[0].equals(d.a.a.a.a(3269077065091186981L))) {
                this.y4.edit().putString(this.z2 + d.a.a.a.a(3269077060796219685L) + String.valueOf(com.e39.ak.e39ibus.app.o1.T0), this.w2).apply();
                strArrSplit = this.y4.getString(this.z2 + d.a.a.a.a(3269077069386154277L) + String.valueOf(com.e39.ak.e39ibus.app.o1.T0), this.w2).split(d.a.a.a.a(3269077043616350501L));
            }
        } catch (Exception e3) {
            this.y4.edit().putString(this.z2 + d.a.a.a.a(3269077052206285093L) + String.valueOf(com.e39.ak.e39ibus.app.o1.T0), this.w2).apply();
            e3.printStackTrace();
            strArrSplit = this.y4.getString(this.z2 + d.a.a.a.a(3269077026436481317L) + String.valueOf(com.e39.ak.e39ibus.app.o1.T0), this.w2).split(d.a.a.a.a(3269077035026415909L));
        }
        Log.i(d.a.a.a.a(3269077009256612133L), Arrays.toString(strArrSplit));
        F2(strArrSplit);
    }

    void R2() {
        ImageView imageView;
        if (this.z3 == null || (imageView = this.A3) == null) {
            return;
        }
        if (P0) {
            imageView.setVisibility(0);
            this.z3.setVisibility(0);
        } else {
            imageView.setVisibility(4);
            this.z3.setVisibility(4);
        }
    }

    void S2(View view) {
        int i2;
        int i3 = com.e39.ak.e39ibus.app.o1.T0;
        if (i3 == 2 || i3 == 3) {
            if (com.e39.ak.e39ibus.app.o1.k1) {
                i2 = 8;
            } else {
                i2 = 8;
                this.O2.setVisibility(8);
                this.P2.setVisibility(8);
                this.Q2.setVisibility(8);
            }
            if (!com.e39.ak.e39ibus.app.o1.j1) {
                this.L2.setVisibility(i2);
                this.N2.setVisibility(i2);
                this.M2.setVisibility(i2);
            }
            if (Objects.equals(com.e39.ak.e39ibus.app.o1.d0, d.a.a.a.a(3269084263456375077L))) {
                A2();
                this.m3.setVisibility(i2);
                this.n3.setVisibility(i2);
                this.o3.setVisibility(i2);
                return;
            }
            return;
        }
        if (i3 == 10) {
            TableRow[] tableRowArr = {(TableRow) view.findViewById(R.id.tablerow1), (TableRow) view.findViewById(R.id.tablerow2), (TableRow) view.findViewById(R.id.tablerow3), (TableRow) view.findViewById(R.id.tablerow4), (TableRow) view.findViewById(R.id.tablerow5), (TableRow) view.findViewById(R.id.tablerow6), (TableRow) view.findViewById(R.id.tablerow7), (TableRow) view.findViewById(R.id.tablerow8), (TableRow) view.findViewById(R.id.tablerow9), (TableRow) view.findViewById(R.id.tablerow10), (TableRow) view.findViewById(R.id.tablerow11), (TableRow) view.findViewById(R.id.tablerow12), (TableRow) view.findViewById(R.id.tablerow13), (TableRow) view.findViewById(R.id.tablerow14)};
            for (int i4 = 0; i4 < 14; i4++) {
                tableRowArr[i4].setVisibility(8);
            }
            String[] strArr = {X(R.string.Range), X(R.string.Consumption1), X(R.string.Cooling_Temperature), X(R.string.Oil_Temp)};
            HashSet hashSet = new HashSet();
            Collections.addAll(hashSet, strArr);
            Set<String> stringSet = this.y4.getStringSet(X(R.string.Key_SplitScreen), hashSet);
            String[] strArr2 = (String[]) stringSet.toArray(new String[stringSet.size()]);
            String[] strArr3 = {X(R.string.Range), X(R.string.Outdoor_Temperature), X(R.string.Consumption1), X(R.string.Consumption2), X(R.string.AVG_Speed), X(R.string.Cooling_Temperature), X(R.string.Oil_Temp), X(R.string.Speed), X(R.string.RPM), X(R.string.fuellevel), X(R.string.Voltage), X(R.string.Mileage), X(R.string.Engine), X(R.string.Power)};
            for (String str : strArr2) {
                for (int i5 = 0; i5 < 14; i5++) {
                    if (str.equals(strArr3[i5])) {
                        tableRowArr[i5].setVisibility(0);
                    }
                }
            }
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:26:0x0085  */
    void T1() {
        byte b3;
        int i2;
        String str = MainActivity.x;
        switch (str.hashCode()) {
            case -1650372460:
                if (!str.equals(d.a.a.a.a(3269078564034773285L))) {
                    b3 = -1;
                } else {
                    b3 = 6;
                }
                break;
            case 82033:
                if (!str.equals(d.a.a.a.a(3269078611279413541L))) {
                    b3 = -1;
                } else {
                    b3 = 3;
                }
                break;
            case 2073722:
                if (!str.equals(d.a.a.a.a(3269078594099544357L))) {
                    b3 = -1;
                } else {
                    b3 = 4;
                }
                break;
            case 2122646:
                if (!str.equals(d.a.a.a.a(3269078701473726757L))) {
                    b3 = -1;
                } else {
                    b3 = 0;
                }
                break;
            case 69066467:
                if (!str.equals(d.a.a.a.a(3269078572624707877L))) {
                    b3 = -1;
                } else {
                    b3 = 5;
                }
                break;
            case 73417974:
                if (!str.equals(d.a.a.a.a(3269078662819021093L))) {
                    b3 = -1;
                } else {
                    b3 = 1;
                }
                break;
            case 83549193:
                if (!str.equals(d.a.a.a.a(3269078654229086501L))) {
                    b3 = -1;
                } else {
                    b3 = 2;
                }
                break;
            default:
                b3 = -1;
                break;
        }
        int i3 = R.drawable.custom_progressbar;
        int i4 = R.drawable.button_dark;
        int i5 = R.color.darkdarkgrey;
        switch (b3) {
            case 0:
            default:
                i2 = R.color.white;
                break;
            case 1:
                i4 = R.drawable.button_light;
                i3 = R.drawable.custom_progressbar_light;
                i2 = R.color.black;
                i5 = R.color.white;
                break;
            case 2:
                i4 = R.drawable.button_white;
                i3 = R.drawable.custom_progressbar_white;
                i2 = R.color.white;
                break;
            case 3:
                i4 = R.drawable.button_red;
                i3 = R.drawable.custom_progressbar_red;
                i2 = R.color.white;
                break;
            case 4:
                i4 = R.drawable.button_blue;
                i3 = R.drawable.custom_progressbar_blue;
                i2 = R.color.white;
                break;
            case 5:
                i4 = R.drawable.button_green;
                i3 = R.drawable.custom_progressbar_green;
                i2 = R.color.white;
                break;
            case 6:
                i4 = R.drawable.button_yellow;
                i3 = R.drawable.custom_progressbar_yellow;
                i2 = R.color.white;
                break;
        }
        double d3 = 100 - n0;
        Double.isNaN(d3);
        double d4 = d3 / 100.0d;
        if (this.k4) {
            i5 = R.color.transparent;
        }
        L2(i5);
        O2(this.F2, i2);
        O2(this.x3, i2);
        O2(this.T2, i2);
        O2(this.S2, i2);
        O2(this.R2, i2);
        O2(this.k3, i2);
        O2(this.j3, i2);
        O2(this.l3, i2);
        O2(this.d3, i2);
        O2(this.e3, i2);
        O2(this.f3, i2);
        O2(this.G2, i2);
        O2(this.I2, i2);
        O2(this.H2, i2);
        O2(this.U2, i2);
        O2(this.W2, i2);
        O2(this.V2, i2);
        O2(this.X2, i2);
        O2(this.Y2, i2);
        O2(this.Z2, i2);
        O2(this.O2, i2);
        O2(this.P2, i2);
        O2(this.Q2, i2);
        O2(this.L2, i2);
        O2(this.M2, i2);
        O2(this.N2, i2);
        O2(this.a3, i2);
        O2(this.b3, i2);
        O2(this.c3, i2);
        O2(this.m3, i2);
        O2(this.n3, i2);
        O2(this.o3, i2);
        O2(this.r3, i2);
        O2(this.q3, i2);
        O2(this.p3, i2);
        O2(this.g3, i2);
        O2(this.h3, i2);
        O2(this.i3, i2);
        O2(this.J2, i2);
        O2(this.s3, i2);
        O2(this.t3, i2);
        O2(this.u3, i2);
        O2(this.j4, i2);
        if (Build.VERSION.SDK_INT >= 23) {
            int i6 = com.e39.ak.e39ibus.app.o1.T0;
            if (i6 == 0 || i6 == 1 || i6 == 4 || i6 == 5) {
                if (i6 != 1) {
                    this.b4.setBackground(o().getDrawable(i4));
                    this.c4.setBackground(o().getDrawable(i4));
                    this.d4.setBackground(o().getDrawable(i4));
                }
                this.a4.setBackground(o().getDrawable(i4));
            }
            ProgressBar progressBar = this.G3;
            if (progressBar != null) {
                progressBar.setProgressDrawable(o().getDrawable(i3));
                this.H3.setProgressDrawable(o().getDrawable(i3));
                this.B3.setProgressDrawable(o().getDrawable(i3));
                this.F3.setProgressDrawable(o().getDrawable(i3));
                this.E3.setProgressDrawable(o().getDrawable(i3));
                this.D3.setProgressDrawable(o().getDrawable(i3));
                float f3 = (float) d4;
                this.G3.setAlpha(f3);
                this.H3.setAlpha(f3);
                this.E3.setAlpha(f3);
                this.D3.setAlpha(f3);
                this.E3.setAlpha(f3);
                this.B3.setAlpha(f3);
                this.F3.setAlpha(f3);
            }
            ProgressBar progressBar2 = this.J3;
            if (progressBar2 != null) {
                progressBar2.setProgressDrawable(o().getDrawable(i3));
            }
            ProgressBar progressBar3 = this.I3;
            if (progressBar3 != null) {
                progressBar3.setProgressDrawable(o().getDrawable(i3));
            }
        } else {
            int i7 = com.e39.ak.e39ibus.app.o1.T0;
            if (i7 == 0 || i7 == 4 || i7 == 1 || i7 == 5) {
                if (i7 != 1) {
                    this.b4.setBackground(R().getDrawable(i4));
                    this.c4.setBackground(R().getDrawable(i4));
                    this.d4.setBackground(R().getDrawable(i4));
                }
                this.a4.setBackground(R().getDrawable(i4));
            }
            ProgressBar progressBar4 = this.G3;
            if (progressBar4 != null) {
                progressBar4.setProgressDrawable(R().getDrawable(i3));
                this.H3.setProgressDrawable(R().getDrawable(i3));
                this.B3.setProgressDrawable(R().getDrawable(i3));
                this.F3.setProgressDrawable(R().getDrawable(i3));
                this.E3.setProgressDrawable(R().getDrawable(i3));
                this.D3.setProgressDrawable(R().getDrawable(i3));
                float f4 = (float) d4;
                this.G3.setAlpha(f4);
                this.H3.setAlpha(f4);
                this.E3.setAlpha(f4);
                this.D3.setAlpha(f4);
                this.E3.setAlpha(f4);
                this.B3.setAlpha(f4);
                this.F3.setAlpha(f4);
            }
            ProgressBar progressBar5 = this.J3;
            if (progressBar5 != null) {
                progressBar5.setProgressDrawable(R().getDrawable(i3));
            }
            ProgressBar progressBar6 = this.I3;
            if (progressBar6 != null) {
                progressBar6.setProgressDrawable(R().getDrawable(i3));
            }
        }
        if (Objects.equals(w0, d.a.a.a.a(3269078533970002213L))) {
            this.F3.setMax(212);
            ProgressBar progressBar7 = this.G3;
            double d5 = com.e39.ak.e39ibus.app.o1.Y;
            Double.isNaN(d5);
            progressBar7.setMax((int) ((d5 * 1.8d) + 32.0d));
        } else {
            this.F3.setMax(100);
            this.G3.setMax(com.e39.ak.e39ibus.app.o1.Y);
        }
        if ((this.K2 == null || com.e39.ak.e39ibus.app.o1.W) && !Objects.equals(MainActivity.x, d.a.a.a.a(3269078503905231141L))) {
            return;
        }
        if (MainActivity.x.equals(d.a.a.a.a(3269078499610263845L))) {
            this.K2.setTextColor(R().getColor(R.color.black));
        } else {
            this.K2.setTextColor(R().getColor(R.color.white));
        }
    }

    void T2(String str) {
        this.u4.c(str);
    }

    public void U1() {
        int[] iArr = {R.id.next_alert_brakefluid, R.id.next_alert_brakepads_front, R.id.next_alert_brakepads_rear, R.id.next_alert_coolant, R.id.next_alert_engine_oil, R.id.next_alert_vehicle_check, R.id.next_alert_vehicle_inspection, R.id.next_alert_gearbox_service};
        boolean[] zArr = new boolean[8];
        int i2 = 0;
        for (int i3 = 0; i3 < 8; i3++) {
            String resourceEntryName = R().getResourceEntryName(iArr[i3]);
            if (this.y4.getBoolean(d.a.a.a.a(3269092385239531813L) + resourceEntryName, false)) {
                if (Integer.valueOf(this.y4.getString(resourceEntryName + d.a.a.a.a(3269092359469728037L), d.a.a.a.a(3269092346584826149L))).intValue() <= 500) {
                    zArr[i2] = true;
                }
            }
            if (this.y4.getBoolean(d.a.a.a.a(3269092320815022373L) + resourceEntryName, false)) {
                String string = this.y4.getString(resourceEntryName + d.a.a.a.a(3269092269275414821L), d.a.a.a.a(3269092247800578341L));
                if (string.contains(d.a.a.a.a(3269092230620709157L))) {
                    Calendar calendar = Calendar.getInstance();
                    int i4 = calendar.get(2) + 1;
                    int i5 = calendar.get(1);
                    String[] strArrSplit = string.split(d.a.a.a.a(3269092239210643749L));
                    if (i5 >= Integer.valueOf(strArrSplit[1]).intValue() && (i4 >= Integer.valueOf(strArrSplit[0]).intValue() || i5 > Integer.valueOf(strArrSplit[1]).intValue())) {
                        zArr[i2] = true;
                    }
                }
            }
            i2++;
        }
        StringBuilder sb = new StringBuilder();
        for (int i6 = 0; i6 < 8; i6++) {
            if (zArr[i6]) {
                String resourceEntryName2 = R().getResourceEntryName(iArr[i6]);
                if (this.y4.getString(resourceEntryName2 + d.a.a.a.a(3269092213440839973L), d.a.a.a.a(3269092174786134309L)).isEmpty()) {
                    switch (i6) {
                        case 0:
                            sb.append(X(R.string.BrakeFluid));
                            break;
                        case 1:
                            if (!sb.toString().equals(d.a.a.a.a(3269093188398416165L))) {
                                sb.append(d.a.a.a.a(3269093184103448869L));
                            }
                            sb.append(X(R.string.BrakePadsFront));
                            break;
                        case 2:
                            if (!sb.toString().equals(d.a.a.a.a(3269093166923579685L))) {
                                sb.append(d.a.a.a.a(3269093145448743205L));
                            }
                            sb.append(X(R.string.BrakePadsRear));
                            break;
                        case 3:
                            if (!sb.toString().equals(d.a.a.a.a(3269093128268874021L))) {
                                sb.append(d.a.a.a.a(3269093123973906725L));
                            }
                            sb.append(X(R.string.Coolant));
                            break;
                        case 4:
                            if (!sb.toString().equals(d.a.a.a.a(3269093106794037541L))) {
                                sb.append(d.a.a.a.a(3269093119678939429L));
                            }
                            sb.append(X(R.string.EngineOil));
                            break;
                        case 5:
                            if (!sb.toString().equals(d.a.a.a.a(3269093102499070245L))) {
                                sb.append(d.a.a.a.a(3269093098204102949L));
                            }
                            sb.append(X(R.string.VehicleCheck));
                            break;
                        case 6:
                            if (!sb.toString().equals(d.a.a.a.a(3269093081024233765L))) {
                                sb.append(d.a.a.a.a(3269093059549397285L));
                            }
                            sb.append(X(R.string.VehicleInspection));
                            break;
                    }
                } else {
                    if (!sb.toString().equals(d.a.a.a.a(3269092170491167013L))) {
                        sb.append(d.a.a.a.a(3269093248527958309L));
                    }
                    sb.append(this.y4.getString(resourceEntryName2 + d.a.a.a.a(3269093231348089125L), d.a.a.a.a(3269093175513514277L)));
                }
            }
        }
        if (sb.toString().equals(d.a.a.a.a(3269093042369528101L))) {
            return;
        }
        w2(X(R.string.Service) + d.a.a.a.a(3269093038074560805L) + sb.toString(), 20);
        this.C4 = true;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:20:0x0067  */
    public void V1(int[] iArr) {
        byte b3;
        int iU0;
        String strA = com.e39.ak.e39ibus.app.o1.a(iArr);
        byte b4 = -1;
        switch (strA.hashCode()) {
            case -2066552760:
                if (!strA.equals(d.a.a.a.a(3269082141742530853L))) {
                    b3 = -1;
                } else {
                    b3 = 2;
                }
                break;
            case -1678094375:
                if (!strA.equals(d.a.a.a.a(3269082103087825189L))) {
                    b3 = -1;
                } else {
                    b3 = 3;
                }
                break;
            case -1567754070:
                if (!strA.equals(d.a.a.a.a(3269082176102269221L))) {
                    b3 = -1;
                } else {
                    b3 = 1;
                }
                break;
            case 78032:
                if (!strA.equals(d.a.a.a.a(3269082193282138405L))) {
                    b3 = -1;
                } else {
                    b3 = 0;
                }
                break;
            case 140201720:
                if (!strA.equals(d.a.a.a.a(3269082068728086821L))) {
                    b3 = -1;
                } else {
                    b3 = 4;
                }
                break;
            default:
                b3 = -1;
                break;
        }
        if (b3 == 0) {
            if (com.e39.ak.e39ibus.app.o1.f0()) {
                int i2 = com.e39.ak.e39ibus.app.o1.T0;
                if (i2 == 0 || i2 == 2 || i2 == 4 || i2 == 5) {
                    String strM = com.e39.ak.e39ibus.app.o1.m(iArr);
                    if (Objects.equals(com.e39.ak.e39ibus.app.o1.d0, d.a.a.a.a(3269081991418675493L)) && Objects.equals(strM, d.a.a.a.a(3269081961353904421L)) && (iU0 = com.e39.ak.e39ibus.app.o1.u0(iArr)) != -500) {
                        b3(this.n3, String.valueOf(iU0));
                        J2();
                        Y1(this.F3, iU0);
                    }
                    switch (strM.hashCode()) {
                        case -1552781131:
                            if (strM.equals(d.a.a.a.a(3269081768080376101L))) {
                                b4 = 4;
                            }
                            break;
                        case -359148522:
                            if (strM.equals(d.a.a.a.a(3269081905519329573L))) {
                                b4 = 1;
                            }
                            break;
                        case -359148521:
                            if (strM.equals(d.a.a.a.a(3269081866864623909L))) {
                                b4 = 2;
                            }
                            break;
                        case 73423771:
                            if (strM.equals(d.a.a.a.a(3269081746605539621L))) {
                                b4 = 5;
                            }
                            break;
                        case 78727453:
                            if (strM.equals(d.a.a.a.a(3269081811030049061L))) {
                                b4 = 3;
                            }
                            break;
                        case 1989569876:
                            if (strM.equals(d.a.a.a.a(3269081957058937125L))) {
                                b4 = 0;
                            }
                            break;
                    }
                    if (b4 == 0) {
                        b3(this.e3, com.e39.ak.e39ibus.app.o1.W(iArr, strM));
                        return;
                    }
                    if (b4 == 1) {
                        if (D0) {
                            b3(this.W2, W0.c(iArr, strM));
                        } else {
                            b3(this.W2, com.e39.ak.e39ibus.app.o1.W(iArr, strM));
                        }
                        if (this.D4) {
                            this.y4.edit().putString(X(R.string.Key_Cons1LastReset) + d.a.a.a.a(3269089400237261093L), String.valueOf(System.currentTimeMillis())).apply();
                            return;
                        }
                        return;
                    }
                    if (b4 == 2) {
                        if (D0) {
                            b3(this.Y2, W0.c(iArr, strM));
                        } else {
                            b3(this.Y2, com.e39.ak.e39ibus.app.o1.W(iArr, strM));
                        }
                        if (this.D4) {
                            this.y4.edit().putString(X(R.string.Key_Cons2LastReset) + d.a.a.a.a(3269089361582555429L), String.valueOf(System.currentTimeMillis())).apply();
                            return;
                        }
                        return;
                    }
                    if (b4 == 3) {
                        if (D0) {
                            b3(this.S2, W0.c(iArr, strM));
                            return;
                        } else {
                            b3(this.S2, com.e39.ak.e39ibus.app.o1.W(iArr, strM));
                            return;
                        }
                    }
                    if (b4 != 4) {
                        if (b4 != 5) {
                            Log.i(d.a.a.a.a(3269089301453013285L), strM);
                            return;
                        }
                        return;
                    }
                    if (D0) {
                        b3(this.b3, W0.c(iArr, strM));
                    } else {
                        b3(this.b3, com.e39.ak.e39ibus.app.o1.W(iArr, strM));
                    }
                    if (this.D4) {
                        this.y4.edit().putString(X(R.string.Key_AVGLastReset) + d.a.a.a.a(3269089340107718949L), String.valueOf(System.currentTimeMillis())).apply();
                        return;
                    }
                    return;
                }
                return;
            }
            return;
        }
        if (b3 == 1) {
            String strValueOf = String.valueOf(com.e39.ak.e39ibus.app.o1.G0(iArr));
            if (U0) {
                b3(this.q3, I2(String.valueOf(com.e39.ak.e39ibus.app.o1.h1)));
                return;
            } else {
                b3(this.q3, I2(strValueOf));
                return;
            }
        }
        if (b3 == 2) {
            int[] iArrH0 = com.e39.ak.e39ibus.app.o1.H0(iArr);
            String strValueOf2 = String.valueOf(iArrH0[0]);
            String strValueOf3 = String.valueOf(iArrH0[1]);
            if (I1) {
                ProgressBar progressBar = this.D3;
                if (progressBar != null) {
                    progressBar.setSecondaryProgress(0);
                }
            } else {
                com.e39.ak.e39ibus.app.o1.O = R().getString(R.string.Engine_cold);
                if (Objects.equals(com.e39.ak.e39ibus.app.o1.X, d.a.a.a.a(3269089249913405733L))) {
                    ProgressBar progressBar2 = this.D3;
                    if (progressBar2 != null) {
                        progressBar2.setSecondaryProgress((G0 * 100) / E0);
                    }
                    if (Integer.valueOf(strValueOf3).intValue() > G0) {
                        X2();
                    }
                } else {
                    ProgressBar progressBar3 = this.D3;
                    if (progressBar3 != null) {
                        progressBar3.setSecondaryProgress(((G0 + 1000) * 100) / E0);
                    }
                    if (Integer.valueOf(strValueOf3).intValue() > G0 + 1000) {
                        this.t4.start();
                        X2();
                    }
                }
            }
            if (!this.o2) {
                b3(this.j3, strValueOf2);
            }
            if (this.n2) {
                return;
            }
            Y1(this.D3, (iArrH0[1] * 100) / E0);
            b3(this.I2, I2(strValueOf3));
            return;
        }
        if (b3 != 3) {
            if (b3 == 4 && com.e39.ak.e39ibus.app.o1.g0()) {
                W1(iArr);
                return;
            }
            return;
        }
        if (!com.e39.ak.e39ibus.app.o1.e0() || this.h3 == null) {
            return;
        }
        int iE0 = com.e39.ak.e39ibus.app.o1.E0(iArr);
        String strValueOf4 = String.valueOf(iE0);
        if (iE0 == -128) {
            strValueOf4 = d.a.a.a.a(3269089211258700069L);
        }
        if (this.h4) {
            this.h4 = false;
            if (iE0 > 0) {
                this.l4 = iE0;
            } else {
                this.l4 = 0;
            }
        }
        if (iE0 > 0) {
            Y1(this.G3, iE0);
        } else {
            Y1(this.G3, 0);
        }
        if (this.B3 != null && com.e39.ak.e39ibus.app.o1.d0() && com.e39.ak.e39ibus.app.o1.l1) {
            try {
                if (Objects.equals(w0, d.a.a.a.a(3269089194078830885L))) {
                    if (this.l4 < 167.0d) {
                        if (iE0 <= 176.0d && !Y0 && !this.q2 && !this.r2) {
                            N2(this.K2);
                            ProgressBar progressBar4 = this.B3;
                            int i3 = this.l4;
                            double d3 = (iE0 - i3) * 100;
                            double d4 = i3;
                            Double.isNaN(d4);
                            Double.isNaN(d3);
                            Y1(progressBar4, (int) ((d3 / (176.0d - d4)) / 2.0d));
                        }
                        if (com.e39.ak.e39ibus.app.k1.a(iE0) && !Y0) {
                            this.q4.start();
                            Y0 = true;
                        }
                    } else {
                        this.q4.onFinish();
                    }
                } else if (this.l4 < 75) {
                    if (iE0 <= 80 && !Y0 && !this.q2 && !this.r2) {
                        N2(this.K2);
                        ProgressBar progressBar5 = this.B3;
                        int i4 = this.l4;
                        Y1(progressBar5, (((iE0 - i4) * 100) / (80 - i4)) / 2);
                    }
                    if (com.e39.ak.e39ibus.app.k1.a(iE0) && !Y0) {
                        this.q4.start();
                        Y0 = true;
                    }
                } else {
                    this.q4.onFinish();
                }
            } catch (Exception unused) {
            }
        }
        if (Objects.equals(com.e39.ak.e39ibus.app.o1.X, d.a.a.a.a(3269089198373798181L))) {
            o().runOnUiThread(new k1());
            this.s4.start();
        }
        int i5 = com.e39.ak.e39ibus.app.o1.T0;
        if (i5 == 1 || D0 || i5 == 3 || (i5 == 4 && com.e39.ak.e39ibus.app.o1.a0)) {
            b3(this.e3, com.e39.ak.e39ibus.app.o1.B);
        }
        if (com.e39.ak.e39ibus.app.o1.W) {
            try {
                if (o() != null && f0()) {
                    o().runOnUiThread(new l1());
                }
            } catch (Exception e3) {
                e3.printStackTrace();
            }
        }
        b3(this.h3, strValueOf4);
    }

    public void W1(int[] iArr) {
        com.e39.ak.e39ibus.app.o1.D0(iArr[6], 1, 2);
        int iF0 = com.e39.ak.e39ibus.app.o1.F0(iArr);
        this.P2 = (TextView) o().findViewById(R.id.fuellevel_value);
        String strValueOf = String.valueOf(iF0);
        Y1(this.E3, (iF0 * 100) / H0);
        b3(this.P2, strValueOf);
    }

    public void X1(int[] iArr) {
        if (Objects.equals(com.e39.ak.e39ibus.app.o1.d0, d.a.a.a.a(3269081218324562213L)) || (Objects.equals(com.e39.ak.e39ibus.app.o1.d0, d.a.a.a.a(3269081192554758437L)) && !Objects.equals(com.e39.ak.e39ibus.app.o1.q0, d.a.a.a.a(3269082249116713253L)) && !com.e39.ak.e39ibus.app.o1.O0)) {
            int iB0 = com.e39.ak.e39ibus.app.o1.B0(iArr);
            if (com.e39.ak.e39ibus.app.o1.i0 && !this.v4) {
                w2(X(R.string.WarningOilLevel), 2);
            }
            if (iB0 != -500 && !this.a2 && this.n3 != null && this.o3 != null) {
                Y1(this.F3, iB0);
                b3(this.n3, String.valueOf(iB0));
                J2();
            }
            if (this.a2) {
                Y1(this.F3, com.e39.ak.e39ibus.app.o1.e0);
                b3(this.n3, String.valueOf(com.e39.ak.e39ibus.app.o1.e0));
                com.e39.ak.e39ibus.app.o1.V = d.a.a.a.a(3269082231936844069L);
                J2();
            }
        }
        int iC0 = com.e39.ak.e39ibus.app.o1.C0(iArr);
        if (iC0 < 110) {
            if (com.e39.ak.e39ibus.app.o1.L0 != 7 && com.e39.ak.e39ibus.app.o1.M0 + 10000 < System.currentTimeMillis() && !this.w4 && this.d2 + 10000 < System.currentTimeMillis()) {
                w2(X(R.string.WarningVoltage), 3);
            }
            if (f0() && o() != null) {
                o().runOnUiThread(new i1());
            }
        } else if (iC0 >= 110) {
            if (f0() && o() != null) {
                o().runOnUiThread(new j1());
            }
            this.w4 = false;
        }
        String strA = d.a.a.a.a(3269082227641876773L);
        if (!Objects.equals(com.e39.ak.e39ibus.app.o1.S0, d.a.a.a.a(3269082201872072997L)) && !Objects.equals(com.e39.ak.e39ibus.app.o1.S0, d.a.a.a.a(3269082197577105701L))) {
            strA = d.a.a.a.a(3269082184692203813L);
        }
        StringBuffer stringBuffer = new StringBuffer(String.valueOf(iC0));
        stringBuffer.insert(stringBuffer.length() - 1, strA);
        TextView textView = (TextView) o().findViewById(R.id.voltage_value);
        com.e39.ak.e39ibus.app.o1.I = String.valueOf(stringBuffer);
        if (this.p2) {
            return;
        }
        b3(textView, String.valueOf(stringBuffer));
    }

    void X2() {
        if (F0 && com.e39.ak.e39ibus.app.o1.k0() && this.J4 + 4000 < System.currentTimeMillis()) {
            Log.i(d.a.a.a.a(3269091474706465061L), d.a.a.a.a(3269091436051759397L) + com.e39.ak.e39ibus.app.o1.N + d.a.a.a.a(3269091307202740517L) + com.e39.ak.e39ibus.app.o1.b1);
            MediaPlayer.create(o(), R.raw.bmw_gong).setOnPreparedListener(new w1());
        }
    }

    public void Y1(ProgressBar progressBar, int i2) {
        if (progressBar != null) {
            try {
                if (!f0() || o() == null) {
                    return;
                }
                o().runOnUiThread(new b1(progressBar, i2));
            } catch (Exception unused) {
            }
        }
    }

    public void Z1(int[] iArr) {
        int iY0;
        if (iArr[3] != 35 || (iY0 = com.e39.ak.e39ibus.app.o1.y0(iArr)) == -500 || this.n3 == null || this.o3 == null) {
            return;
        }
        Y1(this.F3, iY0);
        b3(this.n3, String.valueOf(iY0));
        J2();
    }

    void a2() {
        if (Objects.equals(r0, d.a.a.a.a(3269077821005431077L))) {
            q0 = R().getStringArray(R.array.listentries_unit_speed)[1];
        } else {
            q0 = R().getStringArray(R.array.listentries_unit_speed)[0];
        }
        if (Objects.equals(v0, d.a.a.a.a(3269077803825561893L))) {
            u0 = R().getStringArray(R.array.listentries_unit_consumption)[1];
        } else if (Objects.equals(v0, d.a.a.a.a(3269077786645692709L))) {
            u0 = R().getStringArray(R.array.listentries_unit_consumption)[0];
        } else {
            u0 = R().getStringArray(R.array.listentries_unit_consumption)[2];
        }
        if (Objects.equals(t0, d.a.a.a.a(3269077778055758117L))) {
            s0 = t0;
        } else {
            String str = R().getStringArray(R.array.listentries_unit_distance)[1];
            s0 = str;
            if (Objects.equals(str, d.a.a.a.a(3269077760875888933L))) {
                s0 = d.a.a.a.a(3269077730811117861L);
            }
        }
        if (Objects.equals(w0, d.a.a.a.a(3269077717926215973L))) {
            x0 = R().getStringArray(R.array.listentries_unit_temperatur)[1];
        } else {
            x0 = R().getStringArray(R.array.listentries_unit_temperatur)[0];
        }
        if (y0.equalsIgnoreCase(R().getString(R.string.Unit_FuelLevel))) {
            z0 = R().getString(R.string.Unit_FuelLevel);
        } else {
            z0 = R().getString(R.string.Unit_FuelLevel_imp);
        }
        if (q2.p) {
            b3(this.u3, X(R.string.Power_unit_PS));
        } else {
            b3(this.u3, X(R.string.Power_unit_KW));
        }
        this.t2 = this.y4.getBoolean(d.a.a.a.a(3269077722221183269L), false);
        this.u2 = this.y4.getBoolean(d.a.a.a.a(3269077644911771941L), false);
        if (this.t2) {
            k0 = true;
            b3(this.s3, X(R.string.OBDLambda));
            b3(this.u3, d.a.a.a.a(3269077601962098981L));
            Y1(this.H3, 0);
        }
        if (this.u2) {
            k0 = true;
            b3(this.s3, X(R.string.Torque));
            if (this.y4.getBoolean(X(R.string.Key_TorqueUnit), true)) {
                b3(this.u3, X(R.string.TorqueUnit1));
            } else {
                b3(this.u3, X(R.string.TorqueUnit2));
            }
            Y1(this.H3, 0);
        }
        int i2 = com.e39.ak.e39ibus.app.o1.T0;
        if (i2 == 0 || i2 == 2 || i2 == 4 || i2 == 5) {
            b3(this.R2, s0);
            b3(this.f3, x0);
            if (this.y4.getBoolean(d.a.a.a.a(3269077580487262501L), false)) {
                b3(this.U2, d.a.a.a.a(3269077554717458725L));
                b3(this.V2, d.a.a.a.a(3269077520357720357L));
            } else {
                b3(this.V2, u0);
            }
            if (this.y4.getBoolean(d.a.a.a.a(3269077498882883877L), false)) {
                b3(this.X2, d.a.a.a.a(3269077438753341733L));
                b3(this.Z2, d.a.a.a.a(3269077404393603365L));
            } else {
                b3(this.Z2, u0);
            }
            b3(this.i3, x0);
            b3(this.c3, q0);
            b3(this.l3, q0);
            b3(this.o3, x0);
            b3(this.Q2, z0);
            U0 = this.y4.getBoolean(this.A2, false);
            boolean z2 = this.y4.getBoolean(d.a.a.a.a(3269077400098636069L), false);
            V0 = z2;
            if (U0) {
                b3(this.r3, X(R.string.Trip));
                b3(this.p3, s0);
            } else if (z2) {
                b3(this.r3, d.a.a.a.a(3269077348559028517L));
                b3(this.p3, d.a.a.a.a(3269084985010880805L));
            } else {
                b3(this.r3, X(R.string.Mileage));
                b3(this.p3, s0);
            }
            this.r3.setOnClickListener(new m0());
            this.q3.setOnClickListener(new n0());
        } else {
            b3(this.f3, x0);
            b3(this.i3, x0);
            b3(this.l3, q0);
            b3(this.o3, x0);
            b3(this.Q2, z0);
            b3(this.p3, s0);
            if (U0) {
                b3(this.r3, X(R.string.Trip));
            } else {
                b3(this.r3, X(R.string.Mileage));
            }
            this.r3.setOnClickListener(new o0());
            this.q3.setOnClickListener(new p0());
        }
        if (this.y4.getBoolean(d.a.a.a.a(3269084989305848101L), false)) {
            this.a2 = true;
            this.m3.setText(R().getString(R.string.Oillevel));
            this.o3.setVisibility(8);
            this.n3.setText(String.valueOf(com.e39.ak.e39ibus.app.o1.e0));
            Y1(this.F3, com.e39.ak.e39ibus.app.o1.e0);
        }
        this.m3.setOnClickListener(new q0());
        this.n3.setOnLongClickListener(new r0());
        this.n3.setOnClickListener(new t0());
        this.P2.setOnClickListener(new u0());
        this.P2.setOnLongClickListener(new v0());
    }

    void b2(View view) {
        int i2 = com.e39.ak.e39ibus.app.o1.T0;
        if (i2 == 0 || i2 == 2 || i2 == 4 || i2 == 1 || i2 == 5) {
            this.b4 = (Button) view.findViewById(R.id.button1);
            this.c4 = (Button) view.findViewById(R.id.button2);
            this.d4 = (Button) view.findViewById(R.id.button3);
            this.a4 = (Button) view.findViewById(R.id.dspbutton);
            ImageView imageView = (ImageView) view.findViewById(R.id.lock);
            if (imageView != null) {
                imageView.setOnClickListener(new a0());
            }
            this.a4.setOnClickListener(this);
            this.a4.setOnLongClickListener(new b0());
            this.T2 = (TextView) view.findViewById(R.id.range);
            this.R2 = (TextView) view.findViewById(R.id.range_unit);
            this.S2 = (TextView) view.findViewById(R.id.range_value);
            this.U2 = (TextView) view.findViewById(R.id.consumption1);
            this.W2 = (TextView) view.findViewById(R.id.cons1_value);
            this.V2 = (TextView) view.findViewById(R.id.cons1_unit);
            this.X2 = (TextView) view.findViewById(R.id.consumption2);
            this.Y2 = (TextView) view.findViewById(R.id.cons2_value);
            this.Z2 = (TextView) view.findViewById(R.id.cons2_unit);
            this.a3 = (TextView) view.findViewById(R.id.avg_speed);
            this.b3 = (TextView) view.findViewById(R.id.avg_speed_value);
            this.c3 = (TextView) view.findViewById(R.id.avg_speed_unit);
        }
        this.x3 = (TextClock) view.findViewById(R.id.textClock);
        this.F2 = (TextView) view.findViewById(R.id.location);
        this.d3 = (TextView) view.findViewById(R.id.temperature);
        this.e3 = (TextView) view.findViewById(R.id.temp_value);
        this.f3 = (TextView) view.findViewById(R.id.temp_unit);
        this.j4 = (TextView) view.findViewById(R.id.internal_temp);
        this.g3 = (TextView) view.findViewById(R.id.cool_temp);
        this.h3 = (TextView) view.findViewById(R.id.cool_value);
        this.i3 = (TextView) view.findViewById(R.id.cool_unit);
        this.k3 = (TextView) view.findViewById(R.id.speed);
        this.j3 = (TextView) view.findViewById(R.id.speed_value);
        this.l3 = (TextView) view.findViewById(R.id.speed_unit);
        this.m3 = (TextView) view.findViewById(R.id.oil_temp);
        this.n3 = (TextView) view.findViewById(R.id.oil_temp_value);
        this.o3 = (TextView) view.findViewById(R.id.oil_temp_unit);
        this.L2 = (TextView) view.findViewById(R.id.voltage);
        this.M2 = (TextView) view.findViewById(R.id.voltage_value);
        this.N2 = (TextView) view.findViewById(R.id.voltage_unit);
        this.O2 = (TextView) view.findViewById(R.id.fuellevel);
        this.P2 = (TextView) view.findViewById(R.id.fuellevel_value);
        this.Q2 = (TextView) view.findViewById(R.id.fuellevel_unit);
        this.r3 = (TextView) view.findViewById(R.id.KM);
        this.q3 = (TextView) view.findViewById(R.id.KM_value);
        this.p3 = (TextView) view.findViewById(R.id.KM_unit);
        this.G2 = (TextView) view.findViewById(R.id.RPM);
        this.I2 = (TextView) view.findViewById(R.id.rpm_value);
        this.H2 = (TextView) view.findViewById(R.id.rpm_unit);
        this.s3 = (TextView) view.findViewById(R.id.power);
        this.t3 = (TextView) view.findViewById(R.id.power_value);
        this.u3 = (TextView) view.findViewById(R.id.power_unit);
        this.y3 = (ImageView) view.findViewById(R.id.engineimg);
        this.K2 = (TextView) view.findViewById(R.id.engineready);
        this.J2 = (TextView) view.findViewById(R.id.engine_off);
        this.B3 = (ProgressBar) view.findViewById(R.id.progressBar_enginge);
        this.C3 = (ProgressBar) view.findViewById(R.id.progressBar_boost);
        this.D3 = (ProgressBar) view.findViewById(R.id.progressBarrpm);
        this.E3 = (ProgressBar) view.findViewById(R.id.progressBarfuel);
        this.F3 = (ProgressBar) view.findViewById(R.id.progressBarOil);
        this.G3 = (ProgressBar) view.findViewById(R.id.progressBarCoolant);
        this.H3 = (ProgressBar) view.findViewById(R.id.progressBarPower);
        this.J3 = (ProgressBar) view.findViewById(R.id.progressBar_track);
        this.I3 = (ProgressBar) view.findViewById(R.id.progressBar_track_top);
        this.z3 = (ImageView) view.findViewById(R.id.imagenext);
        this.A3 = (ImageView) view.findViewById(R.id.imageprevious);
        this.v3 = (TextView) view.findViewById(R.id.track_info);
        this.w3 = (TextView) view.findViewById(R.id.track_info_top);
        try {
            if (Q0) {
                this.z3 = (ImageView) view.findViewById(R.id.imagenext_top);
                this.A3 = (ImageView) view.findViewById(R.id.imageprevious_top);
            }
            com.e39.ak.e39ibus.app.y1 y1Var = new com.e39.ak.e39ibus.app.y1(v());
            this.v3.setOnClickListener(new c0(y1Var));
            this.w3.setOnClickListener(new d0(y1Var));
            ImageView imageView2 = this.A3;
            if (imageView2 != null && this.z3 != null) {
                imageView2.setOnClickListener(new e0(y1Var));
                this.z3.setOnClickListener(new f0(y1Var));
            }
        } catch (Exception unused) {
        }
        try {
            this.q2 = this.y4.getBoolean(d.a.a.a.a(3269078456660590885L), false);
            this.r2 = this.y4.getBoolean(d.a.a.a.a(3269077301314388261L), false);
            if (this.q2) {
                b3(this.J2, X(R.string.OBDBoost));
                b3(this.K2, d.a.a.a.a(3269077219710009637L));
                try {
                    this.C3.setMax(2800);
                    this.C3.setVisibility(0);
                    this.B3.setMax(2800);
                    this.K2.setTypeface(null, 0);
                    if (MainActivity.x.equals(d.a.a.a.a(3269077181055303973L))) {
                        this.K2.setTextColor(R().getColor(R.color.black));
                    } else {
                        this.K2.setTextColor(R().getColor(R.color.white));
                    }
                } catch (Exception e3) {
                    e3.printStackTrace();
                }
            }
            if (this.r2) {
                b3(this.J2, X(R.string.Gearbox));
                b3(this.K2, d.a.a.a.a(3269077172465369381L) + x0);
                try {
                    this.B3.setProgress(0);
                    if (w0.equals(d.a.a.a.a(3269077133810663717L))) {
                        this.B3.setMax(100);
                    } else {
                        this.B3.setMax(212);
                    }
                    this.C3.setVisibility(8);
                    this.K2.setTypeface(null, 0);
                    if (MainActivity.x.equals(d.a.a.a.a(3269077138105631013L))) {
                        this.K2.setTextColor(R().getColor(R.color.black));
                    } else {
                        this.K2.setTextColor(R().getColor(R.color.white));
                    }
                } catch (Exception e4) {
                    e4.printStackTrace();
                }
            }
            this.G2.setOnClickListener(new g0());
            this.k3.setOnClickListener(new i0());
            this.L2.setOnClickListener(new j0());
            this.J2.setOnClickListener(new k0());
            this.s3.setOnClickListener(new l0());
            ImageView imageView3 = (ImageView) view.findViewById(R.id.delete_obc);
            this.e4 = imageView3;
            imageView3.setOnDragListener(new d2());
            ImageView imageView4 = (ImageView) view.findViewById(R.id.add_obc);
            this.f4 = imageView4;
            imageView4.setOnDragListener(new d2());
        } catch (Exception unused2) {
        }
        this.B2 = (TableLayout) view.findViewById(R.id.OBC_layout);
        this.K3 = (RelativeLayout) view.findViewById(R.id.rel1);
        this.L3 = (RelativeLayout) view.findViewById(R.id.rel2);
        this.M3 = (RelativeLayout) view.findViewById(R.id.rel3);
        this.N3 = (RelativeLayout) view.findViewById(R.id.rel4);
        this.O3 = (RelativeLayout) view.findViewById(R.id.rel5);
        this.P3 = (RelativeLayout) view.findViewById(R.id.rel6);
        this.Q3 = (RelativeLayout) view.findViewById(R.id.rel7);
        this.R3 = (RelativeLayout) view.findViewById(R.id.rel8);
        this.S3 = (RelativeLayout) view.findViewById(R.id.rel9);
        this.T3 = (RelativeLayout) view.findViewById(R.id.rel10);
        this.U3 = (RelativeLayout) view.findViewById(R.id.rel11);
        this.V3 = (RelativeLayout) view.findViewById(R.id.rel12);
        this.W3 = (RelativeLayout) view.findViewById(R.id.rel13);
        this.X3 = (RelativeLayout) view.findViewById(R.id.rel14);
        this.Y3 = (RelativeLayout) view.findViewById(R.id.track_layout);
        this.Z3 = (RelativeLayout) view.findViewById(R.id.track_layout_top);
        int i3 = com.e39.ak.e39ibus.app.o1.T0;
        if (i3 == 0 || i3 == 1 || i3 == 4 || i3 == 5) {
            try {
                Q2();
            } catch (Exception e5) {
                e5.printStackTrace();
            }
        }
    }

    public void b3(TextView textView, String str) {
        if (textView == null || !f0() || o() == null) {
            return;
        }
        o().runOnUiThread(new a1(textView, str));
    }

    public void c2(int[] iArr) {
        int iV0;
        if (iArr[3] != 35 || (iV0 = com.e39.ak.e39ibus.app.o1.v0(iArr)) == -500 || this.n3 == null || this.o3 == null) {
            return;
        }
        Y1(this.F3, iV0);
        b3(this.n3, String.valueOf(iV0));
        J2();
    }

    void j2(String[] strArr) {
        String[] strArr2;
        byte b3;
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        StringBuilder sb = new StringBuilder();
        StringBuilder sb2 = new StringBuilder();
        this.w2.split(d.a.a.a.a(3269091534836007205L));
        for (int i2 = 0; i2 < this.x2.size(); i2++) {
            int i3 = 0;
            while (true) {
                if (i3 >= strArr.length) {
                    b3 = 0;
                    break;
                } else {
                    if (R().getResourceEntryName(this.x2.get(i2).getId()).equals(strArr[i3])) {
                        b3 = -1;
                        break;
                    }
                    i3++;
                }
            }
            if (b3 != -1) {
                sb.append(this.x2.get(i2).getText());
                sb.append(d.a.a.a.a(3269091509066203429L));
                sb2.append(R().getResourceEntryName(this.x2.get(i2).getId()));
                sb2.append(d.a.a.a.a(3269091517656138021L));
            }
        }
        if (sb.length() > 0) {
            sb.deleteCharAt(sb.length() - 1);
            String[] strArrSplit = sb.toString().split(d.a.a.a.a(3269091491886334245L));
            strArr2 = new String[strArrSplit.length + 1];
            int i4 = 0;
            while (i4 < strArrSplit.length) {
                int i5 = i4 + 1;
                strArr2[i5] = strArrSplit[i4];
                i4 = i5;
            }
        } else {
            strArr2 = new String[1];
        }
        strArr2[0] = X(R.string.reset);
        builder.setSingleChoiceItems(strArr2, 0, new v1(strArr, sb2.toString().split(d.a.a.a.a(3269091500476268837L))));
        builder.show();
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0077 A[PHI: r15
  0x0077: PHI (r15v2 java.lang.String) = (r15v0 java.lang.String), (r15v1 java.lang.String), (r15v4 java.lang.String) binds: [B:13:0x00af, B:10:0x008f, B:5:0x006a] A[DONT_GENERATE, DONT_INLINE]] */
    public void k2(byte b3) {
        String strX;
        int i2;
        AlertDialog alertDialogCreate = new AlertDialog.Builder(o()).create();
        View viewInflate = LayoutInflater.from(o()).inflate(R.layout.alert_consumption, (ViewGroup) null);
        CheckBox checkBox = (CheckBox) viewInflate.findViewById(R.id.checkboxautoreset);
        alertDialogCreate.setView(viewInflate);
        TextView textView = (TextView) viewInflate.findViewById(R.id.cons_lastreset_val);
        TextView textView2 = (TextView) viewInflate.findViewById(R.id.cons_drivdistance_val);
        TextView textView3 = (TextView) viewInflate.findViewById(R.id.cons_drivtime_val);
        TextView textView4 = (TextView) viewInflate.findViewById(R.id.cons_fuel_val);
        if (b3 == 1) {
            strX = X(R.string.Consumption1);
            if (this.y4.getInt(X(R.string.Key_Cons1UsedFuel), 0) > 0) {
                i2 = this.y4.getInt(X(R.string.Key_Cons1UsedFuel), 1);
            } else {
                i2 = 0;
            }
        } else if (b3 == 2) {
            strX = X(R.string.Consumption2);
            if (this.y4.getInt(X(R.string.Key_Cons2UsedFuel), 0) > 0) {
                i2 = this.y4.getInt(X(R.string.Key_Cons2UsedFuel), 1);
            } else {
                i2 = 0;
            }
        } else {
            strX = X(R.string.AVG_Speed);
            if (this.y4.getInt(X(R.string.Key_AVGUsedFuel), 0) > 0) {
                i2 = this.y4.getInt(X(R.string.Key_AVGUsedFuel), 1);
            } else {
                i2 = 0;
            }
        }
        Button button = (Button) viewInflate.findViewById(R.id.buttonconsmonitor);
        textView4.setText(String.valueOf(i2) + d.a.a.a.a(3269088876251250981L) + z0);
        if (b3 == 1 || b3 == 2) {
            button.setText(strX + d.a.a.a.a(3269089949993074981L) + X(R.string.Monitor));
            button.setOnClickListener(new p1(strX, b3));
        }
        if (b3 == 1) {
            long j2 = (Long.parseLong(this.y4.getString(X(R.string.Key_Cons1DrivTime), d.a.a.a.a(3269089958583009573L))) / 1000) / 60;
            long j3 = j2 / 60;
            textView3.setText((j3 / 24) + d.a.a.a.a(3269089932813205797L) + (j3 % 24) + d.a.a.a.a(3269089915633336613L) + (j2 % 60) + d.a.a.a.a(3269089898453467429L));
            textView.setText(DateFormat.getInstance().format(Long.valueOf(Long.parseLong(this.y4.getString(X(R.string.Key_Cons1LastReset), d.a.a.a.a(3269089889863532837L))))));
            StringBuilder sb = new StringBuilder();
            sb.append(String.valueOf(this.y4.getInt(X(R.string.Key_Cons1DrivDistance), 0)));
            sb.append(d.a.a.a.a(3269089864093729061L));
            sb.append(s0);
            textView2.setText(String.valueOf(sb.toString()));
            alertDialogCreate.setTitle(R().getString(R.string.Consumption1));
            checkBox.setChecked(this.y4.getBoolean(X(R.string.Key_AutomaticCons1Reset), false));
        } else if (b3 == 2) {
            long j4 = (Long.parseLong(this.y4.getString(X(R.string.Key_Cons2DrivTime), d.a.a.a.a(3269089872683663653L))) / 1000) / 60;
            long j5 = j4 / 60;
            textView3.setText((j5 / 24) + d.a.a.a.a(3269089846913859877L) + (j5 % 24) + d.a.a.a.a(3269089829733990693L) + (j4 % 60) + d.a.a.a.a(3269089812554121509L));
            textView.setText(DateFormat.getInstance().format(Long.valueOf(Long.parseLong(this.y4.getString(X(R.string.Key_Cons2LastReset), d.a.a.a.a(3269089803964186917L))))));
            StringBuilder sb2 = new StringBuilder();
            sb2.append(String.valueOf(this.y4.getInt(X(R.string.Key_Cons2DrivDistance), 0)));
            sb2.append(d.a.a.a.a(3269089778194383141L));
            sb2.append(s0);
            textView2.setText(String.valueOf(sb2.toString()));
            alertDialogCreate.setTitle(R().getString(R.string.Consumption2));
            checkBox.setChecked(this.y4.getBoolean(X(R.string.Key_AutomaticCons2Reset), false));
        } else if (b3 == 3) {
            if (button != null) {
                button.setVisibility(8);
            }
            long j6 = (Long.parseLong(this.y4.getString(X(R.string.Key_AVGDrivTime), d.a.a.a.a(3269089786784317733L))) / 1000) / 60;
            long j7 = j6 / 60;
            textView3.setText((j7 / 24) + d.a.a.a.a(3269089761014513957L) + (j7 % 24) + d.a.a.a.a(3269089743834644773L) + (j6 % 60) + d.a.a.a.a(3269089726654775589L));
            textView.setText(DateFormat.getInstance().format(Long.valueOf(Long.parseLong(this.y4.getString(X(R.string.Key_AVGLastReset), d.a.a.a.a(3269089718064840997L))))));
            StringBuilder sb3 = new StringBuilder();
            sb3.append(String.valueOf(this.y4.getInt(X(R.string.Key_AVGDrivDistance), 0)));
            sb3.append(d.a.a.a.a(3269089692295037221L));
            sb3.append(s0);
            textView2.setText(String.valueOf(sb3.toString()));
            alertDialogCreate.setTitle(R().getString(R.string.AVG_Speed));
            checkBox.setChecked(this.y4.getBoolean(X(R.string.Key_AutomaticAVGReset), false));
        }
        checkBox.setOnCheckedChangeListener(new q1(b3));
        Button button2 = (Button) viewInflate.findViewById(R.id.buttonok);
        button2.setText(X(R.string.ok));
        button2.setOnClickListener(new r1(alertDialogCreate));
        Button button3 = this.a4;
        if (button3 != null) {
            button2.setBackground(button3.getBackground());
            button2.setTextColor(this.a4.getCurrentTextColor());
            if (button != null) {
                button.setBackground(this.a4.getBackground());
                button.setTextColor(this.a4.getCurrentTextColor());
            }
        }
        alertDialogCreate.show();
    }

    void l2(boolean z2) {
        this.y4.edit().putString(this.z4.getString(R.string.Key_AVGLastReset), String.valueOf(System.currentTimeMillis())).apply();
        this.y4.edit().putString(this.z4.getString(R.string.Key_AVGDrivTime), d.a.a.a.a(3269088833301578021L)).apply();
        this.y4.edit().putInt(this.z4.getString(R.string.Key_AVGDrivDistance), 0).apply();
        this.y4.edit().putInt(this.z4.getString(R.string.Key_AVGUsedFuel), 0).apply();
        if (this.y4.getBoolean(this.z4.getString(R.string.Key_LowBCCalc), false)) {
            this.y4.edit().putInt(this.z4.getString(R.string.Key_LowBCAVG) + d.a.a.a.a(3269088841891512613L), 0).apply();
            this.y4.edit().putString(this.z4.getString(R.string.Key_LowBCAVG), d.a.a.a.a(3269088794646872357L)).apply();
        }
        if (D0) {
            new Thread(new u1()).start();
        } else {
            UsbService.w(com.e39.ak.e39ibus.app.o1.e1(), true);
        }
        if (z2) {
            T2(this.z4.getResources().getString(R.string.ResetAVG));
        }
    }

    void m2(RelativeLayout relativeLayout, RelativeLayout relativeLayout2) {
        DisplayMetrics displayMetrics = R().getDisplayMetrics();
        float f3 = 4.6f;
        if (o().getResources().getConfiguration().orientation != 1 || (Build.VERSION.SDK_INT >= 24 && o().isInMultiWindowMode())) {
            f3 = 2.5f;
        }
        int i2 = (int) (((displayMetrics.heightPixels * 22) / displayMetrics.densityDpi) / f3);
        if (Build.VERSION.SDK_INT >= 24 && o().isInMultiWindowMode()) {
            i2 -= 5;
        }
        int i3 = i2 - 2;
        int i4 = i2 - 8;
        String str = o0;
        byte b3 = -1;
        switch (str.hashCode()) {
            case -1981699306:
                if (str.equals(d.a.a.a.a(3269076854637789477L))) {
                    b3 = 3;
                }
                break;
            case -1726704227:
                if (str.equals(d.a.a.a.a(3269076944832102693L))) {
                    b3 = 0;
                }
                break;
            case 97536:
                if (str.equals(d.a.a.a.a(3269076871817658661L))) {
                    b3 = 2;
                }
                break;
            case 109548807:
                if (str.equals(d.a.a.a.a(3269076914767331621L))) {
                    b3 = 1;
                }
                break;
        }
        if (b3 == 0) {
            if (relativeLayout != null) {
                relativeLayout.setMinimumWidth((int) s2(90.0f));
            }
            if (relativeLayout2 != null) {
                relativeLayout2.setMinimumWidth((int) s2(90.0f));
            }
            i3 -= 8;
            i2 = i4;
            i4 -= 4;
        } else if (b3 == 1) {
            if (relativeLayout != null) {
                relativeLayout.setMinimumWidth((int) s2(110.0f));
            }
            if (relativeLayout2 != null) {
                relativeLayout2.setMinimumWidth((int) s2(110.0f));
            }
            i2 -= 4;
            i3 -= 4;
            i4 -= 2;
        } else if (b3 == 2) {
            if (relativeLayout != null) {
                relativeLayout.setMinimumWidth((int) s2(180.0f));
            }
            if (relativeLayout2 != null) {
                relativeLayout2.setMinimumWidth((int) s2(180.0f));
            }
            i2 += 4;
            i3 += 4;
            i4 += 4;
        } else if (b3 != 3) {
            if (relativeLayout != null) {
                relativeLayout.setMinimumWidth((int) s2(150.0f));
                if (l0) {
                    relativeLayout.setMinimumWidth((int) s2(160.0f));
                }
            }
            if (relativeLayout2 != null) {
                relativeLayout2.setMinimumWidth((int) s2(150.0f));
            }
        } else {
            if (relativeLayout != null) {
                relativeLayout.setMinimumWidth((int) s2(210.0f));
            }
            if (relativeLayout2 != null) {
                relativeLayout2.setMinimumWidth((int) s2(210.0f));
            }
            i2 += 8;
            i3 += 8;
            i4 += 8;
        }
        G2(this.k3, i2);
        G2(this.g3, i2);
        G2(this.r3, i2);
        G2(this.d3, i2);
        G2(this.s3, i2);
        G2(this.G2, i2);
        int i5 = com.e39.ak.e39ibus.app.o1.T0;
        if (i5 == 0 || i5 == 2 || i5 == 4 || i5 == 1 || i5 == 5) {
            if (i5 != 1) {
                G2(this.T2, i2);
                G2(this.S2, i3);
                G2(this.R2, i3);
                G2(this.U2, i2);
                G2(this.X2, i2);
                G2(this.W2, i3);
                G2(this.Y2, i3);
                G2(this.V2, i3);
                G2(this.Z2, i3);
                G2(this.a3, i2);
                G2(this.b3, i3);
                G2(this.c3, i3);
                float f4 = i4;
                this.d4.setTextSize(f4);
                this.b4.setTextSize(f4);
                this.c4.setTextSize(f4);
            }
            this.a4.setTextSize(i4);
            RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.a4.getLayoutParams();
            layoutParams.height = (int) s2(i2 + 10);
            layoutParams.width = (int) s2(i2 + 40);
            this.a4.setLayoutParams(layoutParams);
        }
        double d3 = (Integer.parseInt(this.y4.getString(X(R.string.Key_FontSize2), d.a.a.a.a(3269076833162952997L))) * displayMetrics.heightPixels) / displayMetrics.densityDpi;
        Double.isNaN(d3);
        int i6 = (int) (d3 / 2.5d);
        TextClock textClock = this.x3;
        if (textClock != null) {
            textClock.setTextSize(i6);
            this.x3.setFormat24Hour(this.y4.getString(X(R.string.Key_ClockOptions), d.a.a.a.a(3269076803098181925L)).replace(d.a.a.a.a(3269076794508247333L), d.a.a.a.a(3269076768738443557L)));
            this.x3.setFormat12Hour(this.y4.getString(X(R.string.Key_ClockOptions), d.a.a.a.a(3269076777328378149L)) + d.a.a.a.a(3269077833890332965L));
        }
        G2(this.v3, i6);
        G2(this.w3, i6);
        G2(this.F2, i6);
        G2(this.O2, i2);
        G2(this.L2, i2);
        G2(this.J2, i2);
        G2(this.m3, i2);
        G2(this.j3, i3);
        G2(this.h3, i3);
        G2(this.q3, i3);
        G2(this.e3, i3);
        G2(this.t3, i3);
        G2(this.I2, i3);
        G2(this.P2, i3);
        G2(this.M2, i3);
        G2(this.K2, i3);
        G2(this.n3, i3);
        G2(this.l3, i3);
        G2(this.i3, i3);
        G2(this.p3, i3);
        int i7 = com.e39.ak.e39ibus.app.o1.T0;
        if (i7 == 2 || i7 == 3) {
            int i8 = i3 - 4;
            G2(this.p3, i8);
            G2(this.r3, i8);
            G2(this.q3, i8);
        }
        G2(this.f3, i3);
        G2(this.u3, i3);
        G2(this.H2, i3);
        G2(this.Q2, i3);
        G2(this.N2, i3);
        G2(this.o3, i3);
        G2(this.j4, i4);
    }

    void n2() {
        if (Long.parseLong(this.y4.getString(X(R.string.Key_Cons1LastReset), d.a.a.a.a(3269093025189658917L))) == 0) {
            this.y4.edit().putString(X(R.string.Key_Cons1LastReset), String.valueOf(System.currentTimeMillis())).apply();
        }
        if (Long.parseLong(this.y4.getString(X(R.string.Key_Cons2LastReset), d.a.a.a.a(3269093033779593509L))) == 0) {
            this.y4.edit().putString(X(R.string.Key_Cons2LastReset), String.valueOf(System.currentTimeMillis())).apply();
        }
        if (Long.parseLong(this.y4.getString(X(R.string.Key_AVGLastReset), d.a.a.a.a(3269093008009789733L))) == 0) {
            this.y4.edit().putString(X(R.string.Key_AVGLastReset), String.valueOf(System.currentTimeMillis())).apply();
        }
        if (this.y4.getBoolean(X(R.string.Key_AutomaticCons1Reset), false)) {
            if (Long.parseLong(this.y4.getString(X(R.string.Key_Cons1LastReset) + d.a.a.a.a(3269093016599724325L), d.a.a.a.a(3269092977945018661L))) + 1800000 <= System.currentTimeMillis()) {
                o2(false);
            }
        }
        if (this.y4.getBoolean(X(R.string.Key_AutomaticCons2Reset), false)) {
            if (Long.parseLong(this.y4.getString(X(R.string.Key_Cons2LastReset) + d.a.a.a.a(3269092952175214885L), d.a.a.a.a(3269092930700378405L))) + 1800000 <= System.currentTimeMillis()) {
                q2(false);
            }
        }
        if (this.y4.getBoolean(X(R.string.Key_AutomaticAVGReset), false)) {
            if (Long.parseLong(this.y4.getString(X(R.string.Key_AVGLastReset) + d.a.a.a.a(3269092904930574629L), d.a.a.a.a(3269092866275868965L))) + 1800000 <= System.currentTimeMillis()) {
                l2(false);
            }
        }
    }

    void o2(boolean z2) {
        try {
            this.y4.edit().putString(this.z4.getString(R.string.Key_Cons1LastReset), String.valueOf(System.currentTimeMillis())).apply();
            this.y4.edit().putString(this.z4.getString(R.string.Key_Cons1DrivTime), d.a.a.a.a(3269089700884971813L)).apply();
            this.y4.edit().putInt(this.z4.getString(R.string.Key_Cons1DrivDistance), 0).apply();
            this.y4.edit().putInt(this.z4.getString(R.string.Key_Cons1UsedFuel), 0).apply();
            ArrayList arrayList = new ArrayList(Arrays.asList(this.y4.getString(this.z4.getString(R.string.Key_ConsumptionMonitor) + String.valueOf(1), d.a.a.a.a(3269089675115168037L)).split(d.a.a.a.a(3269089670820200741L))));
            ArrayList arrayList2 = new ArrayList(Arrays.asList(this.y4.getString(this.z4.getString(R.string.Key_ConsumptionMonitorTimes) + String.valueOf(1), d.a.a.a.a(3269089679410135333L)).split(d.a.a.a.a(3269089657935298853L))));
            Log.i(d.a.a.a.a(3269089666525233445L), arrayList.toString() + d.a.a.a.a(3269089572035952933L) + arrayList2.toString() + d.a.a.a.a(3269089580625887525L) + this.y4.getString(d.a.a.a.a(3269089537676214565L), d.a.a.a.a(3269089451776868645L)));
            arrayList.add(this.y4.getString(d.a.a.a.a(3269089434596999461L), d.a.a.a.a(3269088249186025765L)));
            arrayList2.add(String.valueOf(System.currentTimeMillis()));
            while (arrayList.size() > 29) {
                arrayList.remove(0);
                arrayList2.remove(0);
            }
            Log.i(d.a.a.a.a(3269088232006156581L), arrayList.toString() + d.a.a.a.a(3269088201941385509L) + arrayList2.toString());
            String strJoin = TextUtils.join(d.a.a.a.a(3269088176171581733L), arrayList);
            String strJoin2 = TextUtils.join(d.a.a.a.a(3269088184761516325L), arrayList2);
            this.y4.edit().putString(this.z4.getString(R.string.Key_ConsumptionMonitor) + String.valueOf(1), strJoin).apply();
            this.y4.edit().putString(this.z4.getString(R.string.Key_ConsumptionMonitorTimes) + String.valueOf(1), strJoin2).apply();
            if (D0) {
                new Thread(new s1()).start();
            } else {
                UsbService.w(com.e39.ak.e39ibus.app.o1.f1(), true);
            }
            if (z2) {
                T2(this.z4.getResources().getString(R.string.ResetCons1));
            }
        } catch (Exception e3) {
            e3.printStackTrace();
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        try {
            int id = view.getId();
            if (id != R.id.dspbutton) {
                switch (id) {
                    case R.id.button1 /* 2131296520 */:
                        o2(true);
                        break;
                    case R.id.button2 /* 2131296521 */:
                        q2(true);
                        break;
                    case R.id.button3 /* 2131296522 */:
                        l2(true);
                        break;
                }
            } else {
                new Thread(new e1()).start();
                T2(X(R.string.DSPStartsend));
            }
        } catch (Error | Exception unused) {
        }
    }

    void p2(long j2) {
        Timer timer = this.O1;
        if (timer != null) {
            timer.cancel();
            this.O1.purge();
            this.O1 = null;
        }
        this.O1 = new Timer();
        x1 x1Var = new x1();
        this.P1 = x1Var;
        this.O1.scheduleAtFixedRate(x1Var, j2, j2);
    }

    void q2(boolean z2) {
        try {
            this.y4.edit().putString(this.z4.getString(R.string.Key_Cons2LastReset), String.valueOf(System.currentTimeMillis())).apply();
            this.y4.edit().putString(this.z4.getString(R.string.Key_Cons2DrivTime), d.a.a.a.a(3269088158991712549L)).apply();
            this.y4.edit().putInt(this.z4.getString(R.string.Key_Cons2DrivDistance), 0).apply();
            this.y4.edit().putInt(this.z4.getString(R.string.Key_Cons2UsedFuel), 0).apply();
            ArrayList arrayList = new ArrayList(Arrays.asList(this.y4.getString(this.z4.getString(R.string.Key_ConsumptionMonitor) + String.valueOf(2), d.a.a.a.a(3269088167581647141L)).split(d.a.a.a.a(3269088146106810661L))));
            ArrayList arrayList2 = new ArrayList(Arrays.asList(this.y4.getString(this.z4.getString(R.string.Key_ConsumptionMonitorTimes) + String.valueOf(2), d.a.a.a.a(3269088154696745253L)).split(d.a.a.a.a(3269088150401777957L))));
            Log.i(d.a.a.a.a(3269088124631974181L), arrayList.toString() + d.a.a.a.a(3269088064502432037L) + arrayList2.toString() + d.a.a.a.a(3269088038732628261L) + this.y4.getString(d.a.a.a.a(3269088030142693669L), d.a.a.a.a(3269087944243347749L)));
            arrayList.add(this.y4.getString(d.a.a.a.a(3269087927063478565L), d.a.a.a.a(3269087841164132645L)));
            arrayList2.add(String.valueOf(System.currentTimeMillis()));
            while (arrayList.size() > 29) {
                arrayList.remove(0);
                arrayList2.remove(0);
            }
            Log.i(d.a.a.a.a(3269087823984263461L), arrayList.toString() + d.a.a.a.a(3269087776739623205L) + arrayList2.toString());
            String strJoin = TextUtils.join(d.a.a.a.a(3269088850481447205L), arrayList);
            String strJoin2 = TextUtils.join(d.a.a.a.a(3269088859071381797L), arrayList2);
            this.y4.edit().putString(this.z4.getString(R.string.Key_ConsumptionMonitor) + String.valueOf(2), strJoin).apply();
            this.y4.edit().putString(this.z4.getString(R.string.Key_ConsumptionMonitorTimes) + String.valueOf(2), strJoin2).apply();
            if (D0) {
                new Thread(new t1()).start();
            } else {
                UsbService.w(com.e39.ak.e39ibus.app.o1.g1(), true);
            }
            if (z2) {
                T2(this.z4.getResources().getString(R.string.ResetCons2));
            }
        } catch (Exception e3) {
            e3.printStackTrace();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.fragment.app.Fragment
    public void r0(Activity activity) {
        super.r0(activity);
        try {
            this.R4 = (e2) activity;
        } catch (Exception unused) {
            throw new ClassCastException(activity.toString() + d.a.a.a.a(3269081488907501861L));
        }
    }

    void r2(long j2) {
        Timer timer = this.Q1;
        if (timer != null) {
            timer.cancel();
            this.Q1.purge();
            this.Q1 = null;
        }
        this.Q1 = new Timer();
        z1 z1Var = new z1();
        this.R1 = z1Var;
        this.Q1.scheduleAtFixedRate(z1Var, j2, j2);
    }

    public void t2() {
        NotificationChannel notificationChannel = new NotificationChannel(d.a.a.a.a(3269089129654321445L), this.x4, 4);
        notificationChannel.enableLights(true);
        notificationChannel.setLightColor(v().getColor(R.color.color_amber));
        notificationChannel.enableVibration(true);
        notificationChannel.setVibrationPattern(new long[]{100, 200, 300, 400, 500, 400, 300, 200, 400});
        ((NotificationManager) v().getSystemService(d.a.a.a.a(3269089090999615781L))).createNotificationChannel(notificationChannel);
    }

    public void u2() {
        Timer timer = this.O1;
        if (timer != null) {
            timer.cancel();
            this.O1.purge();
            this.O1 = null;
        }
        Log.i(d.a.a.a.a(3269091096749343013L), d.a.a.a.a(3269092157606265125L));
        this.P1 = null;
    }

    public void v2() {
        Timer timer = this.Q1;
        if (timer != null) {
            timer.cancel();
            this.Q1.purge();
            this.Q1 = null;
        }
        Log.i(d.a.a.a.a(3269092024462278949L), d.a.a.a.a(3269091985807573285L));
        this.R1 = null;
    }

    @Override // androidx.fragment.app.Fragment
    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate;
        Log.i(d.a.a.a.a(3269078267682029861L), d.a.a.a.a(3269078211847455013L));
        this.j2.clear();
        this.y4 = PreferenceManager.getDefaultSharedPreferences(o());
        this.z4 = o().getApplicationContext();
        this.N4 = new com.e39.ak.e39ibus.app.j1();
        if (this.c2 == null) {
            this.c2 = new v2(v());
        }
        AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
        this.i2 = alphaAnimation;
        alphaAnimation.setDuration(500L);
        this.i2.setStartOffset(20L);
        this.i2.setRepeatMode(2);
        this.i2.setRepeatCount(-1);
        try {
            this.O4 = new com.e39.ak.e39ibus.app.g1();
        } catch (IOException | KeyStoreException | NoSuchAlgorithmException | CertificateException e3) {
            e3.printStackTrace();
        }
        if (com.e39.ak.e39ibus.app.l1.a(com.e39.ak.e39ibus.app.a1.b(o()))) {
            this.g2 = true;
        }
        if (o().getResources().getConfiguration().orientation == 1) {
            com.e39.ak.e39ibus.app.o1.T0 = 4;
        }
        this.u4 = new com.e39.ak.e39ibus.app.e1(v());
        if (Build.VERSION.SDK_INT >= 24) {
            if (o().isInMultiWindowMode()) {
                com.e39.ak.e39ibus.app.o1.T0 = 4;
            }
            if (o().isInPictureInPictureMode()) {
                com.e39.ak.e39ibus.app.o1.T0 = 6;
            }
        }
        this.i4 = false;
        Log.i(d.a.a.a.a(3269078177487716645L), d.a.a.a.a(3269078138833010981L) + com.e39.ak.e39ibus.app.o1.T0);
        switch (com.e39.ak.e39ibus.app.o1.T0) {
            case 0:
                viewInflate = layoutInflater.inflate(R.layout.fragment_high_bc, viewGroup, false);
                break;
            case 1:
                viewInflate = layoutInflater.inflate(R.layout.fragment_low_bc2, viewGroup, false);
                break;
            case 2:
                viewInflate = layoutInflater.inflate(R.layout.fragment_high_bc_old, viewGroup, false);
                break;
            case 3:
                viewInflate = layoutInflater.inflate(R.layout.fragment_low_bc, viewGroup, false);
                break;
            case 4:
                viewInflate = layoutInflater.inflate(R.layout.splitscreen, viewGroup, false);
                break;
            case 5:
                Display defaultDisplay = o().getWindowManager().getDefaultDisplay();
                Point point = new Point();
                defaultDisplay.getSize(point);
                int i2 = point.y;
                viewInflate = layoutInflater.inflate(R.layout.fragment_high_bc_wide, viewGroup, false);
                this.i4 = true;
                float f3 = this.y4.getFloat(d.a.a.a.a(3269078104473272613L), 3.0f);
                RelativeLayout relativeLayout = (RelativeLayout) viewInflate.findViewById(R.id.doorLayout);
                if (relativeLayout != null) {
                    RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-1, (int) (i2 / f3));
                    layoutParams.addRule(13, -1);
                    relativeLayout.setLayoutParams(layoutParams);
                }
                break;
            case 6:
                viewInflate = layoutInflater.inflate(R.layout.ibusapp_widget2, viewGroup, false);
                break;
            default:
                viewInflate = layoutInflater.inflate(R.layout.fragment_high_bc, viewGroup, false);
                break;
        }
        if (com.e39.ak.e39ibus.app.o1.T0 == 6) {
            GridView gridView = (GridView) viewInflate.findViewById(R.id.gridview);
            Context applicationContext = o().getApplicationContext();
            gridView.setAdapter((ListAdapter) new ArrayAdapter(o(), R.layout.griditem, R.id.text, new String[]{applicationContext.getString(R.string.Range), applicationContext.getString(R.string.Outdoor_Temperature)}));
        }
        if (Objects.equals(MainActivity.x, d.a.a.a.a(3269078005689024805L))) {
            viewInflate.setBackgroundColor(R().getColor(R.color.lightgrey));
        } else {
            viewInflate.setBackgroundColor(R().getColor(R.color.black));
        }
        new com.e39.ak.e39ibus.app.p028.i(v(), o());
        W0 = new com.e39.ak.e39ibus.app.b2();
        b2(viewInflate);
        try {
            this.k4 = false;
            try {
                FileInputStream fileInputStreamOpenFileInput = this.z4.openFileInput(d.a.a.a.a(3269077997099090213L));
                Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(fileInputStreamOpenFileInput);
                fileInputStreamOpenFileInput.close();
                ImageView imageView = new ImageView(v());
                imageView.setImageDrawable(new BitmapDrawable(R(), bitmapDecodeStream));
                imageView.setLayoutParams(new ViewGroup.LayoutParams(-1, -1));
                imageView.setAlpha((100 - this.y4.getInt(X(R.string.Key_BackgroundImageTransparency), 0)) / 100.0f);
                ((ViewGroup) viewInflate).addView(imageView, 0);
                this.k4 = true;
            } catch (Exception unused) {
                Log.i(d.a.a.a.a(3269077949854449957L), d.a.a.a.a(3269077894019875109L));
            }
            Log.i(d.a.a.a.a(3269078864682484005L), d.a.a.a.a(3269078826027778341L) + this.y4.getInt(X(R.string.Key_BackgroundColor), 0));
            viewInflate.setBackgroundColor(this.y4.getInt(X(R.string.Key_BackgroundColor), 0));
            if ((this.y4.getInt(X(R.string.Key_BackgroundColor), 0) != 0 && this.y4.getInt(X(R.string.Key_BackgroundColor), 0) != -16777216) || this.k4) {
                this.k4 = true;
            }
        } catch (Exception e4) {
            e4.printStackTrace();
        }
        ImageView imageView2 = (ImageView) viewInflate.findViewById(R.id.Open_Doors);
        if (imageView2 != null) {
            imageView2.setOnLongClickListener(new p(viewInflate));
            imageView2.setOnClickListener(new q(viewInflate));
            S2(viewInflate);
        }
        try {
            ((MainActivity) o()).J().y(d.a.a.a.a(3269078770193203493L));
        } catch (NullPointerException e5) {
            e5.printStackTrace();
        }
        this.m2 = true;
        if (!this.D4) {
            n2();
            this.D4 = true;
        }
        Log.e(d.a.a.a.a(3269078748718367013L), String.valueOf(com.e39.ak.e39ibus.app.o1.T0));
        this.f2 = new com.e39.ak.e39ibus.app.s0();
        if (Build.VERSION.SDK_INT >= 26) {
            t2();
        }
        return viewInflate;
    }
}
