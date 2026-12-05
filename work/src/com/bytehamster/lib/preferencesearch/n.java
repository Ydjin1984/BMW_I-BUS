package com.bytehamster.lib.preferencesearch;

import android.content.Context;
import android.content.res.XmlResourceParser;
import android.text.TextUtils;
import android.util.Log;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: compiled from: PreferenceParser.java */
/* JADX INFO: loaded from: classes.dex */
class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final List<String> f4274a = Arrays.asList(SearchPreference.class.getName(), "PreferenceCategory");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final List<String> f4275b = Arrays.asList("PreferenceCategory", "PreferenceScreen");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Context f4276c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private ArrayList<m> f4277d = new ArrayList<>();

    /* JADX INFO: compiled from: PreferenceParser.java */
    class a implements Comparator<m> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ String f4278a;

        a(String str) {
            this.f4278a = str;
        }

        @Override // java.util.Comparator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public int compare(m mVar, m mVar2) {
            return n.d(mVar2.c(this.f4278a), mVar.c(this.f4278a));
        }
    }

    n(Context context) {
        this.f4276c = context;
    }

    private ArrayList<String> c(ArrayList<String> arrayList) {
        ArrayList<String> arrayList2 = new ArrayList<>();
        for (String str : arrayList) {
            if (str != null) {
                arrayList2.add(str);
            }
        }
        return arrayList2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int d(float f2, float f3) {
        if (f2 < f3) {
            return -1;
        }
        return f2 == f3 ? 0 : 1;
    }

    private String e(XmlPullParser xmlPullParser, String str) {
        return g(xmlPullParser, "http://schemas.android.com/apk/com.bytehamster.lib.preferencesearch", str) ? f(xmlPullParser, "http://schemas.android.com/apk/com.bytehamster.lib.preferencesearch", str) : f(xmlPullParser, "http://schemas.android.com/apk/res/android", str);
    }

    private String f(XmlPullParser xmlPullParser, String str, String str2) {
        for (int i2 = 0; i2 < xmlPullParser.getAttributeCount(); i2++) {
            Log.d("ns", xmlPullParser.getAttributeNamespace(i2));
            if (str2.equals(xmlPullParser.getAttributeName(i2)) && (str == null || str.equals(xmlPullParser.getAttributeNamespace(i2)))) {
                return xmlPullParser.getAttributeValue(i2);
            }
        }
        return null;
    }

    private boolean g(XmlPullParser xmlPullParser, String str, String str2) {
        return f(xmlPullParser, str, str2) != null;
    }

    private String h(ArrayList<String> arrayList) {
        String strA = "";
        for (String str : arrayList) {
            if (!TextUtils.isEmpty(str)) {
                strA = j.a(strA, str);
            }
        }
        return strA;
    }

    private ArrayList<m> i(t.b bVar) {
        ArrayList<m> arrayList = new ArrayList<>();
        XmlResourceParser xml = this.f4276c.getResources().getXml(bVar.k());
        try {
            xml.setFeature("http://xmlpull.org/v1/doc/features.html#process-namespaces", true);
            xml.setFeature("http://xmlpull.org/v1/doc/features.html#report-namespace-prefixes", true);
            ArrayList<String> arrayList2 = new ArrayList<>();
            ArrayList<String> arrayList3 = new ArrayList<>();
            if (!TextUtils.isEmpty(bVar.j())) {
                arrayList2.add(bVar.j());
            }
            while (xml.getEventType() != 1) {
                if (xml.getEventType() == 2) {
                    m mVarJ = j(xml);
                    mVarJ.f4273i = bVar.k();
                    if (!f4274a.contains(xml.getName()) && mVarJ.d()) {
                        mVarJ.f4270f = h(arrayList2);
                        mVarJ.f4272h = c(arrayList3);
                        if (!"true".equals(f(xml, "http://schemas.android.com/apk/com.bytehamster.lib.preferencesearch", "ignore"))) {
                            arrayList.add(mVarJ);
                        }
                    }
                    if (f4275b.contains(xml.getName())) {
                        String str = mVarJ.f4266b;
                        if (str == null) {
                            str = "";
                        }
                        arrayList2.add(str);
                    }
                    if (xml.getName().equals("PreferenceScreen")) {
                        arrayList3.add(e(xml, "key"));
                    }
                } else if (xml.getEventType() == 3 && f4275b.contains(xml.getName())) {
                    arrayList2.remove(arrayList2.size() - 1);
                    if (xml.getName().equals("PreferenceScreen")) {
                        arrayList3.remove(arrayList3.size() - 1);
                    }
                }
                xml.next();
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        return arrayList;
    }

    private m j(XmlPullParser xmlPullParser) {
        m mVar = new m();
        mVar.f4266b = k(e(xmlPullParser, "title"));
        mVar.f4267c = k(e(xmlPullParser, "summary"));
        mVar.f4268d = k(e(xmlPullParser, "key"));
        mVar.f4269e = l(e(xmlPullParser, "entries"));
        mVar.f4271g = k(f(xmlPullParser, "http://schemas.android.com/apk/com.bytehamster.lib.preferencesearch", "keywords"));
        Log.d("PreferenceParser", "Found: " + xmlPullParser.getName() + "/" + mVar);
        return mVar;
    }

    private String k(String str) {
        if (str == null) {
            return null;
        }
        if (str.startsWith("@")) {
            try {
                return this.f4276c.getString(Integer.parseInt(str.substring(1)));
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
        return str;
    }

    private String l(String str) {
        if (str == null) {
            return null;
        }
        if (str.startsWith("@")) {
            try {
                return TextUtils.join(",", this.f4276c.getResources().getStringArray(Integer.parseInt(str.substring(1))));
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
        return str;
    }

    void b(t.b bVar) {
        this.f4277d.addAll(i(bVar));
    }

    List<m> m(String str, boolean z) {
        if (TextUtils.isEmpty(str)) {
            return new ArrayList();
        }
        ArrayList arrayList = new ArrayList();
        for (m mVar : this.f4277d) {
            if ((z && mVar.f(str)) || (!z && mVar.e(str))) {
                arrayList.add(mVar);
            }
        }
        Collections.sort(arrayList, new a(str));
        return arrayList.size() > 10 ? arrayList.subList(0, 10) : arrayList;
    }
}
