package c.b.a.b.c0;

import android.graphics.RectF;
import java.util.Arrays;

/* JADX INFO: compiled from: RelativeCornerSize.java */
/* JADX INFO: loaded from: classes.dex */
public final class i implements c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final float f3968a;

    public i(float f2) {
        this.f3968a = f2;
    }

    @Override // c.b.a.b.c0.c
    public float a(RectF rectF) {
        return this.f3968a * rectF.height();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof i) && this.f3968a == ((i) obj).f3968a;
    }

    public int hashCode() {
        return Arrays.hashCode(new Object[]{Float.valueOf(this.f3968a)});
    }
}
