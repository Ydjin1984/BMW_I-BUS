package com.e39.ak.e39ibus.app.t1;

import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.preference.PreferenceManager;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.TableLayout;
import android.widget.TableRow;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import com.e39.ak.e39ibus.app.ListFileActivity;
import com.e39.ak.e39ibus.app.MainActivity;
import com.e39.ak.e39ibus.app.PrefsFragment;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.UsbService;
import com.e39.ak.e39ibus.app.b3;
import com.e39.ak.e39ibus.app.c1;
import com.e39.ak.e39ibus.app.e1;
import com.e39.ak.e39ibus.app.o1;
import com.e39.ak.e39ibus.app.x2;
import java.io.File;
import java.util.ArrayList;

/* JADX INFO: compiled from: V7StatusFragment.java */
/* JADX INFO: loaded from: classes.dex */
public class d extends Fragment {
    SharedPreferences A0;
    Bundle F0;
    TextView q0;
    TableLayout s0;
    Button t0;
    Button u0;
    Button v0;
    Button w0;
    Button x0;
    Button y0;
    e1 z0;
    public static final String h0 = "com.e39.ak.e39ibus.app.V7_INFO";
    public static final String i0 = "V7_STATUS";
    public static final String j0 = "V7_COUNTER_STATUS";
    public static final String k0 = "V7_VERSION";
    public static final String l0 = "V7_CHLH_ACTIVE_TIMES";
    public static final String m0 = "V7_CHLH";
    public static final String n0 = "V7_CC";
    public static final String o0 = "V7_DD";
    public static final String p0 = "V7_LD";
    public static boolean c0 = false;
    public static boolean d0 = false;
    public static boolean e0 = false;
    public static boolean f0 = false;
    public static int g0 = 0;
    int r0 = 12;
    int B0 = 0;
    ArrayList<String> C0 = new ArrayList<>();
    boolean D0 = true;
    boolean E0 = true;
    BroadcastReceiver G0 = new C0158d();

    /* JADX INFO: compiled from: V7StatusFragment.java */
    class a implements View.OnClickListener {

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.t1.d$a$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: V7StatusFragment.java */
        class RunnableC0157a implements Runnable {
            RunnableC0157a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                d.this.V1();
            }
        }

