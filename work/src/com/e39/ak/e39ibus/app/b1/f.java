package com.e39.ak.e39ibus.app.b1;

import android.app.AlertDialog;
import android.app.ProgressDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.os.AsyncTask;
import com.e39.ak.e39ibus.app.MainActivity;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.UsbService;
import com.e39.ak.e39ibus.app.e1;
import com.e39.ak.e39ibus.app.o1;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.util.Objects;

/* JADX INFO: compiled from: DSPCoding.java */
/* JADX INFO: loaded from: classes.dex */
public class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f4850a = "MID Basis";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f4851b = "MID Basis + Font MID";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f4852c = "Bordmonitor";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final String f4853d = "Bordmonitor + Font MID";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final String f4854e = "Front MID";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final String f4855f = "Front MID + Font MID";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static boolean f4856g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    static int f4857h = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    static int f4858i = -1;
    public static int j = -1;
    Context m;
    e n;
    C0097f p;
    e1 v;
    public com.e39.ak.e39ibus.app.b1.d y;
    final String k = "DSP_CODING_DATA_BACKUP";
    final String l = "DSP_LAST_CODING_DATA";
    int o = 0;
    boolean r = false;
    StringBuilder s = new StringBuilder();
    public boolean t = false;
    public String u = "";
    boolean w = false;
    boolean x = false;
    public boolean z = false;
    boolean A = false;
    private int[] B = {63, 5, 106, 28, 2, 2, 76};
    private int[] C = {63, 4, 106, 28, 0, 77};
    StringBuilder q = new StringBuilder();

    /* JADX INFO: compiled from: DSPCoding.java */
    class a implements DialogInterface.OnClickListener {
        a() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            f fVar = f.this;
            String strJ = fVar.j(fVar.m, "DSP_LAST_CODING_DATA");
            if (strJ.length() <= 10) {
                f fVar2 = f.this;
                fVar2.a(fVar2.m.getResources().getString(R.string.NoBackupData));
                return;
            }
            String[] strArrSplit = strJ.split("/");
            String strA = "";
            for (String str : strArrSplit) {
                if (str.length() > 10) {
                    strA = "3F006A09" + str + "00/";
                }
            }
            f fVar3 = f.this;
            fVar3.k(strA, fVar3.m, "DSP_CODING_DATA_BACKUP");
        }
    }

    /* JADX INFO: compiled from: DSPCoding.java */
    class b implements DialogInterface.OnClickListener {
        b() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: DSPCoding.java */
    class c implements DialogInterface.OnClickListener {
        c() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            f fVar = f.this;
            String strJ = fVar.j(fVar.m, "DSP_CODING_DATA_BACKUP");
            if (Objects.equals(strJ, "")) {
                f fVar2 = f.this;
                fVar2.a(fVar2.m.getResources().getString(R.string.NoBackupData));
                return;
            }
            try {
                if (strJ.length() <= 10) {
                    f fVar3 = f.this;
                    fVar3.a(fVar3.m.getResources().getString(R.string.NoBackupData));
                    return;
                }
                String[] strArrSplit = strJ.split("/");
                String strA = "";
                for (String str : strArrSplit) {
                    if (str.length() > 10) {
                        strA = "3F006A09" + str + "00/";
                    }
                }
                f fVar4 = f.this;
                fVar4.k(strA, fVar4.m, "DSP_LAST_CODING_DATA");
                f fVar5 = f.this;
                fVar5.w = true;
                fVar5.n();
            } catch (StringIndexOutOfBoundsException e2) {
                e2.printStackTrace();
                f fVar6 = f.this;
                fVar6.a(fVar6.m.getResources().getString(R.string.Write_Coding_data_error));
            }
        }
    }

    /* JADX INFO: compiled from: DSPCoding.java */
    class d implements DialogInterface.OnClickListener {
        d() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: DSPCoding.java */
    public class e extends AsyncTask<String, String, String> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private ProgressDialog f4863a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private Context f4864b;

        /* JADX INFO: compiled from: DSPCoding.java */
        class a implements DialogInterface.OnClickListener {
            a() {
            }

            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i2) {
                e.this.cancel(true);
                dialogInterface.dismiss();
            }
        }

        public e(Context context) {
            this.f4864b = context;
            this.f4863a = new ProgressDialog(this.f4864b);
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public String doInBackground(String... strArr) {
            int[] iArr = new int[0];
            int i2 = f.j;
            if (i2 == 2) {
                iArr = new int[]{69};
            } else if (i2 == 1) {
                iArr = new int[]{83};
            }
            d(iArr);
            return "";
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public void onPostExecute(String str) {
            this.f4863a.getProgress();
            this.f4863a.dismiss();
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: c, reason: merged with bridge method [inline-methods] */
        public void onProgressUpdate(String... strArr) {
            this.f4863a.setProgress(Integer.parseInt(strArr[0]));
        }

        public void d(int[] iArr) {
            this.f4863a.setMax(iArr.length);
            int i2 = 0;
            for (int i3 : iArr) {
                i2++;
                publishProgress("" + i2);
                if (i2 == iArr.length) {
                    f.this.z = true;
                }
                f.f4858i = i3;
                System.out.println("read next block " + f.f4858i);
                o1.I1 = true;
                int[] iArrL0 = o1.l0(new int[]{63, 4, 106, 8, i3, 0});
                long jCurrentTimeMillis = 0;
                f.this.o = 0;
                while (o1.I1) {
                    if (1000 + jCurrentTimeMillis <= System.currentTimeMillis()) {
                        System.out.println(jCurrentTimeMillis + " <= " + System.currentTimeMillis() + " count " + f.this.o);
                        UsbService.w(iArrL0, true);
                        jCurrentTimeMillis = System.currentTimeMillis();
                        f fVar = f.this;
                        fVar.o = fVar.o + 1;
                        try {
                            Thread.sleep(100L);
                        } catch (InterruptedException e2) {
                            e2.printStackTrace();
                        }
                    }
                    f fVar2 = f.this;
                    if (fVar2.o == 10) {
                        fVar2.a(this.f4864b.getString(R.string.Read_Coding_data_timeout));
                        f.this.o = 0;
                        break;
                    }
                }
            }
        }

        @Override // android.os.AsyncTask
        protected void onPreExecute() {
            super.onPreExecute();
            this.f4863a.setMessage(MainActivity.v.getString(R.string.ReadCodingData) + "...");
            this.f4863a.setIndeterminate(false);
            this.f4863a.setMax(100);
            this.f4863a.setProgressStyle(1);
            this.f4863a.setCancelable(true);
            this.f4863a.setButton(-2, this.f4864b.getString(android.R.string.cancel), new a());
            this.f4863a.show();
        }
    }

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.b1.f$f, reason: collision with other inner class name */
    /* JADX INFO: compiled from: DSPCoding.java */
    public class C0097f extends Thread {
        public C0097f() {
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            super.run();
            f fVar = f.this;
            fVar.o = 0;
            for (String str : fVar.j(fVar.m, "DSP_LAST_CODING_DATA").split("/")) {
                do {
                    int[] iArrI = o1.i("3F006A09" + str + "00");
                    f fVar2 = f.this;
                    if (!fVar2.w) {
                        int i2 = f.j;
                        if (i2 == 1 && iArrI[4] == 83) {
                            if (fVar2.t) {
                                iArrI[17] = 1;
                            } else {
                                iArrI[17] = 0;
                            }
                            int i3 = iArrI[9] & (-2) & (-3) & (-5) & (-9);
                            if (Objects.equals(fVar2.u, "MID Basis")) {
                                iArrI[9] = i3 | 1;
                            } else if (Objects.equals(f.this.u, "MID Basis + Font MID")) {
                                iArrI[9] = i3 | 2 | 1;
                            } else if (Objects.equals(f.this.u, "Bordmonitor")) {
                                iArrI[9] = i3 | 4;
                            } else if (Objects.equals(f.this.u, "Bordmonitor + Font MID")) {
                                iArrI[9] = i3 | 2 | 4;
                            } else if (Objects.equals(f.this.u, "Front MID")) {
                                iArrI[9] = i3 | 8;
                            } else if (Objects.equals(f.this.u, "Front MID + Font MID")) {
                                iArrI[9] = i3 | 2 | 8;
                            }
                        } else if (i2 == 2 && iArrI[4] == 69) {
                            if (fVar2.t) {
                                iArrI[18] = 1;
                            } else {
                                iArrI[18] = 0;
                            }
                            int i4 = iArrI[9] & (-17) & (-33) & (-65) & (-129);
                            if (Objects.equals(fVar2.u, "MID Basis")) {
                                iArrI[9] = i4 | 16;
                            } else if (Objects.equals(f.this.u, "MID Basis + Font MID")) {
                                iArrI[9] = i4 | 32 | 16;
                            } else if (Objects.equals(f.this.u, "Bordmonitor")) {
                                iArrI[9] = i4 | 64;
                            } else if (Objects.equals(f.this.u, "Bordmonitor + Font MID")) {
                                iArrI[9] = i4 | 32 | 64;
                            } else if (Objects.equals(f.this.u, "Front MID")) {
                                iArrI[9] = i4 | 128;
                            } else if (Objects.equals(f.this.u, "Front MID + Font MID")) {
                                iArrI[9] = i4 | 32 | 128;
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
                    f fVar3 = f.this;
                    int i5 = fVar3.o + 1;
                    fVar3.o = i5;
                    if (i5 == 10) {
                        fVar3.a(fVar3.m.getString(R.string.Write_Coding_data_error));
                        f fVar4 = f.this;
                        fVar4.o = 0;
                        fVar4.w = false;
                        break;
                    }
                } while (!f.f4856g);
                if (f.f4856g) {
                    f fVar5 = f.this;
                    fVar5.w = false;
                    UsbService.w(fVar5.B, false);
                    UsbService.w(f.this.C, false);
                    f fVar6 = f.this;
                    fVar6.a(fVar6.m.getString(R.string.Write_Coding_data_success));
                }
            }
        }
    }

    public f(Context context) {
        this.m = context;
        this.v = new e1(this.m);
    }

    public void a(String str) {
        this.v.c(str);
    }

    void d() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this.m);
        builder.setTitle(this.m.getResources().getString(R.string.BackupCodingData));
        builder.setMessage(this.m.getResources().getString(R.string.BackupCodingData_text));
        builder.setPositiveButton(this.m.getResources().getString(R.string.updateyes), new a());
        builder.setNegativeButton(this.m.getResources().getString(R.string.updateno), new b());
        builder.show();
    }

    public void e() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this.m);
        builder.setTitle(this.m.getResources().getString(R.string.ResetCodingData));
        builder.setMessage(this.m.getResources().getString(R.string.ResetCodingData_text));
        builder.setPositiveButton(this.m.getResources().getString(R.string.updateyes), new c());
        builder.setNegativeButton(this.m.getResources().getString(R.string.updateno), new d());
        builder.show();
    }

    public int f(int[] iArr) {
        if (j == 2) {
            for (int length = iArr.length - 1; length > 4; length--) {
                iArr[length] = iArr[length - 1];
            }
            iArr[4] = f4858i;
            f4857h = iArr[4];
        }
        String strA = "";
        for (int i2 : iArr) {
            String hexString = Integer.toHexString(i2);
            if (hexString.length() == 1) {
                hexString = "0" + hexString;
            }
            strA = strA + hexString.toUpperCase();
        }
        this.s.append(strA);
        this.s.append("/");
        if (this.x) {
            g(iArr);
        } else {
            int i3 = j;
            if (i3 == 1) {
                if (f4857h == 83) {
                    this.r = true;
                    k(this.s.toString(), this.m, "DSP_LAST_CODING_DATA");
                    StringBuilder sb = this.s;
                    sb.delete(0, sb.length());
                    String strJ = j(this.m, "DSP_CODING_DATA_BACKUP");
                    f4857h = -1;
                    if (Objects.equals(strJ, "")) {
                        d();
                    }
                    if (iArr[17] != 0) {
                        this.t = true;
                    } else {
                        this.t = false;
                    }
                    String hexString2 = Integer.toHexString(iArr[8]);
                    if (hexString2.length() == 1) {
                        String str = "0" + hexString2;
                    }
                    int i4 = iArr[9];
                    if (o1.D0(i4, 1, 3) == 1 && o1.D0(i4, 1, 2) != 1) {
                        this.u = "MID Basis";
                    } else if (o1.D0(i4, 1, 3) == 1 && o1.D0(i4, 1, 2) == 1) {
                        this.u = "MID Basis + Font MID";
                    } else if (o1.D0(i4, 1, 1) == 1 && o1.D0(i4, 1, 2) != 1) {
                        this.u = "Bordmonitor";
                    } else if (o1.D0(i4, 1, 1) == 1 && o1.D0(i4, 1, 2) == 1) {
                        this.u = "Bordmonitor + Font MID";
                    } else if (o1.D0(i4, 1, 0) == 1 && o1.D0(i4, 1, 2) != 1) {
                        this.u = "Front MID";
                    } else if (o1.D0(i4, 1, 0) == 1 && o1.D0(i4, 1, 2) == 1) {
                        this.u = "Front MID + Font MID";
                    }
                }
            } else if (i3 == 2) {
                int i5 = f4858i;
                f4857h = i5;
                if (i5 == 69) {
                    this.r = true;
                    k(this.s.toString(), this.m, "DSP_LAST_CODING_DATA");
                    StringBuilder sb2 = this.s;
                    sb2.delete(0, sb2.length());
                    if (Objects.equals(j(this.m, "DSP_CODING_DATA_BACKUP"), "")) {
                        d();
                    }
                    f4857h = -1;
                    if (iArr[18] != 0) {
                        this.t = true;
                    } else {
                        this.t = false;
                    }
                    int i6 = iArr[9];
                    if (o1.D0(i6, 0, 3) == 1 && o1.D0(i6, 0, 2) != 1) {
                        this.u = "MID Basis";
                    } else if (o1.D0(i6, 0, 3) == 1 && o1.D0(i6, 0, 2) == 1) {
                        this.u = "MID Basis + Font MID";
                    } else if (o1.D0(i6, 0, 1) == 1 && o1.D0(i6, 0, 2) != 1) {
                        this.u = "Bordmonitor";
                    } else if (o1.D0(i6, 0, 1) == 1 && o1.D0(i6, 0, 2) == 1) {
                        this.u = "Bordmonitor + Font MID";
                    } else if (o1.D0(i6, 0, 0) == 1 && o1.D0(i6, 0, 2) != 1) {
                        this.u = "Front MID";
                    } else if (o1.D0(i6, 0, 0) == 1 && o1.D0(i6, 0, 2) == 1) {
                        this.u = "Front MID + Font MID";
                    }
                }
            }
        }
        return iArr[4];
    }

    com.e39.ak.e39ibus.app.b1.d g(int[] iArr) {
        return this.y.b(iArr, f4858i);
    }

    public void h() {
        File file = new File(this.m.getFilesDir(), "DSP_CODING_DATA_BACKUP");
        if (!file.exists()) {
            a(this.m.getString(R.string.NoBackupData));
        } else {
            file.delete();
            a(this.m.getString(R.string.Delete_Coding_Backup));
        }
    }

    public com.e39.ak.e39ibus.app.b1.d i(int[] iArr) {
        return g(iArr);
    }

    public String j(Context context, String str) {
        FileInputStream fileInputStreamOpenFileInput;
        try {
            fileInputStreamOpenFileInput = context.openFileInput(str);
        } catch (IOException e2) {
            e2.printStackTrace();
            fileInputStreamOpenFileInput = null;
        }
        StringBuilder sb = new StringBuilder();
        "";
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

    public void k(String str, Context context, String str2) {
        try {
            String[] strArrSplit = str.split("/");
            StringBuilder sb = new StringBuilder();
            for (int i2 = 0; i2 < strArrSplit.length; i2++) {
                if (strArrSplit[i2].length() > 8) {
                    if (j == 2) {
                        sb.append(strArrSplit[i2].substring(8));
                    } else {
                        sb.append(strArrSplit[i2].substring(8, strArrSplit[i2].length() - 2));
                    }
                    sb.append("\n");
                }
            }
            OutputStreamWriter outputStreamWriter = new OutputStreamWriter(context.openFileOutput(str2, 0));
            outputStreamWriter.write(sb.toString());
            outputStreamWriter.close();
        } catch (IOException | StringIndexOutOfBoundsException e2) {
            e2.printStackTrace();
            a(this.m.getString(R.string.ExportFailed));
        }
    }

    public void l(boolean z) {
        this.x = z;
    }

    public void m() {
        this.t = false;
        this.u = "";
        e eVar = new e(this.m);
        this.n = eVar;
        eVar.execute(new String[0]);
    }

    public void n() {
        C0097f c0097f = new C0097f();
        this.p = c0097f;
        c0097f.start();
    }

    public void o(int i2) {
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(i2 == 1 ? this.m.getResources().openRawResource(R.raw.nettodat_dsp_c01) : this.m.getResources().openRawResource(R.raw.nettodat_dsp_c02)));
        StringBuilder sb = new StringBuilder();
        int i3 = 0;
        while (true) {
            try {
                String line = bufferedReader.readLine();
                if (line == null) {
                    break;
                }
                String strReplace = line.substring(16).replace(",", "");
                if (line.charAt(8) == '0' && i3 != 0) {
                    sb.append('/');
                }
                sb.append(strReplace);
                i3++;
            } catch (IOException e2) {
                e2.printStackTrace();
            }
        }
        String[] strArrSplit = sb.toString().split("/");
        StringBuilder sb2 = new StringBuilder();
        boolean z = false;
        for (int i4 = 0; i4 < strArrSplit.length; i4++) {
            f4856g = false;
            this.o = 0;
            while (!f4856g) {
                String str = "3F006A0900" + strArrSplit[i4] + "00";
                if (i2 == 1) {
                    int[] iArrI = o1.i(str);
                    iArrI[1] = iArrI.length - 2;
                    int i5 = i4 + 21;
                    if (i5 <= 33) {
                        iArrI[4] = i5;
                    }
                    if (i4 > 12) {
                        iArrI[4] = ((i4 + 66) - 34) + 21;
                    }
                    if (iArrI[4] == 84 && !Objects.equals(o1.A0(), "")) {
                        try {
                            int[] iArrS = o1.S(o1.A0());
                            for (int i6 = 0; i6 < iArrS.length; i6++) {
                                iArrI[i6 + 5] = iArrS[i6];
                            }
                        } catch (Exception e3) {
                            e3.printStackTrace();
                        }
                    }
                    for (int i7 : iArrI) {
                        String upperCase = Integer.toHexString(i7).toUpperCase();
                        if (upperCase.length() == 1) {
                            upperCase = "0" + upperCase;
                        }
                        sb2.append(upperCase);
                    }
                    sb2.append("/");
                    UsbService.w(o1.l0(iArrI), false);
                    try {
                        Thread.sleep(100L);
                    } catch (InterruptedException e4) {
                        e4.printStackTrace();
                    }
                    int i8 = this.o + 1;
                    this.o = i8;
                    if (i8 == 15) {
                        this.o = 0;
                        break;
                    }
                } else {
                    int[] iArrI2 = o1.i(str);
                    iArrI2[1] = iArrI2.length - 2;
                    if (i4 == 0 || i4 == 1) {
                        iArrI2[4] = i4 + 2;
                    }
                    if (i4 > 1) {
                        iArrI2[4] = i4 + 67;
                    }
                    UsbService.w(o1.l0(iArrI2), false);
                }
                try {
                    Thread.sleep(100L);
                } catch (InterruptedException e5) {
                    e5.printStackTrace();
                }
                int i9 = this.o + 1;
                this.o = i9;
                if (i9 == 15) {
                    this.o = 0;
                    break;
                }
            }
            z = this.o != 0;
        }
        if (!z) {
            a(this.m.getString(R.string.Write_Coding_data_error));
            return;
        }
        a(this.m.getString(R.string.Write_Coding_data_success));
        UsbService.w(this.B, false);
        UsbService.w(this.C, false);
    }
}
