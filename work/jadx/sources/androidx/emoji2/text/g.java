package androidx.emoji2.text;

import android.annotation.SuppressLint;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;

/* JADX INFO: compiled from: EmojiMetadata.java */
/* JADX INFO: loaded from: classes.dex */
public class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final ThreadLocal<androidx.emoji2.text.o.a> f1340a = new ThreadLocal<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final int f1341b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final l f1342c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private volatile int f1343d = 0;

    g(l lVar, int i2) {
        this.f1342c = lVar;
        this.f1341b = i2;
    }

    private androidx.emoji2.text.o.a g() {
        ThreadLocal<androidx.emoji2.text.o.a> threadLocal = f1340a;
        androidx.emoji2.text.o.a aVar = threadLocal.get();
        if (aVar == null) {
            aVar = new androidx.emoji2.text.o.a();
            threadLocal.set(aVar);
        }
        this.f1342c.d().j(aVar, this.f1341b);
        return aVar;
    }

    public void a(Canvas canvas, float f2, float f3, Paint paint) {
        Typeface typefaceG = this.f1342c.g();
        Typeface typeface = paint.getTypeface();
        paint.setTypeface(typefaceG);
        canvas.drawText(this.f1342c.c(), this.f1341b * 2, 2, f2, f3, paint);
        paint.setTypeface(typeface);
    }

    public int b(int i2) {
        return g().h(i2);
    }

    public int c() {
        return g().i();
    }

    @SuppressLint({"KotlinPropertyAccess"})
    public int d() {
        return this.f1343d;
    }

    public short e() {
        return g().k();
    }

    public int f() {
        return g().l();
    }

    public short h() {
        return g().m();
    }

    public short i() {
        return g().n();
    }

    public boolean j() {
        return g().j();
    }

    @SuppressLint({"KotlinPropertyAccess"})
    public void k(boolean z) {
        this.f1343d = z ? 2 : 1;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(super.toString());
        sb.append(", id:");
        sb.append(Integer.toHexString(f()));
        sb.append(", codepoints:");
        int iC = c();
        for (int i2 = 0; i2 < iC; i2++) {
            sb.append(Integer.toHexString(b(i2)));
            sb.append(" ");
        }
        return sb.toString();
    }
}
