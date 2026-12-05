package e.s;

import e.t.d.i;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/* JADX INFO: compiled from: IOStreams.kt */
/* JADX INFO: loaded from: classes.dex */
public final class a {
    public static final long a(InputStream inputStream, OutputStream outputStream, int i2) throws IOException {
        i.f(inputStream, "<this>");
        i.f(outputStream, "out");
        byte[] bArr = new byte[i2];
        int i3 = inputStream.read(bArr);
        long j = 0;
        while (i3 >= 0) {
            outputStream.write(bArr, 0, i3);
            j += (long) i3;
            i3 = inputStream.read(bArr);
        }
        return j;
    }
}
