package com.e39.ak.e39ibus.app.e3;

import android.content.Context;
import android.content.SharedPreferences;
import android.preference.PreferenceManager;
import android.util.Log;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Objects;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: compiled from: XMLParserDeepOBD.java */
/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    SharedPreferences f5046a;

    public a(Context context) {
        this.f5046a = PreferenceManager.getDefaultSharedPreferences(context);
    }

    public String a(XmlPullParser xmlPullParser) {
        try {
            int eventType = xmlPullParser.getEventType();
            boolean z = false;
            while (eventType != 1) {
                if (eventType == 0) {
                    System.out.println("Start document");
                } else if (eventType == 2) {
                    String name = xmlPullParser.getName();
                    byte b2 = -1;
                    int iHashCode = name.hashCode();
                    if (iHashCode != 1932752118) {
                        if (iHashCode == 1942574248 && name.equals("include")) {
                            b2 = 1;
                        }
                    } else if (name.equals("configuration")) {
                        b2 = 0;
                    }
                    if (b2 == 0) {
                        z = true;
                    } else if (b2 == 1 && xmlPullParser.getAttributeCount() > 0 && z && Objects.equals(xmlPullParser.getAttributeName(0), "filename")) {
                        return xmlPullParser.getAttributeValue(0);
                    }
                } else if (eventType == 3 && Objects.equals(xmlPullParser.getName(), "configuration")) {
                    z = false;
                }
                eventType = xmlPullParser.next();
            }
            return "";
        } catch (Exception e2) {
            e2.printStackTrace();
            return "";
        }
    }

    public String[] b(XmlPullParser xmlPullParser) {
        try {
            int eventType = xmlPullParser.getEventType();
            ArrayList arrayList = new ArrayList();
            boolean z = true;
            while (eventType != 1) {
                String name = xmlPullParser.getName();
                if (eventType == 2) {
                    byte b2 = -1;
                    int iHashCode = name.hashCode();
                    if (iHashCode != 106426308) {
                        if (iHashCode == 1942574248 && name.equals("include")) {
                            b2 = 1;
                        }
                    } else if (name.equals("pages")) {
                        b2 = 0;
                    }
                    if (b2 == 0) {
                        z = true;
                    } else if (b2 == 1 && xmlPullParser.getAttributeCount() > 0 && z && Objects.equals(xmlPullParser.getAttributeName(0), "filename") && !xmlPullParser.getAttributeValue(0).contains("Errors")) {
                        arrayList.add(xmlPullParser.getAttributeValue(0));
                    }
                } else if (eventType != 3) {
                    continue;
                } else {
                    if (Objects.equals(xmlPullParser.getName(), "pages")) {
                        String[] strArr = new String[arrayList.size()];
                        for (int i2 = 0; i2 < arrayList.size(); i2++) {
                            strArr[i2] = (String) arrayList.get(i2);
                        }
                        return strArr;
                    }
                    if (Objects.equals(xmlPullParser.getName(), "pages")) {
                        z = false;
                    }
                }
                eventType = xmlPullParser.next();
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        return new String[0];
    }

    /* JADX WARN: Code duplicated, block: B:37:0x01ab  */
    /* JADX WARN: Code duplicated, block: B:54:0x01f4  */
    public void c(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        byte b2;
        try {
            int eventType = xmlPullParser.getEventType();
            ArrayList arrayList = new ArrayList();
            ArrayList arrayList2 = new ArrayList();
            String str = "";
            String attributeValue = str;
            boolean z = false;
            boolean z2 = false;
            int i2 = 0;
            boolean z3 = false;
            while (eventType != 1) {
                int i3 = i2;
                if (eventType == 2) {
                    String name = xmlPullParser.getName();
                    int iHashCode = name.hashCode();
                    boolean z4 = z;
                    if (iHashCode != -1881759102) {
                        if (iHashCode != -891985903) {
                            if (iHashCode == 3433103 && name.equals("page")) {
                                b2 = 0;
                            } else {
                                b2 = -1;
                            }
                        } else if (name.equals("string")) {
                            b2 = 2;
                        } else {
                            b2 = -1;
                        }
                    } else if (name.equals("strings")) {
                        b2 = 1;
                    } else {
                        b2 = -1;
                    }
                    if (b2 != 0) {
                        z = true;
                        if (b2 == 1) {
                            i2 = i3 + 1;
                            System.out.println(i2 + " " + xmlPullParser.getAttributeCount());
                            if (xmlPullParser.getAttributeCount() > 0) {
                                if (Objects.equals(xmlPullParser.getAttributeName(0), "lang")) {
                                    attributeValue = xmlPullParser.getAttributeValue(0);
                                    Log.e("language", attributeValue);
                                    this.f5046a.edit().putString(str + "_Jobs_" + xmlPullParser.getAttributeValue(0), "").apply();
                                    this.f5046a.edit().putString(str + "_Names_" + xmlPullParser.getAttributeValue(0), "").apply();
                                }
                                this.f5046a.getInt("OBDNumber", 0);
                            } else {
                                this.f5046a.edit().putString(str + "_Jobs", "").apply();
                                this.f5046a.edit().putString(str + "_Names", "").apply();
                                attributeValue = "";
                            }
                            z2 = true;
                            this.f5046a.getInt("OBDNumber", 0);
                        } else if (b2 != 2 || !z2) {
                            i2 = i3;
                            z = z4;
                        } else if (Objects.equals(xmlPullParser.getAttributeValue(0), "!PAGE_NAME")) {
                            if (str.equals("")) {
                                z3 = true;
                            }
                            Log.e("pagename", "!PAGE_NAME");
                            i2 = i3;
                        } else if (Objects.equals(xmlPullParser.getAttributeValue(0), str)) {
                            i2 = i3;
                            z = z4;
                        } else {
                            arrayList.add(xmlPullParser.getAttributeValue(0));
                            System.out.println(xmlPullParser.getAttributeValue(0));
                            i2 = i3;
                            z3 = false;
                        }
                        z = z4;
                    } else {
                        if (xmlPullParser.getAttributeCount() > 0 && Objects.equals(xmlPullParser.getAttributeName(0), "name") && str.equals("")) {
                            if (!xmlPullParser.getAttributeValue(0).equals("!PAGE_NAME")) {
                                String attributeValue2 = xmlPullParser.getAttributeValue(0);
                                String string = this.f5046a.getString("DeepOBDPages", "");
                                if (!string.equals("")) {
                                    string = string + ";";
                                }
                                this.f5046a.edit().putString("DeepOBDPages", string + attributeValue2).apply();
                                str = attributeValue2;
                            }
                        }
                        i2 = i3;
                        z = z4;
                    }
                    xmlPullParser.getName();
                } else if (eventType != 3) {
                    if (eventType != 4) {
                        i2 = i3;
                    } else {
                        if (z && z2) {
                            System.out.println(xmlPullParser.getText());
                            arrayList2.add(xmlPullParser.getText());
                        }
                        if (z3 && str.equals("")) {
                            String text = xmlPullParser.getText();
                            Log.e("pagename", text + " name");
                            String string2 = this.f5046a.getString("DeepOBDPages", "");
                            if (!string2.equals("")) {
                                string2 = string2 + ";";
                            }
                            this.f5046a.edit().putString("DeepOBDPages", string2 + text).apply();
                            str = text;
                            z3 = false;
                        }
                        i2 = i3;
                        z = false;
                    }
                } else if (Objects.equals(xmlPullParser.getName(), "strings")) {
                    if (z2) {
                        StringBuilder sb = new StringBuilder();
                        StringBuilder sb2 = new StringBuilder();
                        for (int i4 = 0; i4 < arrayList.size(); i4++) {
                            sb.append((String) arrayList.get(i4));
                            sb.append(";");
                            sb2.append((String) arrayList2.get(i4));
                            sb2.append(";");
                            Log.e((String) arrayList.get(i4), (String) arrayList2.get(i4));
                        }
                        arrayList.clear();
                        arrayList2.clear();
                        if (attributeValue.equals("")) {
                            Log.e(str, sb.toString());
                            this.f5046a.edit().putString(str + "_Jobs", sb.toString()).apply();
                            this.f5046a.edit().putString(str + "_Names", sb2.toString()).apply();
                        } else {
                            Log.e(str, attributeValue);
                            this.f5046a.edit().putString(str + "_Jobs_" + attributeValue, sb.toString()).apply();
                            this.f5046a.edit().putString(str + "_Names_" + attributeValue, sb2.toString()).apply();
                        }
                    }
                    i2 = i3;
                    z2 = false;
                } else {
                    i2 = i3;
                }
                eventType = xmlPullParser.next();
                arrayList2 = arrayList2;
            }
        } catch (Exception e2) {
            Log.e("Parsing failed", "Error");
            e2.printStackTrace();
        }
    }
}
