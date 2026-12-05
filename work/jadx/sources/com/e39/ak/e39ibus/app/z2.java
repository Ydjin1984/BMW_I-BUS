package com.e39.ak.e39ibus.app;

import android.annotation.SuppressLint;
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

/* JADX INFO: compiled from: TabFragmentVehicleInfo.java */
/* JADX INFO: loaded from: classes.dex */
public class z2 extends Fragment {
    public static TabLayout c0;
    public static ViewPager d0;
    static androidx.fragment.app.n e0;
    SharedPreferences f0;

    /* JADX INFO: compiled from: TabFragmentVehicleInfo.java */
    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            z2.c0.setupWithViewPager(z2.d0);
        }
    }

    /* JADX INFO: compiled from: TabFragmentVehicleInfo.java */
    class b implements ViewPager.j {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ int f6318a;

        b(int i2) {
            this.f6318a = i2;
        }

        @Override // androidx.viewpager.widget.ViewPager.j
        public void a(int i2, float f2, int i3) {
        }

        @Override // androidx.viewpager.widget.ViewPager.j
        public void b(int i2) {
        }

        @Override // androidx.viewpager.widget.ViewPager.j
        public void c(int i2) {
            if (i2 == this.f6318a) {
                Fragment fragmentH0 = z2.e0.h0("android:switcher:2131297457:" + z2.d0.getCurrentItem());
                int currentItem = z2.d0.getCurrentItem();
                int i3 = this.f6318a;
                if (currentItem == i3 && fragmentH0 != null) {
                    com.e39.ak.e39ibus.app.r1.d dVar = (com.e39.ak.e39ibus.app.r1.d) z2.e0.h0(z2.U1(R.id.viewpager, i3));
                    try {
                        if (dVar.f0()) {
                            dVar.c0 = true;
                            if (!dVar.d0.isAlive()) {
                                dVar.d0.start();
                            }
                        }
                    } catch (Exception unused) {
                    }
                }
            }
            if (i2 != 2 || this.f6318a == 2) {
                return;
            }
            UsbService.w(o1.l0(new int[]{128, 4, 255, 87, 1, 45}), false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String U1(int i2, int i3) {
        return "android:switcher:" + i2 + ":" + i3;
    }

    @Override // androidx.fragment.app.Fragment
    public void v0(Bundle bundle) {
        super.v0(bundle);
        this.f0 = PreferenceManager.getDefaultSharedPreferences(v());
    }

    /* JADX WARN: Code duplicated, block: B:36:0x00e2  */
    /* JADX WARN: Code duplicated, block: B:70:0x0196  */
    @Override // androidx.fragment.app.Fragment
    @SuppressLint({"ClickableViewAccessibility"})
    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(R.layout.fragment_tab, (ViewGroup) null);
        try {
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
                switch (MainActivity.x) {
                    case "Dark":
                        c0.setSelectedTabIndicatorColor(R().getColor(R.color.color_amber));
                        break;
                    case "Light":
                        c0.setSelectedTabIndicatorColor(R().getColor(R.color.color_amber));
                        break;
                    case "White":
                        c0.setSelectedTabIndicatorColor(R().getColor(R.color.white));
                        break;
                    case "Red":
                        c0.setSelectedTabIndicatorColor(R().getColor(R.color.red));
                        break;
                    case "Blue":
                        c0.setSelectedTabIndicatorColor(R().getColor(R.color.blue));
                        break;
                    case "Green":
                        c0.setSelectedTabIndicatorColor(R().getColor(android.R.color.holo_green_dark));
                        break;
                    case "Yellow":
                        c0.setSelectedTabIndicatorColor(R().getColor(R.color.yellow));
                        break;
                }
            } else {
                switch (MainActivity.x) {
                    case "Dark":
                        c0.setSelectedTabIndicatorColor(o().getColor(R.color.color_amber));
                        break;
                    case "Light":
                        c0.setSelectedTabIndicatorColor(o().getColor(R.color.color_amber));
                        break;
                    case "White":
                        c0.setSelectedTabIndicatorColor(o().getColor(R.color.white));
                        break;
                    case "Red":
                        c0.setSelectedTabIndicatorColor(o().getColor(R.color.red));
                        break;
                    case "Blue":
                        c0.setSelectedTabIndicatorColor(o().getColor(R.color.blue));
                        break;
                    case "Green":
                        c0.setSelectedTabIndicatorColor(o().getColor(android.R.color.holo_green_dark));
                        break;
                    case "Yellow":
                        c0.setSelectedTabIndicatorColor(o().getColor(R.color.yellow));
                        break;
                }
            }
            int i2 = PreferenceManager.getDefaultSharedPreferences(o()).getString(X(R.string.Key_BMWModel), "E39").equals("E46") ? 2 : 3;
            d0 = (ViewPager) viewInflate.findViewById(R.id.viewpager);
            ViewGroup.LayoutParams layoutParams = c0.getLayoutParams();
            layoutParams.height = x2.f0;
            c0.setLayoutParams(layoutParams);
            androidx.fragment.app.n nVarU = u();
            e0 = nVarU;
            d0.setAdapter(new i2(nVarU, i2));
            c0.post(new a());
            d0.c(new b(i2));
        } catch (Exception unused) {
        }
        return viewInflate;
    }
}
