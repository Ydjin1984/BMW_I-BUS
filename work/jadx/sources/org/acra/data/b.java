package org.acra.data;

import e.i;
import e.k;
import e.p.b0;
import e.t.c.l;
import e.t.d.j;
import e.x.f;
import e.x.h;
import java.util.Iterator;
import java.util.Map;
import org.acra.ReportField;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: CrashReportData.kt */
/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final JSONObject f7843a;

    /* JADX INFO: compiled from: CrashReportData.kt */
    static final class a extends j implements l<String, i<? extends String, ? extends Object>> {
        a() {
            super(1);
        }

        @Override // e.t.c.l
        /* JADX INFO: renamed from: g, reason: merged with bridge method [inline-methods] */
        public final i<String, Object> f(String str) {
            b bVar = b.this;
            e.t.d.i.e(str, "it");
            return k.a(str, bVar.a(str));
        }
    }

    public b() {
        this.f7843a = new JSONObject();
    }

    private final void m(String str) {
        try {
            this.f7843a.put(str, "N/A");
        } catch (JSONException unused) {
        }
    }

    public final Object a(String str) {
        e.t.d.i.f(str, "key");
        return this.f7843a.opt(str);
    }

    public final String b(ReportField reportField) {
        e.t.d.i.f(reportField, "key");
        return this.f7843a.optString(reportField.toString());
    }

    public final synchronized void c(String str, int i2) {
        try {
            e.t.d.i.f(str, "key");
            try {
                this.f7843a.put(str, i2);
            } catch (JSONException unused) {
                org.acra.a.f7689d.f(org.acra.a.f7688c, "Failed to put value into CrashReportData: " + i2);
            }
        } catch (Throwable th) {
            throw th;
        }
    }

    public final synchronized void d(String str, long j) {
        try {
            e.t.d.i.f(str, "key");
            try {
                this.f7843a.put(str, j);
            } catch (JSONException unused) {
                org.acra.a.f7689d.f(org.acra.a.f7688c, "Failed to put value into CrashReportData: " + j);
            }
        } catch (Throwable th) {
            throw th;
        }
    }

    public final synchronized void e(String str, String str2) {
        try {
            e.t.d.i.f(str, "key");
            if (str2 == null) {
                m(str);
                return;
            }
            try {
                this.f7843a.put(str, str2);
            } catch (JSONException unused) {
                org.acra.a.f7689d.f(org.acra.a.f7688c, "Failed to put value into CrashReportData: " + str2);
            }
        } catch (Throwable th) {
            throw th;
        }
    }

    public final synchronized void f(String str, JSONObject jSONObject) {
        try {
            e.t.d.i.f(str, "key");
            if (jSONObject == null) {
                m(str);
                return;
            }
            try {
                this.f7843a.put(str, jSONObject);
            } catch (JSONException unused) {
                org.acra.a.f7689d.f(org.acra.a.f7688c, "Failed to put value into CrashReportData: " + jSONObject);
            }
        } catch (Throwable th) {
            throw th;
        }
    }

    public final synchronized void g(String str, boolean z) {
        try {
            e.t.d.i.f(str, "key");
            try {
                this.f7843a.put(str, z);
            } catch (JSONException unused) {
                org.acra.a.f7689d.f(org.acra.a.f7688c, "Failed to put value into CrashReportData: " + z);
            }
        } catch (Throwable th) {
            throw th;
        }
    }

    public final synchronized void h(ReportField reportField, int i2) {
        e.t.d.i.f(reportField, "key");
        c(reportField.toString(), i2);
    }

    public final synchronized void i(ReportField reportField, long j) {
        e.t.d.i.f(reportField, "key");
        d(reportField.toString(), j);
    }

    public final synchronized void j(ReportField reportField, String str) {
        e.t.d.i.f(reportField, "key");
        e(reportField.toString(), str);
    }

    public final synchronized void k(ReportField reportField, JSONObject jSONObject) {
        e.t.d.i.f(reportField, "key");
        f(reportField.toString(), jSONObject);
    }

    public final synchronized void l(ReportField reportField, boolean z) {
        e.t.d.i.f(reportField, "key");
        g(reportField.toString(), z);
    }

    public final String n() throws JSONException {
        try {
            return StringFormat.JSON.toFormattedString(this, e.p.j.d(), "", "", false);
        } catch (JSONException e2) {
            throw e2;
        } catch (Exception e3) {
            throw new JSONException(e3.getMessage());
        }
    }

    public final Map<String, Object> o() {
        Iterator<String> itKeys = this.f7843a.keys();
        e.t.d.i.e(itKeys, "content.keys()");
        return b0.o(h.d(f.a(itKeys), new a()));
    }

    public b(String str) {
        e.t.d.i.f(str, "json");
        this.f7843a = new JSONObject(str);
    }
}
