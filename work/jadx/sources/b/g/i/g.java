package b.g.i;

import android.content.Context;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.CancellationSignal;
import android.os.Handler;

/* JADX INFO: compiled from: FontsContractCompat.java */
/* JADX INFO: loaded from: classes.dex */
public class g {

    /* JADX INFO: compiled from: FontsContractCompat.java */
    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final int f3074a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final b[] f3075b;

        @Deprecated
        public a(int i2, b[] bVarArr) {
            this.f3074a = i2;
            this.f3075b = bVarArr;
        }

        static a a(int i2, b[] bVarArr) {
            return new a(i2, bVarArr);
        }

        public b[] b() {
            return this.f3075b;
        }

        public int c() {
            return this.f3074a;
        }
    }

    /* JADX INFO: compiled from: FontsContractCompat.java */
    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Uri f3076a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final int f3077b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final int f3078c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final boolean f3079d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final int f3080e;

        @Deprecated
        public b(Uri uri, int i2, int i3, boolean z, int i4) {
            this.f3076a = (Uri) b.g.k.h.f(uri);
            this.f3077b = i2;
            this.f3078c = i3;
            this.f3079d = z;
            this.f3080e = i4;
        }

        static b a(Uri uri, int i2, int i3, boolean z, int i4) {
            return new b(uri, i2, i3, z, i4);
        }

        public int b() {
            return this.f3080e;
        }

        public int c() {
            return this.f3077b;
        }

        public Uri d() {
            return this.f3076a;
        }

        public int e() {
            return this.f3078c;
        }

        public boolean f() {
            return this.f3079d;
        }
    }

    /* JADX INFO: compiled from: FontsContractCompat.java */
    public static class c {
        public void a(int i2) {
            throw null;
        }

        public void b(Typeface typeface) {
            throw null;
        }
    }

    public static Typeface a(Context context, CancellationSignal cancellationSignal, b[] bVarArr) {
        return b.g.e.e.b(context, cancellationSignal, bVarArr, 0);
    }

    public static a b(Context context, CancellationSignal cancellationSignal, e eVar) {
        return d.d(context, eVar, cancellationSignal);
    }

    public static Typeface c(Context context, e eVar, int i2, boolean z, int i3, Handler handler, c cVar) {
        b.g.i.b bVar = new b.g.i.b(cVar, handler);
        return z ? f.e(context, eVar, bVar, i2, i3) : f.d(context, eVar, i2, null, bVar);
    }
}
