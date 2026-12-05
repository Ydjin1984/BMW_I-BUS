package com.e39.ak.e39ibus.app.b1;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.UsbService;
import com.e39.ak.e39ibus.app.c1;
import com.e39.ak.e39ibus.app.e1;
import com.e39.ak.e39ibus.app.o1;
import java.io.BufferedReader;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Objects;

/* JADX INFO: compiled from: CodingDataGM.java */
/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static boolean f4798a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    static int f4799b = -1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    Context f4802e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    c f4803f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    d f4804g;
    e1 y1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final String f4800c = "GM_CODING_DATA_BACKUP";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final String f4801d = "GM_LAST_CODING_DATA";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    int f4805h = 1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f4806i = "";
    public int j = 0;
    boolean k = false;
    boolean l = false;
    boolean m = false;
    boolean n = false;
    boolean o = false;
    boolean p = false;
    boolean q = false;
    boolean r = false;
    boolean s = false;
    boolean t = false;
    boolean u = false;
    boolean v = false;
    boolean w = false;
    boolean x = false;
    boolean y = false;
    boolean z = false;
    boolean A = false;
    boolean B = false;
    boolean C = false;
    boolean D = false;
    boolean E = false;
    boolean F = false;
    int G = 0;
    boolean H = false;
    boolean I = false;
    boolean J = false;
    boolean K = false;
    boolean L = false;
    boolean M = false;
    boolean N = false;
    boolean O = false;
    boolean P = false;
    boolean Q = false;
    boolean R = false;
    boolean S = false;
    boolean T = false;
    boolean U = false;
    boolean V = false;
    boolean W = false;
    boolean X = false;
    boolean Y = false;
    boolean Z = false;
    boolean a0 = false;
    boolean b0 = false;
    boolean c0 = false;
    boolean d0 = false;
    boolean e0 = false;
    boolean f0 = false;
    boolean g0 = false;
    boolean h0 = false;
    boolean i0 = false;
    boolean j0 = false;
    boolean k0 = false;
    boolean l0 = false;
    boolean m0 = false;
    boolean n0 = false;
    boolean o0 = false;
    boolean p0 = false;
    boolean q0 = false;
    int r0 = 0;
    boolean s0 = false;
    boolean t0 = false;
    boolean u0 = false;
    boolean v0 = false;
    boolean w0 = false;
    boolean x0 = false;
    boolean y0 = false;
    boolean z0 = false;
    boolean A0 = false;
    boolean B0 = false;
    boolean C0 = false;
    boolean D0 = false;
    boolean E0 = false;
    boolean F0 = false;
    boolean G0 = false;
    boolean H0 = false;
    boolean I0 = false;
    boolean J0 = false;
    boolean K0 = false;
    boolean L0 = false;
    boolean M0 = false;
    boolean N0 = false;
    boolean O0 = false;
    boolean P0 = false;
    boolean Q0 = false;
    int R0 = 3;
    int S0 = 128;
    boolean T0 = false;
    boolean U0 = false;
    boolean V0 = false;
    boolean W0 = false;
    boolean X0 = false;
    boolean Y0 = false;
    boolean Z0 = false;
    boolean a1 = false;
    boolean b1 = false;
    boolean c1 = false;
    boolean d1 = false;
    boolean e1 = false;
    boolean f1 = false;
    boolean g1 = false;
    boolean h1 = false;
    int i1 = 0;
    int j1 = 255;
    int k1 = 0;
    int l1 = 0;
    boolean m1 = false;
    boolean n1 = false;
    boolean o1 = false;
    boolean p1 = false;
    boolean q1 = false;
    boolean r1 = false;
    int s1 = 0;
    int t1 = 0;
    int u1 = 0;
    StringBuilder v1 = new StringBuilder();
    boolean w1 = false;
    int x1 = 0;

    /* JADX INFO: compiled from: CodingDataGM.java */
    class a implements DialogInterface.OnClickListener {
        a() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            b bVar = b.this;
            String strF = bVar.f(bVar.f4802e, "GM_LAST_CODING_DATA");
            if (strF.length() <= 10) {
                b bVar2 = b.this;
                bVar2.a(bVar2.f4802e.getResources().getString(R.string.NoBackupData));
                return;
            }
            String str = "";
            for (String str2 : strF.split("/")) {
                if (str2.length() > 10) {
                    str = "3F000009" + str2 + "00/";
                }
            }
            b bVar3 = b.this;
            bVar3.g(str, bVar3.f4802e, "GM_CODING_DATA_BACKUP");
        }
    }

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.b1.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: CodingDataGM.java */
    class DialogInterfaceOnClickListenerC0095b implements DialogInterface.OnClickListener {
        DialogInterfaceOnClickListenerC0095b() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: CodingDataGM.java */
    public class c extends Thread {
        public c() {
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            super.run();
            b bVar = b.this;
            bVar.x1 = 0;
            bVar.f4805h = 0;
            long jCurrentTimeMillis = System.currentTimeMillis();
            UsbService.w(b.this.e(0), false);
            while (c1.d0) {
                if (150 + jCurrentTimeMillis < System.currentTimeMillis()) {
                    UsbService.w(b.this.e(0), false);
                    jCurrentTimeMillis = System.currentTimeMillis();
                    b.this.x1++;
                }
                if (!c1.d0) {
                    break;
                }
                b bVar2 = b.this;
                if (bVar2.x1 == 10) {
                    bVar2.a(bVar2.f4802e.getString(R.string.Read_Coding_data_timeout));
                    b.this.x1 = 0;
                    break;
                }
            }
            c1.d0 = false;
        }
    }

    public b(Context context) {
        this.f4802e = context;
        this.y1 = new e1(this.f4802e);
    }

    public void a(String str) {
        this.y1.c(str);
    }

    void b() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this.f4802e);
        builder.setTitle(this.f4802e.getResources().getString(R.string.BackupCodingData));
        builder.setMessage(this.f4802e.getResources().getString(R.string.BackupCodingData_text));
        builder.setPositiveButton(this.f4802e.getResources().getString(R.string.updateyes), new a());
        builder.setNegativeButton(this.f4802e.getResources().getString(R.string.updateno), new DialogInterfaceOnClickListenerC0095b());
        builder.show();
    }

    d c(int[] iArr) {
        try {
            Arrays.copyOfRange(iArr, 4, iArr.length - 1);
            if (f4799b < 0) {
                String str = "";
                for (int i2 : iArr) {
                    String hexString = Integer.toHexString(i2);
                    if (hexString.length() == 1) {
                        hexString = "0" + hexString;
                    }
                    str = str + hexString.toUpperCase();
                }
                this.v1.append(str);
            }
            f4799b = 0;
            this.f4804g = new d(this.f4806i, this.j, this.f4802e);
            if (this.f4806i.contains("GM")) {
                ArrayList<com.e39.ak.e39ibus.app.b1.a> arrayList = this.f4804g.f4835b;
            }
            int i3 = this.j;
            if (i3 >= 0 && i3 <= 10) {
                g(this.v1.toString(), this.f4802e, "GM_LAST_CODING_DATA");
                StringBuilder sb = this.v1;
                sb.delete(0, sb.length());
                f4799b = -1;
                if (Objects.equals(f(this.f4802e, "GM_CODING_DATA_BACKUP"), "")) {
                    b();
                }
            }
            return this.f4804g;
        } catch (ArrayIndexOutOfBoundsException e2) {
            e2.printStackTrace();
            return null;
        }
    }

    public d d(int[] iArr) {
        return c(iArr);
    }

    int[] e(int i2) {
        return o1.l0(new int[]{63, 4, 0, 8, i2, 0});
    }

    public String f(Context context, String str) {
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

    public void g(String str, Context context, String str2) {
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
            a(this.f4802e.getString(R.string.ExportFailed));
        }
    }

    public void h() {
        this.g1 = false;
        this.h1 = false;
        this.i1 = 0;
        this.j1 = 0;
        this.k1 = 0;
        this.l1 = 0;
        this.m1 = false;
        this.n1 = false;
        this.o1 = false;
        this.p1 = false;
        this.q1 = false;
        this.r1 = false;
        this.s1 = 0;
        this.t1 = 0;
        f4799b = -1;
        c cVar = new c();
        this.f4803f = cVar;
        c1.d0 = true;
        cVar.start();
    }
}
