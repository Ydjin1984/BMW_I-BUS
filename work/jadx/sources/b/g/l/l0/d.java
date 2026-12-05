package b.g.l.l0;

import android.content.ClipDescription;
import android.net.Uri;
import android.os.Build;
import android.view.inputmethod.InputContentInfo;

/* JADX INFO: compiled from: InputContentInfoCompat.java */
/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final c f3259a;

    /* JADX INFO: compiled from: InputContentInfoCompat.java */
    private static final class b implements c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Uri f3261a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final ClipDescription f3262b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final Uri f3263c;

        b(Uri uri, ClipDescription clipDescription, Uri uri2) {
            this.f3261a = uri;
            this.f3262b = clipDescription;
            this.f3263c = uri2;
        }

        @Override // b.g.l.l0.d.c
        public void a() {
        }

        @Override // b.g.l.l0.d.c
        public Uri b() {
            return this.f3263c;
        }

        @Override // b.g.l.l0.d.c
        public ClipDescription c() {
            return this.f3262b;
        }

        @Override // b.g.l.l0.d.c
        public Object d() {
            return null;
        }

        @Override // b.g.l.l0.d.c
        public Uri e() {
            return this.f3261a;
        }
    }

    /* JADX INFO: compiled from: InputContentInfoCompat.java */
    private interface c {
        void a();

        Uri b();

        ClipDescription c();

        Object d();

        Uri e();
    }

    public d(Uri uri, ClipDescription clipDescription, Uri uri2) {
        if (Build.VERSION.SDK_INT >= 25) {
            this.f3259a = new a(uri, clipDescription, uri2);
        } else {
            this.f3259a = new b(uri, clipDescription, uri2);
        }
    }

    public static d f(Object obj) {
        if (obj != null && Build.VERSION.SDK_INT >= 25) {
            return new d(new a(obj));
        }
        return null;
    }

    public Uri a() {
        return this.f3259a.e();
    }

    public ClipDescription b() {
        return this.f3259a.c();
    }

    public Uri c() {
        return this.f3259a.b();
    }

    public void d() {
        this.f3259a.a();
    }

    public Object e() {
        return this.f3259a.d();
    }

    /* JADX INFO: compiled from: InputContentInfoCompat.java */
    private static final class a implements c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final InputContentInfo f3260a;

        a(Object obj) {
            this.f3260a = (InputContentInfo) obj;
        }

        @Override // b.g.l.l0.d.c
        public void a() {
            this.f3260a.requestPermission();
        }

        @Override // b.g.l.l0.d.c
        public Uri b() {
            return this.f3260a.getLinkUri();
        }

        @Override // b.g.l.l0.d.c
        public ClipDescription c() {
            return this.f3260a.getDescription();
        }

        @Override // b.g.l.l0.d.c
        public Object d() {
            return this.f3260a;
        }

        @Override // b.g.l.l0.d.c
        public Uri e() {
            return this.f3260a.getContentUri();
        }

        a(Uri uri, ClipDescription clipDescription, Uri uri2) {
            this.f3260a = new InputContentInfo(uri, clipDescription, uri2);
        }
    }

    private d(c cVar) {
        this.f3259a = cVar;
    }
}
