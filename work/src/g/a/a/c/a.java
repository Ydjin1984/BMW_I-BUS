package g.a.a.c;

/* JADX INFO: compiled from: ZipException.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends Exception {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f7396b;

    public a(String str) {
        super(str);
        this.f7396b = -1;
    }

    public a(String str, Throwable th) {
        super(str, th);
        this.f7396b = -1;
    }

    public a(String str, int i2) {
        super(str);
        this.f7396b = -1;
        this.f7396b = i2;
    }

    public a(String str, Throwable th, int i2) {
        super(str, th);
        this.f7396b = -1;
        this.f7396b = i2;
    }

    public a(Throwable th) {
        super(th);
        this.f7396b = -1;
    }
}
