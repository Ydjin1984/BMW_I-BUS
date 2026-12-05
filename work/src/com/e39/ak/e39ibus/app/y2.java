package com.e39.ak.e39ibus.app;

import android.content.SharedPreferences;
import android.os.Build;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.Fragment;
import androidx.viewpager.widget.ViewPager;
import com.google.android.material.tabs.TabLayout;
import java.util.Objects;

/* JADX INFO: compiled from: TabFragmentDSP.java */
/* JADX INFO: loaded from: classes.dex */
public class y2 extends Fragment {
    public static TabLayout c0 = null;
    public static ViewPager d0 = null;
    public static boolean e0 = false;
    static androidx.fragment.app.n f0;
    static int g0;
    SharedPreferences h0;

    /* JADX INFO: compiled from: TabFragmentDSP.java */
    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            y2.c0.setupWithViewPager(y2.d0);
        }
    }

    /* JADX INFO: compiled from: TabFragmentDSP.java */
    class b implements ViewPager.j {
        b() {
        }

        @Override // androidx.viewpager.widget.ViewPager.j
        public void a(int i2, float f2, int i3) {
        }

        @Override // androidx.viewpager.widget.ViewPager.j
        public void b(int i2) {
        }

        @Override // androidx.viewpager.widget.ViewPager.j
        public void c(int i2) {
            System.out.println(i2);
            y2.g0 = i2;
            if (i2 != 1) {
                return;
            }
            com.e39.ak.e39ibus.app.f1.b.b bVar = (com.e39.ak.e39ibus.app.f1.b.b) y2.f0.h0(y2.U1(R.id.viewpager, 1));
            com.e39.ak.e39ibus.app.f1.b.b.c0 = false;
            bVar.d0.setProgress(y2.this.h0.getInt("room", 0));
            bVar.e0.setProgress(y2.this.h0.getInt("echo", 0));
            String string = y2.this.h0.getString("DSP-Memo", "Speicher 1");
            if (Objects.equals(string, y2.this.R().getString(R.string.Concert_hall))) {
                bVar.U1();
            }
            if (Objects.equals(string, y2.this.R().getString(R.string.Jazzclub))) {
                bVar.U1();
            }
            if (Objects.equals(string, y2.this.R().getString(R.string.Cathedral))) {
                bVar.U1();
            }
            if (Objects.equals(string, y2.this.R().getString(R.string.save1))) {
                bVar.V1();
            }
            if (Objects.equals(string, y2.this.R().getString(R.string.save2))) {
                bVar.V1();
            }
            if (Objects.equals(string, y2.this.R().getString(R.string.save3))) {
                bVar.V1();
            }
            com.e39.ak.e39ibus.app.f1.b.b.c0 = true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String U1(int i2, int i3) {
        return "android:switcher:" + i2 + ":" + i3;
    }

    @Override // androidx.fragment.app.Fragment
    public void L0() {
        super.L0();
        e0 = false;
    }

    @Override // androidx.fragment.app.Fragment
    public void Q0() {
        super.Q0();
        e0 = true;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:12:0x00a2  */
    /* JADX WARN: Code duplicated, block: B:52:0x0165  */
    @Override // androidx.fragment.app.Fragment
    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(R.layout.fragment_tab_dsp, (ViewGroup) null);
        c0 = (TabLayout) viewInflate.findViewById(R.id.tabs);
        if (Objects.equals(MainActivity.x, "Light")) {
            if (Build.VERSION.SDK_INT >= 23) {
                c0.setBackgroundColor(o().getColor(R.color.grey));
                c0.J(o().getColor(R.color.darkergrey), o().getColor(R.color.black));
            } else {
                c0.setBackgroundColor(R().getColor(R.color.grey));
                c0.J(R().getColor(R.color.darkergrey), R().getColor(R.color.black));
            }
        }
        if (Build.VERSION.SDK_INT < 23) {
            String str = MainActivity.x;
            str.hashCode();
            switch (str) {
                case "Yellow":
                    c0.setSelectedTabIndicatorColor(R().getColor(R.color.yellow));
                    break;
                case "Red":
                    c0.setSelectedTabIndicatorColor(R().getColor(R.color.red));
                    break;
                case "Blue":
                    c0.setSelectedTabIndicatorColor(R().getColor(R.color.blue));
                    break;
                case "Dark":
                    c0.setSelectedTabIndicatorColor(R().getColor(R.color.color_amber));
                    break;
                case "Green":
                    c0.setSelectedTabIndicatorColor(R().getColor(android.R.color.holo_green_dark));
                    break;
                case "Light":
                    c0.setSelectedTabIndicatorColor(R().getColor(R.color.color_amber));
                    break;
                case "White":
                    c0.setSelectedTabIndicatorColor(R().getColor(R.color.white));
                    break;
            }
        } else {
            String str2 = MainActivity.x;
            str2.hashCode();
            switch (str2) {
                case "Yellow":
                    c0.setSelectedTabIndicatorColor(o().getColor(R.color.yellow));
                    break;
                case "Red":
                    c0.setSelectedTabIndicatorColor(o().getColor(R.color.red));
                    break;
                case "Blue":
                    c0.setSelectedTabIndicatorColor(o().getColor(R.color.blue));
                    break;
                case "Dark":
                    c0.setSelectedTabIndicatorColor(o().getColor(R.color.color_amber));
                    break;
                case "Green":
                    c0.setSelectedTabIndicatorColor(o().getColor(android.R.color.holo_green_dark));
                    break;
                case "Light":
                    c0.setSelectedTabIndicatorColor(o().getColor(R.color.color_amber));
                    break;
                case "White":
                    c0.setSelectedTabIndicatorColor(o().getColor(R.color.white));
                    break;
            }
        }
        d0 = (ViewPager) viewInflate.findViewById(R.id.viewpager);
        this.h0 = PreferenceManager.getDefaultSharedPreferences(o().getBaseContext());
        f0 = u();
        d0.setAdapter(new h2(u()));
        ViewGroup.LayoutParams layoutParams = c0.getLayoutParams();
        layoutParams.height = x2.f0;
        c0.setLayoutParams(layoutParams);
        c0.post(new a());
        d0.c(new b());
        return viewInflate;
    }
}
