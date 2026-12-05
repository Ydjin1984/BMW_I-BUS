package androidx.navigation;

import android.content.Intent;
import android.net.Uri;

/* JADX INFO: compiled from: NavDeepLinkRequest.java */
/* JADX INFO: loaded from: classes.dex */
public class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Uri f1868a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f1869b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final String f1870c;

    i(Intent intent) {
        this(intent.getData(), intent.getAction(), intent.getType());
    }

    public String a() {
        return this.f1869b;
    }

    public String b() {
        return this.f1870c;
    }

    public Uri c() {
        return this.f1868a;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("NavDeepLinkRequest");
        sb.append("{");
        if (this.f1868a != null) {
            sb.append(" uri=");
            sb.append(this.f1868a.toString());
        }
        if (this.f1869b != null) {
            sb.append(" action=");
            sb.append(this.f1869b);
        }
        if (this.f1870c != null) {
            sb.append(" mimetype=");
            sb.append(this.f1870c);
        }
        sb.append(" }");
        return sb.toString();
    }

    i(Uri uri, String str, String str2) {
        this.f1868a = uri;
        this.f1869b = str;
        this.f1870c = str2;
    }
}
