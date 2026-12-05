package b.k.a;

import android.annotation.SuppressLint;
import android.text.Editable;
import androidx.emoji2.text.m;

/* JADX INFO: compiled from: EmojiEditableFactory.java */
/* JADX INFO: loaded from: classes.dex */
final class b extends Editable.Factory {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final Object f3323a = new Object();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static volatile Editable.Factory f3324b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static Class<?> f3325c;

    @SuppressLint({"PrivateApi"})
    private b() {
        try {
            f3325c = Class.forName("android.text.DynamicLayout$ChangeWatcher", false, getClass().getClassLoader());
        } catch (Throwable unused) {
        }
    }

    public static Editable.Factory getInstance() {
        if (f3324b == null) {
            synchronized (f3323a) {
                if (f3324b == null) {
                    f3324b = new b();
                }
            }
        }
        return f3324b;
    }

    @Override // android.text.Editable.Factory
    public Editable newEditable(CharSequence charSequence) {
        Class<?> cls = f3325c;
        return cls != null ? m.c(cls, charSequence) : super.newEditable(charSequence);
    }
}
