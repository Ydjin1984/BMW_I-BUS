package com.e39.ak.e39ibus.app.j2.c.a;

import android.util.Log;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.util.ArrayList;

/* JADX INFO: compiled from: CpuStat.java */
/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private RandomAccessFile f5371a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private a f5372b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ArrayList<a> f5373c;

    /* JADX INFO: compiled from: CpuStat.java */
    public class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private int f5374a = 0;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private long f5375b = 0;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private long f5376c = 0;

        public a() {
        }

        /* JADX INFO: Access modifiers changed from: private */
        public int b() {
            return this.f5374a;
        }

        public void c(String[] strArr) {
            long j = Long.parseLong(strArr[4], 10);
            boolean z = true;
            long j2 = 0;
            for (String str : strArr) {
                if (z) {
                    z = false;
                } else {
                    j2 += Long.parseLong(str, 10);
                }
            }
            long j3 = j - this.f5376c;
            long j4 = j2 - this.f5375b;
            this.f5374a = (int) (((j4 - j3) / j4) * 100.0f);
            this.f5375b = j2;
            this.f5376c = j;
        }
    }

    private void b(int i2, String[] strArr) {
        if (i2 == -1) {
            if (this.f5372b == null) {
                this.f5372b = new a();
            }
            this.f5372b.c(strArr);
            return;
        }
        if (this.f5373c == null) {
            this.f5373c = new ArrayList<>();
        }
        if (i2 < this.f5373c.size()) {
            this.f5373c.get(i2).c(strArr);
            return;
        }
        a aVar = new a();
        aVar.c(strArr);
        this.f5373c.add(aVar);
    }

    private void c() {
        this.f5371a = new RandomAccessFile("/proc/stat", "r");
    }

    private void e(int i2, String str) {
        if (str == null || str.length() <= 0) {
            return;
        }
        String[] strArrSplit = str.split("[ ]+");
        if (strArrSplit[0].indexOf("cpu") != -1) {
            b(i2, strArrSplit);
        }
    }

    private void f() {
        String line;
        RandomAccessFile randomAccessFile = this.f5371a;
        if (randomAccessFile != null) {
            try {
                randomAccessFile.seek(0L);
                int i2 = -1;
                do {
                    line = this.f5371a.readLine();
                    e(i2, line);
                    i2++;
                } while (line != null);
            } catch (IOException e2) {
                Log.e("CpuUsage", "Ops: " + e2);
            }
        }
    }

    public void a() throws IOException {
        RandomAccessFile randomAccessFile = this.f5371a;
        if (randomAccessFile != null) {
            randomAccessFile.close();
        }
    }

    public int d() {
        g();
        a aVar = this.f5372b;
        if (aVar != null) {
            return aVar.b();
        }
        return 0;
    }

    public void g() {
        try {
            c();
            f();
            a();
        } catch (FileNotFoundException e2) {
            this.f5371a = null;
            Log.e("CpuUsage", "cannot open /proc/stat: " + e2);
        } catch (IOException e3) {
            Log.e("CpuUsage", "cannot close /proc/stat: " + e3);
        }
    }

    public String toString() {
        g();
        StringBuffer stringBuffer = new StringBuffer();
        if (this.f5372b != null) {
            stringBuffer.append("Cpu Total : ");
            stringBuffer.append(this.f5372b.b());
            stringBuffer.append("%");
        }
        if (this.f5373c != null) {
            for (int i2 = 0; i2 < this.f5373c.size(); i2++) {
                a aVar = this.f5373c.get(i2);
                stringBuffer.append(" Cpu Core(" + i2 + ") : ");
                stringBuffer.append(aVar.b());
                stringBuffer.append("%");
                aVar.b();
            }
        }
        return stringBuffer.toString();
    }
}
