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

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static boolean f4810a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static int f4811b = -1;
    g A;
    e1 D;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    Context f4816g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    f f4817h;
    ArrayList<String> j;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final String f4812c = "LCM_CODING_DATA_BACKUP";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final String f4813d = "LCM_LAST_CODING_DATA";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f4814e = "";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f4815f = 0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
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

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.b1.c$c, reason: collision with other inner class name */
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

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static int f4823a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static int f4824b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static int f4825c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static int f4826d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static int f4827e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static int f4828f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public static int f4829g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public static int f4830h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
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

        /* JADX WARN: Code duplicated, block: B:108:0x027e A[Catch: ArrayIndexOutOfBoundsException -> 0x03da, TryCatch #0 {ArrayIndexOutOfBoundsException -> 0x03da, blocks: (B:12:0x008c, B:13:0x0092, B:14:0x0095, B:16:0x009a, B:18:0x009e, B:20:0x00aa, B:22:0x00ae, B:24:0x00ba, B:26:0x00c4, B:28:0x00d0, B:30:0x00d4, B:32:0x00e0, B:34:0x00e4, B:36:0x00f0, B:38:0x0122, B:40:0x012e, B:42:0x0134, B:44:0x0141, B:46:0x0145, B:47:0x014c, B:43:0x013b, B:39:0x0128, B:35:0x00ea, B:31:0x00da, B:27:0x00ca, B:23:0x00b4, B:19:0x00a4, B:48:0x0154, B:50:0x0158, B:52:0x0164, B:54:0x0168, B:56:0x0174, B:58:0x017e, B:60:0x018a, B:62:0x018e, B:64:0x019a, B:66:0x019e, B:68:0x01aa, B:67:0x01a4, B:63:0x0194, B:59:0x0184, B:55:0x016e, B:51:0x015e, B:69:0x01d8, B:71:0x01dc, B:73:0x01e8, B:75:0x01ec, B:76:0x01f3, B:72:0x01e2, B:77:0x01fb, B:79:0x01ff, B:80:0x0206, B:81:0x020e, B:85:0x021a, B:89:0x0224, B:91:0x0229, B:93:0x022d, B:95:0x0239, B:97:0x023d, B:99:0x024a, B:101:0x024e, B:103:0x025a, B:105:0x025e, B:107:0x026a, B:106:0x0264, B:102:0x0254, B:98:0x0244, B:94:0x0234, B:108:0x027e, B:110:0x0282, B:112:0x028e, B:114:0x0292, B:116:0x029f, B:118:0x02a3, B:120:0x02af, B:122:0x02b3, B:124:0x02bf, B:126:0x02d5, B:127:0x02dd, B:123:0x02b9, B:119:0x02a9, B:115:0x0299, B:111:0x0289, B:130:0x02e9, B:132:0x02ed, B:134:0x02f1, B:136:0x02fd, B:138:0x0303, B:140:0x031a, B:142:0x031e, B:144:0x032a, B:146:0x032e, B:148:0x0347, B:150:0x034b, B:152:0x0357, B:154:0x0361, B:155:0x0363, B:157:0x0367, B:158:0x036b, B:160:0x036f, B:161:0x0371, B:151:0x0351, B:147:0x033b, B:143:0x0324, B:139:0x030e, B:135:0x02f7, B:162:0x0385, B:166:0x0393, B:171:0x039c, B:173:0x03a5, B:179:0x03bd, B:181:0x03c1, B:177:0x03b9, B:170:0x0399), top: B:193:0x008c, inners: #1 }] */
        /* JADX WARN: Code duplicated, block: B:110:0x0282 A[Catch: ArrayIndexOutOfBoundsException -> 0x03da, TryCatch #0 {ArrayIndexOutOfBoundsException -> 0x03da, blocks: (B:12:0x008c, B:13:0x0092, B:14:0x0095, B:16:0x009a, B:18:0x009e, B:20:0x00aa, B:22:0x00ae, B:24:0x00ba, B:26:0x00c4, B:28:0x00d0, B:30:0x00d4, B:32:0x00e0, B:34:0x00e4, B:36:0x00f0, B:38:0x0122, B:40:0x012e, B:42:0x0134, B:44:0x0141, B:46:0x0145, B:47:0x014c, B:43:0x013b, B:39:0x0128, B:35:0x00ea, B:31:0x00da, B:27:0x00ca, B:23:0x00b4, B:19:0x00a4, B:48:0x0154, B:50:0x0158, B:52:0x0164, B:54:0x0168, B:56:0x0174, B:58:0x017e, B:60:0x018a, B:62:0x018e, B:64:0x019a, B:66:0x019e, B:68:0x01aa, B:67:0x01a4, B:63:0x0194, B:59:0x0184, B:55:0x016e, B:51:0x015e, B:69:0x01d8, B:71:0x01dc, B:73:0x01e8, B:75:0x01ec, B:76:0x01f3, B:72:0x01e2, B:77:0x01fb, B:79:0x01ff, B:80:0x0206, B:81:0x020e, B:85:0x021a, B:89:0x0224, B:91:0x0229, B:93:0x022d, B:95:0x0239, B:97:0x023d, B:99:0x024a, B:101:0x024e, B:103:0x025a, B:105:0x025e, B:107:0x026a, B:106:0x0264, B:102:0x0254, B:98:0x0244, B:94:0x0234, B:108:0x027e, B:110:0x0282, B:112:0x028e, B:114:0x0292, B:116:0x029f, B:118:0x02a3, B:120:0x02af, B:122:0x02b3, B:124:0x02bf, B:126:0x02d5, B:127:0x02dd, B:123:0x02b9, B:119:0x02a9, B:115:0x0299, B:111:0x0289, B:130:0x02e9, B:132:0x02ed, B:134:0x02f1, B:136:0x02fd, B:138:0x0303, B:140:0x031a, B:142:0x031e, B:144:0x032a, B:146:0x032e, B:148:0x0347, B:150:0x034b, B:152:0x0357, B:154:0x0361, B:155:0x0363, B:157:0x0367, B:158:0x036b, B:160:0x036f, B:161:0x0371, B:151:0x0351, B:147:0x033b, B:143:0x0324, B:139:0x030e, B:135:0x02f7, B:162:0x0385, B:166:0x0393, B:171:0x039c, B:173:0x03a5, B:179:0x03bd, B:181:0x03c1, B:177:0x03b9, B:170:0x0399), top: B:193:0x008c, inners: #1 }] */
        /* JADX WARN: Code duplicated, block: B:111:0x0289 A[Catch: ArrayIndexOutOfBoundsException -> 0x03da, TryCatch #0 {ArrayIndexOutOfBoundsException -> 0x03da, blocks: (B:12:0x008c, B:13:0x0092, B:14:0x0095, B:16:0x009a, B:18:0x009e, B:20:0x00aa, B:22:0x00ae, B:24:0x00ba, B:26:0x00c4, B:28:0x00d0, B:30:0x00d4, B:32:0x00e0, B:34:0x00e4, B:36:0x00f0, B:38:0x0122, B:40:0x012e, B:42:0x0134, B:44:0x0141, B:46:0x0145, B:47:0x014c, B:43:0x013b, B:39:0x0128, B:35:0x00ea, B:31:0x00da, B:27:0x00ca, B:23:0x00b4, B:19:0x00a4, B:48:0x0154, B:50:0x0158, B:52:0x0164, B:54:0x0168, B:56:0x0174, B:58:0x017e, B:60:0x018a, B:62:0x018e, B:64:0x019a, B:66:0x019e, B:68:0x01aa, B:67:0x01a4, B:63:0x0194, B:59:0x0184, B:55:0x016e, B:51:0x015e, B:69:0x01d8, B:71:0x01dc, B:73:0x01e8, B:75:0x01ec, B:76:0x01f3, B:72:0x01e2, B:77:0x01fb, B:79:0x01ff, B:80:0x0206, B:81:0x020e, B:85:0x021a, B:89:0x0224, B:91:0x0229, B:93:0x022d, B:95:0x0239, B:97:0x023d, B:99:0x024a, B:101:0x024e, B:103:0x025a, B:105:0x025e, B:107:0x026a, B:106:0x0264, B:102:0x0254, B:98:0x0244, B:94:0x0234, B:108:0x027e, B:110:0x0282, B:112:0x028e, B:114:0x0292, B:116:0x029f, B:118:0x02a3, B:120:0x02af, B:122:0x02b3, B:124:0x02bf, B:126:0x02d5, B:127:0x02dd, B:123:0x02b9, B:119:0x02a9, B:115:0x0299, B:111:0x0289, B:130:0x02e9, B:132:0x02ed, B:134:0x02f1, B:136:0x02fd, B:138:0x0303, B:140:0x031a, B:142:0x031e, B:144:0x032a, B:146:0x032e, B:148:0x0347, B:150:0x034b, B:152:0x0357, B:154:0x0361, B:155:0x0363, B:157:0x0367, B:158:0x036b, B:160:0x036f, B:161:0x0371, B:151:0x0351, B:147:0x033b, B:143:0x0324, B:139:0x030e, B:135:0x02f7, B:162:0x0385, B:166:0x0393, B:171:0x039c, B:173:0x03a5, B:179:0x03bd, B:181:0x03c1, B:177:0x03b9, B:170:0x0399), top: B:193:0x008c, inners: #1 }] */
        /* JADX WARN: Code duplicated, block: B:114:0x0292 A[Catch: ArrayIndexOutOfBoundsException -> 0x03da, TryCatch #0 {ArrayIndexOutOfBoundsException -> 0x03da, blocks: (B:12:0x008c, B:13:0x0092, B:14:0x0095, B:16:0x009a, B:18:0x009e, B:20:0x00aa, B:22:0x00ae, B:24:0x00ba, B:26:0x00c4, B:28:0x00d0, B:30:0x00d4, B:32:0x00e0, B:34:0x00e4, B:36:0x00f0, B:38:0x0122, B:40:0x012e, B:42:0x0134, B:44:0x0141, B:46:0x0145, B:47:0x014c, B:43:0x013b, B:39:0x0128, B:35:0x00ea, B:31:0x00da, B:27:0x00ca, B:23:0x00b4, B:19:0x00a4, B:48:0x0154, B:50:0x0158, B:52:0x0164, B:54:0x0168, B:56:0x0174, B:58:0x017e, B:60:0x018a, B:62:0x018e, B:64:0x019a, B:66:0x019e, B:68:0x01aa, B:67:0x01a4, B:63:0x0194, B:59:0x0184, B:55:0x016e, B:51:0x015e, B:69:0x01d8, B:71:0x01dc, B:73:0x01e8, B:75:0x01ec, B:76:0x01f3, B:72:0x01e2, B:77:0x01fb, B:79:0x01ff, B:80:0x0206, B:81:0x020e, B:85:0x021a, B:89:0x0224, B:91:0x0229, B:93:0x022d, B:95:0x0239, B:97:0x023d, B:99:0x024a, B:101:0x024e, B:103:0x025a, B:105:0x025e, B:107:0x026a, B:106:0x0264, B:102:0x0254, B:98:0x0244, B:94:0x0234, B:108:0x027e, B:110:0x0282, B:112:0x028e, B:114:0x0292, B:116:0x029f, B:118:0x02a3, B:120:0x02af, B:122:0x02b3, B:124:0x02bf, B:126:0x02d5, B:127:0x02dd, B:123:0x02b9, B:119:0x02a9, B:115:0x0299, B:111:0x0289, B:130:0x02e9, B:132:0x02ed, B:134:0x02f1, B:136:0x02fd, B:138:0x0303, B:140:0x031a, B:142:0x031e, B:144:0x032a, B:146:0x032e, B:148:0x0347, B:150:0x034b, B:152:0x0357, B:154:0x0361, B:155:0x0363, B:157:0x0367, B:158:0x036b, B:160:0x036f, B:161:0x0371, B:151:0x0351, B:147:0x033b, B:143:0x0324, B:139:0x030e, B:135:0x02f7, B:162:0x0385, B:166:0x0393, B:171:0x039c, B:173:0x03a5, B:179:0x03bd, B:181:0x03c1, B:177:0x03b9, B:170:0x0399), top: B:193:0x008c, inners: #1 }] */
        /* JADX WARN: Code duplicated, block: B:115:0x0299 A[Catch: ArrayIndexOutOfBoundsException -> 0x03da, TryCatch #0 {ArrayIndexOutOfBoundsException -> 0x03da, blocks: (B:12:0x008c, B:13:0x0092, B:14:0x0095, B:16:0x009a, B:18:0x009e, B:20:0x00aa, B:22:0x00ae, B:24:0x00ba, B:26:0x00c4, B:28:0x00d0, B:30:0x00d4, B:32:0x00e0, B:34:0x00e4, B:36:0x00f0, B:38:0x0122, B:40:0x012e, B:42:0x0134, B:44:0x0141, B:46:0x0145, B:47:0x014c, B:43:0x013b, B:39:0x0128, B:35:0x00ea, B:31:0x00da, B:27:0x00ca, B:23:0x00b4, B:19:0x00a4, B:48:0x0154, B:50:0x0158, B:52:0x0164, B:54:0x0168, B:56:0x0174, B:58:0x017e, B:60:0x018a, B:62:0x018e, B:64:0x019a, B:66:0x019e, B:68:0x01aa, B:67:0x01a4, B:63:0x0194, B:59:0x0184, B:55:0x016e, B:51:0x015e, B:69:0x01d8, B:71:0x01dc, B:73:0x01e8, B:75:0x01ec, B:76:0x01f3, B:72:0x01e2, B:77:0x01fb, B:79:0x01ff, B:80:0x0206, B:81:0x020e, B:85:0x021a, B:89:0x0224, B:91:0x0229, B:93:0x022d, B:95:0x0239, B:97:0x023d, B:99:0x024a, B:101:0x024e, B:103:0x025a, B:105:0x025e, B:107:0x026a, B:106:0x0264, B:102:0x0254, B:98:0x0244, B:94:0x0234, B:108:0x027e, B:110:0x0282, B:112:0x028e, B:114:0x0292, B:116:0x029f, B:118:0x02a3, B:120:0x02af, B:122:0x02b3, B:124:0x02bf, B:126:0x02d5, B:127:0x02dd, B:123:0x02b9, B:119:0x02a9, B:115:0x0299, B:111:0x0289, B:130:0x02e9, B:132:0x02ed, B:134:0x02f1, B:136:0x02fd, B:138:0x0303, B:140:0x031a, B:142:0x031e, B:144:0x032a, B:146:0x032e, B:148:0x0347, B:150:0x034b, B:152:0x0357, B:154:0x0361, B:155:0x0363, B:157:0x0367, B:158:0x036b, B:160:0x036f, B:161:0x0371, B:151:0x0351, B:147:0x033b, B:143:0x0324, B:139:0x030e, B:135:0x02f7, B:162:0x0385, B:166:0x0393, B:171:0x039c, B:173:0x03a5, B:179:0x03bd, B:181:0x03c1, B:177:0x03b9, B:170:0x0399), top: B:193:0x008c, inners: #1 }] */
        /* JADX WARN: Code duplicated, block: B:118:0x02a3 A[Catch: ArrayIndexOutOfBoundsException -> 0x03da, TryCatch #0 {ArrayIndexOutOfBoundsException -> 0x03da, blocks: (B:12:0x008c, B:13:0x0092, B:14:0x0095, B:16:0x009a, B:18:0x009e, B:20:0x00aa, B:22:0x00ae, B:24:0x00ba, B:26:0x00c4, B:28:0x00d0, B:30:0x00d4, B:32:0x00e0, B:34:0x00e4, B:36:0x00f0, B:38:0x0122, B:40:0x012e, B:42:0x0134, B:44:0x0141, B:46:0x0145, B:47:0x014c, B:43:0x013b, B:39:0x0128, B:35:0x00ea, B:31:0x00da, B:27:0x00ca, B:23:0x00b4, B:19:0x00a4, B:48:0x0154, B:50:0x0158, B:52:0x0164, B:54:0x0168, B:56:0x0174, B:58:0x017e, B:60:0x018a, B:62:0x018e, B:64:0x019a, B:66:0x019e, B:68:0x01aa, B:67:0x01a4, B:63:0x0194, B:59:0x0184, B:55:0x016e, B:51:0x015e, B:69:0x01d8, B:71:0x01dc, B:73:0x01e8, B:75:0x01ec, B:76:0x01f3, B:72:0x01e2, B:77:0x01fb, B:79:0x01ff, B:80:0x0206, B:81:0x020e, B:85:0x021a, B:89:0x0224, B:91:0x0229, B:93:0x022d, B:95:0x0239, B:97:0x023d, B:99:0x024a, B:101:0x024e, B:103:0x025a, B:105:0x025e, B:107:0x026a, B:106:0x0264, B:102:0x0254, B:98:0x0244, B:94:0x0234, B:108:0x027e, B:110:0x0282, B:112:0x028e, B:114:0x0292, B:116:0x029f, B:118:0x02a3, B:120:0x02af, B:122:0x02b3, B:124:0x02bf, B:126:0x02d5, B:127:0x02dd, B:123:0x02b9, B:119:0x02a9, B:115:0x0299, B:111:0x0289, B:130:0x02e9, B:132:0x02ed, B:134:0x02f1, B:136:0x02fd, B:138:0x0303, B:140:0x031a, B:142:0x031e, B:144:0x032a, B:146:0x032e, B:148:0x0347, B:150:0x034b, B:152:0x0357, B:154:0x0361, B:155:0x0363, B:157:0x0367, B:158:0x036b, B:160:0x036f, B:161:0x0371, B:151:0x0351, B:147:0x033b, B:143:0x0324, B:139:0x030e, B:135:0x02f7, B:162:0x0385, B:166:0x0393, B:171:0x039c, B:173:0x03a5, B:179:0x03bd, B:181:0x03c1, B:177:0x03b9, B:170:0x0399), top: B:193:0x008c, inners: #1 }] */
        /* JADX WARN: Code duplicated, block: B:119:0x02a9 A[Catch: ArrayIndexOutOfBoundsException -> 0x03da, TryCatch #0 {ArrayIndexOutOfBoundsException -> 0x03da, blocks: (B:12:0x008c, B:13:0x0092, B:14:0x0095, B:16:0x009a, B:18:0x009e, B:20:0x00aa, B:22:0x00ae, B:24:0x00ba, B:26:0x00c4, B:28:0x00d0, B:30:0x00d4, B:32:0x00e0, B:34:0x00e4, B:36:0x00f0, B:38:0x0122, B:40:0x012e, B:42:0x0134, B:44:0x0141, B:46:0x0145, B:47:0x014c, B:43:0x013b, B:39:0x0128, B:35:0x00ea, B:31:0x00da, B:27:0x00ca, B:23:0x00b4, B:19:0x00a4, B:48:0x0154, B:50:0x0158, B:52:0x0164, B:54:0x0168, B:56:0x0174, B:58:0x017e, B:60:0x018a, B:62:0x018e, B:64:0x019a, B:66:0x019e, B:68:0x01aa, B:67:0x01a4, B:63:0x0194, B:59:0x0184, B:55:0x016e, B:51:0x015e, B:69:0x01d8, B:71:0x01dc, B:73:0x01e8, B:75:0x01ec, B:76:0x01f3, B:72:0x01e2, B:77:0x01fb, B:79:0x01ff, B:80:0x0206, B:81:0x020e, B:85:0x021a, B:89:0x0224, B:91:0x0229, B:93:0x022d, B:95:0x0239, B:97:0x023d, B:99:0x024a, B:101:0x024e, B:103:0x025a, B:105:0x025e, B:107:0x026a, B:106:0x0264, B:102:0x0254, B:98:0x0244, B:94:0x0234, B:108:0x027e, B:110:0x0282, B:112:0x028e, B:114:0x0292, B:116:0x029f, B:118:0x02a3, B:120:0x02af, B:122:0x02b3, B:124:0x02bf, B:126:0x02d5, B:127:0x02dd, B:123:0x02b9, B:119:0x02a9, B:115:0x0299, B:111:0x0289, B:130:0x02e9, B:132:0x02ed, B:134:0x02f1, B:136:0x02fd, B:138:0x0303, B:140:0x031a, B:142:0x031e, B:144:0x032a, B:146:0x032e, B:148:0x0347, B:150:0x034b, B:152:0x0357, B:154:0x0361, B:155:0x0363, B:157:0x0367, B:158:0x036b, B:160:0x036f, B:161:0x0371, B:151:0x0351, B:147:0x033b, B:143:0x0324, B:139:0x030e, B:135:0x02f7, B:162:0x0385, B:166:0x0393, B:171:0x039c, B:173:0x03a5, B:179:0x03bd, B:181:0x03c1, B:177:0x03b9, B:170:0x0399), top: B:193:0x008c, inners: #1 }] */
        /* JADX WARN: Code duplicated, block: B:122:0x02b3 A[Catch: ArrayIndexOutOfBoundsException -> 0x03da, TryCatch #0 {ArrayIndexOutOfBoundsException -> 0x03da, blocks: (B:12:0x008c, B:13:0x0092, B:14:0x0095, B:16:0x009a, B:18:0x009e, B:20:0x00aa, B:22:0x00ae, B:24:0x00ba, B:26:0x00c4, B:28:0x00d0, B:30:0x00d4, B:32:0x00e0, B:34:0x00e4, B:36:0x00f0, B:38:0x0122, B:40:0x012e, B:42:0x0134, B:44:0x0141, B:46:0x0145, B:47:0x014c, B:43:0x013b, B:39:0x0128, B:35:0x00ea, B:31:0x00da, B:27:0x00ca, B:23:0x00b4, B:19:0x00a4, B:48:0x0154, B:50:0x0158, B:52:0x0164, B:54:0x0168, B:56:0x0174, B:58:0x017e, B:60:0x018a, B:62:0x018e, B:64:0x019a, B:66:0x019e, B:68:0x01aa, B:67:0x01a4, B:63:0x0194, B:59:0x0184, B:55:0x016e, B:51:0x015e, B:69:0x01d8, B:71:0x01dc, B:73:0x01e8, B:75:0x01ec, B:76:0x01f3, B:72:0x01e2, B:77:0x01fb, B:79:0x01ff, B:80:0x0206, B:81:0x020e, B:85:0x021a, B:89:0x0224, B:91:0x0229, B:93:0x022d, B:95:0x0239, B:97:0x023d, B:99:0x024a, B:101:0x024e, B:103:0x025a, B:105:0x025e, B:107:0x026a, B:106:0x0264, B:102:0x0254, B:98:0x0244, B:94:0x0234, B:108:0x027e, B:110:0x0282, B:112:0x028e, B:114:0x0292, B:116:0x029f, B:118:0x02a3, B:120:0x02af, B:122:0x02b3, B:124:0x02bf, B:126:0x02d5, B:127:0x02dd, B:123:0x02b9, B:119:0x02a9, B:115:0x0299, B:111:0x0289, B:130:0x02e9, B:132:0x02ed, B:134:0x02f1, B:136:0x02fd, B:138:0x0303, B:140:0x031a, B:142:0x031e, B:144:0x032a, B:146:0x032e, B:148:0x0347, B:150:0x034b, B:152:0x0357, B:154:0x0361, B:155:0x0363, B:157:0x0367, B:158:0x036b, B:160:0x036f, B:161:0x0371, B:151:0x0351, B:147:0x033b, B:143:0x0324, B:139:0x030e, B:135:0x02f7, B:162:0x0385, B:166:0x0393, B:171:0x039c, B:173:0x03a5, B:179:0x03bd, B:181:0x03c1, B:177:0x03b9, B:170:0x0399), top: B:193:0x008c, inners: #1 }] */
        /* JADX WARN: Code duplicated, block: B:123:0x02b9 A[Catch: ArrayIndexOutOfBoundsException -> 0x03da, TryCatch #0 {ArrayIndexOutOfBoundsException -> 0x03da, blocks: (B:12:0x008c, B:13:0x0092, B:14:0x0095, B:16:0x009a, B:18:0x009e, B:20:0x00aa, B:22:0x00ae, B:24:0x00ba, B:26:0x00c4, B:28:0x00d0, B:30:0x00d4, B:32:0x00e0, B:34:0x00e4, B:36:0x00f0, B:38:0x0122, B:40:0x012e, B:42:0x0134, B:44:0x0141, B:46:0x0145, B:47:0x014c, B:43:0x013b, B:39:0x0128, B:35:0x00ea, B:31:0x00da, B:27:0x00ca, B:23:0x00b4, B:19:0x00a4, B:48:0x0154, B:50:0x0158, B:52:0x0164, B:54:0x0168, B:56:0x0174, B:58:0x017e, B:60:0x018a, B:62:0x018e, B:64:0x019a, B:66:0x019e, B:68:0x01aa, B:67:0x01a4, B:63:0x0194, B:59:0x0184, B:55:0x016e, B:51:0x015e, B:69:0x01d8, B:71:0x01dc, B:73:0x01e8, B:75:0x01ec, B:76:0x01f3, B:72:0x01e2, B:77:0x01fb, B:79:0x01ff, B:80:0x0206, B:81:0x020e, B:85:0x021a, B:89:0x0224, B:91:0x0229, B:93:0x022d, B:95:0x0239, B:97:0x023d, B:99:0x024a, B:101:0x024e, B:103:0x025a, B:105:0x025e, B:107:0x026a, B:106:0x0264, B:102:0x0254, B:98:0x0244, B:94:0x0234, B:108:0x027e, B:110:0x0282, B:112:0x028e, B:114:0x0292, B:116:0x029f, B:118:0x02a3, B:120:0x02af, B:122:0x02b3, B:124:0x02bf, B:126:0x02d5, B:127:0x02dd, B:123:0x02b9, B:119:0x02a9, B:115:0x0299, B:111:0x0289, B:130:0x02e9, B:132:0x02ed, B:134:0x02f1, B:136:0x02fd, B:138:0x0303, B:140:0x031a, B:142:0x031e, B:144:0x032a, B:146:0x032e, B:148:0x0347, B:150:0x034b, B:152:0x0357, B:154:0x0361, B:155:0x0363, B:157:0x0367, B:158:0x036b, B:160:0x036f, B:161:0x0371, B:151:0x0351, B:147:0x033b, B:143:0x0324, B:139:0x030e, B:135:0x02f7, B:162:0x0385, B:166:0x0393, B:171:0x039c, B:173:0x03a5, B:179:0x03bd, B:181:0x03c1, B:177:0x03b9, B:170:0x0399), top: B:193:0x008c, inners: #1 }] */
        /* JADX WARN: Code duplicated, block: B:126:0x02d5 A[Catch: ArrayIndexOutOfBoundsException -> 0x03da, TryCatch #0 {ArrayIndexOutOfBoundsException -> 0x03da, blocks: (B:12:0x008c, B:13:0x0092, B:14:0x0095, B:16:0x009a, B:18:0x009e, B:20:0x00aa, B:22:0x00ae, B:24:0x00ba, B:26:0x00c4, B:28:0x00d0, B:30:0x00d4, B:32:0x00e0, B:34:0x00e4, B:36:0x00f0, B:38:0x0122, B:40:0x012e, B:42:0x0134, B:44:0x0141, B:46:0x0145, B:47:0x014c, B:43:0x013b, B:39:0x0128, B:35:0x00ea, B:31:0x00da, B:27:0x00ca, B:23:0x00b4, B:19:0x00a4, B:48:0x0154, B:50:0x0158, B:52:0x0164, B:54:0x0168, B:56:0x0174, B:58:0x017e, B:60:0x018a, B:62:0x018e, B:64:0x019a, B:66:0x019e, B:68:0x01aa, B:67:0x01a4, B:63:0x0194, B:59:0x0184, B:55:0x016e, B:51:0x015e, B:69:0x01d8, B:71:0x01dc, B:73:0x01e8, B:75:0x01ec, B:76:0x01f3, B:72:0x01e2, B:77:0x01fb, B:79:0x01ff, B:80:0x0206, B:81:0x020e, B:85:0x021a, B:89:0x0224, B:91:0x0229, B:93:0x022d, B:95:0x0239, B:97:0x023d, B:99:0x024a, B:101:0x024e, B:103:0x025a, B:105:0x025e, B:107:0x026a, B:106:0x0264, B:102:0x0254, B:98:0x0244, B:94:0x0234, B:108:0x027e, B:110:0x0282, B:112:0x028e, B:114:0x0292, B:116:0x029f, B:118:0x02a3, B:120:0x02af, B:122:0x02b3, B:124:0x02bf, B:126:0x02d5, B:127:0x02dd, B:123:0x02b9, B:119:0x02a9, B:115:0x0299, B:111:0x0289, B:130:0x02e9, B:132:0x02ed, B:134:0x02f1, B:136:0x02fd, B:138:0x0303, B:140:0x031a, B:142:0x031e, B:144:0x032a, B:146:0x032e, B:148:0x0347, B:150:0x034b, B:152:0x0357, B:154:0x0361, B:155:0x0363, B:157:0x0367, B:158:0x036b, B:160:0x036f, B:161:0x0371, B:151:0x0351, B:147:0x033b, B:143:0x0324, B:139:0x030e, B:135:0x02f7, B:162:0x0385, B:166:0x0393, B:171:0x039c, B:173:0x03a5, B:179:0x03bd, B:181:0x03c1, B:177:0x03b9, B:170:0x0399), top: B:193:0x008c, inners: #1 }] */
        /* JADX WARN: Code duplicated, block: B:127:0x02dd A[Catch: ArrayIndexOutOfBoundsException -> 0x03da, TryCatch #0 {ArrayIndexOutOfBoundsException -> 0x03da, blocks: (B:12:0x008c, B:13:0x0092, B:14:0x0095, B:16:0x009a, B:18:0x009e, B:20:0x00aa, B:22:0x00ae, B:24:0x00ba, B:26:0x00c4, B:28:0x00d0, B:30:0x00d4, B:32:0x00e0, B:34:0x00e4, B:36:0x00f0, B:38:0x0122, B:40:0x012e, B:42:0x0134, B:44:0x0141, B:46:0x0145, B:47:0x014c, B:43:0x013b, B:39:0x0128, B:35:0x00ea, B:31:0x00da, B:27:0x00ca, B:23:0x00b4, B:19:0x00a4, B:48:0x0154, B:50:0x0158, B:52:0x0164, B:54:0x0168, B:56:0x0174, B:58:0x017e, B:60:0x018a, B:62:0x018e, B:64:0x019a, B:66:0x019e, B:68:0x01aa, B:67:0x01a4, B:63:0x0194, B:59:0x0184, B:55:0x016e, B:51:0x015e, B:69:0x01d8, B:71:0x01dc, B:73:0x01e8, B:75:0x01ec, B:76:0x01f3, B:72:0x01e2, B:77:0x01fb, B:79:0x01ff, B:80:0x0206, B:81:0x020e, B:85:0x021a, B:89:0x0224, B:91:0x0229, B:93:0x022d, B:95:0x0239, B:97:0x023d, B:99:0x024a, B:101:0x024e, B:103:0x025a, B:105:0x025e, B:107:0x026a, B:106:0x0264, B:102:0x0254, B:98:0x0244, B:94:0x0234, B:108:0x027e, B:110:0x0282, B:112:0x028e, B:114:0x0292, B:116:0x029f, B:118:0x02a3, B:120:0x02af, B:122:0x02b3, B:124:0x02bf, B:126:0x02d5, B:127:0x02dd, B:123:0x02b9, B:119:0x02a9, B:115:0x0299, B:111:0x0289, B:130:0x02e9, B:132:0x02ed, B:134:0x02f1, B:136:0x02fd, B:138:0x0303, B:140:0x031a, B:142:0x031e, B:144:0x032a, B:146:0x032e, B:148:0x0347, B:150:0x034b, B:152:0x0357, B:154:0x0361, B:155:0x0363, B:157:0x0367, B:158:0x036b, B:160:0x036f, B:161:0x0371, B:151:0x0351, B:147:0x033b, B:143:0x0324, B:139:0x030e, B:135:0x02f7, B:162:0x0385, B:166:0x0393, B:171:0x039c, B:173:0x03a5, B:179:0x03bd, B:181:0x03c1, B:177:0x03b9, B:170:0x0399), top: B:193:0x008c, inners: #1 }] */
        /* JADX WARN: Code duplicated, block: B:177:0x03b9 A[Catch: ArrayIndexOutOfBoundsException -> 0x03da, TRY_ENTER, TryCatch #0 {ArrayIndexOutOfBoundsException -> 0x03da, blocks: (B:12:0x008c, B:13:0x0092, B:14:0x0095, B:16:0x009a, B:18:0x009e, B:20:0x00aa, B:22:0x00ae, B:24:0x00ba, B:26:0x00c4, B:28:0x00d0, B:30:0x00d4, B:32:0x00e0, B:34:0x00e4, B:36:0x00f0, B:38:0x0122, B:40:0x012e, B:42:0x0134, B:44:0x0141, B:46:0x0145, B:47:0x014c, B:43:0x013b, B:39:0x0128, B:35:0x00ea, B:31:0x00da, B:27:0x00ca, B:23:0x00b4, B:19:0x00a4, B:48:0x0154, B:50:0x0158, B:52:0x0164, B:54:0x0168, B:56:0x0174, B:58:0x017e, B:60:0x018a, B:62:0x018e, B:64:0x019a, B:66:0x019e, B:68:0x01aa, B:67:0x01a4, B:63:0x0194, B:59:0x0184, B:55:0x016e, B:51:0x015e, B:69:0x01d8, B:71:0x01dc, B:73:0x01e8, B:75:0x01ec, B:76:0x01f3, B:72:0x01e2, B:77:0x01fb, B:79:0x01ff, B:80:0x0206, B:81:0x020e, B:85:0x021a, B:89:0x0224, B:91:0x0229, B:93:0x022d, B:95:0x0239, B:97:0x023d, B:99:0x024a, B:101:0x024e, B:103:0x025a, B:105:0x025e, B:107:0x026a, B:106:0x0264, B:102:0x0254, B:98:0x0244, B:94:0x0234, B:108:0x027e, B:110:0x0282, B:112:0x028e, B:114:0x0292, B:116:0x029f, B:118:0x02a3, B:120:0x02af, B:122:0x02b3, B:124:0x02bf, B:126:0x02d5, B:127:0x02dd, B:123:0x02b9, B:119:0x02a9, B:115:0x0299, B:111:0x0289, B:130:0x02e9, B:132:0x02ed, B:134:0x02f1, B:136:0x02fd, B:138:0x0303, B:140:0x031a, B:142:0x031e, B:144:0x032a, B:146:0x032e, B:148:0x0347, B:150:0x034b, B:152:0x0357, B:154:0x0361, B:155:0x0363, B:157:0x0367, B:158:0x036b, B:160:0x036f, B:161:0x0371, B:151:0x0351, B:147:0x033b, B:143:0x0324, B:139:0x030e, B:135:0x02f7, B:162:0x0385, B:166:0x0393, B:171:0x039c, B:173:0x03a5, B:179:0x03bd, B:181:0x03c1, B:177:0x03b9, B:170:0x0399), top: B:193:0x008c, inners: #1 }] */
        /* JADX WARN: Code duplicated, block: B:186:0x03d7 A[LOOP:1: B:197:0x001e->B:186:0x03d7, LOOP_END] */
        /* JADX WARN: Code duplicated, block: B:203:0x03a5 A[SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:204:0x03bd A[SYNTHETIC] */
        /* JADX WARN: Switch 'out' block B:162:0x0385 for B:13:0x0092 already processed. Defaulting to fallback option. */
        /* JADX WARN: Switch 'out' block B:162:0x0385 for B:14:0x0095 already processed. Defaulting to fallback option. */
        /* JADX WARN: Switch 'out' block B:162:0x0385 for B:89:0x0224 already processed. Defaulting to fallback option. */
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

    /* JADX WARN: Code duplicated, block: B:100:0x01f8 A[Catch: ArrayIndexOutOfBoundsException -> 0x02b7, TryCatch #0 {ArrayIndexOutOfBoundsException -> 0x02b7, blocks: (B:3:0x0004, B:7:0x0018, B:9:0x001b, B:11:0x0027, B:12:0x0038, B:13:0x004e, B:14:0x0053, B:17:0x0086, B:18:0x0096, B:19:0x0099, B:129:0x0282, B:134:0x028c, B:136:0x02b3, B:21:0x009e, B:23:0x00a6, B:24:0x00a8, B:26:0x00b0, B:27:0x00b2, B:29:0x00ca, B:30:0x00cc, B:32:0x00d4, B:33:0x00d6, B:35:0x00de, B:36:0x00e0, B:38:0x00e8, B:39:0x00ea, B:41:0x00f4, B:42:0x00f6, B:44:0x00fe, B:45:0x0100, B:46:0x0116, B:48:0x011e, B:49:0x0120, B:51:0x0128, B:52:0x012a, B:54:0x0142, B:55:0x0144, B:57:0x014c, B:58:0x014e, B:60:0x0156, B:61:0x0158, B:62:0x016e, B:64:0x0176, B:65:0x0178, B:67:0x0180, B:68:0x0184, B:70:0x018c, B:71:0x0190, B:77:0x01a2, B:79:0x01a7, B:81:0x01af, B:82:0x01b1, B:84:0x01b9, B:85:0x01bb, B:87:0x01c3, B:88:0x01c5, B:90:0x01cd, B:91:0x01cf, B:92:0x01dc, B:94:0x01e4, B:95:0x01e6, B:97:0x01ee, B:98:0x01f0, B:100:0x01f8, B:101:0x01fa, B:103:0x0202, B:104:0x0204, B:106:0x0217, B:109:0x021e, B:111:0x0226, B:112:0x0228, B:114:0x0230, B:116:0x0238, B:117:0x023a, B:119:0x0242, B:121:0x024a, B:122:0x024c, B:124:0x0254, B:125:0x0256, B:127:0x026f, B:128:0x0271), top: B:141:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:103:0x0202 A[Catch: ArrayIndexOutOfBoundsException -> 0x02b7, TryCatch #0 {ArrayIndexOutOfBoundsException -> 0x02b7, blocks: (B:3:0x0004, B:7:0x0018, B:9:0x001b, B:11:0x0027, B:12:0x0038, B:13:0x004e, B:14:0x0053, B:17:0x0086, B:18:0x0096, B:19:0x0099, B:129:0x0282, B:134:0x028c, B:136:0x02b3, B:21:0x009e, B:23:0x00a6, B:24:0x00a8, B:26:0x00b0, B:27:0x00b2, B:29:0x00ca, B:30:0x00cc, B:32:0x00d4, B:33:0x00d6, B:35:0x00de, B:36:0x00e0, B:38:0x00e8, B:39:0x00ea, B:41:0x00f4, B:42:0x00f6, B:44:0x00fe, B:45:0x0100, B:46:0x0116, B:48:0x011e, B:49:0x0120, B:51:0x0128, B:52:0x012a, B:54:0x0142, B:55:0x0144, B:57:0x014c, B:58:0x014e, B:60:0x0156, B:61:0x0158, B:62:0x016e, B:64:0x0176, B:65:0x0178, B:67:0x0180, B:68:0x0184, B:70:0x018c, B:71:0x0190, B:77:0x01a2, B:79:0x01a7, B:81:0x01af, B:82:0x01b1, B:84:0x01b9, B:85:0x01bb, B:87:0x01c3, B:88:0x01c5, B:90:0x01cd, B:91:0x01cf, B:92:0x01dc, B:94:0x01e4, B:95:0x01e6, B:97:0x01ee, B:98:0x01f0, B:100:0x01f8, B:101:0x01fa, B:103:0x0202, B:104:0x0204, B:106:0x0217, B:109:0x021e, B:111:0x0226, B:112:0x0228, B:114:0x0230, B:116:0x0238, B:117:0x023a, B:119:0x0242, B:121:0x024a, B:122:0x024c, B:124:0x0254, B:125:0x0256, B:127:0x026f, B:128:0x0271), top: B:141:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:106:0x0217 A[Catch: ArrayIndexOutOfBoundsException -> 0x02b7, TryCatch #0 {ArrayIndexOutOfBoundsException -> 0x02b7, blocks: (B:3:0x0004, B:7:0x0018, B:9:0x001b, B:11:0x0027, B:12:0x0038, B:13:0x004e, B:14:0x0053, B:17:0x0086, B:18:0x0096, B:19:0x0099, B:129:0x0282, B:134:0x028c, B:136:0x02b3, B:21:0x009e, B:23:0x00a6, B:24:0x00a8, B:26:0x00b0, B:27:0x00b2, B:29:0x00ca, B:30:0x00cc, B:32:0x00d4, B:33:0x00d6, B:35:0x00de, B:36:0x00e0, B:38:0x00e8, B:39:0x00ea, B:41:0x00f4, B:42:0x00f6, B:44:0x00fe, B:45:0x0100, B:46:0x0116, B:48:0x011e, B:49:0x0120, B:51:0x0128, B:52:0x012a, B:54:0x0142, B:55:0x0144, B:57:0x014c, B:58:0x014e, B:60:0x0156, B:61:0x0158, B:62:0x016e, B:64:0x0176, B:65:0x0178, B:67:0x0180, B:68:0x0184, B:70:0x018c, B:71:0x0190, B:77:0x01a2, B:79:0x01a7, B:81:0x01af, B:82:0x01b1, B:84:0x01b9, B:85:0x01bb, B:87:0x01c3, B:88:0x01c5, B:90:0x01cd, B:91:0x01cf, B:92:0x01dc, B:94:0x01e4, B:95:0x01e6, B:97:0x01ee, B:98:0x01f0, B:100:0x01f8, B:101:0x01fa, B:103:0x0202, B:104:0x0204, B:106:0x0217, B:109:0x021e, B:111:0x0226, B:112:0x0228, B:114:0x0230, B:116:0x0238, B:117:0x023a, B:119:0x0242, B:121:0x024a, B:122:0x024c, B:124:0x0254, B:125:0x0256, B:127:0x026f, B:128:0x0271), top: B:141:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:92:0x01dc A[Catch: ArrayIndexOutOfBoundsException -> 0x02b7, TryCatch #0 {ArrayIndexOutOfBoundsException -> 0x02b7, blocks: (B:3:0x0004, B:7:0x0018, B:9:0x001b, B:11:0x0027, B:12:0x0038, B:13:0x004e, B:14:0x0053, B:17:0x0086, B:18:0x0096, B:19:0x0099, B:129:0x0282, B:134:0x028c, B:136:0x02b3, B:21:0x009e, B:23:0x00a6, B:24:0x00a8, B:26:0x00b0, B:27:0x00b2, B:29:0x00ca, B:30:0x00cc, B:32:0x00d4, B:33:0x00d6, B:35:0x00de, B:36:0x00e0, B:38:0x00e8, B:39:0x00ea, B:41:0x00f4, B:42:0x00f6, B:44:0x00fe, B:45:0x0100, B:46:0x0116, B:48:0x011e, B:49:0x0120, B:51:0x0128, B:52:0x012a, B:54:0x0142, B:55:0x0144, B:57:0x014c, B:58:0x014e, B:60:0x0156, B:61:0x0158, B:62:0x016e, B:64:0x0176, B:65:0x0178, B:67:0x0180, B:68:0x0184, B:70:0x018c, B:71:0x0190, B:77:0x01a2, B:79:0x01a7, B:81:0x01af, B:82:0x01b1, B:84:0x01b9, B:85:0x01bb, B:87:0x01c3, B:88:0x01c5, B:90:0x01cd, B:91:0x01cf, B:92:0x01dc, B:94:0x01e4, B:95:0x01e6, B:97:0x01ee, B:98:0x01f0, B:100:0x01f8, B:101:0x01fa, B:103:0x0202, B:104:0x0204, B:106:0x0217, B:109:0x021e, B:111:0x0226, B:112:0x0228, B:114:0x0230, B:116:0x0238, B:117:0x023a, B:119:0x0242, B:121:0x024a, B:122:0x024c, B:124:0x0254, B:125:0x0256, B:127:0x026f, B:128:0x0271), top: B:141:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:94:0x01e4 A[Catch: ArrayIndexOutOfBoundsException -> 0x02b7, TryCatch #0 {ArrayIndexOutOfBoundsException -> 0x02b7, blocks: (B:3:0x0004, B:7:0x0018, B:9:0x001b, B:11:0x0027, B:12:0x0038, B:13:0x004e, B:14:0x0053, B:17:0x0086, B:18:0x0096, B:19:0x0099, B:129:0x0282, B:134:0x028c, B:136:0x02b3, B:21:0x009e, B:23:0x00a6, B:24:0x00a8, B:26:0x00b0, B:27:0x00b2, B:29:0x00ca, B:30:0x00cc, B:32:0x00d4, B:33:0x00d6, B:35:0x00de, B:36:0x00e0, B:38:0x00e8, B:39:0x00ea, B:41:0x00f4, B:42:0x00f6, B:44:0x00fe, B:45:0x0100, B:46:0x0116, B:48:0x011e, B:49:0x0120, B:51:0x0128, B:52:0x012a, B:54:0x0142, B:55:0x0144, B:57:0x014c, B:58:0x014e, B:60:0x0156, B:61:0x0158, B:62:0x016e, B:64:0x0176, B:65:0x0178, B:67:0x0180, B:68:0x0184, B:70:0x018c, B:71:0x0190, B:77:0x01a2, B:79:0x01a7, B:81:0x01af, B:82:0x01b1, B:84:0x01b9, B:85:0x01bb, B:87:0x01c3, B:88:0x01c5, B:90:0x01cd, B:91:0x01cf, B:92:0x01dc, B:94:0x01e4, B:95:0x01e6, B:97:0x01ee, B:98:0x01f0, B:100:0x01f8, B:101:0x01fa, B:103:0x0202, B:104:0x0204, B:106:0x0217, B:109:0x021e, B:111:0x0226, B:112:0x0228, B:114:0x0230, B:116:0x0238, B:117:0x023a, B:119:0x0242, B:121:0x024a, B:122:0x024c, B:124:0x0254, B:125:0x0256, B:127:0x026f, B:128:0x0271), top: B:141:0x0004 }] */
    /* JADX WARN: Code duplicated, block: B:97:0x01ee A[Catch: ArrayIndexOutOfBoundsException -> 0x02b7, TryCatch #0 {ArrayIndexOutOfBoundsException -> 0x02b7, blocks: (B:3:0x0004, B:7:0x0018, B:9:0x001b, B:11:0x0027, B:12:0x0038, B:13:0x004e, B:14:0x0053, B:17:0x0086, B:18:0x0096, B:19:0x0099, B:129:0x0282, B:134:0x028c, B:136:0x02b3, B:21:0x009e, B:23:0x00a6, B:24:0x00a8, B:26:0x00b0, B:27:0x00b2, B:29:0x00ca, B:30:0x00cc, B:32:0x00d4, B:33:0x00d6, B:35:0x00de, B:36:0x00e0, B:38:0x00e8, B:39:0x00ea, B:41:0x00f4, B:42:0x00f6, B:44:0x00fe, B:45:0x0100, B:46:0x0116, B:48:0x011e, B:49:0x0120, B:51:0x0128, B:52:0x012a, B:54:0x0142, B:55:0x0144, B:57:0x014c, B:58:0x014e, B:60:0x0156, B:61:0x0158, B:62:0x016e, B:64:0x0176, B:65:0x0178, B:67:0x0180, B:68:0x0184, B:70:0x018c, B:71:0x0190, B:77:0x01a2, B:79:0x01a7, B:81:0x01af, B:82:0x01b1, B:84:0x01b9, B:85:0x01bb, B:87:0x01c3, B:88:0x01c5, B:90:0x01cd, B:91:0x01cf, B:92:0x01dc, B:94:0x01e4, B:95:0x01e6, B:97:0x01ee, B:98:0x01f0, B:100:0x01f8, B:101:0x01fa, B:103:0x0202, B:104:0x0204, B:106:0x0217, B:109:0x021e, B:111:0x0226, B:112:0x0228, B:114:0x0230, B:116:0x0238, B:117:0x023a, B:119:0x0242, B:121:0x024a, B:122:0x024c, B:124:0x0254, B:125:0x0256, B:127:0x026f, B:128:0x0271), top: B:141:0x0004 }] */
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
