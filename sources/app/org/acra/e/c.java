package org.acra.e;

import android.content.Context;
import e.t.d.i;
import java.io.IOException;
import java.io.OutputStream;
import java.util.Map;
import org.acra.config.f;
import org.acra.sender.HttpSender;

/* JADX INFO: compiled from: DefaultHttpRequest.kt */
/* JADX INFO: loaded from: classes.dex */
public final class c extends a<String> {
    private final String j;
    public c(f fVar, Context context, HttpSender.Method method, String str, String str2, String str3, int i2, int i3, Map<String, String> map) {
        super(fVar, context, method, str2, str3, i2, i3, map);
        i.f(fVar, "config");
        i.f(context, "context");
        i.f(method, "method");
        i.f(str, "contentType");
        this.j = str;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // org.acra.e.a
    public String e(Context context, String str) {
        i.f(context, "context");
        i.f(str, "t");
        return this.j;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // org.acra.e.a
    public void h(OutputStream outputStream, String str) throws IOException {
        i.f(outputStream, "outputStream");
        i.f(str, "content");
        byte[] bytes = str.getBytes(e.y.c.f7317b);
        i.e(bytes, "this as java.lang.String).getBytes(charset)");
        outputStream.write(bytes);
    }
}
