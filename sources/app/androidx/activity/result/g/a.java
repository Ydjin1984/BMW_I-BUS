package androidx.activity.result.g;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.Intent;

/* JADX INFO: compiled from: ActivityResultContract.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class a<I, O> {
    /* JADX INFO: compiled from: ActivityResultContract.java */
    public static final class C0008a<T> {
        @SuppressLint({"UnknownNullness"})
        private final T f146a;

        public C0008a(@SuppressLint({"UnknownNullness"}) T t) {
            this.f146a = t;
        }

        @SuppressLint({"UnknownNullness"})
        public T a() {
            return this.f146a;
        }
    }

    public abstract Intent a(Context context, @SuppressLint({"UnknownNullness"}) I i2);

    public C0008a<O> b(Context context, @SuppressLint({"UnknownNullness"}) I i2) {
        return null;
    }

    @SuppressLint({"UnknownNullness"})
    public abstract O c(int i2, Intent intent);
}
