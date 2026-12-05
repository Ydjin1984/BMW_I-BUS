package androidx.constraintlayout.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.util.Log;
import android.util.TypedValue;
import android.util.Xml;
import android.view.View;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.HashMap;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: compiled from: ConstraintAttribute.java */
/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private boolean f922a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    String f923b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private b f924c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private int f925d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private float f926e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f927f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    boolean f928g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f929h;

    /* JADX INFO: renamed from: androidx.constraintlayout.widget.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: ConstraintAttribute.java */
    static /* synthetic */ class C0015a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        static final /* synthetic */ int[] f930a;

        static {
            int[] iArr = new int[b.values().length];
            f930a = iArr;
            try {
                iArr[b.REFERENCE_TYPE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f930a[b.BOOLEAN_TYPE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f930a[b.STRING_TYPE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f930a[b.COLOR_TYPE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f930a[b.COLOR_DRAWABLE_TYPE.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f930a[b.INT_TYPE.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f930a[b.FLOAT_TYPE.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f930a[b.DIMENSION_TYPE.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
        }
    }

    /* JADX INFO: compiled from: ConstraintAttribute.java */
    public enum b {
        INT_TYPE,
        FLOAT_TYPE,
        COLOR_TYPE,
        COLOR_DRAWABLE_TYPE,
        STRING_TYPE,
        BOOLEAN_TYPE,
        DIMENSION_TYPE,
        REFERENCE_TYPE
    }

    public a(String str, b bVar, Object obj, boolean z) {
        this.f922a = false;
        this.f923b = str;
        this.f924c = bVar;
        this.f922a = z;
        f(obj);
    }

    private static int a(int i2) {
        int i3 = (i2 & ((i2 >> 31) ^ (-1))) - 255;
        return (i3 & (i3 >> 31)) + 255;
    }

    public static HashMap<String, a> b(HashMap<String, a> map, View view) {
        HashMap<String, a> map2 = new HashMap<>();
        Class<?> cls = view.getClass();
        for (String str : map.keySet()) {
            a aVar = map.get(str);
            try {
                if (str.equals("BackgroundColor")) {
                    map2.put(str, new a(aVar, Integer.valueOf(((ColorDrawable) view.getBackground()).getColor())));
                } else {
                    map2.put(str, new a(aVar, cls.getMethod(str.length() != 0 ? "getMap".concat(str) : new String("getMap"), new Class[0]).invoke(view, new Object[0])));
                }
            } catch (IllegalAccessException e2) {
                e2.printStackTrace();
            } catch (NoSuchMethodException e3) {
                e3.printStackTrace();
            } catch (InvocationTargetException e4) {
                e4.printStackTrace();
            }
        }
        return map2;
    }

    public static void c(Context context, XmlPullParser xmlPullParser, HashMap<String, a> map) {
        b bVar;
        Object objValueOf;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(Xml.asAttributeSet(xmlPullParser), i.w4);
        int indexCount = typedArrayObtainStyledAttributes.getIndexCount();
        String string = null;
        Object objValueOf2 = null;
        b bVar2 = null;
        boolean z = false;
        for (int i2 = 0; i2 < indexCount; i2++) {
            int index = typedArrayObtainStyledAttributes.getIndex(i2);
            if (index == i.x4) {
                string = typedArrayObtainStyledAttributes.getString(index);
                if (string != null && string.length() > 0) {
                    char upperCase = Character.toUpperCase(string.charAt(0));
                    String strSubstring = string.substring(1);
                    StringBuilder sb = new StringBuilder(String.valueOf(strSubstring).length() + 1);
                    sb.append(upperCase);
                    sb.append(strSubstring);
                    string = sb.toString();
                }
            } else if (index == i.H4) {
                string = typedArrayObtainStyledAttributes.getString(index);
                z = true;
            } else if (index == i.y4) {
                objValueOf2 = Boolean.valueOf(typedArrayObtainStyledAttributes.getBoolean(index, false));
                bVar2 = b.BOOLEAN_TYPE;
            } else {
                if (index == i.A4) {
                    bVar = b.COLOR_TYPE;
                    objValueOf = Integer.valueOf(typedArrayObtainStyledAttributes.getColor(index, 0));
                } else if (index == i.z4) {
                    bVar = b.COLOR_DRAWABLE_TYPE;
                    objValueOf = Integer.valueOf(typedArrayObtainStyledAttributes.getColor(index, 0));
                } else if (index == i.E4) {
                    bVar = b.DIMENSION_TYPE;
                    objValueOf = Float.valueOf(TypedValue.applyDimension(1, typedArrayObtainStyledAttributes.getDimension(index, 0.0f), context.getResources().getDisplayMetrics()));
                } else if (index == i.B4) {
                    bVar = b.DIMENSION_TYPE;
                    objValueOf = Float.valueOf(typedArrayObtainStyledAttributes.getDimension(index, 0.0f));
                } else if (index == i.C4) {
                    bVar = b.FLOAT_TYPE;
                    objValueOf = Float.valueOf(typedArrayObtainStyledAttributes.getFloat(index, Float.NaN));
                } else if (index == i.D4) {
                    bVar = b.INT_TYPE;
                    objValueOf = Integer.valueOf(typedArrayObtainStyledAttributes.getInteger(index, -1));
                } else if (index == i.G4) {
                    bVar = b.STRING_TYPE;
                    objValueOf = typedArrayObtainStyledAttributes.getString(index);
                } else if (index == i.F4) {
                    bVar = b.REFERENCE_TYPE;
                    int resourceId = typedArrayObtainStyledAttributes.getResourceId(index, -1);
                    if (resourceId == -1) {
                        resourceId = typedArrayObtainStyledAttributes.getInt(index, -1);
                    }
                    objValueOf = Integer.valueOf(resourceId);
                }
                Object obj = objValueOf;
                bVar2 = bVar;
                objValueOf2 = obj;
            }
        }
        if (string != null && objValueOf2 != null) {
            map.put(string, new a(string, bVar2, objValueOf2, z));
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    public static void d(View view, HashMap<String, a> map) {
        String strConcat;
        Class<?> cls = view.getClass();
        for (String str : map.keySet()) {
            a aVar = map.get(str);
            if (aVar.f922a) {
                strConcat = str;
            } else {
                String strValueOf = String.valueOf(str);
                strConcat = strValueOf.length() != 0 ? "set".concat(strValueOf) : new String("set");
            }
            try {
                switch (C0015a.f930a[aVar.f924c.ordinal()]) {
                    case 1:
                        cls.getMethod(strConcat, Integer.TYPE).invoke(view, Integer.valueOf(aVar.f925d));
                        break;
                    case 2:
                        cls.getMethod(strConcat, Boolean.TYPE).invoke(view, Boolean.valueOf(aVar.f928g));
                        break;
                    case 3:
                        cls.getMethod(strConcat, CharSequence.class).invoke(view, aVar.f927f);
                        break;
                    case 4:
                        cls.getMethod(strConcat, Integer.TYPE).invoke(view, Integer.valueOf(aVar.f929h));
                        break;
                    case 5:
                        Method method = cls.getMethod(strConcat, Drawable.class);
                        ColorDrawable colorDrawable = new ColorDrawable();
                        colorDrawable.setColor(aVar.f929h);
                        method.invoke(view, colorDrawable);
                        break;
                    case 6:
                        cls.getMethod(strConcat, Integer.TYPE).invoke(view, Integer.valueOf(aVar.f925d));
                        break;
                    case 7:
                        cls.getMethod(strConcat, Float.TYPE).invoke(view, Float.valueOf(aVar.f926e));
                        break;
                    case 8:
                        cls.getMethod(strConcat, Float.TYPE).invoke(view, Float.valueOf(aVar.f926e));
                        break;
                }
            } catch (IllegalAccessException e2) {
                String name = cls.getName();
                StringBuilder sb = new StringBuilder(String.valueOf(str).length() + 34 + name.length());
                sb.append(" Custom Attribute \"");
                sb.append(str);
                sb.append("\" not found on ");
                sb.append(name);
                Log.e("TransitionLayout", sb.toString());
                e2.printStackTrace();
            } catch (NoSuchMethodException e3) {
                Log.e("TransitionLayout", e3.getMessage());
                String name2 = cls.getName();
                StringBuilder sb2 = new StringBuilder(String.valueOf(str).length() + 34 + name2.length());
                sb2.append(" Custom Attribute \"");
                sb2.append(str);
                sb2.append("\" not found on ");
                sb2.append(name2);
                Log.e("TransitionLayout", sb2.toString());
                String name3 = cls.getName();
                StringBuilder sb3 = new StringBuilder(name3.length() + 20 + String.valueOf(strConcat).length());
                sb3.append(name3);
                sb3.append(" must have a method ");
                sb3.append(strConcat);
                Log.e("TransitionLayout", sb3.toString());
            } catch (InvocationTargetException e4) {
                String name4 = cls.getName();
                StringBuilder sb4 = new StringBuilder(String.valueOf(str).length() + 34 + name4.length());
                sb4.append(" Custom Attribute \"");
                sb4.append(str);
                sb4.append("\" not found on ");
                sb4.append(name4);
                Log.e("TransitionLayout", sb4.toString());
                e4.printStackTrace();
            }
        }
    }

    public void e(View view, float[] fArr) {
        Class<?> cls = view.getClass();
        String strValueOf = String.valueOf(this.f923b);
        String strConcat = strValueOf.length() != 0 ? "set".concat(strValueOf) : new String("set");
        try {
            switch (C0015a.f930a[this.f924c.ordinal()]) {
                case 2:
                    Method method = cls.getMethod(strConcat, Boolean.TYPE);
                    Object[] objArr = new Object[1];
                    objArr[0] = Boolean.valueOf(fArr[0] > 0.5f);
                    method.invoke(view, objArr);
                    return;
                case 3:
                    String strValueOf2 = String.valueOf(this.f923b);
                    throw new RuntimeException(strValueOf2.length() != 0 ? "unable to interpolate strings ".concat(strValueOf2) : new String("unable to interpolate strings "));
                case 4:
                    cls.getMethod(strConcat, Integer.TYPE).invoke(view, Integer.valueOf((a((int) (((float) Math.pow(fArr[0], 0.45454545454545453d)) * 255.0f)) << 16) | (a((int) (fArr[3] * 255.0f)) << 24) | (a((int) (((float) Math.pow(fArr[1], 0.45454545454545453d)) * 255.0f)) << 8) | a((int) (((float) Math.pow(fArr[2], 0.45454545454545453d)) * 255.0f))));
                    return;
                case 5:
                    Method method2 = cls.getMethod(strConcat, Drawable.class);
                    int iA = (a((int) (((float) Math.pow(fArr[0], 0.45454545454545453d)) * 255.0f)) << 16) | (a((int) (fArr[3] * 255.0f)) << 24) | (a((int) (((float) Math.pow(fArr[1], 0.45454545454545453d)) * 255.0f)) << 8) | a((int) (((float) Math.pow(fArr[2], 0.45454545454545453d)) * 255.0f));
                    ColorDrawable colorDrawable = new ColorDrawable();
                    colorDrawable.setColor(iA);
                    method2.invoke(view, colorDrawable);
                    return;
                case 6:
                    cls.getMethod(strConcat, Integer.TYPE).invoke(view, Integer.valueOf((int) fArr[0]));
                    return;
                case 7:
                    cls.getMethod(strConcat, Float.TYPE).invoke(view, Float.valueOf(fArr[0]));
                    return;
                case 8:
                    cls.getMethod(strConcat, Float.TYPE).invoke(view, Float.valueOf(fArr[0]));
                    return;
                default:
                    return;
            }
        } catch (IllegalAccessException e2) {
            String strB = b.e.b.b.a.b(view);
            StringBuilder sb = new StringBuilder(String.valueOf(strConcat).length() + 32 + String.valueOf(strB).length());
            sb.append("cannot access method ");
            sb.append(strConcat);
            sb.append(" on View \"");
            sb.append(strB);
            sb.append("\"");
            Log.e("TransitionLayout", sb.toString());
            e2.printStackTrace();
        } catch (NoSuchMethodException e3) {
            String strB2 = b.e.b.b.a.b(view);
            StringBuilder sb2 = new StringBuilder(String.valueOf(strConcat).length() + 21 + String.valueOf(strB2).length());
            sb2.append("no method ");
            sb2.append(strConcat);
            sb2.append(" on View \"");
            sb2.append(strB2);
            sb2.append("\"");
            Log.e("TransitionLayout", sb2.toString());
            e3.printStackTrace();
        } catch (InvocationTargetException e4) {
            e4.printStackTrace();
        }
    }

    public void f(Object obj) {
        switch (C0015a.f930a[this.f924c.ordinal()]) {
            case 1:
            case 6:
                this.f925d = ((Integer) obj).intValue();
                break;
            case 2:
                this.f928g = ((Boolean) obj).booleanValue();
                break;
            case 3:
                this.f927f = (String) obj;
                break;
            case 4:
            case 5:
                this.f929h = ((Integer) obj).intValue();
                break;
            case 7:
                this.f926e = ((Float) obj).floatValue();
                break;
            case 8:
                this.f926e = ((Float) obj).floatValue();
                break;
        }
    }

    public a(a aVar, Object obj) {
        this.f922a = false;
        this.f923b = aVar.f923b;
        this.f924c = aVar.f924c;
        f(obj);
    }
}
