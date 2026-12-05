package g.a.a.e;

import java.util.ArrayList;

/* JADX INFO: compiled from: FileHeader.java */
/* JADX INFO: loaded from: classes.dex */
public class f {
    private boolean A;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private int f7442a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f7443b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f7444c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private byte[] f7445d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f7446e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f7447f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private byte[] f7449h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private long f7450i;
    private int k;
    private int l;
    private int m;
    private byte[] n;
    private byte[] o;
    private long p;
    private String q;
    private String r;
    private boolean s;
    private boolean t;
    private char[] v;
    private boolean w;
    private k x;
    private a y;
    private ArrayList z;
    private int u = -1;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private long f7448g = 0;
    private long j = 0;

    public void A(long j) {
        this.f7450i = j;
    }

    public void B(int i2) {
        this.f7446e = i2;
    }

    public void C(long j) {
        this.f7448g = j;
    }

    public void D(byte[] bArr) {
        this.f7449h = bArr;
    }

    public void E(boolean z) {
        this.w = z;
    }

    public void F(boolean z) {
        this.s = z;
    }

    public void G(int i2) {
        this.m = i2;
    }

    public void H(boolean z) {
        this.t = z;
    }

    public void I(int i2) {
        this.u = i2;
    }

    public void J(byte[] bArr) {
        this.o = bArr;
    }

    public void K(ArrayList arrayList) {
        this.z = arrayList;
    }

    public void L(int i2) {
        this.l = i2;
    }

    public void M(String str) {
        this.r = str;
    }

    public void N(String str) {
        this.q = str;
    }

    public void O(int i2) {
        this.k = i2;
    }

    public void P(boolean z) {
        this.A = z;
    }

    public void Q(byte[] bArr) {
        this.f7445d = bArr;
    }

    public void R(byte[] bArr) {
        this.n = bArr;
    }

    public void S(int i2) {
        this.f7447f = i2;
    }

    public void T(long j) {
        this.p = j;
    }

    public void U(char[] cArr) {
        this.v = cArr;
    }

    public void V(int i2) {
        this.f7442a = i2;
    }

    public void W(long j) {
        this.j = j;
    }

    public void X(int i2) {
        this.f7443b = i2;
    }

    public void Y(int i2) {
        this.f7444c = i2;
    }

    public void Z(k kVar) {
        this.x = kVar;
    }

    public void a(l lVar, String str, h hVar, String str2, g.a.a.f.a aVar, boolean z) throws g.a.a.c.a {
        if (lVar == null) {
            throw new g.a.a.c.a("input zipModel is null");
        }
        if (!g.a.a.h.e.e(str)) {
            throw new g.a.a.c.a("Invalid output path");
        }
        new g.a.a.g.b(lVar).c(this, str, hVar, str2, aVar, z);
    }

    public a b() {
        return this.y;
    }

    public long c() {
        return this.f7450i;
    }

    public int d() {
        return this.f7446e;
    }

    public long e() {
        return this.f7448g & 4294967295L;
    }

    public byte[] f() {
        return this.f7449h;
    }

    public int g() {
        return this.m;
    }

    public int h() {
        return this.u;
    }

    public byte[] i() {
        return this.o;
    }

    public ArrayList j() {
        return this.z;
    }

    public int k() {
        return this.l;
    }

    public String l() {
        return this.q;
    }

    public int m() {
        return this.k;
    }

    public byte[] n() {
        return this.f7445d;
    }

    public int o() {
        return this.f7447f;
    }

    public long p() {
        return this.p;
    }

    public char[] q() {
        return this.v;
    }

    public int r() {
        return this.f7442a;
    }

    public long s() {
        return this.j;
    }

    public int t() {
        return this.f7443b;
    }

    public int u() {
        return this.f7444c;
    }

    public k v() {
        return this.x;
    }

    public boolean w() {
        return this.s;
    }

    public boolean x() {
        return this.t;
    }

    public boolean y() {
        return this.A;
    }

    public void z(a aVar) {
        this.y = aVar;
    }
}
