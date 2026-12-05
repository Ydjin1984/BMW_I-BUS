package c.b.a.a.a.a;

import android.content.Context;
import android.content.res.Resources;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.jar.JarEntry;
import java.util.jar.JarFile;

/* JADX INFO: loaded from: classes.dex */
public final class c {
    public static String a(Context context, a aVar) throws Throwable {
        long jK = aVar.k();
        int iM = aVar.m();
        String strJ = aVar.j();
        if (strJ.isEmpty()) {
            return b(context, "third_party_licenses", jK, iM);
        }
        String strD = d("res/raw/third_party_licenses", strJ, jK, iM);
        if (strD != null) {
            return strD;
        }
        StringBuilder sb = new StringBuilder(strJ.length() + 46);
        sb.append(strJ);
        sb.append(" does not contain res/raw/third_party_licenses");
        throw new RuntimeException(sb.toString());
    }

    private static String b(Context context, String str, long j, int i2) {
        Resources resources = context.getApplicationContext().getResources();
        return c(resources.openRawResource(resources.getIdentifier(str, "raw", resources.getResourcePackageName(d.f3900a))), j, i2);
    }

    private static String c(InputStream inputStream, long j, int i2) {
        byte[] bArr = new byte[1024];
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            inputStream.skip(j);
            if (i2 <= 0) {
                i2 = Integer.MAX_VALUE;
            }
            while (i2 > 0) {
                int i3 = inputStream.read(bArr, 0, Math.min(i2, 1024));
                if (i3 == -1) {
                    break;
                }
                byteArrayOutputStream.write(bArr, 0, i3);
                i2 -= i3;
            }
            inputStream.close();
            try {
                return byteArrayOutputStream.toString("UTF-8");
            } catch (UnsupportedEncodingException e2) {
                throw new RuntimeException("Unsupported encoding UTF8. This should always be supported.", e2);
            }
        } catch (IOException e3) {
            throw new RuntimeException("Failed to read license or metadata text.", e3);
        }
    }

    private static String d(String str, String str2, long j, int i2) throws Throwable {
        JarFile jarFile = null;
        try {
            try {
                JarFile jarFile2 = new JarFile(str2);
                try {
                    JarEntry jarEntry = jarFile2.getJarEntry(str);
                    if (jarEntry == null) {
                        try {
                            jarFile2.close();
                        } catch (IOException unused) {
                        }
                        return null;
                    }
                    String strC = c(jarFile2.getInputStream(jarEntry), j, i2);
                    try {
                        jarFile2.close();
                    } catch (IOException unused2) {
                    }
                    return strC;
                } catch (IOException e2) {
                    e = e2;
                    throw new RuntimeException("Failed to read license text.", e);
                } catch (Throwable th) {
                    th = th;
                    jarFile = jarFile2;
                    if (jarFile != null) {
                        try {
                            jarFile.close();
                        } catch (IOException unused3) {
                        }
                    }
                    throw th;
                }
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (IOException e3) {
            e = e3;
        }
    }

    public static ArrayList<a> e(Context context) {
        String[] strArrSplit = b(context.getApplicationContext(), "third_party_license_metadata", 0L, -1).split("\n");
        ArrayList<a> arrayList = new ArrayList<>(strArrSplit.length);
        for (String str : strArrSplit) {
            int iIndexOf = str.indexOf(32);
            String[] strArrSplit2 = str.substring(0, iIndexOf).split(":");
            boolean z = strArrSplit2.length == 2 && iIndexOf > 0;
            String strConcat = str.length() != 0 ? "Invalid license meta-data line:\n".concat(str) : new String("Invalid license meta-data line:\n");
            if (!z) {
                throw new IllegalStateException(String.valueOf(strConcat));
            }
            arrayList.add(a.l(str.substring(iIndexOf + 1), Long.parseLong(strArrSplit2[0]), Integer.parseInt(strArrSplit2[1]), ""));
        }
        Collections.sort(arrayList);
        return arrayList;
    }
}
