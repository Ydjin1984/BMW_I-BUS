package org.acra.sender;

import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.net.URL;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import org.acra.ReportField;
import org.acra.config.k;
import org.acra.data.StringFormat;
import org.acra.i.m;

/* JADX INFO: compiled from: HttpSender.kt */
/* JADX INFO: loaded from: classes.dex */
public class HttpSender implements g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final org.acra.config.f f7926a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final k f7927b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Uri f7928c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Method f7929d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final StringFormat f7930e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f7931f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f7932g;

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    /* JADX INFO: compiled from: HttpSender.kt */
    public static final class Method {
        public static final Method POST = new a("POST", 0);
        public static final Method PUT = new b("PUT", 1);
        private static final /* synthetic */ Method[] $VALUES = $values();

        /* JADX INFO: compiled from: HttpSender.kt */
        static final class a extends Method {
            a(String str, int i2) {
                super(str, i2, null);
            }

            @Override // org.acra.sender.HttpSender.Method
            public URL createURL(String str, org.acra.data.b bVar) {
                e.t.d.i.f(str, "baseUrl");
                e.t.d.i.f(bVar, "report");
                return new URL(str);
            }
        }

        /* JADX INFO: compiled from: HttpSender.kt */
        static final class b extends Method {
            b(String str, int i2) {
                super(str, i2, null);
            }

            @Override // org.acra.sender.HttpSender.Method
            public URL createURL(String str, org.acra.data.b bVar) {
                e.t.d.i.f(str, "baseUrl");
                e.t.d.i.f(bVar, "report");
                return new URL(str + "/" + bVar.b(ReportField.REPORT_ID));
            }
        }

        private static final /* synthetic */ Method[] $values() {
            return new Method[]{POST, PUT};
        }

        private Method(String str, int i2) {
            super(str, i2);
        }

        public /* synthetic */ Method(String str, int i2, e.t.d.g gVar) {
            this(str, i2);
        }

        public static Method valueOf(String str) {
            return (Method) Enum.valueOf(Method.class, str);
        }

        public static Method[] values() {
            return (Method[]) $VALUES.clone();
        }

        public abstract URL createURL(String str, org.acra.data.b bVar);
    }

    /* JADX INFO: compiled from: HttpSender.kt */
    public /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f7933a;

        static {
            int[] iArr = new int[Method.values().length];
            iArr[Method.POST.ordinal()] = 1;
            iArr[Method.PUT.ordinal()] = 2;
            f7933a = iArr;
        }
    }

    /* JADX INFO: compiled from: HttpSender.kt */
    static final class b extends e.t.d.j implements e.t.c.a<org.acra.attachment.a> {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final b f7934c = new b();

        b() {
            super(0);
        }

        @Override // e.t.c.a
        /* JADX INFO: renamed from: g, reason: merged with bridge method [inline-methods] */
        public final org.acra.attachment.a a() {
            return new org.acra.attachment.b();
        }
    }

    public HttpSender(org.acra.config.f fVar, Method method, StringFormat stringFormat, String str) {
        e.t.d.i.f(fVar, "config");
        this.f7926a = fVar;
        k kVar = (k) org.acra.config.b.b(fVar, k.class);
        this.f7927b = kVar;
        Uri uri = Uri.parse(str == null ? kVar.p() : str);
        e.t.d.i.e(uri, "parse(formUri ?: httpConfig.uri)");
        this.f7928c = uri;
        this.f7929d = method == null ? kVar.k() : method;
        this.f7930e = stringFormat == null ? fVar.x() : stringFormat;
    }

    private boolean e(String str) {
        if (str != null) {
            if ((str.length() > 0) && !e.t.d.i.a("ACRA-NULL-STRING", str)) {
                return true;
            }
        }
        return false;
    }

    @Override // org.acra.sender.g
    public void a(Context context, org.acra.data.b bVar) throws h {
        String str;
        String strC;
        e.t.d.i.f(context, "context");
        e.t.d.i.f(bVar, "errorContent");
        try {
            String string = this.f7928c.toString();
            e.t.d.i.e(string, "mFormUri.toString()");
            if (org.acra.a.f7687b) {
                org.acra.a.f7689d.g(org.acra.a.f7688c, "Connect to " + string);
            }
            String strA = this.f7931f;
            if (strA != null) {
                str = strA;
            } else if (e(this.f7927b.a())) {
                strA = this.f7927b.a();
                str = strA;
            } else {
                str = null;
            }
            String str2 = this.f7932g;
            if (str2 != null) {
                strC = str2;
            } else {
                strC = e(this.f7927b.c()) ? this.f7927b.c() : null;
            }
            h(this.f7926a, context, this.f7929d, this.f7930e.getMatchingHttpContentType(), str, strC, this.f7927b.h(), this.f7927b.n(), this.f7927b.j(), d(bVar, this.f7930e), this.f7929d.createURL(string, bVar), ((org.acra.attachment.a) org.acra.i.f.b(this.f7926a.i(), b.f7934c)).a(context, this.f7926a));
        } catch (Exception e2) {
            throw new h("Error while sending " + this.f7926a.x() + " report via Http " + this.f7929d.name(), e2);
        }
    }

    @Override // org.acra.sender.g
    public /* synthetic */ boolean b() {
        return f.a(this);
    }

    @Override // org.acra.sender.g
    public /* synthetic */ void c(Context context, org.acra.data.b bVar, Bundle bundle) {
        f.b(this, context, bVar, bundle);
    }

    protected String d(org.acra.data.b bVar, StringFormat stringFormat) {
        e.t.d.i.f(stringFormat, "format");
        e.t.d.i.c(bVar);
        return stringFormat.toFormattedString(bVar, this.f7926a.w(), "&", "\n", true);
    }

    protected void f(org.acra.config.f fVar, Context context, String str, String str2, String str3, int i2, int i3, Map<String, String> map, String str4, URL url, List<? extends Uri> list) throws IOException {
        e.t.d.i.f(fVar, "configuration");
        e.t.d.i.f(context, "context");
        e.t.d.i.f(str, "contentType");
        e.t.d.i.f(str4, "content");
        e.t.d.i.f(url, "url");
        e.t.d.i.f(list, "attachments");
        new org.acra.e.d(fVar, context, str, str2, str3, i2, i3, map).g(url, e.k.a(str4, list));
    }

    protected void g(org.acra.config.f fVar, Context context, String str, String str2, int i2, int i3, Map<String, String> map, URL url, Uri uri) throws IOException {
        e.t.d.i.f(fVar, "configuration");
        e.t.d.i.f(context, "context");
        e.t.d.i.f(url, "url");
        e.t.d.i.f(uri, "attachment");
        try {
            new org.acra.e.b(fVar, context, str, str2, i2, i3, map).g(new URL(url.toString() + "-" + m.f7905a.b(context, uri)), uri);
        } catch (FileNotFoundException e2) {
            org.acra.a.f7689d.d("Not sending attachment", e2);
        }
    }

    protected void h(org.acra.config.f fVar, Context context, Method method, String str, String str2, String str3, int i2, int i3, Map<String, String> map, String str4, URL url, List<? extends Uri> list) throws IOException {
        e.t.d.i.f(fVar, "configuration");
        e.t.d.i.f(context, "context");
        e.t.d.i.f(method, "method");
        e.t.d.i.f(str, "contentType");
        e.t.d.i.f(str4, "content");
        e.t.d.i.f(url, "url");
        e.t.d.i.f(list, "attachments");
        int i4 = a.f7933a[method.ordinal()];
        if (i4 == 1) {
            if (list.isEmpty()) {
                i(fVar, context, method, str, str2, str3, i2, i3, map, str4, url);
                return;
            } else {
                f(fVar, context, str, str2, str3, i2, i3, map, str4, url, list);
                return;
            }
        }
        if (i4 != 2) {
            return;
        }
        i(fVar, context, method, str, str2, str3, i2, i3, map, str4, url);
        Iterator<? extends Uri> it = list.iterator();
        while (it.hasNext()) {
            g(fVar, context, str2, str3, i2, i3, map, url, it.next());
        }
    }

    protected void i(org.acra.config.f fVar, Context context, Method method, String str, String str2, String str3, int i2, int i3, Map<String, String> map, String str4, URL url) throws IOException {
        e.t.d.i.f(fVar, "configuration");
        e.t.d.i.f(context, "context");
        e.t.d.i.f(method, "method");
        e.t.d.i.f(str, "contentType");
        e.t.d.i.f(str4, "content");
        e.t.d.i.f(url, "url");
        new org.acra.e.c(fVar, context, method, str, str2, str3, i2, i3, map).g(url, str4);
    }

    public /* synthetic */ HttpSender(org.acra.config.f fVar, Method method, StringFormat stringFormat, String str, int i2, e.t.d.g gVar) {
        this(fVar, method, stringFormat, (i2 & 8) != 0 ? null : str);
    }
}
