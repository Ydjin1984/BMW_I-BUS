package c.b.a.b.c0;

import android.graphics.RectF;
import java.util.Arrays;

/* JADX INFO: compiled from: AdjustedCornerSize.java */
/* JADX INFO: loaded from: classes.dex */
public final class b implements c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final c f3945a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final float f3946b;

    public b(float f2, c cVar) {
        while (cVar instanceof b) {
            cVar = ((b) cVar).f3945a;
            f2 += ((b) cVar).f3946b;
        }
        this.f3945a = cVar;
        this.f3946b = f2;
    }

    @Override // c.b.a.b.c0.c
    public float a(RectF rectF) {
        return Math.max(0.0f, this.f3945a.a(rectF) + this.f3946b);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        return this.f3945a.equals(bVar.f3945a) && this.f3946b == bVar.f3946b;
    }

    public int hashCode() {
        return Arrays.hashCode(new Object[]{this.f3945a, Float.valueOf(this.f3946b)});
    }
}
