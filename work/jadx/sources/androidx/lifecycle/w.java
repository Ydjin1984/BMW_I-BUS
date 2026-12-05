package androidx.lifecycle;

import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: compiled from: ViewModelStore.java */
/* JADX INFO: loaded from: classes.dex */
public class w {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final HashMap<String, u> f1780a = new HashMap<>();

    public final void a() {
        Iterator<u> it = this.f1780a.values().iterator();
        while (it.hasNext()) {
            it.next().a();
        }
        this.f1780a.clear();
    }

    final u b(String str) {
        return this.f1780a.get(str);
    }

    Set<String> c() {
        return new HashSet(this.f1780a.keySet());
    }

    final void d(String str, u uVar) {
        u uVarPut = this.f1780a.put(str, uVar);
        if (uVarPut != null) {
            uVarPut.d();
        }
    }
}
