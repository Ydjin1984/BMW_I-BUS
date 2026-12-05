package org.acra.config;

import e.p.b0;
import java.util.List;
import java.util.Map;
import org.acra.security.TLS;
import org.acra.sender.HttpSender;

/* JADX INFO: compiled from: HttpSenderConfiguration.kt */
/* JADX INFO: loaded from: classes.dex */
public final class k implements c {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final boolean f7803b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final String f7804c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final String f7805d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final String f7806e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final HttpSender.Method f7807f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final int f7808g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final int f7809h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final boolean f7810i;
    private final Class<? extends org.acra.security.c> j;
    private final String k;
    private final Integer l;
    private final String m;
    private final boolean n;
    private final List<TLS> o;
    private final Map<String, String> p;

    /* JADX WARN: Multi-variable type inference failed */
    public k(boolean z, String str, String str2, String str3, HttpSender.Method method, int i2, int i3, boolean z2, Class<? extends org.acra.security.c> cls, String str4, Integer num, String str5, boolean z3, List<? extends TLS> list, Map<String, String> map) {
        e.t.d.i.f(str, "uri");
        e.t.d.i.f(method, "httpMethod");
        e.t.d.i.f(cls, "keyStoreFactoryClass");
        e.t.d.i.f(str5, "certificateType");
        e.t.d.i.f(list, "tlsProtocols");
        e.t.d.i.f(map, "httpHeaders");
        this.f7803b = z;
        this.f7804c = str;
        this.f7805d = str2;
        this.f7806e = str3;
        this.f7807f = method;
        this.f7808g = i2;
        this.f7809h = i3;
        this.f7810i = z2;
        this.j = cls;
        this.k = str4;
        this.l = num;
        this.m = str5;
        this.n = z3;
        this.o = list;
        this.p = map;
    }

    public final String a() {
        return this.f7805d;
    }

    @Override // org.acra.config.c
    public boolean b() {
        return this.f7803b;
    }

    public final String c() {
        return this.f7806e;
    }

    public final String d() {
        return this.k;
    }

    public final String f() {
        return this.m;
    }

    public final boolean g() {
        return this.n;
    }

    public final int h() {
        return this.f7808g;
    }

    public final boolean i() {
        return this.f7810i;
    }

    public final Map<String, String> j() {
        return this.p;
    }

    public final HttpSender.Method k() {
        return this.f7807f;
    }

    public final Class<? extends org.acra.security.c> l() {
        return this.j;
    }

    public final Integer m() {
        return this.l;
    }

    public final int n() {
        return this.f7809h;
    }

    public final List<TLS> o() {
        return this.o;
    }

    public final String p() {
        return this.f7804c;
    }

    public /* synthetic */ k(boolean z, String str, String str2, String str3, HttpSender.Method method, int i2, int i3, boolean z2, Class cls, String str4, Integer num, String str5, boolean z3, List list, Map map, int i4, e.t.d.g gVar) {
        this((i4 & 1) != 0 ? true : z, str, (i4 & 4) != 0 ? null : str2, (i4 & 8) != 0 ? null : str3, (i4 & 16) != 0 ? HttpSender.Method.POST : method, (i4 & 32) != 0 ? 5000 : i2, (i4 & 64) != 0 ? 20000 : i3, (i4 & 128) != 0 ? false : z2, (i4 & 256) != 0 ? org.acra.security.e.class : cls, (i4 & 512) != 0 ? null : str4, (i4 & 1024) != 0 ? null : num, (i4 & 2048) != 0 ? "X.509" : str5, (i4 & 4096) != 0 ? false : z3, (i4 & 8192) != 0 ? e.p.j.f(TLS.V1_3, TLS.V1_2, TLS.V1_1, TLS.V1) : list, (i4 & 16384) != 0 ? b0.g() : map);
    }
}
