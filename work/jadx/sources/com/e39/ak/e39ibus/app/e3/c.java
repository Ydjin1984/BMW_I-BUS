package com.e39.ak.e39ibus.app.e3;

import android.content.Context;
import android.content.SharedPreferences;
import android.preference.PreferenceManager;
import java.io.IOException;
import java.util.Map;
import java.util.Objects;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: compiled from: XMLParserSettings.java */
/* JADX INFO: loaded from: classes.dex */
public class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    SharedPreferences f5052a;

    public c(Context context) {
        this.f5052a = PreferenceManager.getDefaultSharedPreferences(context);
    }

    void a(Map<String, ?> map) {
        for (Map.Entry<String, ?> entry : map.entrySet()) {
            if (entry.getValue().getClass().equals(String.class)) {
                System.out.println("String " + entry.getKey() + ", " + entry.getValue().toString());
                this.f5052a.edit().putString(entry.getKey(), entry.getValue().toString()).apply();
            } else if (entry.getValue().getClass().equals(Integer.class)) {
                System.out.println("Integer " + entry.getKey() + ", " + entry.getValue().toString());
                this.f5052a.edit().putInt(entry.getKey(), Integer.parseInt(entry.getValue().toString())).apply();
            } else if (entry.getValue().getClass().equals(Boolean.class)) {
                System.out.println("Boolean " + entry.getKey() + ", " + entry.getValue().toString());
                this.f5052a.edit().putBoolean(entry.getKey(), Boolean.parseBoolean(entry.getValue().toString())).apply();
            }
        }
    }

    public void b(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        int eventType = xmlPullParser.getEventType();
        Map<String, ?> all = this.f5052a.getAll();
        System.out.println(all.toString());
        all.clear();
        String attributeValue = "";
        boolean z = false;
        boolean z2 = false;
        while (eventType != 1) {
            if (eventType == 0) {
                System.out.println("Start document");
            } else if (eventType == 2) {
                String name = xmlPullParser.getName();
                name.hashCode();
                if (name.equals("I-Bus_App_Settings")) {
                    z = true;
                } else if (name.equals("entry") && xmlPullParser.getAttributeCount() > 0 && Objects.equals(xmlPullParser.getAttributeName(0), "do84BxL1nR")) {
                    attributeValue = xmlPullParser.getAttributeValue(0);
                    System.out.println(attributeValue);
                    z2 = true;
                }
                xmlPullParser.getName();
            } else if (eventType != 3) {
                if (eventType == 4 && z && z2) {
                    all.put(attributeValue, xmlPullParser.getText());
                }
            } else if (Objects.equals(xmlPullParser.getName(), "entry")) {
                z2 = false;
            }
            eventType = xmlPullParser.next();
        }
        a(all);
        System.out.println(all.toString());
    }
}
