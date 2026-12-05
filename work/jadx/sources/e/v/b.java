package e.v;

import e.p.w;
import java.util.NoSuchElementException;

/* JADX INFO: compiled from: ProgressionIterators.kt */
/* JADX INFO: loaded from: classes.dex */
public final class b extends w {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final int f7303b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final int f7304c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f7305d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f7306e;

    public b(int i2, int i3, int i4) {
        this.f7303b = i4;
        this.f7304c = i3;
        boolean z = true;
        if (i4 <= 0 ? i2 < i3 : i2 > i3) {
            z = false;
        }
        this.f7305d = z;
        this.f7306e = z ? i2 : i3;
    }

    @Override // e.p.w
    public int a() {
        int i2 = this.f7306e;
        if (i2 != this.f7304c) {
            this.f7306e = this.f7303b + i2;
        } else {
            if (!this.f7305d) {
                throw new NoSuchElementException();
            }
            this.f7305d = false;
        }
        return i2;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.f7305d;
    }
}
