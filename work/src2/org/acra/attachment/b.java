package org.acra.attachment;

import android.content.Context;
import android.net.Uri;
import e.t.d.i;
import java.util.ArrayList;
import java.util.List;
import org.acra.config.f;

/* JADX INFO: compiled from: DefaultAttachmentProvider.kt */
/* JADX INFO: loaded from: classes.dex */
public final class b implements a {
    @Override // org.acra.attachment.a
    public List<Uri> a(Context context, f fVar) {
        Uri uri;
        i.f(context, "context");
        i.f(fVar, "configuration");
        List<String> listJ = fVar.j();
        ArrayList arrayList = new ArrayList();
        for (String str : listJ) {
            try {
                uri = Uri.parse(str);
            } catch (Exception e2) {
                org.acra.a.f7689d.e(org.acra.a.f7688c, "Failed to parse Uri " + str, e2);
                uri = null;
            }
            if (uri != null) {
                arrayList.add(uri);
            }
        }
        return arrayList;
    }
}
