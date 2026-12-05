package com.e39.ak.e39ibus.app.p028;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.graphics.PorterDuff;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.LinearInterpolator;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.appcompat.widget.Toolbar;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.e1;
import com.e39.ak.e39ibus.app.o1;
import com.e39.ak.e39ibus.app.x2;
import java.util.Locale;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public class TestActivity extends Activity {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static boolean f5572b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    Toolbar f5573c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    TextView f5574d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    SharedPreferences f5575e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    e1 f5576f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    com.e39.ak.e39ibus.app.p028.c f5577g;
    ImageView j;
    private Button l;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    String f5578h = "";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    String f5579i = "";
    BroadcastReceiver k = new a();

    class a extends BroadcastReceiver {
        a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (Objects.equals(intent.getAction(), TestActivity.this.getPackageName() + "status_change")) {
                TestActivity.this.j.animate().cancel();
                String strReplace = TestActivity.this.f5577g.f5606g.replace(". ", ".\n");
                TestActivity.this.f5574d.setText(new String(TestActivity.this.f5578h + strReplace));
                TestActivity testActivity = TestActivity.this;
                if (testActivity.f5577g.f5606g.equals(testActivity.getString(R.string.No_answer))) {
                    TestActivity.this.c(true);
                    return;
                }
                TestActivity testActivity2 = TestActivity.this;
                if (testActivity2.f5577g.f5606g.equals(testActivity2.getResources().getString(R.string.Activation_failed)) || (TestActivity.this.f5577g.f5606g.contains("MODUL") && !TestActivity.this.f5577g.f5606g.contains("BC"))) {
                    TestActivity.this.c(false);
                    return;
                }
                TestActivity testActivity3 = TestActivity.this;
                if (testActivity3.f5577g.f5606g.contains(testActivity3.getString(R.string.ConnectionProblem))) {
                    AlertDialog.Builder builder = new AlertDialog.Builder(TestActivity.this);
                    builder.setTitle("Server Error");
                    builder.setMessage(TestActivity.this.f5577g.f5606g);
                    builder.show();
                    return;
                }
                return;
            }
            if (intent.getAction().equals("com.e39.ak.e39ibus.app.V7_INFO")) {
                if (intent.hasExtra("V7_STATUS")) {
                    Bundle bundleExtra = intent.getBundleExtra("V7_STATUS");
                    if (bundleExtra.getString("IBUS Status").equals("OK")) {
                        return;
                    }
                    TestActivity.this.f5578h = "IBUS Status: " + bundleExtra.getString("IBUS Status") + "\n";
                    return;
                }
                if (intent.hasExtra("NO_V7_STATUS")) {
                    if (intent.getStringExtra("NO_V7_STATUS").equals(TestActivity.this.getString(R.string.ModuleError))) {
                        TestActivity.this.f5578h = TestActivity.this.getString(R.string.ModuleError) + "\n";
                        TestActivity.this.f5579i = TestActivity.this.getString(R.string.ModuleError_summary) + "\n";
                        return;
                    }
                    if (intent.getStringExtra("NO_V7_STATUS").equals(TestActivity.this.getString(R.string.FirmwareError))) {
                        TestActivity.this.f5578h = TestActivity.this.getString(R.string.FirmwareError) + "\n";
                        TestActivity.this.f5579i = TestActivity.this.getString(R.string.FirmwareErrorText) + "\n";
                    }
                }
            }
        }
    }

    class b implements View.OnClickListener {
        b() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            TestActivity.this.finish();
        }
    }

    class c implements View.OnClickListener {
        c() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            TestActivity.this.j.setVisibility(0);
            TestActivity.this.j.animate().rotationBy(7200.0f).setDuration(20000L).setInterpolator(new LinearInterpolator()).start();
            TestActivity.this.f5577g.p();
            TestActivity testActivity = TestActivity.this;
            testActivity.d(testActivity.f5574d, TestActivity.this.getResources().getString(R.string.Verification) + "...");
        }
    }

    class d implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ TextView f5583b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ String f5584c;

        d(TextView textView, String str) {
            this.f5583b = textView;
            this.f5584c = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f5583b.setText(this.f5584c);
        }
    }

    class e implements DialogInterface.OnClickListener {
        e() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            if (o1.s0.equals("de")) {
                TestActivity.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://shop.ibus-app.de/shop/")));
            } else {
                TestActivity.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://shop.ibus-app.de/en/shop/")));
            }
        }
    }

    class f implements DialogInterface.OnClickListener {
        f() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            TestActivity.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://wiki.ibus-app.de/index.php?title=Einbauanleitung_Resler-USB-Interface")));
        }
    }

    class g implements DialogInterface.OnClickListener {
        g() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:26:0x0098  */
    void a() {
        byte b2;
        String string = PreferenceManager.getDefaultSharedPreferences(this).getString(getString(R.string.Key_Theme), "Dark");
        switch (string.hashCode()) {
            case -1650372460:
                if (!string.equals("Yellow")) {
                    b2 = -1;
                } else {
                    b2 = 6;
                }
                break;
            case 82033:
                if (!string.equals("Red")) {
                    b2 = -1;
                } else {
                    b2 = 3;
                }
                break;
            case 2073722:
                if (!string.equals("Blue")) {
                    b2 = -1;
                } else {
                    b2 = 4;
                }
                break;
            case 2122646:
                if (!string.equals("Dark")) {
                    b2 = -1;
                } else {
                    b2 = 0;
                }
                break;
            case 69066467:
                if (!string.equals("Green")) {
                    b2 = -1;
                } else {
                    b2 = 5;
                }
                break;
            case 73417974:
                if (!string.equals("Light")) {
                    b2 = -1;
                } else {
                    b2 = 1;
                }
                break;
            case 83549193:
                if (!string.equals("White")) {
                    b2 = -1;
                } else {
                    b2 = 2;
                }
                break;
            default:
                b2 = -1;
                break;
        }
        int i2 = R.drawable.button_border;
        int i3 = R.color.color_amber;
        switch (b2) {
            case 1:
                i2 = R.drawable.button_border_light;
                break;
            case 2:
                i2 = R.drawable.button_border_white;
                i3 = R.color.white;
                break;
            case 3:
                i2 = R.drawable.button_border_red;
                i3 = R.color.red;
                break;
            case 4:
                i2 = R.drawable.button_border_blue;
                i3 = R.color.blue;
                break;
            case 5:
                i2 = R.drawable.button_border_green;
                i3 = R.color.green;
                break;
            case 6:
                i2 = R.drawable.button_border_yellow;
                i3 = R.color.yellow;
                break;
        }
        Toolbar toolbar = this.f5573c;
        if (toolbar != null) {
            Drawable navigationIcon = toolbar.getNavigationIcon();
            Objects.requireNonNull(navigationIcon);
            navigationIcon.setColorFilter(androidx.core.content.a.c(this, i3), PorterDuff.Mode.SRC_IN);
        }
        this.l.setBackground(androidx.core.content.a.e(this, i2));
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

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:26:0x0080  */
    public void b(String str) {
        byte b2;
        switch (str.hashCode()) {
            case -1650372460:
                if (!str.equals("Yellow")) {
                    b2 = -1;
                } else {
                    b2 = 6;
                }
                break;
            case 82033:
                if (!str.equals("Red")) {
                    b2 = -1;
                } else {
                    b2 = 3;
                }
                break;
            case 2073722:
                if (!str.equals("Blue")) {
                    b2 = -1;
                } else {
                    b2 = 4;
                }
                break;
            case 2122646:
                if (!str.equals("Dark")) {
                    b2 = -1;
                } else {
                    b2 = 0;
                }
                break;
            case 69066467:
                if (!str.equals("Green")) {
                    b2 = -1;
                } else {
                    b2 = 5;
                }
                break;
            case 73417974:
                if (!str.equals("Light")) {
                    b2 = -1;
                } else {
                    b2 = 1;
                }
                break;
            case 83549193:
                if (!str.equals("White")) {
                    b2 = -1;
                } else {
                    b2 = 2;
                }
                break;
            default:
                b2 = -1;
                break;
        }
        switch (b2) {
            case 0:
                setTheme(R.style.AppTheme_Dark);
                break;
            case 1:
                setTheme(R.style.AppTheme_Light);
                break;
            case 2:
                setTheme(R.style.AppTheme_White);
                break;
            case 3:
                setTheme(R.style.AppTheme_Red);
                break;
            case 4:
                setTheme(R.style.AppTheme_Blue);
                break;
            case 5:
                setTheme(R.style.AppTheme_Green);
                break;
            case 6:
                setTheme(R.style.AppTheme_Yellow);
                break;
        }
    }

    public void c(boolean z) {
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        LayoutInflater.from(this);
        if (z) {
            builder.setTitle(this.f5578h + getResources().getString(R.string.No_answer));
            builder.setMessage(this.f5579i + getResources().getString(R.string.NoResponseExtraText));
            builder.setIcon(R.mipmap.ibus_icon);
            builder.setPositiveButton(getResources().getString(R.string.updateyes), new f());
        } else {
            builder.setTitle(getResources().getString(R.string.NotUnlocked));
            builder.setMessage(getResources().getString(R.string.UnlockFailed) + " " + getString(R.string.VIN) + " " + o1.A0());
            builder.setIcon(R.mipmap.ibus_icon);
            builder.setPositiveButton(getResources().getString(R.string.updateyes), new e());
        }
        builder.setNegativeButton(getResources().getString(R.string.updateno), new g());
        builder.show();
    }

    public void d(TextView textView, String str) {
        if (textView != null) {
            runOnUiThread(new d(textView, str));
        }
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.layout);
        this.f5575e = getSharedPreferences(com.e39.ak.e39ibus.app.p028.f.f5656h, 0);
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(getApplicationContext());
        b(defaultSharedPreferences.getString(getString(R.string.Key_Theme), "Dark"));
        if (defaultSharedPreferences.getBoolean(getResources().getString(R.string.Key_Fullscreen), false)) {
            getWindow().setFlags(1024, 1024);
        }
        if (defaultSharedPreferences.getString(getString(R.string.Key_Theme), "Dark").equals("Light")) {
            ((ViewGroup) findViewById(android.R.id.content)).getChildAt(0).setBackgroundColor(getResources().getColor(R.color.lightgrey));
        }
        this.l = (Button) findViewById(R.id.button5);
        this.f5576f = new e1(getApplicationContext());
        this.f5577g = new com.e39.ak.e39ibus.app.p028.c(getApplicationContext(), this);
        Toolbar toolbar = (Toolbar) findViewById(R.id.toolbarul);
        this.f5573c = toolbar;
        if (toolbar != null) {
            toolbar.setTitle(getResources().getString(R.string.title_activity_unlock));
            if (defaultSharedPreferences.getString(getString(R.string.Key_Theme), "Dark").equals("Light")) {
                this.f5573c.setTitleTextColor(getResources().getColor(R.color.black));
            } else {
                this.f5573c.setTitleTextColor(getResources().getColor(R.color.white));
            }
            this.f5573c.setNavigationOnClickListener(new b());
            ViewGroup.LayoutParams layoutParams = this.f5573c.getLayoutParams();
            layoutParams.height = x2.f0;
            this.f5573c.setLayoutParams(layoutParams);
            this.f5573c.setMinimumHeight(x2.f0);
        }
        this.f5574d = (TextView) findViewById(R.id.check);
        this.j = (ImageView) findViewById(R.id.appicon);
        String strA = "";
        if (o1.a0()) {
            if (!o1.S0.equals("de")) {
                strA = strA + "O";
            }
            strA = strA + "BC";
        }
        if (o1.q0()) {
            strA = strA + " + DSP";
        }
        if (com.e39.ak.e39ibus.app.t1.c.g(com.e39.ak.e39ibus.app.t1.c.f6085d)) {
            strA = strA + " + MODUL";
            if (!o1.S0.equals("de")) {
                strA = strA + "E";
            }
        }
        if (strA.isEmpty()) {
            this.f5574d.setText(getResources().getString(R.string.NotUnlocked));
        } else {
            this.f5574d.setText(getResources().getString(R.string.Unlocked) + "\n" + (strA + " " + getString(R.string.US_Sidemarker_activ)));
        }
        this.l.setOnClickListener(new c());
        this.f5574d.setTextSize(com.e39.ak.e39ibus.app.j2.c.b.b(getResources()));
        a();
    }

    @Override // android.app.Activity
    protected void onPause() {
        super.onPause();
        Log.i("Unlock", "paused");
        f5572b = false;
        b.o.a.a.b(this).e(this.k);
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        Log.i("Unlock", "resumed");
        f5572b = true;
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction(getPackageName() + "status_change");
        intentFilter.addAction("com.e39.ak.e39ibus.app.V7_INFO");
        b.o.a.a.b(this).c(this.k, intentFilter);
    }
}
