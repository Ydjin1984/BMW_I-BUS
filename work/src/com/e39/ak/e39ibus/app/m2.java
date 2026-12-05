package com.e39.ak.e39ibus.app;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.util.Objects;

/* JADX INFO: compiled from: PDCCoding.java */
/* JADX INFO: loaded from: classes.dex */
public class m2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static boolean f5475a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    static int f5476b = -1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    static int f5477c = -1;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    Context f5480f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    e f5481g;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    f f5483i;
    e1 s;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final String f5478d = "PDC_CODING_DATA_BACKUP";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    final String f5479e = "PDC_LAST_CODING_DATA";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    int f5482h = 0;
    boolean k = false;
    boolean l = false;
    boolean m = false;
    boolean n = false;
    boolean o = false;
    boolean p = false;
    int q = 0;
    StringBuilder r = new StringBuilder();
    boolean t = false;
    StringBuilder j = new StringBuilder();

    /* JADX INFO: compiled from: PDCCoding.java */
    class a implements DialogInterface.OnClickListener {
        a() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            m2 m2Var = m2.this;
            String strG = m2Var.g(m2Var.f5480f, "PDC_LAST_CODING_DATA");
            if (strG.length() <= 10) {
                m2 m2Var2 = m2.this;
                m2Var2.a(m2Var2.f5480f.getResources().getString(R.string.NoBackupData));
                return;
            }
            String str = "";
            for (String str2 : strG.split("/")) {
                if (str2.length() > 10) {
                    str = "3F006009" + str2 + "00/";
                }
            }
            m2 m2Var3 = m2.this;
            m2Var3.h(str, m2Var3.f5480f, "PDC_CODING_DATA_BACKUP");
        }
    }

    /* JADX INFO: compiled from: PDCCoding.java */
    class b implements DialogInterface.OnClickListener {
        b() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: PDCCoding.java */
    class c implements DialogInterface.OnClickListener {
        c() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            m2 m2Var = m2.this;
            String strG = m2Var.g(m2Var.f5480f, "PDC_CODING_DATA_BACKUP");
            String str = "";
            if (Objects.equals(strG, "")) {
                m2 m2Var2 = m2.this;
                m2Var2.a(m2Var2.f5480f.getResources().getString(R.string.NoBackupData));
                return;
            }
            try {
                if (strG.length() <= 10) {
                    m2 m2Var3 = m2.this;
                    m2Var3.a(m2Var3.f5480f.getResources().getString(R.string.NoBackupData));
                    return;
                }
                for (String str2 : strG.split("/")) {
                    if (str2.length() > 10) {
                        str = "3F006009" + str2 + "00/";
                    }
                }
                m2 m2Var4 = m2.this;
                m2Var4.h(str, m2Var4.f5480f, "PDC_LAST_CODING_DATA");
                m2 m2Var5 = m2.this;
                m2Var5.t = true;
                m2Var5.j();
            } catch (StringIndexOutOfBoundsException e2) {
                e2.printStackTrace();
                m2 m2Var6 = m2.this;
                m2Var6.a(m2Var6.f5480f.getResources().getString(R.string.Write_Coding_data_error));
            }
        }
    }

    /* JADX INFO: compiled from: PDCCoding.java */
    class d implements DialogInterface.OnClickListener {
        d() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: PDCCoding.java */
    public class e extends Thread {
        public e() {
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            super.run();
            m2.this.f(new int[]{0});
        }
    }

    /* JADX INFO: compiled from: PDCCoding.java */
    public class f extends Thread {
        public f() {
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            int i2;
            super.run();
            m2 m2Var = m2.this;
            m2Var.f5482h = 0;
            for (String str : m2Var.g(m2Var.f5480f, "PDC_LAST_CODING_DATA").split("/")) {
                do {
                    int[] iArrI = o1.i("3F006009" + str + "00");
                    m2 m2Var2 = m2.this;
                    if (!m2Var2.t && (i2 = m2.f5477c) >= 1 && i2 <= 3 && iArrI[4] == 0 && iArrI.length > 22) {
                        if (m2Var2.p) {
                            iArrI[6] = iArrI[6] | 2;
                        } else {
                            iArrI[6] = iArrI[6] & (-3);
                        }
                        if (m2Var2.l) {
                            iArrI[6] = iArrI[6] | 4;
                        } else {
                            iArrI[6] = iArrI[6] & (-5);
                        }
                        if (m2Var2.m) {
                            iArrI[6] = iArrI[6] | 8;
                        } else {
                            iArrI[6] = iArrI[6] & (-9);
                        }
                        if (m2Var2.n) {
                            iArrI[6] = iArrI[6] | 16;
                        } else {
                            iArrI[6] = iArrI[6] & (-17);
                        }
                        if (m2Var2.o) {
                            iArrI[6] = iArrI[6] | 32;
                        } else {
                            iArrI[6] = iArrI[6] & (-33);
                        }
                        if (i2 == 3) {
                            int i3 = m2Var2.q;
                            if (o1.D0(i3, 1, 3) == 1) {
                                iArrI[22] = iArrI[22] | 1;
                            } else {
                                iArrI[22] = iArrI[22] & (-2);
                            }
                            if (o1.D0(i3, 1, 2) == 1) {
                                iArrI[22] = iArrI[22] | 2;
                            } else {
                                iArrI[22] = iArrI[22] & (-3);
                            }
                            if (o1.D0(i3, 1, 1) == 1) {
                                iArrI[22] = iArrI[22] | 4;
                            } else {
                                iArrI[22] = iArrI[22] & (-5);
                            }
                        }
                    }
                    iArrI[1] = iArrI.length - 2;
                    UsbService.w(o1.l0(iArrI), false);
                    try {
                        Thread.sleep(100L);
                    } catch (InterruptedException e2) {
                        e2.printStackTrace();
                    }
                    m2 m2Var3 = m2.this;
                    int i4 = m2Var3.f5482h + 1;
                    m2Var3.f5482h = i4;
                    if (i4 == 10) {
                        m2Var3.a(m2Var3.f5480f.getString(R.string.Write_Coding_data_error));
                        m2 m2Var4 = m2.this;
                        m2Var4.f5482h = 0;
                        m2Var4.t = false;
                        break;
                    }
                } while (!m2.f5475a);
                if (m2.f5475a) {
                    m2 m2Var5 = m2.this;
                    m2Var5.t = false;
                    m2Var5.a(m2Var5.f5480f.getString(R.string.Write_Coding_data_success));
                }
            }
        }
    }

    public m2(Context context) {
        this.f5480f = context;
        this.s = new e1(this.f5480f);
    }

    public void a(String str) {
        this.s.c(str);
    }

    void b() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this.f5480f);
        builder.setTitle(this.f5480f.getResources().getString(R.string.BackupCodingData));
        builder.setMessage(this.f5480f.getResources().getString(R.string.BackupCodingData_text));
        builder.setPositiveButton(this.f5480f.getResources().getString(R.string.updateyes), new a());
        builder.setNegativeButton(this.f5480f.getResources().getString(R.string.updateno), new b());
        builder.show();
    }

    void c() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this.f5480f);
        builder.setTitle(this.f5480f.getResources().getString(R.string.ResetCodingData));
        builder.setMessage(this.f5480f.getResources().getString(R.string.ResetCodingData_text));
        builder.setPositiveButton(this.f5480f.getResources().getString(R.string.updateyes), new c());
        builder.setNegativeButton(this.f5480f.getResources().getString(R.string.updateno), new d());
        builder.show();
    }

    public int d(int[] iArr) {
        if (f5476b < iArr[4]) {
            String str = "";
            for (int i2 : iArr) {
                String hexString = Integer.toHexString(i2);
                if (hexString.length() == 1) {
                    hexString = "0" + hexString;
                }
                str = str + hexString.toUpperCase();
            }
            this.r.append(str);
            this.r.append("/");
        }
        int i3 = iArr[4];
        f5476b = i3;
        int i4 = f5477c;
        if (i4 >= 1 && i4 <= 3 && i3 == 0) {
            this.k = true;
            h(this.r.toString(), this.f5480f, "PDC_LAST_CODING_DATA");
            StringBuilder sb = this.r;
            sb.delete(0, sb.length());
            String strG = g(this.f5480f, "PDC_CODING_DATA_BACKUP");
            f5476b = -1;
            if (Objects.equals(strG, "")) {
                b();
            }
            int i5 = iArr[6];
            if (o1.D0(i5, 1, 2) == 1) {
                this.p = true;
            } else {
                this.p = false;
            }
            if (o1.D0(i5, 1, 1) == 1) {
                this.l = true;
            } else {
                this.l = false;
            }
            if (o1.D0(i5, 1, 0) == 1) {
                this.m = true;
            } else {
                this.m = false;
            }
            if (o1.D0(i5, 0, 3) == 1) {
                this.n = true;
            } else {
                this.n = false;
            }
            if (o1.D0(i5, 0, 2) == 1) {
                this.o = true;
            } else {
                this.o = false;
            }
            if (f5477c == 3) {
                int i6 = iArr[22];
                if (o1.D0(i6, 1, 3) == 1) {
                    this.q++;
                } else {
                    this.q += 0;
                }
                if (o1.D0(i6, 1, 2) == 1) {
                    this.q += 2;
                } else {
                    this.q += 0;
                }
                if (o1.D0(i6, 1, 1) == 1) {
                    this.q += 4;
                } else {
                    this.q += 0;
                }
            }
        }
        return iArr[4];
    }

    public void e() {
        File file = new File(this.f5480f.getFilesDir(), "PDC_CODING_DATA_BACKUP");
        if (!file.exists()) {
            a(this.f5480f.getString(R.string.NoBackupData));
        } else {
            file.delete();
            a(this.f5480f.getString(R.string.Delete_Coding_Backup));
        }
    }

    public void f(int[] iArr) {
        for (int i2 : iArr) {
            o1.J1 = true;
            int[] iArrL0 = o1.l0(new int[]{63, 4, 96, 8, i2, 0});
            while (o1.J1) {
                UsbService.w(iArrL0, true);
                try {
                    Thread.sleep(100L);
                } catch (InterruptedException e2) {
                    e2.printStackTrace();
                }
                int i3 = this.f5482h + 1;
                this.f5482h = i3;
                if (i3 == 10) {
                    a(this.f5480f.getString(R.string.Read_Coding_data_timeout));
                    this.f5482h = 0;
                    break;
                }
            }
        }
    }

    public String g(Context context, String str) {
        FileInputStream fileInputStreamOpenFileInput;
        try {
            fileInputStreamOpenFileInput = context.openFileInput(str);
        } catch (IOException e2) {
            e2.printStackTrace();
            fileInputStreamOpenFileInput = null;
        }
        StringBuilder sb = new StringBuilder();
        if (fileInputStreamOpenFileInput != null) {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(fileInputStreamOpenFileInput));
            while (true) {
                try {
                    String line = bufferedReader.readLine();
                    if (line == null) {
                        break;
                    }
                    sb.append(line);
                    sb.append("/");
                } catch (IOException e3) {
                    e3.printStackTrace();
                }
            }
        }
        return sb.toString();
    }

    public void h(String str, Context context, String str2) {
        try {
            String[] strArrSplit = str.split("/");
            StringBuilder sb = new StringBuilder();
            for (int i2 = 0; i2 < strArrSplit.length; i2++) {
                if (strArrSplit[i2].length() > 8) {
                    sb.append(strArrSplit[i2].substring(8, strArrSplit[i2].length() - 2));
                    sb.append("\n");
                }
            }
            OutputStreamWriter outputStreamWriter = new OutputStreamWriter(context.openFileOutput(str2, 0));
            outputStreamWriter.write(sb.toString());
            outputStreamWriter.close();
        } catch (IOException | StringIndexOutOfBoundsException e2) {
            e2.printStackTrace();
            a(this.f5480f.getString(R.string.ExportFailed));
        }
    }

    public void i() {
        this.l = false;
        this.m = false;
        this.n = false;
        this.o = false;
        this.q = 0;
        e eVar = new e();
        this.f5481g = eVar;
        eVar.start();
    }

    void j() {
        f fVar = new f();
        this.f5483i = fVar;
        fVar.start();
    }
}
