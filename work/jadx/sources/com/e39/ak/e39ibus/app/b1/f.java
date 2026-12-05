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
    public static final String f4850a = d.a.a.a.a(3269207563377508645L);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f4851b = d.a.a.a.a(3269207537607704869L);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String f4852c = d.a.a.a.a(3269207447413391653L);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final String f4853d = d.a.a.a.a(3269207395873784101L);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final String f4854e = d.a.a.a.a(3269207297089536293L);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final String f4855f = d.a.a.a.a(3269207236959994149L);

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
    final String k = d.a.a.a.a(3269200833163755813L);
    final String l = d.a.a.a.a(3269200734379508005L);
    int o = 0;
    boolean r = false;
    StringBuilder s = new StringBuilder();
    public boolean t = false;
    public String u = d.a.a.a.a(3269200644185194789L);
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
            String strJ = fVar.j(fVar.m, d.a.a.a.a(3269201374329635109L));
            if (strJ.length() <= 10) {
                f fVar2 = f.this;
                fVar2.a(fVar2.m.getResources().getString(R.string.NoBackupData));
                return;
            }
            String[] strArrSplit = strJ.split(d.a.a.a.a(3269201301315191077L));
            String strA = d.a.a.a.a(3269201275545387301L);
            for (String str : strArrSplit) {
                if (str.length() > 10) {
                    strA = d.a.a.a.a(3269201271250420005L) + str + d.a.a.a.a(3269201249775583525L);
                }
            }
            f fVar3 = f.this;
            fVar3.k(strA, fVar3.m, d.a.a.a.a(3269201232595714341L));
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
            String strJ = fVar.j(fVar.m, d.a.a.a.a(3269201116631597349L));
            if (Objects.equals(strJ, d.a.a.a.a(3269201017847349541L))) {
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
                String[] strArrSplit = strJ.split(d.a.a.a.a(3269201013552382245L));
                String strA = d.a.a.a.a(3269201022142316837L);
                for (String str : strArrSplit) {
                    if (str.length() > 10) {
                        strA = d.a.a.a.a(3269202100179108133L) + str + d.a.a.a.a(3269202061524402469L);
                    }
                }
                f fVar4 = f.this;
                fVar4.k(strA, fVar4.m, d.a.a.a.a(3269202044344533285L));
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
            return d.a.a.a.a(3269201954150220069L);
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
                publishProgress(d.a.a.a.a(3269201949855252773L) + i2);
                if (i2 == iArr.length) {
                    f.this.z = true;
                }
                f.f4858i = i3;
                System.out.println(d.a.a.a.a(3269201928380416293L) + f.f4858i);
                o1.I1 = true;
                int[] iArrL0 = o1.l0(new int[]{63, 4, 106, 8, i3, 0});
                long jCurrentTimeMillis = 0;
                f.this.o = 0;
                while (o1.I1) {
                    if (1000 + jCurrentTimeMillis <= System.currentTimeMillis()) {
                        System.out.println(jCurrentTimeMillis + d.a.a.a.a(3269201855365972261L) + System.currentTimeMillis() + d.a.a.a.a(3269201851071004965L) + f.this.o);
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
            this.f4863a.setMessage(MainActivity.v.getString(R.string.ReadCodingData) + d.a.a.a.a(3269201971330089253L));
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
            for (String str : fVar.j(fVar.m, d.a.a.a.a(3269201816711266597L)).split(d.a.a.a.a(3269201726516953381L))) {
                do {
                    int[] iArrI = o1.i(d.a.a.a.a(3269201700747149605L) + str + d.a.a.a.a(3269201679272313125L));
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
                            if (Objects.equals(fVar2.u, d.a.a.a.a(3269201649207542053L))) {
                                iArrI[9] = i3 | 1;
                            } else if (Objects.equals(f.this.u, d.a.a.a.a(3269201623437738277L))) {
                                iArrI[9] = i3 | 2 | 1;
                            } else if (Objects.equals(f.this.u, d.a.a.a.a(3269200416551928101L))) {
                                iArrI[9] = i3 | 4;
                            } else if (Objects.equals(f.this.u, d.a.a.a.a(3269200365012320549L))) {
                                iArrI[9] = i3 | 2 | 4;
                            } else if (Objects.equals(f.this.u, d.a.a.a.a(3269200283407941925L))) {
                                iArrI[9] = i3 | 8;
                            } else if (Objects.equals(f.this.u, d.a.a.a.a(3269200223278399781L))) {
                                iArrI[9] = i3 | 2 | 8;
                            }
                        } else if (i2 == 2 && iArrI[4] == 69) {
                            if (fVar2.t) {
                                iArrI[18] = 1;
                            } else {
                                iArrI[18] = 0;
                            }
                            int i4 = iArrI[9] & (-17) & (-33) & (-65) & (-129);
                            if (Objects.equals(fVar2.u, d.a.a.a.a(3269200150263955749L))) {
                                iArrI[9] = i4 | 16;
                            } else if (Objects.equals(f.this.u, d.a.a.a.a(3269200090134413605L))) {
                                iArrI[9] = i4 | 32 | 16;
                            } else if (Objects.equals(f.this.u, d.a.a.a.a(3269199999940100389L))) {
                                iArrI[9] = i4 | 64;
                            } else if (Objects.equals(f.this.u, d.a.a.a.a(3269199948400492837L))) {
                                iArrI[9] = i4 | 32 | 64;
                            } else if (Objects.equals(f.this.u, d.a.a.a.a(3269200949127872805L))) {
                                iArrI[9] = i4 | 128;
                            } else if (Objects.equals(f.this.u, d.a.a.a.a(3269200923358069029L))) {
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
        String strA = d.a.a.a.a(3269200601235521829L);
        for (int i2 : iArr) {
            String hexString = Integer.toHexString(i2);
            if (hexString.length() == 1) {
                hexString = d.a.a.a.a(3269200614120423717L) + hexString;
            }
            strA = strA + hexString.toUpperCase();
        }
        this.s.append(strA);
        this.s.append(d.a.a.a.a(3269200588350619941L));
        if (this.x) {
            g(iArr);
        } else {
            int i3 = j;
            if (i3 == 1) {
                if (f4857h == 83) {
                    this.r = true;
                    k(this.s.toString(), this.m, d.a.a.a.a(3269200596940554533L));
                    StringBuilder sb = this.s;
                    sb.delete(0, sb.length());
                    String strJ = j(this.m, d.a.a.a.a(3269200506746241317L));
                    f4857h = -1;
                    if (Objects.equals(strJ, d.a.a.a.a(3269208104543387941L))) {
                        d();
                    }
                    if (iArr[17] != 0) {
                        this.t = true;
                    } else {
                        this.t = false;
                    }
                    String hexString2 = Integer.toHexString(iArr[8]);
                    if (hexString2.length() == 1) {
                        String str = d.a.a.a.a(3269208100248420645L) + hexString2;
                    }
                    int i4 = iArr[9];
                    if (o1.D0(i4, 1, 3) == 1 && o1.D0(i4, 1, 2) != 1) {
                        this.u = d.a.a.a.a(3269208074478616869L);
                    } else if (o1.D0(i4, 1, 3) == 1 && o1.D0(i4, 1, 2) == 1) {
                        this.u = d.a.a.a.a(3269208048708813093L);
                    } else if (o1.D0(i4, 1, 1) == 1 && o1.D0(i4, 1, 2) != 1) {
                        this.u = d.a.a.a.a(3269207941334630693L);
                    } else if (o1.D0(i4, 1, 1) == 1 && o1.D0(i4, 1, 2) == 1) {
                        this.u = d.a.a.a.a(3269207889795023141L);
                    } else if (o1.D0(i4, 1, 0) == 1 && o1.D0(i4, 1, 2) != 1) {
                        this.u = d.a.a.a.a(3269207808190644517L);
                    } else if (o1.D0(i4, 1, 0) == 1 && o1.D0(i4, 1, 2) == 1) {
                        this.u = d.a.a.a.a(3269207748061102373L);
                    }
                }
            } else if (i3 == 2) {
                int i5 = f4858i;
                f4857h = i5;
                if (i5 == 69) {
                    this.r = true;
                    k(this.s.toString(), this.m, d.a.a.a.a(3269207675046658341L));
                    StringBuilder sb2 = this.s;
                    sb2.delete(0, sb2.length());
                    if (Objects.equals(j(this.m, d.a.a.a.a(3269208684363972901L)), d.a.a.a.a(3269208585579725093L))) {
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
                        this.u = d.a.a.a.a(3269208581284757797L);
                    } else if (o1.D0(i6, 0, 3) == 1 && o1.D0(i6, 0, 2) == 1) {
                        this.u = d.a.a.a.a(3269208521155215653L);
                    } else if (o1.D0(i6, 0, 1) == 1 && o1.D0(i6, 0, 2) != 1) {
                        this.u = d.a.a.a.a(3269208448140771621L);
                    } else if (o1.D0(i6, 0, 1) == 1 && o1.D0(i6, 0, 2) == 1) {
                        this.u = d.a.a.a.a(3269208396601164069L);
                    } else if (o1.D0(i6, 0, 0) == 1 && o1.D0(i6, 0, 2) != 1) {
                        this.u = d.a.a.a.a(3269208280637047077L);
                    } else if (o1.D0(i6, 0, 0) == 1 && o1.D0(i6, 0, 2) == 1) {
                        this.u = d.a.a.a.a(3269208254867243301L);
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
        File file = new File(this.m.getFilesDir(), d.a.a.a.a(3269207030801563941L));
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
        d.a.a.a.a(3269206949197185317L);
        if (fileInputStreamOpenFileInput != null) {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(fileInputStreamOpenFileInput));
            while (true) {
                try {
                    String line = bufferedReader.readLine();
                    if (line == null) {
                        break;
                    }
                    sb.append(line);
                    sb.append(d.a.a.a.a(3269206927722348837L));
                } catch (IOException e3) {
                    e3.printStackTrace();
                }
            }
        }
        return sb.toString();
    }

    public void k(String str, Context context, String str2) {
        try {
            String[] strArrSplit = str.split(d.a.a.a.a(3269207047981433125L));
            StringBuilder sb = new StringBuilder();
            for (int i2 = 0; i2 < strArrSplit.length; i2++) {
                if (strArrSplit[i2].length() > 8) {
                    if (j == 2) {
                        sb.append(strArrSplit[i2].substring(8));
                    } else {
                        sb.append(strArrSplit[i2].substring(8, strArrSplit[i2].length() - 2));
                    }
                    sb.append(d.a.a.a.a(3269207056571367717L));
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
        this.u = d.a.a.a.a(3269200622710358309L);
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
                String strReplace = line.substring(16).replace(d.a.a.a.a(3269206876182741285L), d.a.a.a.a(3269206884772675877L));
                if (line.charAt(8) == '0' && i3 != 0) {
                    sb.append('/');
                }
                sb.append(strReplace);
                i3++;
            } catch (IOException e2) {
                e2.printStackTrace();
            }
        }
        String[] strArrSplit = sb.toString().split(d.a.a.a.a(3269206880477708581L));
        StringBuilder sb2 = new StringBuilder();
        boolean z = false;
        for (int i4 = 0; i4 < strArrSplit.length; i4++) {
            f4856g = false;
            this.o = 0;
            while (!f4856g) {
                String str = d.a.a.a.a(3269206854707904805L) + strArrSplit[i4] + d.a.a.a.a(3269206807463264549L);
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
                    if (iArrI[4] == 84 && !Objects.equals(o1.A0(), d.a.a.a.a(3269206811758231845L))) {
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
                            upperCase = d.a.a.a.a(3269206790283395365L) + upperCase;
                        }
                        sb2.append(upperCase);
                    }
                    sb2.append(d.a.a.a.a(3269206798873329957L));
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
