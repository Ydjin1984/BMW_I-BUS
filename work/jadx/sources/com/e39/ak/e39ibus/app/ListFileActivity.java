package com.e39.ak.e39ibus.app;

import android.app.ListActivity;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.os.Build;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.ListView;
import android.widget.SimpleAdapter;
import androidx.appcompat.widget.Toolbar;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;

/* JADX INFO: loaded from: classes.dex */
public class ListFileActivity extends ListActivity {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    static String f4353b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    Toolbar f4354c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    e1 f4355d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private String f4356e;

    class a implements View.OnClickListener {
        a() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            ListFileActivity.this.finish();
        }
    }

    class b implements AdapterView.OnItemLongClickListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ c f4358a;

        b(c cVar) {
            this.f4358a = cVar;
        }

        @Override // android.widget.AdapterView.OnItemLongClickListener
        public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i2, long j) {
            if (ListFileActivity.this.getListView().isItemChecked(i2)) {
                ListFileActivity.this.getListView().setItemChecked(i2, false);
            } else {
                ListFileActivity.this.getListView().setItemChecked(i2, true);
            }
            this.f4358a.notifyDataSetChanged();
            Log.i("ListView", "selected " + i2 + " count " + ListFileActivity.this.getListView().getCheckedItemCount());
            return true;
        }
    }

    public class c extends SimpleAdapter {
        public c(Context context, List<? extends Map<String, ?>> list, int i2, String[] strArr, int[] iArr) {
            super(context, list, i2, strArr, iArr);
        }

        @Override // android.widget.SimpleAdapter, android.widget.Adapter
        public View getView(int i2, View view, ViewGroup viewGroup) {
            if (view != null) {
                if (ListFileActivity.this.getListView().isItemChecked(i2)) {
                    view.setBackgroundColor(androidx.core.content.a.c(ListFileActivity.this.getApplicationContext(), R.color.accent_color));
                } else {
                    view.setBackgroundColor(androidx.core.content.a.c(ListFileActivity.this.getApplicationContext(), R.color.transparent));
                }
            }
            return super.getView(i2, view, viewGroup);
        }
    }

    boolean a(String str, String str2) {
        try {
            String[] strArrSplit = str2.split(File.separator);
            String str3 = strArrSplit[strArrSplit.length - 1];
            StringBuilder sb = new StringBuilder();
            sb.append(".");
            sb.append(str);
            return str3.endsWith(sb.toString());
        } catch (Exception e2) {
            e2.printStackTrace();
            return false;
        }
    }

    @Override // android.app.Activity, android.view.ContextThemeWrapper, android.content.ContextWrapper
    protected void attachBaseContext(Context context) {
        if (Build.VERSION.SDK_INT >= 25) {
            Configuration configuration = context.getResources().getConfiguration();
            String string = PreferenceManager.getDefaultSharedPreferences(context).getString(context.getString(R.string.Key_language), Locale.getDefault().getCountry());
            Locale.setDefault(new Locale(string));
            configuration.setLocale(new Locale(string));
            context = context.createConfigurationContext(configuration);
        }
        super.attachBaseContext(context);
    }

    public String b(File file) {
        long length = file.length();
        if (length < 1024) {
            return length + " B";
        }
        if (length < 1048576) {
            return (length / 1024) + " kB";
        }
        return ((length / 1024) / 1024) + " MB";
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        finish();
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.f4355d = new e1(getApplicationContext());
        setContentView(R.layout.activity_list_files);
        this.f4356e = "/";
        this.f4356e = getIntent().getStringExtra("path");
        Log.i("ListFile", "created, path " + this.f4356e);
        Toolbar toolbar = (Toolbar) findViewById(R.id.toolbar3);
        this.f4354c = toolbar;
        if (toolbar != null) {
            toolbar.setTitle(this.f4356e);
            this.f4354c.setTitleTextColor(getResources().getColor(R.color.white));
            this.f4354c.setNavigationOnClickListener(new a());
        }
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        arrayList2.add("...");
        ArrayList arrayList3 = new ArrayList();
        ArrayList arrayList4 = new ArrayList();
        File file = new File(this.f4356e);
        if (!file.canRead()) {
            setTitle(((Object) getTitle()) + " (inaccessible)");
        }
        String[] list = file.list();
        if (list != null) {
            for (String str : list) {
                if (!str.startsWith(".")) {
                    if (new File(this.f4356e + "/" + str).isDirectory()) {
                        arrayList2.add(str);
                    } else if (getIntent().getBooleanExtra("DeepOBDConfig", false)) {
                        if (a("cccfg", str)) {
                            arrayList3.add(str);
                        }
                    } else if (getIntent().getBooleanExtra("FlashFile", false)) {
                        if (a("bin", str)) {
                            arrayList3.add(str);
                        }
                    } else if (getIntent().getBooleanExtra("App-Log", false)) {
                        if (a("txt", str)) {
                            arrayList3.add(str);
                        }
                    } else if (!getIntent().getBooleanExtra("BackgroundImage", false)) {
                        arrayList3.add(str);
                    } else if (a("jpg", str) || a("png", str) || a("jpeg", str)) {
                        arrayList3.add(str);
                    }
                }
            }
            Collections.sort(arrayList2);
            Collections.sort(arrayList3);
            if (getIntent().getBooleanExtra("App-Log", false)) {
                Collections.reverse(arrayList3);
            }
            for (int i2 = 0; i2 < arrayList2.size(); i2++) {
                arrayList4.add("");
            }
            for (int i3 = 0; i3 < arrayList3.size(); i3++) {
                arrayList4.add(b(new File(this.f4356e + "/" + ((String) arrayList3.get(i3)))));
            }
            if (getIntent().getBooleanExtra("BackgroundImage", false)) {
                arrayList2.add(0, getString(R.string.RemoveBackgroundImage));
                arrayList4.add(0, "");
            }
            arrayList.addAll(arrayList2);
            arrayList.addAll(arrayList3);
        } else {
            if (this.f4356e.equals("/storage/emulated/0/Android/data/")) {
                arrayList2.add(getPackageName());
            }
            arrayList.addAll(arrayList2);
        }
        ArrayList arrayList5 = new ArrayList();
        for (int i4 = 0; i4 < arrayList.size(); i4++) {
            HashMap map = new HashMap(2);
            map.put("title", (String) arrayList.get(i4));
            if (i4 < arrayList4.size()) {
                map.put("subtitle", (String) arrayList4.get(i4));
            } else {
                map.put("subtitle", "");
            }
            arrayList5.add(map);
        }
        c cVar = new c(this, arrayList5, android.R.layout.simple_list_item_2, new String[]{"title", "subtitle"}, new int[]{android.R.id.text1, android.R.id.text2});
        setListAdapter(cVar);
        if (getIntent().hasExtra("App-Log")) {
            getListView().setLongClickable(true);
            getListView().setChoiceMode(2);
            getListView().setOnItemLongClickListener(new b(cVar));
        }
    }

    @Override // android.app.ListActivity
    protected void onListItemClick(ListView listView, View view, int i2, long j) {
        String str;
        boolean z = true;
        getListView().setItemChecked(i2, !getListView().isItemChecked(i2));
        if (getListView().getCheckedItemCount() != 0 && (getListView().getCheckedItemCount() <= 0 || !getListView().isItemChecked(i2))) {
            for (int i3 = 0; i3 < getListView().getChildCount(); i3++) {
                getListView().setItemChecked(i3, false);
            }
            return;
        }
        SimpleAdapter simpleAdapter = (SimpleAdapter) getListAdapter();
        String str2 = (String) ((Map) simpleAdapter.getItem(i2)).get("title");
        String str3 = this.f4356e;
        String strSubstring = str3.substring(0, str3.length() - 1);
        String str4 = File.separator;
        String strSubstring2 = strSubstring.substring(0, strSubstring.lastIndexOf(str4) + 1);
        if (Objects.equals(str2, "...")) {
            this.f4356e = strSubstring2;
            str2 = "";
        }
        if (this.f4356e.endsWith(str4)) {
            str = this.f4356e + str2;
        } else {
            str = this.f4356e + str4 + str2;
            f4353b = str;
        }
        Log.i("new path", str);
        if (new File(str).isDirectory()) {
            Intent intent = new Intent(this, (Class<?>) ListFileActivity.class);
            if (getIntent().getExtras() != null) {
                intent.putExtras(getIntent().getExtras());
            }
            intent.putExtra("path", str);
            startActivity(intent);
        } else if (getIntent().hasExtra("DeepOBDConfig")) {
            if (a("cccfg", str)) {
                try {
                    XmlPullParser xmlPullParserNewPullParser = XmlPullParserFactory.newInstance().newPullParser();
                    FileInputStream fileInputStream = new FileInputStream(new File(str));
                    xmlPullParserNewPullParser.setFeature("http://xmlpull.org/v1/doc/features.html#process-namespaces", false);
                    xmlPullParserNewPullParser.setInput(fileInputStream, null);
                    com.e39.ak.e39ibus.app.e3.a aVar = new com.e39.ak.e39ibus.app.e3.a(getApplicationContext());
                    String strA = aVar.a(xmlPullParserNewPullParser);
                    if (!strA.equals("")) {
                        System.out.println("pages file " + this.f4356e + str4 + strA);
                        StringBuilder sb = new StringBuilder();
                        sb.append(this.f4356e);
                        sb.append(str4);
                        sb.append(strA);
                        String string = sb.toString();
                        XmlPullParser xmlPullParserNewPullParser2 = XmlPullParserFactory.newInstance().newPullParser();
                        FileInputStream fileInputStream2 = new FileInputStream(new File(string));
                        xmlPullParserNewPullParser2.setFeature("http://xmlpull.org/v1/doc/features.html#process-namespaces", false);
                        xmlPullParserNewPullParser2.setInput(fileInputStream2, null);
                        String[] strArrB = aVar.b(xmlPullParserNewPullParser2);
                        if (strArrB.length > 0) {
                            System.out.println("pages " + Arrays.toString(strArrB));
                            PreferenceManager.getDefaultSharedPreferences(getApplicationContext()).edit().putString("DeepOBDPages", "").apply();
                            for (String str5 : strArrB) {
                                String str6 = this.f4356e + File.separator + str5;
                                XmlPullParser xmlPullParserNewPullParser3 = XmlPullParserFactory.newInstance().newPullParser();
                                System.out.println("data " + str6);
                                FileInputStream fileInputStream3 = new FileInputStream(new File(str6));
                                xmlPullParserNewPullParser3.setFeature("http://xmlpull.org/v1/doc/features.html#process-namespaces", false);
                                xmlPullParserNewPullParser3.setInput(fileInputStream3, null);
                                aVar.c(xmlPullParserNewPullParser3);
                            }
                        }
                    }
                } catch (IOException | XmlPullParserException e2) {
                    this.f4355d.c(getString(R.string.ImportFailed));
                    e2.printStackTrace();
                }
            } else {
                this.f4355d.c(getString(R.string.ImportFailed));
            }
            z = false;
        } else if (getIntent().hasExtra("ImportLightList")) {
            System.out.println(str.substring(str.length() - 4));
            if (a("xml", str)) {
                try {
                    XmlPullParser xmlPullParserNewPullParser4 = XmlPullParserFactory.newInstance().newPullParser();
                    FileInputStream fileInputStream4 = new FileInputStream(new File(str));
                    xmlPullParserNewPullParser4.setFeature("http://xmlpull.org/v1/doc/features.html#process-namespaces", false);
                    xmlPullParserNewPullParser4.setInput(fileInputStream4, null);
                    new com.e39.ak.e39ibus.app.e3.b(getApplicationContext()).a(xmlPullParserNewPullParser4);
                } catch (IOException | XmlPullParserException e3) {
                    this.f4355d.c(getString(R.string.ImportFailed));
                    e3.printStackTrace();
                    z = false;
                }
            } else {
                this.f4355d.c(getString(R.string.ImportFailed));
            }
            z = false;
        } else if (getIntent().hasExtra("ImportSettings")) {
            System.out.println(str.substring(str.length() - 4));
            if (a("xml", str)) {
                try {
                    XmlPullParser xmlPullParserNewPullParser5 = XmlPullParserFactory.newInstance().newPullParser();
                    FileInputStream fileInputStream5 = new FileInputStream(new File(str));
                    xmlPullParserNewPullParser5.setFeature("http://xmlpull.org/v1/doc/features.html#process-namespaces", false);
                    xmlPullParserNewPullParser5.setInput(fileInputStream5, null);
                    new com.e39.ak.e39ibus.app.e3.c(getApplicationContext()).b(xmlPullParserNewPullParser5);
                } catch (IOException | XmlPullParserException e4) {
                    this.f4355d.c(getString(R.string.ImportFailed));
                    e4.printStackTrace();
                    z = false;
                }
            } else {
                this.f4355d.c(getString(R.string.ImportFailed));
            }
            z = false;
        } else {
            if (getIntent().hasExtra("FlashFile")) {
                Log.i("ListFile", "file name: " + str);
                if (a("bin", str)) {
                    new com.e39.ak.e39ibus.app.t1.b(this, true).execute(str);
                } else {
                    this.f4355d.c("wrong file");
                }
            } else if (getIntent().hasExtra("App-Log")) {
                if (a("txt", str)) {
                    int checkedItemCount = getListView().getCheckedItemCount();
                    String[] strArr = new String[checkedItemCount];
                    Log.i("items", getListView().getCheckedItemCount() + " ");
                    int i4 = 0;
                    for (int i5 = 0; i5 < getListView().getCount(); i5++) {
                        if (getListView().isItemChecked(i5)) {
                            String str7 = (String) ((Map) simpleAdapter.getItem(i5)).get("title");
                            String str8 = this.f4356e;
                            String strSubstring3 = str8.substring(0, str8.length() - 1);
                            String str9 = File.separator;
                            String strSubstring4 = strSubstring3.substring(0, strSubstring3.lastIndexOf(str9) + 1);
                            if (Objects.equals(str7, "...")) {
                                this.f4356e = strSubstring4;
                                str7 = "";
                            }
                            if (this.f4356e.endsWith(str9)) {
                                str = this.f4356e + str7;
                            } else {
                                str = this.f4356e + str9 + str7;
                                f4353b = str;
                            }
                            Log.i("itemchecked", i5 + " " + str);
                            strArr[i4] = str;
                            i4++;
                        }
                    }
                    if (checkedItemCount == 0) {
                        strArr = new String[]{str};
                    }
                    new com.e39.ak.e39ibus.app.m1.c().a(this, strArr, false);
                } else {
                    this.f4355d.c("wrong file");
                }
            } else if (getIntent().hasExtra("BackgroundImage")) {
                Log.i("ListFile", "file name: " + str);
                if (str.contains(getString(R.string.RemoveBackgroundImage))) {
                    File file = new File(getFilesDir().getAbsolutePath() + "/background");
                    Log.i("ListFile", "delete file: " + file.getPath());
                    file.delete();
                } else {
                    try {
                        FileInputStream fileInputStream6 = new FileInputStream(new File(str));
                        FileOutputStream fileOutputStreamOpenFileOutput = openFileOutput("background", 0);
                        byte[] bArr = new byte[1024];
                        while (true) {
                            int i6 = fileInputStream6.read(bArr);
                            if (i6 <= 0) {
                                break;
                            } else {
                                fileOutputStreamOpenFileOutput.write(bArr, 0, i6);
                            }
                        }
                        fileInputStream6.close();
                        fileOutputStreamOpenFileOutput.close();
                    } catch (IOException e5) {
                        e5.printStackTrace();
                    }
                }
                com.e39.ak.e39ibus.app.j2.a.B0 = true;
            }
            z = false;
        }
        if (z) {
            finish();
        }
    }

    @Override // android.app.Activity
    protected void onPause() {
        super.onPause();
        Log.i("ListFile", "paused");
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        Log.i("ListFile", "resumed");
        if (getIntent().getBooleanExtra("BackgroundImage", false)) {
            Log.i("ChildCount", getListView().getChildCount() + " " + getListView().getChildAt(0));
        }
    }
}
