package b.a.o;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.graphics.PorterDuff;
import android.util.AttributeSet;
import android.util.Log;
import android.util.Xml;
import android.view.InflateException;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.SubMenu;
import android.view.View;
import androidx.appcompat.view.menu.j;
import androidx.appcompat.widget.b1;
import androidx.appcompat.widget.i0;
import b.g.l.m;
import java.io.IOException;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: compiled from: SupportMenuInflater.java */
/* JADX INFO: loaded from: classes.dex */
public class g extends MenuInflater {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static final Class<?>[] f2575a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    static final Class<?>[] f2576b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    final Object[] f2577c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    final Object[] f2578d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    Context f2579e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Object f2580f;

    /* JADX INFO: compiled from: SupportMenuInflater.java */
    private static class a implements MenuItem.OnMenuItemClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private static final Class<?>[] f2581b = {MenuItem.class};

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private Object f2582c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private Method f2583d;

        public a(Object obj, String str) {
            this.f2582c = obj;
            Class<?> cls = obj.getClass();
            try {
                this.f2583d = cls.getMethod(str, f2581b);
            } catch (Exception e2) {
                InflateException inflateException = new InflateException("Couldn't resolve menu item onClick handler " + str + " in class " + cls.getName());
                inflateException.initCause(e2);
                throw inflateException;
            }
        }

