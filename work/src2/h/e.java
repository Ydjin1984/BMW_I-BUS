package h;

import e.t.d.i;

/* JADX INFO: compiled from: Segment.kt */
/* JADX INFO: loaded from: classes.dex */
public final class e {
    public static final a f7531a = new a(null);
    public final byte[] f7532b;
    public int f7533c;
    public int f7534d;
    public boolean f7535e;
    public boolean f7536f;
    public e f7537g;
    public e f7538h;

    /* JADX INFO: compiled from: Segment.kt */
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(e.t.d.g gVar) {
            this();
        }
    }

    public e() {
        this.f7532b = new byte[8192];
        this.f7536f = true;
        this.f7535e = false;
    }

    public final e a() {
        e eVar = this.f7537g;
        if (eVar == this) {
            eVar = null;
        }
        e eVar2 = this.f7538h;
        if (eVar2 == null) {
            i.n();
        }
        eVar2.f7537g = this.f7537g;
        e eVar3 = this.f7537g;
        if (eVar3 == null) {
            i.n();
        }
        eVar3.f7538h = this.f7538h;
        this.f7537g = null;
        this.f7538h = null;
        return eVar;
    }

    public final e b(e eVar) {
        i.g(eVar, "segment");
        eVar.f7538h = this;
        eVar.f7537g = this.f7537g;
        e eVar2 = this.f7537g;
        if (eVar2 == null) {
            i.n();
        }
        eVar2.f7538h = eVar;
        this.f7537g = eVar;
        return eVar;
    }

    public final e c() {
        this.f7535e = true;
        return new e(this.f7532b, this.f7533c, this.f7534d, true, false);
    }

    public e(byte[] bArr, int i2, int i3, boolean z, boolean z2) {
        i.g(bArr, "data");
        this.f7532b = bArr;
        this.f7533c = i2;
        this.f7534d = i3;
        this.f7535e = z;
        this.f7536f = z2;
    }
}
