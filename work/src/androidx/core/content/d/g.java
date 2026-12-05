package androidx.core.content.d;

import android.content.res.Resources;
import android.content.res.TypedArray;
import android.os.Build;
import android.util.Base64;
import android.util.TypedValue;
import android.util.Xml;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: compiled from: FontResourcesParserCompat.java */
/* JADX INFO: loaded from: classes.dex */
public class g {

    /* JADX INFO: compiled from: FontResourcesParserCompat.java */
    static class a {
        static int a(TypedArray typedArray, int i2) {
            return typedArray.getType(i2);
        }
    }

    /* JADX INFO: compiled from: FontResourcesParserCompat.java */
    public interface b {
    }

    /* JADX INFO: compiled from: FontResourcesParserCompat.java */
    public static final class c implements b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final d[] f1173a;

        public c(d[] dVarArr) {
            this.f1173a = dVarArr;
        }

        public d[] a() {
            return this.f1173a;
        }
    }

    /* JADX INFO: compiled from: FontResourcesParserCompat.java */
    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final String f1174a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final int f1175b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final boolean f1176c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final String f1177d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final int f1178e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private final int f1179f;

        public d(String str, int i2, boolean z, String str2, int i3, int i4) {
            this.f1174a = str;
            this.f1175b = i2;
            this.f1176c = z;
            this.f1177d = str2;
            this.f1178e = i3;
            this.f1179f = i4;
        }

        public String a() {
            return this.f1174a;
        }

        public int b() {
            return this.f1179f;
        }

        public int c() {
            return this.f1178e;
        }

        public String d() {
            return this.f1177d;
        }

        public int e() {
            return this.f1175b;
        }

        public boolean f() {
            return this.f1176c;
        }
    }

    /* JADX INFO: compiled from: FontResourcesParserCompat.java */
    public static final class e implements b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final b.g.i.e f1180a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final int f1181b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final int f1182c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final String f1183d;

        public e(b.g.i.e eVar, int i2, int i3, String str) {
            this.f1180a = eVar;
            this.f1182c = i2;
            this.f1181b = i3;
            this.f1183d = str;
        }

        public int a() {
            return this.f1182c;
        }

        public b.g.i.e b() {
            return this.f1180a;
        }

        public String c() {
            return this.f1183d;
        }

        public int d() {
            return this.f1181b;
        }
    }

    private static int a(TypedArray typedArray, int i2) {
        if (Build.VERSION.SDK_INT >= 21) {
            return a.a(typedArray, i2);
        }
        TypedValue typedValue = new TypedValue();
        typedArray.getValue(i2, typedValue);
        return typedValue.type;
    }

    public static b b(XmlPullParser xmlPullParser, Resources resources) throws XmlPullParserException, IOException {
        int next;
        do {
            next = xmlPullParser.next();
            if (next == 2) {
                break;
            }
        } while (next != 1);
        if (next == 2) {
            return d(xmlPullParser, resources);
        }
        throw new XmlPullParserException("No start tag found");
    }

    public static List<List<byte[]>> c(Resources resources, int i2) {
        if (i2 == 0) {
            return Collections.emptyList();
        }
        TypedArray typedArrayObtainTypedArray = resources.obtainTypedArray(i2);
        try {
            if (typedArrayObtainTypedArray.length() == 0) {
                return Collections.emptyList();
            }
            ArrayList arrayList = new ArrayList();
            if (a(typedArrayObtainTypedArray, 0) == 1) {
                for (int i3 = 0; i3 < typedArrayObtainTypedArray.length(); i3++) {
                    int resourceId = typedArrayObtainTypedArray.getResourceId(i3, 0);
                    if (resourceId != 0) {
                        arrayList.add(h(resources.getStringArray(resourceId)));
                    }
                }
            } else {
                arrayList.add(h(resources.getStringArray(i2)));
            }
            return arrayList;
        } finally {
            typedArrayObtainTypedArray.recycle();
        }
    }

    private static b d(XmlPullParser xmlPullParser, Resources resources) throws XmlPullParserException, IOException {
        xmlPullParser.require(2, null, "font-family");
        if (xmlPullParser.getName().equals("font-family")) {
            return e(xmlPullParser, resources);
        }
        g(xmlPullParser);
        return null;
    }

    private static b e(XmlPullParser xmlPullParser, Resources resources) throws XmlPullParserException, IOException {
        TypedArray typedArrayObtainAttributes = resources.obtainAttributes(Xml.asAttributeSet(xmlPullParser), b.g.d.f3002h);
        String string = typedArrayObtainAttributes.getString(b.g.d.f3003i);
        String string2 = typedArrayObtainAttributes.getString(b.g.d.m);
        String string3 = typedArrayObtainAttributes.getString(b.g.d.n);
        int resourceId = typedArrayObtainAttributes.getResourceId(b.g.d.j, 0);
        int integer = typedArrayObtainAttributes.getInteger(b.g.d.k, 1);
        int integer2 = typedArrayObtainAttributes.getInteger(b.g.d.l, 500);
        String string4 = typedArrayObtainAttributes.getString(b.g.d.o);
        typedArrayObtainAttributes.recycle();
        if (string != null && string2 != null && string3 != null) {
            while (xmlPullParser.next() != 3) {
                g(xmlPullParser);
            }
            return new e(new b.g.i.e(string, string2, string3, c(resources, resourceId)), integer, integer2, string4);
        }
        ArrayList arrayList = new ArrayList();
        while (xmlPullParser.next() != 3) {
            if (xmlPullParser.getEventType() == 2) {
                if (xmlPullParser.getName().equals("font")) {
                    arrayList.add(f(xmlPullParser, resources));
                } else {
                    g(xmlPullParser);
                }
            }
        }
        if (arrayList.isEmpty()) {
            return null;
        }
        return new c((d[]) arrayList.toArray(new d[0]));
    }

    private static d f(XmlPullParser xmlPullParser, Resources resources) throws XmlPullParserException, IOException {
        TypedArray typedArrayObtainAttributes = resources.obtainAttributes(Xml.asAttributeSet(xmlPullParser), b.g.d.p);
        int i2 = b.g.d.y;
        if (!typedArrayObtainAttributes.hasValue(i2)) {
            i2 = b.g.d.r;
        }
        int i3 = typedArrayObtainAttributes.getInt(i2, 400);
        int i4 = b.g.d.w;
        if (!typedArrayObtainAttributes.hasValue(i4)) {
            i4 = b.g.d.s;
        }
        boolean z = 1 == typedArrayObtainAttributes.getInt(i4, 0);
        int i5 = b.g.d.z;
        if (!typedArrayObtainAttributes.hasValue(i5)) {
            i5 = b.g.d.t;
        }
        int i6 = b.g.d.x;
        if (!typedArrayObtainAttributes.hasValue(i6)) {
            i6 = b.g.d.u;
        }
        String string = typedArrayObtainAttributes.getString(i6);
        int i7 = typedArrayObtainAttributes.getInt(i5, 0);
        int i8 = b.g.d.v;
        if (!typedArrayObtainAttributes.hasValue(i8)) {
            i8 = b.g.d.q;
        }
        int resourceId = typedArrayObtainAttributes.getResourceId(i8, 0);
        String string2 = typedArrayObtainAttributes.getString(i8);
        typedArrayObtainAttributes.recycle();
        while (xmlPullParser.next() != 3) {
            g(xmlPullParser);
        }
        return new d(string2, i3, z, string, i7, resourceId);
    }

    private static void g(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        int i2 = 1;
        while (i2 > 0) {
            int next = xmlPullParser.next();
            if (next == 2) {
                i2++;
            } else if (next == 3) {
                i2--;
            }
        }
    }

    private static List<byte[]> h(String[] strArr) {
        ArrayList arrayList = new ArrayList();
        for (String str : strArr) {
            arrayList.add(Base64.decode(str, 0));
        }
        return arrayList;
    }
}
