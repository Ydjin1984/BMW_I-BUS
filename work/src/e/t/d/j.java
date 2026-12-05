package e.t.d;

import java.io.Serializable;

/* JADX INFO: compiled from: Lambda.kt */
/* JADX INFO: loaded from: classes.dex */
public abstract class j<R> implements h<R>, Serializable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final int f7289b;

    public j(int i2) {
        this.f7289b = i2;
    }

    public String toString() {
        String strE = t.e(this);
        i.e(strE, "renderLambdaToString(this)");
        return strE;
    }
}
