package androidx.activity.result;

import android.annotation.SuppressLint;

/* JADX INFO: compiled from: ActivityResultLauncher.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class c<I> {
    public void a(@SuppressLint({"UnknownNullness"}) I i2) {
        b(i2, null);
    }

    public abstract void b(@SuppressLint({"UnknownNullness"}) I i2, androidx.core.app.c cVar);

    public abstract void c();
}
