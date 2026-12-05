package g.a.a.f;

/* JADX INFO: compiled from: ProgressMonitor.java */
/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private int f7493a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private long f7494b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private long f7495c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f7496d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f7497e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f7498f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f7499g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Throwable f7500h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f7501i;
    private boolean j;

    public a() {
        e();
        this.f7496d = 0;
    }

    public void a(Throwable th) {
        e();
        this.f7499g = 2;
        this.f7500h = th;
    }

    public void b() {
        e();
        this.f7499g = 0;
    }

    public int c() {
        return this.f7493a;
    }

    public boolean d() {
        return this.f7501i;
    }

    public void e() {
        this.f7497e = -1;
        this.f7493a = 0;
        this.f7498f = null;
        this.f7494b = 0L;
        this.f7495c = 0L;
        this.f7496d = 0;
    }

    public void f(int i2) {
        this.f7497e = i2;
    }

    public void g(String str) {
        this.f7498f = str;
    }

    public void h(int i2) {
        this.f7496d = i2;
    }

    public void i(int i2) {
        this.f7499g = i2;
    }

    public void j(int i2) {
        this.f7493a = i2;
    }

    public void k(long j) {
        this.f7494b = j;
    }

    public void l(long j) {
        long j2 = this.f7495c + j;
        this.f7495c = j2;
        long j3 = this.f7494b;
        if (j3 > 0) {
            int i2 = (int) ((j2 * 100) / j3);
            this.f7496d = i2;
            if (i2 > 100) {
                this.f7496d = 100;
            }
        }
        while (this.j) {
            try {
                Thread.sleep(150L);
            } catch (InterruptedException unused) {
            }
        }
    }
}
