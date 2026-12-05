package org.acra.collector;

import android.content.Context;
import android.os.Build;
import android.os.Environment;
import e.p.j;
import e.t.d.g;
import e.t.d.i;
import e.y.o;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.Collection;
import org.acra.ReportField;
import org.acra.config.f;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: ReflectionCollector.kt */
/* JADX INFO: loaded from: classes.dex */
public class ReflectionCollector extends BaseReportFieldCollector {
    public static final a Companion = new a(null);

    /* JADX INFO: compiled from: ReflectionCollector.kt */
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(g gVar) {
            this();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final void b(Class<?> cls, JSONObject jSONObject, Collection<String> collection) {
            Field[] fields = cls.getFields();
            i.e(fields, "fields");
            for (Field field : fields) {
                if (!collection.contains(field.getName())) {
                    try {
                        Object obj = field.get(null);
                        if (obj != null) {
                            if (field.getType().isArray()) {
                                Object[] objArr = (Object[]) obj;
                                jSONObject.put(field.getName(), new JSONArray((Collection) j.f(Arrays.copyOf(objArr, objArr.length))));
                            } else {
                                jSONObject.put(field.getName(), obj);
                            }
                        }
                    } catch (IllegalAccessException | IllegalArgumentException unused) {
                    }
                }
            }
        }

        /* JADX WARN: Multi-variable type inference failed */
        static /* synthetic */ void c(a aVar, Class cls, JSONObject jSONObject, Collection collection, int i2, Object obj) {
            if ((i2 & 4) != 0) {
                collection = j.d();
            }
            aVar.b(cls, jSONObject, collection);
        }
    }

    /* JADX INFO: compiled from: ReflectionCollector.kt */
    public /* synthetic */ class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f7725a;

        static {
            int[] iArr = new int[ReportField.values().length];
            iArr[ReportField.BUILD.ordinal()] = 1;
            iArr[ReportField.BUILD_CONFIG.ordinal()] = 2;
            iArr[ReportField.ENVIRONMENT.ordinal()] = 3;
            f7725a = iArr;
        }
    }

    public ReflectionCollector() {
        super(ReportField.BUILD, ReportField.BUILD_CONFIG, ReportField.ENVIRONMENT);
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0043  */
    /* JADX WARN: Code duplicated, block: B:19:0x004f A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:25:0x005c A[SYNTHETIC] */
    private void collectStaticGettersResults(Class<?> cls, JSONObject jSONObject) {
        Method[] methods = cls.getMethods();
        i.e(methods, "methods");
        for (Method method : methods) {
            Class<?>[] parameterTypes = method.getParameterTypes();
            i.e(parameterTypes, "method.parameterTypes");
            if (parameterTypes.length == 0) {
                String name = method.getName();
                i.e(name, "method.name");
                if (!o.j(name, "get", false, 2, null)) {
                    String name2 = method.getName();
                    i.e(name2, "method.name");
                    if (o.j(name2, "is", false, 2, null)) {
                        if (!i.a("getClass", method.getName())) {
                            try {
                                jSONObject.put(method.getName(), method.invoke(null, new Object[0]));
                            } catch (IllegalAccessException | IllegalArgumentException | InvocationTargetException unused) {
                            }
                        }
                    }
                } else if (!i.a("getClass", method.getName())) {
                    jSONObject.put(method.getName(), method.invoke(null, new Object[0]));
                }
            }
        }
    }

    private Class<?> getBuildConfigClass(Context context, f fVar) throws ClassNotFoundException {
        Class<?> clsK = fVar.k();
        if (clsK != null) {
            return clsK;
        }
        Class<?> cls = Class.forName(context.getPackageName() + ".BuildConfig");
        i.e(cls, "forName(context.packageName + \".BuildConfig\")");
        return cls;
    }

    @Override // org.acra.collector.BaseReportFieldCollector
    public void collect(ReportField reportField, Context context, f fVar, org.acra.c.c cVar, org.acra.data.b bVar) throws JSONException {
        i.f(reportField, "reportField");
        i.f(context, "context");
        i.f(fVar, "config");
        i.f(cVar, "reportBuilder");
        i.f(bVar, "target");
        JSONObject jSONObject = new JSONObject();
        int i2 = b.f7725a[reportField.ordinal()];
        if (i2 == 1) {
            a aVar = Companion;
            aVar.b(Build.class, jSONObject, e.p.i.b("SERIAL"));
            JSONObject jSONObject2 = new JSONObject();
            a.c(aVar, Build.VERSION.class, jSONObject2, null, 4, null);
            jSONObject.put("VERSION", jSONObject2);
        } else if (i2 == 2) {
            a.c(Companion, getBuildConfigClass(context, fVar), jSONObject, null, 4, null);
        } else {
            if (i2 != 3) {
                throw new IllegalArgumentException();
            }
            collectStaticGettersResults(Environment.class, jSONObject);
        }
        bVar.k(reportField, jSONObject);
    }

    @Override // org.acra.collector.BaseReportFieldCollector, org.acra.collector.Collector, org.acra.plugins.b
    public /* bridge */ /* synthetic */ boolean enabled(f fVar) {
        return org.acra.plugins.a.a(this, fVar);
    }
}
