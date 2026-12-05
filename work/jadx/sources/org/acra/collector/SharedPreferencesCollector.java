package org.acra.collector;

import android.content.Context;
import android.content.SharedPreferences;
import android.preference.PreferenceManager;
import e.t.d.i;
import e.y.e;
import java.util.Iterator;
import java.util.Map;
import java.util.TreeMap;
import org.acra.ReportField;
import org.acra.config.f;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: SharedPreferencesCollector.kt */
/* JADX INFO: loaded from: classes.dex */
public class SharedPreferencesCollector extends BaseReportFieldCollector {

    /* JADX INFO: compiled from: SharedPreferencesCollector.kt */
    public /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f7727a;

        static {
            int[] iArr = new int[ReportField.values().length];
            iArr[ReportField.USER_EMAIL.ordinal()] = 1;
            iArr[ReportField.SHARED_PREFERENCES.ordinal()] = 2;
            f7727a = iArr;
        }
    }

    public SharedPreferencesCollector() {
        super(ReportField.USER_EMAIL, ReportField.SHARED_PREFERENCES);
    }

    private boolean filteredKey(f fVar, String str) {
        Iterator<String> it = fVar.o().iterator();
        while (it.hasNext()) {
            if (new e(it.next()).a(str)) {
                return true;
            }
        }
        return false;
    }

    @Override // org.acra.collector.BaseReportFieldCollector
    public void collect(ReportField reportField, Context context, f fVar, org.acra.c.c cVar, org.acra.data.b bVar) {
        i.f(reportField, "reportField");
        i.f(context, "context");
        i.f(fVar, "config");
        i.f(cVar, "reportBuilder");
        i.f(bVar, "target");
        int i2 = a.f7727a[reportField.ordinal()];
        if (i2 == 1) {
            bVar.j(ReportField.USER_EMAIL, new org.acra.g.a(context, fVar).a().getString("acra.user.email", null));
        } else {
            if (i2 != 2) {
                throw new IllegalArgumentException();
            }
            bVar.k(ReportField.SHARED_PREFERENCES, collect(context, fVar));
        }
    }

    @Override // org.acra.collector.BaseReportFieldCollector, org.acra.collector.Collector, org.acra.plugins.b
    public /* bridge */ /* synthetic */ boolean enabled(f fVar) {
        return org.acra.plugins.a.a(this, fVar);
    }

    private JSONObject collect(Context context, f fVar) throws JSONException {
        JSONObject jSONObject = new JSONObject();
        TreeMap treeMap = new TreeMap();
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(context);
        i.e(defaultSharedPreferences, "getDefaultSharedPreferences(context)");
        treeMap.put("default", defaultSharedPreferences);
        for (String str : fVar.c()) {
            SharedPreferences sharedPreferences = context.getSharedPreferences(str, 0);
            i.e(sharedPreferences, "context.getSharedPrefere…Id, Context.MODE_PRIVATE)");
            treeMap.put(str, sharedPreferences);
        }
        for (Map.Entry entry : treeMap.entrySet()) {
            String str2 = (String) entry.getKey();
            Map<String, ?> all = ((SharedPreferences) entry.getValue()).getAll();
            if (all.isEmpty()) {
                jSONObject.put(str2, "empty");
            } else {
                Iterator<String> it = all.keySet().iterator();
                while (it.hasNext()) {
                    String next = it.next();
                    i.e(next, "iterator.next()");
                    if (filteredKey(fVar, next)) {
                        it.remove();
                    }
                }
                jSONObject.put(str2, new JSONObject(all));
            }
        }
        return jSONObject;
    }
}
