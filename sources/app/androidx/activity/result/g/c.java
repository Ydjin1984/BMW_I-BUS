package androidx.activity.result.g;

import android.content.Context;
import android.content.Intent;

/* JADX INFO: compiled from: ActivityResultContracts.java */
/* JADX INFO: loaded from: classes.dex */
public final class c extends a<Intent, androidx.activity.result.a> {
    @Override // androidx.activity.result.g.a
    public Intent a(Context context, Intent intent) {
        return intent;
    }

    @Override // androidx.activity.result.g.a
    public androidx.activity.result.a c(int i2, Intent intent) {
        return new androidx.activity.result.a(i2, intent);
    }
}
