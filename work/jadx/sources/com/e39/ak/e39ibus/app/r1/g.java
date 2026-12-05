package com.e39.ak.e39ibus.app.r1;

import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import com.e39.ak.e39ibus.app.MainActivity;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.UsbService;
import com.e39.ak.e39ibus.app.c1;
import com.e39.ak.e39ibus.app.e1;
import com.e39.ak.e39ibus.app.o1;
import com.e39.ak.e39ibus.app.x2;
import java.util.Arrays;
import java.util.Collections;
import java.util.Locale;
import java.util.Objects;
import java.util.Set;

/* JADX INFO: compiled from: VehicleInfoFragment.java */
/* JADX INFO: loaded from: classes.dex */
public class g extends Fragment {
    TextView c0;
    ProgressBar d0;
    TextView e0;
    TextView f0;
    TextView g0;
    TextView h0;
    TextView i0;
    TextView j0;
    TextView k0;
    TextView l0;
    TextView m0;
    TextView n0;
    TextView o0;
    TextView p0;
    TextView q0;
    ImageView r0;
    e1 s0;
    boolean w0;
    boolean t0 = false;
    boolean u0 = false;
    int v0 = 0;
    char x0 = '9';
    int y0 = 0;
    BroadcastReceiver z0 = new f();

    /* JADX INFO: compiled from: VehicleInfoFragment.java */
    class a implements AdapterView.OnItemSelectedListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ int[] f5867b;

        a(int[] iArr) {
            this.f5867b = iArr;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(AdapterView<?> adapterView, View view, int i2, long j) {
            if (i2 != 0) {
                int[] iArr = this.f5867b;
                iArr[5] = iArr[5] | 2;
            } else {
                int[] iArr2 = this.f5867b;
                iArr2[5] = iArr2[5] & (-3);
            }
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(AdapterView<?> adapterView) {
        }
    }

    /* JADX INFO: compiled from: VehicleInfoFragment.java */
    class b implements AdapterView.OnItemSelectedListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ int[] f5869b;

        b(int[] iArr) {
            this.f5869b = iArr;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(AdapterView<?> adapterView, View view, int i2, long j) {
            if (i2 != 0) {
                int[] iArr = this.f5869b;
                iArr[5] = iArr[5] | 1;
            } else {
                int[] iArr2 = this.f5869b;
                iArr2[5] = iArr2[5] & (-2);
            }
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(AdapterView<?> adapterView) {
        }
    }

    /* JADX INFO: compiled from: VehicleInfoFragment.java */
    class c implements AdapterView.OnItemSelectedListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Spinner f5871b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ int[] f5872c;

        c(Spinner spinner, int[] iArr) {
            this.f5871b = spinner;
            this.f5872c = iArr;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(AdapterView<?> adapterView, View view, int i2, long j) {
            if (this.f5871b.getSelectedItemPosition() == 0) {
                this.f5872c[6] = 16;
            } else {
                this.f5872c[6] = 0;
            }
            if (i2 == 0) {
                return;
            }
            if (i2 == 1) {
                int[] iArr = this.f5872c;
                iArr[6] = iArr[6] + 1;
            } else {
                int[] iArr2 = this.f5872c;
                iArr2[6] = iArr2[6] + 15;
            }
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(AdapterView<?> adapterView) {
        }
    }

    /* JADX INFO: compiled from: VehicleInfoFragment.java */
    class d implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ int[] f5874b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ SharedPreferences f5875c;

        d(int[] iArr, SharedPreferences sharedPreferences) {
            this.f5874b = iArr;
            this.f5875c = sharedPreferences;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            UsbService.w(o1.l0(this.f5874b), false);
            if (this.f5875c.getStringSet(g.this.X(R.string.Key_Prog), Collections.emptySet()).isEmpty()) {
                return;
            }
            Set<String> stringSet = this.f5875c.getStringSet(g.this.X(R.string.Key_Prog), Collections.emptySet());
            String[] strArr = (String[]) stringSet.toArray(new String[stringSet.size()]);
            Log.i("Set Prog", Arrays.toString(strArr));
            o1.t(strArr);
        }
    }

    /* JADX INFO: compiled from: VehicleInfoFragment.java */
    class e implements DialogInterface.OnClickListener {
        e() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: VehicleInfoFragment.java */
    class f extends BroadcastReceiver {
        f() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (Objects.equals(intent.getAction(), "com.e39.ak.e39ibus.app.NEW_VEHINF_DATA")) {
                if (intent.hasExtra("com.e39.ak.e39ibus.app.NEW_VEHINF")) {
                    g.this.t0 = true;
                }
                if (intent.hasExtra("com.e39.ak.e39ibus.app.NEW_COUNTRYCODE")) {
                    g.this.u0 = true;
                }
                g.this.Y1();
            }
        }
    }

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.r1.g$g, reason: collision with other inner class name */
    /* JADX INFO: compiled from: VehicleInfoFragment.java */
    class ViewOnClickListenerC0149g implements View.OnClickListener {
        ViewOnClickListenerC0149g() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            g.this.U1();
        }
    }

    /* JADX INFO: compiled from: VehicleInfoFragment.java */
    class h implements View.OnClickListener {
        h() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(g.this.o());
            o1.g0 = o1.h0 - 0.2f;
            o1.f0 = o1.h0 + 0.2f;
            defaultSharedPreferences.edit().putFloat("OilLevelMax", o1.g0).apply();
            defaultSharedPreferences.edit().putFloat("OilLevelMin", o1.f0).apply();
            o1.e0 = 50;
            g.this.d0.setProgress(50);
            g.this.s0.c(g.this.X(R.string.Oillevel) + " " + g.this.X(R.string.set));
        }
    }

