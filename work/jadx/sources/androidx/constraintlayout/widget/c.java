package androidx.constraintlayout.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.util.Log;
import android.util.SparseArray;
import android.util.Xml;
import java.io.IOException;
import java.util.ArrayList;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: compiled from: ConstraintLayoutStates.java */
/* JADX INFO: loaded from: classes.dex */
public class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final ConstraintLayout f947a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    d f948b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    int f949c = -1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    int f950d = -1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private SparseArray<a> f951e = new SparseArray<>();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private SparseArray<d> f952f = new SparseArray<>();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private f f953g;

    /* JADX INFO: compiled from: ConstraintLayoutStates.java */
    static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int f954a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        ArrayList<b> f955b = new ArrayList<>();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f956c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        d f957d;

        public a(Context context, XmlPullParser xmlPullParser) {
            this.f956c = -1;
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(Xml.asAttributeSet(xmlPullParser), i.R6);
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i2 = 0; i2 < indexCount; i2++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i2);
                if (index == i.S6) {
                    this.f954a = typedArrayObtainStyledAttributes.getResourceId(index, this.f954a);
                } else if (index == i.T6) {
                    this.f956c = typedArrayObtainStyledAttributes.getResourceId(index, this.f956c);
                    String resourceTypeName = context.getResources().getResourceTypeName(this.f956c);
                    context.getResources().getResourceName(this.f956c);
                    if ("layout".equals(resourceTypeName)) {
                        d dVar = new d();
                        this.f957d = dVar;
                        dVar.f(context, this.f956c);
                    }
                }
            }
            typedArrayObtainStyledAttributes.recycle();
        }

        void a(b bVar) {
            this.f955b.add(bVar);
        }

        public int b(float f2, float f3) {
            for (int i2 = 0; i2 < this.f955b.size(); i2++) {
                if (this.f955b.get(i2).a(f2, f3)) {
                    return i2;
                }
            }
            return -1;
        }
    }

    /* JADX INFO: compiled from: ConstraintLayoutStates.java */
    static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        float f958a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        float f959b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        float f960c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        float f961d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        int f962e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        d f963f;

        public b(Context context, XmlPullParser xmlPullParser) {
            this.f958a = Float.NaN;
            this.f959b = Float.NaN;
            this.f960c = Float.NaN;
            this.f961d = Float.NaN;
            this.f962e = -1;
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(Xml.asAttributeSet(xmlPullParser), i.p7);
            int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
            for (int i2 = 0; i2 < indexCount; i2++) {
                int index = typedArrayObtainStyledAttributes.getIndex(i2);
                if (index == i.q7) {
                    this.f962e = typedArrayObtainStyledAttributes.getResourceId(index, this.f962e);
                    String resourceTypeName = context.getResources().getResourceTypeName(this.f962e);
                    context.getResources().getResourceName(this.f962e);
                    if ("layout".equals(resourceTypeName)) {
                        d dVar = new d();
                        this.f963f = dVar;
                        dVar.f(context, this.f962e);
                    }
                } else if (index == i.r7) {
                    this.f961d = typedArrayObtainStyledAttributes.getDimension(index, this.f961d);
                } else if (index == i.s7) {
                    this.f959b = typedArrayObtainStyledAttributes.getDimension(index, this.f959b);
                } else if (index == i.t7) {
                    this.f960c = typedArrayObtainStyledAttributes.getDimension(index, this.f960c);
                } else if (index == i.u7) {
                    this.f958a = typedArrayObtainStyledAttributes.getDimension(index, this.f958a);
                } else {
                    Log.v("ConstraintLayoutStates", "Unknown tag");
                }
            }
            typedArrayObtainStyledAttributes.recycle();
        }

        boolean a(float f2, float f3) {
            if (!Float.isNaN(this.f958a) && f2 < this.f958a) {
                return false;
            }
            if (!Float.isNaN(this.f959b) && f3 < this.f959b) {
                return false;
            }
            if (Float.isNaN(this.f960c) || f2 <= this.f960c) {
                return Float.isNaN(this.f961d) || f3 <= this.f961d;
            }
            return false;
        }
    }

    c(Context context, ConstraintLayout constraintLayout, int i2) {
        this.f947a = constraintLayout;
        a(context, i2);
    }

    /* JADX WARN: Code duplicated, block: B:28:0x0057  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private void a(Context context, int i2) {
        XmlResourceParser xml = context.getResources().getXml(i2);
        a aVar = null;
        try {
            int eventType = xml.getEventType();
            while (true) {
                byte b2 = 1;
                if (eventType == 1) {
                    return;
                }
                if (eventType == 0) {
                    xml.getName();
                } else if (eventType == 2) {
                    String name = xml.getName();
                    switch (name.hashCode()) {
                        case -1349929691:
                            if (!name.equals("ConstraintSet")) {
                                b2 = -1;
                            } else {
                                b2 = 4;
                            }
                            break;
                        case 80204913:
                            if (!name.equals("State")) {
                                b2 = -1;
                            } else {
                                b2 = 2;
                            }
                            break;
                        case 1382829617:
                            if (!name.equals("StateSet")) {
                                b2 = -1;
                            }
                            break;
                        case 1657696882:
                            if (!name.equals("layoutDescription")) {
                                b2 = -1;
                            } else {
                                b2 = 0;
                            }
                            break;
                        case 1901439077:
                            if (!name.equals("Variant")) {
                                b2 = -1;
                            } else {
                                b2 = 3;
                            }
                            break;
                        default:
                            b2 = -1;
                            break;
                    }
                    if (b2 == 2) {
                        aVar = new a(context, xml);
                        this.f951e.put(aVar.f954a, aVar);
                    } else if (b2 == 3) {
                        b bVar = new b(context, xml);
                        if (aVar != null) {
                            aVar.a(bVar);
                        }
                    } else if (b2 == 4) {
                        b(context, xml);
                    }
                }
                eventType = xml.next();
            }
        } catch (IOException e2) {
            e2.printStackTrace();
        } catch (XmlPullParserException e3) {
            e3.printStackTrace();
        }
    }

    private void b(Context context, XmlPullParser xmlPullParser) {
        d dVar = new d();
        int attributeCount = xmlPullParser.getAttributeCount();
        for (int i2 = 0; i2 < attributeCount; i2++) {
            String attributeName = xmlPullParser.getAttributeName(i2);
            String attributeValue = xmlPullParser.getAttributeValue(i2);
            if (attributeName != null && attributeValue != null && "id".equals(attributeName)) {
                int identifier = attributeValue.contains("/") ? context.getResources().getIdentifier(attributeValue.substring(attributeValue.indexOf(47) + 1), "id", context.getPackageName()) : -1;
                if (identifier == -1) {
                    if (attributeValue.length() > 1) {
                        identifier = Integer.parseInt(attributeValue.substring(1));
                    } else {
                        Log.e("ConstraintLayoutStates", "error in parsing id");
                    }
                }
                dVar.n(context, xmlPullParser);
                this.f952f.put(identifier, dVar);
                return;
            }
        }
    }

    public void c(f fVar) {
    }

    public void d(int i2, float f2, float f3) {
        int iB;
        int i3 = this.f949c;
        if (i3 == i2) {
            a aVarValueAt = i2 == -1 ? this.f951e.valueAt(0) : this.f951e.get(i3);
            int i4 = this.f950d;
            if ((i4 == -1 || !aVarValueAt.f955b.get(i4).a(f2, f3)) && this.f950d != (iB = aVarValueAt.b(f2, f3))) {
                d dVar = iB == -1 ? this.f948b : aVarValueAt.f955b.get(iB).f963f;
                if (iB != -1) {
                    int i5 = aVarValueAt.f955b.get(iB).f962e;
                }
                if (dVar == null) {
                    return;
                }
                this.f950d = iB;
                if (this.f953g != null) {
                    throw null;
                }
                dVar.c(this.f947a);
                if (this.f953g != null) {
                    throw null;
                }
                return;
            }
            return;
        }
        this.f949c = i2;
        a aVar = this.f951e.get(i2);
        int iB2 = aVar.b(f2, f3);
        d dVar2 = iB2 == -1 ? aVar.f957d : aVar.f955b.get(iB2).f963f;
        if (iB2 != -1) {
            int i6 = aVar.f955b.get(iB2).f962e;
        }
        if (dVar2 != null) {
            this.f950d = iB2;
            if (this.f953g != null) {
                throw null;
            }
            dVar2.c(this.f947a);
            if (this.f953g != null) {
                throw null;
            }
            return;
        }
        StringBuilder sb = new StringBuilder(79);
        sb.append("NO Constraint set found ! id=");
        sb.append(i2);
        sb.append(", dim =");
        sb.append(f2);
        sb.append(", ");
        sb.append(f3);
        Log.v("ConstraintLayoutStates", sb.toString());
    }
}
