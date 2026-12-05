package com.e39.ak.e39ibus.app;

import android.content.Context;
import android.os.Build;
import android.os.Looper;
import android.preference.PreferenceManager;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import android.widget.Toast;

/* JADX INFO: compiled from: CustomToast.java */
/* JADX INFO: loaded from: classes.dex */
public class e1 extends Toast {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    Context f5029a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    f.a.a.a.c f5030b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    e1 f5031c;

    /* JADX INFO: compiled from: CustomToast.java */
    class a extends Thread {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String f5032b;

        a(String str) {
            this.f5032b = str;
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            try {
                Looper.prepare();
                e1.this.f5031c = new e1(e1.this.f5029a);
                e1.this.f5031c.d(this.f5032b);
                Looper.loop();
            } catch (RuntimeException e2) {
                e2.printStackTrace();
            }
        }
    }

    public e1(Context context) {
        super(context);
        this.f5029a = context;
    }

    public void a() {
        e1 e1Var = this.f5031c;
        if (e1Var != null) {
            e1Var.cancel();
        }
    }

    public void c(String str) {
        if (PreferenceManager.getDefaultSharedPreferences(this.f5029a).getBoolean(this.f5029a.getString(R.string.Key_showvolume), false)) {
            if (str.contains(this.f5029a.getString(R.string.DSP_level_increase))) {
                o1.C(com.e39.ak.e39ibus.app.f1.a.f5061g, true);
            } else if (str.contains(this.f5029a.getString(R.string.DSP_level_decrease))) {
                o1.C(com.e39.ak.e39ibus.app.f1.a.f5061g, false);
            }
        }
        if (Looper.myLooper() == null) {
            new a(str).start();
            return;
        }
        try {
            e1 e1Var = new e1(this.f5029a);
            this.f5031c = e1Var;
            e1Var.d(str);
        } catch (RuntimeException e2) {
            e2.printStackTrace();
        }
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0087  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public void d(final String str) {
        int i2;
        try {
            LayoutInflater layoutInflater = (LayoutInflater) this.f5029a.getSystemService("layout_inflater");
            if (layoutInflater != null) {
                View viewInflate = layoutInflater.inflate(R.layout.custom_toast, (ViewGroup) null);
                TextView textView = (TextView) viewInflate.findViewById(R.id.text);
                textView.setTextColor(androidx.core.content.a.c(this.f5029a, R.color.white));
                byte b2 = -1;
                switch (PreferenceManager.getDefaultSharedPreferences(this.f5029a).getString(this.f5029a.getString(R.string.Key_Theme), "Dark")) {
                    case "Light":
                        viewInflate.setBackground(androidx.core.content.a.e(this.f5029a, R.drawable.button_border_light));
                        textView.setTextColor(androidx.core.content.a.c(this.f5029a, R.color.black));
                        break;
                    case "Blue":
                        viewInflate.setBackground(androidx.core.content.a.e(this.f5029a, R.drawable.button_border_blue));
                        break;
                    case "Green":
                        viewInflate.setBackground(androidx.core.content.a.e(this.f5029a, R.drawable.button_border_green));
                        break;
                    case "Red":
                        viewInflate.setBackground(androidx.core.content.a.e(this.f5029a, R.drawable.button_border_red));
                        break;
                    case "White":
                        viewInflate.setBackground(androidx.core.content.a.e(this.f5029a, R.drawable.button_border_white));
                        break;
                    case "Yellow":
                        viewInflate.setBackground(androidx.core.content.a.e(this.f5029a, R.drawable.button_border_yellow));
                        break;
                }
                textView.setText(str);
                String str2 = com.e39.ak.e39ibus.app.j2.a.o0;
                switch (str2.hashCode()) {
                    case -1981699306:
                        if (str2.equals("very big")) {
                            b2 = 4;
                        }
                        break;
                    case -1726704227:
                        if (str2.equals("very small")) {
                            b2 = 0;
                        }
                        break;
                    case -1078030475:
                        if (str2.equals("medium")) {
                            b2 = 2;
                        }
                        break;
                    case 97536:
                        if (str2.equals("big")) {
                            b2 = 3;
                        }
                        break;
                    case 109548807:
                        if (str2.equals("small")) {
                            b2 = 1;
                        }
                        break;
                }
                if (b2 == 0) {
                    i2 = 12;
                } else if (b2 == 1) {
                    i2 = 16;
                } else if (b2 != 2) {
                    i2 = b2 != 3 ? b2 != 4 ? 20 : 28 : 24;
                }
                textView.setTextSize(i2);
                ImageView imageView = (ImageView) viewInflate.findViewById(R.id.logo);
                int i3 = i2 + 20;
                imageView.setMaxHeight(i3);
                imageView.setMaxWidth(i3);
                if (Build.VERSION.SDK_INT != 25) {
                    setGravity(16, 0, 150);
                    setDuration(1);
                    setView(viewInflate);
                    show();
                    return;
                }
                if (this.f5030b == null) {
                    this.f5030b = f.a.a.a.c.a(this.f5029a, "", 1);
                }
                this.f5030b.setView(viewInflate);
                this.f5030b.setGravity(16, 0, 150);
                this.f5030b.b(new f.a.a.a.a() { // from class: com.e39.ak.e39ibus.app.a
                    @Override // f.a.a.a.a
                    public final void a(Toast toast) {
                        Log.e("CustomToast", "BadTokenException, Text " + str);
                    }
                }).setView(viewInflate);
                this.f5030b.show();
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }
}
