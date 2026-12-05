package org.acra.e;

import android.content.Context;
import android.net.Uri;
import e.t.d.i;
import java.io.IOException;
import java.io.OutputStream;
import java.util.Map;
import org.acra.config.f;
import org.acra.i.m;
import org.acra.sender.HttpSender;

/* JADX INFO: compiled from: BinaryHttpRequest.kt */
/* JADX INFO: loaded from: classes.dex */
public final class b extends a<Uri> {
    private final Context j;
    public b(f fVar, Context context, String str, String str2, int i2, int i3, Map<String, String> map) {
        super(fVar, context, HttpSender.Method.PUT, str, str2, i2, i3, map);
        i.f(fVar, "config");
        i.f(context, "context");
        this.j = context;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // org.acra.e.a
    public String e(Context context, Uri uri) {
        i.f(context, "context");
        i.f(uri, "uri");
        return m.f7905a.c(context, uri);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // org.acra.e.a
    public void h(OutputStream outputStream, Uri uri) throws IOException {
        i.f(outputStream, "outputStream");
        i.f(uri, "content");
        m.f7905a.a(this.j, outputStream, uri);
    }
}
