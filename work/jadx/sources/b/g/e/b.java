package b.g.e;

import android.graphics.Insets;
import android.graphics.Rect;

/* JADX INFO: compiled from: Insets.java */
/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final b f3005a = new b(0, 0, 0, 0);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f3006b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f3007c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f3008d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f3009e;

    /* JADX INFO: compiled from: Insets.java */
    static class a {
        static Insets a(int i2, int i3, int i4, int i5) {
            return Insets.of(i2, i3, i4, i5);
        }
    }

    private b(int i2, int i3, int i4, int i5) {
        this.f3006b = i2;
        this.f3007c = i3;
        this.f3008d = i4;
        this.f3009e = i5;
    }

    public static b a(b bVar, b bVar2) {
        return b(Math.max(bVar.f3006b, bVar2.f3006b), Math.max(bVar.f3007c, bVar2.f3007c), Math.max(bVar.f3008d, bVar2.f3008d), Math.max(bVar.f3009e, bVar2.f3009e));
    }

    public static b b(int i2, int i3, int i4, int i5) {
        return (i2 == 0 && i3 == 0 && i4 == 0 && i5 == 0) ? f3005a : new b(i2, i3, i4, i5);
    }

    public static b c(Rect rect) {
        return b(rect.left, rect.top, rect.right, rect.bottom);
    }

    public static b d(Insets insets) {
        return b(insets.left, insets.top, insets.right, insets.bottom);
    }

    public Insets e() {
        return a.a(this.f3006b, this.f3007c, this.f3008d, this.f3009e);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || b.class != obj.getClass()) {
            return false;
        }
        b bVar = (b) obj;
        return this.f3009e == bVar.f3009e && this.f3006b == bVar.f3006b && this.f3008d == bVar.f3008d && this.f3007c == bVar.f3007c;
    }

    public int hashCode() {
        return (((((this.f3006b * 31) + this.f3007c) * 31) + this.f3008d) * 31) + this.f3009e;
    }

    public String toString() {
        return "Insets{left=" + this.f3006b + ", top=" + this.f3007c + ", right=" + this.f3008d + ", bottom=" + this.f3009e + '}';
    }
}
