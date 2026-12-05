package g.a.a.h;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.util.zip.CRC32;

/* JADX INFO: compiled from: CRCUtil.java */
/* JADX INFO: loaded from: classes.dex */
public class b {
    public static long a(String str, g.a.a.f.a aVar) throws Throwable {
        if (!e.v(str)) {
            throw new g.a.a.c.a("input file is null or empty, cannot calculate CRC for the file");
        }
        FileInputStream fileInputStream = null;
        try {
            try {
                e.d(str);
                FileInputStream fileInputStream2 = new FileInputStream(new File(str));
                try {
                    byte[] bArr = new byte[16384];
                    CRC32 crc32 = new CRC32();
                    while (true) {
                        int i2 = fileInputStream2.read(bArr);
                        if (i2 == -1) {
                            long value = crc32.getValue();
                            try {
                                fileInputStream2.close();
                                return value;
                            } catch (IOException unused) {
                                throw new g.a.a.c.a("error while closing the file after calculating crc");
                            }
                        }
                        crc32.update(bArr, 0, i2);
                        if (aVar != null) {
                            aVar.l(i2);
                            if (aVar.d()) {
                                aVar.i(3);
                                aVar.j(0);
                                try {
                                    fileInputStream2.close();
                                    return 0L;
                                } catch (IOException unused2) {
                                    throw new g.a.a.c.a("error while closing the file after calculating crc");
                                }
                            }
                        }
                    }
                } catch (IOException e2) {
                    e = e2;
                    throw new g.a.a.c.a(e);
                } catch (Exception e3) {
                    e = e3;
                    throw new g.a.a.c.a(e);
                } catch (Throwable th) {
                    th = th;
                    fileInputStream = fileInputStream2;
                    if (fileInputStream != null) {
                        try {
                            fileInputStream.close();
                        } catch (IOException unused3) {
                            throw new g.a.a.c.a("error while closing the file after calculating crc");
                        }
                    }
                    throw th;
                }
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (IOException e4) {
            e = e4;
        } catch (Exception e5) {
            e = e5;
        }
    }
}
