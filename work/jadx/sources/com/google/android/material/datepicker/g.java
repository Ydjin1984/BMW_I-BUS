package com.google.android.material.datepicker;

import android.annotation.SuppressLint;
import android.os.Build;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.TextView;
import java.util.Calendar;
import java.util.Locale;

/* JADX INFO: compiled from: DaysOfWeekAdapter.java */
/* JADX INFO: loaded from: classes.dex */
class g extends BaseAdapter {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f6660b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Calendar f6661c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final int f6662d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final int f6663e;

    static {
        f6660b = Build.VERSION.SDK_INT >= 26 ? 4 : 1;
    }

    public g() {
        Calendar calendarK = s.k();
        this.f6661c = calendarK;
        this.f6662d = calendarK.getMaximum(7);
        this.f6663e = calendarK.getFirstDayOfWeek();
    }

    private int b(int i2) {
        int i3 = i2 + this.f6663e;
        int i4 = this.f6662d;
        return i3 > i4 ? i3 - i4 : i3;
    }

    @Override // android.widget.Adapter
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public Integer getItem(int i2) {
        if (i2 >= this.f6662d) {
            return null;
        }
        return Integer.valueOf(b(i2));
    }

    @Override // android.widget.Adapter
    public int getCount() {
        return this.f6662d;
    }

    @Override // android.widget.Adapter
    public long getItemId(int i2) {
        return 0L;
    }

    @Override // android.widget.Adapter
    @SuppressLint({"WrongConstant"})
    public View getView(int i2, View view, ViewGroup viewGroup) {
        TextView textView = (TextView) view;
        if (view == null) {
            textView = (TextView) LayoutInflater.from(viewGroup.getContext()).inflate(c.b.a.b.h.r, viewGroup, false);
        }
        this.f6661c.set(7, b(i2));
        textView.setText(this.f6661c.getDisplayName(7, f6660b, textView.getResources().getConfiguration().locale));
        textView.setContentDescription(String.format(viewGroup.getContext().getString(c.b.a.b.j.n), this.f6661c.getDisplayName(7, 2, Locale.getDefault())));
        return textView;
    }
}
