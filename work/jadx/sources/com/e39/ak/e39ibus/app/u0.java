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
        return d.a.a.a.a(3269198470931743013L).equals(externalStorageState) || d.a.a.a.a(3269198436572004645L).equals(externalStorageState);
    }

    public boolean b() {
        return d.a.a.a.a(3269198505291481381L).equals(Environment.getExternalStorageState());
    }

    public void c() {
        if (!b()) {
            if (a()) {
                Log.i(d.a.a.a.a(3269198732924748069L), d.a.a.a.a(3269198681385140517L));
                return;
            } else {
                Log.i(d.a.a.a.a(3269198638435467557L), d.a.a.a.a(3269198586895860005L));
                return;
            }
        }
        File externalFilesDir = this.f6124a.getExternalFilesDir(null);
        if (externalFilesDir == null) {
            externalFilesDir = new File(Environment.getExternalStorageDirectory().toString() + d.a.a.a.a(3269191693473349925L) + this.f6124a.getPackageName() + d.a.a.a.a(3269199325630234917L));
        }
        if (externalFilesDir.exists()) {
            Log.d(d.a.a.a.a(3269199291270496549L), d.a.a.a.a(3269199239730888997L) + externalFilesDir.toString());
        } else {
            try {
                if (externalFilesDir.mkdir()) {
                    Log.d(d.a.a.a.a(3269199162421477669L), d.a.a.a.a(3269199110881870117L) + externalFilesDir.toString());
                } else {
                    Log.d(d.a.a.a.a(3269199042162393381L), d.a.a.a.a(3269198990622785829L) + externalFilesDir.toString());
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
        File file = new File(externalFilesDir + d.a.a.a.a(3269198900428472613L));
        Calendar.getInstance();
        File file2 = new File(file, new SimpleDateFormat(d.a.a.a.a(3269198891838538021L)).format(Calendar.getInstance().getTime()) + d.a.a.a.a(3269199905450819877L));
        if (!file.exists()) {
            Log.i(d.a.a.a.a(3269199866796114213L), d.a.a.a.a(3269199815256506661L));
            file.mkdir();
        }
        for (String str : file.list()) {
            File file3 = new File(externalFilesDir + d.a.a.a.a(3269199746537029925L) + str);
            if (!file3.isDirectory()) {
                Calendar calendar = Calendar.getInstance();
                calendar.add(6, -7);
                if (new Date(file3.lastModified()).before(calendar.getTime())) {
                    Log.i(d.a.a.a.a(3269199733652128037L), d.a.a.a.a(3269199703587356965L) + str + d.a.a.a.a(3269199643457814821L));
                    file3.delete();
                }
            }
        }
        try {
            Runtime.getRuntime().exec(d.a.a.a.a(3269199587623239973L));
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            StringBuilder sb = new StringBuilder();
            sb.append(d.a.a.a.a(3269199561853436197L));
            PackageInfo packageInfo = this.f6124a.getPackageManager().getPackageInfo(this.f6124a.getPackageName(), 0);
            sb.append(packageInfo.versionName);
            sb.append(d.a.a.a.a(3269199484544024869L));
            sb.append(packageInfo.versionCode);
            sb.append(d.a.a.a.a(3269199493133959461L));
            fileOutputStream.write(sb.toString().getBytes());
            try {
                if (UsbService.w) {
                    try {
                        String strB = com.e39.ak.e39ibus.app.d3.c.a.b(com.e39.ak.e39ibus.app.t1.c.l(null, null, this.f6124a));
                        String strB2 = com.e39.ak.e39ibus.app.d3.c.a.b(com.e39.ak.e39ibus.app.t1.c.u(null, null));
                        String strB3 = com.e39.ak.e39ibus.app.d3.c.a.b(com.e39.ak.e39ibus.app.t1.c.q(this.f6124a));
                        StringBuilder sb2 = new StringBuilder();
                        sb2.append(d.a.a.a.a(3269199467364155685L));
                        sb2.append(d.a.a.a.a(3269199385759777061L));
                        sb2.append(d.a.a.a.a(3269199394349711653L));
                        sb2.append(strB);
                        sb2.append(d.a.a.a.a(3269198239003509029L));
                        sb2.append(d.a.a.a.a(3269198213233705253L));
                        sb2.append(strB2);
                        sb2.append(d.a.a.a.a(3269198174578999589L));
                        sb2.append(d.a.a.a.a(3269198148809195813L));
                        sb2.append(strB3);
                        sb2.append(d.a.a.a.a(3269198101564555557L));
                        String[] strArr = new String[8];
                        sb2.append(d.a.a.a.a(3269198075794751781L));
                        sb2.append(d.a.a.a.a(3269198037140046117L));
                        for (int i2 = 1; i2 < 9; i2++) {
                            sb2.append(d.a.a.a.a(3269198011370242341L) + i2 + d.a.a.a.a(3269197998485340453L));
                            int i3 = i2 + (-1);
                            strArr[i3] = com.e39.ak.e39ibus.app.d3.c.a.b(com.e39.ak.e39ibus.app.t1.c.r(i2, this.f6124a, null, null));
                            sb2.append(strArr[i3]);
                            sb2.append(d.a.a.a.a(3269197985600438565L));
                        }
                        sb2.append(d.a.a.a.a(3269197959830634789L));
                        fileOutputStream.write(sb2.toString().getBytes());
                    } catch (Exception e3) {
                        e3.printStackTrace();
                    }
                    fileOutputStream.close();
                }
                this.f6125b = Runtime.getRuntime().exec(d.a.a.a.a(3269197968420569381L) + file2);
                this.f6126c = true;
                Log.i(d.a.a.a.a(3269197903996059941L), d.a.a.a.a(3269197852456452389L));
            } catch (Throwable th) {
                fileOutputStream.close();
                throw th;
            }
        } catch (Exception e4) {
            Log.e(d.a.a.a.a(3269197779442008357L), d.a.a.a.a(3269197727902400805L));
            e4.printStackTrace();
        }
    }
}
