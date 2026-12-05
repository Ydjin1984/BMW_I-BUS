package com.e39.ak.e39ibus.app;

import android.content.SharedPreferences;
import android.graphics.PorterDuff;
import android.preference.PreferenceManager;
import android.view.View;
import android.widget.ImageView;

/* JADX INFO: compiled from: OpenedDoors_PDC.java */
/* JADX INFO: loaded from: classes.dex */
public class l2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static boolean f5431a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    static boolean f5432b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    static boolean f5433c = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    static boolean f5434d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    static boolean f5435e = false;

    /* JADX WARN: Code duplicated, block: B:76:0x01d5  */
    public static void a(View view) {
        try {
            ImageView imageView = (ImageView) view.findViewById(R.id.Open_Doors);
            ImageView imageView2 = (ImageView) view.findViewById(R.id.Door_FL);
            ImageView imageView3 = (ImageView) view.findViewById(R.id.Door_FR);
            ImageView imageView4 = (ImageView) view.findViewById(R.id.Door_RL);
            ImageView imageView5 = (ImageView) view.findViewById(R.id.Door_RR);
            ImageView imageView6 = (ImageView) view.findViewById(R.id.Door_TR);
            ImageView imageView7 = (ImageView) view.findViewById(R.id.Door_SD);
            ImageView imageView8 = (ImageView) view.findViewById(R.id.Door_BO);
            if (f5431a) {
                imageView.setImageResource(R.drawable.sledge);
                imageView2.setVisibility(8);
                imageView3.setVisibility(8);
                imageView4.setVisibility(8);
                imageView5.setVisibility(8);
                imageView6.setVisibility(8);
                imageView8.setVisibility(8);
                imageView7.setVisibility(8);
                return;
            }
            SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(view.getContext());
            byte b2 = 1;
            if (x2.e0.getCurrentItem() != 0 || (defaultSharedPreferences.getBoolean(view.getContext().getString(R.string.Key_ShowLightsOn), true) && (!o1.n.r || o1.k3))) {
                com.e39.ak.e39ibus.app.j2.a.N0 = true;
            }
            if (!k2.j) {
                k2.f5423f = false;
            }
            if (!k2.f5426i) {
                k2.f5418a = false;
            }
            if (o1.L0 > 0) {
                f5432b = o1.L2;
                f5433c = o1.M2;
                f5434d = o1.N2;
                f5435e = o1.O2;
                if (!k2.l) {
                    f5434d = false;
                    f5435e = false;
                }
            } else {
                f5432b = false;
                f5433c = false;
                f5434d = false;
                f5435e = false;
            }
            if (imageView3 == null || imageView2 == null || imageView4 == null || imageView5 == null || imageView6 == null || imageView7 == null || imageView8 == null) {
                return;
            }
            String str = MainActivity.C;
            switch (str.hashCode()) {
                case -1671415197:
                    if (!str.equals(d.a.a.a.a(3269097809783226661L))) {
                        b2 = -1;
                    } else {
                        b2 = 2;
                    }
                    break;
                case -1646063306:
                    if (!str.equals(d.a.a.a.a(3269097775423488293L))) {
                        b2 = -1;
                    } else {
                        b2 = 3;
                    }
                    break;
                case -1646063269:
                    if (!str.equals(d.a.a.a.a(3269097741063749925L))) {
                        b2 = -1;
                    } else {
                        b2 = 4;
                    }
                    break;
                case -1646063058:
                    if (!str.equals(d.a.a.a.a(3269097706704011557L))) {
                        b2 = -1;
                    } else {
                        b2 = 5;
                    }
                    break;
                case -1645556609:
                    if (!str.equals(d.a.a.a.a(3269098724611260709L))) {
                        b2 = -1;
                    } else {
                        b2 = 7;
                    }
                    break;
                case 68098:
                    if (!str.equals(d.a.a.a.a(3269098638711914789L))) {
                        b2 = -1;
                    } else {
                        b2 = 10;
                    }
                    break;
                case 68099:
                    if (!str.equals(d.a.a.a.a(3269098621532045605L))) {
                        b2 = -1;
                    } else {
                        b2 = 11;
                    }
                    break;
                case 65353664:
                    if (!str.equals(d.a.a.a.a(3269098690251522341L))) {
                        b2 = -1;
                    } else {
                        b2 = 8;
                    }
                    break;
                case 65443035:
                    if (!str.equals(d.a.a.a.a(3269098681661587749L))) {
                        b2 = -1;
                    } else {
                        b2 = 9;
                    }
                    break;
                case 166241577:
                    if (!str.equals(d.a.a.a.a(3269098604352176421L))) {
                        b2 = -1;
                    } else {
                        b2 = 12;
                    }
                    break;
                case 2024255686:
                    if (!str.equals(d.a.a.a.a(3269097852732899621L))) {
                        b2 = -1;
                    } else {
                        b2 = 0;
                    }
                    break;
                case 2024285477:
                    if (!str.equals(d.a.a.a.a(3269097839847997733L))) {
                        b2 = -1;
                    }
                    break;
                case 2025119625:
                    if (!str.equals(d.a.a.a.a(3269097672344273189L))) {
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
                    imageView.setImageResource(R.drawable.bmw_e38_ohne_t_pdc);
                    if (k2.f5419b) {
                        imageView2.setImageResource(R.drawable.bmw_e38_vl_auf_pdc);
                    } else if (f5432b) {
                        imageView2.setImageResource(R.drawable.bmw_e38_vl_win_pdc);
                    } else {
                        imageView2.setImageResource(R.drawable.bmw_e38_vl_pdc);
                    }
                    if (k2.f5420c) {
                        imageView3.setImageResource(R.drawable.bmw_e38_vr_auf_pdc);
                    } else if (f5433c) {
                        imageView3.setImageResource(R.drawable.bmw_e38_vr_win_pdc);
                    } else {
                        imageView3.setImageResource(R.drawable.bmw_e38_vr_pdc);
                    }
                    if (k2.f5421d) {
                        imageView4.setImageResource(R.drawable.bmw_e38_hl_auf_pdc);
                    } else if (f5434d) {
                        imageView4.setImageResource(R.drawable.bmw_e38_hl_win_pdc);
                    } else {
                        imageView4.setImageResource(R.drawable.bmw_e38_hl_pdc);
                    }
                    if (k2.f5422e) {
                        imageView5.setImageResource(R.drawable.bmw_e38_hr_auf_pdc);
                    } else if (f5435e) {
                        imageView5.setImageResource(R.drawable.bmw_e38_hr_win_pdc);
                    } else {
                        imageView5.setImageResource(R.drawable.bmw_e38_hr_pdc);
                    }
                    if (k2.f5424g) {
                        imageView6.setVisibility(0);
                        imageView6.setImageResource(R.drawable.bmw_e38_hk_pdc);
                    } else {
                        imageView6.setVisibility(8);
                    }
                    if (k2.f5423f) {
                        imageView7.setVisibility(0);
                        imageView7.setImageResource(R.drawable.bmw_e38_sd_pdc);
                    } else {
                        imageView7.setVisibility(8);
                    }
                    if (!k2.f5418a) {
                        imageView8.setVisibility(8);
                    } else {
                        imageView8.setVisibility(0);
                        imageView8.setImageResource(R.drawable.bmw_e38_mh_pdc);
                    }
                    break;
                case 1:
                    imageView.setImageResource(R.drawable.bmw_e39_m5_ohne_t_pdc);
                    if (k2.f5419b) {
                        imageView2.setImageResource(R.drawable.bmw_e39_m5_vl_auf_pdc);
                    } else if (f5432b) {
                        imageView2.setImageResource(R.drawable.bmw_e39_m5_vl_win_pdc);
                    } else {
                        imageView2.setImageResource(R.drawable.bmw_e39_m5_vl);
                    }
                    if (k2.f5420c) {
                        imageView3.setImageResource(R.drawable.bmw_e39_m5_vr_auf_pdc);
                    } else if (f5433c) {
                        imageView3.setImageResource(R.drawable.bmw_e39_m5_vr_win_pdc);
                    } else {
                        imageView3.setImageResource(R.drawable.bmw_e39_m5_vr_pdc);
                    }
                    if (k2.f5421d) {
                        imageView4.setImageResource(R.drawable.bmw_e39_m5_hl_auf_pdc);
                    } else if (f5434d) {
                        imageView4.setImageResource(R.drawable.bmw_e39_m5_hl_win_pdc);
                    } else {
                        imageView4.setImageResource(R.drawable.bmw_e39_m5_hl_pdc);
                    }
                    if (k2.f5422e) {
                        imageView5.setImageResource(R.drawable.bmw_e39_m5_hr_auf_pdc);
                    } else if (f5435e) {
                        imageView5.setImageResource(R.drawable.bmw_e39_m5_hr_win_pdc);
                    } else {
                        imageView5.setImageResource(R.drawable.bmw_e39_m5_hr_pdc);
                    }
                    if (k2.f5424g) {
                        imageView6.setVisibility(0);
                        imageView6.setImageResource(R.drawable.bmw_e39_m5_hk_pdc);
                    } else {
                        imageView6.setVisibility(8);
                    }
                    if (k2.f5423f) {
                        imageView7.setVisibility(0);
                        imageView7.setImageResource(R.drawable.bmw_e39_m5_sd_pdc);
                    } else {
                        imageView7.setVisibility(8);
                    }
                    if (!k2.f5418a) {
                        imageView8.setVisibility(8);
                    } else {
                        imageView8.setVisibility(0);
                        imageView8.setImageResource(R.drawable.bmw_e39_m5_mh_pdc);
                    }
                    break;
                case 2:
                    imageView.setImageResource(R.drawable.bmw_e39_touring_ohne_t_pdc);
                    if (k2.f5419b) {
                        imageView2.setImageResource(R.drawable.bmw_e39_touring_vl_auf_pdc);
                    } else if (f5432b) {
                        imageView2.setImageResource(R.drawable.bmw_e39_touring_vl_win_pdc);
                    } else {
                        imageView2.setImageResource(R.drawable.bmw_e39_touring_vl_pdc);
                    }
                    if (k2.f5420c) {
                        imageView3.setImageResource(R.drawable.bmw_e39_touring_vr_auf_pdc);
                    } else if (f5433c) {
                        imageView3.setImageResource(R.drawable.bmw_e39_touring_vr_win_pdc);
                    } else {
                        imageView3.setImageResource(R.drawable.bmw_e39_touring_vr_pdc);
                    }
                    if (k2.f5421d) {
                        imageView4.setImageResource(R.drawable.bmw_e39_touring_hl_auf_pdc);
                    } else if (f5434d) {
                        imageView4.setImageResource(R.drawable.bmw_e39_touring_hl_win_pdc);
                    } else {
                        imageView4.setImageResource(R.drawable.bmw_e39_touring_hl_pdc);
                    }
                    if (k2.f5422e) {
                        imageView5.setImageResource(R.drawable.bmw_e39_touring_hr_auf_pdc);
                    } else if (f5435e) {
                        imageView5.setImageResource(R.drawable.bmw_e39_touring_hr_win_pdc);
                    } else {
                        imageView5.setImageResource(R.drawable.bmw_e39_touring_hr_pdc);
                    }
                    if (k2.f5424g) {
                        imageView6.setVisibility(0);
                        imageView6.setImageResource(R.drawable.bmw_e39_touring_hk_pdc);
                    } else {
                        imageView6.setVisibility(8);
                    }
                    if (k2.f5423f) {
                        imageView7.setVisibility(0);
                        imageView7.setImageResource(R.drawable.bmw_e39_touring_sd_pdc);
                    } else {
                        imageView7.setVisibility(8);
                    }
                    if (!k2.f5418a) {
                        imageView8.setVisibility(8);
                    } else {
                        imageView8.setVisibility(0);
                        imageView8.setImageResource(R.drawable.bmw_e39_touring_mh_pdc);
                    }
                    break;
                case 3:
                    imageView.setImageResource(R.drawable.bmw_e46_compact_ohne_t_pdc);
                    if (k2.f5419b) {
                        imageView2.setImageResource(R.drawable.bmw_e46_compact_vl_auf_pdc);
                    } else if (f5432b) {
                        imageView2.setImageResource(R.drawable.bmw_e46_compact_vl_win_pdc);
                    } else {
                        imageView2.setImageResource(R.drawable.bmw_e46_compact_vl_pdc);
                    }
                    if (k2.f5420c) {
                        imageView3.setImageResource(R.drawable.bmw_e46_compact_vr_auf_pdc);
                    } else if (f5433c) {
                        imageView3.setImageResource(R.drawable.bmw_e46_compact_vr_win_pdc);
                    } else {
                        imageView3.setImageResource(R.drawable.bmw_e46_compact_vr_pdc);
                    }
                    if (f5434d) {
                        imageView4.setImageResource(R.drawable.bmw_e46_compact_hl_win_pdc);
                        imageView4.setVisibility(0);
                    } else {
                        imageView4.setVisibility(8);
                    }
                    if (f5435e) {
                        imageView5.setImageResource(R.drawable.bmw_e46_compact_hr_win_pdc);
                        imageView5.setVisibility(0);
                    } else {
                        imageView5.setVisibility(8);
                    }
                    if (k2.f5424g) {
                        imageView6.setVisibility(0);
                        imageView6.setImageResource(R.drawable.bmw_e46_compact_hk_pdc);
                    } else {
                        imageView6.setVisibility(8);
                    }
                    if (k2.f5423f) {
                        imageView7.setVisibility(0);
                        imageView7.setImageResource(R.drawable.bmw_e39_m5_sd_pdc);
                    } else {
                        imageView7.setVisibility(8);
                    }
                    if (!k2.f5418a) {
                        imageView8.setVisibility(8);
                    } else {
                        imageView8.setVisibility(0);
                        imageView8.setImageResource(R.drawable.bmw_e46_compact_mh_pdc);
                    }
                    break;
                case 4:
                    imageView.setImageResource(R.drawable.bmw_e46_convertible_ohne_t_pdc);
                    if (k2.f5419b) {
                        imageView2.setImageResource(R.drawable.bmw_e46_convertible_vl_auf_pdc);
                    } else if (f5432b) {
                        imageView2.setImageResource(R.drawable.bmw_e46_convertible_vl_win_pdc);
                    } else {
                        imageView2.setImageResource(R.drawable.bmw_e46_convertible_vl_pdc);
                    }
                    if (k2.f5420c) {
                        imageView3.setImageResource(R.drawable.bmw_e46_convertible_vr_auf_pdc);
                    } else if (f5433c) {
                        imageView3.setImageResource(R.drawable.bmw_e46_convertible_vr_win_pdc);
                    } else {
                        imageView3.setImageResource(R.drawable.bmw_e46_convertible_vr_pdc);
                    }
                    if (f5434d) {
                        imageView4.setImageResource(R.drawable.bmw_e46_coupe_hl_win_pdc);
                        imageView4.setVisibility(0);
                    } else {
                        imageView4.setVisibility(8);
                    }
                    if (f5435e) {
                        imageView5.setImageResource(R.drawable.bmw_e46_coupe_hr_win_pdc);
                        imageView5.setVisibility(0);
                    } else {
                        imageView5.setVisibility(8);
                    }
                    if (k2.f5424g) {
                        imageView6.setVisibility(0);
                        imageView6.setImageResource(R.drawable.bmw_e46_convertible_hk_pdc);
                    } else {
                        imageView6.setVisibility(8);
                    }
                    if (k2.f5418a) {
                        imageView8.setVisibility(0);
                        imageView8.setImageResource(R.drawable.bmw_e46_convertible_mh_pdc);
                    } else {
                        imageView8.setVisibility(8);
                    }
                    imageView7.setVisibility(8);
                    break;
                case 5:
                    imageView.setImageResource(R.drawable.bmw_e46_coupe_ohne_t_pdc);
                    if (k2.f5419b) {
                        imageView2.setImageResource(R.drawable.bmw_e46_coupe_vl_auf_pdc);
                    } else if (f5432b) {
                        imageView2.setImageResource(R.drawable.bmw_e46_coupe_vl_win_pdc);
                    } else {
                        imageView2.setImageResource(R.drawable.bmw_e46_coupe_vl_pdc);
                    }
                    if (k2.f5420c) {
                        imageView3.setImageResource(R.drawable.bmw_e46_coupe_vr_auf_pdc);
                    } else if (f5433c) {
                        imageView3.setImageResource(R.drawable.bmw_e46_coupe_vr_win_pdc);
                    } else {
                        imageView3.setImageResource(R.drawable.bmw_e46_coupe_vr_pdc);
                    }
                    if (f5434d) {
                        imageView4.setImageResource(R.drawable.bmw_e46_coupe_hl_win_pdc);
                        imageView4.setVisibility(0);
                    } else {
                        imageView4.setVisibility(8);
                    }
                    if (f5435e) {
                        imageView5.setImageResource(R.drawable.bmw_e46_coupe_hr_win_pdc);
                        imageView5.setVisibility(0);
                    } else {
                        imageView5.setVisibility(8);
                    }
                    if (k2.f5424g) {
                        imageView6.setVisibility(0);
                        imageView6.setImageResource(R.drawable.bmw_e46_coupe_hk_pdc);
                    } else {
                        imageView6.setVisibility(8);
                    }
                    if (k2.f5423f) {
                        imageView7.setVisibility(0);
                        imageView7.setImageResource(R.drawable.bmw_e46_touring_sd_pdc);
                    } else {
                        imageView7.setVisibility(8);
                    }
                    if (!k2.f5418a) {
                        imageView8.setVisibility(8);
                    } else {
                        imageView8.setVisibility(0);
                        imageView8.setImageResource(R.drawable.bmw_e46_coupe_mh_pdc);
                    }
                    break;
                case 6:
                    imageView.setImageResource(R.drawable.bmw_e46_limo_ohne_t_pdc);
                    if (k2.f5419b) {
                        imageView2.setImageResource(R.drawable.bmw_e46_limo_vl_pdc);
                    } else if (f5432b) {
                        imageView2.setImageResource(R.drawable.bmw_e46_limo_vl_zu_win_pdc);
                    } else {
                        imageView2.setImageResource(R.drawable.bmw_e46_limo_vl_zu_pdc);
                    }
                    if (k2.f5420c) {
                        imageView3.setImageResource(R.drawable.bmw_e46_limo_vr_pdc);
                    } else if (f5433c) {
                        imageView3.setImageResource(R.drawable.bmw_e46_limo_vr_zu_win_pdc);
                    } else {
                        imageView3.setImageResource(R.drawable.bmw_e46_limo_vr_zu_pdc);
                    }
                    if (k2.f5421d) {
                        imageView4.setImageResource(R.drawable.bmw_e46_limo_hl_pdc);
                    } else if (f5434d) {
                        imageView4.setImageResource(R.drawable.bmw_e46_limo_hl_zu_win_pdc);
                    } else {
                        imageView4.setImageResource(R.drawable.bmw_e46_limo_hl_zu_pdc);
                    }
                    if (k2.f5422e) {
                        imageView5.setImageResource(R.drawable.bmw_e46_limo_hr_pdc);
                    } else if (f5435e) {
                        imageView5.setImageResource(R.drawable.bmw_e46_limo_hr_zu_win_pdc);
                    } else {
                        imageView5.setImageResource(R.drawable.bmw_e46_limo_hr_zu_pdc);
                    }
                    if (k2.f5424g) {
                        imageView6.setVisibility(0);
                        imageView6.setImageResource(R.drawable.bmw_e46_limo_hk_pdc);
                    } else {
                        imageView6.setVisibility(8);
                    }
                    if (k2.f5423f) {
                        imageView7.setVisibility(0);
                        imageView7.setImageResource(R.drawable.bmw_e46_limo_sd_pdc);
                    } else {
                        imageView7.setVisibility(8);
                    }
                    if (!k2.f5418a) {
                        imageView8.setVisibility(8);
                    } else {
                        imageView8.setVisibility(0);
                        imageView8.setImageResource(R.drawable.bmw_e46_limo_mh_pdc);
                    }
                    break;
                case 7:
                    imageView.setImageResource(R.drawable.bmw_e46_touring_ohne_t_pdc);
                    if (k2.f5419b) {
                        imageView2.setImageResource(R.drawable.bmw_e46_touring_vl_auf_pdc);
                    } else if (f5432b) {
                        imageView2.setImageResource(R.drawable.bmw_e46_touring_vl_win_pdc);
                    } else {
                        imageView2.setImageResource(R.drawable.bmw_e46_touring_vl_pdc);
                    }
                    if (k2.f5420c) {
                        imageView3.setImageResource(R.drawable.bmw_e46_touring_vr_auf_pdc);
                    } else if (f5433c) {
                        imageView3.setImageResource(R.drawable.bmw_e46_touring_vr_win_pdc);
                    } else {
                        imageView3.setImageResource(R.drawable.bmw_e46_touring_vr_pdc);
                    }
                    if (k2.f5421d) {
                        imageView4.setImageResource(R.drawable.bmw_e46_touring_hl_auf_pdc);
                    } else if (f5434d) {
                        imageView4.setImageResource(R.drawable.bmw_e46_touring_hl_win_pdc);
                    } else {
                        imageView4.setImageResource(R.drawable.bmw_e46_touring_hl_pdc);
                    }
                    if (k2.f5422e) {
                        imageView5.setImageResource(R.drawable.bmw_e46_touring_hr_auf_pdc);
                    } else if (f5435e) {
                        imageView5.setImageResource(R.drawable.bmw_e46_touring_hr_win_pdc);
                    } else {
                        imageView5.setImageResource(R.drawable.bmw_e46_touring_hr_pdc);
                    }
                    if (k2.f5424g) {
                        imageView6.setVisibility(0);
                        imageView6.setImageResource(R.drawable.bmw_e46_touring_hk_pdc);
                    } else {
                        imageView6.setVisibility(8);
                    }
                    if (k2.f5423f) {
                        imageView7.setVisibility(0);
                        imageView7.setImageResource(R.drawable.bmw_e46_touring_sd_pdc);
                    } else {
                        imageView7.setVisibility(8);
                    }
                    if (!k2.f5418a) {
                        imageView8.setVisibility(8);
                    } else {
                        imageView8.setVisibility(0);
                        imageView8.setImageResource(R.drawable.bmw_e46_touring_mh_pdc);
                    }
                    break;
                case 8:
                    imageView.setImageResource(R.drawable.bmw_x5_e53_ohne_t_pdc);
                    if (k2.f5419b) {
                        imageView2.setImageResource(R.drawable.bmw_x5_e53_vl_auf_pdc);
                    } else if (f5432b) {
                        imageView2.setImageResource(R.drawable.bmw_x5_e53_vl_win_pdc);
                    } else {
                        imageView2.setImageResource(R.drawable.bmw_x5_e53_vl_pdc);
                    }
                    if (k2.f5420c) {
                        imageView3.setImageResource(R.drawable.bmw_x5_e53_vr_auf_pdc);
                    } else if (f5433c) {
                        imageView3.setImageResource(R.drawable.bmw_x5_e53_vr_win_pdc);
                    } else {
                        imageView3.setImageResource(R.drawable.bmw_x5_e53_vr_pdc);
                    }
                    if (k2.f5421d) {
                        imageView4.setImageResource(R.drawable.bmw_x5_e53_hl_auf_pdc);
                    } else if (f5434d) {
                        imageView4.setImageResource(R.drawable.bmw_x5_e53_hl_win_pdc);
                    } else {
                        imageView4.setImageResource(R.drawable.bmw_x5_e53_hl_pdc);
                    }
                    if (k2.f5422e) {
                        imageView5.setImageResource(R.drawable.bmw_x5_e53_hr_auf_pdc);
                    } else if (f5435e) {
                        imageView5.setImageResource(R.drawable.bmw_x5_e53_hr_win_pdc);
                    } else {
                        imageView5.setImageResource(R.drawable.bmw_x5_e53_hr_pdc);
                    }
                    if (k2.f5424g) {
                        imageView6.setVisibility(0);
                        imageView6.setImageResource(R.drawable.bmw_x5_e53_hk_pdc);
                    } else {
                        imageView6.setVisibility(8);
                    }
                    if (k2.f5423f) {
                        imageView7.setVisibility(0);
                        imageView7.setImageResource(R.drawable.bmw_x5_e53_sd_pdc);
                    } else {
                        imageView7.setVisibility(8);
                    }
                    if (!k2.f5418a) {
                        imageView8.setVisibility(8);
                    } else {
                        imageView8.setVisibility(0);
                        imageView8.setImageResource(R.drawable.bmw_x5_e53_mh_pdc);
                    }
                    break;
                case 9:
                    imageView.setImageResource(R.drawable.bmw_e83_x3_ohne_t_pdc);
                    if (k2.f5419b) {
                        imageView2.setImageResource(R.drawable.bmw_e83_x3_vl_auf_pdc);
                    } else if (f5432b) {
                        imageView2.setImageResource(R.drawable.bmw_e83_x3_vl_win_pdc);
                    } else {
                        imageView2.setImageResource(R.drawable.bmw_e83_x3_vl_pdc);
                    }
                    if (k2.f5420c) {
                        imageView3.setImageResource(R.drawable.bmw_e83_x3_vr_auf_pdc);
                    } else if (f5433c) {
                        imageView3.setImageResource(R.drawable.bmw_e83_x3_vr_win_pdc);
                    } else {
                        imageView3.setImageResource(R.drawable.bmw_e83_x3_vr_pdc);
                    }
                    if (k2.f5421d) {
                        imageView4.setImageResource(R.drawable.bmw_e83_x3_hl_auf_pdc);
                    } else if (f5434d) {
                        imageView4.setImageResource(R.drawable.bmw_e83_x3_hl_win_pdc);
                    } else {
                        imageView4.setImageResource(R.drawable.bmw_e83_x3_hl_pdc);
                    }
                    if (k2.f5422e) {
                        imageView5.setImageResource(R.drawable.bmw_e83_x3_hr_auf_pdc);
                    } else if (f5435e) {
                        imageView5.setImageResource(R.drawable.bmw_e83_x3_hr_win_pdc);
                    } else {
                        imageView5.setImageResource(R.drawable.bmw_e83_x3_hr_pdc);
                    }
                    if (k2.f5424g) {
                        imageView6.setVisibility(0);
                        imageView6.setImageResource(R.drawable.bmw_e83_x3_hk_pdc);
                    } else {
                        imageView6.setVisibility(8);
                    }
                    if (k2.f5423f) {
                        imageView7.setVisibility(0);
                        imageView7.setImageResource(R.drawable.bmw_x5_e53_sd_pdc);
                    } else {
                        imageView7.setVisibility(8);
                    }
                    if (!k2.f5418a) {
                        imageView8.setVisibility(8);
                    } else {
                        imageView8.setVisibility(0);
                        imageView8.setImageResource(R.drawable.bmw_e83_x3_mh_pdc);
                    }
                    break;
                case 10:
                    imageView.setImageResource(R.drawable.bmw_e85_ohne_t_pdc);
                    if (k2.f5419b) {
                        imageView2.setImageResource(R.drawable.bmw_e85_vl_auf_pdc);
                    } else if (f5432b) {
                        imageView2.setImageResource(R.drawable.bmw_e85_vl_win_pdc);
                    } else {
                        imageView2.setImageResource(R.drawable.bmw_e85_vl_pdc);
                    }
                    if (k2.f5420c) {
                        imageView3.setImageResource(R.drawable.bmw_e85_vr_auf_pdc);
                    } else if (f5433c) {
                        imageView3.setImageResource(R.drawable.bmw_e85_vr_win_pdc);
                    } else {
                        imageView3.setImageResource(R.drawable.bmw_e85_vr_pdc);
                    }
                    if (f5434d) {
                        imageView4.setImageResource(R.drawable.bmw_e86_hl_win_pdc);
                        imageView4.setVisibility(0);
                    } else {
                        imageView4.setVisibility(8);
                    }
                    if (f5435e) {
                        imageView5.setImageResource(R.drawable.bmw_e86_hr_win_pdc);
                        imageView5.setVisibility(0);
                    } else {
                        imageView5.setVisibility(8);
                    }
                    if (k2.f5424g) {
                        imageView6.setVisibility(0);
                        imageView6.setImageResource(R.drawable.bmw_e85_hk_pdc);
                    } else {
                        imageView6.setVisibility(8);
                    }
                    if (k2.f5418a) {
                        imageView8.setVisibility(0);
                        imageView8.setImageResource(R.drawable.bmw_e85_mh_pdc);
                    } else {
                        imageView8.setVisibility(8);
                    }
                    imageView7.setVisibility(8);
                    break;
                case 11:
                    imageView.setImageResource(R.drawable.bmw_e86_ohne_t_pdc);
                    if (k2.f5419b) {
                        imageView2.setImageResource(R.drawable.bmw_e86_vl_auf_pdc);
                    } else if (f5432b) {
                        imageView2.setImageResource(R.drawable.bmw_e86_vl_win_pdc);
                    } else {
                        imageView2.setImageResource(R.drawable.bmw_e86_vl_pdc);
                    }
                    if (k2.f5420c) {
                        imageView3.setImageResource(R.drawable.bmw_e86_vr_auf_pdc);
                    } else if (f5433c) {
                        imageView3.setImageResource(R.drawable.bmw_e86_vr_win_pdc);
                    } else {
                        imageView3.setImageResource(R.drawable.bmw_e86_vr_pdc);
                    }
                    if (f5434d) {
                        imageView4.setImageResource(R.drawable.bmw_e86_hl_win_pdc);
                        imageView4.setVisibility(0);
                    } else {
                        imageView4.setVisibility(8);
                    }
                    if (f5435e) {
                        imageView5.setImageResource(R.drawable.bmw_e86_hr_win_pdc);
                        imageView5.setVisibility(0);
                    } else {
                        imageView5.setVisibility(8);
                    }
                    if (k2.f5424g) {
                        imageView6.setVisibility(0);
                        imageView6.setImageResource(R.drawable.bmw_e86_hk_pdc);
                    } else {
                        imageView6.setVisibility(8);
                    }
                    if (k2.f5418a) {
                        imageView8.setVisibility(0);
                        imageView8.setImageResource(R.drawable.bmw_e86_mh_pdc);
                    } else {
                        imageView8.setVisibility(8);
                    }
                    imageView7.setVisibility(8);
                    break;
                case 12:
                    imageView.setImageResource(R.drawable.range_rover_ohne_t_pdc);
                    if (k2.f5419b) {
                        imageView2.setImageResource(R.drawable.range_rover_vl_auf_pdc);
                    } else if (f5432b) {
                        imageView2.setImageResource(R.drawable.range_rover_vl_win_pdc);
                    } else {
                        imageView2.setImageResource(R.drawable.range_rover_vl_pdc);
                    }
                    if (k2.f5420c) {
                        imageView3.setImageResource(R.drawable.range_rover_vr_auf_pdc);
                    } else if (f5433c) {
                        imageView3.setImageResource(R.drawable.range_rover_vr_pdc);
                    } else {
                        imageView3.setImageResource(R.drawable.range_rover_vr_pdc);
                    }
                    if (k2.f5421d) {
                        imageView4.setImageResource(R.drawable.range_rover_hl_auf_pdc);
                    } else if (f5434d) {
                        imageView4.setImageResource(R.drawable.range_rover_hl_win_pdc);
                    } else {
                        imageView4.setImageResource(R.drawable.range_rover_hl_pdc);
                    }
                    if (k2.f5422e) {
                        imageView5.setImageResource(R.drawable.range_rover_hr_auf_pdc);
                    } else if (f5435e) {
                        imageView5.setImageResource(R.drawable.range_rover_hr_win_pdc);
                    } else {
                        imageView5.setImageResource(R.drawable.range_rover_hr_pdc);
                    }
                    if (k2.f5424g) {
                        imageView6.setVisibility(0);
                        imageView6.setImageResource(R.drawable.range_rover_hk_pdc);
                    } else {
                        imageView6.setVisibility(8);
                    }
                    if (k2.f5423f) {
                        imageView7.setVisibility(0);
                        imageView7.setImageResource(R.drawable.range_rover_sd_pdc);
                    } else {
                        imageView7.setVisibility(8);
                    }
                    if (!k2.f5418a) {
                        imageView8.setVisibility(8);
                    } else {
                        imageView8.setVisibility(0);
                        imageView8.setImageResource(R.drawable.range_rover_mh_pdc);
                    }
                    break;
                default:
                    imageView.setImageResource(R.drawable.bmw_e39_m5_ohne_t_pdc);
                    if (k2.f5419b) {
                        imageView2.setImageResource(R.drawable.bmw_e39_m5_vl_auf_pdc);
                    } else {
                        imageView2.setImageResource(R.drawable.bmw_e39_m5_vl_pdc);
                    }
                    if (k2.f5420c) {
                        imageView3.setImageResource(R.drawable.bmw_e39_m5_vr_auf_pdc);
                    } else {
                        imageView3.setImageResource(R.drawable.bmw_e39_m5_vr_pdc);
                    }
                    if (k2.f5421d) {
                        imageView4.setImageResource(R.drawable.bmw_e39_m5_hl_auf_pdc);
                    } else {
                        imageView4.setImageResource(R.drawable.bmw_e39_m5_hl_pdc);
                    }
                    if (k2.f5422e) {
                        imageView5.setImageResource(R.drawable.bmw_e39_m5_hr_auf_pdc);
                    } else {
                        imageView5.setImageResource(R.drawable.bmw_e39_m5_hr_pdc);
                    }
                    if (k2.f5424g) {
                        imageView6.setVisibility(0);
                        imageView6.setImageResource(R.drawable.bmw_e39_m5_hk_pdc);
                    } else {
                        imageView6.setVisibility(8);
                    }
                    if (k2.f5423f) {
                        imageView7.setVisibility(0);
                        imageView7.setImageResource(R.drawable.bmw_e39_m5_sd_pdc);
                    } else {
                        imageView7.setVisibility(8);
                    }
                    if (!k2.f5418a) {
                        imageView8.setVisibility(8);
                    } else {
                        imageView8.setVisibility(0);
                        imageView8.setImageResource(R.drawable.bmw_e39_m5_mh_pdc);
                    }
                    break;
            }
            if (com.e39.ak.e39ibus.app.j2.a.N0 || k2.f5419b || k2.f5420c || k2.f5422e || k2.f5421d || k2.f5423f || k2.f5418a || k2.f5424g || f5432b || f5433c || f5435e || f5434d) {
                imageView.setVisibility(0);
                imageView2.setVisibility(0);
                imageView3.setVisibility(0);
                if (!MainActivity.C.equals(d.a.a.a.a(3269098557107536165L)) && !MainActivity.C.equals(d.a.a.a.a(3269098522747797797L)) && !MainActivity.C.equals(d.a.a.a.a(3269098488388059429L)) && !MainActivity.C.equals(d.a.a.a.a(3269098454028321061L)) && !MainActivity.C.equals(d.a.a.a.a(3269098436848451877L))) {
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
            int i2 = R.color.grey;
            if (MainActivity.x.equals(d.a.a.a.a(3269098419668582693L))) {
                i2 = R.color.colorPrimaryDark;
            }
            int iB = k2.b();
            if (k2.f5423f) {
                imageView7.setColorFilter(androidx.core.content.a.c(view.getContext(), iB), PorterDuff.Mode.SRC_IN);
            } else {
                imageView7.setColorFilter(androidx.core.content.a.c(view.getContext(), i2), PorterDuff.Mode.SRC_IN);
            }
            if (k2.f5424g) {
                imageView6.setColorFilter(androidx.core.content.a.c(view.getContext(), iB), PorterDuff.Mode.SRC_IN);
            } else {
                imageView6.setColorFilter(androidx.core.content.a.c(view.getContext(), i2), PorterDuff.Mode.SRC_IN);
            }
            if (k2.f5418a) {
                imageView8.setColorFilter(androidx.core.content.a.c(view.getContext(), iB), PorterDuff.Mode.SRC_IN);
            } else {
                imageView8.setColorFilter(androidx.core.content.a.c(view.getContext(), i2), PorterDuff.Mode.SRC_IN);
            }
            if (k2.f5420c || f5433c) {
                imageView3.setColorFilter(androidx.core.content.a.c(view.getContext(), iB), PorterDuff.Mode.SRC_IN);
            } else {
                imageView3.setColorFilter(androidx.core.content.a.c(view.getContext(), i2), PorterDuff.Mode.SRC_IN);
            }
            if (k2.f5419b || f5432b) {
                imageView2.setColorFilter(androidx.core.content.a.c(view.getContext(), iB), PorterDuff.Mode.SRC_IN);
            } else {
                imageView2.setColorFilter(androidx.core.content.a.c(view.getContext(), i2), PorterDuff.Mode.SRC_IN);
            }
            if (k2.f5421d || f5434d) {
                imageView4.setColorFilter(androidx.core.content.a.c(view.getContext(), iB), PorterDuff.Mode.SRC_IN);
            } else {
                imageView4.setColorFilter(androidx.core.content.a.c(view.getContext(), i2), PorterDuff.Mode.SRC_IN);
            }
            if (k2.f5422e || f5435e) {
                imageView5.setColorFilter(androidx.core.content.a.c(view.getContext(), iB), PorterDuff.Mode.SRC_IN);
            } else {
                imageView5.setColorFilter(androidx.core.content.a.c(view.getContext(), i2), PorterDuff.Mode.SRC_IN);
            }
            imageView.setColorFilter(androidx.core.content.a.c(view.getContext(), i2), PorterDuff.Mode.SRC_IN);
        } catch (Error | Exception e2) {
            e2.printStackTrace();
        }
    }
}
