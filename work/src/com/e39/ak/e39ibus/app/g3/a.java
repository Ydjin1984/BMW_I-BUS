package com.e39.ak.e39ibus.app.g3;

import android.content.Context;
import android.provider.Settings;
import com.e39.ak.e39ibus.app.f3.b;

/* JADX INFO: compiled from: VolumeLevelManager.java */
/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final b f5136a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Context f5137b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f5138c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f5139d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f5140e;

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.g3.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: VolumeLevelManager.java */
    class RunnableC0111a implements Runnable {
        RunnableC0111a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            int iB = a.this.b();
            int i2 = a.this.f5139d;
            long jCurrentTimeMillis = 0;
            while (a.this.b() != a.this.c() && iB == a.this.b() && a.this.f5139d == i2) {
                if (System.currentTimeMillis() > 150 + jCurrentTimeMillis) {
                    if (a.this.b() > a.this.c()) {
                        a aVar = a.this;
                        aVar.f(aVar.c() + 1);
                    } else {
                        a aVar2 = a.this;
                        aVar2.f(aVar2.c() - 1);
                    }
                    i2 = a.this.f5139d;
                    jCurrentTimeMillis = System.currentTimeMillis();
                }
            }
        }
    }

    public a(b bVar, Context context) {
        this.f5136a = bVar;
        this.f5137b = context;
        this.f5138c = Settings.System.getInt(context.getContentResolver(), "av_volume=", 0);
        try {
            this.f5140e = Integer.parseInt(bVar.f("cfg_maxvolume"));
        } catch (Exception unused) {
            this.f5140e = 30;
        }
    }

    private int a(int i2) {
        float f2;
        float f3 = (i2 * 100.0f) / this.f5140e;
        float f4 = 20.0f;
        if (f3 < 20.0f) {
            f2 = (f3 * 3.0f) / 2.0f;
        } else {
            if (f3 < 50.0f) {
                f4 = 10.0f;
            } else {
                f3 = (f3 * 4.0f) / 5.0f;
            }
            f2 = f3 + f4;
        }
        return (int) f2;
    }

    public int b() {
        try {
            int i2 = Settings.System.getInt(this.f5137b.getContentResolver(), "av_volume=", 0);
            if (this.f5138c != i2) {
                this.f5138c = i2;
                this.f5139d = i2;
            }
            return i2;
        } catch (NullPointerException unused) {
            return 0;
        }
    }

    public int c() {
        if (this.f5139d == 0) {
            this.f5139d = b();
        }
        return this.f5139d;
    }

    public int d() {
        return this.f5138c;
    }

    public void e() {
        new Thread(new RunnableC0111a()).start();
    }

    public void f(int i2) {
        try {
            if (this.f5136a.f("av_mute=").equals("false")) {
                this.f5139d = i2;
                this.f5136a.h("av_volume=" + a(i2));
            }
        } catch (NullPointerException unused) {
        }
    }
}
