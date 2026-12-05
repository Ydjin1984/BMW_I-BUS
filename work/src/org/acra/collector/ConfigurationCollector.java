package org.acra.collector;

import android.content.Context;
import android.content.res.Configuration;
import android.util.SparseArray;
import e.k;
import e.p.y;
import e.p.z;
import e.t.c.l;
import e.t.d.g;
import e.t.d.i;
import e.t.d.j;
import e.y.o;
import java.lang.reflect.Field;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.EnumMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.acra.ReportField;
import org.acra.config.f;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: ConfigurationCollector.kt */
/* JADX INFO: loaded from: classes.dex */
public class ConfigurationCollector extends BaseReportFieldCollector implements ApplicationStartupCollector {
    public static final a Companion = new a(null);
    private static final String FIELD_MCC = "mcc";
    private static final String FIELD_MNC = "mnc";
    private static final String FIELD_SCREENLAYOUT = "screenLayout";
    private static final String FIELD_UIMODE = "uiMode";
    private static final String SUFFIX_MASK = "_MASK";
    private JSONObject initialConfiguration;

    /* JADX INFO: compiled from: ConfigurationCollector.kt */
    public enum Prefix {
        UI_MODE("UI_MODE_"),
        TOUCHSCREEN("TOUCHSCREEN_"),
        SCREENLAYOUT("SCREENLAYOUT_"),
        ORIENTATION("ORIENTATION_"),
        NAVIGATIONHIDDEN("NAVIGATIONHIDDEN_"),
        NAVIGATION("NAVIGATION_"),
        KEYBOARDHIDDEN("KEYBOARDHIDDEN_"),
        KEYBOARD("KEYBOARD_"),
        HARDKEYBOARDHIDDEN("HARDKEYBOARDHIDDEN_");

        private final String text;

        Prefix(String str) {
            this.text = str;
        }

        public final String getText() {
            return this.text;
        }
    }

