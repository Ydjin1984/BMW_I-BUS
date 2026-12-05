package com.e39.ak.e39ibus.app.b1;

import android.content.Context;
import android.util.Log;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.o1;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.PrintStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;

/* JADX INFO: compiled from: CodingDeclaration.java */
/* JADX INFO: loaded from: classes.dex */
public class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    Context f4834a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ArrayList<a> f4835b;

    public d(String str, int i2, Context context) {
        this.f4834a = context;
        if (!str.contains("LCM") && !str.contains("GM")) {
            str.contains("DSP");
        }
        this.f4835b = new ArrayList<>();
        try {
            d(i2, str);
        } catch (g.a.a.c.a | IOException e2) {
            e2.printStackTrace();
        }
    }

    boolean a(String str, int i2) {
        str.hashCode();
        switch (str) {
            case "01":
                return (i2 & 1) == 1;
            case "02":
                return (i2 & 2) == 2;
            case "04":
                return (i2 & 4) == 4;
            case "08":
                return (i2 & 8) == 8;
            case "10":
                return (i2 & 16) == 16;
            case "20":
                return (i2 & 32) == 32;
            case "40":
                return (i2 & 64) == 64;
            case "80":
                return (i2 & 128) == 128;
            default:
                return false;
        }
    }

    d b(int[] iArr, int i2) {
        try {
            System.out.println("Blocknummer " + i2);
            for (int i3 = 0; i3 < this.f4835b.size(); i3++) {
                if (i2 == this.f4835b.get(i3).f4794a) {
                    for (int i4 = 0; i4 < this.f4835b.get(i3).f4797d.size(); i4++) {
                        int i5 = this.f4835b.get(i3).f4797d.get(i4).f4838c;
                        int i6 = Integer.parseInt(this.f4835b.get(i3).f4797d.get(i4).f4837b, 16);
                        System.out.println(this.f4835b.get(i3).f4797d.get(i4).f4844i + " Byteadr " + Integer.toHexString(i5) + " Wordadr " + i6 + " SizeOfPSW " + this.f4835b.get(i3).f4797d.get(i4).k.size());
                        PrintStream printStream = System.out;
                        StringBuilder sb = new StringBuilder();
                        sb.append("Coding block ");
                        sb.append(Arrays.toString(iArr));
                        sb.append(" Length ");
                        sb.append(iArr.length);
                        printStream.println(sb.toString());
                        int[] iArrCopyOfRange = Arrays.copyOfRange(iArr, i6, i5 + i6);
                        for (int i7 = 0; i7 < this.f4835b.get(i3).f4797d.get(i4).k.size(); i7++) {
                            if (this.f4835b.get(i3).f4797d.get(i4).f4841f.equals("FF")) {
                                int[] iArrI = o1.i(this.f4835b.get(i3).f4797d.get(i4).k.get(i7).f4846b.replaceAll(",", ""));
                                this.f4835b.get(i3).f4797d.get(i4).k.get(i7).f4848d = Arrays.equals(iArrI, iArrCopyOfRange);
                                boolean z = this.f4835b.get(i3).f4797d.get(i4).k.get(i7).f4848d;
                                System.out.println(this.f4835b.get(i3).f4797d.get(i4).f4844i + " " + this.f4835b.get(i3).f4797d.get(i4).k.get(i7).f4847c);
                                System.out.println(Arrays.toString(iArrI));
                                System.out.println(Arrays.toString(iArrCopyOfRange) + " " + this.f4835b.get(i3).f4797d.get(i4).k.get(i7).f4848d);
                            } else if (!this.f4835b.get(i3).f4797d.get(i4).f4841f.contains("01") && !this.f4835b.get(i3).f4797d.get(i4).f4841f.contains("02") && !this.f4835b.get(i3).f4797d.get(i4).f4841f.contains("04") && !this.f4835b.get(i3).f4797d.get(i4).f4841f.contains("08") && !this.f4835b.get(i3).f4797d.get(i4).f4841f.contains("10") && !this.f4835b.get(i3).f4797d.get(i4).f4841f.contains("20") && !this.f4835b.get(i3).f4797d.get(i4).f4841f.contains("40") && !this.f4835b.get(i3).f4797d.get(i4).f4841f.contains("80")) {
                                boolean z2 = this.f4835b.get(i3).f4797d.get(i4).f4841f.charAt(1) == '0';
                                int i8 = Integer.parseInt(this.f4835b.get(i3).f4797d.get(i4).f4841f, 16);
                                int i9 = Integer.parseInt(this.f4835b.get(i3).f4797d.get(i4).k.get(i7).f4846b, 16);
                                if (z2) {
                                    i9 <<= 4;
                                }
                                int i10 = iArrCopyOfRange[0] & i8;
                                if (i9 == i10) {
                                    this.f4835b.get(i3).f4797d.get(i4).k.get(i7).f4848d = true;
                                }
                                System.out.println(this.f4835b.get(i3).f4797d.get(i4).f4844i + " " + this.f4835b.get(i3).f4797d.get(i4).k.get(i7).f4847c + " " + this.f4835b.get(i3).f4797d.get(i4).k.get(i7).f4846b + " " + this.f4835b.get(i3).f4797d.get(i4).k.get(i7).f4848d);
                                StringBuilder sb2 = new StringBuilder();
                                sb2.append("masked ");
                                sb2.append(i10);
                                sb2.append(" pswBits ");
                                sb2.append(i9);
                                Log.e("CodingData", sb2.toString());
                            } else if (a(this.f4835b.get(i3).f4797d.get(i4).f4841f, iArrCopyOfRange[0])) {
                                this.f4835b.get(i3).f4797d.get(i4).k.get(i7).f4848d = this.f4835b.get(i3).f4797d.get(i4).k.get(i7).f4846b.contains("01");
                                System.out.println(this.f4835b.get(i3).f4797d.get(i4).f4844i + " " + this.f4835b.get(i3).f4797d.get(i4).k.get(i7).f4847c + " " + this.f4835b.get(i3).f4797d.get(i4).k.get(i7).f4846b + " " + this.f4835b.get(i3).f4797d.get(i4).k.get(i7).f4848d);
                            }
                        }
                    }
                    break;
                }
            }
            return this;
        } catch (Exception e2) {
            e2.printStackTrace();
            return null;
        }
    }

    public String c(int i2) {
        Log.i("Test", "Setup::copyResources");
        InputStream inputStreamOpenRawResource = this.f4834a.getResources().openRawResource(i2);
        String resourceEntryName = this.f4834a.getResources().getResourceEntryName(i2);
        if (!new File(resourceEntryName).exists()) {
            try {
                FileOutputStream fileOutputStream = new FileOutputStream(new File(this.f4834a.getCacheDir(), resourceEntryName));
                byte[] bArr = new byte[1024];
                while (true) {
                    int i3 = inputStreamOpenRawResource.read(bArr, 0, 1024);
                    if (i3 == -1) {
                        break;
                    }
                    fileOutputStream.write(bArr, 0, i3);
                }
                inputStreamOpenRawResource.close();
                fileOutputStream.close();
            } catch (IOException e2) {
                Log.i("Test", "Setup::copyResources - " + e2.getMessage());
            }
        }
        return resourceEntryName;
    }

    void d(int i2, String str) throws Throwable {
        File file;
        a aVar;
        boolean z;
        e eVar;
        boolean z2;
        g.a.a.a.c cVar = new g.a.a.a.c(new File(this.f4834a.getCacheDir(), c(R.raw.nettodat_dsp_c01)));
        cVar.j("6t>sw)q;2(jFF:We5%k°");
        String str2 = "" + i2;
        if (str2.length() == 1) {
            String str3 = "0" + str2;
        }
        Iterator it = cVar.h().iterator();
        while (true) {
            if (!it.hasNext()) {
                file = null;
                break;
            }
            g.a.a.e.f fVar = (g.a.a.e.f) it.next();
            String strL = fVar.l();
            Log.i("fileheader", strL);
            if (strL.equals("DSP2.C02.txt")) {
                cVar.d(fVar, this.f4834a.getCacheDir().getPath());
                file = new File(this.f4834a.getCacheDir(), strL);
                Log.i("fileheader", file.exists() + " " + file.getName());
                break;
            }
        }
        cVar.g().delete();
        if (!str.contains("LCM") && !str.contains("GM") && str.contains("DSP")) {
            if (i2 == 1) {
                this.f4834a.getResources().openRawResource(R.raw.dsp_c01);
            } else if (i2 == 2) {
                this.f4834a.getResources().openRawResource(R.raw.dsp_c02);
            }
        }
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(new FileInputStream(file)));
        char c2 = 0;
        a aVar2 = null;
        e eVar2 = null;
        int i3 = 0;
        while (true) {
            try {
                String line = bufferedReader.readLine();
                if (line == null) {
                    break;
                }
                String[] strArrSplit = line.split(" ");
                for (int i4 = 0; i4 < strArrSplit.length; i4++) {
                    strArrSplit[i4] = strArrSplit[i4].replace("{", "");
                    strArrSplit[i4] = strArrSplit[i4].replace("}", "");
                    strArrSplit[i4] = strArrSplit[i4].replace("(", "");
                    strArrSplit[i4] = strArrSplit[i4].replace(")", "");
                }
                if (strArrSplit[c2].equals("CODIERDATENBLOCK")) {
                    if (aVar2 != null) {
                        if (eVar2 != null) {
                            aVar2.f4797d.add(eVar2);
                        }
                        this.f4835b.add(aVar2);
                        eVar2 = null;
                    }
                    i3 = !strArrSplit[2].equals("") ? Integer.parseInt(strArrSplit[2], 16) : i3 + 1;
                    aVar = new a(strArrSplit[5].replace("\"", ""), Integer.parseInt(strArrSplit[4], 16), i3);
                } else {
                    aVar = aVar2;
                }
                if (strArrSplit[c2].equals("PARZUWEISUNG_FSW")) {
                    if (eVar2 != null) {
                        aVar.f4797d.add(eVar2);
                    }
                    eVar = new e();
                    strArrSplit[2].equals(eVar.j);
                    if (strArrSplit[2].equals("")) {
                        eVar.f4836a = i3;
                    } else {
                        eVar.f4836a = Integer.parseInt(strArrSplit[2], 16);
                    }
                    eVar.f4837b = strArrSplit[3];
                    eVar.f4838c = Integer.parseInt(strArrSplit[4], 16);
                    eVar.f4839d = strArrSplit[5];
                    eVar.f4840e = strArrSplit[6];
                    eVar.f4841f = strArrSplit[7];
                    eVar.f4842g = strArrSplit[8];
                    eVar.f4843h = strArrSplit[9];
                    eVar.f4844i = strArrSplit[11];
                } else {
                    if (strArrSplit[0].equals("PARZUWEISUNG_PSW1")) {
                        try {
                            eVar2.a();
                            if (strArrSplit.length > 2) {
                                eVar2.l.f4845a = strArrSplit[2];
                            }
                            if (strArrSplit.length > 3) {
                                eVar2.l.f4846b = strArrSplit[3];
                            }
                            if (strArrSplit.length > 4) {
                                eVar2.l.f4847c = strArrSplit[5];
                            }
                            if (eVar2.l.f4846b.split(",").length == eVar2.f4838c) {
                                int i5 = 0;
                                while (true) {
                                    if (i5 >= eVar2.k.size()) {
                                        z = true;
                                        break;
                                    }
                                    if (eVar2.k.get(i5).f4846b.equals(eVar2.l.f4846b)) {
                                        StringBuilder sb = new StringBuilder();
                                        e.a aVar3 = eVar2.k.get(i5);
                                        sb.append(aVar3.f4847c);
                                        sb.append(",");
                                        sb.append(eVar2.l.f4847c);
                                        aVar3.f4847c = sb.toString();
                                        z = false;
                                        break;
                                    }
                                    i5++;
                                }
                                if (z) {
                                    eVar2.k.add(eVar2.l);
                                }
                            }
                            int length = eVar2.l.f4846b.split(",").length;
                        } catch (Exception e2) {
                            e2.printStackTrace();
                        }
                    } else {
                        if (strArrSplit[0].equals("PARZUWEISUNG_PSW2")) {
                            StringBuilder sb2 = new StringBuilder();
                            e.a aVar4 = eVar2.l;
                            sb2.append(aVar4.f4846b);
                            sb2.append(",");
                            sb2.append(strArrSplit[2]);
                            aVar4.f4846b = sb2.toString();
                            if (eVar2.l.f4846b.split(",").length == eVar2.f4838c) {
                                int i6 = 0;
                                while (true) {
                                    if (i6 >= eVar2.k.size()) {
                                        z2 = true;
                                        break;
                                    }
                                    if (eVar2.k.get(i6).f4846b.equals(eVar2.l.f4846b)) {
                                        StringBuilder sb3 = new StringBuilder();
                                        e.a aVar5 = eVar2.k.get(i6);
                                        sb3.append(aVar5.f4847c);
                                        sb3.append(",");
                                        sb3.append(eVar2.l.f4847c);
                                        aVar5.f4847c = sb3.toString();
                                        z2 = false;
                                        break;
                                    }
                                    i6++;
                                }
                                if (z2) {
                                    eVar2.k.add(eVar2.l);
                                }
                            }
                            int length2 = eVar2.l.f4846b.split(",").length;
                        } else if (strArrSplit[0].equals("PARZUWEISUNG_DIR")) {
                            if (eVar2 != null) {
                                aVar.f4797d.add(eVar2);
                            }
                            eVar = new e();
                            strArrSplit[2].equals(eVar.j);
                            if (strArrSplit[2].equals("")) {
                                eVar.f4836a = i3;
                            } else {
                                eVar.f4836a = Integer.parseInt(strArrSplit[2], 16);
                            }
                            eVar.f4837b = strArrSplit[3];
                            eVar.f4838c = Integer.parseInt(strArrSplit[4], 16);
                            eVar.f4839d = strArrSplit[5];
                            eVar.f4840e = strArrSplit[6];
                            eVar.f4841f = strArrSplit[7];
                            eVar.f4842g = strArrSplit[8];
                            eVar.f4843h = strArrSplit[9];
                            eVar.f4844i = strArrSplit[11];
                        } else if (strArrSplit[0].equals("UNBELEGT1")) {
                            if (eVar2 != null) {
                                aVar.f4797d.add(eVar2);
                            }
                            eVar = new e();
                            strArrSplit[2].equals(eVar.j);
                            if (strArrSplit[2].equals("")) {
                                eVar.f4836a = i3;
                            } else {
                                eVar.f4836a = Integer.parseInt(strArrSplit[2], 16);
                            }
                            eVar.f4837b = strArrSplit[3];
                            eVar.f4838c = Integer.parseInt(strArrSplit[4], 16);
                            eVar.f4840e = strArrSplit[5];
                            eVar.f4841f = strArrSplit[6];
                            eVar.f4844i = "UNBELEGT";
                        } else {
                            c2 = 0;
                            if (strArrSplit[0].equals("UNBELEGT2")) {
                                eVar2.a();
                                e.a aVar6 = eVar2.l;
                                aVar6.f4846b = strArrSplit[2];
                                aVar6.f4847c = "UNBELEGT";
                                while (eVar2.l.f4846b.split(",").length != eVar2.f4838c) {
                                    StringBuilder sb4 = new StringBuilder();
                                    e.a aVar7 = eVar2.l;
                                    sb4.append(aVar7.f4846b);
                                    sb4.append(",");
                                    sb4.append(strArrSplit[2]);
                                    aVar7.f4846b = sb4.toString();
                                }
                                eVar2.k.add(eVar2.l);
                                int length3 = eVar2.l.f4846b.split(",").length;
                            }
                        }
                        aVar2 = aVar;
                    }
                    c2 = 0;
                    aVar2 = aVar;
                }
                eVar2 = eVar;
                c2 = 0;
                aVar2 = aVar;
            } catch (IOException e3) {
                e3.printStackTrace();
            }
            e3.printStackTrace();
            if (file == null && file.exists()) {
                file.delete();
                return;
            }
        }
        if (aVar2 != null) {
            if (eVar2 != null) {
                aVar2.f4797d.add(eVar2);
            }
            this.f4835b.add(aVar2);
        }
        if (file == null) {
        }
    }
}
