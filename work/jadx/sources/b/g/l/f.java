package b.g.l;

import android.content.ClipData;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.view.ContentInfo;
import java.util.Objects;

/* JADX INFO: compiled from: ContentInfoCompat.java */
/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final InterfaceC0055f f3176a;

    /* JADX INFO: compiled from: ContentInfoCompat.java */
    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final c f3177a;

        public a(ClipData clipData, int i2) {
            if (Build.VERSION.SDK_INT >= 31) {
                this.f3177a = new b(clipData, i2);
            } else {
                this.f3177a = new d(clipData, i2);
            }
        }

        public f a() {
            return this.f3177a.a();
        }

        public a b(Bundle bundle) {
            this.f3177a.b(bundle);
            return this;
        }

        public a c(int i2) {
            this.f3177a.d(i2);
            return this;
        }

        public a d(Uri uri) {
            this.f3177a.c(uri);
            return this;
        }
    }

    /* JADX INFO: compiled from: ContentInfoCompat.java */
    private static final class b implements c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final ContentInfo.Builder f3178a;

        b(ClipData clipData, int i2) {
            this.f3178a = new ContentInfo.Builder(clipData, i2);
        }

        @Override // b.g.l.f.c
        public f a() {
            return new f(new e(this.f3178a.build()));
        }

        @Override // b.g.l.f.c
        public void b(Bundle bundle) {
            this.f3178a.setExtras(bundle);
        }

        @Override // b.g.l.f.c
        public void c(Uri uri) {
            this.f3178a.setLinkUri(uri);
        }

        @Override // b.g.l.f.c
        public void d(int i2) {
            this.f3178a.setFlags(i2);
        }
    }

    /* JADX INFO: compiled from: ContentInfoCompat.java */
    private interface c {
        f a();

        void b(Bundle bundle);

        void c(Uri uri);

        void d(int i2);
    }

    /* JADX INFO: compiled from: ContentInfoCompat.java */
    private static final class d implements c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        ClipData f3179a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f3180b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f3181c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        Uri f3182d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        Bundle f3183e;

        d(ClipData clipData, int i2) {
            this.f3179a = clipData;
            this.f3180b = i2;
        }

        @Override // b.g.l.f.c
        public f a() {
            return new f(new g(this));
        }

        @Override // b.g.l.f.c
        public void b(Bundle bundle) {
            this.f3183e = bundle;
        }

        @Override // b.g.l.f.c
        public void c(Uri uri) {
            this.f3182d = uri;
        }

        @Override // b.g.l.f.c
        public void d(int i2) {
            this.f3181c = i2;
        }
    }

    /* JADX INFO: compiled from: ContentInfoCompat.java */
    private static final class e implements InterfaceC0055f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final ContentInfo f3184a;

        e(ContentInfo contentInfo) {
            this.f3184a = (ContentInfo) b.g.k.h.f(contentInfo);
        }

        @Override // b.g.l.f.InterfaceC0055f
        public ClipData a() {
            return this.f3184a.getClip();
        }

        @Override // b.g.l.f.InterfaceC0055f
        public int b() {
            return this.f3184a.getFlags();
        }

        @Override // b.g.l.f.InterfaceC0055f
        public ContentInfo c() {
            return this.f3184a;
        }

        @Override // b.g.l.f.InterfaceC0055f
        public int d() {
            return this.f3184a.getSource();
        }

        public String toString() {
            return "ContentInfoCompat{" + this.f3184a + "}";
        }
    }

    /* JADX INFO: renamed from: b.g.l.f$f, reason: collision with other inner class name */
    /* JADX INFO: compiled from: ContentInfoCompat.java */
    private interface InterfaceC0055f {
        ClipData a();

        int b();

        ContentInfo c();

        int d();
    }

    /* JADX INFO: compiled from: ContentInfoCompat.java */
    private static final class g implements InterfaceC0055f {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final ClipData f3185a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final int f3186b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final int f3187c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final Uri f3188d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final Bundle f3189e;

        g(d dVar) {
            this.f3185a = (ClipData) b.g.k.h.f(dVar.f3179a);
            this.f3186b = b.g.k.h.b(dVar.f3180b, 0, 5, "source");
            this.f3187c = b.g.k.h.e(dVar.f3181c, 1);
            this.f3188d = dVar.f3182d;
            this.f3189e = dVar.f3183e;
        }

        @Override // b.g.l.f.InterfaceC0055f
        public ClipData a() {
            return this.f3185a;
        }

        @Override // b.g.l.f.InterfaceC0055f
        public int b() {
            return this.f3187c;
        }

        @Override // b.g.l.f.InterfaceC0055f
        public ContentInfo c() {
            return null;
        }

        @Override // b.g.l.f.InterfaceC0055f
        public int d() {
            return this.f3186b;
        }

        public String toString() {
            String str;
            StringBuilder sb = new StringBuilder();
            sb.append("ContentInfoCompat{clip=");
            sb.append(this.f3185a.getDescription());
            sb.append(", source=");
            sb.append(f.e(this.f3186b));
            sb.append(", flags=");
            sb.append(f.a(this.f3187c));
            if (this.f3188d == null) {
                str = "";
            } else {
                str = ", hasLinkUri(" + this.f3188d.toString().length() + ")";
            }
            sb.append(str);
            sb.append(this.f3189e != null ? ", hasExtras" : "");
            sb.append("}");
            return sb.toString();
        }
    }

    f(InterfaceC0055f interfaceC0055f) {
        this.f3176a = interfaceC0055f;
    }

    static String a(int i2) {
        return (i2 & 1) != 0 ? "FLAG_CONVERT_TO_PLAIN_TEXT" : String.valueOf(i2);
    }

    static String e(int i2) {
        if (i2 == 0) {
            return "SOURCE_APP";
        }
        if (i2 == 1) {
            return "SOURCE_CLIPBOARD";
        }
        if (i2 == 2) {
            return "SOURCE_INPUT_METHOD";
        }
        if (i2 == 3) {
            return "SOURCE_DRAG_AND_DROP";
        }
        if (i2 != 4) {
            return i2 != 5 ? String.valueOf(i2) : "SOURCE_PROCESS_TEXT";
        }
        return "SOURCE_AUTOFILL";
    }

    public static f g(ContentInfo contentInfo) {
        return new f(new e(contentInfo));
    }

    public ClipData b() {
        return this.f3176a.a();
    }

    public int c() {
        return this.f3176a.b();
    }

    public int d() {
        return this.f3176a.d();
    }

    public ContentInfo f() {
        ContentInfo contentInfoC = this.f3176a.c();
        Objects.requireNonNull(contentInfoC);
        return contentInfoC;
    }

    public String toString() {
        return this.f3176a.toString();
    }
}
