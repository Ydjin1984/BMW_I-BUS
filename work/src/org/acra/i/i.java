package org.acra.i;

import e.p.r;
import e.y.p;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: compiled from: StreamReader.kt */
/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f7897a = new a(null);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final InputStream f7898b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f7899c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f7900d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private e.t.c.l<? super String, Boolean> f7901e;

    /* JADX INFO: compiled from: StreamReader.kt */
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(e.t.d.g gVar) {
            this();
        }
    }

    public i(InputStream inputStream, int i2, int i3, e.t.c.l<? super String, Boolean> lVar) {
        e.t.d.i.f(inputStream, "inputStream");
        this.f7898b = inputStream;
        this.f7899c = i2;
        this.f7900d = i3;
        this.f7901e = lVar;
    }

    private final String b() throws IOException {
        Reader inputStreamReader = new InputStreamReader(this.f7898b, e.y.c.f7317b);
        BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
        try {
            String strC = e.s.h.c(bufferedReader);
            e.s.b.a(bufferedReader, null);
            return strC;
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                e.s.b.a(bufferedReader, th);
                throw th2;
            }
        }
    }

    private final int c(InputStream inputStream, byte[] bArr, long j) {
        int i2;
        int i3 = 0;
        while (System.currentTimeMillis() < j && i3 < bArr.length && (i2 = inputStream.read(bArr, i3, Math.min(this.f7898b.available(), bArr.length - i3))) != -1) {
            i3 += i2;
        }
        return i3;
    }

    private final String d() throws IOException {
        long jCurrentTimeMillis = System.currentTimeMillis() + ((long) this.f7900d);
        InputStream inputStream = this.f7898b;
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            byte[] bArr = new byte[8192];
            while (true) {
                int iC = c(inputStream, bArr, jCurrentTimeMillis);
                if (iC == -1) {
                    String string = byteArrayOutputStream.toString();
                    e.s.b.a(inputStream, null);
                    e.t.d.i.e(string, "inputStream.use { input …tput.toString()\n        }");
                    return string;
                }
                byteArrayOutputStream.write(bArr, 0, iC);
            }
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                e.s.b.a(inputStream, th);
                throw th2;
            }
        }
    }

    public final String a() {
        String strB = this.f7900d == -1 ? b() : d();
        e.t.c.l<? super String, Boolean> lVar = this.f7901e;
        if (lVar != null) {
            List listH = p.H(strB, new String[]{"\\r?\\n"}, false, 0, 6, null);
            List arrayList = new ArrayList();
            for (Object obj : listH) {
                if (lVar.f(obj).booleanValue()) {
                    arrayList.add(obj);
                }
            }
            int i2 = this.f7899c;
            if (i2 != -1) {
                arrayList = r.v(arrayList, i2);
            }
            String strP = r.p(arrayList, "\n", null, null, 0, null, null, 62, null);
            if (strP != null) {
                return strP;
            }
        }
        if (this.f7899c == -1) {
            return strB;
        }
        return r.p(r.v(p.H(strB, new String[]{"\\r?\\n"}, false, 0, 6, null), this.f7899c), "\n", null, null, 0, null, null, 62, null);
    }

    public final i e(e.t.c.l<? super String, Boolean> lVar) {
        this.f7901e = lVar;
        return this;
    }

    public final i f(int i2) {
        this.f7899c = i2;
        return this;
    }

    public final i g(int i2) {
        this.f7900d = i2;
        return this;
    }

    public /* synthetic */ i(InputStream inputStream, int i2, int i3, e.t.c.l lVar, int i4, e.t.d.g gVar) {
        this(inputStream, (i4 & 2) != 0 ? -1 : i2, (i4 & 4) != 0 ? -1 : i3, (i4 & 8) != 0 ? null : lVar);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public i(String str) {
        this(new File(str));
        e.t.d.i.f(str, "filename");
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public i(File file) {
        this(new FileInputStream(file), 0, 0, null, 14, null);
        e.t.d.i.f(file, "file");
    }
}
