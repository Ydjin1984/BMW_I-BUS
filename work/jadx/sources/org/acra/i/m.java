package org.acra.i;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import e.o;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import org.acra.attachment.AcraContentProvider;

/* JADX INFO: compiled from: UriUtils.kt */
/* JADX INFO: loaded from: classes.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final m f7905a = new m();

    private m() {
    }

    public final void a(Context context, OutputStream outputStream, Uri uri) throws IOException {
        e.t.d.i.f(context, "context");
        e.t.d.i.f(outputStream, "outputStream");
        e.t.d.i.f(uri, "uri");
        InputStream inputStreamOpenInputStream = context.getContentResolver().openInputStream(uri);
        if (inputStreamOpenInputStream != null) {
            e.s.a.a(inputStreamOpenInputStream, outputStream, 8192);
            return;
        }
        throw new FileNotFoundException("Could not open " + uri);
    }

    public final String b(Context context, Uri uri) throws IOException {
        e.t.d.i.f(context, "context");
        e.t.d.i.f(uri, "uri");
        Cursor cursorQuery = context.getContentResolver().query(uri, new String[]{"_display_name"}, null, null, null);
        if (cursorQuery != null) {
            try {
                if (cursorQuery.moveToFirst()) {
                    String string = cursorQuery.getString(cursorQuery.getColumnIndex("_display_name"));
                    e.t.d.i.e(string, "cursor.getString(cursor.…bleColumns.DISPLAY_NAME))");
                    e.s.b.a(cursorQuery, null);
                    return string;
                }
                o oVar = o.f7256a;
                e.s.b.a(cursorQuery, null);
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    e.s.b.a(cursorQuery, th);
                    throw th2;
                }
            }
        }
        throw new FileNotFoundException("Could not resolve filename of " + uri);
    }

    public final String c(Context context, Uri uri) {
        String type;
        e.t.d.i.f(context, "context");
        e.t.d.i.f(uri, "uri");
        return (!e.t.d.i.a(uri.getScheme(), "content") || (type = context.getContentResolver().getType(uri)) == null) ? AcraContentProvider.f7691b.c(uri) : type;
    }
}
