package org.acra.data;

import e.p.a0;
import e.p.b0;
import e.p.k;
import e.p.o;
import e.p.r;
import e.t.d.g;
import e.t.d.i;
import e.x.f;
import e.x.h;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.acra.ReportField;
import org.json.JSONException;
import org.json.JSONObject;
import org.json.JSONStringer;

/* JADX INFO: compiled from: StringFormat.kt */
/* JADX INFO: loaded from: classes.dex */
public enum StringFormat {
    JSON { // from class: org.acra.data.StringFormat.a
        @Override // org.acra.data.StringFormat
        public String toFormattedString(org.acra.data.b bVar, List<? extends ReportField> list, String str, String str2, boolean z) throws JSONException {
            i.f(bVar, "data");
            i.f(list, "order");
            i.f(str, "mainJoiner");
            i.f(str2, "subJoiner");
            Map mapQ = b0.q(bVar.o());
            JSONStringer jSONStringerObject = new JSONStringer().object();
            for (ReportField reportField : list) {
                jSONStringerObject.key(reportField.toString()).value(mapQ.remove(reportField.toString()));
            }
            for (Map.Entry entry : mapQ.entrySet()) {
                String str3 = (String) entry.getKey();
                jSONStringerObject.key(str3).value(entry.getValue());
            }
            String string = jSONStringerObject.endObject().toString();
            i.e(string, "stringer.endObject().toString()");
            return string;
        }
    },
    KEY_VALUE_LIST { // from class: org.acra.data.StringFormat.b
        private final void a(StringBuilder sb, String str, String str2, String str3, boolean z) {
            if (sb.length() > 0) {
                sb.append(str3);
            }
            if (z) {
                str = str != null ? URLEncoder.encode(str, "UTF-8") : null;
                str2 = str2 != null ? URLEncoder.encode(str2, "UTF-8") : null;
            }
            sb.append(str);
            sb.append('=');
            sb.append(str2);
        }

        private final List<String> c(JSONObject jSONObject) {
            Object obj;
            Collection collectionB;
            Iterator<String> itKeys = jSONObject.keys();
            i.e(itKeys, "json.keys()");
            List<String> listF = h.f(f.a(itKeys));
            ArrayList arrayList = new ArrayList();
            for (String str : listF) {
                try {
                    obj = jSONObject.get(str);
                } catch (JSONException unused) {
                    obj = null;
                }
                if (obj instanceof JSONObject) {
                    List<String> listC = c((JSONObject) obj);
                    collectionB = new ArrayList(k.i(listC, 10));
                    Iterator<T> it = listC.iterator();
                    while (it.hasNext()) {
                        collectionB.add(str + "." + ((String) it.next()));
                    }
                } else {
                    collectionB = e.p.i.b(str + "=" + obj);
                }
                o.k(arrayList, collectionB);
            }
            return arrayList;
        }

        private final Map<String, String> d(Map<String, ? extends Object> map, String str) {
            LinkedHashMap linkedHashMap = new LinkedHashMap(a0.c(map.size()));
            Iterator<T> it = map.entrySet().iterator();
            while (it.hasNext()) {
                Map.Entry entry = (Map.Entry) it.next();
                linkedHashMap.put(entry.getKey(), f(str, entry.getValue()));
            }
            return b0.n(linkedHashMap);
        }

        private final String f(String str, Object obj) {
            return obj instanceof JSONObject ? r.p(c((JSONObject) obj), str, null, null, 0, null, null, 62, null) : String.valueOf(obj);
        }

        @Override // org.acra.data.StringFormat
        public String toFormattedString(org.acra.data.b bVar, List<? extends ReportField> list, String str, String str2, boolean z) {
            i.f(bVar, "data");
            i.f(list, "order");
            i.f(str, "mainJoiner");
            i.f(str2, "subJoiner");
            Map mapQ = b0.q(d(bVar.o(), str2));
            StringBuilder sb = new StringBuilder();
            for (ReportField reportField : list) {
                a(sb, reportField.toString(), (String) mapQ.remove(reportField.toString()), str, z);
            }
            for (Map.Entry entry : mapQ.entrySet()) {
                a(sb, (String) entry.getKey(), (String) entry.getValue(), str, z);
            }
            String string = sb.toString();
            i.e(string, "builder.toString()");
            return string;
        }
    };

    private final String matchingHttpContentType;

    StringFormat(String str) {
        this.matchingHttpContentType = str;
    }

    /* synthetic */ StringFormat(String str, g gVar) {
        this(str);
    }

    public final String getMatchingHttpContentType() {
        return this.matchingHttpContentType;
    }

    public abstract String toFormattedString(org.acra.data.b bVar, List<? extends ReportField> list, String str, String str2, boolean z);
}
