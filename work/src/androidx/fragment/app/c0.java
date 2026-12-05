package androidx.fragment.app;

import android.util.Log;
import java.io.Writer;

/* JADX INFO: compiled from: LogWriter.java */
/* JADX INFO: loaded from: classes.dex */
final class c0 extends Writer {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f1486b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private StringBuilder f1487c = new StringBuilder(128);

    c0(String str) {
        this.f1486b = str;
    }

    private void a() {
        if (this.f1487c.length() > 0) {
            Log.d(this.f1486b, this.f1487c.toString());
            StringBuilder sb = this.f1487c;
            sb.delete(0, sb.length());
        }
    }

    @Override // java.io.Writer, java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        a();
    }

    @Override // java.io.Writer, java.io.Flushable
    public void flush() {
        a();
    }

    @Override // java.io.Writer
    public void write(char[] cArr, int i2, int i3) {
        for (int i4 = 0; i4 < i3; i4++) {
            char c2 = cArr[i2 + i4];
            if (c2 == '\n') {
                a();
            } else {
                this.f1487c.append(c2);
            }
        }
    }
}
