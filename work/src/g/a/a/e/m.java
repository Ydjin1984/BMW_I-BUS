package g.a.a.e;

import java.util.TimeZone;

/* JADX INFO: compiled from: ZipParameters.java */
/* JADX INFO: loaded from: classes.dex */
public class m implements Cloneable {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f7486c;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private char[] f7490g;
    private String j;
    private int l;
    private String m;
    private String n;
    private boolean o;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f7485b = 8;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f7487d = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f7489f = true;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f7488e = -1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f7491h = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f7492i = true;
    private TimeZone k = TimeZone.getDefault();

    public int a() {
        return this.f7491h;
    }

    public int b() {
        return this.f7486c;
    }

    public int c() {
        return this.f7485b;
    }

    public Object clone() {
        return super.clone();
    }

    public String d() {
        return this.m;
    }

    public int e() {
        return this.f7488e;
    }

    public String f() {
        return this.n;
    }

    public char[] g() {
        return this.f7490g;
    }

    public String h() {
        return this.j;
    }

    public int i() {
        return this.l;
    }

    public TimeZone j() {
        return this.k;
    }

    public boolean k() {
        return this.f7487d;
    }

    public boolean l() {
        return this.o;
    }

    public void m(int i2) {
        this.f7491h = i2;
    }

    public void n(int i2) {
        this.f7486c = i2;
    }

    public void o(int i2) {
        this.f7485b = i2;
    }

    public void p(boolean z) {
        this.f7487d = z;
    }

    public void q(int i2) {
        this.f7488e = i2;
    }

    public void r(String str) {
        if (str == null) {
            return;
        }
        s(str.toCharArray());
    }

    public void s(char[] cArr) {
        this.f7490g = cArr;
    }

    public void t(int i2) {
        this.l = i2;
    }
}
