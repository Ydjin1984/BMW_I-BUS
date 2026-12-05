package com.e39.ak.e39ibus.app.j2;

import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.os.AsyncTask;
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
import android.widget.GridView;
import android.widget.ImageView;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import com.e39.ak.e39ibus.app.ListFileActivity;
import com.e39.ak.e39ibus.app.MainActivity;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.o1;
import com.e39.ak.e39ibus.app.w1;
import java.io.File;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: OBDFragment.java */
/* JADX INFO: loaded from: classes.dex */
public class d extends Fragment {
    ListView d0;
    w1 e0;
    Button f0;
    Button g0;
    ImageView h0;
    ImageView i0;
    TextView j0;
    GridView m0;
    SharedPreferences n0;
    ArrayList<String> o0;
    ArrayList<String> p0;
    private ArrayList<HashMap<String, String>> q0;
    final BroadcastReceiver c0 = new a();
    int k0 = 0;
    String l0 = "";

    /* JADX INFO: compiled from: OBDFragment.java */
    class a extends BroadcastReceiver {
        a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            try {
                if (Objects.equals(intent.getAction(), "de.holeschak.bmw_deep_obd.Notification.Info") && intent.getExtras() != null && intent.hasExtra("obd_data")) {
                    new i(d.this, null).execute(intent.getStringExtra("obd_data"));
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: OBDFragment.java */
    class b implements View.OnClickListener {
        b() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            d.this.Y1();
        }
    }

    /* JADX INFO: compiled from: OBDFragment.java */
    class c implements View.OnClickListener {
        c() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            d.this.Z1();
        }
    }

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.d$d, reason: collision with other inner class name */
    /* JADX INFO: compiled from: OBDFragment.java */
    class ViewOnClickListenerC0132d implements View.OnClickListener {
        ViewOnClickListenerC0132d() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            boolean z;
            String[] strArrSplit = d.this.n0.getString("DeepOBDPages", "").split(";");
            int i2 = 0;
            while (true) {
                z = true;
                if (i2 >= strArrSplit.length) {
                    z = false;
                    break;
                }
                if (strArrSplit[i2].equals(d.this.l0) && !d.this.l0.equals("")) {
                    if (i2 != 0) {
                        d.this.d2(strArrSplit[i2 - 1]);
                        break;
                    } else {
                        d.this.d2(strArrSplit[strArrSplit.length - 1]);
                        break;
                    }
                }
                i2++;
            }
            if (z) {
                return;
            }
            d.this.d2(strArrSplit[0]);
        }
    }

