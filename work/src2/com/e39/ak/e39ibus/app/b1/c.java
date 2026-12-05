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
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.util.ArrayList;
import java.util.Objects;

/* JADX INFO: compiled from: CodingDataLCM.java */
/* JADX INFO: loaded from: classes.dex */
public class c {
    public static boolean f4810a = false;
    public static int f4811b = -1;
    g A;
    e1 D;
    Context f4816g;
    f f4817h;
    ArrayList<String> j;
    final String f4812c = "LCM_CODING_DATA_BACKUP";
    final String f4813d = "LCM_LAST_CODING_DATA";
    public String f4814e = "";
    public int f4815f = 0;
    int f4818i = 1;
    public boolean k = false;
    public boolean l = false;
    public int m = 0;
    int n = 255;
    public int o = 0;
    public int p = 0;
    public boolean q = false;
    public boolean r = false;
    public boolean s = false;
    public boolean t = false;
    public boolean u = false;
    public boolean v = false;
    public int w = 0;
    int x = 0;
    int y = 0;
    StringBuilder z = new StringBuilder();
    boolean B = false;
    int C = 0;

    /* JADX INFO: compiled from: CodingDataLCM.java */
    class a implements DialogInterface.OnClickListener {
        a() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            c cVar = c.this;
            String strI = cVar.i(cVar.f4816g, "LCM_LAST_CODING_DATA");
            if (strI.length() <= 10) {
                c cVar2 = c.this;
                cVar2.a(cVar2.f4816g.getResources().getString(R.string.NoBackupData));
                return;
            }
            String str = "";
            for (String str2 : strI.split("/")) {
                if (str2.length() > 10) {
                    str = "3F00D009" + str2 + "00/";
                }
            }
            c cVar3 = c.this;
            cVar3.j(str, cVar3.f4816g, "LCM_CODING_DATA_BACKUP");
        }
    }

    /* JADX INFO: compiled from: CodingDataLCM.java */
    class b implements DialogInterface.OnClickListener {
        b() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }
    /* JADX INFO: compiled from: CodingDataLCM.java */
    class DialogInterfaceOnClickListenerC0096c implements DialogInterface.OnClickListener {
        DialogInterfaceOnClickListenerC0096c() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            c cVar = c.this;
            String strI = cVar.i(cVar.f4816g, "LCM_CODING_DATA_BACKUP");
            String str = "";
            if (Objects.equals(strI, "")) {
                c cVar2 = c.this;
                cVar2.a(cVar2.f4816g.getResources().getString(R.string.NoBackupData));
                return;
            }
            try {
                if (strI.length() <= 10) {
                    c cVar3 = c.this;
                    cVar3.a(cVar3.f4816g.getResources().getString(R.string.NoBackupData));
                    return;
                }
                for (String str2 : strI.split("/")) {
                    if (str2.length() > 10) {
                        str = "3F00D009" + str2 + "00/";
                    }
                }
                c cVar4 = c.this;
                cVar4.j(str, cVar4.f4816g, "LCM_LAST_CODING_DATA");
                c cVar5 = c.this;
                cVar5.B = true;
                cVar5.l();
            } catch (StringIndexOutOfBoundsException e2) {
                e2.printStackTrace();
                c cVar6 = c.this;
                cVar6.a(cVar6.f4816g.getResources().getString(R.string.Write_Coding_data_error));
            }
        }
    }

    /* JADX INFO: compiled from: CodingDataLCM.java */
    class d implements DialogInterface.OnClickListener {
        d() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: CodingDataLCM.java */
    public static class e {
        public static int f4823a;
        public static int f4824b;
        public static int f4825c;
        public static int f4826d;
        public static int f4827e;
        public static int f4828f;
        public static int f4829g;
        public static int f4830h;
        public static int f4831i;

        static int a() {
            return f4831i;
        }

        public static int b() {
            return f4824b + f4823a + f4827e + f4828f + f4830h + f4825c + f4826d + f4829g;
        }

        public static boolean c(int i2) {
            if (i2 - 128 < 0 || i2 > 255) {
                f4829g = 0;
            } else {
                f4829g = 128;
            }
            int i3 = i2 - f4829g;
            if (i3 - 64 >= 0) {
                f4827e = 64;
            } else {
                f4827e = 0;
            }
            int i4 = i3 - f4827e;
            if (i4 - 32 >= 0) {
                f4826d = 32;
            } else {
                f4826d = 0;
            }
            int i5 = i4 - f4826d;
            if (i5 - 16 >= 0) {
                f4830h = 16;
            } else {
                f4830h = 0;
            }
            int i6 = i5 - f4830h;
            if (i6 - 8 >= 0) {
                f4825c = 8;
            } else {
                f4825c = 0;
            }
            int i7 = i6 - f4825c;
            if (i7 - 4 >= 0) {
                f4823a = 4;
            } else {
                f4823a = 0;
            }
            int i8 = i7 - f4823a;
            if (i8 - 2 >= 0) {
                f4824b = 2;
            } else {
                f4824b = 0;
            }
            int i9 = i8 - f4824b;
            if (i9 - 1 >= 0) {
                f4828f = 1;
            } else {
                f4828f = 0;
            }
            return i9 - f4828f == 0;
        }

        public static void d(int i2) {
            f4831i = i2;
        }
    }

    /* JADX INFO: compiled from: CodingDataLCM.java */
    public class f extends Thread {
        public f() {
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            super.run();
            c cVar = c.this;
            cVar.C = 0;
            if (cVar.f4815f < 49) {
                cVar.f4818i = 0;
            } else {
                cVar.f4818i = 2;
            }
            int i2 = cVar.f4818i;
            long jCurrentTimeMillis = System.currentTimeMillis();
            UsbService.w(c.this.h(i2), false);
            while (c1.c0) {
                if (150 + jCurrentTimeMillis < System.currentTimeMillis()) {
                    UsbService.w(c.this.h(i2), false);
                    jCurrentTimeMillis = System.currentTimeMillis();
                    c.this.C++;
                }
                if (!c1.c0) {
                    break;
                }
                c cVar2 = c.this;
                if (cVar2.C == 10) {
                    cVar2.a(cVar2.f4816g.getString(R.string.Read_Coding_data_timeout));
                    c.this.C = 0;
                    break;
                }
            }
            c1.c0 = false;
        }
    }

    /* JADX INFO: compiled from: CodingDataLCM.java */
    public class g extends Thread {
        public g() {
        }
        /*  JADX ERROR: UnsupportedOperationException in pass: RegionMakerVisitor
            java.lang.UnsupportedOperationException
            	at java.base/java.util.Collections$UnmodifiableCollection.add(Collections.java:1093)
            	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker$1.leaveRegion(SwitchRegionMaker.java:419)
            	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:91)
            	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverse(DepthRegionTraversal.java:31)
            	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.insertBreaksForCase(SwitchRegionMaker.java:399)
            	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.insertBreaks(SwitchRegionMaker.java:89)
            	at jadx.core.dex.visitors.regions.PostProcessRegions.leaveRegion(PostProcessRegions.java:31)
            	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:91)
            	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverse(DepthRegionTraversal.java:27)
            	at jadx.core.dex.visitors.regions.PostProcessRegions.process(PostProcessRegions.java:21)
            	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:31)
            */
        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            /*
                Method dump skipped, instruction units count: 1042
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: com.e39.ak.e39ibus.app.b1.c.g.run():void");
        }
    }

    public c(Context context) {
        this.f4816g = context;
        this.D = new e1(this.f4816g);
    }

    public void a(String str) {
        this.D.c(str);
    }

    void b() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this.f4816g);
        builder.setTitle(this.f4816g.getResources().getString(R.string.BackupCodingData));
        builder.setMessage(this.f4816g.getResources().getString(R.string.BackupCodingData_text));
        builder.setPositiveButton(this.f4816g.getResources().getString(R.string.updateyes), new a());
        builder.setNegativeButton(this.f4816g.getResources().getString(R.string.updateno), new b());
        builder.show();
    }

    public void c() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this.f4816g);
        builder.setTitle(this.f4816g.getResources().getString(R.string.ResetCodingData));
        builder.setMessage(this.f4816g.getResources().getString(R.string.ResetCodingData_text));
        builder.setPositiveButton(this.f4816g.getResources().getString(R.string.updateyes), new DialogInterfaceOnClickListenerC0096c());
        builder.setNegativeButton(this.f4816g.getResources().getString(R.string.updateno), new d());
        builder.show();
    }
    /*  JADX ERROR: UnsupportedOperationException in pass: RegionMakerVisitor
        java.lang.UnsupportedOperationException
        	at java.base/java.util.Collections$UnmodifiableCollection.add(Collections.java:1093)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker$1.leaveRegion(SwitchRegionMaker.java:419)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:91)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverse(DepthRegionTraversal.java:31)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.insertBreaksForCase(SwitchRegionMaker.java:399)
        	at jadx.core.dex.visitors.regions.maker.SwitchRegionMaker.insertBreaks(SwitchRegionMaker.java:89)
        	at jadx.core.dex.visitors.regions.PostProcessRegions.leaveRegion(PostProcessRegions.java:31)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:91)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverse(DepthRegionTraversal.java:27)
        	at jadx.core.dex.visitors.regions.PostProcessRegions.process(PostProcessRegions.java:21)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:31)
        */
    void d(int[] r20, boolean r21) {
        /*
            Method dump skipped, instruction units count: 744
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.e39.ak.e39ibus.app.b1.c.d(int[], boolean):void");
    }

    public void e() {
        File file = new File(this.f4816g.getFilesDir(), "LCM_CODING_DATA_BACKUP");
        if (!file.exists()) {
            a(this.f4816g.getString(R.string.NoBackupData));
        } else {
            file.delete();
            a(this.f4816g.getString(R.string.Delete_Coding_Backup));
        }
    }

    public void f(int[] iArr) {
        if (iArr[4] == 0 || iArr[4] == 2) {
            d(iArr, false);
        }
        this.j = new ArrayList<>();
    }

    public void g() {
        int[] iArrI = o1.i("3F00D009" + i(this.f4816g, "LCM_LAST_CODING_DATA").split("/")[0] + "00");
        if (this.f4815f >= 49) {
            iArrI[4] = 2;
        } else {
            iArrI[4] = 0;
        }
        d(iArrI, true);
        this.k = false;
        this.q = false;
        this.s = false;
        this.t = false;
        this.r = false;
        this.p = 64;
        this.o = 78;
        this.m = 0;
        l();
    }

    int[] h(int i2) {
        return o1.l0(new int[]{63, 4, 208, 8, i2, 0});
    }

    public String i(Context context, String str) {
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

    public void j(String str, Context context, String str2) {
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
            a(this.f4816g.getString(R.string.ExportFailed));
        }
    }

    public void k() {
        this.k = false;
        this.l = false;
        this.m = 0;
        this.n = 0;
        this.o = 0;
        this.p = 0;
        this.q = false;
        this.r = false;
        this.s = false;
        this.t = false;
        this.u = false;
        this.v = false;
        this.w = 0;
        this.x = 0;
        f4811b = -1;
        f fVar = new f();
        this.f4817h = fVar;
        c1.c0 = true;
        fVar.start();
    }

    public void l() {
        System.out.println("writeLCM");
        g gVar = new g();
        this.A = gVar;
        gVar.start();
    }
}
