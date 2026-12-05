package g.a.a.h;

import g.a.a.e.f;
import g.a.a.e.l;
import java.io.File;
import java.io.UnsupportedEncodingException;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.TimeZone;

/* JADX INFO: compiled from: Zip4jUtil.java */
/* JADX INFO: loaded from: classes.dex */
public class e {
    public static void A(File file) {
    }

    public static boolean a(ArrayList arrayList, int i2) throws g.a.a.c.a {
        if (arrayList == null) {
            throw new g.a.a.c.a("input arraylist is null, cannot check types");
        }
        if (arrayList.size() <= 0) {
            return true;
        }
        boolean z = false;
        if (i2 == 1) {
            for (int i3 = 0; i3 < arrayList.size(); i3++) {
                if (!(arrayList.get(i3) instanceof File)) {
                    z = true;
                    break;
                }
            }
        } else if (i2 == 2) {
            for (int i4 = 0; i4 < arrayList.size(); i4++) {
                if (!(arrayList.get(i4) instanceof String)) {
                    z = true;
                    break;
                }
            }
        }
        return !z;
    }

    public static boolean b(File file) throws g.a.a.c.a {
        if (file != null) {
            return file.exists();
        }
        throw new g.a.a.c.a("cannot check if file exists: input file is null");
    }

    public static boolean c(String str) throws g.a.a.c.a {
        if (v(str)) {
            return b(new File(str));
        }
        throw new g.a.a.c.a("path is null");
    }

    public static boolean d(String str) throws g.a.a.c.a {
        if (!v(str)) {
            throw new g.a.a.c.a("path is null");
        }
        if (c(str)) {
            try {
                return new File(str).canRead();
            } catch (Exception unused) {
                throw new g.a.a.c.a("cannot read zip file");
            }
        }
        StringBuffer stringBuffer = new StringBuffer("file does not exist: ");
        stringBuffer.append(str);
        throw new g.a.a.c.a(stringBuffer.toString());
    }

    public static boolean e(String str) throws g.a.a.c.a {
        if (!v(str)) {
            throw new g.a.a.c.a(new NullPointerException("output path is null"));
        }
        File file = new File(str);
        if (file.exists()) {
            if (!file.isDirectory()) {
                throw new g.a.a.c.a("output folder is not valid");
            }
            if (file.canWrite()) {
                return true;
            }
            throw new g.a.a.c.a("no write access to output folder");
        }
        try {
            file.mkdirs();
            if (!file.isDirectory()) {
                throw new g.a.a.c.a("output folder is not valid");
            }
            if (file.canWrite()) {
                return true;
            }
            throw new g.a.a.c.a("no write access to destination folder");
        } catch (Exception unused) {
            throw new g.a.a.c.a("Cannot create destination folder");
        }
    }

    public static byte[] f(String str) throws g.a.a.c.a {
        try {
            String strH = h(str);
            if (strH.equals("Cp850")) {
                return str.getBytes("Cp850");
            }
            return strH.equals("UTF8") ? str.getBytes("UTF8") : str.getBytes();
        } catch (UnsupportedEncodingException unused) {
            return str.getBytes();
        } catch (Exception e2) {
            throw new g.a.a.c.a(e2);
        }
    }

    public static String g(byte[] bArr, boolean z) {
        if (!z) {
            return k(bArr);
        }
        try {
            return new String(bArr, "UTF8");
        } catch (UnsupportedEncodingException unused) {
            return new String(bArr);
        }
    }

    public static String h(String str) throws g.a.a.c.a {
        if (str == null) {
            throw new g.a.a.c.a("input string is null, cannot detect charset");
        }
        try {
            if (str.equals(new String(str.getBytes("Cp850"), "Cp850"))) {
                return "Cp850";
            }
            return str.equals(new String(str.getBytes("UTF8"), "UTF8")) ? "UTF8" : c.f7515a;
        } catch (UnsupportedEncodingException unused) {
            return c.f7515a;
        } catch (Exception unused2) {
            return c.f7515a;
        }
    }

    public static long i(int i2) {
        int i3 = (i2 & 31) * 2;
        int i4 = (i2 >> 5) & 63;
        int i5 = (i2 >> 11) & 31;
        int i6 = (i2 >> 16) & 31;
        int i7 = ((i2 >> 21) & 15) - 1;
        int i8 = ((i2 >> 25) & 127) + 1980;
        Calendar calendar = Calendar.getInstance();
        calendar.set(i8, i7, i6, i5, i4, i3);
        calendar.set(14, 0);
        return calendar.getTime().getTime();
    }