    /* JADX INFO: compiled from: OBDFragment.java */
    class e implements View.OnClickListener {
        e() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            boolean z;
            String[] strArrSplit = d.this.n0.getString("DeepOBDPages", "").split(";");
            int i2 = 0;
            while (true) {
                z = true;
                if (i2 >= strArrSplit.length) {
                    z = false;
                    break;
                }
                if (strArrSplit[i2].equals(d.this.l0) && !d.this.l0.equals("")) {
                    if (i2 != strArrSplit.length - 1) {
                        d.this.d2(strArrSplit[i2 + 1]);
                        break;
                    } else {
                        d.this.d2(strArrSplit[0]);
                        break;
                    }
                }
                i2++;
            }
            if (z) {
                return;
            }
            d.this.d2(strArrSplit[0]);
        }
    }

    /* JADX INFO: compiled from: OBDFragment.java */
    class f implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ArrayAdapter f5383b;

        f(ArrayAdapter arrayAdapter) {
            this.f5383b = arrayAdapter;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            String str = (String) this.f5383b.getItem(i2);
            Intent intent = new Intent(d.this.o(), (Class<?>) ListFileActivity.class);
            intent.putExtra("path", str);
            intent.putExtra("DeepOBDConfig", true);
            d.this.O1(intent);
        }
    }

    /* JADX INFO: compiled from: OBDFragment.java */
    class g implements DialogInterface.OnClickListener {
        g() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            for (Map.Entry<String, ?> entry : d.this.n0.getAll().entrySet()) {
                entry.getValue();
                String key = entry.getKey();
                if (key.contains("_Jobs") || key.contains("_Names") || key.contains("DeepOBDPages")) {
                    d.this.n0.edit().remove(key).apply();
                }
            }
            dialogInterface.dismiss();
            d.this.U1();
        }
    }

    /* JADX INFO: compiled from: OBDFragment.java */
    class h implements DialogInterface.OnClickListener {
        h() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
            d.this.W1();
        }
    }

    /* JADX INFO: compiled from: OBDFragment.java */
    private final class i extends AsyncTask<String, String, String[]> {
        private i() {
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public String[] doInBackground(String... strArr) {
            return d.this.a2(strArr[0]);
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public void onPostExecute(String[] strArr) {
            super.onPostExecute(strArr);
            d.this.c2(strArr);
        }

        /* synthetic */ i(d dVar, a aVar) {
            this();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String[] a2(String str) {
        if (str == null || Objects.equals(str, "")) {
            return null;
        }
        try {
            JSONObject jSONObject = new JSONObject(str);
            String string = jSONObject.getString("PageName");
            JSONArray jSONArray = jSONObject.getJSONArray("ObdData");
            StringBuilder sb = new StringBuilder();
            StringBuilder sb2 = new StringBuilder();
            for (int i2 = 0; i2 <= jSONArray.length() - 1; i2++) {
                JSONObject jSONObject2 = jSONArray.getJSONObject(i2);
                sb.append(jSONObject2.getString("Name"));
                sb.append(",");
                sb2.append(jSONObject2.getString("Value"));
                sb2.append(",");
            }
            return new String[]{string, sb.toString(), sb2.toString()};
        } catch (JSONException e2) {
            e2.printStackTrace();
            return null;
        }
    }

    private void e2() {
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("de.holeschak.bmw_deep_obd.Notification.Info");
        o().registerReceiver(this.c0, intentFilter);
    }

    @Override // androidx.fragment.app.Fragment
    public void L0() {
        super.L0();
        Log.i("OBD", "paused");
        o().unregisterReceiver(this.c0);
    }

    @Override // androidx.fragment.app.Fragment
    public void P0(int i2, String[] strArr, int[] iArr) {
        if (i2 == 1 && iArr.length > 0) {
            int i3 = iArr[0];
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void Q0() {
        super.Q0();
        Log.i("OBD", "resumed");
        try {
            U1();
            T1();
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        e2();
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    void T1() {
        String str = MainActivity.x;
        str.hashCode();
        byte b2 = -1;
        switch (str.hashCode()) {
            case -1650372460:
                if (str.equals("Yellow")) {
                    b2 = 0;
                }
                break;
            case 82033:
                if (str.equals("Red")) {
                    b2 = 1;
                }
                break;
            case 2073722:
                if (str.equals("Blue")) {
                    b2 = 2;
                }
                break;
            case 2122646:
                if (str.equals("Dark")) {
                    b2 = 3;
                }
                break;
            case 69066467:
                if (str.equals("Green")) {
                    b2 = 4;
                }
                break;
            case 73417974:
                if (str.equals("Light")) {
                    b2 = 5;
                }
                break;
            case 83549193:
                if (str.equals("White")) {
                    b2 = 6;
                }
                break;
        }
        int i2 = R.drawable.button_border;
        switch (b2) {
            case 0:
                i2 = R.drawable.button_border_yellow;
                break;
            case 1:
                i2 = R.drawable.button_border_red;
                break;
            case 2:
                i2 = R.drawable.button_border_blue;
                break;
            case 4:
                i2 = R.drawable.button_border_green;
                break;
            case 5:
                i2 = R.drawable.button_border_light;
                if (Build.VERSION.SDK_INT < 23) {
                    if (a0() != null) {
                        a0().setBackgroundColor(R().getColor(R.color.lightgrey));
                    }
                    this.d0.setBackgroundColor(R().getColor(R.color.grey));
                } else {
                    if (a0() != null) {
                        a0().setBackgroundColor(o().getColor(R.color.lightgrey));
                    }
                    this.d0.setBackgroundColor(o().getColor(R.color.grey));
                }
                break;
            case 6:
                i2 = R.drawable.button_border_white;
                break;
        }
        if (Build.VERSION.SDK_INT >= 23) {
            this.f0.setBackground(o().getDrawable(i2));
            this.g0.setBackground(o().getDrawable(i2));
        } else {
            this.f0.setBackground(R().getDrawable(i2));
            this.g0.setBackground(R().getDrawable(i2));
        }
    }

    void U1() {
        String[] strArrSplit = this.n0.getString("DeepOBDPages", "").split(";");
        if (strArrSplit.length != 0) {
            this.o0 = new ArrayList<>();
            this.p0 = new ArrayList<>();
            System.out.println("allpages " + Arrays.toString(strArrSplit));
            this.q0.clear();
            HashMap<String, String> map = new HashMap<>();
            int i2 = 1;
            for (String str : strArrSplit) {
                System.out.println("page " + str);
                String[] strArrSplit2 = this.n0.getString(str + "_Jobs", "").split(";");
                String[] strArrSplit3 = this.n0.getString(str + "_Jobs_" + o1.S0, "").split(";");
                String[] strArrSplit4 = this.n0.getString(str + "_Names", "").split(";");
                String[] strArrSplit5 = this.n0.getString(str + "_Names_" + o1.S0, "").split(";");
                if (strArrSplit3.length < 1) {
                    this.o0.addAll(Arrays.asList(strArrSplit2));
                    this.p0.addAll(Arrays.asList(strArrSplit4));
                } else {
                    this.o0.addAll(Arrays.asList(strArrSplit3));
                    this.p0.addAll(Arrays.asList(strArrSplit5));
                }
                if (i2 % 2 != 0) {
                    map = new HashMap<>();
                    map.put("First", str);
                    map.put("Second", "");
                    if (i2 == this.o0.size()) {
                        map.put("Third", "");
                        map.put("Fourth", "");
                        this.q0.add(map);
                    }
                } else {
                    map.put("Third", str);
                    map.put("Fourth", "");
                    this.q0.add(map);
                }
                i2++;
            }
            w1 w1Var = new w1(o(), this.q0);
            this.e0 = w1Var;
            this.d0.setAdapter((ListAdapter) w1Var);
        }
    }

    public void V1() {
        if (androidx.core.content.a.a(o(), "android.permission.WRITE_EXTERNAL_STORAGE") != 0) {
            Log.d("myAppName", "permission:WRITE_EXTERNAL_STORAGE: NOT granted!");
            if (androidx.core.app.b.n(o(), "android.permission.WRITE_EXTERNAL_STORAGE")) {
                return;
            }
            androidx.core.app.b.m(o(), new String[]{"android.permission.WRITE_EXTERNAL_STORAGE"}, 1);
        }
    }

    public void W1() {
        System.out.println("{\"PageName\":\"<I-BUS App>\",\"ObdData\":[{\"Name\":\"!JOB#STATUS_MESSWERTEBLOCK#STAT_MOTORDREHZAHL_MWB_WERT\",\"Result\":\"STAT_MOTORDREHZAHL_MWB_WERT\",\"Value\":\"2200\"},{\"Name\":\"!JOB#STATUS_MESSWERTEBLOCK#STAT_AN_LUFTTEMP_MWB_WERT\",\"Result\":\"STAT_AN_LUFTTEMP_MWB_WERT\",\"Value\":\"24\"},{\"Name\":\"!JOB#STATUS_MESSWERTEBLOCK#STAT_OEL_TEMP_MWB_WERT\",\"Result\":\"STAT_OEL_TEMP_MWB_WERT\",\"Value\":\"55\"},{\"Name\":\"!JOB#STATUS_MESSWERTEBLOCK#STAT_ZUENDWINKEL_MWB_WERT\",\"Result\":\"STAT_ZUENDWINKEL_MWB_WERT\",\"Value\":\"85\"},{\"Name\":\"!JOB#STATUS_ANMUBT#STAT_ANMUBT_WERT\",\"Result\":\"STAT_ANMUBT_WERT\",\"Value\":\"14.3\"},{\"Name\":\"!JOB#STATUS_ldmADF#STAT_ldmADF_WERT\",\"Result\":\"STAT_ldmADF_WERT\",\"Value\":\"987\"},{\"Name\":\"!JOB#STATUS_AROIST_5#STAT_AROIST_5_WERT\",\"Result\":\"STAT_AROIST_5_WERT\",\"Value\":\"140\"}]}");
        Intent intent = new Intent("de.holeschak.bmw_deep_obd.Notification.Info");
        intent.putExtra("obd_data", "{\"PageName\":\"<I-BUS App>\",\"ObdData\":[{\"Name\":\"!JOB#STATUS_MESSWERTEBLOCK#STAT_MOTORDREHZAHL_MWB_WERT\",\"Result\":\"STAT_MOTORDREHZAHL_MWB_WERT\",\"Value\":\"2200\"},{\"Name\":\"!JOB#STATUS_MESSWERTEBLOCK#STAT_AN_LUFTTEMP_MWB_WERT\",\"Result\":\"STAT_AN_LUFTTEMP_MWB_WERT\",\"Value\":\"24\"},{\"Name\":\"!JOB#STATUS_MESSWERTEBLOCK#STAT_OEL_TEMP_MWB_WERT\",\"Result\":\"STAT_OEL_TEMP_MWB_WERT\",\"Value\":\"55\"},{\"Name\":\"!JOB#STATUS_MESSWERTEBLOCK#STAT_ZUENDWINKEL_MWB_WERT\",\"Result\":\"STAT_ZUENDWINKEL_MWB_WERT\",\"Value\":\"85\"},{\"Name\":\"!JOB#STATUS_ANMUBT#STAT_ANMUBT_WERT\",\"Result\":\"STAT_ANMUBT_WERT\",\"Value\":\"14.3\"},{\"Name\":\"!JOB#STATUS_ldmADF#STAT_ldmADF_WERT\",\"Result\":\"STAT_ldmADF_WERT\",\"Value\":\"987\"},{\"Name\":\"!JOB#STATUS_AROIST_5#STAT_AROIST_5_WERT\",\"Result\":\"STAT_AROIST_5_WERT\",\"Value\":\"140\"}]}");
        o().sendBroadcast(intent);
    }

    public void Y1() {
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        LayoutInflater.from(o());
        builder.setTitle(R().getString(R.string.DeleteButton));
        builder.setPositiveButton(X(R.string.updateyes), new g());
        builder.setNegativeButton(X(R.string.updateno), new h());
        builder.show();
    }

    public void Z1() {
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        LayoutInflater.from(o());
        V1();
        builder.setTitle(R().getString(R.string.ImportOBD));
        String[] strArrB2 = b2();
        ArrayAdapter arrayAdapter = new ArrayAdapter(o(), android.R.layout.select_dialog_item);
        arrayAdapter.add(Environment.getExternalStorageDirectory().toString());
        for (String str : strArrB2) {
            arrayAdapter.add(str);
        }
        builder.setAdapter(arrayAdapter, new f(arrayAdapter));
        builder.show();
    }

    public String[] b2() {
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

    void c2(String[] strArr) {
        if (strArr != null) {
            String strReplace = strArr[0].replace("<", "").replace(">", "");
            this.l0 = strReplace;
            this.j0.setText(strReplace);
            String[] strArrSplit = strArr[1].split(",");
            String[] strArrSplit2 = strArr[2].split(",");
            this.q0.clear();
            HashMap<String, String> map = new HashMap<>();
            for (int i2 = 0; i2 < strArrSplit2.length; i2++) {
                boolean z = false;
                int i3 = 0;
                for (int i4 = 0; i4 < this.o0.size(); i4++) {
                    if (Objects.equals(strArrSplit[i2], this.o0.get(i4))) {
                        i3 = i4;
                        z = true;
                    }
                }
                if (z) {
                    String str = strArrSplit2[i2];
                    String strSubstring = this.p0.get(i3);
                    if (strSubstring.contains("[") && strSubstring.contains("]")) {
                        str = str + " " + strSubstring.substring(strSubstring.lastIndexOf("[") + 1, strSubstring.lastIndexOf("]"));
                        strSubstring = strSubstring.substring(0, strSubstring.lastIndexOf("[") - 1);
                    }
                    if (i2 % 2 == 0) {
                        map = new HashMap<>();
                        map.put("First", strSubstring);
                        map.put("Second", str);
                        if (i2 == strArrSplit.length - 1) {
                            map.put("Third", "");
                            map.put("Fourth", "");
                            this.q0.add(map);
                        }
                    } else {
                        map.put("Third", strSubstring);
                        map.put("Fourth", str);
                        this.q0.add(map);
                    }
                }
            }
            w1 w1Var = new w1(o(), this.q0);
            this.e0 = w1Var;
            this.d0.setAdapter((ListAdapter) w1Var);
        }
    }

    void d2(String str) {
        Intent intent = new Intent("de.holeschak.bmw_deep_obd.Action.Command");
        intent.putExtra("action", "new_page:" + str + "");
        Log.e("newpage", intent.getStringExtra("action"));
        o().sendBroadcast(intent);
    }

    @Override // androidx.fragment.app.Fragment
    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(R.layout.fragment_obd, viewGroup, false);
        this.m0 = new GridView(o());
        this.d0 = (ListView) viewInflate.findViewById(R.id.OBDList1);
        this.q0 = new ArrayList<>();
        this.j0 = (TextView) viewInflate.findViewById(R.id.obd_page_name);
        this.i0 = (ImageView) viewInflate.findViewById(R.id.next_obd_page);
        this.h0 = (ImageView) viewInflate.findViewById(R.id.previous_obd_page);
        this.n0 = PreferenceManager.getDefaultSharedPreferences(o());
        this.f0 = (Button) viewInflate.findViewById(R.id.configbutton);
        this.g0 = (Button) viewInflate.findViewById(R.id.deletebutton);
        String str = "";
        String str2 = "";
        for (String str3 : X(R.string.LoadButton).split("")) {
            str2 = str2 + str3 + "\n";
        }
        for (String str4 : X(R.string.DeleteButton).split("")) {
            str = str + str4 + "\n";
        }
        this.g0.setText(str);
        this.f0.setText(str2);
        this.g0.setOnClickListener(new b());
        this.f0.setOnClickListener(new c());
        this.h0.setOnClickListener(new ViewOnClickListenerC0132d());
        this.i0.setOnClickListener(new e());
        return viewInflate;
    }
}
