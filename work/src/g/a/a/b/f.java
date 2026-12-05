package g.a.a.b;

/* JADX INFO: compiled from: StandardDecrypter.java */
/* JADX INFO: loaded from: classes.dex */
public class f implements c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private g.a.a.e.f f7380a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private byte[] f7381b = new byte[4];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private g.a.a.b.h.b f7382c;

    public f(g.a.a.e.f fVar, byte[] bArr) throws g.a.a.c.a {
        if (fVar == null) {
            throw new g.a.a.c.a("one of more of the input parameters were null in StandardDecryptor");
        }
        this.f7380a = fVar;
        this.f7382c = new g.a.a.b.h.b();
        b(bArr);
    }

    @Override // g.a.a.b.c
    public int a(byte[] bArr, int i2, int i3) throws g.a.a.c.a {
        if (i2 < 0 || i3 < 0) {
            throw new g.a.a.c.a("one of the input parameters were null in standard decrpyt data");
        }
        for (int i4 = i2; i4 < i2 + i3; i4++) {
            try {
                byte b2 = (byte) (((bArr[i4] & 255) ^ this.f7382c.b()) & 255);
                this.f7382c.d(b2);
                bArr[i4] = b2;
            } catch (Exception e2) {
                throw new g.a.a.c.a(e2);
            }
        }
        return i3;
    }

    public void b(byte[] bArr) throws g.a.a.c.a {
        byte[] bArrF = this.f7380a.f();
        byte[] bArr2 = this.f7381b;
        bArr2[3] = (byte) (bArrF[3] & 255);
        bArr2[2] = (byte) ((bArrF[3] >> 8) & 255);
        bArr2[1] = (byte) ((bArrF[3] >> 16) & 255);
        int i2 = 0;
        bArr2[0] = (byte) ((bArrF[3] >> 24) & 255);
        if (bArr2[2] > 0 || bArr2[1] > 0 || bArr2[0] > 0) {
            throw new IllegalStateException("Invalid CRC in File Header");
        }
        if (this.f7380a.q() == null || this.f7380a.q().length <= 0) {
            throw new g.a.a.c.a("Wrong password!", 5);
        }
        this.f7382c.c(this.f7380a.q());
        try {
            byte b2 = bArr[0];
            while (i2 < 12) {
                g.a.a.b.h.b bVar = this.f7382c;
                bVar.d((byte) (bVar.b() ^ b2));
                i2++;
                if (i2 != 12) {
                    b2 = bArr[i2];
                }
            }
        } catch (Exception e2) {
            throw new g.a.a.c.a(e2);
        }
    }
}