        a() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (UsbService.u) {
                new Thread(new RunnableC0157a()).start();
            }
        }
    }

    /* JADX INFO: compiled from: V7StatusFragment.java */
    class b implements View.OnClickListener {
        b() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (UsbService.w) {
                d.this.T1();
            }
        }
    }

    /* JADX INFO: compiled from: V7StatusFragment.java */
    class c implements Runnable {
        c() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                synchronized (this) {
                    wait(100L);
                    if (d.this.f0()) {
                        d.this.V1();
                        if (d.this.f0()) {
                            d dVar = d.this;
                            if (dVar.A0.getBoolean(dVar.X(R.string.Key_DaytimeCalculationActive), false)) {
                                wait(100L);
                                com.e39.ak.e39ibus.app.t1.c.G(Double.parseDouble(d.this.A0.getString("GPSLongitude", "0")), Double.parseDouble(d.this.A0.getString("GPSLatitude", "0")));
                            }
                        }
                        wait(100L);
                        com.e39.ak.e39ibus.app.t1.c.z();
                    }
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.t1.d$d, reason: collision with other inner class name */
    /* JADX INFO: compiled from: V7StatusFragment.java */
    class C0158d extends BroadcastReceiver {
        C0158d() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            try {
                if (intent.getAction().equals("com.e39.ak.e39ibus.app.V7_INFO")) {
                    if (intent.hasExtra("V7_STATUS")) {
                        d.this.s0.removeAllViews();
                        d.e0 = false;
                        Bundle bundleExtra = intent.getBundleExtra("V7_STATUS");
                        d dVar = d.this;
                        if (dVar.F0 == null) {
                            dVar.F0 = bundleExtra;
                        } else {
                            for (String str : bundleExtra.keySet()) {
                                d.this.F0.putString(str, String.valueOf(bundleExtra.get(str)));
                            }
                        }
                        if (com.e39.ak.e39ibus.app.t1.c.f6087f) {
                            d dVar2 = d.this;
                            dVar2.q0.setText(dVar2.X(R.string.ModuleNotRegistered));
                        }
                        d.this.F0.putInt("App Checksum Errors", d.this.A0.getInt("Checksum Errors", 0));
                        d.this.F0.putInt("App Timeout Errors", d.this.A0.getInt("Telegram Errors", 0));
                        String[] strArr = {"Module Time", "Radio Time", "Temperature", "Serial number", "Firmware Version", "IBUS Status", "Last Remote Status", "IBUS Lost Telegrams", "IBUS Free Timeouts", "IBUS Timeout Count", "IBUS Checksum Errors", "USB Checksum Errors", "USB Timeout Count", "Counter 1", "Counter 2", "Counter 3", "Counter 4", "App Timeout Errors", "App Checksum Errors"};
                        TableRow[] tableRowArr = new TableRow[19];
                        for (String str2 : d.this.F0.keySet()) {
                            TableRow tableRow = new TableRow(d.this.v());
                            TextView textView = new TextView(d.this.v());
                            TextView textView2 = new TextView(d.this.v());
                            textView.setText(str2);
                            textView.setTextSize(d.this.r0);
                            textView2.setText(String.valueOf(d.this.F0.get(str2)));
                            textView2.setTextSize(d.this.r0);
                            textView2.setTextAlignment(6);
                            textView2.setPadding(20, 0, 0, 0);
                            tableRow.addView(textView);
                            tableRow.addView(textView2);
                            for (int i2 = 0; i2 < 19; i2++) {
                                if (str2.equals(strArr[i2])) {
                                    tableRowArr[i2] = tableRow;
                                    break;
                                }
                            }
                        }
                        for (int i3 = 0; i3 < 19; i3++) {
                            d.this.s0.addView(tableRowArr[i3]);
                        }
                    }
                    if (intent.hasExtra("V7_COUNTER_STATUS")) {
                        d.this.s0.removeAllViews();
                        d.e0 = false;
                        Bundle bundleExtra2 = intent.getBundleExtra("V7_COUNTER_STATUS");
                        for (String str3 : bundleExtra2.keySet()) {
                            d.this.F0.putString(str3, String.valueOf(bundleExtra2.get(str3)));
                        }
                        d.this.F0.putInt("App Checksum Errors", d.this.A0.getInt("Checksum Errors", 0));
                        d.this.F0.putInt("App Timeout Errors", d.this.A0.getInt("Telegram Errors", 0));
                        String[] strArr2 = {"Module Time", "Radio Time", "Temperature", "Serial number", "Firmware Version", "IBUS Status", "Last Remote Status", "IBUS Lost Telegrams", "IBUS Free Timeouts", "IBUS Timeout Count", "IBUS Checksum Errors", "USB Checksum Errors", "USB Timeout Count", "Counter 1", "Counter 2", "Counter 3", "Counter 4", "App Timeout Errors", "App Checksum Errors"};
                        TableRow[] tableRowArr2 = new TableRow[19];
                        for (String str4 : d.this.F0.keySet()) {
                            TableRow tableRow2 = new TableRow(d.this.v());
                            TextView textView3 = new TextView(d.this.v());
                            TextView textView4 = new TextView(d.this.v());
                            textView3.setText(str4);
                            textView3.setTextSize(d.this.r0);
                            textView4.setText(String.valueOf(d.this.F0.get(str4)));
                            textView4.setTextSize(d.this.r0);
                            textView4.setTextAlignment(6);
                            textView4.setPadding(20, 0, 0, 0);
                            tableRow2.addView(textView3);
                            tableRow2.addView(textView4);
                            for (int i4 = 0; i4 < 19; i4++) {
                                if (str4.equals(strArr2[i4])) {
                                    tableRowArr2[i4] = tableRow2;
                                    break;
                                }
                            }
                        }
                        for (int i5 = 0; i5 < 19; i5++) {
                            d.this.s0.addView(tableRowArr2[i5]);
                        }
                    }
                    if (intent.hasExtra("V7_VERSION")) {
                        d.this.q0.setText("Version: " + intent.getStringExtra("V7_VERSION"));
                    }
                    if (intent.hasExtra("V7_CHLH_ACTIVE_TIMES")) {
                        d dVar3 = d.this;
                        if (dVar3.A0.getBoolean(dVar3.X(R.string.Key_CHLHAlwaysOn), false)) {
                            d dVar4 = d.this;
                            dVar4.q0.setText(dVar4.X(R.string.CHLHAlwaysOn));
                            d dVar5 = d.this;
                            dVar5.z0.c(dVar5.X(R.string.CHLHAlwaysOn));
                        } else {
                            d dVar6 = d.this;
                            if (dVar6.A0.getBoolean(dVar6.X(R.string.Key_CHLHAlwaysOff), false)) {
                                d dVar7 = d.this;
                                dVar7.q0.setText(dVar7.X(R.string.CHLHAlwaysOff));
                                d dVar8 = d.this;
                                dVar8.z0.c(dVar8.X(R.string.CHLHAlwaysOff));
                            } else {
                                StringBuilder sb = new StringBuilder();
                                Bundle bundleExtra3 = intent.getBundleExtra("V7_CHLH_ACTIVE_TIMES");
                                for (String str5 : bundleExtra3.keySet()) {
                                    sb.append(str5);
                                    sb.append(" ");
                                    sb.append(bundleExtra3.get(str5));
                                    sb.append("\n");
                                }
                                d.this.q0.setText(sb.toString());
                            }
                        }
                    }
                    if (intent.hasExtra("V7_CHLH")) {
                        Bundle bundleExtra4 = intent.getBundleExtra("V7_CHLH");
                        TableRow tableRow3 = new TableRow(d.this.v());
                        TextView textView5 = new TextView(d.this.v());
                        TextView textView6 = new TextView(d.this.v());
                        TextView textView7 = new TextView(d.this.v());
                        textView5.setText("Sequence " + String.valueOf(d.this.B0));
                        textView5.setTextSize((float) d.this.r0);
                        textView6.setText(bundleExtra4.getString("Timer"));
                        textView6.setTextSize((float) d.this.r0);
                        textView6.setPadding(20, 0, 0, 0);
                        textView7.setText(bundleExtra4.getString("Bytes"));
                        textView7.setTextSize(d.this.r0);
                        textView7.setPadding(20, 0, 0, 0);
                        textView6.setTextAlignment(6);
                        textView7.setTextAlignment(6);
                        tableRow3.addView(textView5);
                        tableRow3.addView(textView6);
                        tableRow3.addView(textView7);
                        d.this.s0.addView(tableRow3);
                    }
                    if (intent.hasExtra("V7_CC")) {
                        d.this.s0.removeAllViews();
                        TableRow tableRow4 = new TableRow(d.this.v());
                        TextView textView8 = new TextView(d.this.v());
                        TextView textView9 = new TextView(d.this.v());
                        textView8.setText("Car Config");
                        textView9.setText(intent.getStringExtra("V7_CC"));
                        textView9.setTextAlignment(6);
                        textView9.setPadding(20, 0, 0, 0);
                        tableRow4.addView(textView8);
                        tableRow4.addView(textView9);
                        d.this.s0.addView(tableRow4);
                        d.this.q0.setText("Info");
                    }
                    if (intent.hasExtra("V7_DD")) {
                        TableRow tableRow5 = new TableRow(d.this.v());
                        TextView textView10 = new TextView(d.this.v());
                        TextView textView11 = new TextView(d.this.v());
                        textView10.setText("Daytime Data");
                        textView11.setText(intent.getStringExtra("V7_DD"));
                        textView11.setTextAlignment(6);
                        textView11.setPadding(20, 0, 0, 0);
                        tableRow5.addView(textView10);
                        tableRow5.addView(textView11);
                        d.this.s0.addView(tableRow5);
                    }
                    if (intent.hasExtra("V7_LD")) {
                        TableRow tableRow6 = new TableRow(d.this.v());
                        TextView textView12 = new TextView(d.this.v());
                        TextView textView13 = new TextView(d.this.v());
                        textView12.setText("Light Data");
                        textView13.setText(intent.getStringExtra("V7_LD"));
                        textView13.setTextAlignment(6);
                        textView13.setPadding(20, 0, 0, 0);
                        tableRow6.addView(textView12);
                        tableRow6.addView(textView13);
                        d.this.s0.addView(tableRow6);
                    }
                    if (intent.hasExtra("Timer") && intent.hasExtra("TimerData")) {
                        TableRow tableRow7 = new TableRow(d.this.v());
                        TextView textView14 = new TextView(d.this.v());
                        TextView textView15 = new TextView(d.this.v());
                        textView14.setText("Timer " + intent.getIntExtra("Timer", 1));
                        textView15.setText(intent.getStringExtra("TimerData"));
                        textView15.setTextAlignment(6);
                        textView15.setPadding(20, 0, 0, 0);
                        tableRow7.addView(textView14);
                        tableRow7.addView(textView15);
                        d.this.s0.addView(tableRow7);
                    }
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: V7StatusFragment.java */
    class e implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ArrayAdapter f6096b;

        e(ArrayAdapter arrayAdapter) {
            this.f6096b = arrayAdapter;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            String str = (String) this.f6096b.getItem(i2);
            Intent intent = new Intent(d.this.o(), (Class<?>) ListFileActivity.class);
            intent.putExtra("path", str);
            intent.putExtra("FlashFile", true);
            d.this.Q1(intent, 1);
        }
    }

    /* JADX INFO: compiled from: V7StatusFragment.java */
    class f implements Runnable {
        f() {
        }

        @Override // java.lang.Runnable
        public void run() {
            d.this.Y1();
        }
    }

    /* JADX INFO: compiled from: V7StatusFragment.java */
    class g implements Runnable {
        g() {
        }

        @Override // java.lang.Runnable
        public void run() {
            d.this.X1();
        }
    }

    /* JADX INFO: compiled from: V7StatusFragment.java */
    class h implements DialogInterface.OnClickListener {
        h() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
            d.this.T1();
        }
    }

    /* JADX INFO: compiled from: V7StatusFragment.java */
    class i implements DialogInterface.OnClickListener {
        i() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
            com.e39.ak.e39ibus.app.t1.c.f6084c = "7.1.0.50";
            new com.e39.ak.e39ibus.app.p028.e(d.this.o(), d.this.o()).n();
        }
    }

    /* JADX INFO: compiled from: V7StatusFragment.java */
    class j implements DialogInterface.OnClickListener {
        j() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: V7StatusFragment.java */
    class k implements DialogInterface.OnClickListener {
        k() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            String strA = "";
            if (!o1.S0.equals("de")) {
                strA = "_en";
            }
            d.this.O1(new Intent("android.intent.action.VIEW", Uri.parse("https://ibus-app.de/contact" + strA)));
        }
    }

    /* JADX INFO: compiled from: V7StatusFragment.java */
    class l implements View.OnLongClickListener {

        /* JADX INFO: compiled from: V7StatusFragment.java */
        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                d.e0 = true;
                com.e39.ak.e39ibus.app.t1.c.h();
                d.this.A0.edit().putInt("Telegram Errors", 0).apply();
                d.this.A0.edit().putInt("Checksum Errors", 0).apply();
                try {
                    Thread.sleep(100L);
                } catch (InterruptedException e2) {
                    e2.printStackTrace();
                }
                if (d.e0) {
                    d dVar = d.this;
                    dVar.z0.c(dVar.X(R.string.StatusResetFailed));
                } else {
                    d dVar2 = d.this;
                    dVar2.z0.c(dVar2.X(R.string.StatusResetSuccess));
                }
                d.e0 = false;
            }
        }

        l() {
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            new Thread(new a()).start();
            return true;
        }
    }

    /* JADX INFO: compiled from: V7StatusFragment.java */
    class m implements DialogInterface.OnClickListener {
        m() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: V7StatusFragment.java */
    class n implements View.OnClickListener {

        /* JADX INFO: compiled from: V7StatusFragment.java */
        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                d.d0 = false;
                d.e0 = true;
                com.e39.ak.e39ibus.app.t1.c.z();
                try {
                    Thread.sleep(100L);
                } catch (InterruptedException e2) {
                    e2.printStackTrace();
                }
                if (d.e0) {
                    d dVar = d.this;
                    dVar.z0.c(dVar.X(R.string.TimeReadFailed));
                } else {
                    d dVar2 = d.this;
                    dVar2.z0.c(dVar2.X(R.string.TimeReadSuccess));
                }
                d.e0 = false;
            }
        }

        n() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            new Thread(new a()).start();
        }
    }

    /* JADX INFO: compiled from: V7StatusFragment.java */
    class o implements View.OnLongClickListener {

        /* JADX INFO: compiled from: V7StatusFragment.java */
        class a implements Runnable {

            /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.t1.d$o$a$a, reason: collision with other inner class name */
            /* JADX INFO: compiled from: V7StatusFragment.java */
            class RunnableC0159a implements Runnable {
                RunnableC0159a() {
                }

                @Override // java.lang.Runnable
                public void run() {
                    d.this.s0.removeAllViews();
                    TextView textView = new TextView(d.this.v());
                    textView.setText("Coming Home");
                    d.this.s0.addView(textView);
                }
            }

            /* JADX INFO: compiled from: V7StatusFragment.java */
            class b implements Runnable {
                b() {
                }

                @Override // java.lang.Runnable
                public void run() {
                    TextView textView = new TextView(d.this.v());
                    textView.setText("Leaving Home");
                    d.this.s0.addView(textView);
                }
            }

            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                int i2;
                d.g0 = 0;
                d.this.C0.clear();
                d dVar = d.this;
                dVar.B0 = 0;
                dVar.D0 = true;
                if (dVar.f0() && d.this.o() != null) {
                    d.this.o().runOnUiThread(new RunnableC0159a());
                }
                Log.e("Sequence before", "" + d.this.B0);
                for (int i3 = 0; i3 < 80; i3++) {
                    d.this.B0 = i3;
                    d.g0 = 0;
                    Log.e("V7CHLH", "seq " + i3);
                    com.e39.ak.e39ibus.app.t1.c.B(16, i3);
                    long jCurrentTimeMillis = System.currentTimeMillis();
                    int i4 = 0;
                    while (d.g0 == 0 && i4 < 3) {
                        if (jCurrentTimeMillis + 100 < System.currentTimeMillis()) {
                            Log.i("V7CHLH", "read CH again " + i4);
                            com.e39.ak.e39ibus.app.t1.c.B(16, i3);
                            jCurrentTimeMillis = System.currentTimeMillis();
                            i4++;
                        }
                    }
                    Log.e("V7CHLH", "seq" + d.this.B0 + " time " + (System.currentTimeMillis() - jCurrentTimeMillis));
                    int i5 = d.g0;
                    if (i5 == 0) {
                        d dVar2 = d.this;
                        dVar2.z0.c(dVar2.X(R.string.SequenceCHReadFailed));
                        break;
                    } else {
                        if (i5 == 65535) {
                            break;
                        }
                    }
                }
                d dVar3 = d.this;
                dVar3.B0 = 0;
                if (d.g0 == 65535) {
                    if (dVar3.f0() && d.this.o() != null) {
                        d.this.o().runOnUiThread(new b());
                    }
                    d.this.D0 = false;
                    d.g0 = 0;
                    for (int i6 = 0; i6 < 80; i6++) {
                        d.this.B0 = i6;
                        d.g0 = 0;
                        com.e39.ak.e39ibus.app.t1.c.B(32, i6);
                        long jCurrentTimeMillis2 = System.currentTimeMillis();
                        int i7 = 0;
                        while (true) {
                            i2 = d.g0;
                            if (i2 != 0 || i7 >= 3) {
                                break;
                            }
                            if (jCurrentTimeMillis2 + 100 < System.currentTimeMillis()) {
                                Log.i("V7CHLH", "read LH again " + i7);
                                com.e39.ak.e39ibus.app.t1.c.B(32, i6);
                                jCurrentTimeMillis2 = System.currentTimeMillis();
                                i7++;
                            }
                        }
                        if (i2 == 0) {
                            d dVar4 = d.this;
                            dVar4.z0.c(dVar4.X(R.string.SequenceLHReadFailed));
                            break;
                        } else {
                            if (i2 == 65535) {
                                d dVar5 = d.this;
                                dVar5.z0.c(dVar5.X(R.string.SequenceReadSuccess));
                                break;
                            }
                        }
                    }
                }
                d dVar6 = d.this;
                dVar6.D0 = true;
                dVar6.B0 = 0;
                d.g0 = 0;
            }
        }

        o() {
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            new Thread(new a()).start();
            return true;
        }
    }

    /* JADX INFO: compiled from: V7StatusFragment.java */
    class p implements View.OnClickListener {

        /* JADX INFO: compiled from: V7StatusFragment.java */
        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                try {
                    synchronized (this) {
                        try {
                            d.d0 = true;
                            d.e0 = true;
                            com.e39.ak.e39ibus.app.t1.c.z();
                            wait(50L);
                            com.e39.ak.e39ibus.app.t1.c.p();
                            wait(50L);
                            com.e39.ak.e39ibus.app.t1.c.t();
                            wait(50L);
                            for (int i2 = 0; i2 < 8; i2++) {
                                com.e39.ak.e39ibus.app.t1.c.A(i2);
                                try {
                                    Thread.sleep(50L);
                                } catch (InterruptedException e2) {
                                    e2.printStackTrace();
                                }
                            }
                            if (d.e0) {
                                d dVar = d.this;
                                dVar.z0.c(dVar.X(R.string.InfoReadFailed));
                            } else {
                                d dVar2 = d.this;
                                dVar2.z0.c(dVar2.X(R.string.InfoReadSuccess));
                            }
                            d.e0 = false;
                        } catch (Throwable th) {
                            throw th;
                        }
                    }
                } catch (InterruptedException e3) {
                    e3.printStackTrace();
                }
            }
        }

        p() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            new Thread(new a()).start();
        }
    }

    /* JADX INFO: compiled from: V7StatusFragment.java */
    class q implements View.OnLongClickListener {

        /* JADX INFO: compiled from: V7StatusFragment.java */
        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                PrefsFragment.l0 = true;
                new b3().show(d.this.o().getFragmentManager(), "TimePicker");
            }
        }

        q() {
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            new Thread(new a()).start();
            return true;
        }
    }

    /* JADX INFO: compiled from: V7StatusFragment.java */
    class r implements View.OnClickListener {

        /* JADX INFO: compiled from: V7StatusFragment.java */
        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                com.e39.ak.e39ibus.app.t1.c.J();
                try {
                    Thread.sleep(50L);
                } catch (InterruptedException e2) {
                    e2.printStackTrace();
                }
                com.e39.ak.e39ibus.app.t1.c.w();
                try {
                    Thread.sleep(50L);
                } catch (InterruptedException e3) {
                    e3.printStackTrace();
                }
                com.e39.ak.e39ibus.app.t1.c.o();
            }
        }

        r() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            new Thread(new a()).start();
        }
    }

    /* JADX INFO: compiled from: V7StatusFragment.java */
    class s implements View.OnClickListener {

        /* JADX INFO: compiled from: V7StatusFragment.java */
        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                d.e0 = true;
                com.e39.ak.e39ibus.app.t1.c.j();
                try {
                    Thread.sleep(50L);
                } catch (InterruptedException e2) {
                    e2.printStackTrace();
                }
                if (d.e0) {
                    d dVar = d.this;
                    dVar.z0.c(dVar.X(R.string.DeleteEepromFailed));
                } else {
                    d dVar2 = d.this;
                    dVar2.z0.c(dVar2.X(R.string.DeleteEepromSuccess));
                }
                d.e0 = false;
            }
        }

        s() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            new Thread(new a()).start();
        }
    }

    /* JADX INFO: compiled from: V7StatusFragment.java */
    class t implements View.OnLongClickListener {
        t() {
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            com.e39.ak.e39ibus.app.t1.c.f6088g = false;
            UsbService.s(true);
            UsbService.s(false);
            d dVar = d.this;
            dVar.z0.c(dVar.X(R.string.ModuleReset));
            return true;
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void L0() {
        super.L0();
        Log.i("StatusV7", "paused");
        c0 = false;
        b.o.a.a.b(o()).e(this.G0);
    }

    @Override // androidx.fragment.app.Fragment
    public void Q0() {
        super.Q0();
        Log.i("StatusV7", "resumed");
        c0 = true;
        b.o.a.a.b(o()).c(this.G0, new IntentFilter("com.e39.ak.e39ibus.app.V7_INFO"));
        if (this.E0 && UsbService.u) {
            new Thread(new c()).start();
        }
        this.E0 = true;
    }

    public void T1() {
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        LayoutInflater.from(o());
        if (androidx.core.content.a.a(o(), "android.permission.WRITE_EXTERNAL_STORAGE") != 0) {
            new com.e39.ak.e39ibus.app.p2.a(o()).c();
            return;
        }
        builder.setTitle(X(R.string.ButtonFlash));
        String[] strArrU1 = U1();
        ArrayAdapter arrayAdapter = new ArrayAdapter(o(), android.R.layout.select_dialog_item);
        arrayAdapter.add(Environment.getExternalStorageDirectory().toString());
        for (String str : strArrU1) {
            arrayAdapter.add(str);
        }
        builder.setAdapter(arrayAdapter, new e(arrayAdapter));
        builder.show();
    }

    public String[] U1() {
        try {
            ArrayList arrayList = new ArrayList();
            if (Build.VERSION.SDK_INT >= 19) {
                for (File file : o().getExternalFilesDirs(null)) {
                    String str = file.getPath().split("/Android")[0];
                    if (Build.VERSION.SDK_INT >= 21 ? Environment.isExternalStorageRemovable(file) : "mounted".equals(b.g.h.c.a(file))) {
                        arrayList.add(str);
                    }
                }
            }
            String[] strArr = new String[arrayList.size()];
            for (int i2 = 0; i2 < arrayList.size(); i2++) {
                strArr[i2] = (String) arrayList.get(i2);
            }
            return strArr;
        } catch (Exception unused) {
            return new String[]{Environment.getExternalStorageDirectory().toString()};
        }
    }

    public void V1() {
        e0 = true;
        for (int i2 = 0; i2 < 2; i2++) {
            com.e39.ak.e39ibus.app.t1.c.w();
            try {
                Thread.sleep(100L);
            } catch (InterruptedException e2) {
                e2.printStackTrace();
            }
            com.e39.ak.e39ibus.app.t1.c.o();
            try {
                Thread.sleep(100L);
            } catch (InterruptedException e3) {
                e3.printStackTrace();
            }
            if (!e0) {
                break;
            }
        }
        if (e0) {
            f0 = true;
            for (int i3 = 0; i3 < 2; i3++) {
                com.e39.ak.e39ibus.app.t1.c.f6088g = false;
                UsbService.s(true);
                UsbService.s(false);
                try {
                    Thread.sleep(500L);
                } catch (InterruptedException e4) {
                    e4.printStackTrace();
                }
                if (!f0) {
                    break;
                }
            }
            if (f0) {
                o().runOnUiThread(new f());
            } else {
                e0 = true;
                for (int i4 = 0; i4 < 2; i4++) {
                    com.e39.ak.e39ibus.app.t1.c.w();
                    try {
                        Thread.sleep(100L);
                    } catch (InterruptedException e5) {
                        e5.printStackTrace();
                    }
                    com.e39.ak.e39ibus.app.t1.c.o();
                    try {
                        Thread.sleep(100L);
                    } catch (InterruptedException e6) {
                        e6.printStackTrace();
                    }
                    if (!e0) {
                        break;
                    }
                }
                if (f0() && e0) {
                    o().runOnUiThread(new g());
                }
            }
        } else {
            this.z0.c(X(R.string.StatusReadSuccess));
        }
        e0 = false;
    }

    public void W1() {
        this.q0.setText("Version: ");
        this.t0.setText(X(R.string.ButtonInfo));
        this.u0.setText(X(R.string.ButtonStatus));
        this.v0.setText("CH/LH");
        this.w0.setText(X(R.string.ButtonSetTime));
        this.x0.setText(X(R.string.ButtonDeleteEeprom));
        this.y0.setText(X(R.string.ButtonFlash));
        this.u0.setOnClickListener(new a());
        this.u0.setOnLongClickListener(new l());
        this.v0.setOnClickListener(new n());
        this.v0.setOnLongClickListener(new o());
        this.t0.setOnClickListener(new p());
        this.t0.setOnLongClickListener(new q());
        this.w0.setOnClickListener(new r());
        this.x0.setOnClickListener(new s());
        this.y0.setOnLongClickListener(new t());
        this.y0.setOnClickListener(new b());
    }

    public void X1() {
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        builder.setTitle(X(R.string.FirmwareError));
        builder.setMessage(X(R.string.FirmwareErrorText));
        builder.setPositiveButton(X(R.string.SelectFirmware), new h());
        builder.setNegativeButton(X(R.string.OnlineFirmware), new i());
        builder.setNeutralButton(X(android.R.string.cancel), new j());
        builder.show();
    }

    public void Y1() {
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        builder.setTitle(X(R.string.ModuleError));
        builder.setMessage(X(R.string.ModuleError_summary));
        builder.setPositiveButton(X(R.string.Contact), new k());
        builder.setNeutralButton(X(android.R.string.cancel), new m());
        builder.show();
    }

    @Override // androidx.fragment.app.Fragment
    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(R.layout.interface_settings, viewGroup, false);
        try {
            ((MainActivity) o()).J().y(X(R.string.ModuleStates));
        } catch (NullPointerException e2) {
            e2.printStackTrace();
        }
        c1.i2(viewInflate, 0, x2.f0, 0, 0);
        this.q0 = (TextView) viewInflate.findViewById(R.id.version);
        this.s0 = (TableLayout) viewInflate.findViewById(R.id.status);
        this.t0 = (Button) viewInflate.findViewById(R.id.button_i2);
        this.u0 = (Button) viewInflate.findViewById(R.id.button_i0);
        this.v0 = (Button) viewInflate.findViewById(R.id.button_i1);
        this.w0 = (Button) viewInflate.findViewById(R.id.button_i3);
        this.x0 = (Button) viewInflate.findViewById(R.id.button_i4);
        this.y0 = (Button) viewInflate.findViewById(R.id.button_i5);
        this.z0 = new e1(v());
        W1();
        this.A0 = PreferenceManager.getDefaultSharedPreferences(v());
        return viewInflate;
    }
}
