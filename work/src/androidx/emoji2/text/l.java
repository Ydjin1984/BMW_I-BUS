package androidx.emoji2.text;

import android.graphics.Typeface;
import android.util.SparseArray;
import java.nio.ByteBuffer;

/* JADX INFO: compiled from: MetadataRepo.java */
/* JADX INFO: loaded from: classes.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final androidx.emoji2.text.o.b f1376a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final char[] f1377b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final a f1378c = new a(1024);

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Typeface f1379d;

    /* JADX INFO: compiled from: MetadataRepo.java */
    static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final SparseArray<a> f1380a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private g f1381b;

        private a() {
            this(1);
        }

        a a(int i2) {
            SparseArray<a> sparseArray = this.f1380a;
            if (sparseArray == null) {
                return null;
            }
            return sparseArray.get(i2);
        }

        final g b() {
            return this.f1381b;
        }

        void c(g gVar, int i2, int i3) {
            a aVarA = a(gVar.b(i2));
            if (aVarA == null) {
                aVarA = new a();
                this.f1380a.put(gVar.b(i2), aVarA);
            }
            if (i3 > i2) {
                aVarA.c(gVar, i2 + 1, i3);
            } else {
                aVarA.f1381b = gVar;
            }
        }

        a(int i2) {
            this.f1380a = new SparseArray<>(i2);
        }
    }

    private l(Typeface typeface, androidx.emoji2.text.o.b bVar) {
        this.f1379d = typeface;
        this.f1376a = bVar;
        this.f1377b = new char[bVar.k() * 2];
        a(bVar);
    }

    private void a(androidx.emoji2.text.o.b bVar) {
        int iK = bVar.k();
        for (int i2 = 0; i2 < iK; i2++) {
            g gVar = new g(this, i2);
            Character.toChars(gVar.f(), this.f1377b, i2 * 2);
            h(gVar);
        }
    }

    public static l b(Typeface typeface, ByteBuffer byteBuffer) {
        try {
            b.g.h.e.a("EmojiCompat.MetadataRepo.create");
            return new l(typeface, k.b(byteBuffer));
        } finally {
            b.g.h.e.b();
        }
    }

    public char[] c() {
        return this.f1377b;
    }

    public androidx.emoji2.text.o.b d() {
        return this.f1376a;
    }

    int e() {
        return this.f1376a.l();
    }

    a f() {
        return this.f1378c;
    }

    Typeface g() {
        return this.f1379d;
    }

    void h(g gVar) {
        b.g.k.h.g(gVar, "emoji metadata cannot be null");
        b.g.k.h.a(gVar.c() > 0, "invalid metadata codepoint length");
        this.f1378c.c(gVar, 0, gVar.c() - 1);
    }
}
