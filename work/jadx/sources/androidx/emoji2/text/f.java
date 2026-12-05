package androidx.emoji2.text;

import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.view.KeyEvent;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputConnection;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.List;
import java.util.Set;
import java.util.concurrent.locks.ReadWriteLock;
import java.util.concurrent.locks.ReentrantReadWriteLock;

/* JADX INFO: compiled from: EmojiCompat.java */
/* JADX INFO: loaded from: classes.dex */
public class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final Object f1315a = new Object();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final Object f1316b = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static volatile f f1317c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Set<e> f1319e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final b f1322h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    final g f1323i;
    final boolean j;
    final boolean k;
    final int[] l;
    private final boolean m;
    private final int n;
    private final int o;
    private final d p;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final ReadWriteLock f1318d = new ReentrantReadWriteLock();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private volatile int f1320f = 3;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Handler f1321g = new Handler(Looper.getMainLooper());

    /* JADX INFO: compiled from: EmojiCompat.java */
    private static final class a extends b {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private volatile androidx.emoji2.text.h f1324b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private volatile l f1325c;

        /* JADX INFO: renamed from: androidx.emoji2.text.f$a$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: EmojiCompat.java */
        class C0025a extends h {
            C0025a() {
            }

            @Override // androidx.emoji2.text.f.h
            public void a(Throwable th) {
                a.this.f1327a.m(th);
            }

            @Override // androidx.emoji2.text.f.h
            public void b(l lVar) {
                a.this.d(lVar);
            }
        }

        a(f fVar) {
            super(fVar);
        }

        @Override // androidx.emoji2.text.f.b
        void a() {
            try {
                this.f1327a.f1323i.a(new C0025a());
            } catch (Throwable th) {
                this.f1327a.m(th);
            }
        }

        @Override // androidx.emoji2.text.f.b
        CharSequence b(CharSequence charSequence, int i2, int i3, int i4, boolean z) {
            return this.f1324b.h(charSequence, i2, i3, i4, z);
        }

        @Override // androidx.emoji2.text.f.b
        void c(EditorInfo editorInfo) {
            editorInfo.extras.putInt("android.support.text.emoji.emojiCompat_metadataVersion", this.f1325c.e());
            editorInfo.extras.putBoolean("android.support.text.emoji.emojiCompat_replaceAll", this.f1327a.j);
        }

        void d(l lVar) {
            if (lVar == null) {
                this.f1327a.m(new IllegalArgumentException("metadataRepo cannot be null"));
                return;
            }
            this.f1325c = lVar;
            l lVar2 = this.f1325c;
            i iVar = new i();
            d dVar = this.f1327a.p;
            f fVar = this.f1327a;
            this.f1324b = new androidx.emoji2.text.h(lVar2, iVar, dVar, fVar.k, fVar.l);
            this.f1327a.n();
        }
    }

    /* JADX INFO: compiled from: EmojiCompat.java */
    private static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final f f1327a;

        b(f fVar) {
            this.f1327a = fVar;
        }

        void a() {
            this.f1327a.n();
        }

        CharSequence b(CharSequence charSequence, int i2, int i3, int i4, boolean z) {
            return charSequence;
        }

        void c(EditorInfo editorInfo) {
        }
    }

    /* JADX INFO: compiled from: EmojiCompat.java */
    public static abstract class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final g f1328a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        boolean f1329b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        boolean f1330c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int[] f1331d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        Set<e> f1332e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        boolean f1333f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        int f1334g = -16711936;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        int f1335h = 0;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        d f1336i = new androidx.emoji2.text.h.b();

        protected c(g gVar) {
            b.g.k.h.g(gVar, "metadataLoader cannot be null.");
            this.f1328a = gVar;
        }

        protected final g a() {
            return this.f1328a;
        }

        public c b(int i2) {
            this.f1335h = i2;
            return this;
        }
    }

    /* JADX INFO: compiled from: EmojiCompat.java */
    public interface d {
        boolean a(CharSequence charSequence, int i2, int i3, int i4);
    }

    /* JADX INFO: compiled from: EmojiCompat.java */
    public static abstract class e {
        public void a(Throwable th) {
        }

        public void b() {
        }
    }

    /* JADX INFO: renamed from: androidx.emoji2.text.f$f, reason: collision with other inner class name */
    /* JADX INFO: compiled from: EmojiCompat.java */
    private static class RunnableC0026f implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final List<e> f1337b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final Throwable f1338c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final int f1339d;

        RunnableC0026f(e eVar, int i2) {
            this(Arrays.asList((e) b.g.k.h.g(eVar, "initCallback cannot be null")), i2, null);
        }

        @Override // java.lang.Runnable
        public void run() {
            int size = this.f1337b.size();
            int i2 = 0;
            if (this.f1339d != 1) {
                while (i2 < size) {
                    this.f1337b.get(i2).a(this.f1338c);
                    i2++;
                }
            } else {
                while (i2 < size) {
                    this.f1337b.get(i2).b();
                    i2++;
                }
            }
        }

        RunnableC0026f(Collection<e> collection, int i2) {
            this(collection, i2, null);
        }

        RunnableC0026f(Collection<e> collection, int i2, Throwable th) {
            b.g.k.h.g(collection, "initCallbacks cannot be null");
            this.f1337b = new ArrayList(collection);
            this.f1339d = i2;
            this.f1338c = th;
        }
    }

    /* JADX INFO: compiled from: EmojiCompat.java */
    public interface g {
        void a(h hVar);
    }

    /* JADX INFO: compiled from: EmojiCompat.java */
    public static abstract class h {
        public abstract void a(Throwable th);

        public abstract void b(l lVar);
    }

    /* JADX INFO: compiled from: EmojiCompat.java */
    static class i {
        i() {
        }

        androidx.emoji2.text.i a(androidx.emoji2.text.g gVar) {
            return new n(gVar);
        }
    }

    private f(c cVar) {
        this.j = cVar.f1329b;
        this.k = cVar.f1330c;
        this.l = cVar.f1331d;
        this.m = cVar.f1333f;
        this.n = cVar.f1334g;
        this.f1323i = cVar.f1328a;
        this.o = cVar.f1335h;
        this.p = cVar.f1336i;
        b.d.b bVar = new b.d.b();
        this.f1319e = bVar;
        Set<e> set = cVar.f1332e;
        if (set != null && !set.isEmpty()) {
            bVar.addAll(cVar.f1332e);
        }
        this.f1322h = Build.VERSION.SDK_INT < 19 ? new b(this) : new a(this);
        l();
    }

    public static f b() {
        f fVar;
        synchronized (f1315a) {
            fVar = f1317c;
            b.g.k.h.h(fVar != null, "EmojiCompat is not initialized.\n\nYou must initialize EmojiCompat prior to referencing the EmojiCompat instance.\n\nThe most likely cause of this error is disabling the EmojiCompatInitializer\neither explicitly in AndroidManifest.xml, or by including\nandroidx.emoji2:emoji2-bundled.\n\nAutomatic initialization is typically performed by EmojiCompatInitializer. If\nyou are not expecting to initialize EmojiCompat manually in your application,\nplease check to ensure it has not been removed from your APK's manifest. You can\ndo this in Android Studio using Build > Analyze APK.\n\nIn the APK Analyzer, ensure that the startup entry for\nEmojiCompatInitializer and InitializationProvider is present in\n AndroidManifest.xml. If it is missing or contains tools:node=\"remove\", and you\nintend to use automatic configuration, verify:\n\n  1. Your application does not include emoji2-bundled\n  2. All modules do not contain an exclusion manifest rule for\n     EmojiCompatInitializer or InitializationProvider. For more information\n     about manifest exclusions see the documentation for the androidx startup\n     library.\n\nIf you intend to use emoji2-bundled, please call EmojiCompat.init. You can\nlearn more in the documentation for BundledEmojiCompatConfig.\n\nIf you intended to perform manual configuration, it is recommended that you call\nEmojiCompat.init immediately on application startup.\n\nIf you still cannot resolve this issue, please open a bug with your specific\nconfiguration to help improve error message.");
        }
        return fVar;
    }

    public static boolean e(InputConnection inputConnection, Editable editable, int i2, int i3, boolean z) {
        if (Build.VERSION.SDK_INT >= 19) {
            return androidx.emoji2.text.h.c(inputConnection, editable, i2, i3, z);
        }
        return false;
    }

    public static boolean f(Editable editable, int i2, KeyEvent keyEvent) {
        if (Build.VERSION.SDK_INT >= 19) {
            return androidx.emoji2.text.h.d(editable, i2, keyEvent);
        }
        return false;
    }

    public static f g(c cVar) {
        f fVar = f1317c;
        if (fVar == null) {
            synchronized (f1315a) {
                fVar = f1317c;
                if (fVar == null) {
                    fVar = new f(cVar);
                    f1317c = fVar;
                }
            }
        }
        return fVar;
    }

    public static boolean h() {
        return f1317c != null;
    }

    private boolean j() {
        return d() == 1;
    }

    private void l() {
        this.f1318d.writeLock().lock();
        try {
            if (this.o == 0) {
                this.f1320f = 0;
            }
            this.f1318d.writeLock().unlock();
            if (d() == 0) {
                this.f1322h.a();
            }
        } catch (Throwable th) {
            this.f1318d.writeLock().unlock();
            throw th;
        }
    }

    public int c() {
        return this.n;
    }

    public int d() {
        this.f1318d.readLock().lock();
        try {
            return this.f1320f;
        } finally {
            this.f1318d.readLock().unlock();
        }
    }

    public boolean i() {
        return this.m;
    }

    public void k() {
        b.g.k.h.h(this.o == 1, "Set metadataLoadStrategy to LOAD_STRATEGY_MANUAL to execute manual loading");
        if (j()) {
            return;
        }
        this.f1318d.writeLock().lock();
        try {
            if (this.f1320f == 0) {
                this.f1318d.writeLock().unlock();
                return;
            }
            this.f1320f = 0;
            this.f1318d.writeLock().unlock();
            this.f1322h.a();
        } catch (Throwable th) {
            this.f1318d.writeLock().unlock();
            throw th;
        }
    }

    void m(Throwable th) {
        ArrayList arrayList = new ArrayList();
        this.f1318d.writeLock().lock();
        try {
            this.f1320f = 2;
            arrayList.addAll(this.f1319e);
            this.f1319e.clear();
            this.f1318d.writeLock().unlock();
            this.f1321g.post(new RunnableC0026f(arrayList, this.f1320f, th));
        } catch (Throwable th2) {
            this.f1318d.writeLock().unlock();
            throw th2;
        }
    }

    void n() {
        ArrayList arrayList = new ArrayList();
        this.f1318d.writeLock().lock();
        try {
            this.f1320f = 1;
            arrayList.addAll(this.f1319e);
            this.f1319e.clear();
            this.f1318d.writeLock().unlock();
            this.f1321g.post(new RunnableC0026f(arrayList, this.f1320f));
        } catch (Throwable th) {
            this.f1318d.writeLock().unlock();
            throw th;
        }
    }

    public CharSequence o(CharSequence charSequence) {
        return p(charSequence, 0, charSequence == null ? 0 : charSequence.length());
    }

    public CharSequence p(CharSequence charSequence, int i2, int i3) {
        return q(charSequence, i2, i3, Integer.MAX_VALUE);
    }

    public CharSequence q(CharSequence charSequence, int i2, int i3, int i4) {
        return r(charSequence, i2, i3, i4, 0);
    }

    public CharSequence r(CharSequence charSequence, int i2, int i3, int i4, int i5) {
        boolean z;
        b.g.k.h.h(j(), "Not initialized yet");
        b.g.k.h.d(i2, "start cannot be negative");
        b.g.k.h.d(i3, "end cannot be negative");
        b.g.k.h.d(i4, "maxEmojiCount cannot be negative");
        b.g.k.h.a(i2 <= i3, "start should be <= than end");
        if (charSequence == null) {
            return null;
        }
        b.g.k.h.a(i2 <= charSequence.length(), "start should be < than charSequence length");
        b.g.k.h.a(i3 <= charSequence.length(), "end should be < than charSequence length");
        if (charSequence.length() == 0 || i2 == i3) {
            return charSequence;
        }
        if (i5 != 1) {
            z = i5 != 2 ? this.j : false;
        } else {
            z = true;
        }
        return this.f1322h.b(charSequence, i2, i3, i4, z);
    }

    public void s(e eVar) {
        b.g.k.h.g(eVar, "initCallback cannot be null");
        this.f1318d.writeLock().lock();
        try {
            if (this.f1320f == 1 || this.f1320f == 2) {
                this.f1321g.post(new RunnableC0026f(eVar, this.f1320f));
            } else {
                this.f1319e.add(eVar);
            }
        } finally {
            this.f1318d.writeLock().unlock();
        }
    }

    public void t(e eVar) {
        b.g.k.h.g(eVar, "initCallback cannot be null");
        this.f1318d.writeLock().lock();
        try {
            this.f1319e.remove(eVar);
        } finally {
            this.f1318d.writeLock().unlock();
        }
    }

    public void u(EditorInfo editorInfo) {
        if (!j() || editorInfo == null) {
            return;
        }
        if (editorInfo.extras == null) {
            editorInfo.extras = new Bundle();
        }
        this.f1322h.c(editorInfo);
    }
}
