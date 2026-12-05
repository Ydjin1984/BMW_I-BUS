package androidx.emoji2.text.o;

import java.nio.ByteBuffer;

/* JADX INFO: compiled from: Table.java */
/* JADX INFO: loaded from: classes.dex */
public class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected int f1387a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected ByteBuffer f1388b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f1389c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f1390d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    d f1391e = d.a();

    protected int a(int i2) {
        return i2 + this.f1388b.getInt(i2);
    }

    protected int b(int i2) {
        if (i2 < this.f1390d) {
            return this.f1388b.getShort(this.f1389c + i2);
        }
        return 0;
    }

    protected void c(int i2, ByteBuffer byteBuffer) {
        this.f1388b = byteBuffer;
        if (byteBuffer == null) {
            this.f1387a = 0;
            this.f1389c = 0;
            this.f1390d = 0;
        } else {
            this.f1387a = i2;
            int i3 = i2 - byteBuffer.getInt(i2);
            this.f1389c = i3;
            this.f1390d = this.f1388b.getShort(i3);
        }
    }

    protected int d(int i2) {
        int i3 = i2 + this.f1387a;
        return i3 + this.f1388b.getInt(i3) + 4;
    }

    protected int e(int i2) {
        int i3 = i2 + this.f1387a;
        return this.f1388b.getInt(i3 + this.f1388b.getInt(i3));
    }
}
