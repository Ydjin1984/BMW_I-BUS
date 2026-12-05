package com.e39.ak.e39ibus.app;

import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.os.Build;
import android.preference.PreferenceManager;
import android.util.Log;
import java.util.Locale;
import org.acra.data.StringFormat;
import org.acra.sender.HttpSender;

/* JADX INFO: loaded from: classes.dex */
public class MyApplication extends b.p.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static String f4455b = "USBServiceChannel";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static Context f4456c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    boolean f4457d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private Locale f4458e = null;

    private void b() {
        if (Build.VERSION.SDK_INT >= 26) {
            ((NotificationManager) getSystemService(NotificationManager.class)).createNotificationChannel(new NotificationChannel(getResources().getString(R.string.app_name), f4455b, 3));
        }
    }

    public static Context getAppContext() {
        return f4456c;
    }

    public void a(String str) {
        Configuration configuration = getBaseContext().getResources().getConfiguration();
        if ("".equals(str) || configuration.locale.getLanguage().equals(str)) {
            return;
        }
        SharedPreferences.Editor editorEdit = PreferenceManager.getDefaultSharedPreferences(this).edit();
        editorEdit.putString(getString(R.string.Key_language), str);
        editorEdit.apply();
        Locale locale = new Locale(str);
        this.f4458e = locale;
        Locale.setDefault(locale);
        Configuration configuration2 = new Configuration(configuration);
        configuration.setLocale(this.f4458e);
        createConfigurationContext(configuration2);
        getBaseContext().getApplicationContext().getResources().updateConfiguration(configuration, getBaseContext().getApplicationContext().getResources().getDisplayMetrics());
    }

    @Override // b.p.b, android.content.ContextWrapper
    protected void attachBaseContext(Context context) {
        super.attachBaseContext(context);
        try {
            org.acra.a.d(this, new org.acra.config.g().I(w0.class).K(StringFormat.JSON).J(new org.acra.config.l().t("https://report.ibus-app.de/acra.php").s(HttpSender.Method.POST).c(), new org.acra.config.j().D(getString(R.string.app_crash)).E(getString(R.string.app_crash_title)).z(getString(R.string.app_crash_button)).y(getString(android.R.string.cancel)).w(getString(R.string.LogDescription)).x(getString(R.string.LogEmail)).B(R.mipmap.ibus_icon).C(Integer.valueOf(R.style.AppTheme_Dark)).A(DialogActivity.class).c()));
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    @Override // android.app.Application, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        Locale locale = this.f4458e;
        if (locale != null) {
            Locale.setDefault(locale);
            Configuration configuration2 = new Configuration(configuration);
            configuration2.setLocale(this.f4458e);
            createConfigurationContext(configuration2);
            getBaseContext().getApplicationContext().getResources().updateConfiguration(configuration2, getBaseContext().getApplicationContext().getResources().getDisplayMetrics());
        }
    }

    @Override // android.app.Application
    public void onCreate() {
        super.onCreate();
        Log.i("Application", "onCreate");
        f4456c = getApplicationContext();
        try {
            this.f4457d = l1.b(a1.a(getApplicationContext()));
            b();
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        try {
            SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(this);
            Thread.sleep(defaultSharedPreferences.getInt(getString(R.string.Key_StartDelay), 0));
            a(defaultSharedPreferences.getString(getString(R.string.Key_language), ""));
        } catch (Exception e3) {
            e3.printStackTrace();
        }
    }

    @Override // android.app.Application
    public void onTerminate() {
        super.onTerminate();
        Log.i("Application", "terminated");
    }
}
