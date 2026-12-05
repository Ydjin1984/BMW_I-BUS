package androidx.activity.result;

import android.annotation.SuppressLint;
import android.content.Intent;
import android.os.Bundle;
import android.util.Log;
import androidx.lifecycle.g;
import androidx.lifecycle.i;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Random;

/* JADX INFO: compiled from: ActivityResultRegistry.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Random f122a = new Random();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Map<Integer, String> f123b = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final Map<String, Integer> f124c = new HashMap();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Map<String, c> f125d = new HashMap();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    ArrayList<String> f126e = new ArrayList<>();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    final transient Map<String, b<?>> f127f = new HashMap();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    final Map<String, Object> f128g = new HashMap();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    final Bundle f129h = new Bundle();

    /* JADX INFO: Add missing generic type declarations: [I] */
    /* JADX INFO: compiled from: ActivityResultRegistry.java */
    class a<I> extends androidx.activity.result.c<I> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ String f130a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ int f131b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ androidx.activity.result.g.a f132c;

        a(String str, int i2, androidx.activity.result.g.a aVar) {
            this.f130a = str;
            this.f131b = i2;
            this.f132c = aVar;
        }

        @Override // androidx.activity.result.c
        public void b(I i2, androidx.core.app.c cVar) {
            d.this.f126e.add(this.f130a);
            Integer num = d.this.f124c.get(this.f130a);
            d.this.f(num != null ? num.intValue() : this.f131b, this.f132c, i2, cVar);
        }

        @Override // androidx.activity.result.c
        public void c() {
            d.this.k(this.f130a);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: compiled from: ActivityResultRegistry.java */
    static class b<O> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final androidx.activity.result.b<O> f134a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final androidx.activity.result.g.a<?, O> f135b;

        b(androidx.activity.result.b<O> bVar, androidx.activity.result.g.a<?, O> aVar) {
            this.f134a = bVar;
            this.f135b = aVar;
        }
    }

    /* JADX INFO: compiled from: ActivityResultRegistry.java */
    private static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final g f136a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final ArrayList<i> f137b;

        void a() {
            Iterator<i> it = this.f137b.iterator();
            while (it.hasNext()) {
                this.f136a.c(it.next());
            }
            this.f137b.clear();
        }
    }

    private void a(int i2, String str) {
        this.f123b.put(Integer.valueOf(i2), str);
        this.f124c.put(str, Integer.valueOf(i2));
    }

    private <O> void d(String str, int i2, Intent intent, b<O> bVar) {
        androidx.activity.result.b<O> bVar2;
        if (bVar != null && (bVar2 = bVar.f134a) != null) {
            bVar2.a(bVar.f135b.c(i2, intent));
        } else {
            this.f128g.remove(str);
            this.f129h.putParcelable(str, new androidx.activity.result.a(i2, intent));
        }
    }

    private int e() {
        int iNextInt = this.f122a.nextInt(2147418112);
        while (true) {
            int i2 = iNextInt + 65536;
            if (!this.f123b.containsKey(Integer.valueOf(i2))) {
                return i2;
            }
            iNextInt = this.f122a.nextInt(2147418112);
        }
    }

    private int j(String str) {
        Integer num = this.f124c.get(str);
        if (num != null) {
            return num.intValue();
        }
        int iE = e();
        a(iE, str);
        return iE;
    }

    public final boolean b(int i2, int i3, Intent intent) {
        String str = this.f123b.get(Integer.valueOf(i2));
        if (str == null) {
            return false;
        }
        this.f126e.remove(str);
        d(str, i3, intent, this.f127f.get(str));
        return true;
    }

    public final <O> boolean c(int i2, @SuppressLint({"UnknownNullness"}) O o) {
        androidx.activity.result.b<?> bVar;
        String str = this.f123b.get(Integer.valueOf(i2));
        if (str == null) {
            return false;
        }
        this.f126e.remove(str);
        b<?> bVar2 = this.f127f.get(str);
        if (bVar2 != null && (bVar = bVar2.f134a) != null) {
            bVar.a(o);
            return true;
        }
        this.f129h.remove(str);
        this.f128g.put(str, o);
        return true;
    }

    public abstract <I, O> void f(int i2, androidx.activity.result.g.a<I, O> aVar, @SuppressLint({"UnknownNullness"}) I i3, androidx.core.app.c cVar);

    public final void g(Bundle bundle) {
        if (bundle == null) {
            return;
        }
        ArrayList<Integer> integerArrayList = bundle.getIntegerArrayList("KEY_COMPONENT_ACTIVITY_REGISTERED_RCS");
        ArrayList<String> stringArrayList = bundle.getStringArrayList("KEY_COMPONENT_ACTIVITY_REGISTERED_KEYS");
        if (stringArrayList == null || integerArrayList == null) {
            return;
        }
        this.f126e = bundle.getStringArrayList("KEY_COMPONENT_ACTIVITY_LAUNCHED_KEYS");
        this.f122a = (Random) bundle.getSerializable("KEY_COMPONENT_ACTIVITY_RANDOM_OBJECT");
        this.f129h.putAll(bundle.getBundle("KEY_COMPONENT_ACTIVITY_PENDING_RESULT"));
        for (int i2 = 0; i2 < stringArrayList.size(); i2++) {
            String str = stringArrayList.get(i2);
            if (this.f124c.containsKey(str)) {
                Integer numRemove = this.f124c.remove(str);
                if (!this.f129h.containsKey(str)) {
                    this.f123b.remove(numRemove);
                }
            }
            a(integerArrayList.get(i2).intValue(), stringArrayList.get(i2));
        }
    }

    public final void h(Bundle bundle) {
        bundle.putIntegerArrayList("KEY_COMPONENT_ACTIVITY_REGISTERED_RCS", new ArrayList<>(this.f124c.values()));
        bundle.putStringArrayList("KEY_COMPONENT_ACTIVITY_REGISTERED_KEYS", new ArrayList<>(this.f124c.keySet()));
        bundle.putStringArrayList("KEY_COMPONENT_ACTIVITY_LAUNCHED_KEYS", new ArrayList<>(this.f126e));
        bundle.putBundle("KEY_COMPONENT_ACTIVITY_PENDING_RESULT", (Bundle) this.f129h.clone());
        bundle.putSerializable("KEY_COMPONENT_ACTIVITY_RANDOM_OBJECT", this.f122a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final <I, O> androidx.activity.result.c<I> i(String str, androidx.activity.result.g.a<I, O> aVar, androidx.activity.result.b<O> bVar) {
        int iJ = j(str);
        this.f127f.put(str, new b<>(bVar, aVar));
        if (this.f128g.containsKey(str)) {
            Object obj = this.f128g.get(str);
            this.f128g.remove(str);
            bVar.a(obj);
        }
        androidx.activity.result.a aVar2 = (androidx.activity.result.a) this.f129h.getParcelable(str);
        if (aVar2 != null) {
            this.f129h.remove(str);
            bVar.a(aVar.c(aVar2.k(), aVar2.j()));
        }
        return new a(str, iJ, aVar);
    }

    final void k(String str) {
        Integer numRemove;
        if (!this.f126e.contains(str) && (numRemove = this.f124c.remove(str)) != null) {
            this.f123b.remove(numRemove);
        }
        this.f127f.remove(str);
        if (this.f128g.containsKey(str)) {
            Log.w("ActivityResultRegistry", "Dropping pending result for request " + str + ": " + this.f128g.get(str));
            this.f128g.remove(str);
        }
        if (this.f129h.containsKey(str)) {
            Log.w("ActivityResultRegistry", "Dropping pending result for request " + str + ": " + this.f129h.getParcelable(str));
            this.f129h.remove(str);
        }
        c cVar = this.f125d.get(str);
        if (cVar != null) {
            cVar.a();
            this.f125d.remove(str);
        }
    }
}
