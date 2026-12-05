package com.e39.ak.e39ibus.app;

import android.content.SharedPreferences;
import android.graphics.PorterDuff;
import android.os.Handler;
import android.preference.PreferenceManager;
import android.util.Log;
import android.view.View;
import android.widget.ImageView;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: compiled from: OpenedDoors.java */
/* JADX INFO: loaded from: classes.dex */
public class k2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static boolean f5418a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static boolean f5419b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static boolean f5420c = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static boolean f5421d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static boolean f5422e = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static boolean f5423f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static boolean f5424g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static boolean f5425h = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    static boolean f5426i = true;
    static boolean j = true;
    static boolean k = true;
    static boolean l = true;
    public static boolean m = false;
    static boolean n = false;
    static boolean o = false;
    static boolean p = false;
    static boolean q = false;

    /* JADX INFO: compiled from: OpenedDoors.java */
    class a implements View.OnClickListener {
        a() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            UsbService.w(o1.S0(false), false);
        }
    }

    /* JADX INFO: compiled from: OpenedDoors.java */
    class b extends TimerTask {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ImageView f5427b;

        b(ImageView imageView) {
            this.f5427b = imageView;
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            try {
                if (k2.k) {
                    this.f5427b.setVisibility(8);
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: OpenedDoors.java */
    class c implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ImageView f5428b;

        c(ImageView imageView) {
            this.f5428b = imageView;
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                if (k2.k) {
                    this.f5428b.setVisibility(8);
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:76:0x01eb  */
    public static void a(View view) {
        byte b2;
        int i2;
        int i3;
        int i4;
        try {
            ImageView imageView = (ImageView) view.findViewById(R.id.Open_Doors);
            ImageView imageView2 = (ImageView) view.findViewById(R.id.Door_FL);
            ImageView imageView3 = (ImageView) view.findViewById(R.id.Door_FR);
            ImageView imageView4 = (ImageView) view.findViewById(R.id.Door_RL);
            ImageView imageView5 = (ImageView) view.findViewById(R.id.Door_RR);
            ImageView imageView6 = (ImageView) view.findViewById(R.id.Door_TR);
            ImageView imageView7 = (ImageView) view.findViewById(R.id.Door_SD);
            ImageView imageView8 = (ImageView) view.findViewById(R.id.Door_BO);
            ImageView imageView9 = (ImageView) view.findViewById(R.id.lock);
            if (m) {
                d(imageView, R.drawable.sledge);
                imageView2.setVisibility(8);
                imageView3.setVisibility(8);
                imageView4.setVisibility(8);
                imageView5.setVisibility(8);
                imageView6.setVisibility(8);
                imageView8.setVisibility(8);
                imageView7.setVisibility(8);
            } else {
                SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(view.getContext());
                if (x2.e0.getCurrentItem() != 0 || (defaultSharedPreferences.getBoolean(view.getContext().getString(R.string.Key_ShowLightsOn), true) && (!o1.n.r || o1.k3))) {
                    com.e39.ak.e39ibus.app.j2.a.N0 = true;
                }
                if (!j) {
                    f5423f = false;
                }
                if (!f5426i) {
                    f5418a = false;
                }
                if (o1.L0 > 0) {
                    n = o1.L2;
                    o = o1.M2;
                    p = o1.N2;
                    q = o1.O2;
                    if (!l) {
                        p = false;
                        q = false;
                    }
                } else {
                    n = false;
                    o = false;
                    p = false;
                    q = false;
                }
                if (imageView3 != null && imageView2 != null && imageView4 != null && imageView5 != null && imageView6 != null && imageView7 != null && imageView8 != null) {
                    Log.i(d.a.a.a.a(3269090976490258725L), d.a.a.a.a(3269090912065749285L));
                    String str = MainActivity.C;
                    switch (str.hashCode()) {
                        case -1671415197:
                            if (!str.equals(d.a.a.a.a(3269090791806664997L))) {
                                b2 = -1;
                            } else {
                                b2 = 2;
                            }
                            break;
                        case -1646063306:
                            if (!str.equals(d.a.a.a.a(3269090757446926629L))) {
                                b2 = -1;
                            } else {
                                b2 = 3;
                            }
                            break;
                        case -1646063269:
                            if (!str.equals(d.a.a.a.a(3269090723087188261L))) {
                                b2 = -1;
                            } else {
                                b2 = 4;
                            }
                            break;
                        case -1646063058:
                            if (!str.equals(d.a.a.a.a(3269090688727449893L))) {
                                b2 = -1;
                            } else {
                                b2 = 5;
                            }
                            break;
                        case -1645556609:
                            if (!str.equals(d.a.a.a.a(3269090641482809637L))) {
                                b2 = -1;
                            } else {
                                b2 = 7;
                            }
                            break;
                        case 68098:
                            if (!str.equals(d.a.a.a.a(3269090555583463717L))) {
                                b2 = -1;
                            } else {
                                b2 = 10;
                            }
                            break;
                        case 68099:
                            if (!str.equals(d.a.a.a.a(3269090538403594533L))) {
                                b2 = -1;
                            } else {
                                b2 = 11;
                            }
                            break;
                        case 65353664:
                            if (!str.equals(d.a.a.a.a(3269090607123071269L))) {
                                b2 = -1;
                            } else {
                                b2 = 8;
                            }
                            break;
                        case 65443035:
                            if (!str.equals(d.a.a.a.a(3269090564173398309L))) {
                                b2 = -1;
                            } else {
                                b2 = 9;
                            }
                            break;
                        case 166241577:
                            if (!str.equals(d.a.a.a.a(3269090521223725349L))) {
                                b2 = -1;
                            } else {
                                b2 = 12;
                            }
                            break;
                        case 2024255686:
                            if (!str.equals(d.a.a.a.a(3269090869116076325L))) {
                                b2 = -1;
                            } else {
                                b2 = 0;
                            }
                            break;
                        case 2024285477:
                            if (!str.equals(d.a.a.a.a(3269090821871436069L))) {
                                b2 = -1;
                            } else {
                                b2 = 1;
                            }
                            break;
                        case 2025119625:
                            if (!str.equals(d.a.a.a.a(3269090654367711525L))) {
                                b2 = -1;
                            } else {
                                b2 = 6;
                            }
                            break;
                        default:
                            b2 = -1;
                            break;
                    }
                    switch (b2) {
                        case 0:
                            d(imageView, R.drawable.bmw_e38_ohne_t);
                            if (f5419b) {
                                d(imageView2, R.drawable.bmw_e38_vl_auf);
                            } else if (n) {
                                d(imageView2, R.drawable.bmw_e38_vl_win);
                            } else {
                                d(imageView2, R.drawable.bmw_e38_vl);
                            }
                            if (f5420c) {
                                d(imageView3, R.drawable.bmw_e38_vr_auf);
                            } else if (o) {
                                d(imageView3, R.drawable.bmw_e38_vr_win);
                            } else {
                                d(imageView3, R.drawable.bmw_e38_vr);
                            }
                            if (f5421d) {
                                d(imageView4, R.drawable.bmw_e38_hl_auf);
                            } else if (p) {
                                d(imageView4, R.drawable.bmw_e38_hl_win);
                            } else {
                                d(imageView4, R.drawable.bmw_e38_hl);
                            }
                            if (f5422e) {
                                d(imageView5, R.drawable.bmw_e38_hr_auf);
                            } else if (q) {
                                d(imageView5, R.drawable.bmw_e38_hr_win);
                            } else {
                                d(imageView5, R.drawable.bmw_e38_hr);
                            }
                            if (f5424g) {
                                imageView6.setVisibility(0);
                                d(imageView6, R.drawable.bmw_e38_hk);
                            } else {
                                imageView6.setVisibility(8);
                            }
                            if (f5423f) {
                                imageView7.setVisibility(0);
                                d(imageView7, R.drawable.bmw_e38_sd);
                            } else {
                                imageView7.setVisibility(8);
                            }
                            if (!f5418a) {
                                imageView8.setVisibility(8);
                            } else {
                                imageView8.setVisibility(0);
                                d(imageView8, R.drawable.bmw_e38_mh);
                            }
                            break;
                        case 1:
                            d(imageView, R.drawable.bmw_e39_m5_ohne_t);
                            if (f5419b) {
                                d(imageView2, R.drawable.bmw_e39_m5_vl_auf);
                            } else if (n) {
                                d(imageView2, R.drawable.bmw_e39_m5_vl_win);
                            } else {
                                d(imageView2, R.drawable.bmw_e39_m5_vl);
                            }
                            if (f5420c) {
                                d(imageView3, R.drawable.bmw_e39_m5_vr_auf);
                            } else if (o) {
                                d(imageView3, R.drawable.bmw_e39_m5_vr_win);
                            } else {
                                d(imageView3, R.drawable.bmw_e39_m5_vr);
                            }
                            if (f5421d) {
                                d(imageView4, R.drawable.bmw_e39_m5_hl_auf);
                            } else if (p) {
                                d(imageView4, R.drawable.bmw_e39_m5_hl_win);
                            } else {
                                d(imageView4, R.drawable.bmw_e39_m5_hl);
                            }
                            if (f5422e) {
                                d(imageView5, R.drawable.bmw_e39_m5_hr_auf);
                            } else if (q) {
                                d(imageView5, R.drawable.bmw_e39_m5_hr_win);
                            } else {
                                d(imageView5, R.drawable.bmw_e39_m5_hr);
                            }
                            if (f5424g) {
                                imageView6.setVisibility(0);
                                d(imageView6, R.drawable.bmw_e39_m5_hk);
                            } else {
                                imageView6.setVisibility(8);
                            }
                            if (f5423f) {
                                imageView7.setVisibility(0);
                                d(imageView7, R.drawable.bmw_e39_m5_sd);
                            } else {
                                imageView7.setVisibility(8);
                            }
                            if (!f5418a) {
                                imageView8.setVisibility(8);
                            } else {
                                imageView8.setVisibility(0);
                                d(imageView8, R.drawable.bmw_e39_m5_mh);
                            }
                            break;
                        case 2:
                            d(imageView, R.drawable.bmw_e39_touring_ohne_t);
                            if (f5419b) {
                                d(imageView2, R.drawable.bmw_e39_touring_vl_auf);
                            } else if (n) {
                                d(imageView2, R.drawable.bmw_e39_touring_vl_win);
                            } else {
                                d(imageView2, R.drawable.bmw_e39_touring_vl);
                            }
                            if (f5420c) {
                                d(imageView3, R.drawable.bmw_e39_touring_vr_auf);
                            } else if (o) {
                                d(imageView3, R.drawable.bmw_e39_touring_vr_win);
                            } else {
                                d(imageView3, R.drawable.bmw_e39_touring_vr);
                            }
                            if (f5421d) {
                                d(imageView4, R.drawable.bmw_e39_touring_hl_auf);
                            } else if (p) {
                                d(imageView4, R.drawable.bmw_e39_touring_hl_win);
                            } else {
                                d(imageView4, R.drawable.bmw_e39_touring_hl);
                            }
                            if (f5422e) {
                                d(imageView5, R.drawable.bmw_e39_touring_hr_auf);
                            } else if (q) {
                                d(imageView5, R.drawable.bmw_e39_touring_hr_win);
                            } else {
                                d(imageView5, R.drawable.bmw_e39_touring_hr);
                            }
                            if (f5424g) {
                                imageView6.setVisibility(0);
                                d(imageView6, R.drawable.bmw_e39_touring_hk);
                            } else {
                                imageView6.setVisibility(8);
                            }
                            if (f5423f) {
                                imageView7.setVisibility(0);
                                d(imageView7, R.drawable.bmw_e39_touring_sd);
                            } else {
                                imageView7.setVisibility(8);
                            }
                            if (!f5418a) {
                                imageView8.setVisibility(8);
                            } else {
                                imageView8.setVisibility(0);
                                d(imageView8, R.drawable.bmw_e39_touring_mh);
                            }
                            break;
                        case 3:
                            d(imageView, R.drawable.bmw_e46_compact_ohne_t);
                            if (f5419b) {
                                d(imageView2, R.drawable.bmw_e46_compact_vl_auf);
                            } else if (n) {
                                d(imageView2, R.drawable.bmw_e46_compact_vl_win);
                            } else {
                                d(imageView2, R.drawable.bmw_e46_compact_vl);
                            }
                            if (f5420c) {
                                d(imageView3, R.drawable.bmw_e46_compact_vr_auf);
                            } else if (o) {
                                d(imageView3, R.drawable.bmw_e46_compact_vr_win);
                            } else {
                                d(imageView3, R.drawable.bmw_e46_compact_vr);
                            }
                            if (p) {
                                d(imageView4, R.drawable.bmw_e46_compact_hl_win);
                                imageView4.setVisibility(0);
                            } else {
                                imageView4.setVisibility(8);
                            }
                            if (q) {
                                d(imageView5, R.drawable.bmw_e46_compact_hr_win);
                                imageView5.setVisibility(0);
                            } else {
                                imageView5.setVisibility(8);
                            }
                            if (f5424g) {
                                imageView6.setVisibility(0);
                                d(imageView6, R.drawable.bmw_e46_compact_hk);
                            } else {
                                imageView6.setVisibility(8);
                            }
                            if (f5423f) {
                                imageView7.setVisibility(0);
                                d(imageView7, R.drawable.bmw_e39_m5_sd);
                            } else {
                                imageView7.setVisibility(8);
                            }
                            if (!f5418a) {
                                imageView8.setVisibility(8);
                            } else {
                                imageView8.setVisibility(0);
                                d(imageView8, R.drawable.bmw_e46_compact_mh);
                            }
                            break;
                        case 4:
                            d(imageView, R.drawable.bmw_e46_convertible_ohne_t);
                            if (f5419b) {
                                d(imageView2, R.drawable.bmw_e46_convertible_vl_auf);
                            } else if (n) {
                                d(imageView2, R.drawable.bmw_e46_convertible_vl_win);
                            } else {
                                d(imageView2, R.drawable.bmw_e46_convertible_vl);
                            }
                            if (f5420c) {
                                d(imageView3, R.drawable.bmw_e46_convertible_vr_auf);
                            } else if (o) {
                                d(imageView3, R.drawable.bmw_e46_convertible_vr_win);
                            } else {
                                d(imageView3, R.drawable.bmw_e46_convertible_vr);
                            }
                            if (p) {
                                d(imageView4, R.drawable.bmw_e46_coupe_hl_win);
                                imageView4.setVisibility(0);
                            } else {
                                imageView4.setVisibility(8);
                            }
                            if (q) {
                                d(imageView5, R.drawable.bmw_e46_coupe_hr_win);
                                imageView5.setVisibility(0);
                            } else {
                                imageView5.setVisibility(8);
                            }
                            if (f5424g) {
                                imageView6.setVisibility(0);
                                d(imageView6, R.drawable.bmw_e46_convertible_hk);
                            } else {
                                imageView6.setVisibility(8);
                            }
                            if (f5418a) {
                                imageView8.setVisibility(0);
                                d(imageView8, R.drawable.bmw_e46_convertible_mh);
                                i2 = 8;
                            } else {
                                i2 = 8;
                                imageView8.setVisibility(8);
                            }
                            imageView7.setVisibility(i2);
                            break;
                        case 5:
                            d(imageView, R.drawable.bmw_e46_coupe_ohne_t);
                            if (f5419b) {
                                d(imageView2, R.drawable.bmw_e46_coupe_vl_auf);
                            } else if (n) {
                                d(imageView2, R.drawable.bmw_e46_coupe_vl_win);
                            } else {
                                d(imageView2, R.drawable.bmw_e46_coupe_vl);
                            }
                            if (f5420c) {
                                d(imageView3, R.drawable.bmw_e46_coupe_vr_auf);
                            } else if (o) {
                                d(imageView3, R.drawable.bmw_e46_coupe_vr_win);
                            } else {
                                d(imageView3, R.drawable.bmw_e46_coupe_vr);
                            }
                            if (p) {
                                d(imageView4, R.drawable.bmw_e46_coupe_hl_win);
                                imageView4.setVisibility(0);
                            } else {
                                imageView4.setVisibility(8);
                            }
                            if (q) {
                                d(imageView5, R.drawable.bmw_e46_coupe_hr_win);
                                imageView5.setVisibility(0);
                            } else {
                                imageView5.setVisibility(8);
                            }
                            if (f5424g) {
                                imageView6.setVisibility(0);
                                d(imageView6, R.drawable.bmw_e46_coupe_hk);
                            } else {
                                imageView6.setVisibility(8);
                            }
                            if (f5423f) {
                                imageView7.setVisibility(0);
                                d(imageView7, R.drawable.bmw_e46_touring_sd);
                            } else {
                                imageView7.setVisibility(8);
                            }
                            if (!f5418a) {
                                imageView8.setVisibility(8);
                            } else {
                                imageView8.setVisibility(0);
                                d(imageView8, R.drawable.bmw_e46_coupe_mh);
                            }
                            break;
                        case 6:
                            d(imageView, R.drawable.bmw_e46_limo_ohne_t);
                            if (f5419b) {
                                d(imageView2, R.drawable.bmw_e46_limo_vl);
                            } else if (n) {
                                d(imageView2, R.drawable.bmw_e46_limo_vl_zu_win);
                            } else {
                                d(imageView2, R.drawable.bmw_e46_limo_vl_zu);
                            }
                            if (f5420c) {
                                d(imageView3, R.drawable.bmw_e46_limo_vr);
                            } else if (o) {
                                d(imageView3, R.drawable.bmw_e46_limo_vr_zu_win);
                            } else {
                                d(imageView3, R.drawable.bmw_e46_limo_vr_zu);
                            }
                            if (f5421d) {
                                d(imageView4, R.drawable.bmw_e46_limo_hl);
                            } else if (p) {
                                d(imageView4, R.drawable.bmw_e46_limo_hl_zu_win);
                            } else {
                                d(imageView4, R.drawable.bmw_e46_limo_hl_zu);
                            }
                            if (f5422e) {
                                d(imageView5, R.drawable.bmw_e46_limo_hr);
                            } else if (q) {
                                d(imageView5, R.drawable.bmw_e46_limo_hr_zu_win);
                            } else {
                                d(imageView5, R.drawable.bmw_e46_limo_hr_zu);
                            }
                            if (f5424g) {
                                imageView6.setVisibility(0);
                                d(imageView6, R.drawable.bmw_e46_limo_hk);
                            } else {
                                imageView6.setVisibility(8);
                            }
                            if (f5423f) {
                                imageView7.setVisibility(0);
                                d(imageView7, R.drawable.bmw_e46_limo_sd);
                            } else {
                                imageView7.setVisibility(8);
                            }
                            if (!f5418a) {
                                imageView8.setVisibility(8);
                            } else {
                                imageView8.setVisibility(0);
                                d(imageView8, R.drawable.bmw_e46_limo_mh);
                            }
                            break;
                        case 7:
                            d(imageView, R.drawable.bmw_e46_touring_ohne_t);
                            if (f5419b) {
                                d(imageView2, R.drawable.bmw_e46_touring_vl_auf);
                            } else if (n) {
                                d(imageView2, R.drawable.bmw_e46_touring_vl_win);
                            } else {
                                d(imageView2, R.drawable.bmw_e46_touring_vl);
                            }
                            if (f5420c) {
                                d(imageView3, R.drawable.bmw_e46_touring_vr_auf);
                            } else if (o) {
                                d(imageView3, R.drawable.bmw_e46_touring_vr_win);
                            } else {
                                d(imageView3, R.drawable.bmw_e46_touring_vr);
                            }
                            if (f5421d) {
                                d(imageView4, R.drawable.bmw_e46_touring_hl_auf);
                            } else if (p) {
                                d(imageView4, R.drawable.bmw_e46_touring_hl_win);
                            } else {
                                d(imageView4, R.drawable.bmw_e46_touring_hl);
                            }
                            if (f5422e) {
                                d(imageView5, R.drawable.bmw_e46_touring_hr_auf);
                            } else if (q) {
                                d(imageView5, R.drawable.bmw_e46_touring_hr_win);
                            } else {
                                d(imageView5, R.drawable.bmw_e46_touring_hr);
                            }
                            if (f5424g) {
                                imageView6.setVisibility(0);
                                d(imageView6, R.drawable.bmw_e46_touring_hk);
                            } else {
                                imageView6.setVisibility(8);
                            }
                            if (f5423f) {
                                imageView7.setVisibility(0);
                                d(imageView7, R.drawable.bmw_e46_touring_sd);
                            } else {
                                imageView7.setVisibility(8);
                            }
                            if (!f5418a) {
                                imageView8.setVisibility(8);
                            } else {
                                imageView8.setVisibility(0);
                                d(imageView8, R.drawable.bmw_e46_touring_mh);
                            }
                            break;
                        case 8:
                            d(imageView, R.drawable.bmw_x5_e53_ohne_t);
                            if (f5419b) {
                                d(imageView2, R.drawable.bmw_x5_e53_vl_auf);
                            } else if (n) {
                                d(imageView2, R.drawable.bmw_x5_e53_vl_win);
                            } else {
                                d(imageView2, R.drawable.bmw_x5_e53_vl);
                            }
                            if (f5420c) {
                                d(imageView3, R.drawable.bmw_x5_e53_vr_auf);
                            } else if (o) {
                                d(imageView3, R.drawable.bmw_x5_e53_vr_win);
                            } else {
                                d(imageView3, R.drawable.bmw_x5_e53_vr);
                            }
                            if (f5421d) {
                                d(imageView4, R.drawable.bmw_x5_e53_hl_auf);
                            } else if (p) {
                                d(imageView4, R.drawable.bmw_x5_e53_hl_win);
                            } else {
                                d(imageView4, R.drawable.bmw_x5_e53_hl);
                            }
                            if (f5422e) {
                                d(imageView5, R.drawable.bmw_x5_e53_hr_auf);
                            } else if (q) {
                                d(imageView5, R.drawable.bmw_x5_e53_hr_win);
                            } else {
                                d(imageView5, R.drawable.bmw_x5_e53_hr);
                            }
                            if (f5424g) {
                                imageView6.setVisibility(0);
                                d(imageView6, R.drawable.bmw_x5_e53_hk);
                            } else {
                                imageView6.setVisibility(8);
                            }
                            if (f5423f) {
                                imageView7.setVisibility(0);
                                d(imageView7, R.drawable.bmw_x5_e53_sd);
                            } else {
                                imageView7.setVisibility(8);
                            }
                            if (!f5418a) {
                                imageView8.setVisibility(8);
                            } else {
                                imageView8.setVisibility(0);
                                d(imageView8, R.drawable.bmw_x5_e53_mh);
                            }
                            break;
                        case 9:
                            d(imageView, R.drawable.bmw_e83_x3_ohne_t);
                            if (f5419b) {
                                d(imageView2, R.drawable.bmw_e83_x3_vl_auf);
                            } else if (n) {
                                d(imageView2, R.drawable.bmw_e83_x3_vl_win);
                            } else {
                                d(imageView2, R.drawable.bmw_e83_x3_vl);
                            }
                            if (f5420c) {
                                d(imageView3, R.drawable.bmw_e83_x3_vr_auf);
                            } else if (o) {
                                d(imageView3, R.drawable.bmw_e83_x3_vr_win);
                            } else {
                                d(imageView3, R.drawable.bmw_e83_x3_vr);
                            }
                            if (f5421d) {
                                d(imageView4, R.drawable.bmw_e83_x3_hl_auf);
                            } else if (p) {
                                d(imageView4, R.drawable.bmw_e83_x3_hl_win);
                            } else {
                                d(imageView4, R.drawable.bmw_e83_x3_hl);
                            }
                            if (f5422e) {
                                d(imageView5, R.drawable.bmw_e83_x3_hr_auf);
                            } else if (q) {
                                d(imageView5, R.drawable.bmw_e83_x3_hr_win);
                            } else {
                                d(imageView5, R.drawable.bmw_e83_x3_hr);
                            }
                            if (f5424g) {
                                imageView6.setVisibility(0);
                                d(imageView6, R.drawable.bmw_e83_x3_hk);
                            } else {
                                imageView6.setVisibility(8);
                            }
                            if (f5423f) {
                                imageView7.setVisibility(0);
                                d(imageView7, R.drawable.bmw_x5_e53_sd);
                            } else {
                                imageView7.setVisibility(8);
                            }
                            if (!f5418a) {
                                imageView8.setVisibility(8);
                            } else {
                                imageView8.setVisibility(0);
                                d(imageView8, R.drawable.bmw_e83_x3_mh);
                            }
                            break;
                        case 10:
                            d(imageView, R.drawable.bmw_e85_ohne_t);
                            if (f5419b) {
                                d(imageView2, R.drawable.bmw_e85_vl_auf);
                            } else if (n) {
                                d(imageView2, R.drawable.bmw_e85_vl_win);
                            } else {
                                d(imageView2, R.drawable.bmw_e85_vl);
                            }
                            if (f5420c) {
                                d(imageView3, R.drawable.bmw_e85_vr_auf);
                            } else if (o) {
                                d(imageView3, R.drawable.bmw_e85_vr_win);
                            } else {
                                d(imageView3, R.drawable.bmw_e85_vr);
                            }
                            if (p) {
                                d(imageView4, R.drawable.bmw_e86_hl_win);
                                imageView4.setVisibility(0);
                            } else {
                                imageView4.setVisibility(8);
                            }
                            if (q) {
                                d(imageView5, R.drawable.bmw_e86_hr_win);
                                imageView5.setVisibility(0);
                            } else {
                                imageView5.setVisibility(8);
                            }
                            if (f5424g) {
                                imageView6.setVisibility(0);
                                d(imageView6, R.drawable.bmw_e85_hk);
                            } else {
                                imageView6.setVisibility(8);
                            }
                            if (f5418a) {
                                imageView8.setVisibility(0);
                                d(imageView8, R.drawable.bmw_e85_mh);
                                i3 = 8;
                            } else {
                                i3 = 8;
                                imageView8.setVisibility(8);
                            }
                            imageView7.setVisibility(i3);
                            break;
                        case 11:
                            d(imageView, R.drawable.bmw_e86_ohne_t);
                            if (f5419b) {
                                d(imageView2, R.drawable.bmw_e86_vl_auf);
                            } else if (n) {
                                d(imageView2, R.drawable.bmw_e86_vl_win);
                            } else {
                                d(imageView2, R.drawable.bmw_e86_vl);
                            }
                            if (f5420c) {
                                d(imageView3, R.drawable.bmw_e86_vr_auf);
                            } else if (o) {
                                d(imageView3, R.drawable.bmw_e86_vr_win);
                            } else {
                                d(imageView3, R.drawable.bmw_e86_vr);
                            }
                            if (p) {
                                d(imageView4, R.drawable.bmw_e86_hl_win);
                                imageView4.setVisibility(0);
                            } else {
                                imageView4.setVisibility(8);
                            }
                            if (q) {
                                d(imageView5, R.drawable.bmw_e86_hr_win);
                                imageView5.setVisibility(0);
                            } else {
                                imageView5.setVisibility(8);
                            }
                            if (f5424g) {
                                imageView6.setVisibility(0);
                                d(imageView6, R.drawable.bmw_e86_hk);
                            } else {
                                imageView6.setVisibility(8);
                            }
                            if (f5418a) {
                                imageView8.setVisibility(0);
                                d(imageView8, R.drawable.bmw_e86_mh);
                                i4 = 8;
                            } else {
                                i4 = 8;
                                imageView8.setVisibility(8);
                            }
                            imageView7.setVisibility(i4);
                            break;
                        case 12:
                            d(imageView, R.drawable.range_rover_ohne_t);
                            if (f5419b) {
                                d(imageView2, R.drawable.range_rover_vl_auf);
                            } else if (n) {
                                d(imageView2, R.drawable.range_rover_vl_win);
                            } else {
                                d(imageView2, R.drawable.range_rover_vl);
                            }
                            if (f5420c) {
                                d(imageView3, R.drawable.range_rover_vr_auf);
                            } else if (o) {
                                d(imageView3, R.drawable.range_rover_vr);
                            } else {
                                d(imageView3, R.drawable.range_rover_vr);
                            }
                            if (f5421d) {
                                d(imageView4, R.drawable.range_rover_hl_auf);
                            } else if (p) {
                                d(imageView4, R.drawable.range_rover_hl_win);
                            } else {
                                d(imageView4, R.drawable.range_rover_hl);
                            }
                            if (f5422e) {
                                d(imageView5, R.drawable.range_rover_hr_auf);
                            } else if (q) {
                                d(imageView5, R.drawable.range_rover_hr_win);
                            } else {
                                d(imageView5, R.drawable.range_rover_hr);
                            }
                            if (f5424g) {
                                imageView6.setVisibility(0);
                                d(imageView6, R.drawable.range_rover_hk);
                            } else {
                                imageView6.setVisibility(8);
                            }
                            if (f5423f) {
                                imageView7.setVisibility(0);
                                d(imageView7, R.drawable.range_rover_sd);
                            } else {
                                imageView7.setVisibility(8);
                            }
                            if (!f5418a) {
                                imageView8.setVisibility(8);
                            } else {
                                imageView8.setVisibility(0);
                                d(imageView8, R.drawable.range_rover_mh);
                            }
                            break;
                        default:
                            d(imageView, R.drawable.bmw_e39_m5_ohne_t);
                            if (f5419b) {
                                d(imageView2, R.drawable.bmw_e39_m5_vl_auf);
                            } else {
                                d(imageView2, R.drawable.bmw_e39_m5_vl);
                            }
                            if (f5420c) {
                                d(imageView3, R.drawable.bmw_e39_m5_vr_auf);
                            } else {
                                d(imageView3, R.drawable.bmw_e39_m5_vr);
                            }
                            if (f5421d) {
                                d(imageView4, R.drawable.bmw_e39_m5_hl_auf);
                            } else {
                                d(imageView4, R.drawable.bmw_e39_m5_hl);
                            }
                            if (f5422e) {
                                d(imageView5, R.drawable.bmw_e39_m5_hr_auf);
                            } else {
                                d(imageView5, R.drawable.bmw_e39_m5_hr);
                            }
                            if (f5424g) {
                                imageView6.setVisibility(0);
                                d(imageView6, R.drawable.bmw_e39_m5_hk);
                            } else {
                                imageView6.setVisibility(8);
                            }
                            if (f5423f) {
                                imageView7.setVisibility(0);
                                d(imageView7, R.drawable.bmw_e39_m5_sd);
                            } else {
                                imageView7.setVisibility(8);
                            }
                            if (!f5418a) {
                                imageView8.setVisibility(8);
                            } else {
                                imageView8.setVisibility(0);
                                d(imageView8, R.drawable.bmw_e39_m5_mh);
                            }
                            break;
                    }
                    if (com.e39.ak.e39ibus.app.j2.a.N0 || f5419b || f5420c || f5422e || f5421d || f5423f || f5418a || f5424g || n || o || q || p) {
                        imageView.setVisibility(0);
                        imageView2.setVisibility(0);
                        imageView3.setVisibility(0);
                        if (!MainActivity.C.equals(d.a.a.a.a(3269098170560479525L)) && !MainActivity.C.equals(d.a.a.a.a(3269098136200741157L)) && !MainActivity.C.equals(d.a.a.a.a(3269098101841002789L)) && !MainActivity.C.equals(d.a.a.a.a(3269098067481264421L)) && !MainActivity.C.equals(d.a.a.a.a(3269098050301395237L))) {
                            imageView4.setVisibility(0);
                            imageView5.setVisibility(0);
                        }
                    } else {
                        imageView.setVisibility(8);
                        imageView2.setVisibility(8);
                        imageView3.setVisibility(8);
                        imageView4.setVisibility(8);
                        imageView5.setVisibility(8);
                    }
                    int i5 = R.color.grey;
                    if (MainActivity.x.equals(d.a.a.a.a(3269098033121526053L))) {
                        i5 = R.color.colorPrimaryDark;
                    }
                    int iB = b();
                    if (f5423f) {
                        imageView7.setColorFilter(androidx.core.content.a.c(view.getContext(), iB), PorterDuff.Mode.SRC_IN);
                    } else {
                        imageView7.setColorFilter(androidx.core.content.a.c(view.getContext(), i5), PorterDuff.Mode.SRC_IN);
                    }
                    if (f5424g) {
                        imageView6.setColorFilter(androidx.core.content.a.c(view.getContext(), iB), PorterDuff.Mode.SRC_IN);
                    } else {
                        imageView6.setColorFilter(androidx.core.content.a.c(view.getContext(), i5), PorterDuff.Mode.SRC_IN);
                    }
                    if (f5418a) {
                        imageView8.setColorFilter(androidx.core.content.a.c(view.getContext(), iB), PorterDuff.Mode.SRC_IN);
                    } else {
                        imageView8.setColorFilter(androidx.core.content.a.c(view.getContext(), i5), PorterDuff.Mode.SRC_IN);
                    }
                    if (f5420c || o) {
                        imageView3.setColorFilter(androidx.core.content.a.c(view.getContext(), iB), PorterDuff.Mode.SRC_IN);
                    } else {
                        imageView3.setColorFilter(androidx.core.content.a.c(view.getContext(), i5), PorterDuff.Mode.SRC_IN);
                    }
                    if (f5419b || n) {
                        imageView2.setColorFilter(androidx.core.content.a.c(view.getContext(), iB), PorterDuff.Mode.SRC_IN);
                    } else {
                        imageView2.setColorFilter(androidx.core.content.a.c(view.getContext(), i5), PorterDuff.Mode.SRC_IN);
                    }
                    if (f5421d || p) {
                        imageView4.setColorFilter(androidx.core.content.a.c(view.getContext(), iB), PorterDuff.Mode.SRC_IN);
                    } else {
                        imageView4.setColorFilter(androidx.core.content.a.c(view.getContext(), i5), PorterDuff.Mode.SRC_IN);
                    }
                    if (f5422e || q) {
                        imageView5.setColorFilter(androidx.core.content.a.c(view.getContext(), iB), PorterDuff.Mode.SRC_IN);
                    } else {
                        imageView5.setColorFilter(androidx.core.content.a.c(view.getContext(), i5), PorterDuff.Mode.SRC_IN);
                    }
                    if (n) {
                        imageView2.setAlpha(0.8f);
                    } else {
                        imageView2.setAlpha(1.0f);
                    }
                    if (o) {
                        imageView3.setAlpha(0.8f);
                    } else {
                        imageView3.setAlpha(1.0f);
                    }
                    if (p) {
                        imageView4.setAlpha(0.8f);
                    } else {
                        imageView4.setAlpha(1.0f);
                    }
                    if (q) {
                        imageView5.setAlpha(0.8f);
                    } else {
                        imageView5.setAlpha(1.0f);
                    }
                    if (!m) {
                        imageView.setColorFilter(androidx.core.content.a.c(view.getContext(), i5), PorterDuff.Mode.SRC_IN);
                    }
                }
            }
            if (o1.S2 || imageView9 == null || !PreferenceManager.getDefaultSharedPreferences(view.getContext()).getBoolean(view.getContext().getString(R.string.Key_CentralLockingStatus), true)) {
                return;
            }
            imageView9.setOnClickListener(new a());
            new Timer();
            new b(imageView9);
            if (!o1.R2) {
                k = false;
                imageView9.setImageResource(R.drawable.lock_closed);
                imageView9.setVisibility(0);
            } else if (!k) {
                imageView9.setImageResource(R.drawable.lock_open);
                imageView9.setVisibility(0);
                new Handler().postDelayed(new c(imageView9), 2000L);
                k = true;
            }
            imageView9.setColorFilter(androidx.core.content.a.c(view.getContext(), b()), PorterDuff.Mode.SRC_IN);
        } catch (Error | Exception e2) {
            e2.printStackTrace();
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:23:0x0075  */
    static int b() {
        byte b2;
        String str = MainActivity.x;
        switch (str.hashCode()) {
            case 82033:
                if (!str.equals(d.a.a.a.a(3269097917157409061L))) {
                    b2 = -1;
                } else {
                    b2 = 3;
                }
                break;
            case 2073722:
                if (!str.equals(d.a.a.a.a(3269097899977539877L))) {
                    b2 = -1;
                } else {
                    b2 = 4;
                }
                break;
            case 2122646:
                if (!str.equals(d.a.a.a.a(3269097990171853093L))) {
                    b2 = -1;
                } else {
                    b2 = 0;
                }
                break;
            case 69066467:
                if (!str.equals(d.a.a.a.a(3269097895682572581L))) {
                    b2 = -1;
                } else {
                    b2 = 5;
                }
                break;
            case 73417974:
                if (!str.equals(d.a.a.a.a(3269097968697016613L))) {
                    b2 = -1;
                } else {
                    b2 = 1;
                }
                break;
            case 83549193:
                if (!str.equals(d.a.a.a.a(3269097960107082021L))) {
                    b2 = -1;
                } else {
                    b2 = 2;
                }
                break;
            default:
                b2 = -1;
                break;
        }
        if (b2 == 0 || b2 == 1) {
            return R.color.color_amber;
        }
        if (b2 == 2) {
            return R.color.white;
        }
        if (b2 == 3) {
            return R.color.red;
        }
        if (b2 != 4) {
            return b2 != 5 ? R.color.color_amber : R.color.green;
        }
        return R.color.blue;
    }

    static boolean c(ImageView imageView, int i2) {
        return imageView.getDrawable().getConstantState() != androidx.core.content.a.e(imageView.getContext(), i2).getConstantState();
    }

    static void d(ImageView imageView, int i2) {
        try {
            if (imageView.getDrawable() == null || c(imageView, i2)) {
                imageView.setImageResource(i2);
            }
        } catch (Exception unused) {
        }
    }
}
