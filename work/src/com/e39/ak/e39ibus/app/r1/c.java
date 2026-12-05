package com.e39.ak.e39ibus.app.r1;

import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.pm.ResolveInfo;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.ScrollView;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TableLayout;
import android.widget.TableRow;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.widget.SwitchCompat;
import androidx.core.content.FileProvider;
import androidx.fragment.app.Fragment;
import com.e39.ak.e39ibus.app.MainActivity;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.e1;
import com.e39.ak.e39ibus.app.h1;
import com.e39.ak.e39ibus.app.i1;
import com.e39.ak.e39ibus.app.o1;
import com.google.android.material.floatingactionbutton.FloatingActionButton;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Iterator;
import java.util.Objects;

/* JADX INFO: compiled from: FaultMemory.java */
/* JADX INFO: loaded from: classes.dex */
public class c extends Fragment {
    public static boolean c0 = false;
    public static boolean d0 = false;
    public static boolean e0 = false;
    public static boolean f0 = false;
    public static boolean g0 = false;
    public static boolean h0 = false;
    public static boolean i0 = false;
    public static boolean j0 = false;
    public static boolean k0 = false;
    public static boolean l0 = false;
    public static boolean m0 = false;
    ArrayList<String> A0;
    e1 B0;
    com.e39.ak.e39ibus.app.r1.b.h C0;
    private Spinner r0;
    Button s0;
    Button t0;
    Button u0;
    SwitchCompat v0;
    FloatingActionButton w0;
    SharedPreferences x0;
    ScrollView y0;
    ArrayList<com.e39.ak.e39ibus.app.r1.b.k> z0;
    final String n0 = "FaultMemory";
    String o0 = "00";
    String p0 = "";
    String q0 = "";
    String D0 = "_____________________________________________";
    String E0 = "FaultDialog";
    String F0 = "FaultDialogDeepOBD";
    BroadcastReceiver G0 = new r();

    /* JADX INFO: compiled from: FaultMemory.java */
    class a implements DialogInterface.OnClickListener {
        a() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            new i1(c.this.X(R.string.AllECUs), c.this.o()).b();
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: FaultMemory.java */
    class b implements DialogInterface.OnClickListener {
        b() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.r1.c$c, reason: collision with other inner class name */
    /* JADX INFO: compiled from: FaultMemory.java */
    class DialogInterfaceOnClickListenerC0147c implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ SharedPreferences f5809b;

