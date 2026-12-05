package org.acra.e;

import android.content.Context;
import android.net.Uri;
import e.i;
import e.t.d.g;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.PrintWriter;
import java.util.List;
import java.util.Map;
import org.acra.config.f;
import org.acra.i.m;
import org.acra.sender.HttpSender;

/* JADX INFO: compiled from: MultipartHttpRequest.kt */
/* JADX INFO: loaded from: classes.dex */
public final class d extends org.acra.e.a<i<? extends String, ? extends List<? extends Uri>>> {
    public static final a j = new a(null);
    private final Context k;
    private final String l;

    /* JADX INFO: compiled from: MultipartHttpRequest.kt */
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(g gVar) {
            this();
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(f fVar, Context context, String str, String str2, String str3, int i2, int i3, Map<String, String> map) {
        super(fVar, context, HttpSender.Method.POST, str2, str3, i2, i3, map);
        e.t.d.i.f(fVar, "config");
        e.t.d.i.f(context, "context");
        e.t.d.i.f(str, "contentType");
        this.k = context;
        this.l = str;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // org.acra.e.a
    /* JADX INFO: renamed from: j, reason: merged with bridge method [inline-methods] */
    public String e(Context context, i<String, ? extends List<? extends Uri>> iVar) {
        e.t.d.i.f(context, "context");
        e.t.d.i.f(iVar, "t");
        return "multipart/form-data; boundary=%&ACRA_REPORT_DIVIDER&%";
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // org.acra.e.a
    /* JADX INFO: renamed from: k, reason: merged with bridge method [inline-methods] */
    public void h(OutputStream outputStream, i<String, ? extends List<? extends Uri>> iVar) throws IOException {
        e.t.d.i.f(outputStream, "outputStream");
        e.t.d.i.f(iVar, "content");
        PrintWriter printWriter = new PrintWriter(new OutputStreamWriter(outputStream, "UTF-8"));
        printWriter.append((CharSequence) "\r\n--%&ACRA_REPORT_DIVIDER&%\r\n").format("Content-Disposition: form-data; name=\"%s\"; filename=\"%s\"\r\n", "ACRA_REPORT", "").format("Content-Type: %s\r\n", this.l).append((CharSequence) "\r\n").append((CharSequence) iVar.d());
        for (Uri uri : iVar.f()) {
            try {
                m mVar = m.f7905a;
                printWriter.append((CharSequence) "\r\n--%&ACRA_REPORT_DIVIDER&%\r\n").format("Content-Disposition: form-data; name=\"%s\"; filename=\"%s\"\r\n", "ACRA_ATTACHMENT", mVar.b(this.k, uri)).format("Content-Type: %s\r\n", mVar.c(this.k, uri)).append((CharSequence) "\r\n").flush();
                mVar.a(this.k, outputStream, uri);
            } catch (FileNotFoundException e2) {
                org.acra.a.f7689d.a(org.acra.a.f7688c, "Not sending attachment", e2);
            }
        }
        printWriter.append((CharSequence) "\r\n--%&ACRA_REPORT_DIVIDER&%--\r\n").flush();
    }
}
