package androidx.emoji2.text;

import android.content.Context;
import android.content.pm.PackageManager;
import android.database.ContentObserver;
import android.graphics.Typeface;
import android.os.Handler;
import java.nio.ByteBuffer;
import java.util.concurrent.Executor;
import java.util.concurrent.ThreadPoolExecutor;

/* JADX INFO: compiled from: FontRequestEmojiCompatConfig.java */
/* JADX INFO: loaded from: classes.dex */
public class j extends f.c {
    private static final a j = new a();

    /* JADX INFO: compiled from: FontRequestEmojiCompatConfig.java */
    public static class a {
        public Typeface a(Context context, b.g.i.g.b bVar) {
            return b.g.i.g.a(context, null, new b.g.i.g.b[]{bVar});
        }

        public b.g.i.g.a b(Context context, b.g.i.e eVar) {
            return b.g.i.g.b(context, null, eVar);
        }

        public void c(Context context, ContentObserver contentObserver) {
            context.getContentResolver().unregisterContentObserver(contentObserver);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: FontRequestEmojiCompatConfig.java */
    static class b implements f.g {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Context f1364a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final b.g.i.e f1365b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final a f1366c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final Object f1367d = new Object();

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private Handler f1368e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private Executor f1369f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private ThreadPoolExecutor f1370g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private c f1371h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        f.h f1372i;
        private ContentObserver j;
        private Runnable k;

        b(Context context, b.g.i.e eVar, a aVar) {
            b.g.k.h.g(context, "Context cannot be null");
            b.g.k.h.g(eVar, "FontRequest cannot be null");
            this.f1364a = context.getApplicationContext();
            this.f1365b = eVar;
            this.f1366c = aVar;
        }

        private void b() {
            synchronized (this.f1367d) {
                this.f1372i = null;
                ContentObserver contentObserver = this.j;
                if (contentObserver != null) {
                    this.f1366c.c(this.f1364a, contentObserver);
                    this.j = null;
                }
                Handler handler = this.f1368e;
                if (handler != null) {
                    handler.removeCallbacks(this.k);
                }
                this.f1368e = null;
                ThreadPoolExecutor threadPoolExecutor = this.f1370g;
                if (threadPoolExecutor != null) {
                    threadPoolExecutor.shutdown();
                }
                this.f1369f = null;
                this.f1370g = null;
            }
        }

        private b.g.i.g.b e() {
            try {
                b.g.i.g.a aVarB = this.f1366c.b(this.f1364a, this.f1365b);
                if (aVarB.c() == 0) {
                    b.g.i.g.b[] bVarArrB = aVarB.b();
                    if (bVarArrB == null || bVarArrB.length == 0) {
                        throw new RuntimeException("fetchFonts failed (empty result)");
                    }
                    return bVarArrB[0];
                }
                throw new RuntimeException("fetchFonts failed (" + aVarB.c() + ")");
            } catch (PackageManager.NameNotFoundException e2) {
                throw new RuntimeException("provider not found", e2);
            }
        }

        @Override // androidx.emoji2.text.f.g
        public void a(f.h hVar) {
            b.g.k.h.g(hVar, "LoaderCallback cannot be null");
            synchronized (this.f1367d) {
                this.f1372i = hVar;
            }
            d();
        }

        void c() {
            synchronized (this.f1367d) {
                if (this.f1372i == null) {
                    return;
                }
                try {
                    b.g.i.g.b bVarE = e();
                    int iB = bVarE.b();
                    if (iB == 2) {
                        synchronized (this.f1367d) {
                            if (this.f1371h != null) {
                                throw null;
                            }
                        }
                    }
                    if (iB != 0) {
                        throw new RuntimeException("fetchFonts result is not OK. (" + iB + ")");
                    }
                    try {
                        b.g.h.e.a("EmojiCompat.FontRequestEmojiCompatConfig.buildTypeface");
                        Typeface typefaceA = this.f1366c.a(this.f1364a, bVarE);
                        ByteBuffer byteBufferF = b.g.e.l.f(this.f1364a, null, bVarE.d());
                        if (byteBufferF == null || typefaceA == null) {
                            throw new RuntimeException("Unable to open file.");
                        }
                        l lVarB = l.b(typefaceA, byteBufferF);
                        b.g.h.e.b();
                        synchronized (this.f1367d) {
                            f.h hVar = this.f1372i;
                            if (hVar != null) {
                                hVar.b(lVarB);
                            }
                        }
                        b();
                    } catch (Throwable th) {
                        b.g.h.e.b();
                        throw th;
                    }
                } catch (Throwable th2) {
                    synchronized (this.f1367d) {
                        f.h hVar2 = this.f1372i;
                        if (hVar2 != null) {
                            hVar2.a(th2);
                        }
                        b();
                    }
                }
            }
        }

        void d() {
            synchronized (this.f1367d) {
                if (this.f1372i == null) {
                    return;
                }
                if (this.f1369f == null) {
                    ThreadPoolExecutor threadPoolExecutorA = d.a("emojiCompat");
                    this.f1370g = threadPoolExecutorA;
                    this.f1369f = threadPoolExecutorA;
                }
                this.f1369f.execute(new Runnable() { // from class: androidx.emoji2.text.a
                    @Override // java.lang.Runnable
                    public final void run() {
                        this.f1309b.c();
                    }
                });
            }
        }

        public void f(Executor executor) {
            synchronized (this.f1367d) {
                this.f1369f = executor;
            }
        }
    }

    /* JADX INFO: compiled from: FontRequestEmojiCompatConfig.java */
    public static abstract class c {
    }

    public j(Context context, b.g.i.e eVar) {
        super(new b(context, eVar, j));
    }

    public j c(Executor executor) {
        ((b) a()).f(executor);
        return this;
    }
}
