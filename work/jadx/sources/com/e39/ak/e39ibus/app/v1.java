package com.e39.ak.e39ibus.app;

import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.preference.PreferenceManager;
import android.text.Editable;
import android.text.InputFilter;
import android.text.TextWatcher;
import android.util.Log;
import android.util.Xml;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.RelativeLayout;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.io.StringWriter;
import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Locale;
import java.util.Objects;
import org.xmlpull.v1.XmlSerializer;

/* JADX INFO: compiled from: LightControl.java */
/* JADX INFO: loaded from: classes.dex */
public class v1 extends Fragment {
    static boolean[][] F0;
    static int[] G0;
    static ArrayList<String> I0;
    static SharedPreferences g0;
    Spinner J0;
    Button K0;
    Button L0;
    Button M0;
    Button N0;
    Button O0;
    EditText P0;
    e1 Q0;
    ListView T0;
    ArrayAdapter<String> U0;
    ImageView X0;
    ImageView Y0;
    ImageView Z0;
    ImageView a1;
    ImageView b1;
    ImageView c1;
    ImageView d1;
    ImageView e1;
    ImageView f1;
    ImageView g1;
    ImageView h1;
    ImageView i1;
    ImageView j1;
    ImageView k1;
    ImageView l1;
    ImageView m1;
    ImageView n1;
    ImageView o1;
    ImageView p1;
    ImageView q1;
    ImageView r1;
    ImageView s1;
    ImageView t1;
    RelativeLayout u1;
    RelativeLayout v1;
    static final String c0 = d.a.a.a.a(3269297607366869285L);
    private static final e0[] d0 = {new e0(d.a.a.a.a(3269297504287654181L), 0, false), new e0(d.a.a.a.a(3269297426978242853L), 0, false)};
    public static boolean e0 = false;
    public static boolean f0 = false;
    static boolean h0 = false;
    static boolean i0 = false;
    static boolean j0 = false;
    static boolean k0 = false;
    static boolean l0 = false;
    static boolean m0 = false;
    static boolean n0 = false;
    static boolean o0 = false;
    static boolean p0 = false;
    static boolean q0 = false;
    static boolean r0 = false;
    static boolean s0 = false;
    static boolean t0 = false;
    static boolean u0 = false;
    static boolean v0 = false;
    static boolean w0 = false;
    static boolean x0 = false;
    static boolean y0 = false;
    static boolean z0 = false;
    static boolean A0 = false;
    static boolean B0 = false;
    static boolean C0 = false;
    static boolean D0 = false;
    static boolean E0 = false;
    static int H0 = 0;
    int R0 = 1;
    int S0 = 0;
    int V0 = -1;
    String W0 = d.a.a.a.a(3269292973097156901L);
    boolean w1 = false;
    BroadcastReceiver x1 = new k();
    private String[] y1 = {d.a.a.a.a(3269292968802189605L), d.a.a.a.a(3269292938737418533L), d.a.a.a.a(3269292891492778277L), d.a.a.a.a(3269292861428007205L), d.a.a.a.a(3269292848543105317L), d.a.a.a.a(3269300515059728677L)};

    /* JADX INFO: compiled from: LightControl.java */
    class a implements AdapterView.OnItemLongClickListener {
        a() {
        }

        @Override // android.widget.AdapterView.OnItemLongClickListener
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i2, long j) {
            v1 v1Var = v1.this;
            if (i2 <= v1Var.S0 && !v1.f0) {
                v1Var.U1(i2);
                System.out.println(i2);
            }
            if (v1.f0) {
                v1.f0 = false;
                UsbService.w(o1.C2, true);
            }
            return false;
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class a0 implements View.OnClickListener {
        a0() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            v1.this.d2();
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class b implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ int f6152b;

        /* JADX INFO: compiled from: LightControl.java */
        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                b bVar = b.this;
                if (v1.this.T0.getChildAt(bVar.f6152b) != null) {
                    b bVar2 = b.this;
                    v1.this.T0.getChildAt(bVar2.f6152b).setBackgroundColor(v1.this.R().getColor(R.color.color_amber));
                }
            }
        }

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.v1$b$b, reason: collision with other inner class name */
        /* JADX INFO: compiled from: LightControl.java */
        class RunnableC0160b implements Runnable {
            RunnableC0160b() {
            }

            @Override // java.lang.Runnable
            public void run() {
                b bVar = b.this;
                if (v1.this.T0.getChildAt(bVar.f6152b) != null) {
                    b bVar2 = b.this;
                    v1.this.T0.getChildAt(bVar2.f6152b).setBackgroundColor(v1.this.R().getColor(R.color.darkergrey));
                }
            }
        }

        b(int i2) {
            this.f6152b = i2;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                v1.this.o().runOnUiThread(new a());
                long jCurrentTimeMillis = System.currentTimeMillis();
                long jCurrentTimeMillis2 = System.currentTimeMillis();
                long jCurrentTimeMillis3 = 0;
                boolean z = true;
                while (true) {
                    int[] iArr = v1.G0;
                    int i2 = this.f6152b;
                    if (jCurrentTimeMillis3 >= iArr[i2] * 100) {
                        v1.this.n2();
                        UsbService.w(o1.C2, true);
                        v1.this.o().runOnUiThread(new RunnableC0160b());
                        return;
                    }
                    if (jCurrentTimeMillis3 == 0 && z) {
                        o1.y(v1.F0[i2]);
                        v1.this.t2(v1.F0[this.f6152b]);
                        z = false;
                    }
                    if (System.currentTimeMillis() - jCurrentTimeMillis == 2000) {
                        o1.y(v1.F0[this.f6152b]);
                        v1.this.t2(v1.F0[this.f6152b]);
                        jCurrentTimeMillis = System.currentTimeMillis();
                    }
                    jCurrentTimeMillis3 = System.currentTimeMillis() - jCurrentTimeMillis2;
                }
            } catch (Exception unused) {
            }
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class b0 implements View.OnClickListener {
        b0() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (v1.f0) {
                return;
            }
            v1.this.new d0().start();
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class c implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ArrayAdapter f6157b;

        /* JADX INFO: compiled from: LightControl.java */
        class a implements DialogInterface.OnClickListener {
            a() {
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                o1.Y2 = true;
                v1.g0.edit().putBoolean(d.a.a.a.a(3269294364666560805L), o1.Y2).apply();
            }
        }

        /* JADX INFO: compiled from: LightControl.java */
        class b implements DialogInterface.OnClickListener {
            b() {
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                o1.Y2 = false;
                v1.g0.edit().putBoolean(d.a.a.a.a(3269294304537018661L), o1.Y2).apply();
                dialogInterface.dismiss();
            }
        }

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.v1$c$c, reason: collision with other inner class name */
        /* JADX INFO: compiled from: LightControl.java */
        class DialogInterfaceOnClickListenerC0161c implements DialogInterface.OnClickListener {

            /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.v1$c$c$a */
            /* JADX INFO: compiled from: LightControl.java */
            class a implements DialogInterface.OnClickListener {

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                final /* synthetic */ ArrayAdapter f6162b;

                a(ArrayAdapter arrayAdapter) {
                    this.f6162b = arrayAdapter;
                }

                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i2) {
                    if (i2 == 0) {
                        o1.I4 = v1.H0 + 1;
                        v1.g0.edit().putString(v1.this.X(R.string.Key_ComingHomeMemo), String.valueOf(o1.I4)).apply();
                        if (v1.h0) {
                            v1.this.Z1(true);
                            return;
                        }
                        return;
                    }
                    o1.J4 = v1.H0 + 1;
                    v1.g0.edit().putString(v1.this.X(R.string.Key_LeavingHomeMemo), String.valueOf(o1.J4)).apply();
                    if (v1.h0) {
                        v1.this.Z1(false);
                    }
                }
            }

            DialogInterfaceOnClickListenerC0161c() {
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                AlertDialog.Builder builder = new AlertDialog.Builder(v1.this.o());
                ArrayAdapter arrayAdapter = new ArrayAdapter(v1.this.o(), android.R.layout.select_dialog_item);
                builder.setTitle(v1.this.X(R.string.ComingLeavingHome_category));
                arrayAdapter.add(v1.this.R().getString(R.string.SetComingHome));
                arrayAdapter.add(v1.this.R().getString(R.string.SetLeavingHome));
                builder.setAdapter(arrayAdapter, new a(arrayAdapter));
                builder.show();
            }
        }