    /* JADX INFO: compiled from: VehicleInfoFragment.java */
    class i implements View.OnLongClickListener {
        i() {
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            o1.g0 = o1.h0;
            o1.f0 = o1.h0 + 0.4f;
            SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(g.this.o());
            defaultSharedPreferences.edit().putFloat("OilLevelMax", o1.g0).apply();
            defaultSharedPreferences.edit().putFloat("OilLevelMin", o1.f0).apply();
            o1.e0 = 100;
            g.this.d0.setProgress(100);
            g.this.s0.c(g.this.X(R.string.Oillevel) + " max " + g.this.X(R.string.set));
            return true;
        }
    }

    /* JADX INFO: compiled from: VehicleInfoFragment.java */
    class j implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ TextView f5882b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ String f5883c;

        j(TextView textView, String str) {
            this.f5882b = textView;
            this.f5883c = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f5882b.setText(this.f5883c);
        }
    }

    /* JADX INFO: compiled from: VehicleInfoFragment.java */
    class k implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ProgressBar f5885b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ int f5886c;

        k(ProgressBar progressBar, int i2) {
            this.f5885b = progressBar;
            this.f5886c = i2;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f5885b.setProgress(this.f5886c);
        }
    }

    /* JADX INFO: compiled from: VehicleInfoFragment.java */
    class l implements AdapterView.OnItemSelectedListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ int[] f5888b;

        l(int[] iArr) {
            this.f5888b = iArr;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(AdapterView<?> adapterView, View view, int i2, long j) {
            int[] iArr = this.f5888b;
            iArr[4] = o1.D0;
            switch (i2) {
                case 1:
                    iArr[4] = iArr[4] + 1;
                    break;
                case 2:
                    iArr[4] = iArr[4] + 2;
                    break;
                case 3:
                    iArr[4] = iArr[4] + 3;
                    break;
                case 4:
                    iArr[4] = iArr[4] + 4;
                    break;
                case 5:
                    iArr[4] = iArr[4] + 6;
                    break;
                case 6:
                    iArr[4] = iArr[4] + 9;
                    break;
                case 7:
                    iArr[4] = iArr[4] + 10;
                    break;
            }
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(AdapterView<?> adapterView) {
        }
    }

    /* JADX INFO: compiled from: VehicleInfoFragment.java */
    class m implements AdapterView.OnItemSelectedListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ int[] f5890b;

        m(int[] iArr) {
            this.f5890b = iArr;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(AdapterView<?> adapterView, View view, int i2, long j) {
            if (i2 != 0) {
                int[] iArr = this.f5890b;
                iArr[5] = iArr[5] & (-65);
                iArr[6] = iArr[6] & (-17);
            } else {
                int[] iArr2 = this.f5890b;
                iArr2[5] = iArr2[5] | 64;
                iArr2[6] = iArr2[6] | 16;
            }
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(AdapterView<?> adapterView) {
        }
    }

    /* JADX INFO: compiled from: VehicleInfoFragment.java */
    class n implements AdapterView.OnItemSelectedListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ int[] f5892b;

        n(int[] iArr) {
            this.f5892b = iArr;
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(AdapterView<?> adapterView, View view, int i2, long j) {
            if (i2 == 0) {
                int[] iArr = this.f5892b;
                iArr[5] = iArr[5] & (-17);
                iArr[5] = iArr[5] & (-33);
            } else {
                int[] iArr2 = this.f5892b;
                iArr2[5] = iArr2[5] | 16;
                iArr2[5] = iArr2[5] | 32;
            }
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(AdapterView<?> adapterView) {
        }
    }

    /* JADX INFO: compiled from: VehicleInfoFragment.java */
    public class o extends Thread {
        public o() {
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            while (true) {
                try {
                    g gVar = g.this;
                    if (!gVar.w0) {
                        return;
                    }
                    if (o1.e0 != gVar.y0 && !Objects.equals(o1.q0, "E46")) {
                        g gVar2 = g.this;
                        int i2 = o1.e0;
                        gVar2.y0 = i2;
                        gVar2.T1(gVar2.d0, i2);
                    }
                    char c2 = o1.Q0;
                    g gVar3 = g.this;
                    if (c2 != gVar3.x0) {
                        gVar3.x0 = c2;
                        gVar3.b2(gVar3.k0, String.valueOf(c2));
                    }
                } catch (Exception unused) {
                    return;
                }
            }
        }
    }

    /* JADX INFO: compiled from: VehicleInfoFragment.java */
    public class p extends Thread {

        /* JADX INFO: compiled from: VehicleInfoFragment.java */
        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                g gVar = g.this;
                gVar.s0.c(gVar.R().getString(R.string.vehicleinfo_read));
                g gVar2 = g.this;
                gVar2.u0 = false;
                gVar2.t0 = false;
                gVar2.Y1();
            }
        }

        public p() {
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            g.this.v0 = 0;
            System.currentTimeMillis();
            g.this.Z1();
            boolean z = false;
            for (int i2 = 0; i2 < 10; i2++) {
                g.this.Z1();
                long jCurrentTimeMillis = System.currentTimeMillis();
                while (500 + jCurrentTimeMillis > System.currentTimeMillis()) {
                    try {
                        if (o1.a0() || !g.this.t0) {
                            g gVar = g.this;
                            if (!gVar.u0 || !gVar.t0) {
                            }
                        }
                        if (g.this.o() != null) {
                            g.this.o().runOnUiThread(new a());
                            z = true;
                            break;
                        }
                    } catch (Exception e2) {
                        e2.printStackTrace();
                    }
                }
                if (z) {
                    return;
                }
            }
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void L0() {
        super.L0();
        this.w0 = false;
        Log.i("VehicleInfo", "paused");
        b.o.a.a.b(o()).e(this.z0);
    }

    @Override // androidx.fragment.app.Fragment
    public void Q0() {
        super.Q0();
        Log.i("VehicleInfo", "resumed");
        new p().start();
        this.w0 = true;
        new o().start();
        b.o.a.a.b(o()).c(this.z0, new IntentFilter("com.e39.ak.e39ibus.app.NEW_VEHINF_DATA"));
    }

    public void T1(ProgressBar progressBar, int i2) {
        if (progressBar != null) {
            o().runOnUiThread(new k(progressBar, i2));
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:8:0x01f5  */
    void U1() {
        int i2;
        int i3;
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        builder.setTitle(X(R.string.category_ike));
        LinearLayout linearLayout = new LinearLayout(v());
        linearLayout.setOrientation(1);
        Spinner spinner = new Spinner(v());
        Spinner spinner2 = new Spinner(v());
        Spinner spinner3 = new Spinner(v());
        Spinner spinner4 = new Spinner(v());
        Spinner spinner5 = new Spinner(v());
        Spinner spinner6 = new Spinner(v());
        ArrayAdapter arrayAdapter = new ArrayAdapter(o(), android.R.layout.simple_list_item_1);
        ArrayAdapter arrayAdapter2 = new ArrayAdapter(o(), android.R.layout.simple_list_item_1);
        ArrayAdapter arrayAdapter3 = new ArrayAdapter(o(), android.R.layout.simple_list_item_1);
        ArrayAdapter arrayAdapter4 = new ArrayAdapter(o(), android.R.layout.simple_list_item_1);
        ArrayAdapter arrayAdapter5 = new ArrayAdapter(o(), android.R.layout.simple_list_item_1);
        ArrayAdapter arrayAdapter6 = new ArrayAdapter(o(), android.R.layout.simple_list_item_1);
        arrayAdapter.add(X(R.string.German));
        arrayAdapter.add(X(R.string.EnglishGB));
        arrayAdapter.add(X(R.string.EnglishUS));
        arrayAdapter.add(X(R.string.Italian));
        arrayAdapter.add(X(R.string.Spanish));
        arrayAdapter.add(X(R.string.France));
        arrayAdapter.add(X(R.string.Dutch));
        arrayAdapter.add(X(R.string.Russian));
        String[] stringArray = R().getStringArray(R.array.listentries_unit_distance);
        String[] stringArray2 = R().getStringArray(R.array.listentries_unit_speed);
        String[] stringArray3 = R().getStringArray(R.array.listentries_unit_time);
        String[] stringArray4 = R().getStringArray(R.array.listentries_unit_consumption);
        String[] stringArray5 = R().getStringArray(R.array.listentries_unit_temperatur);
        arrayAdapter2.addAll(stringArray);
        arrayAdapter3.addAll(stringArray2);
        arrayAdapter4.addAll(stringArray3);
        arrayAdapter5.addAll(stringArray4);
        arrayAdapter6.addAll(stringArray5);
        spinner.setAdapter((SpinnerAdapter) arrayAdapter);
        spinner2.setAdapter((SpinnerAdapter) arrayAdapter2);
        spinner3.setAdapter((SpinnerAdapter) arrayAdapter3);
        spinner4.setAdapter((SpinnerAdapter) arrayAdapter4);
        spinner5.setAdapter((SpinnerAdapter) arrayAdapter5);
        spinner6.setAdapter((SpinnerAdapter) arrayAdapter6);
        if (MainActivity.x.equals("Light")) {
            spinner.setPopupBackgroundResource(R.color.grey);
            spinner2.setPopupBackgroundResource(R.color.grey);
            spinner3.setPopupBackgroundResource(R.color.grey);
            spinner4.setPopupBackgroundResource(R.color.grey);
            spinner5.setPopupBackgroundResource(R.color.grey);
            spinner6.setPopupBackgroundResource(R.color.grey);
        } else {
            spinner2.setPopupBackgroundResource(R.color.grey);
            spinner3.setPopupBackgroundResource(R.color.grey);
            spinner4.setPopupBackgroundResource(R.color.grey);
            spinner5.setPopupBackgroundResource(R.color.grey);
            spinner6.setPopupBackgroundResource(R.color.grey);
        }
        int[] iArr = {59, 7, 128, 21, o1.D0, 0, 0, o1.E0, 0};
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(v());
        spinner.setOnItemSelectedListener(new l(iArr));
        spinner2.setOnItemSelectedListener(new m(iArr));
        spinner3.setOnItemSelectedListener(new n(iArr));
        spinner6.setOnItemSelectedListener(new a(iArr));
        spinner4.setOnItemSelectedListener(new b(iArr));
        spinner5.setOnItemSelectedListener(new c(spinner2, iArr));
        String string = defaultSharedPreferences.getString(X(R.string.Key_language), Locale.getDefault().getDisplayLanguage());
        string.hashCode();
        switch (string) {
            case "":
                i2 = 0;
                spinner.setSelection(1);
                break;
            case "de":
                i2 = 0;
                spinner.setSelection(0);
                break;
            case "en":
                spinner.setSelection(1);
                i2 = 0;
                break;
            case "es":
                spinner.setSelection(4);
                i2 = 0;
                break;
            case "fr":
                spinner.setSelection(5);
                i2 = 0;
                break;
            case "it":
                spinner.setSelection(3);
                i2 = 0;
                break;
            case "nl":
                spinner.setSelection(6);
                i2 = 0;
                break;
            case "ru":
                spinner.setSelection(7);
                i2 = 0;
                break;
            default:
                spinner.setSelection(1);
                i2 = 0;
                break;
        }
        if (com.e39.ak.e39ibus.app.j2.a.q0.equals(arrayAdapter3.getItem(i2))) {
            spinner3.setSelection(i2);
            i3 = 1;
        } else {
            i3 = 1;
            spinner3.setSelection(1);
        }
        if (com.e39.ak.e39ibus.app.j2.a.s0.equals(arrayAdapter2.getItem(i2))) {
            spinner2.setSelection(i2);
        } else {
            spinner2.setSelection(i3);
        }
        if (com.e39.ak.e39ibus.app.j2.a.x0.equals(arrayAdapter6.getItem(i2))) {
            spinner6.setSelection(i2);
        } else {
            spinner6.setSelection(i3);
        }
        if (com.e39.ak.e39ibus.app.j2.a.A0.equals(arrayAdapter4.getItem(i2))) {
            spinner4.setSelection(i2);
        } else {
            spinner4.setSelection(i3);
        }
        if (com.e39.ak.e39ibus.app.j2.a.u0.equals(arrayAdapter5.getItem(i2))) {
            spinner5.setSelection(i2);
        } else if (com.e39.ak.e39ibus.app.j2.a.u0.equals(arrayAdapter5.getItem(i3))) {
            spinner5.setSelection(i3);
        } else {
            spinner5.setSelection(2);
        }
        TextView textView = new TextView(v());
        textView.setText(X(R.string.title_language));
        TextView textView2 = new TextView(v());
        textView2.setText(X(R.string.ChangeUnits));
        linearLayout.addView(textView);
        linearLayout.addView(spinner);
        linearLayout.addView(textView2);
        linearLayout.addView(spinner2);
        linearLayout.addView(spinner3);
        linearLayout.addView(spinner5);
        linearLayout.addView(spinner6);
        linearLayout.addView(spinner4);
        linearLayout.setPadding(50, 0, 50, 0);
        ScrollView scrollView = new ScrollView(v());
        scrollView.setPadding(50, 0, 50, 0);
        scrollView.addView(linearLayout);
        builder.setView(scrollView);
        builder.setPositiveButton(X(R.string.ok), new d(iArr, defaultSharedPreferences));
        builder.setNegativeButton(X(android.R.string.cancel), new e());
        builder.show();
    }

    void V1() {
        int iB = com.e39.ak.e39ibus.app.j2.c.b.b(R());
        a2(this.l0, iB);
        a2(this.m0, iB);
        a2(this.n0, iB);
        a2(this.o0, iB);
        a2(this.p0, iB);
        a2(this.q0, iB);
        a2(this.c0, iB);
        a2(this.e0, iB);
        a2(this.i0, iB);
        a2(this.f0, iB);
        a2(this.j0, iB);
        a2(this.g0, iB);
        a2(this.k0, iB);
        a2(this.h0, iB);
    }

    public void W1(int[] iArr) {
        o1.U(iArr);
        this.u0 = true;
    }

    public void X1(int[] iArr) {
        o1.I0(iArr);
        this.t0 = true;
    }

    public void Y1() {
        String str;
        if (Objects.equals(o1.I0, "1")) {
            str = o1.I0 + " " + R().getString(R.string.service_day);
        } else {
            str = o1.I0 + " " + R().getString(R.string.service_days);
        }
        TextView textView = this.e0;
        if (textView != null) {
            textView.setText(str);
        }
        String str2 = o1.J0;
        if (this.f0 != null) {
            this.f0.setText(str2 + " " + R().getString(R.string.service_liters));
        }
        TextView textView2 = this.g0;
        if (textView2 != null) {
            textView2.setText(o1.H0);
        }
        TextView textView3 = this.k0;
        if (textView3 != null) {
            textView3.setText(String.valueOf(o1.Q0));
        }
        TextView textView4 = this.h0;
        if (textView4 != null) {
            textView4.setText(o1.r0);
        }
        TextView textView5 = this.i0;
        if (textView5 != null) {
            textView5.setText(o1.s0);
        }
        if (this.j0 != null) {
            this.j0.setText(o1.t0 + ", " + o1.v0 + ", " + o1.u0 + ", " + o1.w0 + ", " + o1.y0);
        }
    }

    public void Z1() {
        if (!this.t0) {
            Log.i("InfoFragment", o1.q0);
            UsbService.w(o1.F0, true);
        }
        try {
            Thread.sleep(200L);
        } catch (InterruptedException e2) {
            e2.printStackTrace();
        }
        if (this.u0) {
            return;
        }
        UsbService.w(o1.p0, true);
    }

    void a2(TextView textView, int i2) {
        if (textView != null) {
            textView.setTextSize(2, i2);
        }
    }

    public void b2(TextView textView, String str) {
        if (textView != null) {
            o().runOnUiThread(new j(textView, str));
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(R.layout.fragment_vehicleinfo, viewGroup, false);
        c1.i2(viewInflate, 0, x2.f0, 0, 0);
        this.s0 = new e1(v());
        this.d0 = (ProgressBar) viewInflate.findViewById(R.id.progressBar_oil_level);
        if (MainActivity.x.equals("Light")) {
            this.d0.setBackground(R().getDrawable(R.drawable.skala_0_10_light));
        }
        try {
            ((MainActivity) o()).J().y("");
        } catch (NullPointerException e2) {
            e2.printStackTrace();
        }
        this.c0 = (TextView) viewInflate.findViewById(R.id.oil_level);
        this.l0 = (TextView) viewInflate.findViewById(R.id.model);
        this.m0 = (TextView) viewInflate.findViewById(R.id.language);
        this.n0 = (TextView) viewInflate.findViewById(R.id.units);
        this.o0 = (TextView) viewInflate.findViewById(R.id.service);
        this.q0 = (TextView) viewInflate.findViewById(R.id.gear);
        this.p0 = (TextView) viewInflate.findViewById(R.id.VIN);
        this.e0 = (TextView) viewInflate.findViewById(R.id.service_km);
        this.f0 = (TextView) viewInflate.findViewById(R.id.service_l);
        this.g0 = (TextView) viewInflate.findViewById(R.id.vin_value);
        this.h0 = (TextView) viewInflate.findViewById(R.id.model_value);
        this.i0 = (TextView) viewInflate.findViewById(R.id.language_value);
        this.j0 = (TextView) viewInflate.findViewById(R.id.units_value);
        this.k0 = (TextView) viewInflate.findViewById(R.id.gear_value);
        ImageView imageView = (ImageView) viewInflate.findViewById(R.id.settings_info);
        this.r0 = imageView;
        imageView.setOnClickListener(new ViewOnClickListenerC0149g());
        if (Objects.equals(o1.q0, "E46") && o1.e0 == 0) {
            this.d0.setVisibility(4);
            this.c0.setVisibility(4);
        } else {
            this.d0.setOnClickListener(new h());
            this.d0.setOnLongClickListener(new i());
        }
        V1();
        return viewInflate;
    }
}
