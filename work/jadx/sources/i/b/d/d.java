package i.b.d;

/* JADX INFO: compiled from: AesKeyWrapManagementAlgorithm.java */
/* JADX INFO: loaded from: classes.dex */
public class d extends q {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    int f7615h;

    /* JADX INFO: compiled from: AesKeyWrapManagementAlgorithm.java */
    public static class a extends d {
        public a() {
            super("A128KW", 16);
        }
    }

    /* JADX INFO: compiled from: AesKeyWrapManagementAlgorithm.java */
    public static class b extends d {
        public b() {
            super("A192KW", 24);
        }
    }

    /* JADX INFO: compiled from: AesKeyWrapManagementAlgorithm.java */
    public static class c extends d {
        public c() {
            super("A256KW", 32);
        }
    }

    public d(String str, int i2) {
        super("AESWrap", str);
        k("oct");
        j(i.b.i.g.SYMMETRIC);
        this.f7615h = i2;
    }

    @Override // i.b.c.a
    public boolean c() {
        int iP = p();
        String strG = g();
        return i.b.c.b.a("Cipher", strG) && e.a(strG, iP);
    }

    int p() {
        return this.f7615h;
    }
}
