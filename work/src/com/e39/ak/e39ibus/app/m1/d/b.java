package com.e39.ak.e39ibus.app.m1.d;

import android.content.Context;
import android.os.Environment;
import android.util.Log;
import com.e39.ak.e39ibus.app.o1;
import g.a.a.a.c;
import g.a.a.e.m;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileWriter;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;

/* JADX INFO: compiled from: ZipFileCreator.java */
/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    Context f5474a;

    public b(Context context) {
        this.f5474a = context;
    }

    public File a(String str) {
        boolean zCreateNewFile;
        String str2 = (str + "\n\nApp-Log\n\n") + a.a().toString();
        File file = new File(Environment.getExternalStorageDirectory(), "/Android/data/" + this.f5474a.getPackageName() + "/files/logs/I-BUS_App_" + o1.A0() + ".log");
        if (file.exists()) {
            file.delete();
        }
        if (file.exists()) {
            zCreateNewFile = true;
        } else {
            try {
                zCreateNewFile = file.createNewFile();
            } catch (IOException e2) {
                e2.printStackTrace();
                zCreateNewFile = false;
            }
        }
        if (zCreateNewFile) {
            try {
                BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(file, true));
                bufferedWriter.append((CharSequence) str2);
                bufferedWriter.newLine();
                bufferedWriter.flush();
                bufferedWriter.close();
            } catch (Exception e3) {
                Log.e("ZipFileCreator", "LogExport failed!");
                e3.printStackTrace();
            }
        }
        return file;
    }

    public c b(String str) throws Throwable {
        Calendar.getInstance();
        c cVar = new c(Environment.getExternalStorageDirectory().toString() + "/Android/data/com.e39.ak.e39ibus.app/files/logs/I-BUS_App_Log_" + String.valueOf(o1.A0()) + "_" + new SimpleDateFormat("HH:mm_dd-MM-yyyy").format(Calendar.getInstance().getTime()) + ".zip");
        ArrayList arrayList = new ArrayList();
        File fileA = a(str);
        arrayList.add(fileA);
        m mVar = new m();
        mVar.o(8);
        mVar.n(5);
        mVar.p(true);
        mVar.q(99);
        mVar.m(3);
        mVar.r("8JD9kLtE29FcXq4k0");
        cVar.a(arrayList, mVar);
        try {
            fileA.delete();
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        return cVar;
    }
}
