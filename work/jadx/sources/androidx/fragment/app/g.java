package androidx.fragment.app;

import android.content.Context;
import android.os.Bundle;
import android.view.View;

/* JADX INFO: compiled from: FragmentContainer.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class g {
    @Deprecated
    public Fragment e(Context context, String str, Bundle bundle) {
        return Fragment.e0(context, str, bundle);
    }

    public abstract View g(int i2);

    public abstract boolean h();
}