        DialogInterfaceOnClickListenerC0147c(SharedPreferences sharedPreferences) {
            this.f5809b = sharedPreferences;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            this.f5809b.edit().putString("AvailableECUs", "").apply();
            c.this.a2(new String[0]);
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: FaultMemory.java */
    class d implements DialogInterface.OnClickListener {
        d() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: FaultMemory.java */
    class e implements DialogInterface.OnClickListener {
        e() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: FaultMemory.java */
    class f implements DialogInterface.OnClickListener {
        f() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            new i1(c.this.X(R.string.AllECUs), c.this.o()).b();
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: FaultMemory.java */
    class g implements CompoundButton.OnCheckedChangeListener {
        g() {
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            c.this.x0.edit().putBoolean(c.this.E0, z).apply();
        }
    }

    /* JADX INFO: compiled from: FaultMemory.java */
    class h implements DialogInterface.OnClickListener {
        h() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: FaultMemory.java */
    class i implements CompoundButton.OnCheckedChangeListener {
        i() {
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            c.this.x0.edit().putBoolean(c.this.F0, z).apply();
        }
    }

    /* JADX INFO: compiled from: FaultMemory.java */
    class j implements DialogInterface.OnClickListener {
        j() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: FaultMemory.java */
    class k implements View.OnClickListener {
        k() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (c.this.p0.isEmpty()) {
                Toast.makeText(c.this.o(), "Ein Fehler ist aufgetreten, bitte versuche es erneut.", 0).show();
                return;
            }
            c.this.y0.removeAllViews();
            c.this.z0 = new ArrayList<>();
            c.this.w0.setVisibility(4);
            new com.e39.ak.e39ibus.app.r1.b.l(c.this.o(), c.this.C0).execute(c.this.p0);
            c.this.q0 = "";
        }
    }

    /* JADX INFO: compiled from: FaultMemory.java */
    class l implements View.OnClickListener {
        l() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            c.this.y0.removeAllViews();
            new com.e39.ak.e39ibus.app.r1.b.f(c.this.o()).execute(c.this.p0);
            c.this.A0 = new ArrayList<>();
        }
    }

    /* JADX INFO: compiled from: FaultMemory.java */
    class m implements View.OnClickListener {
        m() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            c.this.y0.removeAllViews();
            c.this.Y1();
        }
    }

    /* JADX INFO: compiled from: FaultMemory.java */
    class n implements View.OnClickListener {
        n() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            c.this.b2();
        }
    }

    /* JADX INFO: compiled from: FaultMemory.java */
    class o implements CompoundButton.OnCheckedChangeListener {
        o() {
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            if (z) {
                c.m0 = true;
                c cVar = c.this;
                if (!cVar.x0.getBoolean(cVar.F0, false) && !c.this.o().isFinishing()) {
                    c.this.X1();
                }
            } else {
                c.m0 = false;
            }
            c cVar2 = c.this;
            cVar2.x0 = androidx.preference.j.b(cVar2.o());
            String string = c.this.x0.getString("AvailableECUs", "");
            if (string == null || string.isEmpty()) {
                c.this.a2(new String[0]);
            } else {
                c.this.a2(string.split(";"));
            }
        }
    }

    /* JADX INFO: compiled from: FaultMemory.java */
    class p implements AdapterView.OnItemSelectedListener {
        p() {
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(AdapterView<?> adapterView, View view, int i2, long j) {
            c.this.p0 = adapterView.getItemAtPosition(i2).toString();
            c.this.w0.setVisibility(4);
            c.this.y0.removeAllViews();
            c cVar = c.this;
            if (cVar.p0.equals(cVar.X(R.string.ControlUnit))) {
                c.this.s0.setVisibility(4);
                c.this.t0.setVisibility(4);
                c.this.u0.setVisibility(4);
                return;
            }
            c cVar2 = c.this;
            if (!cVar2.p0.equals(cVar2.X(R.string.AllECUs))) {
                c cVar3 = c.this;
                new i1(cVar3.p0, cVar3.o()).start();
                c.this.s0.setVisibility(4);
                c.this.t0.setVisibility(4);
                c.this.u0.setVisibility(4);
                return;
            }
            String string = c.this.x0.getString("AvailableECUs", "");
            if (string != null && string.isEmpty()) {
                c.this.Y1();
            }
            c.this.u0.setVisibility(0);
            c.this.s0.setVisibility(0);
            c.this.t0.setVisibility(4);
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(AdapterView<?> adapterView) {
        }
    }

    /* JADX INFO: compiled from: FaultMemory.java */
    class q implements Comparator<String> {
        q() {
        }

        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(String str, String str2) {
            return str.compareTo(str2);
        }
    }

    /* JADX INFO: compiled from: FaultMemory.java */
    class r extends BroadcastReceiver {
        r() {
        }

        /* JADX WARN: Code duplicated, block: B:134:0x08cb  */
        /* JADX WARN: Code duplicated, block: B:182:0x099d  */
        /* JADX WARN: Code duplicated, block: B:189:0x09b0  */
        /* JADX WARN: Code duplicated, block: B:196:0x09c3  */
        /* JADX WARN: Code duplicated, block: B:203:0x09d4  */
        /* JADX WARN: Code duplicated, block: B:227:0x09c9 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:229:0x09b6 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:231:0x09a3 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:235:0x0990 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            int intExtra;
            int intExtra2;
            String[] stringArrayExtra;
            boolean z;
            int i2;
            int[] iArr;
            String[] strArrSplit;
            String[] strArrSplit2;
            String[] strArrSplit3;
            String[] strArrSplit4;
            int[] iArrI;
            int i3 = 1;
            int i4 = 0;
            if (Objects.equals(intent.getAction(), "IBUS_IDENTITY")) {
                if (intent.hasExtra("IDENT_MESSAGE")) {
                    c.this.B0.c(intent.getStringExtra("IDENT_MESSAGE"));
                } else if (intent.hasExtra("IDENT_DATA")) {
                    c.this.s0.setVisibility(0);
                    try {
                        c.this.C0 = new com.e39.ak.e39ibus.app.r1.b.h(intent.getIntArrayExtra("IDENT_DATA"));
                        c cVar = c.this;
                        com.e39.ak.e39ibus.app.r1.b.h hVar = cVar.C0;
                        hVar.k = hVar.a(cVar.p0);
                        i1.f5171b = false;
                        c cVar2 = c.this;
                        if (!cVar2.p0.equals(cVar2.X(R.string.AllECUs))) {
                            c.this.y0.removeAllViews();
                            TableLayout tableLayout = new TableLayout(c.this.v());
                            ArrayList<String[]> arrayList = new ArrayList();
                            arrayList.add(new String[]{c.this.X(R.string.ECU) + ":", c.this.C0.k});
                            arrayList.add(new String[]{c.this.X(R.string.PartNumber) + ":", c.this.C0.j});
                            arrayList.add(new String[]{c.this.X(R.string.Supplier) + ":", c.this.C0.f5784f});
                            arrayList.add(new String[]{c.this.X(R.string.ManufDate) + ":", com.e39.ak.e39ibus.app.d3.c.a.b(new int[]{c.this.C0.f5782d}) + "/" + com.e39.ak.e39ibus.app.d3.c.a.b(new int[]{c.this.C0.f5783e})});
                            StringBuilder sb = new StringBuilder();
                            sb.append(c.this.X(R.string.BusIndex));
                            sb.append(":");
                            arrayList.add(new String[]{sb.toString(), com.e39.ak.e39ibus.app.d3.c.a.b(new int[]{c.this.C0.f5781c})});
                            arrayList.add(new String[]{c.this.X(R.string.CodingIndex) + ":", com.e39.ak.e39ibus.app.d3.c.a.b(new int[]{c.this.C0.f5779a})});
                            arrayList.add(new String[]{c.this.X(R.string.DiagIndex) + ":", com.e39.ak.e39ibus.app.d3.c.a.b(new int[]{c.this.C0.f5780b})});
                            arrayList.add(new String[]{c.this.X(R.string.SoftwareNumber) + ":", com.e39.ak.e39ibus.app.d3.c.a.b(new int[]{c.this.C0.f5787i})});
                            arrayList.add(new String[]{c.this.X(R.string.HardwareNumber) + ":", com.e39.ak.e39ibus.app.d3.c.a.b(new int[]{c.this.C0.f5786h})});
                            for (String[] strArr : arrayList) {
                                TableRow tableRow = new TableRow(c.this.v());
                                TextView textView = new TextView(c.this.v());
                                TextView textView2 = new TextView(c.this.v());
                                textView2.setGravity(8388613);
                                textView.setText(strArr[0]);
                                textView2.setText(strArr[1]);
                                tableRow.addView(textView);
                                tableRow.addView(textView2);
                                tableLayout.addView(tableRow);
                            }
                            c.this.y0.addView(tableLayout);
                        }
                    } catch (Exception unused) {
                    }
                } else if (intent.hasExtra("IDENT_ECU_LIST")) {
                    String[] stringArrayExtra2 = intent.getStringArrayExtra("IDENT_ECU_LIST");
                    c.this.a2(stringArrayExtra2);
                    c.this.Z1(stringArrayExtra2);
                } else if (intent.hasExtra("IDENT_NAMES")) {
                    i1.f5171b = false;
                    c.this.C0 = new com.e39.ak.e39ibus.app.r1.b.h();
                    try {
                        if (intent.hasExtra("ID_COD_INDEX")) {
                            c.this.C0.f5779a = Integer.parseInt(intent.getStringExtra("ID_COD_INDEX"), 16);
                        }
                        if (intent.hasExtra("ID_BUS_INDEX")) {
                            c.this.C0.f5781c = Integer.parseInt(intent.getStringExtra("ID_BUS_INDEX"), 16);
                        }
                        if (intent.hasExtra("ID_DIAG_INDEX")) {
                            c.this.C0.f5780b = Integer.parseInt(intent.getStringExtra("ID_DIAG_INDEX"), 16);
                        }
                        if (intent.hasExtra("ID_SW_NR")) {
                            c.this.C0.f5787i = Integer.parseInt(intent.getStringExtra("ID_SW_NR"), 16);
                        }
                        if (intent.hasExtra("ID_HW_NR")) {
                            c.this.C0.f5786h = Integer.parseInt(intent.getStringExtra("ID_HW_NR"), 16);
                        }
                        if (intent.hasExtra("ID_DATUM_KW")) {
                            c.this.C0.f5782d = Integer.parseInt(intent.getStringExtra("ID_DATUM_KW"), 16);
                        }
                        if (intent.hasExtra("ID_DATUM_JAHR")) {
                            c.this.C0.f5783e = Integer.parseInt(intent.getStringExtra("ID_DATUM_JAHR"), 16);
                        }
                        if (intent.hasExtra("ID_LIEF_NR")) {
                            c.this.C0.f5785g = Integer.parseInt(intent.getStringExtra("ID_LIEF_NR"));
                        }
                    } catch (Exception e2) {
                        e2.printStackTrace();
                    }
                    if (intent.hasExtra("ID_LIEF_TEXT")) {
                        c.this.C0.f5784f = intent.getStringExtra("ID_LIEF_TEXT");
                    }
                    if (intent.hasExtra("ID_BMW_NR")) {
                        c.this.C0.j = intent.getStringExtra("ID_BMW_NR");
                    }
                    if (intent.hasExtra("VARIANTE")) {
                        c.this.C0.k = intent.getStringExtra("VARIANTE");
                    }
                    c cVar3 = c.this;
                    if (!cVar3.p0.equals(cVar3.X(R.string.AllECUs))) {
                        c.this.y0.removeAllViews();
                        TableLayout tableLayout2 = new TableLayout(c.this.v());
                        ArrayList<String[]> arrayList2 = new ArrayList();
                        arrayList2.add(new String[]{c.this.X(R.string.ECU) + ":", c.this.C0.k});
                        arrayList2.add(new String[]{c.this.X(R.string.PartNumber) + ":", c.this.C0.j});
                        arrayList2.add(new String[]{c.this.X(R.string.Supplier) + ":", c.this.C0.f5784f});
                        arrayList2.add(new String[]{c.this.X(R.string.ManufDate) + ":", com.e39.ak.e39ibus.app.d3.c.a.b(new int[]{c.this.C0.f5782d}) + "/" + com.e39.ak.e39ibus.app.d3.c.a.b(new int[]{c.this.C0.f5783e})});
                        StringBuilder sb2 = new StringBuilder();
                        sb2.append(c.this.X(R.string.BusIndex));
                        sb2.append(":");
                        arrayList2.add(new String[]{sb2.toString(), com.e39.ak.e39ibus.app.d3.c.a.b(new int[]{c.this.C0.f5781c})});
                        arrayList2.add(new String[]{c.this.X(R.string.CodingIndex) + ":", com.e39.ak.e39ibus.app.d3.c.a.b(new int[]{c.this.C0.f5779a})});
                        arrayList2.add(new String[]{c.this.X(R.string.DiagIndex) + ":", com.e39.ak.e39ibus.app.d3.c.a.b(new int[]{c.this.C0.f5780b})});
                        arrayList2.add(new String[]{c.this.X(R.string.SoftwareNumber) + ":", com.e39.ak.e39ibus.app.d3.c.a.b(new int[]{c.this.C0.f5787i})});
                        arrayList2.add(new String[]{c.this.X(R.string.HardwareNumber) + ":", com.e39.ak.e39ibus.app.d3.c.a.b(new int[]{c.this.C0.f5786h})});
                        for (String[] strArr2 : arrayList2) {
                            TableRow tableRow2 = new TableRow(c.this.v());
                            TextView textView3 = new TextView(c.this.v());
                            TextView textView4 = new TextView(c.this.v());
                            textView4.setGravity(8388613);
                            textView3.setText(strArr2[0]);
                            textView4.setText(strArr2[1]);
                            tableRow2.addView(textView3);
                            tableRow2.addView(textView4);
                            tableLayout2.addView(tableRow2);
                        }
                        c.this.y0.addView(tableLayout2);
                    }
                    c.this.s0.setVisibility(0);
                }
            }
            if (Objects.equals(intent.getAction(), "IBUS_FAULTS")) {
                if (intent.hasExtra("FAULT_DELETED")) {
                    c.l0 = true;
                    if (c.f0) {
                        TableLayout tableLayout3 = new TableLayout(c.this.v());
                        TableRow tableRow3 = new TableRow(c.this.v());
                        TextView textView5 = new TextView(c.this.v());
                        if (Build.VERSION.SDK_INT >= 23) {
                            textView5.setTextColor(c.this.R().getColor(R.color.accent_color, c.this.o().getTheme()));
                        } else {
                            textView5.setTextColor(c.this.R().getColor(R.color.accent_color));
                        }
                        textView5.setTextSize(20.0f);
                        textView5.setText(c.this.X(R.string.DeleteFaultMemorySuccess));
                        tableRow3.addView(textView5);
                        tableLayout3.addView(tableRow3);
                        if (intent.hasExtra("JOB_STATUS") && intent.hasExtra("VARIANTE")) {
                            tableRow3 = new TableRow(c.this.v());
                            TextView textView6 = new TextView(c.this.v());
                            tableRow3.addView(textView6);
                            textView6.setText(intent.getStringExtra("VARIANTE") + ": " + intent.getStringExtra("JOB_STATUS"));
                        }
                        c cVar4 = c.this;
                        if (!cVar4.p0.equals(cVar4.X(R.string.AllECUs)) || c.this.y0.getChildCount() == 0) {
                            if (tableLayout3.getChildAt(0) != tableRow3) {
                                tableLayout3.addView(tableRow3);
                            }
                            c.this.y0.addView(tableLayout3);
                        } else {
                            tableLayout3.removeAllViews();
                            tableLayout3.addView(tableRow3);
                            TableRow tableRow4 = new TableRow(c.this.v());
                            tableRow4.addView(new TextView(c.this.v()));
                            tableLayout3.addView(tableRow4, 0);
                            TableRow tableRow5 = new TableRow(c.this.v());
                            tableRow5.addView(new TextView(c.this.v()));
                            tableLayout3.addView(tableRow5, 0);
                            TableLayout tableLayout4 = (TableLayout) c.this.y0.getChildAt(0);
                            int childCount = tableLayout3.getChildCount();
                            TableRow[] tableRowArr = new TableRow[childCount];
                            for (int i5 = 0; i5 < tableLayout3.getChildCount(); i5++) {
                                tableRowArr[i5] = (TableRow) tableLayout3.getChildAt(i5);
                            }
                            tableLayout3.removeAllViews();
                            while (i4 < childCount) {
                                tableLayout4.addView(tableRowArr[i4]);
                                i4++;
                            }
                        }
                        c cVar5 = c.this;
                        cVar5.B0.c(cVar5.X(R.string.DeleteFaultMemorySuccess));
                        return;
                    }
                    return;
                }
                if (c.c0) {
                    if (c.m0 && intent.hasExtra("ECU_NAME")) {
                        String stringExtra = intent.getStringExtra("ECU_NAME");
                        if (c.this.q0.equals(stringExtra)) {
                            c cVar6 = c.this;
                            if (cVar6.p0.equals(cVar6.X(R.string.AllECUs))) {
                                return;
                            }
                        }
                        c.this.q0 = stringExtra;
                    }
                    if (intent.hasExtra("FAULT_ERROR")) {
                        c cVar7 = c.this;
                        if (cVar7.p0.equals(cVar7.X(R.string.AllECUs)) && c.this.y0.getChildCount() != 0) {
                            TextView textView7 = (TextView) ((TableRow) ((TableLayout) c.this.y0.getChildAt(0)).getChildAt(0)).getChildAt(0);
                            textView7.setText(textView7.getText().toString() + intent.getStringExtra("FAULT_ERROR") + "\n");
                            return;
                        }
                        TableLayout tableLayout5 = new TableLayout(c.this.v());
                        TableRow tableRow6 = new TableRow(c.this.v());
                        TextView textView8 = new TextView(c.this.v());
                        textView8.setText(intent.getStringExtra(new String("FAULT_ERROR") + "\n"));
                        tableRow6.addView(textView8);
                        tableLayout5.addView(tableRow6);
                        c.this.y0.removeAllViews();
                        c.this.y0.addView(tableLayout5);
                        c cVar8 = c.this;
                        cVar8.B0.c(cVar8.X(R.string.ReadFaultMemorySuccess));
                        return;
                    }
                    int[] intArrayExtra = new int[0];
                    Log.i("FaultCode", intent.toString() + " " + com.e39.ak.e39ibus.app.d3.c.a.b(intent.getIntArrayExtra("FAULTCODE")));
                    Bundle extras = intent.getExtras();
                    for (String str : extras.keySet()) {
                        try {
                            Log.i("Array ExtraIntent", str + " = \"" + Arrays.toString((String[]) extras.get(str)) + "\"");
                        } catch (Exception unused2) {
                            Log.i("Extra Intent", str + " = \"" + extras.get(str) + "\"");
                        }
                    }
                    if (intent.hasExtra("NUMBER_OF_FAULTCODES")) {
                        try {
                            if (c.m0) {
                                intExtra = 0;
                            } else {
                                intExtra = intent.getIntExtra("NUMBER_OF_FAULTCODES", 0);
                            }
                        } catch (Exception unused3) {
                        }
                    } else {
                        intExtra = 0;
                    }
                    if (intent.hasExtra("FAULTCODE")) {
                        intArrayExtra = intent.getIntArrayExtra("FAULTCODE");
                    }
                    if (intent.hasExtra("FAULTNUMBER")) {
                        intExtra2 = intent.getIntExtra("FAULTNUMBER", 0);
                        if (c.f0) {
                            intExtra2 += 9;
                        }
                    } else {
                        intExtra2 = 0;
                    }
                    if (c.m0 && intent.hasExtra("FAULT_LOCATIONS") && intent.hasExtra("FAULT_TYPES")) {
                        String[] stringArrayExtra3 = intent.getStringArrayExtra("FAULT_LOCATIONS");
                        String[] stringArrayExtra4 = intent.getStringArrayExtra("FAULT_TYPES");
                        String[] stringArrayExtra5 = intent.getStringArrayExtra("ENVIRONMENTAL_CONDITIONS");
                        String[] stringArrayExtra6 = intent.getStringArrayExtra("ENVIRONMENTAL_VALUES");
                        String[] stringArrayExtra7 = intent.getStringArrayExtra("ENVIRONMENTAL_UNITS");
                        String[] stringArrayExtra8 = intent.getStringArrayExtra("FAULT_CODES");
                        if (stringArrayExtra8 == null) {
                            stringArrayExtra = intent.getStringArrayExtra("FAULT_CODES_NO");
                            z = true;
                        } else {
                            stringArrayExtra = stringArrayExtra8;
                            z = false;
                        }
                        String[] stringArrayExtra9 = intent.getStringArrayExtra("NUMBER_OF_FAULTCODES");
                        String stringExtra2 = intent.hasExtra("LOGISTIC_COUNTER") ? intent.getStringExtra("LOGISTIC_COUNTER") : "-1";
                        int i6 = 0;
                        while (true) {
                            if (i6 >= (stringArrayExtra3 != null ? stringArrayExtra3.length : 0)) {
                                break;
                            }
                            if (stringArrayExtra3[i6].isEmpty()) {
                                i2 = i6;
                            } else {
                                int[] iArr2 = new int[i4];
                                String[] strArr3 = new String[i4];
                                String[] strArr4 = new String[i4];
                                String[] strArr5 = new String[i4];
                                String[] strArr6 = new String[i4];
                                try {
                                    if (stringArrayExtra[i6] != null) {
                                        if (z) {
                                            try {
                                                iArrI = new int[i3];
                                                iArrI[i4] = Integer.parseInt(stringArrayExtra[i6]);
                                            } catch (Exception e3) {
                                                e3.printStackTrace();
                                                iArr = iArr2;
                                            }
                                        } else {
                                            iArrI = o1.i(stringArrayExtra[i6].replaceAll(" ", ""));
                                        }
                                        iArr = iArrI;
                                        if (stringArrayExtra4[i6] != null) {
                                            try {
                                                strArrSplit = stringArrayExtra4[i6].split("\r\n");
                                            } catch (Exception e4) {
                                                e4.printStackTrace();
                                                strArrSplit = strArr3;
                                            }
                                            if (stringArrayExtra5[i6] != null) {
                                                try {
                                                    strArrSplit2 = stringArrayExtra5[i6].split("\r\n");
                                                } catch (Exception e5) {
                                                    e5.printStackTrace();
                                                    strArrSplit2 = strArr4;
                                                }
                                                if (stringArrayExtra6[i6] != null) {
                                                    try {
                                                        strArrSplit3 = stringArrayExtra6[i6].split("\r\n");
                                                    } catch (Exception e6) {
                                                        e6.printStackTrace();
                                                        strArrSplit3 = strArr5;
                                                    }
                                                    if (stringArrayExtra7[i6] != null) {
                                                        try {
                                                            strArrSplit4 = stringArrayExtra7[i6].split("\r\n");
                                                        } catch (Exception e7) {
                                                            e7.printStackTrace();
                                                            strArrSplit4 = strArr6;
                                                        }
                                                    } else {
                                                        strArrSplit4 = strArr6;
                                                    }
                                                    i2 = i6;
                                                    try {
                                                        c.this.z0.add(new com.e39.ak.e39ibus.app.r1.b.k(Integer.parseInt(stringArrayExtra9[i6]), intExtra2, Integer.parseInt(stringExtra2), iArr, stringArrayExtra3[i6], strArrSplit, strArrSplit2, strArrSplit3, strArrSplit4));
                                                    } catch (Exception e8) {
                                                        e = e8;
                                                        e.printStackTrace();
                                                    }
                                                } else {
                                                    strArrSplit3 = strArr5;
                                                    if (stringArrayExtra7[i6] != null) {
                                                        strArrSplit4 = stringArrayExtra7[i6].split("\r\n");
                                                    } else {
                                                        strArrSplit4 = strArr6;
                                                    }
                                                    i2 = i6;
                                                    c.this.z0.add(new com.e39.ak.e39ibus.app.r1.b.k(Integer.parseInt(stringArrayExtra9[i6]), intExtra2, Integer.parseInt(stringExtra2), iArr, stringArrayExtra3[i6], strArrSplit, strArrSplit2, strArrSplit3, strArrSplit4));
                                                }
                                            } else {
                                                strArrSplit2 = strArr4;
                                                if (stringArrayExtra6[i6] != null) {
                                                    strArrSplit3 = stringArrayExtra6[i6].split("\r\n");
                                                    if (stringArrayExtra7[i6] != null) {
                                                        strArrSplit4 = stringArrayExtra7[i6].split("\r\n");
                                                    } else {
                                                        strArrSplit4 = strArr6;
                                                    }
                                                    i2 = i6;
                                                    c.this.z0.add(new com.e39.ak.e39ibus.app.r1.b.k(Integer.parseInt(stringArrayExtra9[i6]), intExtra2, Integer.parseInt(stringExtra2), iArr, stringArrayExtra3[i6], strArrSplit, strArrSplit2, strArrSplit3, strArrSplit4));
                                                } else {
                                                    strArrSplit3 = strArr5;
                                                    if (stringArrayExtra7[i6] != null) {
                                                        strArrSplit4 = stringArrayExtra7[i6].split("\r\n");
                                                    } else {
                                                        strArrSplit4 = strArr6;
                                                    }
                                                    i2 = i6;
                                                    c.this.z0.add(new com.e39.ak.e39ibus.app.r1.b.k(Integer.parseInt(stringArrayExtra9[i6]), intExtra2, Integer.parseInt(stringExtra2), iArr, stringArrayExtra3[i6], strArrSplit, strArrSplit2, strArrSplit3, strArrSplit4));
                                                }
                                            }
                                        } else {
                                            strArrSplit = strArr3;
                                            if (stringArrayExtra5[i6] != null) {
                                                strArrSplit2 = stringArrayExtra5[i6].split("\r\n");
                                                if (stringArrayExtra6[i6] != null) {
                                                    strArrSplit3 = stringArrayExtra6[i6].split("\r\n");
                                                    if (stringArrayExtra7[i6] != null) {
                                                        strArrSplit4 = stringArrayExtra7[i6].split("\r\n");
                                                    } else {
                                                        strArrSplit4 = strArr6;
                                                    }
                                                    i2 = i6;
                                                    c.this.z0.add(new com.e39.ak.e39ibus.app.r1.b.k(Integer.parseInt(stringArrayExtra9[i6]), intExtra2, Integer.parseInt(stringExtra2), iArr, stringArrayExtra3[i6], strArrSplit, strArrSplit2, strArrSplit3, strArrSplit4));
                                                } else {
                                                    strArrSplit3 = strArr5;
                                                    if (stringArrayExtra7[i6] != null) {
                                                        strArrSplit4 = stringArrayExtra7[i6].split("\r\n");
                                                    } else {
                                                        strArrSplit4 = strArr6;
                                                    }
                                                    i2 = i6;
                                                    c.this.z0.add(new com.e39.ak.e39ibus.app.r1.b.k(Integer.parseInt(stringArrayExtra9[i6]), intExtra2, Integer.parseInt(stringExtra2), iArr, stringArrayExtra3[i6], strArrSplit, strArrSplit2, strArrSplit3, strArrSplit4));
                                                }
                                            } else {
                                                strArrSplit2 = strArr4;
                                                if (stringArrayExtra6[i6] != null) {
                                                    strArrSplit3 = stringArrayExtra6[i6].split("\r\n");
                                                    if (stringArrayExtra7[i6] != null) {
                                                        strArrSplit4 = stringArrayExtra7[i6].split("\r\n");
                                                    } else {
                                                        strArrSplit4 = strArr6;
                                                    }
                                                    i2 = i6;
                                                    c.this.z0.add(new com.e39.ak.e39ibus.app.r1.b.k(Integer.parseInt(stringArrayExtra9[i6]), intExtra2, Integer.parseInt(stringExtra2), iArr, stringArrayExtra3[i6], strArrSplit, strArrSplit2, strArrSplit3, strArrSplit4));
                                                } else {
                                                    strArrSplit3 = strArr5;
                                                    if (stringArrayExtra7[i6] != null) {
                                                        strArrSplit4 = stringArrayExtra7[i6].split("\r\n");
                                                    } else {
                                                        strArrSplit4 = strArr6;
                                                    }
                                                    i2 = i6;
                                                    c.this.z0.add(new com.e39.ak.e39ibus.app.r1.b.k(Integer.parseInt(stringArrayExtra9[i6]), intExtra2, Integer.parseInt(stringExtra2), iArr, stringArrayExtra3[i6], strArrSplit, strArrSplit2, strArrSplit3, strArrSplit4));
                                                }
                                            }
                                        }
                                    } else {
                                        iArr = iArr2;
                                        if (stringArrayExtra4[i6] != null) {
                                            strArrSplit = stringArrayExtra4[i6].split("\r\n");
                                            if (stringArrayExtra5[i6] != null) {
                                                strArrSplit2 = stringArrayExtra5[i6].split("\r\n");
                                                if (stringArrayExtra6[i6] != null) {
                                                    strArrSplit3 = stringArrayExtra6[i6].split("\r\n");
                                                    if (stringArrayExtra7[i6] != null) {
                                                        strArrSplit4 = stringArrayExtra7[i6].split("\r\n");
                                                    } else {
                                                        strArrSplit4 = strArr6;
                                                    }
                                                    i2 = i6;
                                                    c.this.z0.add(new com.e39.ak.e39ibus.app.r1.b.k(Integer.parseInt(stringArrayExtra9[i6]), intExtra2, Integer.parseInt(stringExtra2), iArr, stringArrayExtra3[i6], strArrSplit, strArrSplit2, strArrSplit3, strArrSplit4));
                                                } else {
                                                    strArrSplit3 = strArr5;
                                                    if (stringArrayExtra7[i6] != null) {
                                                        strArrSplit4 = stringArrayExtra7[i6].split("\r\n");
                                                    } else {
                                                        strArrSplit4 = strArr6;
                                                    }
                                                    i2 = i6;
                                                    c.this.z0.add(new com.e39.ak.e39ibus.app.r1.b.k(Integer.parseInt(stringArrayExtra9[i6]), intExtra2, Integer.parseInt(stringExtra2), iArr, stringArrayExtra3[i6], strArrSplit, strArrSplit2, strArrSplit3, strArrSplit4));
                                                }
                                            } else {
                                                strArrSplit2 = strArr4;
                                                if (stringArrayExtra6[i6] != null) {
                                                    strArrSplit3 = stringArrayExtra6[i6].split("\r\n");
                                                    if (stringArrayExtra7[i6] != null) {
                                                        strArrSplit4 = stringArrayExtra7[i6].split("\r\n");
                                                    } else {
                                                        strArrSplit4 = strArr6;
                                                    }
                                                    i2 = i6;
                                                    c.this.z0.add(new com.e39.ak.e39ibus.app.r1.b.k(Integer.parseInt(stringArrayExtra9[i6]), intExtra2, Integer.parseInt(stringExtra2), iArr, stringArrayExtra3[i6], strArrSplit, strArrSplit2, strArrSplit3, strArrSplit4));
                                                } else {
                                                    strArrSplit3 = strArr5;
                                                    if (stringArrayExtra7[i6] != null) {
                                                        strArrSplit4 = stringArrayExtra7[i6].split("\r\n");
                                                    } else {
                                                        strArrSplit4 = strArr6;
                                                    }
                                                    i2 = i6;
                                                    c.this.z0.add(new com.e39.ak.e39ibus.app.r1.b.k(Integer.parseInt(stringArrayExtra9[i6]), intExtra2, Integer.parseInt(stringExtra2), iArr, stringArrayExtra3[i6], strArrSplit, strArrSplit2, strArrSplit3, strArrSplit4));
                                                }
                                            }
                                        } else {
                                            strArrSplit = strArr3;
                                            if (stringArrayExtra5[i6] != null) {
                                                strArrSplit2 = stringArrayExtra5[i6].split("\r\n");
                                                if (stringArrayExtra6[i6] != null) {
                                                    strArrSplit3 = stringArrayExtra6[i6].split("\r\n");
                                                    if (stringArrayExtra7[i6] != null) {
                                                        strArrSplit4 = stringArrayExtra7[i6].split("\r\n");
                                                    } else {
                                                        strArrSplit4 = strArr6;
                                                    }
                                                    i2 = i6;
                                                    c.this.z0.add(new com.e39.ak.e39ibus.app.r1.b.k(Integer.parseInt(stringArrayExtra9[i6]), intExtra2, Integer.parseInt(stringExtra2), iArr, stringArrayExtra3[i6], strArrSplit, strArrSplit2, strArrSplit3, strArrSplit4));
                                                } else {
                                                    strArrSplit3 = strArr5;
                                                    if (stringArrayExtra7[i6] != null) {
                                                        strArrSplit4 = stringArrayExtra7[i6].split("\r\n");
                                                    } else {
                                                        strArrSplit4 = strArr6;
                                                    }
                                                    i2 = i6;
                                                    c.this.z0.add(new com.e39.ak.e39ibus.app.r1.b.k(Integer.parseInt(stringArrayExtra9[i6]), intExtra2, Integer.parseInt(stringExtra2), iArr, stringArrayExtra3[i6], strArrSplit, strArrSplit2, strArrSplit3, strArrSplit4));
                                                }
                                            } else {
                                                strArrSplit2 = strArr4;
                                                if (stringArrayExtra6[i6] != null) {
                                                    strArrSplit3 = stringArrayExtra6[i6].split("\r\n");
                                                    if (stringArrayExtra7[i6] != null) {
                                                        strArrSplit4 = stringArrayExtra7[i6].split("\r\n");
                                                    } else {
                                                        strArrSplit4 = strArr6;
                                                    }
                                                    i2 = i6;
                                                    c.this.z0.add(new com.e39.ak.e39ibus.app.r1.b.k(Integer.parseInt(stringArrayExtra9[i6]), intExtra2, Integer.parseInt(stringExtra2), iArr, stringArrayExtra3[i6], strArrSplit, strArrSplit2, strArrSplit3, strArrSplit4));
                                                } else {
                                                    strArrSplit3 = strArr5;
                                                    if (stringArrayExtra7[i6] != null) {
                                                        strArrSplit4 = stringArrayExtra7[i6].split("\r\n");
                                                    } else {
                                                        strArrSplit4 = strArr6;
                                                    }
                                                    i2 = i6;
                                                    c.this.z0.add(new com.e39.ak.e39ibus.app.r1.b.k(Integer.parseInt(stringArrayExtra9[i6]), intExtra2, Integer.parseInt(stringExtra2), iArr, stringArrayExtra3[i6], strArrSplit, strArrSplit2, strArrSplit3, strArrSplit4));
                                                }
                                            }
                                        }
                                    }
                                } catch (Exception e9) {
                                    e = e9;
                                    i2 = i6;
                                    e.printStackTrace();
                                    i6 = i2 + 1;
                                    i3 = 1;
                                    i4 = 0;
                                }
                            }
                            i6 = i2 + 1;
                            i3 = 1;
                            i4 = 0;
                        }
                    } else if (intExtra != 0) {
                        c.this.z0.add(new com.e39.ak.e39ibus.app.r1.b.k(intExtra, intExtra2, intArrayExtra));
                    }
                    if (intent.hasExtra("LAST_FAULT")) {
                        c.l0 = true;
                        c.c0 = false;
                    }
                    if (c.f0 && intent.hasExtra("LAST_FAULT")) {
                        c.this.c2(intent);
                    }
                }
            }
        }
    }

    /* JADX INFO: compiled from: FaultMemory.java */
    class s implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ TableLayout f5826b;

        /* JADX INFO: compiled from: FaultMemory.java */
        class a implements Runnable {
            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                c cVar = c.this;
                if (!cVar.p0.equals(cVar.X(R.string.AllECUs)) || c.this.y0.getChildCount() == 0) {
                    c.this.y0.removeAllViews();
                    s sVar = s.this;
                    c.this.y0.addView(sVar.f5826b);
                    c cVar2 = c.this;
                    cVar2.B0.c(cVar2.X(R.string.ReadFaultMemorySuccess));
                } else {
                    TableRow tableRow = new TableRow(c.this.v());
                    TextView textView = new TextView(c.this.v());
                    textView.setText(c.this.D0);
                    tableRow.addView(textView);
                    s.this.f5826b.addView(tableRow, 0);
                    TableRow tableRow2 = new TableRow(c.this.v());
                    TextView textView2 = new TextView(c.this.v());
                    textView2.setText(c.this.D0);
                    tableRow2.addView(textView2);
                    s.this.f5826b.addView(tableRow2, 0);
                    TableLayout tableLayout = (TableLayout) c.this.y0.getChildAt(0);
                    int childCount = s.this.f5826b.getChildCount();
                    TableRow[] tableRowArr = new TableRow[childCount];
                    for (int i2 = 0; i2 < s.this.f5826b.getChildCount(); i2++) {
                        tableRowArr[i2] = (TableRow) s.this.f5826b.getChildAt(i2);
                    }
                    s.this.f5826b.removeAllViews();
                    for (int i3 = 0; i3 < childCount; i3++) {
                        tableLayout.addView(tableRowArr[i3]);
                    }
                }
                c.this.t0.setVisibility(0);
                c.this.w0.setVisibility(0);
            }
        }

        s(TableLayout tableLayout) {
            this.f5826b = tableLayout;
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code duplicated, block: B:10:0x006c  */
        @Override // java.lang.Runnable
        public void run() {
            String strF;
            String strG;
            String[] strArrF;
            for (int i2 = 0; i2 < c.this.z0.size(); i2++) {
                String[] strArrC = new String[0];
                String[] strArr = new String[0];
                String[] strArr2 = new String[0];
                String[] strArr3 = new String[0];
                if (!c.m0) {
                    String str = c.this.p0;
                    str.hashCode();
                    switch (str) {
                        case "GM":
                            c cVar = c.this;
                            strG = com.e39.ak.e39ibus.app.r1.b.b.g(cVar.C0.a(cVar.p0), c.this.z0.get(i2).f5795d[0]);
                            strArrF = new String[]{com.e39.ak.e39ibus.app.r1.b.b.c(c.this.z0.get(i2).f5795d[1])};
                            break;
                        case "DSP":
                            c cVar2 = c.this;
                            strF = com.e39.ak.e39ibus.app.r1.b.a.f(cVar2.C0.f5780b, cVar2.z0.get(i2).f5795d[0]);
                            c cVar3 = c.this;
                            if (cVar3.C0.f5780b != 1) {
                                strArrC = new String[]{com.e39.ak.e39ibus.app.r1.b.a.d(cVar3.z0.get(i2).f5795d[1])};
                            }
                            String str2 = strF;
                            strArrF = strArrC;
                            strG = str2;
                            break;
                        case "PDC":
                            c cVar4 = c.this;
                            if (cVar4.C0.f5780b != 0) {
                                int iG = com.e39.ak.e39ibus.app.r1.b.e.g(cVar4.z0.get(i2).f5793b);
                                strF = com.e39.ak.e39ibus.app.r1.b.e.a(iG);
                                strArrC = com.e39.ak.e39ibus.app.r1.b.e.c(iG, c.this.z0.get(i2).f5795d[1]);
                                String str3 = strF;
                                strArrF = strArrC;
                                strG = str3;
                                break;
                            } else {
                                strG = com.e39.ak.e39ibus.app.r1.b.e.d(cVar4.z0.get(i2).f5795d[0]);
                                strArrF = com.e39.ak.e39ibus.app.r1.b.e.f(c.this.z0.get(i2).f5795d[0], c.this.z0.get(i2).f5795d[1]);
                                break;
                            }
                            break;
                        case "IHKA":
                            c cVar5 = c.this;
                            strG = com.e39.ak.e39ibus.app.r1.b.c.a(cVar5.C0.a(cVar5.p0), c.this.z0.get(i2).f5795d[0]);
                            strArrF = com.e39.ak.e39ibus.app.r1.b.c.b(c.this.z0.get(i2).f5795d[1]);
                            break;
                        case "LCM/LSZ":
                            c cVar6 = c.this;
                            if (!cVar6.C0.a(cVar6.p0).contains("LCM")) {
                                c cVar7 = c.this;
                                if (cVar7.C0.a(cVar7.p0).contains("LSZ") || c.this.C0.a("LM").contains("LM2")) {
                                    strG = com.e39.ak.e39ibus.app.r1.b.d.d(c.this.z0.get(i2).f5795d[0]);
                                    strArrF = new String[]{com.e39.ak.e39ibus.app.r1.b.d.b(c.this.z0.get(i2).f5795d[1])};
                                } else {
                                    c cVar8 = c.this;
                                    if (cVar8.C0.a(cVar8.p0).contains("LME38")) {
                                        strG = com.e39.ak.e39ibus.app.r1.b.d.c(c.this.z0.get(i2).f5795d[0]);
                                        strArrF = new String[]{com.e39.ak.e39ibus.app.r1.b.d.b(c.this.z0.get(i2).f5795d[1])};
                                    }
                                }
                                break;
                            } else {
                                strG = com.e39.ak.e39ibus.app.r1.b.d.a(c.this.z0.get(i2).f5795d[0]);
                                strArrF = new String[]{com.e39.ak.e39ibus.app.r1.b.d.b(c.this.z0.get(i2).f5795d[1])};
                                break;
                            }
                        default:
                            strF = "";
                            String str4 = strF;
                            strArrF = strArrC;
                            strG = str4;
                            break;
                    }
                } else {
                    strG = c.this.z0.get(i2).f5796e;
                    strArrF = c.this.z0.get(i2).f5797f;
                    strArr = c.this.z0.get(i2).f5798g;
                    strArr2 = c.this.z0.get(i2).f5799h;
                    strArr3 = c.this.z0.get(i2).f5800i;
                }
                TableRow tableRow = new TableRow(c.this.v());
                TextView textView = new TextView(c.this.v());
                textView.setText(c.this.D0);
                tableRow.addView(textView);
                this.f5826b.addView(tableRow);
                TableRow tableRow2 = new TableRow(c.this.v());
                TextView textView2 = new TextView(c.this.v());
                textView2.setText(strG);
                if (Build.VERSION.SDK_INT >= 23) {
                    textView2.setTextColor(c.this.R().getColor(R.color.accent_color, c.this.o().getTheme()));
                } else {
                    textView2.setTextColor(c.this.R().getColor(R.color.accent_color));
                }
                textView2.setTextSize(20.0f);
                tableRow2.addView(textView2);
                this.f5826b.addView(tableRow2);
                TableRow tableRow3 = new TableRow(c.this.v());
                TextView textView3 = new TextView(c.this.v());
                textView3.setText(c.this.X(R.string.ErrorCounter));
                tableRow3.addView(textView3);
                TextView textView4 = new TextView(c.this.v());
                textView4.setText(String.valueOf(c.this.z0.get(i2).f5792a));
                textView4.setGravity(8388613);
                tableRow3.addView(textView4);
                this.f5826b.addView(tableRow3);
                if (c.this.z0.get(i2).f5794c != -1) {
                    TableRow tableRow4 = new TableRow(c.this.v());
                    TextView textView5 = new TextView(c.this.v());
                    textView5.setText(c.this.X(R.string.LogisticCounter));
                    tableRow4.addView(textView5);
                    TextView textView6 = new TextView(c.this.v());
                    textView6.setGravity(8388613);
                    textView6.setText(String.valueOf(c.this.z0.get(i2).f5794c));
                    tableRow4.addView(textView6);
                    this.f5826b.addView(tableRow4);
                }
                for (int i3 = 0; i3 < strArr.length; i3++) {
                    if (!strArr[i3].equals("--")) {
                        strArr[i3] = "\t" + strArr[i3];
                        TableRow tableRow5 = new TableRow(c.this.v());
                        TextView textView7 = new TextView(c.this.v());
                        textView7.setText(strArr[i3]);
                        tableRow5.addView(textView7);
                        if (i3 < strArr2.length && i3 < strArr3.length) {
                            TextView textView8 = new TextView(c.this.v());
                            textView8.setText((strArr2[i3].contains(".") ? strArr2[i3].substring(0, strArr2[i3].indexOf(46) + 2) : strArr2[i3]) + " " + strArr3[i3]);
                            textView8.setGravity(8388613);
                            tableRow5.addView(textView8);
                        }
                        this.f5826b.addView(tableRow5);
                    }
                }
                TableRow tableRow6 = new TableRow(c.this.v());
                tableRow6.addView(new TextView(c.this.v()));
                this.f5826b.addView(tableRow6);
                for (String str5 : strArrF) {
                    if (!str5.equals("--")) {
                        TableRow tableRow7 = new TableRow(c.this.v());
                        TextView textView9 = new TextView(c.this.v());
                        textView9.setText("\t" + str5);
                        tableRow7.addView(textView9);
                        this.f5826b.addView(tableRow7);
                    }
                }
                TableRow tableRow8 = new TableRow(c.this.v());
                TextView textView10 = new TextView(c.this.v());
                textView10.setText(c.this.X(R.string.ErrorCode));
                tableRow8.addView(textView10);
                TextView textView11 = new TextView(c.this.v());
                textView11.setText(new String(com.e39.ak.e39ibus.app.d3.c.a.b(c.this.z0.get(i2).f5795d)));
                textView11.setGravity(8388613);
                tableRow8.addView(textView11);
                this.f5826b.addView(tableRow8);
            }
            c.this.z0.clear();
            c.this.o().runOnUiThread(new a());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Y1() {
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        builder.setTitle(X(R.string.AllECUs));
        builder.setMessage(X(R.string.ReadECUList));
        builder.setPositiveButton(X(R.string.updateyes), new a());
        builder.setNegativeButton(X(android.R.string.cancel), new b());
        SharedPreferences sharedPreferencesB = androidx.preference.j.b(o());
        String string = sharedPreferencesB.getString("AvailableECUs", "");
        if (string != null && !string.isEmpty()) {
            builder.setNeutralButton(X(R.string.ResetECUList), new DialogInterfaceOnClickListenerC0147c(sharedPreferencesB));
        }
        builder.setNegativeButton(X(android.R.string.cancel), new d());
        builder.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Z1(String[] strArr) {
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        builder.setTitle(X(R.string.AllECUs));
        String str = X(R.string.ReadECUListDone) + ":\n";
        for (int i2 = 0; i2 < strArr.length; i2++) {
            str = str + strArr[i2];
            if (i2 != strArr.length - 1) {
                str = str + ", ";
            }
        }
        builder.setMessage(str);
        builder.setPositiveButton(X(R.string.ok), new e());
        builder.setNegativeButton(X(R.string.StartAgain), new f());
        builder.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void c2(Intent intent) {
        String str;
        TableLayout tableLayout = new TableLayout(v());
        TableRow tableRow = new TableRow(v());
        TextView textView = new TextView(v());
        String str2 = this.z0.size() + " ";
        textView.setTextSize(20.0f);
        textView.setText(X(R.string.ECU) + ": " + (m0 ? intent.getStringExtra("ECU_NAME") : this.C0.a(this.p0)));
        tableRow.addView(textView);
        tableLayout.addView(tableRow);
        TableRow tableRow2 = new TableRow(v());
        TextView textView2 = new TextView(v());
        String str3 = this.z0.size() + " ";
        if (Build.VERSION.SDK_INT >= 23) {
            textView2.setTextColor(R().getColor(R.color.accent_color, o().getTheme()));
        } else {
            textView2.setTextColor(R().getColor(R.color.accent_color));
        }
        textView2.setTextSize(20.0f);
        if (this.z0.size() == 1) {
            str = str3 + X(R.string.ErrorInFaultMemory);
        } else {
            str = str3 + X(R.string.ErrorsInFaultMemory);
        }
        textView2.setText(str);
        tableRow2.addView(textView2);
        tableLayout.addView(tableRow2);
        new Thread(new s(tableLayout)).start();
    }

    @Override // androidx.fragment.app.Fragment
    public void A0() {
        super.A0();
        m0 = false;
        Log.i("FaultMemory", "onDestroy");
    }

    @Override // androidx.fragment.app.Fragment
    public void L0() {
        super.L0();
        c0 = false;
        e0 = false;
        b.o.a.a.b(o()).e(this.G0);
        h1.a(o(), "I-BUS_App");
        Log.i("FaultMemory", "onPause");
    }

    @Override // androidx.fragment.app.Fragment
    public void Q0() {
        super.Q0();
        Log.i("FaultMemory", "onResume");
        g0 = false;
        j0 = false;
        k0 = false;
        c0 = false;
        e0 = true;
        if (com.e39.ak.e39ibus.app.j2.a.J0) {
            com.e39.ak.e39ibus.app.j2.a.Z2();
        }
        if (com.e39.ak.e39ibus.app.j2.a.L0) {
            com.e39.ak.e39ibus.app.j2.a.a3();
        }
        if (!this.x0.getBoolean(this.E0, false) && !o().isFinishing()) {
            W1();
        }
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("IBUS_FAULTS");
        intentFilter.addAction("IBUS_IDENTITY");
        b.o.a.a.b(o()).c(this.G0, intentFilter);
        h1.a(o(), "I-BUS_App_Control");
    }

    public void W1() {
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        builder.setTitle(R().getString(R.string.Attention));
        builder.setMessage(R().getString(R.string.FaultMemoryDialog));
        CheckBox checkBox = new CheckBox(o());
        checkBox.setText(X(R.string.dont_show_again));
        builder.setView(checkBox);
        checkBox.setOnCheckedChangeListener(new g());
        builder.setPositiveButton(R().getString(R.string.ok), new h());
        builder.show();
    }

    public void X1() {
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        builder.setTitle(R().getString(R.string.Attention));
        builder.setMessage(R().getString(R.string.FaultMemoryDialogDeepOBD));
        CheckBox checkBox = new CheckBox(o());
        checkBox.setText(X(R.string.dont_show_again));
        builder.setView(checkBox);
        checkBox.setOnCheckedChangeListener(new i());
        builder.setPositiveButton(R().getString(R.string.ok), new j());
        builder.show();
    }

    public void a2(String[] strArr) {
        ArrayAdapter arrayAdapter = new ArrayAdapter(o(), android.R.layout.select_dialog_item);
        if (!m0) {
            arrayAdapter.add("DSP");
            arrayAdapter.add("GM");
            arrayAdapter.add("LCM/LSZ");
            arrayAdapter.add("PDC");
        } else if (strArr.length > 0) {
            for (String str : strArr) {
                arrayAdapter.add(str);
            }
        } else {
            for (com.e39.ak.e39ibus.app.r1.b.g gVar : com.e39.ak.e39ibus.app.r1.b.g.f5775a) {
                arrayAdapter.add(gVar.f5776b);
            }
        }
        arrayAdapter.sort(new q());
        arrayAdapter.insert(X(R.string.ControlUnit), 0);
        if (m0) {
            arrayAdapter.insert(X(R.string.AllECUs), 1);
        }
        this.r0.setAdapter((SpinnerAdapter) arrayAdapter);
    }

    void b2() {
        Uri uriF;
        try {
            TableLayout tableLayout = (TableLayout) this.y0.getChildAt(0);
            String str = "";
            for (int i2 = 0; i2 < tableLayout.getChildCount(); i2++) {
                TableRow tableRow = (TableRow) tableLayout.getChildAt(i2);
                for (int i3 = 0; i3 < tableRow.getChildCount(); i3++) {
                    String str2 = str + ((Object) ((TextView) tableRow.getChildAt(i3)).getText());
                    str = i3 != tableRow.getChildCount() - 1 ? str2 + "\t" : str2 + "\n";
                }
            }
            File file = new File(o().getFilesDir(), X(R.string.FaultMemory) + "_" + this.p0 + ".txt");
            new com.e39.ak.e39ibus.app.t2.a(o()).b(file, str);
            Intent intent = new Intent("android.intent.action.SEND");
            if (Build.VERSION.SDK_INT >= 24) {
                uriF = FileProvider.f(o(), "com.e39.ak.e39ibus.app.provider", file);
                intent.putExtra("android.intent.extra.STREAM", uriF);
            } else {
                uriF = Uri.parse("file://" + file.getAbsolutePath());
                intent.putExtra("android.intent.extra.STREAM", uriF);
            }
            intent.setType("text/plain");
            Intent intentCreateChooser = Intent.createChooser(intent, "Share File");
            Iterator<ResolveInfo> it = o().getPackageManager().queryIntentActivities(intentCreateChooser, 65536).iterator();
            while (it.hasNext()) {
                o().grantUriPermission(it.next().activityInfo.packageName, uriF, 3);
            }
            O1(intentCreateChooser);
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(R.layout.fragment_fault_memory, viewGroup, false);
        Log.i("FaultMemory", "onCreate");
        try {
            ((MainActivity) o()).J().y(X(R.string.FaultMemory));
        } catch (NullPointerException e2) {
            e2.printStackTrace();
        }
        this.r0 = (Spinner) viewInflate.findViewById(R.id.controlunit);
        this.s0 = (Button) viewInflate.findViewById(R.id.readfaultbutton);
        this.t0 = (Button) viewInflate.findViewById(R.id.resetfaultbutton);
        this.u0 = (Button) viewInflate.findViewById(R.id.searchecubutton);
        this.v0 = (SwitchCompat) viewInflate.findViewById(R.id.faults_deepobd);
        this.w0 = (FloatingActionButton) viewInflate.findViewById(R.id.shareFaults);
        this.y0 = (ScrollView) viewInflate.findViewById(R.id.faultcontainer);
        this.B0 = new e1(o());
        SharedPreferences sharedPreferencesB = androidx.preference.j.b(o());
        this.x0 = sharedPreferencesB;
        String string = sharedPreferencesB.getString("AvailableECUs", "");
        if (string != null) {
            if (string.isEmpty()) {
                a2(new String[0]);
            } else {
                a2(string.split(";"));
            }
        }
        if (MainActivity.x.equals("Light")) {
            this.r0.setPopupBackgroundResource(R.color.grey);
        }
        this.s0.setOnClickListener(new k());
        this.t0.setOnClickListener(new l());
        this.u0.setOnClickListener(new m());
        this.w0.setOnClickListener(new n());
        this.v0.setOnCheckedChangeListener(new o());
        this.r0.setOnItemSelectedListener(new p());
        this.o0 = this.x0.getString(X(R.string.Key_ModuleMode), "0");
        if (o1.k3) {
            o1.e();
        }
        return viewInflate;
    }
}
