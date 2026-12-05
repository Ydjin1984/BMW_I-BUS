package com.e39.ak.e39ibus.app;

import android.app.Activity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Objects;

/* JADX INFO: compiled from: ListViewAdapter.java */
/* JADX INFO: loaded from: classes.dex */
public class w1 extends BaseAdapter {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ArrayList<HashMap<String, String>> f6225b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    Activity f6226c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    TextView f6227d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    TextView f6228e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    TextView f6229f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    TextView f6230g;

    public w1(Activity activity, ArrayList<HashMap<String, String>> arrayList) {
        this.f6226c = activity;
        this.f6225b = arrayList;
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.f6225b.size();
    }

    @Override // android.widget.Adapter
    public Object getItem(int i2) {
        return this.f6225b.get(i2);
    }

    @Override // android.widget.Adapter
    public long getItemId(int i2) {
        return 0L;
    }

    @Override // android.widget.Adapter
    public View getView(int i2, View view, ViewGroup viewGroup) {
        LayoutInflater layoutInflater = this.f6226c.getLayoutInflater();
        if (view == null) {
            view = layoutInflater.inflate(R.layout.column_rowobd_, (ViewGroup) null);
            this.f6227d = (TextView) view.findViewById(R.id.obdcol1);
            this.f6228e = (TextView) view.findViewById(R.id.obdvalue1);
            this.f6229f = (TextView) view.findViewById(R.id.obdcol2);
            this.f6230g = (TextView) view.findViewById(R.id.obdvalue2);
        }
        HashMap<String, String> map = this.f6225b.get(i2);
        String string = MainActivity.y.getString("OBDFontSize", "");
        if (Objects.equals(string, "small")) {
            this.f6227d.setTextSize(10.0f);
            this.f6228e.setTextSize(10.0f);
            this.f6229f.setTextSize(10.0f);
            this.f6230g.setTextSize(10.0f);
        } else if (Objects.equals(string, "medium")) {
            this.f6227d.setTextSize(15.0f);
            this.f6228e.setTextSize(15.0f);
            this.f6229f.setTextSize(15.0f);
            this.f6230g.setTextSize(15.0f);
        } else if (Objects.equals(string, "big")) {
            this.f6227d.setTextSize(20.0f);
            this.f6228e.setTextSize(20.0f);
            this.f6229f.setTextSize(20.0f);
            this.f6230g.setTextSize(20.0f);
        }
        this.f6227d.setText(map.get("First"));
        this.f6228e.setText(map.get("Second"));
        this.f6229f.setText(map.get("Third"));
        this.f6230g.setText(map.get("Fourth"));
        return view;
    }
}
