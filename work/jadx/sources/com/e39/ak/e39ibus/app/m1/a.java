package com.e39.ak.e39ibus.app.m1;

import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.preference.PreferenceManager;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.ScrollView;
import android.widget.Toast;
import androidx.fragment.app.Fragment;
import com.e39.ak.e39ibus.app.MainActivity;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.UsbService;
import com.e39.ak.e39ibus.app.c1;
import com.e39.ak.e39ibus.app.e1;
import com.e39.ak.e39ibus.app.o1;
import com.e39.ak.e39ibus.app.x2;
import java.io.File;
import java.util.Calendar;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: compiled from: ExpertFragment.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends Fragment {
    public static final String c0 = d.a.a.a.a(3269220272185737509L);
    public static String d0 = d.a.a.a.a(3269219121134502181L);
    public static Boolean e0;
    public static Boolean f0;
    public static String g0;
    ListView h0;
    ArrayAdapter<String> i0;
    e1 j0;
    double k0 = 0.0d;
    double l0 = 0.0d;
    private BroadcastReceiver m0 = new C0135a();
    private Button n0;
    private Button o0;
    private Button p0;
    private Button q0;
    private Button r0;

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.m1.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: ExpertFragment.java */
    class C0135a extends BroadcastReceiver {

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.m1.a$a$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: ExpertFragment.java */
        class RunnableC0136a implements Runnable {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ Intent f5439b;

            RunnableC0136a(Intent intent) {
                this.f5439b = intent;
            }

            @Override // java.lang.Runnable
            public void run() {
                Calendar calendar = Calendar.getInstance();
                int i2 = calendar.get(5);
                int i3 = calendar.get(2) + 1;
                int i4 = calendar.get(1);
                int i5 = calendar.get(11);
                int i6 = calendar.get(12);
                int i7 = calendar.get(13);
                int i8 = calendar.get(14);
                String strValueOf = String.valueOf(i3);
                if (i3 < 10) {
                    strValueOf = String.valueOf(d.a.a.a.a(3269214327950999845L) + strValueOf);
                }
                String strValueOf2 = String.valueOf(i2);
                if (i2 < 10) {
                    strValueOf2 = String.valueOf(d.a.a.a.a(3269214336540934437L) + strValueOf2);
                }
                String strValueOf3 = String.valueOf(i5);
                if (i5 < 10) {
                    strValueOf3 = String.valueOf(d.a.a.a.a(3269214310771130661L) + strValueOf3);
                }
                String strValueOf4 = String.valueOf(i6);
                if (i6 < 10) {
                    strValueOf4 = String.valueOf(d.a.a.a.a(3269214319361065253L) + strValueOf4);
                }
                String strValueOf5 = String.valueOf(i7);
                if (i7 < 10) {
                    strValueOf5 = String.valueOf(d.a.a.a.a(3269214293591261477L) + strValueOf5);
                }
                String strValueOf6 = String.valueOf(i8);
                if (i8 < 100) {
                    strValueOf6 = String.valueOf(d.a.a.a.a(3269214302181196069L) + strValueOf6);
                }
                if (i8 < 10) {
                    strValueOf6 = String.valueOf(d.a.a.a.a(3269214276411392293L) + strValueOf6);
                }
                String str = String.valueOf(i4) + d.a.a.a.a(3269214285001326885L) + strValueOf + d.a.a.a.a(3269214259231523109L) + strValueOf2 + d.a.a.a.a(3269214267821457701L) + strValueOf3 + d.a.a.a.a(3269214242051653925L) + strValueOf4 + d.a.a.a.a(3269214250641588517L) + strValueOf5 + d.a.a.a.a(3269214224871784741L) + strValueOf6;
                a.this.i0.add(str + d.a.a.a.a(3269214233461719333L) + this.f5439b.getStringExtra(d.a.a.a.a(3269214216281850149L)));
            }
        }

        C0135a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (Objects.equals(intent.getAction(), a.d0) && intent.hasExtra(d.a.a.a.a(3269215264253870373L))) {
                a.this.o().runOnUiThread(new RunnableC0136a(intent));
            }
        }
    }

    /* JADX INFO: compiled from: ExpertFragment.java */
    class b implements View.OnClickListener {
        b() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            a.g0 = d.a.a.a.a(3269215212714262821L);
        }
    }

    /* JADX INFO: compiled from: ExpertFragment.java */
    class c implements View.OnClickListener {
        c() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            a.g0 = d.a.a.a.a(3269215169764589861L);
        }
    }

    /* JADX INFO: compiled from: ExpertFragment.java */
    class d implements View.OnClickListener {
        d() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            a.g0 = d.a.a.a.a(3269215182649491749L);
            a.this.i0.clear();
        }
    }

    /* JADX INFO: compiled from: ExpertFragment.java */
    class e implements View.OnClickListener {

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.m1.a$e$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: ExpertFragment.java */
        class C0137a implements AdapterView.OnItemClickListener {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ ArrayAdapter f5445b;

            C0137a(ArrayAdapter arrayAdapter) {
                this.f5445b = arrayAdapter;
            }

            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view, int i2, long j) {
                try {
                    String strReplaceAll = ((String) this.f5445b.getItem(i2)).replaceAll(d.a.a.a.a(3269215139699818789L), d.a.a.a.a(3269215148289753381L));
                    if (strReplaceAll.length() % 2 != 0 || strReplaceAll.isEmpty()) {
                        throw new NumberFormatException();
                    }
                    int length = (strReplaceAll.length() / 2) - 2;
                    StringBuilder sb = new StringBuilder(strReplaceAll);
                    String hexString = Integer.toHexString(length);
                    if (hexString.length() > 1) {
                        sb.setCharAt(2, hexString.charAt(0));
                        sb.setCharAt(3, hexString.charAt(1));
                    } else {
                        sb.setCharAt(2, '0');
                        sb.setCharAt(3, hexString.charAt(0));
                    }
                    sb.setCharAt(strReplaceAll.length() - 2, '0');
                    sb.setCharAt(strReplaceAll.length() - 1, '0');
                    UsbService.w(o1.l0(o1.i(sb.toString())), false);
                    Toast.makeText(a.this.v(), d.a.a.a.a(3269215143994786085L), 0).show();
                } catch (Exception e2) {
                    e2.printStackTrace();
                    Toast.makeText(a.this.v(), d.a.a.a.a(3269215058095440165L), 0).show();
                }
            }
        }

        /* JADX INFO: compiled from: ExpertFragment.java */
        class b implements AdapterView.OnItemLongClickListener {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            final /* synthetic */ ArrayAdapter f5447a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ SharedPreferences f5448b;

            b(ArrayAdapter arrayAdapter, SharedPreferences sharedPreferences) {
                this.f5447a = arrayAdapter;
                this.f5448b = sharedPreferences;
            }

            @Override // android.widget.AdapterView.OnItemLongClickListener
            public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i2, long j) {
                ArrayAdapter arrayAdapter = this.f5447a;
                arrayAdapter.remove((String) arrayAdapter.getItem(i2));
                String strA = d.a.a.a.a(3269214993670930725L);
                for (int i3 = 0; i3 < this.f5447a.getCount(); i3++) {
                    if (i3 > 0) {
                        strA = strA + d.a.a.a.a(3269214989375963429L);
                    }
                    strA = strA + ((String) this.f5447a.getItem(i3));
                }
                this.f5448b.edit().putString(d.a.a.a.a(3269214963606159653L), strA).apply();
                Toast.makeText(a.this.v(), d.a.a.a.a(3269214899181650213L), 0).show();
                return true;
            }
        }

        /* JADX INFO: compiled from: ExpertFragment.java */
        class c implements DialogInterface.OnClickListener {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ EditText f5450b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            final /* synthetic */ SharedPreferences f5451c;

            c(EditText editText, SharedPreferences sharedPreferences) {
                this.f5450b = editText;
                this.f5451c = sharedPreferences;
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                try {
                    String string = this.f5450b.getText().toString();
                    String strReplaceAll = string.replaceAll(d.a.a.a.a(3269214813282304293L), d.a.a.a.a(3269214821872238885L));
                    if (strReplaceAll.length() % 2 != 0 || strReplaceAll.isEmpty()) {
                        throw new NumberFormatException();
                    }
                    int length = (strReplaceAll.length() / 2) - 2;
                    StringBuilder sb = new StringBuilder(strReplaceAll);
                    String hexString = Integer.toHexString(length);
                    if (hexString.length() > 1) {
                        sb.setCharAt(2, hexString.charAt(0));
                        sb.setCharAt(3, hexString.charAt(1));
                    } else {
                        sb.setCharAt(2, '0');
                        sb.setCharAt(3, hexString.charAt(0));
                    }
                    sb.setCharAt(strReplaceAll.length() - 2, '0');
                    sb.setCharAt(strReplaceAll.length() - 1, '0');
                    UsbService.w(o1.l0(o1.i(sb.toString())), false);
                    Toast.makeText(a.this.v(), d.a.a.a.a(3269214817577271589L), 0).show();
                    String string2 = this.f5451c.getString(d.a.a.a.a(3269213632166297893L), d.a.a.a.a(3269213567741788453L));
                    if (!string2.isEmpty()) {
                        string = string + d.a.a.a.a(3269213563446821157L) + string2;
                    }
                    this.f5451c.edit().putString(d.a.a.a.a(3269213537677017381L), string).apply();
                } catch (Exception e2) {
                    e2.printStackTrace();
                    Toast.makeText(a.this.v(), d.a.a.a.a(3269213473252507941L), 0).show();
                }
            }
        }

        /* JADX INFO: compiled from: ExpertFragment.java */
        class d implements DialogInterface.OnClickListener {
            d() {
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                dialogInterface.dismiss();
            }
        }

        e() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            AlertDialog.Builder builder = new AlertDialog.Builder(a.this.o());
            builder.setTitle(a.this.q0.getText());
            SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(a.this.o());
            String[] strArrSplit = defaultSharedPreferences.getString(d.a.a.a.a(3269213426007867685L), d.a.a.a.a(3269213361583358245L)).split(d.a.a.a.a(3269213357288390949L));
            ArrayAdapter arrayAdapter = new ArrayAdapter(a.this.o(), R.layout.list_item_big);
            arrayAdapter.addAll(strArrSplit);
            ListView listView = new ListView(a.this.o());
            listView.setAdapter((ListAdapter) arrayAdapter);
            listView.setMinimumHeight(40);
            listView.setOnItemClickListener(new C0137a(arrayAdapter));
            listView.setOnItemLongClickListener(new b(arrayAdapter, defaultSharedPreferences));
            EditText editText = new EditText(a.this.o());
            editText.setHint(d.a.a.a.a(3269213331518587173L));
            if (Build.VERSION.SDK_INT >= 26) {
                editText.setAutofillHints(strArrSplit);
            }
            editText.setInputType(4097);
            LinearLayout linearLayout = new LinearLayout(a.this.o());
            linearLayout.setOrientation(1);
            linearLayout.addView(listView);
            linearLayout.addView(editText);
            ScrollView scrollView = new ScrollView(a.this.o());
            scrollView.setPadding(10, 0, 10, 0);
            scrollView.addView(linearLayout);
            builder.setView(scrollView);
            builder.setPositiveButton(d.a.a.a.a(3269213249914208549L), new c(editText, defaultSharedPreferences));
            builder.setNegativeButton(a.this.X(android.R.string.cancel), new d());
            builder.show();
        }
    }

    /* JADX INFO: compiled from: ExpertFragment.java */
    class f implements View.OnClickListener {
        f() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (androidx.core.content.a.a(a.this.o(), d.a.a.a.a(3269213237029306661L)) != 0) {
                a.this.U1();
            } else {
                a.this.W1();
            }
        }
    }

    static {
        Boolean bool = Boolean.FALSE;
        e0 = bool;
        f0 = bool;
        g0 = d.a.a.a.a(3269218979400581413L);
    }

    @Override // androidx.fragment.app.Fragment
    public void L0() {
        super.L0();
        f0 = Boolean.FALSE;
        b.o.a.a.b(o()).e(this.m0);
    }

    @Override // androidx.fragment.app.Fragment
    public void P0(int i2, String[] strArr, int[] iArr) {
        if (i2 == 1 && iArr.length > 0 && iArr[0] == 0) {
            W1();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void Q0() {
        super.Q0();
        f0 = Boolean.TRUE;
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction(d0);
        b.o.a.a.b(o()).c(this.m0, intentFilter);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:23:0x008f  */
    void T1() {
        byte b2;
        int i2;
        String string = PreferenceManager.getDefaultSharedPreferences(o()).getString(X(R.string.Key_Theme), d.a.a.a.a(3269220456869331237L));
        switch (string.hashCode()) {
            case -1650372460:
                if (!string.equals(d.a.a.a.a(3269220319430377765L))) {
                    b2 = -1;
                } else {
                    b2 = 5;
                }
                break;
            case 82033:
                if (!string.equals(d.a.a.a.a(3269220383854887205L))) {
                    b2 = -1;
                } else {
                    b2 = 2;
                }
                break;
            case 2073722:
                if (!string.equals(d.a.a.a.a(3269220366675018021L))) {
                    b2 = -1;
                } else {
                    b2 = 3;
                }
                break;
            case 69066467:
                if (!string.equals(d.a.a.a.a(3269220328020312357L))) {
                    b2 = -1;
                } else {
                    b2 = 4;
                }
                break;
            case 73417974:
                if (!string.equals(d.a.a.a.a(3269220435394494757L))) {
                    b2 = -1;
                } else {
                    b2 = 0;
                }
                break;
            case 83549193:
                if (!string.equals(d.a.a.a.a(3269220392444821797L))) {
                    b2 = -1;
                } else {
                    b2 = 1;
                }
                break;
            default:
                b2 = -1;
                break;
        }
        if (b2 == 0) {
            i2 = R.drawable.button_border_light;
        } else if (b2 == 1) {
            i2 = R.drawable.button_border_white;
        } else if (b2 == 2) {
            i2 = R.drawable.button_border_red;
        } else if (b2 == 3) {
            i2 = R.drawable.button_border_blue;
        } else if (b2 != 4) {
            i2 = b2 != 5 ? R.drawable.button_border : R.drawable.button_yellow;
        } else {
            i2 = R.drawable.button_green;
        }
        this.n0.setBackground(androidx.core.content.a.e(o(), i2));
        this.o0.setBackground(androidx.core.content.a.e(o(), i2));
        this.p0.setBackground(androidx.core.content.a.e(o(), i2));
        this.q0.setBackground(androidx.core.content.a.e(o(), i2));
        this.r0.setBackground(androidx.core.content.a.e(o(), i2));
    }

    public void U1() {
        if (androidx.core.content.a.a(o(), d.a.a.a.a(3269219718134956325L)) != 0) {
            androidx.core.app.b.m(o(), new String[]{d.a.a.a.a(3269220620078088485L)}, 1);
        }
    }

    public void W1() {
        int i2;
        char c2;
        String str = Build.MANUFACTURER + d.a.a.a.a(3269213791080087845L) + Build.MODEL + d.a.a.a.a(3269213765310284069L) + Build.SERIAL;
        String strA = d.a.a.a.a(3269213773900218661L);
        try {
            PackageInfo packageInfo = v().getPackageManager().getPackageInfo(v().getPackageName(), 0);
            strA = packageInfo.versionName;
            i2 = packageInfo.versionCode;
        } catch (Exception e2) {
            e2.printStackTrace();
            i2 = 0;
        }
        String str2 = Build.VERSION.RELEASE + d.a.a.a.a(3269213739540480293L) + String.valueOf(Build.VERSION.SDK_INT);
        StringBuilder sb = new StringBuilder();
        for (int i3 = 0; i3 < this.i0.getCount(); i3++) {
            sb.append(this.i0.getItem(i3));
            sb.append(d.a.a.a.a(3269213713770676517L));
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append(d.a.a.a.a(3269213722360611109L));
        sb2.append(d.a.a.a.a(3269221315862790437L));
        sb2.append(o1.A0());
        sb2.append(d.a.a.a.a(3269221272913117477L));
        sb2.append(d.a.a.a.a(3269221281503052069L));
        sb2.append(str);
        sb2.append(d.a.a.a.a(3269221242848346405L));
        sb2.append(d.a.a.a.a(3269221217078542629L));
        sb2.append(str2);
        sb2.append(d.a.a.a.a(3269221156949000485L));
        sb2.append(d.a.a.a.a(3269221131179196709L));
        sb2.append(strA);
        sb2.append(d.a.a.a.a(3269221045279850789L));
        sb2.append(String.valueOf(i2));
        sb2.append(d.a.a.a.a(3269221032394948901L));
        sb2.append(d.a.a.a.a(3269221040984883493L));
        sb2.append(d.a.a.a.a(3269221015215079717L));
        sb2.append(d.a.a.a.a(3269221006625145125L));
        sb2.append(d.a.a.a.a(3269220955085537573L));
        sb2.append(d.a.a.a.a(3269220929315733797L));
        sb2.append(sb.toString());
        sb2.append(d.a.a.a.a(3269220937905668389L));
        sb2.append(d.a.a.a.a(3269220912135864613L));
        sb2.append(d.a.a.a.a(3269220886366060837L));
        sb2.append(d.a.a.a.a(3269220860596257061L));
        sb2.append(d.a.a.a.a(3269220869186191653L));
        sb2.append(d.a.a.a.a(3269220813351616805L));
        for (Map.Entry<String, ?> entry : PreferenceManager.getDefaultSharedPreferences(v()).getAll().entrySet()) {
            sb2.append(entry.getKey() + d.a.a.a.a(3269221887093440805L) + entry.getValue().toString());
            sb2.append(d.a.a.a.a(3269221874208538917L));
        }
        sb2.append(d.a.a.a.a(3269221882798473509L));
        sb2.append(d.a.a.a.a(3269221857028669733L));
        d.a.a.a.a(3269221865618604325L);
        Intent intent = new Intent(d.a.a.a.a(3269221831258865957L));
        intent.setType(d.a.a.a.a(3269221698114879781L));
        intent.putExtra(d.a.a.a.a(3269221590740697381L), new String[]{X(R.string.email)});
        intent.putExtra(d.a.a.a.a(3269221457596711205L), d.a.a.a.a(3269220250710901029L));
        try {
            File file = new File(Environment.getExternalStorageDirectory(), d.a.a.a.a(3269220173401489701L) + o().getPackageName() + d.a.a.a.a(3269220126156849445L));
            if (file.exists()) {
                Log.i(d.a.a.a.a(3269220074617241893L), d.a.a.a.a(3269220057437372709L) + file.toString());
                c2 = 2;
            } else {
                try {
                    if (file.mkdir()) {
                        Log.i(d.a.a.a.a(3269219980127961381L), d.a.a.a.a(3269219962948092197L) + file.toString());
                        c2 = 1;
                    } else {
                        Log.e(d.a.a.a.a(3269219894228615461L), d.a.a.a.a(3269219877048746277L) + file.toString());
                        c2 = 0;
                    }
                } catch (Exception e3) {
                    e3.printStackTrace();
                }
            }
            if (c2 == 0) {
                this.j0.c(X(R.string.ExportFailed));
                return;
            }
            File fileG = new com.e39.ak.e39ibus.app.m1.d.b(o()).b(sb2.toString()).g();
            Log.i(d.a.a.a.a(3269219791149400357L), d.a.a.a.a(3269219769674563877L) + fileG.getPath());
            new com.e39.ak.e39ibus.app.m1.c().a(o(), new String[]{fileG.getPath()}, true);
        } catch (Exception e4) {
            e4.printStackTrace();
            this.j0.c(X(R.string.ExportFailed));
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        try {
            ((MainActivity) o()).J().y(X(R.string.title_ExpertMode));
        } catch (NullPointerException e2) {
            e2.printStackTrace();
        }
        View viewInflate = layoutInflater.inflate(R.layout.fragment_expert, viewGroup, false);
        c1.i2(viewInflate, 0, x2.f0, 0, 0);
        this.h0 = (ListView) viewInflate.findViewById(R.id.LogList);
        ArrayAdapter<String> arrayAdapter = new ArrayAdapter<>(o(), R.layout.list_item_big);
        this.i0 = arrayAdapter;
        this.h0.setAdapter((ListAdapter) arrayAdapter);
        if (o1.A) {
            this.i0.add(d.a.a.a.a(3269214138972438821L) + PreferenceManager.getDefaultSharedPreferences(v()).getInt(d.a.a.a.a(3269214044483158309L), 0));
            this.i0.add(d.a.a.a.a(3269213975763681573L) + PreferenceManager.getDefaultSharedPreferences(v()).getInt(d.a.a.a.a(3269213859799564581L), 0));
        }
        Button button = (Button) viewInflate.findViewById(R.id.buttonibus);
        this.n0 = button;
        button.setOnClickListener(new b());
        Button button2 = (Button) viewInflate.findViewById(R.id.buttonstop);
        this.o0 = button2;
        button2.setOnClickListener(new c());
        Button button3 = (Button) viewInflate.findViewById(R.id.buttondelete);
        this.p0 = button3;
        button3.setOnClickListener(new d());
        Button button4 = (Button) viewInflate.findViewById(R.id.buttontest);
        this.q0 = button4;
        button4.setVisibility(4);
        if (o1.A) {
            this.q0.setVisibility(0);
            this.q0.setOnClickListener(new e());
        }
        this.j0 = new e1(v());
        Button button5 = (Button) viewInflate.findViewById(R.id.buttonsend);
        this.r0 = button5;
        button5.setOnClickListener(new f());
        T1();
        return viewInflate;
    }
}
