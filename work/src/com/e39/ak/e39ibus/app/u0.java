package com.e39.ak.e39ibus.app;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.os.Environment;
import android.util.Log;
import java.io.File;
import java.io.FileOutputStream;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;

/* JADX INFO: compiled from: AppLog.java */
/* JADX INFO: loaded from: classes.dex */
public class u0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    Context f6124a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    Process f6125b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    boolean f6126c = false;

    public u0(Context context) {
        this.f6124a = context;
    }

    public boolean a() {
        String externalStorageState = Environment.getExternalStorageState();
        return "mounted".equals(externalStorageState) || "mounted_ro".equals(externalStorageState);
    }

    public boolean b() {
        return "mounted".equals(Environment.getExternalStorageState());
    }

    public void c() {
        if (!b()) {
            if (a()) {
                Log.i("Application", "only readable");
                return;
            } else {
                Log.i("Application", "not accessible");
                return;
            }
        }
        File externalFilesDir = this.f6124a.getExternalFilesDir(null);
        if (externalFilesDir == null) {
            externalFilesDir = new File(Environment.getExternalStorageDirectory().toString() + "/Android/data/" + this.f6124a.getPackageName() + "/files/");
        }
        if (externalFilesDir.exists()) {
            Log.d("Application", "folder exist:" + externalFilesDir.toString());
        } else {
            try {
                if (externalFilesDir.mkdir()) {
                    Log.d("Application", "folder created:" + externalFilesDir.toString());
                } else {
                    Log.d("Application", "create folder fails:" + externalFilesDir.toString());
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
        File file = new File(externalFilesDir + "/logs");
        Calendar.getInstance();
        File file2 = new File(file, new SimpleDateFormat("yyyy-MM-dd_HH:mm:ss").format(Calendar.getInstance().getTime()) + ".txt");
        if (!file.exists()) {
            Log.i("Application", "make log folder");
            file.mkdir();
        }
        for (String str : file.list()) {
            File file3 = new File(externalFilesDir + "/logs/" + str);
            if (!file3.isDirectory()) {
                Calendar calendar = Calendar.getInstance();
                calendar.add(6, -7);
                if (new Date(file3.lastModified()).before(calendar.getTime())) {
                    Log.i("AppLog", "old File " + str + " was deleted");
                    file3.delete();
                }
            }
        }
        try {
            Runtime.getRuntime().exec("logcat -c");
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            StringBuilder sb = new StringBuilder();
            sb.append("App Version: ");
            PackageInfo packageInfo = this.f6124a.getPackageManager().getPackageInfo(this.f6124a.getPackageName(), 0);
            sb.append(packageInfo.versionName);
            sb.append(" ");
            sb.append(packageInfo.versionCode);
            sb.append("\n");
            fileOutputStream.write(sb.toString().getBytes());
            try {
                if (UsbService.w) {
                    try {
                        String strB = com.e39.ak.e39ibus.app.d3.c.a.b(com.e39.ak.e39ibus.app.t1.c.l(null, null, this.f6124a));
                        String strB2 = com.e39.ak.e39ibus.app.d3.c.a.b(com.e39.ak.e39ibus.app.t1.c.u(null, null));
                        String strB3 = com.e39.ak.e39ibus.app.d3.c.a.b(com.e39.ak.e39ibus.app.t1.c.q(this.f6124a));
                        StringBuilder sb2 = new StringBuilder();
                        sb2.append("RESLER MODULE DATA");
                        sb2.append("\n");
                        sb2.append("Car Config: ");
                        sb2.append(strB);
                        sb2.append("\n");
                        sb2.append("Light Data: ");
                        sb2.append(strB2);
                        sb2.append("\n");
                        sb2.append("Daytime Data: ");
                        sb2.append(strB3);
                        sb2.append("\n");
                        String[] strArr = new String[8];
                        sb2.append("Timer Data: ");
                        sb2.append("\n");
                        for (int i2 = 1; i2 < 9; i2++) {
                            sb2.append("Timer " + i2 + ": ");
                            int i3 = i2 + (-1);
                            strArr[i3] = com.e39.ak.e39ibus.app.d3.c.a.b(com.e39.ak.e39ibus.app.t1.c.r(i2, this.f6124a, null, null));
                            sb2.append(strArr[i3]);
                            sb2.append("\n");
                        }
                        sb2.append("\n");
                        fileOutputStream.write(sb2.toString().getBytes());
                    } catch (Exception e3) {
                        e3.printStackTrace();
                    }
                    fileOutputStream.close();
                }
                this.f6125b = Runtime.getRuntime().exec("logcat -f " + file2);
                this.f6126c = true;
                Log.i("Application", "log process executed");
            } catch (Throwable th) {
                fileOutputStream.close();
                throw th;
            }
        } catch (Exception e4) {
            Log.e("Application", "log process error");
            e4.printStackTrace();
        }
    }
}
