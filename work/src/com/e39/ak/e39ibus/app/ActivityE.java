package com.e39.ak.e39ibus.app;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.LinearInterpolator;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.Toolbar;
import com.google.android.gms.oss.licenses.OssLicensesMenuActivity;
import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.Locale;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public class ActivityE extends Activity {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static boolean f4334b = false;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    Toolbar f4335c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    int f4336d = 0;

    class a implements View.OnClickListener {
        a() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            File file = new File(ActivityE.this.getExternalFilesDir(null) + "/logs");
            if (!file.exists()) {
                new e1(ActivityE.this).c("Das Logverzeichnis existiert nicht!");
                return;
            }
            if (UsbService.w) {
                com.e39.ak.e39ibus.app.t1.c.o();
            }
            Intent intent = new Intent(ActivityE.this, (Class<?>) ListFileActivity.class);
            intent.putExtra("path", file.getPath());
            intent.putExtra("App-Log", true);
            ActivityE.this.startActivityForResult(intent, 2);
        }
    }

    class b implements View.OnClickListener {
        b() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            ActivityE.this.a();
        }
    }

    class c implements DialogInterface.OnClickListener {
        c() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    class d implements View.OnClickListener {
        d() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            String strA = "datenschutz_ibusapp";
            if (!o1.S0.equals("de")) {
                strA = "privacypolicy_ibusapp";
            }
            ActivityE.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://ibus-app.de/" + strA)));
        }
    }

    class e implements View.OnClickListener {
        e() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            ActivityE activityE = ActivityE.this;
            int i2 = activityE.f4336d + 1;
            activityE.f4336d = i2;
            if (i2 == 2) {
                ImageView imageView = (ImageView) activityE.findViewById(R.id.appicon);
                ImageView imageView2 = (ImageView) ActivityE.this.findViewById(R.id.appicon1);
                ImageView imageView3 = (ImageView) ActivityE.this.findViewById(R.id.appicon2);
                ImageView imageView4 = (ImageView) ActivityE.this.findViewById(R.id.appicon3);
                imageView.setVisibility(0);
                imageView2.setVisibility(0);
                imageView3.setVisibility(0);
                imageView4.setVisibility(0);
                imageView.animate().rotationBy(7200.0f).setDuration(20000L).setInterpolator(new LinearInterpolator()).start();
                imageView2.animate().rotationBy(7200.0f).setDuration(20000L).setInterpolator(new LinearInterpolator()).start();
                imageView3.animate().rotationBy(7200.0f).setDuration(20000L).setInterpolator(new LinearInterpolator()).start();
                imageView4.animate().rotationBy(7200.0f).setDuration(20000L).setInterpolator(new LinearInterpolator()).start();
                ActivityE.this.f4336d = 0;
            }
        }
    }

    class f implements View.OnClickListener {
        f() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            ActivityE.this.finish();
        }
    }

    class g implements View.OnClickListener {
        g() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            String strA = "impressum";
            if (!o1.S0.equals("de")) {
                strA = "imprint";
            }
            ActivityE.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://ibus-app.de/" + strA)));
        }
    }

    class h implements View.OnClickListener {
        h() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            ActivityE.this.startActivity(new Intent(ActivityE.this, (Class<?>) OssLicensesMenuActivity.class));
        }
    }

    class i implements View.OnClickListener {
        i() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            ActivityE.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://www.paypal.com/cgi-bin/webscr?cmd=_s-xclick&hosted_button_id=TY4MP6UMQTLAY&source=url")));
        }
    }

    class j implements View.OnClickListener {
        j() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            ActivityE.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://wiki.ibus-app.de/")));
        }
    }

    class k implements View.OnClickListener {
        k() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            String strA = "";
            if (!o1.S0.equals("de")) {
                strA = "index_en";
            }
            ActivityE.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse("https://ibus-app.de/" + strA)));
        }
    }

    class l implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ e1 f4348b;

        l(e1 e1Var) {
            this.f4348b = e1Var;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            String strA = "mailto:";
            Intent intent = new Intent("android.intent.action.SENDTO");
            intent.putExtra("android.intent.extra.EMAIL", new String[]{ActivityE.this.getString(R.string.email)});
            intent.putExtra("android.intent.extra.SUBJECT", "Contact I-BUS App");
            intent.setData(Uri.parse(strA));
            try {
                ActivityE.this.startActivity(intent);
            } catch (ActivityNotFoundException e2) {
                e2.printStackTrace();
                this.f4348b.c(ActivityE.this.getString(R.string.NoEmailApp));
            }
        }
    }

    public void a() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setTitle("Changelog");
        builder.setMessage(b());
        builder.setNeutralButton(R.string.ok, new c());
        builder.show();
    }

    @Override // android.app.Activity, android.view.ContextThemeWrapper, android.content.ContextWrapper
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

    String b() {
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(Objects.equals(o1.S0, "de") ? getResources().openRawResource(R.raw.changelog_de) : getResources().openRawResource(R.raw.changelog_en)));
        StringBuilder sb = new StringBuilder();
        while (true) {
            try {
                String line = bufferedReader.readLine();
                if (line == null) {
                    break;
                }
                sb.append(line);
                sb.append("\n");
            } catch (IOException e2) {
                e2.printStackTrace();
            }
        }
        return sb.toString();
    }

    @Override // android.app.Activity
    protected void onActivityResult(int i2, int i3, Intent intent) {
        super.onActivityResult(i2, i3, intent);
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.about);
        if (PreferenceManager.getDefaultSharedPreferences(this).getBoolean(getResources().getString(R.string.Key_Fullscreen), false)) {
            getWindow().setFlags(1024, 1024);
        }
        TextView textView = (TextView) findViewById(R.id.build);
        try {
            textView.setText("Version " + getPackageManager().getPackageInfo(getPackageName(), 0).versionName);
            textView.setOnClickListener(new d());
        } catch (PackageManager.NameNotFoundException e2) {
            e2.printStackTrace();
        }
        ((ImageView) findViewById(R.id.logofull)).setOnClickListener(new e());
        Toolbar toolbar = (Toolbar) findViewById(R.id.toolbar3);
        this.f4335c = toolbar;
        if (toolbar != null) {
            toolbar.setTitle(getResources().getString(R.string.title_activity_info));
            this.f4335c.setTitleTextColor(getResources().getColor(R.color.white));
            this.f4335c.setNavigationOnClickListener(new f());
            ViewGroup.LayoutParams layoutParams = this.f4335c.getLayoutParams();
            layoutParams.height = x2.f0;
            this.f4335c.setLayoutParams(layoutParams);
            this.f4335c.setMinimumHeight(x2.f0);
        }
        e1 e1Var = new e1(getApplicationContext());
        ((TextView) findViewById(R.id.developer)).setOnClickListener(new g());
        if (UsbService.w) {
            TextView textView2 = (TextView) findViewById(R.id.firmware);
            textView2.setVisibility(0);
            if (com.e39.ak.e39ibus.app.t1.c.f6088g) {
                String strA = "Firmware ";
                if (com.e39.ak.e39ibus.app.t1.c.f6084c.isEmpty()) {
                    textView2.setText(strA + getString(R.string.Unknown));
                } else {
                    textView2.setText(strA + com.e39.ak.e39ibus.app.t1.c.f6084c);
                }
            } else {
                textView2.setText("Unknown Device");
            }
        }
        TextView textView3 = (TextView) findViewById(R.id.vin);
        String strA2 = "VIN ";
        if (o1.H0.isEmpty()) {
            textView3.setText(strA2 + getString(R.string.Unknown));
        } else {
            textView3.setText(strA2 + o1.H0);
        }
        TextView textView4 = (TextView) findViewById(R.id.unlock);
        String strA3 = "";
        if (o1.a0()) {
            if (!o1.S0.equals("de")) {
                strA3 = strA3 + "O";
            }
            strA3 = strA3 + "BC";
        }
        if (o1.q0()) {
            strA3 = strA3 + " + DSP";
        }
        if (com.e39.ak.e39ibus.app.t1.c.g(com.e39.ak.e39ibus.app.t1.c.f6085d)) {
            strA3 = strA3 + " + MODUL";
            if (!o1.S0.equals("de")) {
                strA3 = strA3 + "E";
            }
        }
        if (strA3.isEmpty()) {
            textView4.setText(getResources().getString(R.string.NotUnlocked));
        } else {
            textView4.setText(strA3 + " " + getString(R.string.US_Sidemarker_activ));
        }
        Button button = (Button) findViewById(R.id.icons);
        button.setText("Licenses");
        button.setOnClickListener(new h());
        ((Button) findViewById(R.id.donate)).setOnClickListener(new i());
        ((Button) findViewById(R.id.wiki)).setOnClickListener(new j());
        ((Button) findViewById(R.id.website)).setOnClickListener(new k());
        ((Button) findViewById(R.id.contact)).setOnClickListener(new l(e1Var));
        ((Button) findViewById(R.id.log)).setOnClickListener(new a());
        ((Button) findViewById(R.id.changelog)).setOnClickListener(new b());
    }

    @Override // android.app.Activity
    protected void onPause() {
        super.onPause();
        f4334b = false;
        Log.i("Over", "paused");
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        f4334b = true;
        Log.i("Over", "resumed");
        if (PreferenceManager.getDefaultSharedPreferences(this).getBoolean(getString(R.string.Key_ChristmasMode), false)) {
            addContentView((LinearLayout) getLayoutInflater().inflate(R.layout.snowfall, (ViewGroup) null), new LinearLayout.LayoutParams(-1, -1));
        }
    }
}
