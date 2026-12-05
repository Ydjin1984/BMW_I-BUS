package e.t.d;

import e.p.a0;
import e.p.b0;
import e.t.c.w;
import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: compiled from: ClassReference.kt */
/* JADX INFO: loaded from: classes.dex */
public final class e implements e.w.b<Object>, d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f7281a = new a(null);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final Map<Class<?>, Integer> f7282b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final HashMap<String, String> f7283c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final HashMap<String, String> f7284d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final HashMap<String, String> f7285e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final Map<String, String> f7286f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final Class<?> f7287g;

    /* JADX INFO: compiled from: ClassReference.kt */
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(g gVar) {
            this();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    static {
        int i2 = 0;
        List listF = e.p.j.f(e.t.c.a.class, e.t.c.l.class, e.t.c.p.class, e.t.c.q.class, e.t.c.r.class, e.t.c.s.class, e.t.c.t.class, e.t.c.u.class, e.t.c.v.class, w.class, e.t.c.b.class, e.t.c.c.class, e.t.c.d.class, e.t.c.e.class, e.t.c.f.class, e.t.c.g.class, e.t.c.h.class, e.t.c.i.class, e.t.c.j.class, e.t.c.k.class, e.t.c.m.class, e.t.c.n.class, e.t.c.o.class);
        ArrayList arrayList = new ArrayList(e.p.k.i(listF, 10));
        for (Object obj : listF) {
            int i3 = i2 + 1;
            if (i2 < 0) {
                e.p.j.h();
            }
            arrayList.add(e.k.a((Class) obj, Integer.valueOf(i2)));
            i2 = i3;
        }
        f7282b = b0.l(arrayList);
        HashMap<String, String> map = new HashMap<>();
        map.put("boolean", "kotlin.Boolean");
        map.put("char", "kotlin.Char");
        map.put("byte", "kotlin.Byte");
        map.put("short", "kotlin.Short");
        map.put("int", "kotlin.Int");
        map.put("float", "kotlin.Float");
        map.put("long", "kotlin.Long");
        map.put("double", "kotlin.Double");
        f7283c = map;
        HashMap<String, String> map2 = new HashMap<>();
        map2.put("java.lang.Boolean", "kotlin.Boolean");
        map2.put("java.lang.Character", "kotlin.Char");
        map2.put("java.lang.Byte", "kotlin.Byte");
        map2.put("java.lang.Short", "kotlin.Short");
        map2.put("java.lang.Integer", "kotlin.Int");
        map2.put("java.lang.Float", "kotlin.Float");
        map2.put("java.lang.Long", "kotlin.Long");
        map2.put("java.lang.Double", "kotlin.Double");
        f7284d = map2;
        HashMap<String, String> map3 = new HashMap<>();
        map3.put("java.lang.Object", "kotlin.Any");
        map3.put("java.lang.String", "kotlin.String");
        map3.put("java.lang.CharSequence", "kotlin.CharSequence");
        map3.put("java.lang.Throwable", "kotlin.Throwable");
        map3.put("java.lang.Cloneable", "kotlin.Cloneable");
        map3.put("java.lang.Number", "kotlin.Number");
        map3.put("java.lang.Comparable", "kotlin.Comparable");
        map3.put("java.lang.Enum", "kotlin.Enum");
        map3.put("java.lang.annotation.Annotation", "kotlin.Annotation");
        map3.put("java.lang.Iterable", "kotlin.collections.Iterable");
        map3.put("java.util.Iterator", "kotlin.collections.Iterator");
        map3.put("java.util.Collection", "kotlin.collections.Collection");
        map3.put("java.util.List", "kotlin.collections.List");
        map3.put("java.util.Set", "kotlin.collections.Set");
        map3.put("java.util.ListIterator", "kotlin.collections.ListIterator");
        map3.put("java.util.Map", "kotlin.collections.Map");
        map3.put("java.util.Map$Entry", "kotlin.collections.Map.Entry");
        map3.put("kotlin.jvm.internal.StringCompanionObject", "kotlin.String.Companion");
        map3.put("kotlin.jvm.internal.EnumCompanionObject", "kotlin.Enum.Companion");
        map3.putAll(map);
        map3.putAll(map2);
        Collection<String> collectionValues = map.values();
        i.e(collectionValues, "primitiveFqNames.values");
        for (String str : collectionValues) {
            StringBuilder sb = new StringBuilder();
            sb.append("kotlin.jvm.internal.");
            i.e(str, "kotlinName");
            sb.append(e.y.p.K(str, '.', null, 2, null));
            sb.append("CompanionObject");
            e.i iVarA = e.k.a(sb.toString(), str + ".Companion");
            map3.put(iVarA.d(), iVarA.f());
        }
        for (Map.Entry<Class<?>, Integer> entry : f7282b.entrySet()) {
            map3.put(entry.getKey().getName(), "kotlin.Function" + entry.getValue().intValue());
        }
        f7285e = map3;
        LinkedHashMap linkedHashMap = new LinkedHashMap(a0.c(map3.size()));
        for (Map.Entry entry2 : map3.entrySet()) {
            linkedHashMap.put(entry2.getKey(), e.y.p.K((String) entry2.getValue(), '.', null, 2, null));
        }
        f7286f = linkedHashMap;
    }

    public e(Class<?> cls) {
        i.f(cls, "jClass");
        this.f7287g = cls;
    }

    @Override // e.t.d.d
    public Class<?> a() {
        return this.f7287g;
    }

    public boolean equals(Object obj) {
        return (obj instanceof e) && i.a(e.t.a.a(this), e.t.a.a((e.w.b) obj));
    }

    public int hashCode() {
        return e.t.a.a(this).hashCode();
    }

    public String toString() {
        return a().toString() + " (Kotlin reflection is not available)";
    }
}