    public static long[] j() {
        return new long[]{67324752, 134695760, 33639248, 101010256, 84233040, 134630224, 134695760, 117853008, 101075792, 1, 39169};
    }

    public static String k(byte[] bArr) {
        try {
            return new String(bArr, "Cp850");
        } catch (UnsupportedEncodingException unused) {
            return new String(bArr);
        }
    }

    public static int l(String str) throws g.a.a.c.a {
        if (v(str)) {
            return m(str, h(str));
        }
        throw new g.a.a.c.a("input string is null, cannot calculate encoded String length");
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r3v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v10 */
    /* JADX WARN: Type inference failed for: r3v13 */
    /* JADX WARN: Type inference failed for: r3v14 */
    /* JADX WARN: Type inference failed for: r3v15 */
    /* JADX WARN: Type inference failed for: r3v3, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r3v5, types: [java.nio.ByteBuffer] */
    /* JADX WARN: Type inference failed for: r3v6, types: [java.nio.ByteBuffer] */
    public static int m(String str, String str2) throws g.a.a.c.a {
        if (!v(str)) {
            throw new g.a.a.c.a("input string is null, cannot calculate encoded String length");
        }
        if (!v(str2)) {
            throw new g.a.a.c.a("encoding is not defined, cannot calculate string length");
        }
        try {
            if (str2.equals("Cp850")) {
                str = ByteBuffer.wrap(str.getBytes("Cp850"));
            } else {
                str = str2.equals("UTF8") ? ByteBuffer.wrap(str.getBytes("UTF8")) : ByteBuffer.wrap(str.getBytes(str2));
            }
        } catch (UnsupportedEncodingException unused) {
            str = ByteBuffer.wrap(str.getBytes());
        } catch (Exception e2) {
            throw new g.a.a.c.a(e2);
        }
        return str.limit();
    }

    public static f n(l lVar, String str) throws g.a.a.c.a {
        if (lVar == null) {
            StringBuffer stringBuffer = new StringBuffer("zip model is null, cannot determine file header for fileName: ");
            stringBuffer.append(str);
            throw new g.a.a.c.a(stringBuffer.toString());
        }
        if (!v(str)) {
            StringBuffer stringBuffer2 = new StringBuffer("file name is null, cannot determine file header for fileName: ");
            stringBuffer2.append(str);
            throw new g.a.a.c.a(stringBuffer2.toString());
        }
        f fVarO = o(lVar, str);
        if (fVarO != null) {
            return fVarO;
        }
        String strReplaceAll = str.replaceAll("\\\\", "/");
        f fVarO2 = o(lVar, strReplaceAll);
        return fVarO2 == null ? o(lVar, strReplaceAll.replaceAll("/", "\\\\")) : fVarO2;
    }

    public static f o(l lVar, String str) throws g.a.a.c.a {
        if (lVar == null) {
            StringBuffer stringBuffer = new StringBuffer("zip model is null, cannot determine file header with exact match for fileName: ");
            stringBuffer.append(str);
            throw new g.a.a.c.a(stringBuffer.toString());
        }
        if (!v(str)) {
            StringBuffer stringBuffer2 = new StringBuffer("file name is null, cannot determine file header with exact match for fileName: ");
            stringBuffer2.append(str);
            throw new g.a.a.c.a(stringBuffer2.toString());
        }
        if (lVar.a() == null) {
            StringBuffer stringBuffer3 = new StringBuffer("central directory is null, cannot determine file header with exact match for fileName: ");
            stringBuffer3.append(str);
            throw new g.a.a.c.a(stringBuffer3.toString());
        }
        if (lVar.a().a() == null) {
            StringBuffer stringBuffer4 = new StringBuffer("file Headers are null, cannot determine file header with exact match for fileName: ");
            stringBuffer4.append(str);
            throw new g.a.a.c.a(stringBuffer4.toString());
        }
        if (lVar.a().a().size() <= 0) {
            return null;
        }
        ArrayList arrayListA = lVar.a().a();
        for (int i2 = 0; i2 < arrayListA.size(); i2++) {
            f fVar = (f) arrayListA.get(i2);
            String strL = fVar.l();
            if (v(strL) && str.equalsIgnoreCase(strL)) {
                return fVar;
            }
        }
        return null;
    }

    public static long p(File file) throws g.a.a.c.a {
        if (file == null) {
            throw new g.a.a.c.a("input file is null, cannot calculate file length");
        }
        if (file.isDirectory()) {
            return -1L;
        }
        return file.length();
    }

    public static String q(File file) throws g.a.a.c.a {
        if (file == null) {
            throw new g.a.a.c.a("input file is null, cannot get file name");
        }
        if (file.isDirectory()) {
            return null;
        }
        return file.getName();
    }

    public static int r(l lVar, f fVar) throws g.a.a.c.a {
        if (lVar == null || fVar == null) {
            throw new g.a.a.c.a("input parameters is null, cannot determine index of file header");
        }
        if (lVar.a() == null) {
            throw new g.a.a.c.a("central directory is null, ccannot determine index of file header");
        }
        if (lVar.a().a() == null) {
            throw new g.a.a.c.a("file Headers are null, cannot determine index of file header");
        }
        if (lVar.a().a().size() <= 0) {
            return -1;
        }
        String strL = fVar.l();
        if (!v(strL)) {
            throw new g.a.a.c.a("file name in file header is empty or null, cannot determine index of file header");
        }
        ArrayList arrayListA = lVar.a().a();
        for (int i2 = 0; i2 < arrayListA.size(); i2++) {
            String strL2 = ((f) arrayListA.get(i2)).l();
            if (v(strL2) && strL.equalsIgnoreCase(strL2)) {
                return i2;
            }
        }
        return -1;
    }

    public static long s(File file, TimeZone timeZone) throws g.a.a.c.a {
        if (file == null) {
            throw new g.a.a.c.a("input file is null, cannot read last modified file time");
        }
        if (file.exists()) {
            return file.lastModified();
        }
        throw new g.a.a.c.a("input file does not exist, cannot read last modified file time");
    }

    public static String t(String str, String str2, String str3) throws g.a.a.c.a {
        String strQ;
        if (!v(str)) {
            throw new g.a.a.c.a("input file path/name is empty, cannot calculate relative file name");
        }
        if (v(str3)) {
            String path = new File(str3).getPath();
            String str4 = c.f7516b;
            if (!path.endsWith(str4)) {
                StringBuffer stringBuffer = new StringBuffer(path);
                stringBuffer.append(str4);
                path = stringBuffer.toString();
            }
            String strSubstring = str.substring(path.length());
            if (strSubstring.startsWith(System.getProperty("file.separator"))) {
                strSubstring = strSubstring.substring(1);
            }
            File file = new File(str);
            if (file.isDirectory()) {
                StringBuffer stringBuffer2 = new StringBuffer(String.valueOf(strSubstring.replaceAll("\\\\", "/")));
                stringBuffer2.append("/");
                strQ = stringBuffer2.toString();
            } else {
                StringBuffer stringBuffer3 = new StringBuffer(String.valueOf(strSubstring.substring(0, strSubstring.lastIndexOf(file.getName())).replaceAll("\\\\", "/")));
                stringBuffer3.append(file.getName());
                strQ = stringBuffer3.toString();
            }
        } else {
            File file2 = new File(str);
            if (file2.isDirectory()) {
                StringBuffer stringBuffer4 = new StringBuffer(String.valueOf(file2.getName()));
                stringBuffer4.append("/");
                strQ = stringBuffer4.toString();
            } else {
                strQ = q(new File(str));
            }
        }
        if (v(str2)) {
            StringBuffer stringBuffer5 = new StringBuffer(String.valueOf(str2));
            stringBuffer5.append(strQ);
            strQ = stringBuffer5.toString();
        }
        if (v(strQ)) {
            return strQ;
        }
        throw new g.a.a.c.a("Error determining file name");
    }

    public static String u(String str) throws g.a.a.c.a {
        if (!v(str)) {
            throw new g.a.a.c.a("zip file name is empty or null, cannot determine zip file name");
        }
        if (str.indexOf(System.getProperty("file.separator")) >= 0) {
            str = str.substring(str.lastIndexOf(System.getProperty("file.separator")));
        }
        return str.indexOf(".") > 0 ? str.substring(0, str.lastIndexOf(".")) : str;
    }

    public static boolean v(String str) {
        return str != null && str.trim().length() > 0;
    }

    public static long w(long j) {
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(j);
        int i2 = calendar.get(1);
        if (i2 < 1980) {
            return 2162688L;
        }
        return (calendar.get(13) >> 1) | ((i2 - 1980) << 25) | ((calendar.get(2) + 1) << 21) | (calendar.get(5) << 16) | (calendar.get(11) << 11) | (calendar.get(12) << 5);
    }

    public static void x(File file) {
    }

    public static void y(File file) {
    }

    public static void z(File file) throws g.a.a.c.a {
        if (file == null) {
            throw new g.a.a.c.a("input file is null. cannot set read only file attribute");
        }
        if (file.exists()) {
            file.setReadOnly();
        }
    }
}
