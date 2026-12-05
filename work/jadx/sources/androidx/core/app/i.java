package androidx.core.app;

import android.app.Notification;
import android.app.PendingIntent;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.drawable.Icon;
import android.os.Build;
import android.os.Bundle;
import android.widget.RemoteViews;
import androidx.core.graphics.drawable.IconCompat;
import java.util.ArrayList;

/* JADX INFO: compiled from: NotificationCompat.java */
/* JADX INFO: loaded from: classes.dex */
public class i {

    /* JADX INFO: compiled from: NotificationCompat.java */
    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final Bundle f1097a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private IconCompat f1098b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final m[] f1099c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final m[] f1100d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private boolean f1101e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        boolean f1102f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private final int f1103g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private final boolean f1104h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        @Deprecated
        public int f1105i;
        public CharSequence j;
        public PendingIntent k;
        private boolean l;

        public PendingIntent a() {
            return this.k;
        }

        public boolean b() {
            return this.f1101e;
        }

        public m[] c() {
            return this.f1100d;
        }

        public Bundle d() {
            return this.f1097a;
        }

        public IconCompat e() {
            int i2;
            if (this.f1098b == null && (i2 = this.f1105i) != 0) {
                this.f1098b = IconCompat.g(null, "", i2);
            }
            return this.f1098b;
        }

        public m[] f() {
            return this.f1099c;
        }

        public int g() {
            return this.f1103g;
        }

        public boolean h() {
            return this.f1102f;
        }

        public CharSequence i() {
            return this.j;
        }

        public boolean j() {
            return this.l;
        }

        public boolean k() {
            return this.f1104h;
        }
    }

    /* JADX INFO: compiled from: NotificationCompat.java */
    public static final class b {

        /* JADX INFO: compiled from: NotificationCompat.java */
        private static class a {
            static Notification.BubbleMetadata a(b bVar) {
                if (bVar == null) {
                    return null;
                }
                throw null;
            }
        }

        /* JADX INFO: renamed from: androidx.core.app.i$b$b, reason: collision with other inner class name */
        /* JADX INFO: compiled from: NotificationCompat.java */
        private static class C0020b {
            static Notification.BubbleMetadata a(b bVar) {
                if (bVar == null) {
                    return null;
                }
                throw null;
            }
        }

        public static Notification.BubbleMetadata a(b bVar) {
            if (bVar == null) {
                return null;
            }
            int i2 = Build.VERSION.SDK_INT;
            if (i2 >= 30) {
                return C0020b.a(bVar);
            }
            if (i2 == 29) {
                return a.a(bVar);
            }
            return null;
        }
    }

    /* JADX INFO: compiled from: NotificationCompat.java */
    public static class c {
        boolean A;
        boolean B;
        String C;
        Bundle D;
        Notification G;
        RemoteViews H;
        RemoteViews I;
        RemoteViews J;
        String K;
        String M;
        androidx.core.content.b N;
        long O;
        boolean R;
        b S;
        Notification T;
        boolean U;
        Icon V;

        @Deprecated
        public ArrayList<String> W;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Context f1106a;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        CharSequence f1110e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        CharSequence f1111f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        PendingIntent f1112g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        PendingIntent f1113h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        RemoteViews f1114i;
        Bitmap j;
        CharSequence k;
        int l;
        int m;
        boolean o;
        d p;
        CharSequence q;
        CharSequence r;
        CharSequence[] s;
        int t;
        int u;
        boolean v;
        String w;
        boolean x;
        String y;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public ArrayList<a> f1107b = new ArrayList<>();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public ArrayList<l> f1108c = new ArrayList<>();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        ArrayList<a> f1109d = new ArrayList<>();
        boolean n = true;
        boolean z = false;
        int E = 0;
        int F = 0;
        int L = 0;
        int P = 0;
        int Q = 0;

        public c(Context context, String str) {
            Notification notification = new Notification();
            this.T = notification;
            this.f1106a = context;
            this.K = str;
            notification.when = System.currentTimeMillis();
            this.T.audioStreamType = -1;
            this.m = 0;
            this.W = new ArrayList<>();
            this.R = true;
        }

        protected static CharSequence c(CharSequence charSequence) {
            return (charSequence != null && charSequence.length() > 5120) ? charSequence.subSequence(0, 5120) : charSequence;
        }

        private Bitmap d(Bitmap bitmap) {
            if (bitmap == null || Build.VERSION.SDK_INT >= 27) {
                return bitmap;
            }
            Resources resources = this.f1106a.getResources();
            int dimensionPixelSize = resources.getDimensionPixelSize(b.g.b.f2985b);
            int dimensionPixelSize2 = resources.getDimensionPixelSize(b.g.b.f2984a);
            if (bitmap.getWidth() <= dimensionPixelSize && bitmap.getHeight() <= dimensionPixelSize2) {
                return bitmap;
            }
            double d2 = dimensionPixelSize;
            double dMax = Math.max(1, bitmap.getWidth());
            Double.isNaN(d2);
            Double.isNaN(dMax);
            double d3 = d2 / dMax;
            double d4 = dimensionPixelSize2;
            double dMax2 = Math.max(1, bitmap.getHeight());
            Double.isNaN(d4);
            Double.isNaN(dMax2);
            double dMin = Math.min(d3, d4 / dMax2);
            double width = bitmap.getWidth();
            Double.isNaN(width);
            int iCeil = (int) Math.ceil(width * dMin);
            double height = bitmap.getHeight();
            Double.isNaN(height);
            return Bitmap.createScaledBitmap(bitmap, iCeil, (int) Math.ceil(height * dMin), true);
        }

        private void j(int i2, boolean z) {
            if (z) {
                Notification notification = this.T;
                notification.flags = i2 | notification.flags;
            } else {
                Notification notification2 = this.T;
                notification2.flags = (i2 ^ (-1)) & notification2.flags;
            }
        }

        public Notification a() {
            return new j(this).b();
        }

        public Bundle b() {
            if (this.D == null) {
                this.D = new Bundle();
            }
            return this.D;
        }

        public c e(boolean z) {
            j(16, z);
            return this;
        }

        public c f(PendingIntent pendingIntent) {
            this.f1112g = pendingIntent;
            return this;
        }

        public c g(CharSequence charSequence) {
            this.f1111f = c(charSequence);
            return this;
        }

        public c h(CharSequence charSequence) {
            this.f1110e = c(charSequence);
            return this;
        }

        public c i(int i2) {
            Notification notification = this.T;
            notification.defaults = i2;
            if ((i2 & 4) != 0) {
                notification.flags |= 1;
            }
            return this;
        }

        public c k(Bitmap bitmap) {
            this.j = d(bitmap);
            return this;
        }

        public c l(int i2) {
            this.m = i2;
            return this;
        }

        public c m(int i2) {
            this.T.icon = i2;
            return this;
        }

        public c n(CharSequence charSequence) {
            this.T.tickerText = c(charSequence);
            return this;
        }

        public c o(long j) {
            this.T.when = j;
            return this;
        }
    }

    /* JADX INFO: compiled from: NotificationCompat.java */
    public static abstract class d {
    }

    public static Bundle a(Notification notification) {
        int i2 = Build.VERSION.SDK_INT;
        if (i2 >= 19) {
            return notification.extras;
        }
        if (i2 >= 16) {
            return k.c(notification);
        }
        return null;
    }
}
