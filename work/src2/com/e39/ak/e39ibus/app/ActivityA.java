package com.e39.ak.e39ibus.app;

import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.os.Build;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.util.Log;
import android.view.KeyEvent;
import androidx.preference.Preference;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class ActivityA extends androidx.appcompat.app.e implements com.bytehamster.lib.preferencesearch.x {
    public static boolean s = false;
    private androidx.preference.g t;
    private androidx.preference.g u;
    private androidx.preference.g v;

    public void U() {
        String str = MainActivity.x;
        str.hashCode();
        switch (str) {
            case "Yellow":
                setTheme(R.style.AppTheme_Yellow);
                break;
            case "Red":
                setTheme(R.style.AppTheme_Red);
                break;
            case "Blue":
                setTheme(R.style.AppTheme_Blue);
                break;
            case "Green":
                setTheme(R.style.AppTheme_Green);
                break;
            case "Light":
                setTheme(R.style.AppTheme_Light);
                break;
            case "White":
                setTheme(R.style.AppTheme_White);
                break;
            default:
                setTheme(R.style.AppTheme_Dark);
                break;
        }
    }

    @Override // androidx.appcompat.app.e, android.app.Activity, android.view.ContextThemeWrapper, android.content.ContextWrapper
    protected void attachBaseContext(Context context) {
        if (Build.VERSION.SDK_INT >= 25) {
            Configuration configuration = context.getResources().getConfiguration();
            String string = PreferenceManager.getDefaultSharedPreferences(context).getString(context.getString(R.string.Key_language), Locale.getDefault().getLanguage());
            Locale.setDefault(new Locale(string));
            configuration.setLocale(new Locale(string));
            context = context.createConfigurationContext(configuration);
        }
        super.attachBaseContext(context);
    }

    @Override // com.bytehamster.lib.preferencesearch.x
    public void n(com.bytehamster.lib.preferencesearch.w wVar) {
        androidx.preference.g z1Var;
        wVar.a(this);
        Log.i("SearchResult", "resource file: " + getResources().getResourceEntryName(wVar.e()) + " screen " + wVar.f());
        String resourceEntryName = getResources().getResourceEntryName(wVar.e());
        androidx.preference.g z1Var2 = this.t;
        Preference preferenceH = z1Var2.h(wVar.d());
        if (wVar.f() != null) {
            String string = "";
            if (resourceEntryName.equals(getResources().getResourceEntryName(R.xml.preferences))) {
                if (!wVar.f().equals("main screen")) {
                    Preference preferenceH2 = this.t.h(wVar.f());
                    if (preferenceH2 == null) {
                        try {
                            string = getResources().getString(Integer.parseInt(wVar.f().replace("@", "")));
                            preferenceH2 = this.t.h(string);
                        } catch (NumberFormatException e2) {
                            e2.printStackTrace();
                        }
                    }
                    preferenceH = this.t.h(wVar.d());
                    preferenceH.u0(true);
                    z1Var = new PrefsFragment();
                    Log.i("PrefScreen", wVar.f() + " " + preferenceH2 + ", " + string + " from pref " + wVar.d());
                    Bundle bundle = new Bundle();
                    if (preferenceH2 != null) {
                        bundle.putString("rootKey", preferenceH2.r());
                    } else {
                        bundle.putString("rootKey", string);
                    }
                    z1Var.D1(bundle);
                    z().l().q(android.R.id.content, z1Var).g(null).i();
                    z1Var2 = z1Var;
                }
            } else if (resourceEntryName.equals(getResources().getResourceEntryName(R.xml.preferences_interface))) {
                z1Var2 = new com.e39.ak.e39ibus.app.t1.a.a();
                this.u = z1Var2;
                z().l().q(android.R.id.content, this.u).i();
                if (!wVar.f().equals("main screen")) {
                    Preference preferenceH3 = this.u.h(wVar.f());
                    if (preferenceH3 == null) {
                        try {
                            string = getResources().getString(Integer.parseInt(wVar.f().replace("@", "")));
                            preferenceH3 = this.u.h(string);
                        } catch (NumberFormatException e3) {
                            e3.printStackTrace();
                        }
                    }
                    preferenceH = this.u.h(wVar.d());
                    Log.i("PrefScreenV7", wVar.f() + " " + preferenceH3 + ", " + string + " from pref " + wVar.d());
                    z1Var = new com.e39.ak.e39ibus.app.t1.a.a();
                    Bundle bundle2 = new Bundle();
                    if (preferenceH3 != null) {
                        bundle2.putString("rootKey", preferenceH3.r());
                    } else {
                        bundle2.putString("rootKey", string);
                    }
                    z1Var.D1(bundle2);
                    z().l().q(android.R.id.content, z1Var).g(null).i();
                    z1Var2 = z1Var;
                }
            } else if (resourceEntryName.equals(getResources().getResourceEntryName(R.xml.preferences_mfl))) {
                z1Var2 = new z1();
                this.v = z1Var2;
                z().l().q(android.R.id.content, this.v).i();
                if (!wVar.f().equals("main screen")) {
                    Preference preferenceH4 = this.v.h(wVar.f());
                    if (preferenceH4 == null) {
                        try {
                            string = getResources().getString(Integer.parseInt(wVar.f().replace("@", "")));
                            preferenceH4 = this.v.h(string);
                        } catch (NumberFormatException e4) {
                            e4.printStackTrace();
                        }
                    }
                    preferenceH = this.v.h(wVar.d());
                    Log.i("PrefScreenV7", wVar.f() + " " + preferenceH4 + ", " + string + " from pref " + wVar.d());
                    z1Var = new z1();
                    Bundle bundle3 = new Bundle();
                    if (preferenceH4 != null) {
                        bundle3.putString("rootKey", preferenceH4.r());
                    } else {
                        bundle3.putString("rootKey", string);
                    }
                    z1Var.D1(bundle3);
                    z().l().q(android.R.id.content, z1Var).g(null).i();
                    z1Var2 = z1Var;
                }
            }
        }
        wVar.g(z1Var2);
        if (preferenceH != null) {
            try {
                preferenceH.A().u(preferenceH);
            } catch (Exception e5) {
                Log.e("SearchPref", e5.getMessage());
            }
        }
    }

    @Override // androidx.fragment.app.e, androidx.activity.ComponentActivity, androidx.core.app.g, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        try {
            if (MainActivity.y == null) {
                MainActivity.y = PreferenceManager.getDefaultSharedPreferences(getApplicationContext());
            }
            U();
            if (bundle == null) {
                if (getIntent().hasExtra("SPORT_MODE")) {
                    z().l().q(android.R.id.content, new r2()).i();
                } else if (getIntent().hasExtra("V7_SETTINGS")) {
                    this.u = new com.e39.ak.e39ibus.app.t1.a.a();
                    if (getIntent().hasExtra("CHLH")) {
                        Bundle bundle2 = new Bundle();
                        bundle2.putString("rootKey", getString(R.string.Key_ComingLeavingHome_category));
                        this.u.D1(bundle2);
                    }
                    z().l().q(android.R.id.content, this.u).i();
                } else if (getIntent().hasExtra("MFL_SETTINGS")) {
                    this.v = new z1();
                    z().l().q(android.R.id.content, this.v).i();
                } else {
                    this.t = new PrefsFragment();
                    if (getIntent().hasExtra("USB")) {
                        Bundle bundle3 = new Bundle();
                        bundle3.putString("rootKey", getString(R.string.title_app_settings));
                        this.t.D1(bundle3);
                    }
                    z().l().q(android.R.id.content, this.t).i();
                }
            }
            if (l1.c(a1.c(this))) {
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    @Override // androidx.appcompat.app.e, android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i2, KeyEvent keyEvent) {
        if (i2 == 4 && getIntent() != null && getIntent().hasExtra("STATUS_WAS_ACTIVE")) {
            setResult(-1, new Intent("STATUS_WAS_ACTIVE"));
        }
        return super.onKeyDown(i2, keyEvent);
    }

    @Override // androidx.fragment.app.e, android.app.Activity
    protected void onPause() {
        super.onPause();
        s = false;
    }

    @Override // androidx.fragment.app.e, android.app.Activity
    protected void onResume() {
        super.onResume();
        s = true;
    }
}