        @Override // android.view.MenuItem.OnMenuItemClickListener
        public boolean onMenuItemClick(MenuItem menuItem) {
            try {
                if (this.f2583d.getReturnType() == Boolean.TYPE) {
                    return ((Boolean) this.f2583d.invoke(this.f2582c, menuItem)).booleanValue();
                }
                this.f2583d.invoke(this.f2582c, menuItem);
                return true;
            } catch (Exception e2) {
                throw new RuntimeException(e2);
            }
        }
    }

    /* JADX INFO: compiled from: SupportMenuInflater.java */
    private class b {
        b.g.l.e A;
        private CharSequence B;
        private CharSequence C;
        private ColorStateList D = null;
        private PorterDuff.Mode E = null;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private Menu f2584a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f2585b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private int f2586c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private int f2587d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private int f2588e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private boolean f2589f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private boolean f2590g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        private boolean f2591h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        private int f2592i;
        private int j;
        private CharSequence k;
        private CharSequence l;
        private int m;
        private char n;
        private int o;
        private char p;
        private int q;
        private int r;
        private boolean s;
        private boolean t;
        private boolean u;
        private int v;
        private int w;
        private String x;
        private String y;
        private String z;

        public b(Menu menu) {
            this.f2584a = menu;
            h();
        }

        private char c(String str) {
            if (str == null) {
                return (char) 0;
            }
            return str.charAt(0);
        }

        private <T> T e(String str, Class<?>[] clsArr, Object[] objArr) {
            try {
                Constructor<?> constructor = Class.forName(str, false, g.this.f2579e.getClassLoader()).getConstructor(clsArr);
                constructor.setAccessible(true);
                return (T) constructor.newInstance(objArr);
            } catch (Exception e2) {
                Log.w("SupportMenuInflater", "Cannot instantiate class: " + str, e2);
                return null;
            }
        }

        private void i(MenuItem menuItem) {
            boolean z = false;
            menuItem.setChecked(this.s).setVisible(this.t).setEnabled(this.u).setCheckable(this.r >= 1).setTitleCondensed(this.l).setIcon(this.m);
            int i2 = this.v;
            if (i2 >= 0) {
                menuItem.setShowAsAction(i2);
            }
            if (this.z != null) {
                if (g.this.f2579e.isRestricted()) {
                    throw new IllegalStateException("The android:onClick attribute cannot be used within a restricted context");
                }
                menuItem.setOnMenuItemClickListener(new a(g.this.b(), this.z));
            }
            if (this.r >= 2) {
                if (menuItem instanceof androidx.appcompat.view.menu.i) {
                    ((androidx.appcompat.view.menu.i) menuItem).t(true);
                } else if (menuItem instanceof j) {
                    ((j) menuItem).h(true);
                }
            }
            String str = this.x;
            if (str != null) {
                menuItem.setActionView((View) e(str, g.f2575a, g.this.f2577c));
                z = true;
            }
            int i3 = this.w;
            if (i3 > 0) {
                if (z) {
                    Log.w("SupportMenuInflater", "Ignoring attribute 'itemActionViewLayout'. Action view already specified.");
                } else {
                    menuItem.setActionView(i3);
                }
            }
            b.g.l.e eVar = this.A;
            if (eVar != null) {
                m.a(menuItem, eVar);
            }
            m.c(menuItem, this.B);
            m.g(menuItem, this.C);
            m.b(menuItem, this.n, this.o);
            m.f(menuItem, this.p, this.q);
            PorterDuff.Mode mode = this.E;
            if (mode != null) {
                m.e(menuItem, mode);
            }
            ColorStateList colorStateList = this.D;
            if (colorStateList != null) {
                m.d(menuItem, colorStateList);
            }
        }

        public void a() {
            this.f2591h = true;
            i(this.f2584a.add(this.f2585b, this.f2592i, this.j, this.k));
        }

        public SubMenu b() {
            this.f2591h = true;
            SubMenu subMenuAddSubMenu = this.f2584a.addSubMenu(this.f2585b, this.f2592i, this.j, this.k);
            i(subMenuAddSubMenu.getItem());
            return subMenuAddSubMenu;
        }

        public boolean d() {
            return this.f2591h;
        }

        public void f(AttributeSet attributeSet) {
            TypedArray typedArrayObtainStyledAttributes = g.this.f2579e.obtainStyledAttributes(attributeSet, b.a.j.w1);
            this.f2585b = typedArrayObtainStyledAttributes.getResourceId(b.a.j.y1, 0);
            this.f2586c = typedArrayObtainStyledAttributes.getInt(b.a.j.A1, 0);
            this.f2587d = typedArrayObtainStyledAttributes.getInt(b.a.j.B1, 0);
            this.f2588e = typedArrayObtainStyledAttributes.getInt(b.a.j.C1, 0);
            this.f2589f = typedArrayObtainStyledAttributes.getBoolean(b.a.j.z1, true);
            this.f2590g = typedArrayObtainStyledAttributes.getBoolean(b.a.j.x1, true);
            typedArrayObtainStyledAttributes.recycle();
        }

        public void g(AttributeSet attributeSet) {
            b1 b1VarU = b1.u(g.this.f2579e, attributeSet, b.a.j.D1);
            this.f2592i = b1VarU.n(b.a.j.G1, 0);
            this.j = (b1VarU.k(b.a.j.J1, this.f2586c) & (-65536)) | (b1VarU.k(b.a.j.K1, this.f2587d) & 65535);
            this.k = b1VarU.p(b.a.j.L1);
            this.l = b1VarU.p(b.a.j.M1);
            this.m = b1VarU.n(b.a.j.E1, 0);
            this.n = c(b1VarU.o(b.a.j.N1));
            this.o = b1VarU.k(b.a.j.U1, 4096);
            this.p = c(b1VarU.o(b.a.j.O1));
            this.q = b1VarU.k(b.a.j.Y1, 4096);
            int i2 = b.a.j.P1;
            if (b1VarU.s(i2)) {
                this.r = b1VarU.a(i2, false) ? 1 : 0;
            } else {
                this.r = this.f2588e;
            }
            this.s = b1VarU.a(b.a.j.H1, false);
            this.t = b1VarU.a(b.a.j.I1, this.f2589f);
            this.u = b1VarU.a(b.a.j.F1, this.f2590g);
            this.v = b1VarU.k(b.a.j.Z1, -1);
            this.z = b1VarU.o(b.a.j.Q1);
            this.w = b1VarU.n(b.a.j.R1, 0);
            this.x = b1VarU.o(b.a.j.T1);
            String strO = b1VarU.o(b.a.j.S1);
            this.y = strO;
            boolean z = strO != null;
            if (z && this.w == 0 && this.x == null) {
                this.A = (b.g.l.e) e(strO, g.f2576b, g.this.f2578d);
            } else {
                if (z) {
                    Log.w("SupportMenuInflater", "Ignoring attribute 'actionProviderClass'. Action view already specified.");
                }
                this.A = null;
            }
            this.B = b1VarU.p(b.a.j.V1);
            this.C = b1VarU.p(b.a.j.a2);
            int i3 = b.a.j.X1;
            if (b1VarU.s(i3)) {
                this.E = i0.e(b1VarU.k(i3, -1), this.E);
            } else {
                this.E = null;
            }
            int i4 = b.a.j.W1;
            if (b1VarU.s(i4)) {
                this.D = b1VarU.c(i4);
            } else {
                this.D = null;
            }
            b1VarU.w();
            this.f2591h = false;
        }

        public void h() {
            this.f2585b = 0;
            this.f2586c = 0;
            this.f2587d = 0;
            this.f2588e = 0;
            this.f2589f = true;
            this.f2590g = true;
        }
    }

    static {
        Class<?>[] clsArr = {Context.class};
        f2575a = clsArr;
        f2576b = clsArr;
    }

    public g(Context context) {
        super(context);
        this.f2579e = context;
        Object[] objArr = {context};
        this.f2577c = objArr;
        this.f2578d = objArr;
    }

    private Object a(Object obj) {
        return (!(obj instanceof Activity) && (obj instanceof ContextWrapper)) ? a(((ContextWrapper) obj).getBaseContext()) : obj;
    }

    private void c(XmlPullParser xmlPullParser, AttributeSet attributeSet, Menu menu) throws XmlPullParserException, IOException {
        b bVar = new b(menu);
        int eventType = xmlPullParser.getEventType();
        do {
            if (eventType == 2) {
                String name = xmlPullParser.getName();
                if (name.equals("menu")) {
                    eventType = xmlPullParser.next();
                    break;
                }
                throw new RuntimeException("Expecting menu, got " + name);
            }
            eventType = xmlPullParser.next();
        } while (eventType != 1);
        String str = null;
        boolean z = false;
        boolean z2 = false;
        while (!z) {
            if (eventType == 1) {
                throw new RuntimeException("Unexpected end of document");
            }
            if (eventType != 2) {
                if (eventType == 3) {
                    String name2 = xmlPullParser.getName();
                    if (z2 && name2.equals(str)) {
                        str = null;
                        z2 = false;
                    } else if (name2.equals("group")) {
                        bVar.h();
                    } else if (name2.equals("item")) {
                        if (!bVar.d()) {
                            b.g.l.e eVar = bVar.A;
                            if (eVar == null || !eVar.a()) {
                                bVar.a();
                            } else {
                                bVar.b();
                            }
                        }
                    } else if (name2.equals("menu")) {
                        z = true;
                    }
                }
            } else if (!z2) {
                String name3 = xmlPullParser.getName();
                if (name3.equals("group")) {
                    bVar.f(attributeSet);
                } else if (name3.equals("item")) {
                    bVar.g(attributeSet);
                } else if (name3.equals("menu")) {
                    c(xmlPullParser, attributeSet, bVar.b());
                } else {
                    str = name3;
                    z2 = true;
                }
            }
            eventType = xmlPullParser.next();
        }
    }

    Object b() {
        if (this.f2580f == null) {
            this.f2580f = a(this.f2579e);
        }
        return this.f2580f;
    }

    @Override // android.view.MenuInflater
    public void inflate(int i2, Menu menu) {
        if (!(menu instanceof b.g.f.a.a)) {
            super.inflate(i2, menu);
            return;
        }
        XmlResourceParser layout = null;
        try {
            try {
                try {
                    layout = this.f2579e.getResources().getLayout(i2);
                    c(layout, Xml.asAttributeSet(layout), menu);
                    if (layout != null) {
                        layout.close();
                    }
                } catch (XmlPullParserException e2) {
                    throw new InflateException("Error inflating menu XML", e2);
                }
            } catch (IOException e3) {
                throw new InflateException("Error inflating menu XML", e3);
            }
        } catch (Throwable th) {
            if (layout != null) {
                layout.close();
            }
            throw th;
        }
    }
}
