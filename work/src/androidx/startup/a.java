package androidx.startup;

import android.content.ComponentName;
import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Bundle;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: compiled from: AppInitializer.java */
/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static volatile a f2375a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final Object f2376b = new Object();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    final Context f2379e;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final Set<Class<? extends b<?>>> f2378d = new HashSet();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final Map<Class<?>, Object> f2377c = new HashMap();

    a(Context context) {
        this.f2379e = context.getApplicationContext();
    }

    public static a c(Context context) {
        if (f2375a == null) {
            synchronized (f2376b) {
                if (f2375a == null) {
                    f2375a = new a(context);
                }
            }
        }
        return f2375a;
    }

    /* JADX WARN: Multi-variable type inference failed */
    void a() {
        try {
            try {
                b.r.a.a("Startup");
                Bundle bundle = this.f2379e.getPackageManager().getProviderInfo(new ComponentName(this.f2379e.getPackageName(), InitializationProvider.class.getName()), 128).metaData;
                String string = this.f2379e.getString(c.f2380a);
                if (bundle != null) {
                    HashSet hashSet = new HashSet();
                    for (String str : bundle.keySet()) {
                        if (string.equals(bundle.getString(str, null))) {
                            Class<?> cls = Class.forName(str);
                            if (b.class.isAssignableFrom(cls)) {
                                this.f2378d.add((Class<? extends b<?>>) cls);
                                b(cls, hashSet);
                            } else {
                                continue;
                            }
                        }
                    }
                }
                b.r.a.b();
            } catch (Throwable th) {
                b.r.a.b();
                throw th;
            }
        } catch (PackageManager.NameNotFoundException | ClassNotFoundException e2) {
            throw new d(e2);
        }
    }

    /* JADX WARN: Code duplicated, block: B:11:0x001f A[Catch: all -> 0x008c, TRY_LEAVE, TryCatch #2 {all -> 0x008c, blocks: (B:6:0x0009, B:7:0x0010, B:9:0x0017, B:11:0x001f, B:23:0x0066, B:24:0x006b, B:25:0x006c, B:29:0x0077, B:30:0x008b, B:12:0x0022, B:14:0x003a, B:15:0x003e, B:17:0x0044, B:19:0x0052, B:20:0x0056), top: B:42:0x0009, outer: #0, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:14:0x003a A[Catch: all -> 0x0065, TryCatch #1 {all -> 0x0065, blocks: (B:12:0x0022, B:14:0x003a, B:15:0x003e, B:17:0x0044, B:19:0x0052, B:20:0x0056), top: B:40:0x0022, outer: #2 }] */
    /* JADX WARN: Code duplicated, block: B:17:0x0044 A[Catch: all -> 0x0065, TryCatch #1 {all -> 0x0065, blocks: (B:12:0x0022, B:14:0x003a, B:15:0x003e, B:17:0x0044, B:19:0x0052, B:20:0x0056), top: B:40:0x0022, outer: #2 }] */
    /* JADX WARN: Code duplicated, block: B:25:0x006c A[Catch: all -> 0x008c, TRY_LEAVE, TryCatch #2 {all -> 0x008c, blocks: (B:6:0x0009, B:7:0x0010, B:9:0x0017, B:11:0x001f, B:23:0x0066, B:24:0x006b, B:25:0x006c, B:29:0x0077, B:30:0x008b, B:12:0x0022, B:14:0x003a, B:15:0x003e, B:17:0x0044, B:19:0x0052, B:20:0x0056), top: B:42:0x0009, outer: #0, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:29:0x0077 A[Catch: all -> 0x008c, TRY_ENTER, TryCatch #2 {all -> 0x008c, blocks: (B:6:0x0009, B:7:0x0010, B:9:0x0017, B:11:0x001f, B:23:0x0066, B:24:0x006b, B:25:0x006c, B:29:0x0077, B:30:0x008b, B:12:0x0022, B:14:0x003a, B:15:0x003e, B:17:0x0044, B:19:0x0052, B:20:0x0056), top: B:42:0x0009, outer: #0, inners: #1 }] */
    /* JADX WARN: Code duplicated, block: B:44:0x0052 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:46:0x003e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:9:0x0017 A[Catch: all -> 0x008c, TryCatch #2 {all -> 0x008c, blocks: (B:6:0x0009, B:7:0x0010, B:9:0x0017, B:11:0x001f, B:23:0x0066, B:24:0x006b, B:25:0x006c, B:29:0x0077, B:30:0x008b, B:12:0x0022, B:14:0x003a, B:15:0x003e, B:17:0x0044, B:19:0x0052, B:20:0x0056), top: B:42:0x0009, outer: #0, inners: #1 }] */
    <T> T b(Class<? extends b<?>> cls, Set<Class<?>> set) {
        T t;
        List<Class<? extends b<?>>> listA;
        synchronized (f2376b) {
            if (b.r.a.d()) {
                try {
                    b.r.a.a(cls.getSimpleName());
                    if (!set.contains(cls)) {
                        throw new IllegalStateException(String.format("Cannot initialize %s. Cycle detected.", cls.getName()));
                    }
                    if (this.f2377c.containsKey(cls)) {
                        t = (T) this.f2377c.get(cls);
                    } else {
                        set.add(cls);
                        try {
                            b<?> bVarNewInstance = cls.getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
                            listA = bVarNewInstance.a();
                            if (!listA.isEmpty()) {
                                for (Class<? extends b<?>> cls2 : listA) {
                                    if (!this.f2377c.containsKey(cls2)) {
                                        b(cls2, set);
                                    }
                                }
                            }
                            t = (T) bVarNewInstance.create(this.f2379e);
                            set.remove(cls);
                            this.f2377c.put(cls, t);
                        } catch (Throwable th) {
                            throw new d(th);
                        }
                    }
                    b.r.a.b();
                } catch (Throwable th2) {
                    b.r.a.b();
                    throw th2;
                }
            } else {
                if (!set.contains(cls)) {
                    throw new IllegalStateException(String.format("Cannot initialize %s. Cycle detected.", cls.getName()));
                }
                if (this.f2377c.containsKey(cls)) {
                    set.add(cls);
                    b<?> bVarNewInstance2 = cls.getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
                    listA = bVarNewInstance2.a();
                    if (!listA.isEmpty()) {
                        while (r2.hasNext()) {
                            if (!this.f2377c.containsKey(cls2)) {
                                b(cls2, set);
                            }
                        }
                    }
                    t = (T) bVarNewInstance2.create(this.f2379e);
                    set.remove(cls);
                    this.f2377c.put(cls, t);
                } else {
                    t = (T) this.f2377c.get(cls);
                }
                b.r.a.b();
            }
            throw th;
        }
        return t;
    }

    public <T> T d(Class<? extends b<T>> cls) {
        return (T) b(cls, new HashSet());
    }
}