        /* JADX INFO: compiled from: LightControl.java */
        class d implements DialogInterface.OnClickListener {
            d() {
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                dialogInterface.dismiss();
            }
        }

        c(ArrayAdapter arrayAdapter) {
            this.f6157b = arrayAdapter;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            String str;
            String str2 = (String) this.f6157b.getItem(i2);
            SharedPreferences.Editor editorEdit = v1.g0.edit();
            int i3 = 0;
            if (i2 == 6) {
                String strA = d.a.a.a.a(3269294278767214885L);
                while (i3 < v1.I0.size()) {
                    strA = strA + v1.I0.get(i3);
                    i3++;
                }
                new com.e39.ak.e39ibus.app.p2.a(v1.this.o()).c();
                v1.this.b2(d.a.a.a.a(3269294274472247589L));
                return;
            }
            v1.H0 = i2;
            editorEdit.putInt(d.a.a.a.a(3269294244407476517L) + String.valueOf(i2) + d.a.a.a.a(3269294158508130597L), v1.this.S0);
            editorEdit.commit();
            while (i3 <= v1.this.S0) {
                v1.o2(v1.F0[i3], i3, i2);
                v1.p2(v1.G0[i3], i2, i3);
                i3++;
            }
            AlertDialog.Builder builder = new AlertDialog.Builder(v1.this.o());
            if (i2 == 0) {
                str = v1.this.R().getString(R.string.savedin) + d.a.a.a.a(3269294115558457637L) + str2 + d.a.a.a.a(3269294124148392229L) + v1.this.R().getString(R.string.SetHighBeamLight);
            } else {
                str = v1.this.R().getString(R.string.savedin) + d.a.a.a.a(3269294094083621157L) + str2 + d.a.a.a.a(3269294102673555749L) + v1.this.R().getString(R.string.SetHomeLight);
            }
            builder.setMessage(str);
            builder.setTitle(v1.this.R().getString(R.string.savedtitle));
            if (i2 == 0) {
                builder.setPositiveButton(v1.this.R().getString(R.string.updateyes), new a());
                builder.setNegativeButton(v1.this.R().getString(R.string.updateno), new b());
            } else {
                com.e39.ak.e39ibus.app.t1.c.w();
                builder.setPositiveButton(v1.this.R().getString(R.string.updateyes), new DialogInterfaceOnClickListenerC0161c());
                builder.setNegativeButton(v1.this.R().getString(R.string.updateno), new d());
            }
            builder.show();
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class c0 implements AdapterView.OnItemClickListener {
        c0() {
        }

        @Override // android.widget.AdapterView.OnItemClickListener
        public void onItemClick(AdapterView<?> adapterView, View view, int i2, long j) {
            String[] strArrSplit = v1.this.W0.split(d.a.a.a.a(3269292977392124197L));
            v1 v1Var = v1.this;
            if (v1Var.V0 == i2 && strArrSplit.length == 2) {
                v1.q2(i2);
                v1.this.P0.setText(String.valueOf(v1.G0[i2]));
                v1 v1Var2 = v1.this;
                v1Var2.Q0.c(v1Var2.X(R.string.Copy));
                if (v1.this.T0.getChildAt(i2) != null) {
                    v1.this.T0.getChildAt(i2).setBackgroundColor(v1.this.R().getColor(R.color.darkergrey));
                }
                v1.this.W0 = d.a.a.a.a(3269292985982058789L);
            } else {
                if (v1Var.T0.getChildAt(i2) != null) {
                    v1.this.T0.getChildAt(i2).setBackgroundColor(v1.this.R().getColor(R.color.color_amber));
                }
                v1.this.W0 = v1.this.W0 + d.a.a.a.a(3269292964507222309L) + String.valueOf(i2);
                if (strArrSplit.length > 1) {
                    v1.this.g2();
                }
            }
            v1.this.V0 = i2;
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class d implements DialogInterface.OnClickListener {

        /* JADX INFO: compiled from: LightControl.java */
        class a implements DialogInterface.OnClickListener {
            a() {
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                if (i2 == 0) {
                    v1.this.m2(true);
                } else {
                    v1.this.m2(false);
                }
            }
        }

        d() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            if (i2 == 6 && v1.h0) {
                AlertDialog.Builder builder = new AlertDialog.Builder(v1.this.o());
                ArrayAdapter arrayAdapter = new ArrayAdapter(v1.this.o(), android.R.layout.select_dialog_item);
                builder.setTitle(v1.this.X(R.string.ComingLeavingHome_category));
                arrayAdapter.add(v1.this.R().getString(R.string.SetComingHome));
                arrayAdapter.add(v1.this.R().getString(R.string.SetLeavingHome));
                builder.setAdapter(arrayAdapter, new a());
                builder.show();
                return;
            }
            if (i2 == 6 || (i2 == 7 && v1.h0)) {
                new com.e39.ak.e39ibus.app.p2.a(v1.this.o()).c();
                v1.this.b2(d.a.a.a.a(3269294089788653861L));
                return;
            }
            int i3 = v1.g0.getInt(d.a.a.a.a(3269294042544013605L) + String.valueOf(i2) + d.a.a.a.a(3269293956644667685L), 0);
            v1.l2(i2, v1.g0);
            v1.this.U0.clear();
            v1.this.S0 = 0;
            for (int i4 = 0; i4 < i3; i4++) {
                v1.k2(i4, i2, v1.g0);
                v1.q2(i4);
                v1 v1Var = v1.this;
                v1Var.U0.add(v1Var.V1(v1.G0[i4]));
                v1.this.S0++;
                v1.f2();
            }
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class d0 extends Thread {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f6168b = 0;

        /* JADX INFO: compiled from: LightControl.java */
        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                try {
                    d0 d0Var = d0.this;
                    if (v1.this.T0.getChildAt(d0Var.f6168b) != null) {
                        d0 d0Var2 = d0.this;
                        v1.this.T0.getChildAt(d0Var2.f6168b).setBackgroundColor(v1.this.R().getColor(R.color.color_amber));
                    }
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
        }

        /* JADX INFO: compiled from: LightControl.java */
        class b implements Runnable {
            b() {
            }

            @Override // java.lang.Runnable
            public void run() {
                d0 d0Var = d0.this;
                if (v1.this.T0.getChildAt(d0Var.f6168b - 1) != null) {
                    d0 d0Var2 = d0.this;
                    v1.this.T0.getChildAt(d0Var2.f6168b - 1).setBackgroundColor(v1.this.R().getColor(R.color.darkergrey));
                }
            }
        }

        /* JADX INFO: compiled from: LightControl.java */
        class c implements Runnable {
            c() {
            }

            @Override // java.lang.Runnable
            public void run() {
                try {
                    d0 d0Var = d0.this;
                    if (v1.this.T0.getChildAt(d0Var.f6168b - 1) != null) {
                        d0 d0Var2 = d0.this;
                        v1.this.T0.getChildAt(d0Var2.f6168b - 1).setBackgroundColor(v1.this.R().getColor(R.color.darkergrey));
                    }
                } catch (Exception unused) {
                }
            }
        }

        d0() {
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            v1.f0 = true;
            while (v1.f0) {
                try {
                    if (v1.this.o() != null) {
                        v1.this.o().runOnUiThread(new a());
                    }
                    long jCurrentTimeMillis = System.currentTimeMillis();
                    long jCurrentTimeMillis2 = System.currentTimeMillis();
                    long jCurrentTimeMillis3 = 0;
                    boolean z = true;
                    while (v1.f0) {
                        int[] iArr = v1.G0;
                        int i2 = this.f6168b;
                        if (jCurrentTimeMillis3 >= iArr[i2] * 100) {
                            break;
                        }
                        if (jCurrentTimeMillis3 == 0 && z) {
                            o1.y(v1.F0[i2]);
                            v1.this.t2(v1.F0[this.f6168b]);
                            z = false;
                        }
                        if (System.currentTimeMillis() - jCurrentTimeMillis == 2000) {
                            o1.y(v1.F0[this.f6168b]);
                            v1.this.t2(v1.F0[this.f6168b]);
                            jCurrentTimeMillis = System.currentTimeMillis();
                        }
                        jCurrentTimeMillis3 = System.currentTimeMillis() - jCurrentTimeMillis2;
                    }
                    v1.this.n2();
                    int i3 = this.f6168b;
                    v1 v1Var = v1.this;
                    if (i3 == v1Var.S0) {
                        this.f6168b = 0;
                        if (v1Var.o() == null) {
                            break;
                        }
                        v1.this.o().runOnUiThread(new b());
                        break;
                    }
                    this.f6168b = i3 + 1;
                    if (v1Var.o() != null) {
                        v1.this.o().runOnUiThread(new c());
                    }
                } catch (Exception unused) {
                }
            }
            UsbService.w(o1.C2, true);
            v1.f0 = false;
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class e implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ArrayAdapter f6173b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ String f6174c;

        e(ArrayAdapter arrayAdapter, String str) {
            this.f6173b = arrayAdapter;
            this.f6174c = str;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            String str = (String) this.f6173b.getItem(i2);
            if (!Objects.equals(this.f6174c, d.a.a.a.a(3269293948054733093L))) {
                Intent intent = new Intent(v1.this.o(), (Class<?>) ListFileActivity.class);
                intent.putExtra(d.a.a.a.a(3269292818478334245L), str);
                intent.putExtra(d.a.a.a.a(3269292797003497765L), true);
                v1.this.O1(intent);
                return;
            }
            try {
                v1 v1Var = v1.this;
                v1Var.Y1(v1Var.u2(), str);
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    private static class e0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f6176a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f6177b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f6178c;

        public e0(String str, int i2, boolean z) {
            this.f6176a = str;
            this.f6177b = i2;
            this.f6178c = z;
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class f implements Runnable {
        f() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                v1 v1Var = v1.this;
                v1Var.u1.setBackgroundColor(v1Var.R().getColor(R.color.transparent));
                v1 v1Var2 = v1.this;
                v1Var2.v1.setBackgroundColor(v1Var2.R().getColor(R.color.transparent));
                v1.this.u1.removeAllViews();
                v1.this.v1.removeAllViews();
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class g implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ boolean[] f6180b;

        g(boolean[] zArr) {
            this.f6180b = zArr;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                v1 v1Var = v1.this;
                v1Var.u1.setBackgroundColor(v1Var.R().getColor(R.color.halftransparent));
                v1 v1Var2 = v1.this;
                v1Var2.v1.setBackgroundColor(v1Var2.R().getColor(R.color.halftransparent));
                v1 v1Var3 = v1.this;
                v1Var3.u1.addView(v1Var3.s1);
                v1 v1Var4 = v1.this;
                v1Var4.v1.addView(v1Var4.t1);
                if (this.f6180b[0]) {
                    v1 v1Var5 = v1.this;
                    v1Var5.u1.addView(v1Var5.X0);
                }
                if (this.f6180b[1]) {
                    v1 v1Var6 = v1.this;
                    v1Var6.u1.addView(v1Var6.Y0);
                }
                if (this.f6180b[2]) {
                    v1 v1Var7 = v1.this;
                    v1Var7.v1.addView(v1Var7.a1);
                }
                if (this.f6180b[3]) {
                    v1 v1Var8 = v1.this;
                    v1Var8.v1.addView(v1Var8.Z0);
                }
                if (this.f6180b[4]) {
                    v1 v1Var9 = v1.this;
                    v1Var9.u1.addView(v1Var9.b1);
                }
                if (this.f6180b[5]) {
                    v1 v1Var10 = v1.this;
                    v1Var10.u1.addView(v1Var10.c1);
                }
                if (this.f6180b[6]) {
                    v1 v1Var11 = v1.this;
                    v1Var11.v1.addView(v1Var11.e1);
                }
                if (this.f6180b[7]) {
                    v1 v1Var12 = v1.this;
                    v1Var12.v1.addView(v1Var12.d1);
                }
                if (this.f6180b[8]) {
                    v1 v1Var13 = v1.this;
                    v1Var13.u1.addView(v1Var13.h1);
                }
                if (this.f6180b[9]) {
                    v1 v1Var14 = v1.this;
                    v1Var14.u1.addView(v1Var14.i1);
                }
                if (this.f6180b[10]) {
                    v1 v1Var15 = v1.this;
                    v1Var15.u1.addView(v1Var15.f1);
                }
                if (this.f6180b[11]) {
                    v1 v1Var16 = v1.this;
                    v1Var16.u1.addView(v1Var16.g1);
                }
                if (this.f6180b[12]) {
                    v1 v1Var17 = v1.this;
                    v1Var17.u1.addView(v1Var17.j1);
                }
                if (this.f6180b[13]) {
                    v1 v1Var18 = v1.this;
                    v1Var18.u1.addView(v1Var18.k1);
                }
                if (this.f6180b[14]) {
                    v1 v1Var19 = v1.this;
                    v1Var19.v1.addView(v1Var19.m1);
                }
                if (this.f6180b[15]) {
                    v1 v1Var20 = v1.this;
                    v1Var20.v1.addView(v1Var20.l1);
                }
                if (this.f6180b[16]) {
                    v1 v1Var21 = v1.this;
                    v1Var21.v1.addView(v1Var21.o1);
                }
                if (this.f6180b[17]) {
                    v1 v1Var22 = v1.this;
                    v1Var22.v1.addView(v1Var22.n1);
                }
                if (this.f6180b[18]) {
                    v1 v1Var23 = v1.this;
                    v1Var23.v1.addView(v1Var23.p1);
                }
                if (this.f6180b[19]) {
                    v1 v1Var24 = v1.this;
                    v1Var24.v1.addView(v1Var24.r1);
                }
                if (this.f6180b[20]) {
                    v1 v1Var25 = v1.this;
                    v1Var25.v1.addView(v1Var25.q1);
                }
                boolean[] zArr = this.f6180b;
                boolean z = zArr[21];
                boolean z2 = zArr[22];
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class h implements Runnable {
        h() {
        }

        @Override // java.lang.Runnable
        public void run() {
            v1 v1Var = v1.this;
            v1Var.Q0.c(v1Var.X(R.string.SaveLightsV7));
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class i implements Runnable {
        i() {
        }

        @Override // java.lang.Runnable
        public void run() {
            v1 v1Var = v1.this;
            v1Var.Q0.c(v1Var.X(R.string.ExportFailed));
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class j implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ boolean f6184b;

        j(boolean z) {
            this.f6184b = z;
        }

        @Override // java.lang.Runnable
        public void run() {
            int i2;
            com.e39.ak.e39ibus.app.t1.d.g0 = 0;
            int i3 = !this.f6184b ? 32 : 16;
            for (int i4 = 0; i4 < 80; i4++) {
                v1.this.S0 = i4;
                com.e39.ak.e39ibus.app.t1.d.g0 = 0;
                com.e39.ak.e39ibus.app.t1.c.B(i3, i4);
                long jCurrentTimeMillis = System.currentTimeMillis();
                int i5 = 0;
                while (true) {
                    i2 = com.e39.ak.e39ibus.app.t1.d.g0;
                    if (i2 != 0 || i5 >= 3) {
                        break;
                    }
                    if (100 + jCurrentTimeMillis < System.currentTimeMillis()) {
                        com.e39.ak.e39ibus.app.t1.c.B(i3, i4);
                        jCurrentTimeMillis = System.currentTimeMillis();
                        i5++;
                    }
                }
                if (i2 == 0) {
                    v1.this.Q0.c(d.a.a.a.a(3269292728284021029L));
                    break;
                } else {
                    if (i2 == 65535) {
                        v1.this.Q0.c(d.a.a.a.a(3269292466291015973L));
                        break;
                    }
                }
            }
            com.e39.ak.e39ibus.app.t1.d.g0 = 0;
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class k extends BroadcastReceiver {
        k() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (Objects.equals(intent.getAction(), d.a.a.a.a(3269293630227153189L))) {
                v1.this.w1 = true;
            }
            if (intent.getAction().equals(d.a.a.a.a(3269293527147938085L)) && intent.hasExtra(d.a.a.a.a(3269293394003951909L))) {
                try {
                    Bundle bundleExtra = intent.getBundleExtra(d.a.a.a.a(3269294459155841317L));
                    v1.G0[v1.this.S0] = (int) (Float.valueOf(bundleExtra.getString(d.a.a.a.a(3269294424796102949L)).replace(d.a.a.a.a(3269294416206168357L), d.a.a.a.a(3269294386141397285L))).floatValue() * 10.0f);
                    int[] iArr = new int[3];
                    String[] strArrSplit = bundleExtra.getString(d.a.a.a.a(3269294399026299173L)).split(d.a.a.a.a(3269294356076626213L));
                    for (int i2 = 0; i2 < 3; i2++) {
                        iArr[i2] = Integer.parseInt(strArrSplit[i2], 16);
                    }
                    int i3 = 0;
                    int i4 = 0;
                    for (int i5 = 0; i5 < 23; i5++) {
                        int i6 = 1 << i4;
                        v1.F0[v1.this.S0][i5] = (iArr[i3] & i6) == i6;
                        if (i4 == 7) {
                            i3++;
                            i4 = 0;
                        } else {
                            i4++;
                        }
                    }
                    v1.q2(v1.this.S0);
                    v1 v1Var = v1.this;
                    v1Var.P0.setText(String.valueOf(v1.G0[v1Var.S0]));
                    v1.this.M0.performClick();
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class l implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ boolean f6187b;

        /* JADX INFO: compiled from: LightControl.java */
        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                l lVar = l.this;
                v1.this.r2(lVar.f6187b);
            }
        }

        l(boolean z) {
            this.f6187b = z;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            new Thread(new a()).start();
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class m implements DialogInterface.OnClickListener {
        m() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class n implements View.OnClickListener {
        n() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            v1.this.a2();
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class o implements View.OnClickListener {
        o() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            v1.this.h2();
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class p implements View.OnClickListener {
        p() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (v1.f0) {
                v1.f0 = false;
                v1 v1Var = v1.this;
                v1Var.L0.setText(v1Var.X(R.string.PlayButton));
            } else {
                v1.this.new d0().start();
                v1 v1Var2 = v1.this;
                v1Var2.L0.setText(v1Var2.X(R.string.Stop));
            }
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class q implements View.OnClickListener {
        q() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            v1.this.e2();
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class r implements DialogInterface.OnClickListener {
        r() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            int i3 = 0;
            while (true) {
                boolean z = true;
                if (i3 > i2 + 1) {
                    break;
                }
                String[] strArrSplit = v1.this.W0.split(d.a.a.a.a(3269293363939180837L));
                int length = strArrSplit.length;
                int i4 = 0;
                while (true) {
                    if (i4 >= length) {
                        z = false;
                        break;
                    }
                    String str = strArrSplit[i4];
                    v1 v1Var = v1.this;
                    if (v1Var.S0 >= 99) {
                        v1Var.Q0.c(v1Var.X(R.string.MaximumReached));
                        break;
                    }
                    if (!str.equals(d.a.a.a.a(3269293338169377061L))) {
                        try {
                            v1.q2(Integer.valueOf(str).intValue());
                            v1.this.P0.setText(String.valueOf(v1.G0[Integer.valueOf(str).intValue()]));
                            v1.this.M0.performClick();
                        } catch (Exception e2) {
                            e2.printStackTrace();
                        }
                    }
                    i4++;
                }
                if (z) {
                    break;
                } else {
                    i3++;
                }
            }
            v1.this.h2();
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class s implements DialogInterface.OnClickListener {
        s() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
            v1.this.h2();
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class t implements CompoundButton.OnCheckedChangeListener {
        t() {
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            PreferenceManager.getDefaultSharedPreferences(v1.this.v()).edit().putBoolean(d.a.a.a.a(3269293351054278949L), z).apply();
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class u implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ AlertDialog f6198b;

        u(AlertDialog alertDialog) {
            this.f6198b = alertDialog;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            this.f6198b.dismiss();
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class v implements TextWatcher {
        v() {
        }

        @Override // android.text.TextWatcher
        public void afterTextChanged(Editable editable) {
            if (Objects.equals(editable.toString(), d.a.a.a.a(3269293368234148133L))) {
                return;
            }
            v1.this.R0 = Integer.valueOf(editable.toString()).intValue();
        }

        @Override // android.text.TextWatcher
        public void beforeTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
        }

        @Override // android.text.TextWatcher
        public void onTextChanged(CharSequence charSequence, int i2, int i3, int i4) {
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class w implements View.OnClickListener {
        w() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            v1 v1Var = v1.this;
            if (v1Var.S0 >= 99) {
                v1Var.Q0.c(v1Var.X(R.string.MaximumReached));
                return;
            }
            v1Var.U0.add(v1Var.V1(v1Var.R0));
            v1 v1Var2 = v1.this;
            v1Var2.W1(v1Var2.R0, v1Var2.S0);
            v1.this.S0++;
            v1.f2();
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class x implements View.OnClickListener {
        x() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (v1.this.U0.getCount() != 0) {
                try {
                    try {
                        v1 v1Var = v1.this;
                        int i2 = v1Var.S0 - 1;
                        v1Var.S0 = i2;
                        ArrayAdapter<String> arrayAdapter = v1Var.U0;
                        arrayAdapter.remove(arrayAdapter.getItem(i2));
                        v1.f2();
                        v1 v1Var2 = v1.this;
                        v1Var2.W1(0, v1Var2.S0);
                        v1.I0.remove(v1.this.S0);
                    } catch (Exception e2) {
                        e2.printStackTrace();
                        v1.this.Q0.c(d.a.a.a.a(3269293243680096549L));
                    }
                } catch (IndexOutOfBoundsException unused) {
                    v1 v1Var3 = v1.this;
                    int i3 = v1Var3.S0 - 1;
                    v1Var3.S0 = i3;
                    ArrayAdapter<String> arrayAdapter2 = v1Var3.U0;
                    arrayAdapter2.remove(arrayAdapter2.getItem(i3));
                    v1.f2();
                    v1 v1Var4 = v1.this;
                    v1Var4.W1(0, v1Var4.S0);
                    v1.I0.remove(v1.this.S0);
                }
            }
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class y implements View.OnLongClickListener {
        y() {
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            v1.this.U0.clear();
            for (int i2 = 0; i2 <= v1.this.S0; i2++) {
                v1.f2();
                v1.this.W1(1, i2);
            }
            v1.I0.clear();
            v1.this.S0 = 0;
            return false;
        }
    }

    /* JADX INFO: compiled from: LightControl.java */
    class z implements View.OnClickListener {
        z() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            v1.this.e2();
        }
    }

    static void f2() {
        i0 = false;
        j0 = false;
        k0 = false;
        l0 = false;
        m0 = false;
        n0 = false;
        o0 = false;
        p0 = false;
        q0 = false;
        r0 = false;
        s0 = false;
        t0 = false;
        u0 = false;
        v0 = false;
        w0 = false;
        x0 = false;
        y0 = false;
        z0 = false;
        A0 = false;
        B0 = false;
        C0 = false;
        D0 = false;
        E0 = false;
    }

    public static void k2(int i2, int i3, SharedPreferences sharedPreferences) {
        int i4 = sharedPreferences.getInt(d.a.a.a.a(3269300875836981541L) + String.valueOf(i2) + d.a.a.a.a(3269300794232602917L) + String.valueOf(i3) + d.a.a.a.a(3269300785642668325L), 0);
        for (int i5 = 0; i5 < i4; i5++) {
            F0[i2][i5] = sharedPreferences.getBoolean(d.a.a.a.a(3269300742692995365L) + String.valueOf(i2) + d.a.a.a.a(3269300678268485925L) + String.valueOf(i3) + d.a.a.a.a(3269300669678551333L) + i5, false);
        }
    }

    public static void l2(int i2, SharedPreferences sharedPreferences) {
        int i3 = sharedPreferences.getInt(d.a.a.a.a(3269300278836527397L) + String.valueOf(i2) + d.a.a.a.a(3269300192937181477L), 0);
        for (int i4 = 0; i4 < i3; i4++) {
            G0[i4] = sharedPreferences.getInt(d.a.a.a.a(3269300184347246885L) + String.valueOf(i2) + d.a.a.a.a(3269300098447900965L) + i4, 1);
        }
    }

    public static boolean o2(boolean[] zArr, int i2, int i3) {
        SharedPreferences.Editor editorEdit = g0.edit();
        editorEdit.putInt(d.a.a.a.a(3269300072678097189L) + String.valueOf(i2) + d.a.a.a.a(3269300008253587749L) + String.valueOf(i3) + d.a.a.a.a(3269299999663653157L), zArr.length);
        for (int i4 = 0; i4 < zArr.length; i4++) {
            editorEdit.remove(d.a.a.a.a(3269301056225607973L) + String.valueOf(i2) + d.a.a.a.a(3269301008980967717L) + String.valueOf(i3) + d.a.a.a.a(3269300966031294757L) + i4);
            editorEdit.putBoolean(d.a.a.a.a(3269300974621229349L) + String.valueOf(i2) + d.a.a.a.a(3269300910196719909L) + String.valueOf(i3) + d.a.a.a.a(3269300867247046949L) + i4, zArr[i4]);
        }
        return editorEdit.commit();
    }

    public static boolean p2(int i2, int i3, int i4) {
        SharedPreferences.Editor editorEdit = g0.edit();
        editorEdit.remove(d.a.a.a.a(3269300467815088421L) + String.valueOf(i3) + d.a.a.a.a(3269300381915742501L) + i4);
        editorEdit.putInt(d.a.a.a.a(3269300390505677093L) + String.valueOf(i3) + d.a.a.a.a(3269300304606331173L) + i4, i2);
        return editorEdit.commit();
    }

    static void q2(int i2) {
        boolean[][] zArr = F0;
        i0 = zArr[i2][0];
        j0 = zArr[i2][1];
        k0 = zArr[i2][2];
        l0 = zArr[i2][3];
        m0 = zArr[i2][4];
        n0 = zArr[i2][5];
        o0 = zArr[i2][6];
        p0 = zArr[i2][7];
        q0 = zArr[i2][8];
        r0 = zArr[i2][9];
        s0 = zArr[i2][10];
        t0 = zArr[i2][11];
        u0 = zArr[i2][12];
        v0 = zArr[i2][13];
        w0 = zArr[i2][14];
        x0 = zArr[i2][15];
        y0 = zArr[i2][16];
        z0 = zArr[i2][17];
        A0 = zArr[i2][18];
        B0 = zArr[i2][19];
        C0 = zArr[i2][20];
        D0 = zArr[i2][21];
        E0 = zArr[i2][22];
    }

    @Override // androidx.fragment.app.Fragment
    public void L0() {
        super.L0();
        Log.i(d.a.a.a.a(3269298981756404005L), d.a.a.a.a(3269298908741959973L));
        o1.C1 = false;
        if (f0) {
            f0 = false;
            UsbService.w(o1.C2, true);
        }
        b.o.a.a.b(o()).e(this.x1);
        h2();
    }

    @Override // androidx.fragment.app.Fragment
    public void Q0() {
        super.Q0();
        Log.i(d.a.a.a.a(3269300609549009189L), d.a.a.a.a(3269300553714434341L));
        o1.C1 = true;
        if (com.e39.ak.e39ibus.app.j2.a.J0) {
            com.e39.ak.e39ibus.app.j2.a.Z2();
        }
        F0 = (boolean[][]) Array.newInstance((Class<?>) boolean.class, 100, 23);
        G0 = new int[100];
        if (e0) {
            int i2 = g0.getInt(d.a.a.a.a(3269300519354695973L) + String.valueOf(10) + d.a.a.a.a(3269299333943722277L), 0);
            l2(10, g0);
            this.U0.clear();
            this.S0 = 0;
            for (int i3 = 0; i3 < i2; i3++) {
                k2(i3, 10, g0);
                q2(i3);
                this.U0.add(V1(G0[i3]));
                System.out.println(Arrays.toString(F0[i3]));
                this.S0++;
                f2();
            }
            e0 = false;
        }
        n2();
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction(d.a.a.a.a(3269299325353787685L));
        intentFilter.addAction(d.a.a.a.a(3269299222274572581L));
        b.o.a.a.b(o()).c(this.x1, intentFilter);
        if (g0.getBoolean(d.a.a.a.a(3269299089130586405L), false)) {
            return;
        }
        c2();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:26:0x0082  */
    void T1() {
        byte b2;
        String str = MainActivity.x;
        switch (str.hashCode()) {
            case -1650372460:
                if (!str.equals(d.a.a.a.a(3269297731920920869L))) {
                    b2 = -1;
                } else {
                    b2 = 6;
                }
                break;
            case 82033:
                if (!str.equals(d.a.a.a.a(3269296696833802533L))) {
                    b2 = -1;
                } else {
                    b2 = 3;
                }
                break;
            case 2073722:
                if (!str.equals(d.a.a.a.a(3269296679653933349L))) {
                    b2 = -1;
                } else {
                    b2 = 4;
                }
                break;
            case 2122646:
                if (!str.equals(d.a.a.a.a(3269296769848246565L))) {
                    b2 = -1;
                } else {
                    b2 = 0;
                }
                break;
            case 69066467:
                if (!str.equals(d.a.a.a.a(3269297740510855461L))) {
                    b2 = -1;
                } else {
                    b2 = 5;
                }
                break;
            case 73417974:
                if (!str.equals(d.a.a.a.a(3269296748373410085L))) {
                    b2 = -1;
                } else {
                    b2 = 1;
                }
                break;
            case 83549193:
                if (!str.equals(d.a.a.a.a(3269296705423737125L))) {
                    b2 = -1;
                } else {
                    b2 = 2;
                }
                break;
            default:
                b2 = -1;
                break;
        }
        int i2 = R.drawable.button_border;
        switch (b2) {
            case 1:
                i2 = R.drawable.button_border_light;
                break;
            case 2:
                i2 = R.drawable.button_border_white;
                break;
            case 3:
                i2 = R.drawable.button_border_red;
                break;
            case 4:
                i2 = R.drawable.button_border_blue;
                break;
            case 5:
                i2 = R.drawable.button_border_green;
                break;
            case 6:
                i2 = R.drawable.button_border_yellow;
                break;
        }
        if (Build.VERSION.SDK_INT >= 23) {
            this.L0.setBackground(o().getDrawable(i2));
            this.K0.setBackground(o().getDrawable(i2));
            this.O0.setBackground(o().getDrawable(i2));
            this.M0.setBackground(o().getDrawable(i2));
            this.N0.setBackground(o().getDrawable(i2));
            return;
        }
        this.L0.setBackground(R().getDrawable(i2));
        this.K0.setBackground(R().getDrawable(i2));
        this.O0.setBackground(R().getDrawable(i2));
        this.M0.setBackground(R().getDrawable(i2));
        this.N0.setBackground(R().getDrawable(i2));
    }

    void U1(int i2) {
        new Thread(new b(i2)).start();
    }

    String V1(int i2) {
        String strA = d.a.a.a.a(3269298895857058085L);
        String[] stringArray = R().getStringArray(R.array.light_array);
        if (i0) {
            strA = (strA + stringArray[1]) + d.a.a.a.a(3269298874382221605L);
        }
        if (j0) {
            strA = (strA + stringArray[2]) + d.a.a.a.a(3269298878677188901L);
        }
        if (k0) {
            strA = (strA + stringArray[3]) + d.a.a.a.a(3269299965303914789L);
        }
        if (l0) {
            strA = (strA + stringArray[4]) + d.a.a.a.a(3269299935239143717L);
        }
        if (m0) {
            strA = (strA + stringArray[5]) + d.a.a.a.a(3269299922354241829L);
        }
        if (n0) {
            strA = (strA + stringArray[6]) + d.a.a.a.a(3269299926649209125L);
        }
        if (o0) {
            strA = (strA + stringArray[7]) + d.a.a.a.a(3269299913764307237L);
        }
        if (p0) {
            strA = (strA + stringArray[8]) + d.a.a.a.a(3269299883699536165L);
        }
        if (q0) {
            strA = (strA + stringArray[9]) + d.a.a.a.a(3269299870814634277L);
        }
        if (r0) {
            strA = (strA + stringArray[10]) + d.a.a.a.a(3269299875109601573L);
        }
        if (s0) {
            strA = (strA + stringArray[11]) + d.a.a.a.a(3269299862224699685L);
        }
        if (t0) {
            strA = (strA + stringArray[12]) + d.a.a.a.a(3269299832159928613L);
        }
        if (u0) {
            strA = (strA + stringArray[13]) + d.a.a.a.a(3269299819275026725L);
        }
        if (v0) {
            strA = (strA + stringArray[14]) + d.a.a.a.a(3269299823569994021L);
        }
        if (w0) {
            strA = (strA + stringArray[15]) + d.a.a.a.a(3269299810685092133L);
        }
        if (x0) {
            strA = (strA + stringArray[16]) + d.a.a.a.a(3269299780620321061L);
        }
        if (y0) {
            strA = (strA + stringArray[17]) + d.a.a.a.a(3269299767735419173L);
        }
        if (z0) {
            strA = (strA + stringArray[18]) + d.a.a.a.a(3269299772030386469L);
        }
        if (A0) {
            strA = (strA + stringArray[19]) + d.a.a.a.a(3269299759145484581L);
        }
        if (B0) {
            strA = (strA + stringArray[20]) + d.a.a.a.a(3269299729080713509L);
        }
        if (C0) {
            strA = (strA + stringArray[21]) + d.a.a.a.a(3269299716195811621L);
        }
        if (D0) {
            strA = (strA + stringArray[22]) + d.a.a.a.a(3269299720490778917L);
        }
        if (E0) {
            strA = (strA + stringArray[23]) + d.a.a.a.a(3269299707605877029L);
        }
        String str = strA + d.a.a.a.a(3269299677541105957L) + String.valueOf(i2 * 100) + d.a.a.a.a(3269299656066269477L);
        I0.add((this.S0 + 1) + d.a.a.a.a(3269299638886400293L) + str + d.a.a.a.a(3269299608821629221L));
        return str;
    }

    void W1(int i2, int i3) {
        int[] iArr = G0;
        iArr[i3] = i2;
        boolean[][] zArr = F0;
        zArr[i3][0] = i0;
        zArr[i3][1] = j0;
        zArr[i3][2] = k0;
        zArr[i3][3] = l0;
        zArr[i3][4] = m0;
        zArr[i3][5] = n0;
        zArr[i3][6] = o0;
        zArr[i3][7] = p0;
        zArr[i3][8] = q0;
        zArr[i3][9] = r0;
        zArr[i3][10] = s0;
        zArr[i3][11] = t0;
        zArr[i3][12] = u0;
        zArr[i3][13] = v0;
        zArr[i3][14] = w0;
        zArr[i3][15] = x0;
        zArr[i3][16] = y0;
        zArr[i3][17] = z0;
        zArr[i3][18] = A0;
        zArr[i3][19] = B0;
        zArr[i3][20] = C0;
        zArr[i3][21] = D0;
        zArr[i3][22] = E0;
        iArr[i3] = i2;
    }

    public void X1(XmlSerializer xmlSerializer, boolean[] zArr) throws IOException {
        String[] stringArray = MainActivity.p0(o(), Locale.GERMAN).getStringArray(R.array.light_array);
        xmlSerializer.startTag(d.a.a.a.a(3269297152100335909L), d.a.a.a.a(3269297164985237797L));
        String strA = d.a.a.a.a(3269297117740597541L);
        for (int i2 = 1; i2 < stringArray.length; i2++) {
            String strReplaceAll = stringArray[i2].replaceAll(d.a.a.a.a(3269297130625499429L), d.a.a.a.a(3269297104855695653L));
            if (zArr[i2 - 1]) {
                strA = strA + strReplaceAll + d.a.a.a.a(3269297113445630245L);
            }
        }
        xmlSerializer.text(strA);
        xmlSerializer.endTag(d.a.a.a.a(3269297087675826469L), d.a.a.a.a(3269297083380859173L));
    }

    public void Y1(String str, String str2) {
        File file = new File(Environment.getExternalStorageDirectory(), str2);
        if (file.exists()) {
            Log.d(d.a.a.a.a(3269299428433002789L), d.a.a.a.a(3269298268791832869L) + file.toString());
        } else {
            try {
                if (file.mkdir()) {
                    Log.d(d.a.a.a.a(3269298225842159909L), d.a.a.a.a(3269298165712617765L) + file.toString());
                } else {
                    Log.d(d.a.a.a.a(3269298096993141029L), d.a.a.a.a(3269298071223337253L) + file.toString());
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
        File file2 = new File(str2, d.a.a.a.a(3269297985323991333L));
        int i2 = 1;
        while (file2.exists()) {
            file2 = new File(str2, d.a.a.a.a(3269297847885037861L) + String.valueOf(i2) + d.a.a.a.a(3269298805662744869L));
            i2++;
        }
        if (file2.exists()) {
            file2.delete();
            try {
                file2.createNewFile();
            } catch (IOException e3) {
                e3.printStackTrace();
            }
        } else {
            try {
                file2.createNewFile();
            } catch (IOException e4) {
                e4.printStackTrace();
            }
        }
        try {
            BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(file2, true));
            bufferedWriter.append((CharSequence) str);
            bufferedWriter.newLine();
            bufferedWriter.flush();
            bufferedWriter.close();
            this.Q0.c(X(R.string.ExportSuccess));
        } catch (Exception e5) {
            this.Q0.c(R().getString(R.string.ExportFailed));
            e5.printStackTrace();
        }
    }

    public void Z1(boolean z2) {
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        builder.setTitle(X(R.string.FoundV7));
        builder.setMessage(X(R.string.SendToV7));
        builder.setPositiveButton(X(R.string.updateyes), new l(z2));
        builder.setNegativeButton(X(R.string.updateno), new m());
        builder.show();
    }

    void a2() {
        AlertDialog.Builder builder = new AlertDialog.Builder(v());
        builder.setTitle(X(R.string.CreateLoop));
        String[] strArr = new String[9];
        strArr[0] = d.a.a.a.a(3269297697561182501L);
        strArr[1] = d.a.a.a.a(3269297671791378725L);
        strArr[2] = d.a.a.a.a(3269297680381313317L);
        strArr[3] = d.a.a.a.a(3269297654611509541L);
        strArr[4] = d.a.a.a.a(3269297663201444133L);
        strArr[5] = d.a.a.a.a(3269297637431640357L);
        strArr[6] = d.a.a.a.a(3269297646021574949L);
        strArr[7] = d.a.a.a.a(3269297620251771173L);
        strArr[8] = d.a.a.a.a(3269297628841705765L);
        for (int i2 = 0; i2 < 9; i2++) {
            strArr[i2] = strArr[i2] + d.a.a.a.a(3269297598776934693L) + X(R.string.RepetitionNumber);
        }
        builder.setSingleChoiceItems(strArr, 0, new r());
        builder.setNegativeButton(X(android.R.string.cancel), new s());
        builder.show();
    }

    public void b2(String str) {
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        LayoutInflater.from(o());
        if (Objects.equals(str, d.a.a.a.a(3269296980301644069L))) {
            builder.setTitle(R().getString(R.string.ExportLights));
        } else {
            builder.setTitle(R().getString(R.string.ImportLights));
        }
        String[] strArrJ2 = j2();
        ArrayAdapter arrayAdapter = new ArrayAdapter(o(), android.R.layout.select_dialog_item);
        arrayAdapter.add(Environment.getExternalStorageDirectory().toString() + d.a.a.a.a(3269296950236872997L) + o().getPackageName() + d.a.a.a.a(3269296902992232741L));
        for (String str2 : strArrJ2) {
            arrayAdapter.add(str2 + d.a.a.a.a(3269296868632494373L) + o().getPackageName() + d.a.a.a.a(3269296804207984933L));
        }
        builder.setAdapter(arrayAdapter, new e(arrayAdapter, str));
        builder.show();
    }

    public void c2() {
        AlertDialog alertDialogCreate = new AlertDialog.Builder(o()).create();
        View viewInflate = LayoutInflater.from(o()).inflate(R.layout.checkbox, (ViewGroup) null);
        CheckBox checkBox = (CheckBox) viewInflate.findViewById(R.id.checkboxdisable);
        ((CheckBox) viewInflate.findViewById(R.id.checkboxaccept)).setVisibility(8);
        Button button = (Button) viewInflate.findViewById(R.id.buttonattention);
        alertDialogCreate.setView(viewInflate);
        alertDialogCreate.setCancelable(true);
        button.setEnabled(true);
        button.setVisibility(0);
        checkBox.setOnCheckedChangeListener(new t());
        button.setOnClickListener(new u(alertDialogCreate));
        ((TextView) viewInflate.findViewById(R.id.starttext)).setText(R().getString(R.string.LightControlWarning));
        alertDialogCreate.setTitle(R().getString(R.string.Attention));
        alertDialogCreate.show();
    }

    public void d2() {
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        LayoutInflater.from(o());
        builder.setTitle(R().getString(R.string.LoadSequenz));
        ArrayAdapter arrayAdapter = new ArrayAdapter(o(), android.R.layout.select_dialog_item);
        arrayAdapter.add(R().getString(R.string.save1));
        arrayAdapter.add(R().getString(R.string.save2));
        arrayAdapter.add(R().getString(R.string.save3));
        arrayAdapter.add(R().getString(R.string.save4));
        arrayAdapter.add(R().getString(R.string.save5));
        arrayAdapter.add(R().getString(R.string.save6));
        if (h0) {
            if (o1.S0.equals(d.a.a.a.a(3269299587346792741L))) {
                arrayAdapter.add(d.a.a.a.a(3269299557282021669L));
            } else {
                arrayAdapter.add(d.a.a.a.a(3269299518627316005L));
            }
        }
        arrayAdapter.add(d.a.a.a.a(3269299441317904677L));
        builder.setAdapter(arrayAdapter, new d());
        builder.show();
    }

    public void e2() {
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        LayoutInflater.from(o());
        builder.setTitle(R().getString(R.string.SaveLightArray));
        ArrayAdapter arrayAdapter = new ArrayAdapter(o(), android.R.layout.select_dialog_item);
        arrayAdapter.add(R().getString(R.string.save1));
        arrayAdapter.add(R().getString(R.string.save2));
        arrayAdapter.add(R().getString(R.string.save3));
        arrayAdapter.add(R().getString(R.string.save4));
        arrayAdapter.add(R().getString(R.string.save5));
        arrayAdapter.add(R().getString(R.string.save6));
        arrayAdapter.add(d.a.a.a.a(3269299617411563813L));
        builder.setAdapter(arrayAdapter, new c(arrayAdapter));
        builder.show();
    }

    void g2() {
        this.L0.setText(X(R.string.CreateLoop));
        this.K0.setText(X(android.R.string.cancel));
        this.O0.setVisibility(4);
        this.N0.setVisibility(4);
        this.L0.setOnClickListener(new n());
        this.K0.setOnClickListener(new o());
    }

    void h2() {
        this.L0.setText(X(R.string.PlayButton));
        this.K0.setText(X(R.string.SaveButton));
        this.O0.setVisibility(0);
        this.N0.setVisibility(0);
        this.L0.setOnClickListener(new p());
        this.K0.setOnClickListener(new q());
        this.W0 = d.a.a.a.a(3269297684676280613L);
        for (int i2 = 0; i2 < this.T0.getCount(); i2++) {
            if (this.T0.getChildAt(i2) != null) {
                this.T0.getChildAt(i2).setBackgroundColor(R().getColor(R.color.darkergrey));
            }
        }
    }

    public void i2(Context context) {
        String[] stringArray = MainActivity.v.getStringArray(R.array.light_array);
        ArrayList arrayList = new ArrayList();
        for (String str : stringArray) {
            w2 w2Var = new w2();
            w2Var.c(str);
            w2Var.b(false);
            arrayList.add(w2Var);
        }
        this.J0.setAdapter((SpinnerAdapter) new f2(context, 0, arrayList));
    }

    public String[] j2() {
        ArrayList arrayList = new ArrayList();
        if (Build.VERSION.SDK_INT >= 19) {
            for (File file : o().getExternalFilesDirs(null)) {
                try {
                    String str = file.getPath().split(d.a.a.a.a(3269297053316088101L))[0];
                    if (Build.VERSION.SDK_INT >= 21 ? Environment.isExternalStorageRemovable(file) : d.a.a.a.a(3269297014661382437L).equals(b.g.h.c.a(file))) {
                        arrayList.add(str);
                    }
                } catch (Exception unused) {
                    arrayList.add(Environment.getExternalStorageDirectory().getPath());
                }
            }
        }
        String[] strArr = new String[arrayList.size()];
        for (int i2 = 0; i2 < arrayList.size(); i2++) {
            strArr[i2] = (String) arrayList.get(i2);
        }
        return strArr;
    }

    public void m2(boolean z2) {
        this.U0.clear();
        this.S0 = 0;
        new Thread(new j(z2)).start();
    }

    void n2() {
        if (!g0.getBoolean(X(R.string.Key_ShowLightsOn), true) || a0() == null || o() == null) {
            return;
        }
        o().runOnUiThread(new f());
    }

    public void r2(boolean z2) {
        boolean z3;
        int i2 = 0;
        while (true) {
            if (this.w1) {
                z3 = false;
                break;
            }
            if (i2 > 3) {
                z3 = true;
                break;
            }
            com.e39.ak.e39ibus.app.t1.c.i(z2);
            try {
                Thread.sleep(100L);
            } catch (InterruptedException e2) {
                e2.printStackTrace();
            }
            i2++;
        }
        this.w1 = false;
        for (int i3 = 0; i3 < this.S0; i3++) {
            int[] iArr = new int[6];
            if (z2) {
                iArr[0] = 16;
            } else {
                iArr[0] = 32;
            }
            int[] iArr2 = G0;
            iArr[2] = (byte) (iArr2[i3] & 255);
            iArr[1] = (byte) ((iArr2[i3] & 65280) >> 8);
            int i4 = 3;
            int i5 = 0;
            for (int i6 = 0; i6 < 23; i6++) {
                if (F0[i3][i6]) {
                    iArr[i4] = iArr[i4] | (1 << i5);
                }
                if (i5 == 7) {
                    i4++;
                    i5 = 0;
                } else {
                    i5++;
                }
            }
            int i7 = 0;
            while (!this.w1 && !z3) {
                if (i7 > 3) {
                    z3 = true;
                    break;
                }
                com.e39.ak.e39ibus.app.t1.c.O(iArr);
                i7++;
                try {
                    Thread.sleep(100L);
                } catch (InterruptedException e3) {
                    e3.printStackTrace();
                }
            }
            this.w1 = false;
        }
        if (z3) {
            u1().runOnUiThread(new i());
            return;
        }
        androidx.fragment.app.e eVarO = o();
        Objects.requireNonNull(eVarO);
        eVarO.runOnUiThread(new h());
    }

    void s2(View view) {
        this.u1 = (RelativeLayout) view.findViewById(R.id.activelights_front);
        this.v1 = (RelativeLayout) view.findViewById(R.id.activelights_back);
        this.X0 = new ImageView(v());
        this.Y0 = new ImageView(v());
        this.Z0 = new ImageView(v());
        this.a1 = new ImageView(v());
        this.b1 = new ImageView(v());
        this.c1 = new ImageView(v());
        this.d1 = new ImageView(v());
        this.e1 = new ImageView(v());
        this.f1 = new ImageView(v());
        this.g1 = new ImageView(v());
        this.h1 = new ImageView(v());
        this.i1 = new ImageView(v());
        this.j1 = new ImageView(v());
        this.k1 = new ImageView(v());
        this.l1 = new ImageView(v());
        this.m1 = new ImageView(v());
        this.n1 = new ImageView(v());
        this.o1 = new ImageView(v());
        this.p1 = new ImageView(v());
        this.q1 = new ImageView(v());
        this.r1 = new ImageView(v());
        this.s1 = new ImageView(v());
        this.t1 = new ImageView(v());
        this.X0.setImageResource(R.drawable.bmw_m5_e39_blkv_re);
        this.Y0.setImageResource(R.drawable.bmw_m5_e39_blkv_li);
        this.Z0.setImageResource(R.drawable.bmw_m5_e39_blkh_re);
        this.a1.setImageResource(R.drawable.bmw_m5_e39_blkh_li);
        this.b1.setImageResource(R.drawable.bmw_m5_e39_slv_re);
        this.c1.setImageResource(R.drawable.bmw_m5_e39_slv_li);
        this.d1.setImageResource(R.drawable.bmw_m5_e39_slh_re);
        this.e1.setImageResource(R.drawable.bmw_m5_e39_slh_li);
        this.f1.setImageResource(R.drawable.bmw_m5_e39_al_re);
        this.g1.setImageResource(R.drawable.bmw_m5_e39_al_li);
        this.h1.setImageResource(R.drawable.bmw_m5_e39_fl_re);
        this.i1.setImageResource(R.drawable.bmw_m5_e39_fl_li);
        this.j1.setImageResource(R.drawable.bmw_m5_e39_nsw_re);
        this.k1.setImageResource(R.drawable.bmw_m5_e39_nsw_li);
        this.m1.setImageResource(R.drawable.bmw_m5_e39_nsl_li);
        this.l1.setImageResource(R.drawable.bmw_m5_e39_nsl_re);
        this.o1.setImageResource(R.drawable.bmw_m5_e39_bl_li);
        this.n1.setImageResource(R.drawable.bmw_m5_e39_bl_re);
        this.p1.setImageResource(R.drawable.bmw_m5_e39_bl_mi);
        this.r1.setImageResource(R.drawable.bmw_m5_e39_rfl_li);
        this.q1.setImageResource(R.drawable.bmw_m5_e39_rfl_re);
        this.s1.setImageResource(R.drawable.bmw_m5_e39_vorn);
        this.t1.setImageResource(R.drawable.bmw_m5_e39_hinten);
    }

    void t2(boolean[] zArr) {
        if (!g0.getBoolean(X(R.string.Key_ShowLightsOn), true) || a0() == null || o() == null) {
            return;
        }
        o().runOnUiThread(new g(zArr));
    }

    public String u2() throws IOException {
        XmlSerializer xmlSerializerNewSerializer = Xml.newSerializer();
        StringWriter stringWriter = new StringWriter();
        xmlSerializerNewSerializer.setOutput(stringWriter);
        xmlSerializerNewSerializer.startDocument(d.a.a.a.a(3269298784187908389L), Boolean.TRUE);
        xmlSerializerNewSerializer.setFeature(d.a.a.a.a(3269298775597973797L), true);
        xmlSerializerNewSerializer.startTag(d.a.a.a.a(3269298526489870629L), d.a.a.a.a(3269298539374772517L));
        for (int i2 = 0; i2 < this.S0; i2++) {
            xmlSerializerNewSerializer.startTag(d.a.a.a.a(3269298479245230373L), d.a.a.a.a(3269298474950263077L));
            xmlSerializerNewSerializer.attribute(d.a.a.a.a(3269298440590524709L), d.a.a.a.a(3269298453475426597L), String.valueOf(i2));
            X1(xmlSerializerNewSerializer, F0[i2]);
            xmlSerializerNewSerializer.startTag(d.a.a.a.a(3269298414820720933L), d.a.a.a.a(3269298393345884453L));
            xmlSerializerNewSerializer.text(String.valueOf(G0[i2] * 100));
            xmlSerializerNewSerializer.endTag(d.a.a.a.a(3269298384755949861L), d.a.a.a.a(3269298380460982565L));
            xmlSerializerNewSerializer.endTag(d.a.a.a.a(3269298337511309605L), d.a.a.a.a(3269298350396211493L));
        }
        xmlSerializerNewSerializer.endTag(d.a.a.a.a(3269297216524845349L), d.a.a.a.a(3269297212229878053L));
        xmlSerializerNewSerializer.endDocument();
        return stringWriter.toString();
    }

    @Override // androidx.fragment.app.Fragment
    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(R.layout.fragment_light_control, viewGroup, false);
        this.T0 = (ListView) viewInflate.findViewById(R.id.lightlist);
        try {
            ((MainActivity) o()).J().y(X(R.string.nav_light_control));
        } catch (NullPointerException e2) {
            e2.printStackTrace();
        }
        c1.i2(viewInflate, 0, x2.f0, 0, 0);
        this.Q0 = new e1(v());
        ArrayAdapter<String> arrayAdapter = new ArrayAdapter<>(o(), android.R.layout.simple_list_item_1);
        this.U0 = arrayAdapter;
        this.T0.setAdapter((ListAdapter) arrayAdapter);
        I0 = new ArrayList<>();
        g0 = PreferenceManager.getDefaultSharedPreferences(o());
        this.P0 = (EditText) viewInflate.findViewById(R.id.timeredit);
        this.O0 = (Button) viewInflate.findViewById(R.id.deletebutton);
        this.M0 = (Button) viewInflate.findViewById(R.id.addbutton);
        this.K0 = (Button) viewInflate.findViewById(R.id.save);
        this.L0 = (Button) viewInflate.findViewById(R.id.play);
        this.N0 = (Button) viewInflate.findViewById(R.id.loadbutton);
        this.J0 = (Spinner) viewInflate.findViewById(R.id.spinnerlightcontrol);
        this.P0.setFilters(new InputFilter[]{new c2(d.a.a.a.a(3269300643908747557L), d.a.a.a.a(3269300652498682149L), v())});
        this.P0.addTextChangedListener(new v());
        this.M0.setOnClickListener(new w());
        this.O0.setOnClickListener(new x());
        this.O0.setOnLongClickListener(new y());
        this.K0.setOnClickListener(new z());
        this.N0.setOnClickListener(new a0());
        this.L0.setOnClickListener(new b0());
        this.T0.setOnItemClickListener(new c0());
        this.T0.setOnItemLongClickListener(new a());
        i2(o());
        T1();
        s2(viewInflate);
        return viewInflate;
    }
}