    /* JADX INFO: compiled from: ConfigurationCollector.kt */
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(g gVar) {
            this();
        }
    }

    /* JADX INFO: compiled from: ConfigurationCollector.kt */
    public /* synthetic */ class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f7718a;

        static {
            int[] iArr = new int[ReportField.values().length];
            iArr[ReportField.INITIAL_CONFIGURATION.ordinal()] = 1;
            iArr[ReportField.CRASH_CONFIGURATION.ordinal()] = 2;
            f7718a = iArr;
        }
    }

    /* JADX INFO: compiled from: ConfigurationCollector.kt */
    static final class c extends j implements l<Prefix, SparseArray<String>> {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final c f7719c = new c();

        c() {
            super(1);
        }

        @Override // e.t.c.l
        /* JADX INFO: renamed from: g, reason: merged with bridge method [inline-methods] */
        public final SparseArray<String> f(Prefix prefix) {
            return new SparseArray<>();
        }
    }

    public ConfigurationCollector() {
        super(ReportField.INITIAL_CONFIGURATION, ReportField.CRASH_CONFIGURATION);
    }

    private String activeFlags(SparseArray<String> sparseArray, int i2) {
        int i3;
        StringBuilder sb = new StringBuilder();
        int size = sparseArray.size();
        for (int i4 = 0; i4 < size; i4++) {
            int iKeyAt = sparseArray.keyAt(i4);
            String str = sparseArray.get(iKeyAt);
            i.e(str, "valueNames[maskValue]");
            if (o.c(str, SUFFIX_MASK, false, 2, null) && (i3 = iKeyAt & i2) > 0) {
                if (sb.length() > 0) {
                    sb.append('+');
                }
                sb.append(sparseArray.get(i3));
            }
        }
        String string = sb.toString();
        i.e(string, "result.toString()");
        return string;
    }

    private JSONObject collectConfiguration(Context context) {
        try {
            Configuration configuration = context.getResources().getConfiguration();
            i.e(configuration, "context.resources.configuration");
            return configToJson(configuration);
        } catch (RuntimeException e2) {
            org.acra.a.f7689d.a(org.acra.a.f7688c, "Couldn't retrieve CrashConfiguration for : " + context.getPackageName(), e2);
            return null;
        }
    }

    private JSONObject configToJson(Configuration configuration) {
        JSONObject jSONObject = new JSONObject();
        Map<Prefix, SparseArray<String>> valueArrays = getValueArrays();
        Field[] fields = configuration.getClass().getFields();
        i.e(fields, "conf.javaClass.fields");
        for (Field field : fields) {
            try {
                if (!Modifier.isStatic(field.getModifiers())) {
                    String name = field.getName();
                    try {
                        if (i.a(field.getType(), Integer.TYPE)) {
                            i.e(field, "f");
                            jSONObject.put(name, getFieldValueName(valueArrays, configuration, field));
                        } else if (field.get(configuration) != null) {
                            jSONObject.put(name, field.get(configuration));
                        }
                    } catch (JSONException e2) {
                        org.acra.a.f7689d.a(org.acra.a.f7688c, "Could not collect configuration field " + name, e2);
                    }
                }
            } catch (IllegalAccessException e3) {
                org.acra.a.f7689d.e(org.acra.a.f7688c, "Error while inspecting device configuration: ", e3);
            } catch (IllegalArgumentException e4) {
                org.acra.a.f7689d.e(org.acra.a.f7688c, "Error while inspecting device configuration: ", e4);
            }
        }
        return jSONObject;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:11:0x001d, code lost:
    
        if (r0.equals(org.acra.collector.ConfigurationCollector.FIELD_MCC) != false) goto L12;
     */
    /* JADX WARN: Code restructure failed: missing block: B:40:?, code lost:
    
        return java.lang.Integer.valueOf(r11.getInt(r10));
     */
    /* JADX WARN: Code restructure failed: missing block: B:8:0x0014, code lost:
    
        if (r0.equals(org.acra.collector.ConfigurationCollector.FIELD_MNC) == false) goto L21;
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private java.lang.Object getFieldValueName(java.util.Map<org.acra.collector.ConfigurationCollector.Prefix, ? extends android.util.SparseArray<java.lang.String>> r9, android.content.res.Configuration r10, java.lang.reflect.Field r11) {
        /*
            Method dump skipped, instruction units count: 212
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: org.acra.collector.ConfigurationCollector.getFieldValueName(java.util.Map, android.content.res.Configuration, java.lang.reflect.Field):java.lang.Object");
    }

    private Map<Prefix, SparseArray<String>> getValueArrays() {
        e.i iVarA;
        Field[] fields = Configuration.class.getFields();
        i.e(fields, "Configuration::class.java.fields");
        ArrayList arrayList = new ArrayList();
        int length = fields.length;
        int i2 = 0;
        while (true) {
            if (i2 >= length) {
                break;
            }
            Field field = fields[i2];
            if (Modifier.isStatic(field.getModifiers()) && Modifier.isFinal(field.getModifiers())) {
                arrayList.add(field);
            }
            i2++;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        Iterator it = arrayList.iterator();
        while (true) {
            Prefix prefix = null;
            if (!it.hasNext()) {
                break;
            }
            Object next = it.next();
            Field field2 = (Field) next;
            for (Prefix prefix2 : Prefix.values()) {
                String name = field2.getName();
                i.e(name, "field.name");
                if (o.j(name, prefix2.getText(), false, 2, null)) {
                    prefix = prefix2;
                    break;
                }
            }
            Object arrayList2 = linkedHashMap.get(prefix);
            if (arrayList2 == null) {
                arrayList2 = new ArrayList();
                linkedHashMap.put(prefix, arrayList2);
            }
            ((List) arrayList2).add(next);
        }
        LinkedHashMap linkedHashMap2 = new LinkedHashMap();
        for (Map.Entry entry : linkedHashMap.entrySet()) {
            if (((Prefix) entry.getKey()) != null) {
                linkedHashMap2.put(entry.getKey(), entry.getValue());
            }
        }
        ArrayList arrayList3 = new ArrayList(linkedHashMap2.size());
        for (Map.Entry entry2 : linkedHashMap2.entrySet()) {
            Prefix prefix3 = (Prefix) entry2.getKey();
            List<Field> list = (List) entry2.getValue();
            i.c(prefix3);
            SparseArray sparseArray = new SparseArray();
            for (Field field3 : list) {
                try {
                    iVarA = k.a(Integer.valueOf(field3.getInt(null)), field3.getName());
                } catch (IllegalAccessException e2) {
                    org.acra.a.f7689d.a(org.acra.a.f7688c, "Error while inspecting device configuration: ", e2);
                    iVarA = null;
                } catch (IllegalArgumentException e3) {
                    org.acra.a.f7689d.a(org.acra.a.f7688c, "Error while inspecting device configuration: ", e3);
                    iVarA = null;
                }
                if (iVarA != null) {
                    sparseArray.put(((Number) iVarA.a()).intValue(), iVarA.c());
                }
            }
            arrayList3.add(k.a(prefix3, sparseArray));
        }
        return z.b(y.m(arrayList3, new EnumMap(Prefix.class)), c.f7719c);
    }

    @Override // org.acra.collector.BaseReportFieldCollector
    public void collect(ReportField reportField, Context context, f fVar, org.acra.c.c cVar, org.acra.data.b bVar) {
        i.f(reportField, "reportField");
        i.f(context, "context");
        i.f(fVar, "config");
        i.f(cVar, "reportBuilder");
        i.f(bVar, "target");
        int i2 = b.f7718a[reportField.ordinal()];
        if (i2 == 1) {
            bVar.k(ReportField.INITIAL_CONFIGURATION, this.initialConfiguration);
        } else {
            if (i2 != 2) {
                throw new IllegalArgumentException();
            }
            bVar.k(ReportField.CRASH_CONFIGURATION, collectConfiguration(context));
        }
    }

    @Override // org.acra.collector.ApplicationStartupCollector
    public void collectApplicationStartUp(Context context, f fVar) {
        i.f(context, "context");
        i.f(fVar, "config");
        if (fVar.w().contains(ReportField.INITIAL_CONFIGURATION)) {
            this.initialConfiguration = collectConfiguration(context);
        }
    }

    @Override // org.acra.collector.BaseReportFieldCollector, org.acra.collector.Collector, org.acra.plugins.b
    public /* bridge */ /* synthetic */ boolean enabled(f fVar) {
        return org.acra.plugins.a.a(this, fVar);
    }
}
