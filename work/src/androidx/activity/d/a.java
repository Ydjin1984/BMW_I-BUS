package androidx.activity.d;

import android.content.Context;
import java.util.Iterator;
import java.util.Set;
import java.util.concurrent.CopyOnWriteArraySet;

/* JADX INFO: compiled from: ContextAwareHelper.java */
/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Set<b> f114a = new CopyOnWriteArraySet();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private volatile Context f115b;

    public void a(b bVar) {
        if (this.f115b != null) {
            bVar.a(this.f115b);
        }
        this.f114a.add(bVar);
    }

    public void b() {
        this.f115b = null;
    }

    public void c(Context context) {
        this.f115b = context;
        Iterator<b> it = this.f114a.iterator();
        while (it.hasNext()) {
            it.next().a(context);
        }
    }
}
