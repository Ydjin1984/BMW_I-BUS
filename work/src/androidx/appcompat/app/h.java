package androidx.appcompat.app;

import android.R;
import android.app.Activity;
import android.app.Dialog;
import android.app.UiModeManager;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.media.AudioManager;
import android.os.Build;
import android.os.Bundle;
import android.os.LocaleList;
import android.os.PowerManager;
import android.text.TextUtils;
import android.util.AndroidRuntimeException;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.view.ActionMode;
import android.view.ContextThemeWrapper;
import android.view.KeyCharacterMap;
import android.view.KeyEvent;
import android.view.KeyboardShortcutGroup;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.PopupWindow;
import android.widget.TextView;
import androidx.appcompat.widget.ActionBarContextView;
import androidx.appcompat.widget.ContentFrameLayout;
import androidx.appcompat.widget.Toolbar;
import androidx.appcompat.widget.ViewStubCompat;
import androidx.appcompat.widget.b1;
import androidx.appcompat.widget.g0;
import androidx.appcompat.widget.g1;
import androidx.appcompat.widget.h1;
import androidx.appcompat.widget.k0;
import b.g.l.b0;
import b.g.l.f0;
import b.g.l.h0;
import b.g.l.j0;
import java.util.List;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: compiled from: AppCompatDelegateImpl.java */
/* JADX INFO: loaded from: classes.dex */
class h extends androidx.appcompat.app.g implements androidx.appcompat.view.menu.g.a, LayoutInflater.Factory2 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final b.d.g<String, Integer> f221e = new b.d.g<>();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final boolean f222f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int[] f223g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final boolean f224h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final boolean f225i;
    private static boolean j;
    private boolean A;
    private boolean B;
    ViewGroup C;
    private TextView D;
    private View E;
    private boolean F;
    private boolean G;
    boolean H;
    boolean I;
    boolean J;
    boolean K;
    boolean L;
    private boolean M;
    private v[] N;
    private v O;
    private boolean P;
    private boolean Q;
    private boolean R;
    boolean S;
    private Configuration T;
    private int U;
    private int V;
    private boolean W;
    private boolean X;
    private r Y;
    private r Z;
    boolean a0;
    int b0;
    private final Runnable c0;
    private boolean d0;
    private Rect e0;
    private Rect f0;
    private androidx.appcompat.app.j g0;
    private androidx.appcompat.app.k h0;
    final Object k;
    final Context l;
    Window m;
    private p n;
    final androidx.appcompat.app.f o;
    androidx.appcompat.app.a p;
    MenuInflater q;
    private CharSequence r;
    private g0 s;
    private j t;
    private w u;
    b.a.o.b v;
    ActionBarContextView w;
    PopupWindow x;
    Runnable y;
    f0 z;

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    class a implements Thread.UncaughtExceptionHandler {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Thread.UncaughtExceptionHandler f226b;

        a(Thread.UncaughtExceptionHandler uncaughtExceptionHandler) {
            this.f226b = uncaughtExceptionHandler;
        }

        private boolean a(Throwable th) {
            String message;
            if (!(th instanceof Resources.NotFoundException) || (message = th.getMessage()) == null) {
                return false;
            }
            return message.contains("drawable") || message.contains("Drawable");
        }

        @Override // java.lang.Thread.UncaughtExceptionHandler
        public void uncaughtException(Thread thread, Throwable th) {
            if (!a(th)) {
                this.f226b.uncaughtException(thread, th);
                return;
            }
            Resources.NotFoundException notFoundException = new Resources.NotFoundException(th.getMessage() + ". If the resource you are trying to use is a vector resource, you may be referencing it in an unsupported way. See AppCompatDelegate.setCompatVectorFromResourcesEnabled() for more info.");
            notFoundException.initCause(th.getCause());
            notFoundException.setStackTrace(th.getStackTrace());
            this.f226b.uncaughtException(thread, notFoundException);
        }
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    class b implements Runnable {
        b() {
        }

        @Override // java.lang.Runnable
        public void run() {
            h hVar = h.this;
            if ((hVar.b0 & 1) != 0) {
                hVar.W(0);
            }
            h hVar2 = h.this;
            if ((hVar2.b0 & 4096) != 0) {
                hVar2.W(108);
            }
            h hVar3 = h.this;
            hVar3.a0 = false;
            hVar3.b0 = 0;
        }
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    class c implements b.g.l.v {
        c() {
        }

        @Override // b.g.l.v
        public j0 a(View view, j0 j0Var) {
            int iM = j0Var.m();
            int iN0 = h.this.N0(j0Var, null);
            if (iM != iN0) {
                j0Var = j0Var.r(j0Var.k(), iN0, j0Var.l(), j0Var.j());
            }
            return b0.c0(view, j0Var);
        }
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    class d implements k0.a {
        d() {
        }

        @Override // androidx.appcompat.widget.k0.a
        public void a(Rect rect) {
            rect.top = h.this.N0(null, rect);
        }
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    class e implements ContentFrameLayout.a {
        e() {
        }

        @Override // androidx.appcompat.widget.ContentFrameLayout.a
        public void a() {
        }

        @Override // androidx.appcompat.widget.ContentFrameLayout.a
        public void onDetachedFromWindow() {
            h.this.U();
        }
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    class f implements Runnable {

        /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
        class a extends h0 {
            a() {
            }

            @Override // b.g.l.g0
            public void a(View view) {
                h.this.w.setAlpha(1.0f);
                h.this.z.g(null);
                h.this.z = null;
            }

            @Override // b.g.l.h0, b.g.l.g0
            public void b(View view) {
                h.this.w.setVisibility(0);
            }
        }

        f() {
        }

        @Override // java.lang.Runnable
        public void run() {
            h hVar = h.this;
            hVar.x.showAtLocation(hVar.w, 55, 0, 0);
            h.this.X();
            if (!h.this.F0()) {
                h.this.w.setAlpha(1.0f);
                h.this.w.setVisibility(0);
            } else {
                h.this.w.setAlpha(0.0f);
                h hVar2 = h.this;
                hVar2.z = b0.d(hVar2.w).a(1.0f);
                h.this.z.g(new a());
            }
        }
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    class g extends h0 {
        g() {
        }

        @Override // b.g.l.g0
        public void a(View view) {
            h.this.w.setAlpha(1.0f);
            h.this.z.g(null);
            h.this.z = null;
        }

        @Override // b.g.l.h0, b.g.l.g0
        public void b(View view) {
            h.this.w.setVisibility(0);
            if (h.this.w.getParent() instanceof View) {
                b0.n0((View) h.this.w.getParent());
            }
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.app.h$h, reason: collision with other inner class name */
    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    private class C0011h implements androidx.appcompat.app.b.InterfaceC0010b {
        C0011h() {
        }

        @Override // androidx.appcompat.app.b.InterfaceC0010b
        public void a(int i2) {
            androidx.appcompat.app.a aVarN = h.this.n();
            if (aVarN != null) {
                aVarN.u(i2);
            }
        }

        @Override // androidx.appcompat.app.b.InterfaceC0010b
        public void b(Drawable drawable, int i2) {
            androidx.appcompat.app.a aVarN = h.this.n();
            if (aVarN != null) {
                aVarN.v(drawable);
                aVarN.u(i2);
            }
        }

        @Override // androidx.appcompat.app.b.InterfaceC0010b
        public Context c() {
            return h.this.c0();
        }

        @Override // androidx.appcompat.app.b.InterfaceC0010b
        public boolean d() {
            androidx.appcompat.app.a aVarN = h.this.n();
            return (aVarN == null || (aVarN.j() & 4) == 0) ? false : true;
        }

        @Override // androidx.appcompat.app.b.InterfaceC0010b
        public Drawable e() {
            b1 b1VarU = b1.u(c(), null, new int[]{b.a.a.E});
            Drawable drawableG = b1VarU.g(0);
            b1VarU.w();
            return drawableG;
        }
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    interface i {
        boolean a(int i2);

        View onCreatePanelView(int i2);
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    private final class j implements androidx.appcompat.view.menu.m.a {
        j() {
        }

        @Override // androidx.appcompat.view.menu.m.a
        public void a(androidx.appcompat.view.menu.g gVar, boolean z) {
            h.this.N(gVar);
        }

        @Override // androidx.appcompat.view.menu.m.a
        public boolean b(androidx.appcompat.view.menu.g gVar) {
            Window.Callback callbackH0 = h.this.h0();
            if (callbackH0 == null) {
                return true;
            }
            callbackH0.onMenuOpened(108, gVar);
            return true;
        }
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    class k implements b.a.o.b.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private b.a.o.b.a f236a;

        /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
        class a extends h0 {
            a() {
            }

            @Override // b.g.l.g0
            public void a(View view) {
                h.this.w.setVisibility(8);
                h hVar = h.this;
                PopupWindow popupWindow = hVar.x;
                if (popupWindow != null) {
                    popupWindow.dismiss();
                } else if (hVar.w.getParent() instanceof View) {
                    b0.n0((View) h.this.w.getParent());
                }
                h.this.w.k();
                h.this.z.g(null);
                h hVar2 = h.this;
                hVar2.z = null;
                b0.n0(hVar2.C);
            }
        }

        public k(b.a.o.b.a aVar) {
            this.f236a = aVar;
        }

        @Override // b.a.o.b.a
        public boolean a(b.a.o.b bVar, Menu menu) {
            b0.n0(h.this.C);
            return this.f236a.a(bVar, menu);
        }

        @Override // b.a.o.b.a
        public boolean b(b.a.o.b bVar, MenuItem menuItem) {
            return this.f236a.b(bVar, menuItem);
        }

        @Override // b.a.o.b.a
        public boolean c(b.a.o.b bVar, Menu menu) {
            return this.f236a.c(bVar, menu);
        }

        @Override // b.a.o.b.a
        public void d(b.a.o.b bVar) {
            this.f236a.d(bVar);
            h hVar = h.this;
            if (hVar.x != null) {
                hVar.m.getDecorView().removeCallbacks(h.this.y);
            }
            h hVar2 = h.this;
            if (hVar2.w != null) {
                hVar2.X();
                h hVar3 = h.this;
                hVar3.z = b0.d(hVar3.w).a(0.0f);
                h.this.z.g(new a());
            }
            h hVar4 = h.this;
            androidx.appcompat.app.f fVar = hVar4.o;
            if (fVar != null) {
                fVar.o(hVar4.v);
            }
            h hVar5 = h.this;
            hVar5.v = null;
            b0.n0(hVar5.C);
        }
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    static class l {
        static Context a(Context context, Configuration configuration) {
            return context.createConfigurationContext(configuration);
        }

        static void b(Configuration configuration, Configuration configuration2, Configuration configuration3) {
            int i2 = configuration.densityDpi;
            int i3 = configuration2.densityDpi;
            if (i2 != i3) {
                configuration3.densityDpi = i3;
            }
        }
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    static class m {
        static boolean a(PowerManager powerManager) {
            return powerManager.isPowerSaveMode();
        }
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    static class n {
        static void a(Configuration configuration, Configuration configuration2, Configuration configuration3) {
            LocaleList locales = configuration.getLocales();
            LocaleList locales2 = configuration2.getLocales();
            if (locales.equals(locales2)) {
                return;
            }
            configuration3.setLocales(locales2);
            configuration3.locale = configuration2.locale;
        }
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    static class o {
        static void a(Configuration configuration, Configuration configuration2, Configuration configuration3) {
            int i2 = configuration.colorMode & 3;
            int i3 = configuration2.colorMode;
            if (i2 != (i3 & 3)) {
                configuration3.colorMode |= i3 & 3;
            }
            int i4 = configuration.colorMode & 12;
            int i5 = configuration2.colorMode;
            if (i4 != (i5 & 12)) {
                configuration3.colorMode |= i5 & 12;
            }
        }
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    private class q extends r {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final PowerManager f241c;

        q(Context context) {
            super();
            this.f241c = (PowerManager) context.getApplicationContext().getSystemService("power");
        }

        @Override // androidx.appcompat.app.h.r
        IntentFilter b() {
            if (Build.VERSION.SDK_INT < 21) {
                return null;
            }
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction("android.os.action.POWER_SAVE_MODE_CHANGED");
            return intentFilter;
        }

        @Override // androidx.appcompat.app.h.r
        public int c() {
            return (Build.VERSION.SDK_INT < 21 || !m.a(this.f241c)) ? 1 : 2;
        }

        @Override // androidx.appcompat.app.h.r
        public void d() {
            h.this.H();
        }
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    abstract class r {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private BroadcastReceiver f243a;

        /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
        class a extends BroadcastReceiver {
            a() {
            }

            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context, Intent intent) {
                r.this.d();
            }
        }

        r() {
        }

        void a() {
            BroadcastReceiver broadcastReceiver = this.f243a;
            if (broadcastReceiver != null) {
                try {
                    h.this.l.unregisterReceiver(broadcastReceiver);
                } catch (IllegalArgumentException unused) {
                }
                this.f243a = null;
            }
        }

        abstract IntentFilter b();

        abstract int c();

        abstract void d();

        void e() {
            a();
            IntentFilter intentFilterB = b();
            if (intentFilterB == null || intentFilterB.countActions() == 0) {
                return;
            }
            if (this.f243a == null) {
                this.f243a = new a();
            }
            h.this.l.registerReceiver(this.f243a, intentFilterB);
        }
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    private class s extends r {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final androidx.appcompat.app.o f246c;

        s(androidx.appcompat.app.o oVar) {
            super();
            this.f246c = oVar;
        }

        @Override // androidx.appcompat.app.h.r
        IntentFilter b() {
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction("android.intent.action.TIME_SET");
            intentFilter.addAction("android.intent.action.TIMEZONE_CHANGED");
            intentFilter.addAction("android.intent.action.TIME_TICK");
            return intentFilter;
        }

        @Override // androidx.appcompat.app.h.r
        public int c() {
            return this.f246c.d() ? 2 : 1;
        }

        @Override // androidx.appcompat.app.h.r
        public void d() {
            h.this.H();
        }
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    private static class t {
        static void a(ContextThemeWrapper contextThemeWrapper, Configuration configuration) {
            contextThemeWrapper.applyOverrideConfiguration(configuration);
        }
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    private class u extends ContentFrameLayout {
        public u(Context context) {
            super(context);
        }

        private boolean c(int i2, int i3) {
            return i2 < -5 || i3 < -5 || i2 > getWidth() + 5 || i3 > getHeight() + 5;
        }

        @Override // android.view.ViewGroup, android.view.View
        public boolean dispatchKeyEvent(KeyEvent keyEvent) {
            return h.this.V(keyEvent) || super.dispatchKeyEvent(keyEvent);
        }

        @Override // android.view.ViewGroup
        public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
            if (motionEvent.getAction() != 0 || !c((int) motionEvent.getX(), (int) motionEvent.getY())) {
                return super.onInterceptTouchEvent(motionEvent);
            }
            h.this.P(0);
            return true;
        }

        @Override // android.view.View
        public void setBackgroundResource(int i2) {
            setBackgroundDrawable(b.a.k.a.a.b(getContext(), i2));
        }
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    protected static final class v {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int f248a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f249b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f250c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f251d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        int f252e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        int f253f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        ViewGroup f254g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        View f255h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        View f256i;
        androidx.appcompat.view.menu.g j;
        androidx.appcompat.view.menu.e k;
        Context l;
        boolean m;
        boolean n;
        boolean o;
        public boolean p;
        boolean q = false;
        boolean r;
        Bundle s;

        v(int i2) {
            this.f248a = i2;
        }

        androidx.appcompat.view.menu.n a(androidx.appcompat.view.menu.m.a aVar) {
            if (this.j == null) {
                return null;
            }
            if (this.k == null) {
                androidx.appcompat.view.menu.e eVar = new androidx.appcompat.view.menu.e(this.l, b.a.g.j);
                this.k = eVar;
                eVar.k(aVar);
                this.j.b(this.k);
            }
            return this.k.g(this.f254g);
        }

        public boolean b() {
            if (this.f255h == null) {
                return false;
            }
            return this.f256i != null || this.k.b().getCount() > 0;
        }

        void c(androidx.appcompat.view.menu.g gVar) {
            androidx.appcompat.view.menu.e eVar;
            androidx.appcompat.view.menu.g gVar2 = this.j;
            if (gVar == gVar2) {
                return;
            }
            if (gVar2 != null) {
                gVar2.Q(this.k);
            }
            this.j = gVar;
            if (gVar == null || (eVar = this.k) == null) {
                return;
            }
            gVar.b(eVar);
        }

        void d(Context context) {
            TypedValue typedValue = new TypedValue();
            Resources.Theme themeNewTheme = context.getResources().newTheme();
            themeNewTheme.setTo(context.getTheme());
            themeNewTheme.resolveAttribute(b.a.a.f2431a, typedValue, true);
            int i2 = typedValue.resourceId;
            if (i2 != 0) {
                themeNewTheme.applyStyle(i2, true);
            }
            themeNewTheme.resolveAttribute(b.a.a.I, typedValue, true);
            int i3 = typedValue.resourceId;
            if (i3 != 0) {
                themeNewTheme.applyStyle(i3, true);
            } else {
                themeNewTheme.applyStyle(b.a.i.f2496c, true);
            }
            b.a.o.d dVar = new b.a.o.d(context, 0);
            dVar.getTheme().setTo(themeNewTheme);
            this.l = dVar;
            TypedArray typedArrayObtainStyledAttributes = dVar.obtainStyledAttributes(b.a.j.y0);
            this.f249b = typedArrayObtainStyledAttributes.getResourceId(b.a.j.B0, 0);
            this.f253f = typedArrayObtainStyledAttributes.getResourceId(b.a.j.A0, 0);
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    private final class w implements androidx.appcompat.view.menu.m.a {
        w() {
        }

        @Override // androidx.appcompat.view.menu.m.a
        public void a(androidx.appcompat.view.menu.g gVar, boolean z) {
            androidx.appcompat.view.menu.g gVarF = gVar.F();
            boolean z2 = gVarF != gVar;
            h hVar = h.this;
            if (z2) {
                gVar = gVarF;
            }
            v vVarA0 = hVar.a0(gVar);
            if (vVarA0 != null) {
                if (!z2) {
                    h.this.Q(vVarA0, z);
                } else {
                    h.this.M(vVarA0.f248a, vVarA0, gVarF);
                    h.this.Q(vVarA0, true);
                }
            }
        }

        @Override // androidx.appcompat.view.menu.m.a
        public boolean b(androidx.appcompat.view.menu.g gVar) {
            Window.Callback callbackH0;
            if (gVar != gVar.F()) {
                return true;
            }
            h hVar = h.this;
            if (!hVar.H || (callbackH0 = hVar.h0()) == null || h.this.S) {
                return true;
            }
            callbackH0.onMenuOpened(108, gVar);
            return true;
        }
    }

    static {
        int i2 = Build.VERSION.SDK_INT;
        boolean z = i2 < 21;
        f222f = z;
        f223g = new int[]{R.attr.windowBackground};
        f224h = !"robolectric".equals(Build.FINGERPRINT);
        f225i = i2 >= 17;
        if (!z || j) {
            return;
        }
        Thread.setDefaultUncaughtExceptionHandler(new a(Thread.getDefaultUncaughtExceptionHandler()));
        j = true;
    }

    h(Activity activity, androidx.appcompat.app.f fVar) {
        this(activity, null, fVar, activity);
    }

    private boolean B0(v vVar, int i2, KeyEvent keyEvent, int i3) {
        androidx.appcompat.view.menu.g gVar;
        boolean zPerformShortcut = false;
        if (keyEvent.isSystem()) {
            return false;
        }
        if ((vVar.m || C0(vVar, keyEvent)) && (gVar = vVar.j) != null) {
            zPerformShortcut = gVar.performShortcut(i2, keyEvent, i3);
        }
        if (zPerformShortcut && (i3 & 1) == 0 && this.s == null) {
            Q(vVar, true);
        }
        return zPerformShortcut;
    }

    private boolean C0(v vVar, KeyEvent keyEvent) {
        g0 g0Var;
        g0 g0Var2;
        g0 g0Var3;
        if (this.S) {
            return false;
        }
        if (vVar.m) {
            return true;
        }
        v vVar2 = this.O;
        if (vVar2 != null && vVar2 != vVar) {
            Q(vVar2, false);
        }
        Window.Callback callbackH0 = h0();
        if (callbackH0 != null) {
            vVar.f256i = callbackH0.onCreatePanelView(vVar.f248a);
        }
        int i2 = vVar.f248a;
        boolean z = i2 == 0 || i2 == 108;
        if (z && (g0Var3 = this.s) != null) {
            g0Var3.f();
        }
        if (vVar.f256i == null && (!z || !(A0() instanceof androidx.appcompat.app.m))) {
            androidx.appcompat.view.menu.g gVar = vVar.j;
            if (gVar == null || vVar.r) {
                if (gVar == null && (!l0(vVar) || vVar.j == null)) {
                    return false;
                }
                if (z && this.s != null) {
                    if (this.t == null) {
                        this.t = new j();
                    }
                    this.s.a(vVar.j, this.t);
                }
                vVar.j.h0();
                if (!callbackH0.onCreatePanelMenu(vVar.f248a, vVar.j)) {
                    vVar.c(null);
                    if (z && (g0Var = this.s) != null) {
                        g0Var.a(null, this.t);
                    }
                    return false;
                }
                vVar.r = false;
            }
            vVar.j.h0();
            Bundle bundle = vVar.s;
            if (bundle != null) {
                vVar.j.R(bundle);
                vVar.s = null;
            }
            if (!callbackH0.onPreparePanel(0, vVar.f256i, vVar.j)) {
                if (z && (g0Var2 = this.s) != null) {
                    g0Var2.a(null, this.t);
                }
                vVar.j.g0();
                return false;
            }
            boolean z2 = KeyCharacterMap.load(keyEvent != null ? keyEvent.getDeviceId() : -1).getKeyboardType() != 1;
            vVar.p = z2;
            vVar.j.setQwertyMode(z2);
            vVar.j.g0();
        }
        vVar.m = true;
        vVar.n = false;
        this.O = vVar;
        return true;
    }

    private void D0(boolean z) {
        g0 g0Var = this.s;
        if (g0Var == null || !g0Var.g() || (ViewConfiguration.get(this.l).hasPermanentMenuKey() && !this.s.b())) {
            v vVarF0 = f0(0, true);
            vVarF0.q = true;
            Q(vVarF0, false);
            z0(vVarF0, null);
            return;
        }
        Window.Callback callbackH0 = h0();
        if (this.s.c() && z) {
            this.s.d();
            if (this.S) {
                return;
            }
            callbackH0.onPanelClosed(108, f0(0, true).j);
            return;
        }
        if (callbackH0 == null || this.S) {
            return;
        }
        if (this.a0 && (this.b0 & 1) != 0) {
            this.m.getDecorView().removeCallbacks(this.c0);
            this.c0.run();
        }
        v vVarF1 = f0(0, true);
        androidx.appcompat.view.menu.g gVar = vVarF1.j;
        if (gVar == null || vVarF1.r || !callbackH0.onPreparePanel(0, vVarF1.f256i, gVar)) {
            return;
        }
        callbackH0.onMenuOpened(108, vVarF1.j);
        this.s.e();
    }

    private int E0(int i2) {
        if (i2 == 8) {
            Log.i("AppCompatDelegate", "You should now use the AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR id when requesting this feature.");
            return 108;
        }
        if (i2 != 9) {
            return i2;
        }
        Log.i("AppCompatDelegate", "You should now use the AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR_OVERLAY id when requesting this feature.");
        return 109;
    }

    private boolean G0(ViewParent viewParent) {
        if (viewParent == null) {
            return false;
        }
        View decorView = this.m.getDecorView();
        while (viewParent != null) {
            if (viewParent == decorView || !(viewParent instanceof View) || b0.T((View) viewParent)) {
                return false;
            }
            viewParent = viewParent.getParent();
        }
        return true;
    }

    private boolean I(boolean z) {
        if (this.S) {
            return false;
        }
        int iL = L();
        boolean zL0 = L0(p0(this.l, iL), z);
        if (iL == 0) {
            e0(this.l).e();
        } else {
            r rVar = this.Y;
            if (rVar != null) {
                rVar.a();
            }
        }
        if (iL == 3) {
            d0(this.l).e();
        } else {
            r rVar2 = this.Z;
            if (rVar2 != null) {
                rVar2.a();
            }
        }
        return zL0;
    }

    private void J() {
        ContentFrameLayout contentFrameLayout = (ContentFrameLayout) this.C.findViewById(R.id.content);
        View decorView = this.m.getDecorView();
        contentFrameLayout.b(decorView.getPaddingLeft(), decorView.getPaddingTop(), decorView.getPaddingRight(), decorView.getPaddingBottom());
        TypedArray typedArrayObtainStyledAttributes = this.l.obtainStyledAttributes(b.a.j.y0);
        typedArrayObtainStyledAttributes.getValue(b.a.j.K0, contentFrameLayout.getMinWidthMajor());
        typedArrayObtainStyledAttributes.getValue(b.a.j.L0, contentFrameLayout.getMinWidthMinor());
        int i2 = b.a.j.I0;
        if (typedArrayObtainStyledAttributes.hasValue(i2)) {
            typedArrayObtainStyledAttributes.getValue(i2, contentFrameLayout.getFixedWidthMajor());
        }
        int i3 = b.a.j.J0;
        if (typedArrayObtainStyledAttributes.hasValue(i3)) {
            typedArrayObtainStyledAttributes.getValue(i3, contentFrameLayout.getFixedWidthMinor());
        }
        int i4 = b.a.j.G0;
        if (typedArrayObtainStyledAttributes.hasValue(i4)) {
            typedArrayObtainStyledAttributes.getValue(i4, contentFrameLayout.getFixedHeightMajor());
        }
        int i5 = b.a.j.H0;
        if (typedArrayObtainStyledAttributes.hasValue(i5)) {
            typedArrayObtainStyledAttributes.getValue(i5, contentFrameLayout.getFixedHeightMinor());
        }
        typedArrayObtainStyledAttributes.recycle();
        contentFrameLayout.requestLayout();
    }

    private void J0() {
        if (this.B) {
            throw new AndroidRuntimeException("Window feature must be requested before adding content");
        }
    }

    private void K(Window window) {
        if (this.m != null) {
            throw new IllegalStateException("AppCompat has already installed itself into the Window");
        }
        Window.Callback callback = window.getCallback();
        if (callback instanceof p) {
            throw new IllegalStateException("AppCompat has already installed itself into the Window");
        }
        p pVar = new p(callback);
        this.n = pVar;
        window.setCallback(pVar);
        b1 b1VarU = b1.u(this.l, null, f223g);
        Drawable drawableH = b1VarU.h(0);
        if (drawableH != null) {
            window.setBackgroundDrawable(drawableH);
        }
        b1VarU.w();
        this.m = window;
    }

    private androidx.appcompat.app.e K0() {
        for (Context baseContext = this.l; baseContext != null; baseContext = ((ContextWrapper) baseContext).getBaseContext()) {
            if (baseContext instanceof androidx.appcompat.app.e) {
                return (androidx.appcompat.app.e) baseContext;
            }
            if (!(baseContext instanceof ContextWrapper)) {
                break;
            }
        }
        return null;
    }

    private int L() {
        int i2 = this.U;
        return i2 != -100 ? i2 : androidx.appcompat.app.g.j();
    }

    /* JADX WARN: Code duplicated, block: B:20:0x004b  */
    private boolean L0(int i2, boolean z) {
        boolean z2;
        Configuration configurationR = R(this.l, i2, null);
        boolean zN0 = n0();
        Configuration configuration = this.T;
        if (configuration == null) {
            configuration = this.l.getResources().getConfiguration();
        }
        int i3 = configuration.uiMode & 48;
        int i4 = configurationR.uiMode & 48;
        boolean z3 = true;
        if (i3 != i4 && z && !zN0 && this.Q && (f224h || this.R)) {
            Object obj = this.k;
            if (!(obj instanceof Activity) || ((Activity) obj).isChild()) {
                z2 = false;
            } else {
                androidx.core.app.b.l((Activity) this.k);
                z2 = true;
            }
        } else {
            z2 = false;
        }
        if (z2 || i3 == i4) {
            z3 = z2;
        } else {
            M0(i4, zN0, null);
        }
        if (z3) {
            Object obj2 = this.k;
            if (obj2 instanceof androidx.appcompat.app.e) {
                ((androidx.appcompat.app.e) obj2).M(i2);
            }
        }
        return z3;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void M0(int i2, boolean z, Configuration configuration) {
        Resources resources = this.l.getResources();
        Configuration configuration2 = new Configuration(resources.getConfiguration());
        if (configuration != null) {
            configuration2.updateFrom(configuration);
        }
        configuration2.uiMode = i2 | (resources.getConfiguration().uiMode & (-49));
        resources.updateConfiguration(configuration2, null);
        int i3 = Build.VERSION.SDK_INT;
        if (i3 < 26) {
            androidx.appcompat.app.l.a(resources);
        }
        int i4 = this.V;
        if (i4 != 0) {
            this.l.setTheme(i4);
            if (i3 >= 23) {
                this.l.getTheme().applyStyle(this.V, true);
            }
        }
        if (z) {
            Object obj = this.k;
            if (obj instanceof Activity) {
                Activity activity = (Activity) obj;
                if (activity instanceof androidx.lifecycle.k) {
                    if (((androidx.lifecycle.k) activity).a().b().a(androidx.lifecycle.g.c.CREATED)) {
                        activity.onConfigurationChanged(configuration2);
                    }
                } else {
                    if (!this.R || this.S) {
                        return;
                    }
                    activity.onConfigurationChanged(configuration2);
                }
            }
        }
    }

    private void O() {
        r rVar = this.Y;
        if (rVar != null) {
            rVar.a();
        }
        r rVar2 = this.Z;
        if (rVar2 != null) {
            rVar2.a();
        }
    }

    private void O0(View view) {
        view.setBackgroundColor((b0.N(view) & 8192) != 0 ? androidx.core.content.a.c(this.l, b.a.c.f2442b) : androidx.core.content.a.c(this.l, b.a.c.f2441a));
    }

    private Configuration R(Context context, int i2, Configuration configuration) {
        int i3;
        if (i2 != 1) {
            i3 = i2 != 2 ? context.getApplicationContext().getResources().getConfiguration().uiMode & 48 : 32;
        } else {
            i3 = 16;
        }
        Configuration configuration2 = new Configuration();
        configuration2.fontScale = 0.0f;
        if (configuration != null) {
            configuration2.setTo(configuration);
        }
        configuration2.uiMode = i3 | (configuration2.uiMode & (-49));
        return configuration2;
    }

    private ViewGroup S() {
        ViewGroup viewGroup;
        TypedArray typedArrayObtainStyledAttributes = this.l.obtainStyledAttributes(b.a.j.y0);
        int i2 = b.a.j.D0;
        if (!typedArrayObtainStyledAttributes.hasValue(i2)) {
            typedArrayObtainStyledAttributes.recycle();
            throw new IllegalStateException("You need to use a Theme.AppCompat theme (or descendant) with this activity.");
        }
        if (typedArrayObtainStyledAttributes.getBoolean(b.a.j.M0, false)) {
            A(1);
        } else if (typedArrayObtainStyledAttributes.getBoolean(i2, false)) {
            A(108);
        }
        if (typedArrayObtainStyledAttributes.getBoolean(b.a.j.E0, false)) {
            A(109);
        }
        if (typedArrayObtainStyledAttributes.getBoolean(b.a.j.F0, false)) {
            A(10);
        }
        this.K = typedArrayObtainStyledAttributes.getBoolean(b.a.j.z0, false);
        typedArrayObtainStyledAttributes.recycle();
        Z();
        this.m.getDecorView();
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(this.l);
        if (this.L) {
            viewGroup = this.J ? (ViewGroup) layoutInflaterFrom.inflate(b.a.g.o, (ViewGroup) null) : (ViewGroup) layoutInflaterFrom.inflate(b.a.g.n, (ViewGroup) null);
        } else if (this.K) {
            viewGroup = (ViewGroup) layoutInflaterFrom.inflate(b.a.g.f2481f, (ViewGroup) null);
            this.I = false;
            this.H = false;
        } else if (this.H) {
            TypedValue typedValue = new TypedValue();
            this.l.getTheme().resolveAttribute(b.a.a.f2436f, typedValue, true);
            viewGroup = (ViewGroup) LayoutInflater.from(typedValue.resourceId != 0 ? new b.a.o.d(this.l, typedValue.resourceId) : this.l).inflate(b.a.g.p, (ViewGroup) null);
            g0 g0Var = (g0) viewGroup.findViewById(b.a.f.p);
            this.s = g0Var;
            g0Var.setWindowCallback(h0());
            if (this.I) {
                this.s.k(109);
            }
            if (this.F) {
                this.s.k(2);
            }
            if (this.G) {
                this.s.k(5);
            }
        } else {
            viewGroup = null;
        }
        if (viewGroup == null) {
            throw new IllegalArgumentException("AppCompat does not support the current theme features: { windowActionBar: " + this.H + ", windowActionBarOverlay: " + this.I + ", android:windowIsFloating: " + this.K + ", windowActionModeOverlay: " + this.J + ", windowNoTitle: " + this.L + " }");
        }
        if (Build.VERSION.SDK_INT >= 21) {
            b0.C0(viewGroup, new c());
        } else if (viewGroup instanceof k0) {
            ((k0) viewGroup).setOnFitSystemWindowsListener(new d());
        }
        if (this.s == null) {
            this.D = (TextView) viewGroup.findViewById(b.a.f.M);
        }
        h1.c(viewGroup);
        ContentFrameLayout contentFrameLayout = (ContentFrameLayout) viewGroup.findViewById(b.a.f.f2468b);
        ViewGroup viewGroup2 = (ViewGroup) this.m.findViewById(R.id.content);
        if (viewGroup2 != null) {
            while (viewGroup2.getChildCount() > 0) {
                View childAt = viewGroup2.getChildAt(0);
                viewGroup2.removeViewAt(0);
                contentFrameLayout.addView(childAt);
            }
            viewGroup2.setId(-1);
            contentFrameLayout.setId(R.id.content);
            if (viewGroup2 instanceof FrameLayout) {
                ((FrameLayout) viewGroup2).setForeground(null);
            }
        }
        this.m.setContentView(viewGroup);
        contentFrameLayout.setAttachListener(new e());
        return viewGroup;
    }

    private void Y() {
        if (this.B) {
            return;
        }
        this.C = S();
        CharSequence charSequenceG0 = g0();
        if (!TextUtils.isEmpty(charSequenceG0)) {
            g0 g0Var = this.s;
            if (g0Var != null) {
                g0Var.setWindowTitle(charSequenceG0);
            } else if (A0() != null) {
                A0().A(charSequenceG0);
            } else {
                TextView textView = this.D;
                if (textView != null) {
                    textView.setText(charSequenceG0);
                }
            }
        }
        J();
        y0(this.C);
        this.B = true;
        v vVarF0 = f0(0, false);
        if (this.S) {
            return;
        }
        if (vVarF0 == null || vVarF0.j == null) {
            m0(108);
        }
    }

    private void Z() {
        if (this.m == null) {
            Object obj = this.k;
            if (obj instanceof Activity) {
                K(((Activity) obj).getWindow());
            }
        }
        if (this.m == null) {
            throw new IllegalStateException("We have not been given a Window");
        }
    }

    private static Configuration b0(Configuration configuration, Configuration configuration2) {
        Configuration configuration3 = new Configuration();
        configuration3.fontScale = 0.0f;
        if (configuration2 != null && configuration.diff(configuration2) != 0) {
            float f2 = configuration.fontScale;
            float f3 = configuration2.fontScale;
            if (f2 != f3) {
                configuration3.fontScale = f3;
            }
            int i2 = configuration.mcc;
            int i3 = configuration2.mcc;
            if (i2 != i3) {
                configuration3.mcc = i3;
            }
            int i4 = configuration.mnc;
            int i5 = configuration2.mnc;
            if (i4 != i5) {
                configuration3.mnc = i5;
            }
            int i6 = Build.VERSION.SDK_INT;
            if (i6 >= 24) {
                n.a(configuration, configuration2, configuration3);
            } else if (!b.g.k.c.a(configuration.locale, configuration2.locale)) {
                configuration3.locale = configuration2.locale;
            }
            int i7 = configuration.touchscreen;
            int i8 = configuration2.touchscreen;
            if (i7 != i8) {
                configuration3.touchscreen = i8;
            }
            int i9 = configuration.keyboard;
            int i10 = configuration2.keyboard;
            if (i9 != i10) {
                configuration3.keyboard = i10;
            }
            int i11 = configuration.keyboardHidden;
            int i12 = configuration2.keyboardHidden;
            if (i11 != i12) {
                configuration3.keyboardHidden = i12;
            }
            int i13 = configuration.navigation;
            int i14 = configuration2.navigation;
            if (i13 != i14) {
                configuration3.navigation = i14;
            }
            int i15 = configuration.navigationHidden;
            int i16 = configuration2.navigationHidden;
            if (i15 != i16) {
                configuration3.navigationHidden = i16;
            }
            int i17 = configuration.orientation;
            int i18 = configuration2.orientation;
            if (i17 != i18) {
                configuration3.orientation = i18;
            }
            int i19 = configuration.screenLayout & 15;
            int i20 = configuration2.screenLayout;
            if (i19 != (i20 & 15)) {
                configuration3.screenLayout |= i20 & 15;
            }
            int i21 = configuration.screenLayout & 192;
            int i22 = configuration2.screenLayout;
            if (i21 != (i22 & 192)) {
                configuration3.screenLayout |= i22 & 192;
            }
            int i23 = configuration.screenLayout & 48;
            int i24 = configuration2.screenLayout;
            if (i23 != (i24 & 48)) {
                configuration3.screenLayout |= i24 & 48;
            }
            int i25 = configuration.screenLayout & 768;
            int i26 = configuration2.screenLayout;
            if (i25 != (i26 & 768)) {
                configuration3.screenLayout |= i26 & 768;
            }
            if (i6 >= 26) {
                o.a(configuration, configuration2, configuration3);
            }
            int i27 = configuration.uiMode & 15;
            int i28 = configuration2.uiMode;
            if (i27 != (i28 & 15)) {
                configuration3.uiMode |= i28 & 15;
            }
            int i29 = configuration.uiMode & 48;
            int i30 = configuration2.uiMode;
            if (i29 != (i30 & 48)) {
                configuration3.uiMode |= i30 & 48;
            }
            int i31 = configuration.screenWidthDp;
            int i32 = configuration2.screenWidthDp;
            if (i31 != i32) {
                configuration3.screenWidthDp = i32;
            }
            int i33 = configuration.screenHeightDp;
            int i34 = configuration2.screenHeightDp;
            if (i33 != i34) {
                configuration3.screenHeightDp = i34;
            }
            int i35 = configuration.smallestScreenWidthDp;
            int i36 = configuration2.smallestScreenWidthDp;
            if (i35 != i36) {
                configuration3.smallestScreenWidthDp = i36;
            }
            if (i6 >= 17) {
                l.b(configuration, configuration2, configuration3);
            }
        }
        return configuration3;
    }

    private r d0(Context context) {
        if (this.Z == null) {
            this.Z = new q(context);
        }
        return this.Z;
    }

    private r e0(Context context) {
        if (this.Y == null) {
            this.Y = new s(androidx.appcompat.app.o.a(context));
        }
        return this.Y;
    }

    private void i0() {
        Y();
        if (this.H && this.p == null) {
            Object obj = this.k;
            if (obj instanceof Activity) {
                this.p = new androidx.appcompat.app.p((Activity) this.k, this.I);
            } else if (obj instanceof Dialog) {
                this.p = new androidx.appcompat.app.p((Dialog) this.k);
            }
            androidx.appcompat.app.a aVar = this.p;
            if (aVar != null) {
                aVar.r(this.d0);
            }
        }
    }

    private boolean j0(v vVar) {
        View view = vVar.f256i;
        if (view != null) {
            vVar.f255h = view;
            return true;
        }
        if (vVar.j == null) {
            return false;
        }
        if (this.u == null) {
            this.u = new w();
        }
        View view2 = (View) vVar.a(this.u);
        vVar.f255h = view2;
        return view2 != null;
    }

    private boolean k0(v vVar) {
        vVar.d(c0());
        vVar.f254g = new u(vVar.l);
        vVar.f250c = 81;
        return true;
    }

    private boolean l0(v vVar) {
        Context context = this.l;
        int i2 = vVar.f248a;
        if ((i2 == 0 || i2 == 108) && this.s != null) {
            TypedValue typedValue = new TypedValue();
            Resources.Theme theme = context.getTheme();
            theme.resolveAttribute(b.a.a.f2436f, typedValue, true);
            Resources.Theme themeNewTheme = null;
            if (typedValue.resourceId != 0) {
                themeNewTheme = context.getResources().newTheme();
                themeNewTheme.setTo(theme);
                themeNewTheme.applyStyle(typedValue.resourceId, true);
                themeNewTheme.resolveAttribute(b.a.a.f2437g, typedValue, true);
            } else {
                theme.resolveAttribute(b.a.a.f2437g, typedValue, true);
            }
            if (typedValue.resourceId != 0) {
                if (themeNewTheme == null) {
                    themeNewTheme = context.getResources().newTheme();
                    themeNewTheme.setTo(theme);
                }
                themeNewTheme.applyStyle(typedValue.resourceId, true);
            }
            if (themeNewTheme != null) {
                b.a.o.d dVar = new b.a.o.d(context, 0);
                dVar.getTheme().setTo(themeNewTheme);
                context = dVar;
            }
        }
        androidx.appcompat.view.menu.g gVar = new androidx.appcompat.view.menu.g(context);
        gVar.V(this);
        vVar.c(gVar);
        return true;
    }

    private void m0(int i2) {
        this.b0 = (1 << i2) | this.b0;
        if (this.a0) {
            return;
        }
        b0.i0(this.m.getDecorView(), this.c0);
        this.a0 = true;
    }

    private boolean n0() {
        int i2;
        if (!this.X && (this.k instanceof Activity)) {
            PackageManager packageManager = this.l.getPackageManager();
            if (packageManager == null) {
                return false;
            }
            try {
                int i3 = Build.VERSION.SDK_INT;
                if (i3 >= 29) {
                    i2 = 269221888;
                } else {
                    i2 = i3 >= 24 ? 786432 : 0;
                }
                ActivityInfo activityInfo = packageManager.getActivityInfo(new ComponentName(this.l, this.k.getClass()), i2);
                this.W = (activityInfo == null || (activityInfo.configChanges & 512) == 0) ? false : true;
            } catch (PackageManager.NameNotFoundException e2) {
                Log.d("AppCompatDelegate", "Exception while getting ActivityInfo", e2);
                this.W = false;
            }
        }
        this.X = true;
        return this.W;
    }

    private boolean s0(int i2, KeyEvent keyEvent) {
        if (keyEvent.getRepeatCount() != 0) {
            return false;
        }
        v vVarF0 = f0(i2, true);
        if (vVarF0.o) {
            return false;
        }
        return C0(vVarF0, keyEvent);
    }

    /* JADX WARN: Code duplicated, block: B:34:0x0062  */
    private boolean v0(int i2, KeyEvent keyEvent) {
        boolean zC0;
        g0 g0Var;
        if (this.v != null) {
            return false;
        }
        boolean zD = true;
        v vVarF0 = f0(i2, true);
        if (i2 != 0 || (g0Var = this.s) == null || !g0Var.g() || ViewConfiguration.get(this.l).hasPermanentMenuKey()) {
            boolean z = vVarF0.o;
            if (z || vVarF0.n) {
                Q(vVarF0, true);
                zD = z;
            } else if (vVarF0.m) {
                if (vVarF0.r) {
                    vVarF0.m = false;
                    zC0 = C0(vVarF0, keyEvent);
                } else {
                    zC0 = true;
                }
                if (zC0) {
                    z0(vVarF0, keyEvent);
                } else {
                    zD = false;
                }
            } else {
                zD = false;
            }
        } else if (this.s.c()) {
            zD = this.s.d();
        } else if (this.S || !C0(vVarF0, keyEvent)) {
            zD = false;
        } else {
            zD = this.s.e();
        }
        if (zD) {
            AudioManager audioManager = (AudioManager) this.l.getApplicationContext().getSystemService("audio");
            if (audioManager != null) {
                audioManager.playSoundEffect(0);
            } else {
                Log.w("AppCompatDelegate", "Couldn't get audio manager");
            }
        }
        return zD;
    }

    private void z0(v vVar, KeyEvent keyEvent) {
        int i2;
        ViewGroup.LayoutParams layoutParams;
        if (vVar.o || this.S) {
            return;
        }
        if (vVar.f248a == 0) {
            if ((this.l.getResources().getConfiguration().screenLayout & 15) == 4) {
                return;
            }
        }
        Window.Callback callbackH0 = h0();
        if (callbackH0 != null && !callbackH0.onMenuOpened(vVar.f248a, vVar.j)) {
            Q(vVar, true);
            return;
        }
        WindowManager windowManager = (WindowManager) this.l.getSystemService("window");
        if (windowManager != null && C0(vVar, keyEvent)) {
            ViewGroup viewGroup = vVar.f254g;
            if (viewGroup != null && !vVar.q) {
                View view = vVar.f256i;
                if (view != null && (layoutParams = view.getLayoutParams()) != null && layoutParams.width == -1) {
                    i2 = -1;
                }
                vVar.n = false;
                WindowManager.LayoutParams layoutParams2 = new WindowManager.LayoutParams(i2, -2, vVar.f251d, vVar.f252e, 1002, 8519680, -3);
                layoutParams2.gravity = vVar.f250c;
                layoutParams2.windowAnimations = vVar.f253f;
                windowManager.addView(vVar.f254g, layoutParams2);
                vVar.o = true;
            }
            if (viewGroup == null) {
                if (!k0(vVar) || vVar.f254g == null) {
                    return;
                }
            } else if (vVar.q && viewGroup.getChildCount() > 0) {
                vVar.f254g.removeAllViews();
            }
            if (!j0(vVar) || !vVar.b()) {
                vVar.q = true;
                return;
            }
            ViewGroup.LayoutParams layoutParams3 = vVar.f255h.getLayoutParams();
            if (layoutParams3 == null) {
                layoutParams3 = new ViewGroup.LayoutParams(-2, -2);
            }
            vVar.f254g.setBackgroundResource(vVar.f249b);
            ViewParent parent = vVar.f255h.getParent();
            if (parent instanceof ViewGroup) {
                ((ViewGroup) parent).removeView(vVar.f255h);
            }
            vVar.f254g.addView(vVar.f255h, layoutParams3);
            if (!vVar.f255h.hasFocus()) {
                vVar.f255h.requestFocus();
            }
            i2 = -2;
            vVar.n = false;
            WindowManager.LayoutParams layoutParams4 = new WindowManager.LayoutParams(i2, -2, vVar.f251d, vVar.f252e, 1002, 8519680, -3);
            layoutParams4.gravity = vVar.f250c;
            layoutParams4.windowAnimations = vVar.f253f;
            windowManager.addView(vVar.f254g, layoutParams4);
            vVar.o = true;
        }
    }

    @Override // androidx.appcompat.app.g
    public boolean A(int i2) {
        int iE0 = E0(i2);
        if (this.L && iE0 == 108) {
            return false;
        }
        if (this.H && iE0 == 1) {
            this.H = false;
        }
        if (iE0 == 1) {
            J0();
            this.L = true;
            return true;
        }
        if (iE0 == 2) {
            J0();
            this.F = true;
            return true;
        }
        if (iE0 == 5) {
            J0();
            this.G = true;
            return true;
        }
        if (iE0 == 10) {
            J0();
            this.J = true;
            return true;
        }
        if (iE0 == 108) {
            J0();
            this.H = true;
            return true;
        }
        if (iE0 != 109) {
            return this.m.requestFeature(iE0);
        }
        J0();
        this.I = true;
        return true;
    }

    final androidx.appcompat.app.a A0() {
        return this.p;
    }

    @Override // androidx.appcompat.app.g
    public void B(int i2) {
        Y();
        ViewGroup viewGroup = (ViewGroup) this.C.findViewById(R.id.content);
        viewGroup.removeAllViews();
        LayoutInflater.from(this.l).inflate(i2, viewGroup);
        this.n.a().onContentChanged();
    }

    @Override // androidx.appcompat.app.g
    public void C(View view) {
        Y();
        ViewGroup viewGroup = (ViewGroup) this.C.findViewById(R.id.content);
        viewGroup.removeAllViews();
        viewGroup.addView(view);
        this.n.a().onContentChanged();
    }

    @Override // androidx.appcompat.app.g
    public void D(View view, ViewGroup.LayoutParams layoutParams) {
        Y();
        ViewGroup viewGroup = (ViewGroup) this.C.findViewById(R.id.content);
        viewGroup.removeAllViews();
        viewGroup.addView(view, layoutParams);
        this.n.a().onContentChanged();
    }

    @Override // androidx.appcompat.app.g
    public void E(Toolbar toolbar) {
        if (this.k instanceof Activity) {
            androidx.appcompat.app.a aVarN = n();
            if (aVarN instanceof androidx.appcompat.app.p) {
                throw new IllegalStateException("This Activity already has an action bar supplied by the window decor. Do not request Window.FEATURE_SUPPORT_ACTION_BAR and set windowActionBar to false in your theme to use a Toolbar instead.");
            }
            this.q = null;
            if (aVarN != null) {
                aVarN.n();
            }
            this.p = null;
            if (toolbar != null) {
                androidx.appcompat.app.m mVar = new androidx.appcompat.app.m(toolbar, g0(), this.n);
                this.p = mVar;
                this.n.b(mVar.f284c);
            } else {
                this.n.b(null);
            }
            p();
        }
    }

    @Override // androidx.appcompat.app.g
    public void F(int i2) {
        this.V = i2;
    }

    final boolean F0() {
        ViewGroup viewGroup;
        return this.B && (viewGroup = this.C) != null && b0.U(viewGroup);
    }

    @Override // androidx.appcompat.app.g
    public final void G(CharSequence charSequence) {
        this.r = charSequence;
        g0 g0Var = this.s;
        if (g0Var != null) {
            g0Var.setWindowTitle(charSequence);
            return;
        }
        if (A0() != null) {
            A0().A(charSequence);
            return;
        }
        TextView textView = this.D;
        if (textView != null) {
            textView.setText(charSequence);
        }
    }

    public boolean H() {
        return I(true);
    }

    public b.a.o.b H0(b.a.o.b.a aVar) {
        androidx.appcompat.app.f fVar;
        if (aVar == null) {
            throw new IllegalArgumentException("ActionMode callback can not be null.");
        }
        b.a.o.b bVar = this.v;
        if (bVar != null) {
            bVar.c();
        }
        k kVar = new k(aVar);
        androidx.appcompat.app.a aVarN = n();
        if (aVarN != null) {
            b.a.o.b bVarB = aVarN.B(kVar);
            this.v = bVarB;
            if (bVarB != null && (fVar = this.o) != null) {
                fVar.k(bVarB);
            }
        }
        if (this.v == null) {
            this.v = I0(kVar);
        }
        return this.v;
    }

    b.a.o.b I0(b.a.o.b.a aVar) {
        b.a.o.b bVarR;
        Context dVar;
        androidx.appcompat.app.f fVar;
        X();
        b.a.o.b bVar = this.v;
        if (bVar != null) {
            bVar.c();
        }
        if (!(aVar instanceof k)) {
            aVar = new k(aVar);
        }
        androidx.appcompat.app.f fVar2 = this.o;
        if (fVar2 == null || this.S) {
            bVarR = null;
        } else {
            try {
                bVarR = fVar2.r(aVar);
            } catch (AbstractMethodError unused) {
                bVarR = null;
            }
        }
        if (bVarR != null) {
            this.v = bVarR;
        } else {
            if (this.w == null) {
                if (this.K) {
                    TypedValue typedValue = new TypedValue();
                    Resources.Theme theme = this.l.getTheme();
                    theme.resolveAttribute(b.a.a.f2436f, typedValue, true);
                    if (typedValue.resourceId != 0) {
                        Resources.Theme themeNewTheme = this.l.getResources().newTheme();
                        themeNewTheme.setTo(theme);
                        themeNewTheme.applyStyle(typedValue.resourceId, true);
                        dVar = new b.a.o.d(this.l, 0);
                        dVar.getTheme().setTo(themeNewTheme);
                    } else {
                        dVar = this.l;
                    }
                    this.w = new ActionBarContextView(dVar);
                    PopupWindow popupWindow = new PopupWindow(dVar, (AttributeSet) null, b.a.a.f2439i);
                    this.x = popupWindow;
                    androidx.core.widget.i.b(popupWindow, 2);
                    this.x.setContentView(this.w);
                    this.x.setWidth(-1);
                    dVar.getTheme().resolveAttribute(b.a.a.f2432b, typedValue, true);
                    this.w.setContentHeight(TypedValue.complexToDimensionPixelSize(typedValue.data, dVar.getResources().getDisplayMetrics()));
                    this.x.setHeight(-2);
                    this.y = new f();
                } else {
                    ViewStubCompat viewStubCompat = (ViewStubCompat) this.C.findViewById(b.a.f.f2474h);
                    if (viewStubCompat != null) {
                        viewStubCompat.setLayoutInflater(LayoutInflater.from(c0()));
                        this.w = (ActionBarContextView) viewStubCompat.a();
                    }
                }
            }
            if (this.w != null) {
                X();
                this.w.k();
                b.a.o.e eVar = new b.a.o.e(this.w.getContext(), this.w, aVar, this.x == null);
                if (aVar.c(eVar, eVar.e())) {
                    eVar.k();
                    this.w.h(eVar);
                    this.v = eVar;
                    if (F0()) {
                        this.w.setAlpha(0.0f);
                        f0 f0VarA = b0.d(this.w).a(1.0f);
                        this.z = f0VarA;
                        f0VarA.g(new g());
                    } else {
                        this.w.setAlpha(1.0f);
                        this.w.setVisibility(0);
                        if (this.w.getParent() instanceof View) {
                            b0.n0((View) this.w.getParent());
                        }
                    }
                    if (this.x != null) {
                        this.m.getDecorView().post(this.y);
                    }
                } else {
                    this.v = null;
                }
            }
        }
        b.a.o.b bVar2 = this.v;
        if (bVar2 != null && (fVar = this.o) != null) {
            fVar.k(bVar2);
        }
        return this.v;
    }

    void M(int i2, v vVar, Menu menu) {
        if (menu == null) {
            if (vVar == null && i2 >= 0) {
                v[] vVarArr = this.N;
                if (i2 < vVarArr.length) {
                    vVar = vVarArr[i2];
                }
            }
            if (vVar != null) {
                menu = vVar.j;
            }
        }
        if ((vVar == null || vVar.o) && !this.S) {
            this.n.a().onPanelClosed(i2, menu);
        }
    }

    void N(androidx.appcompat.view.menu.g gVar) {
        if (this.M) {
            return;
        }
        this.M = true;
        this.s.l();
        Window.Callback callbackH0 = h0();
        if (callbackH0 != null && !this.S) {
            callbackH0.onPanelClosed(108, gVar);
        }
        this.M = false;
    }

    final int N0(j0 j0Var, Rect rect) {
        int iM;
        boolean z;
        boolean z2;
        if (j0Var != null) {
            iM = j0Var.m();
        } else {
            iM = rect != null ? rect.top : 0;
        }
        ActionBarContextView actionBarContextView = this.w;
        if (actionBarContextView == null || !(actionBarContextView.getLayoutParams() instanceof ViewGroup.MarginLayoutParams)) {
            z = false;
        } else {
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) this.w.getLayoutParams();
            boolean z3 = true;
            if (this.w.isShown()) {
                if (this.e0 == null) {
                    this.e0 = new Rect();
                    this.f0 = new Rect();
                }
                Rect rect2 = this.e0;
                Rect rect3 = this.f0;
                if (j0Var == null) {
                    rect2.set(rect);
                } else {
                    rect2.set(j0Var.k(), j0Var.m(), j0Var.l(), j0Var.j());
                }
                h1.a(this.C, rect2, rect3);
                int i2 = rect2.top;
                int i3 = rect2.left;
                int i4 = rect2.right;
                j0 j0VarK = b0.K(this.C);
                int iK = j0VarK == null ? 0 : j0VarK.k();
                int iL = j0VarK == null ? 0 : j0VarK.l();
                if (marginLayoutParams.topMargin == i2 && marginLayoutParams.leftMargin == i3 && marginLayoutParams.rightMargin == i4) {
                    z2 = false;
                } else {
                    marginLayoutParams.topMargin = i2;
                    marginLayoutParams.leftMargin = i3;
                    marginLayoutParams.rightMargin = i4;
                    z2 = true;
                }
                if (i2 <= 0 || this.E != null) {
                    View view = this.E;
                    if (view != null) {
                        ViewGroup.MarginLayoutParams marginLayoutParams2 = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
                        int i5 = marginLayoutParams2.height;
                        int i6 = marginLayoutParams.topMargin;
                        if (i5 != i6 || marginLayoutParams2.leftMargin != iK || marginLayoutParams2.rightMargin != iL) {
                            marginLayoutParams2.height = i6;
                            marginLayoutParams2.leftMargin = iK;
                            marginLayoutParams2.rightMargin = iL;
                            this.E.setLayoutParams(marginLayoutParams2);
                        }
                    }
                } else {
                    View view2 = new View(this.l);
                    this.E = view2;
                    view2.setVisibility(8);
                    FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, marginLayoutParams.topMargin, 51);
                    layoutParams.leftMargin = iK;
                    layoutParams.rightMargin = iL;
                    this.C.addView(this.E, -1, layoutParams);
                }
                View view3 = this.E;
                z3 = view3 != null;
                if (z3 && view3.getVisibility() != 0) {
                    O0(this.E);
                }
                if (!this.J && z3) {
                    iM = 0;
                }
                z = z3;
                z3 = z2;
            } else if (marginLayoutParams.topMargin != 0) {
                marginLayoutParams.topMargin = 0;
                z = false;
            } else {
                z = false;
                z3 = false;
            }
            if (z3) {
                this.w.setLayoutParams(marginLayoutParams);
            }
        }
        View view4 = this.E;
        if (view4 != null) {
            view4.setVisibility(z ? 0 : 8);
        }
        return iM;
    }

    void P(int i2) {
        Q(f0(i2, true), true);
    }

    void Q(v vVar, boolean z) {
        ViewGroup viewGroup;
        g0 g0Var;
        if (z && vVar.f248a == 0 && (g0Var = this.s) != null && g0Var.c()) {
            N(vVar.j);
            return;
        }
        WindowManager windowManager = (WindowManager) this.l.getSystemService("window");
        if (windowManager != null && vVar.o && (viewGroup = vVar.f254g) != null) {
            windowManager.removeView(viewGroup);
            if (z) {
                M(vVar.f248a, vVar, null);
            }
        }
        vVar.m = false;
        vVar.n = false;
        vVar.o = false;
        vVar.f255h = null;
        vVar.q = true;
        if (this.O == vVar) {
            this.O = null;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public View T(View view, String str, Context context, AttributeSet attributeSet) {
        boolean z;
        boolean zG0 = false;
        if (this.g0 == null) {
            String string = this.l.obtainStyledAttributes(b.a.j.y0).getString(b.a.j.C0);
            if (string == null) {
                this.g0 = new androidx.appcompat.app.j();
            } else {
                try {
                    this.g0 = (androidx.appcompat.app.j) this.l.getClassLoader().loadClass(string).getDeclaredConstructor(new Class[0]).newInstance(new Object[0]);
                } catch (Throwable th) {
                    Log.i("AppCompatDelegate", "Failed to instantiate custom view inflater " + string + ". Falling back to default.", th);
                    this.g0 = new androidx.appcompat.app.j();
                }
            }
        }
        boolean z2 = f222f;
        if (z2) {
            if (this.h0 == null) {
                this.h0 = new androidx.appcompat.app.k();
            }
            if (this.h0.a(attributeSet)) {
                z = true;
            } else {
                if (!(attributeSet instanceof XmlPullParser)) {
                    zG0 = G0((ViewParent) view);
                } else if (((XmlPullParser) attributeSet).getDepth() > 1) {
                    zG0 = true;
                }
                z = zG0;
            }
        } else {
            z = false;
        }
        return this.g0.r(view, str, context, attributeSet, z, z2, true, g1.c());
    }

    void U() {
        androidx.appcompat.view.menu.g gVar;
        g0 g0Var = this.s;
        if (g0Var != null) {
            g0Var.l();
        }
        if (this.x != null) {
            this.m.getDecorView().removeCallbacks(this.y);
            if (this.x.isShowing()) {
                try {
                    this.x.dismiss();
                } catch (IllegalArgumentException unused) {
                }
            }
            this.x = null;
        }
        X();
        v vVarF0 = f0(0, false);
        if (vVarF0 == null || (gVar = vVarF0.j) == null) {
            return;
        }
        gVar.close();
    }

    boolean V(KeyEvent keyEvent) {
        View decorView;
        Object obj = this.k;
        if (((obj instanceof b.g.l.i.a) || (obj instanceof androidx.appcompat.app.i)) && (decorView = this.m.getDecorView()) != null && b.g.l.i.d(decorView, keyEvent)) {
            return true;
        }
        if (keyEvent.getKeyCode() == 82 && this.n.a().dispatchKeyEvent(keyEvent)) {
            return true;
        }
        int keyCode = keyEvent.getKeyCode();
        return keyEvent.getAction() == 0 ? r0(keyCode, keyEvent) : u0(keyCode, keyEvent);
    }

    void W(int i2) {
        v vVarF0;
        v vVarF1 = f0(i2, true);
        if (vVarF1.j != null) {
            Bundle bundle = new Bundle();
            vVarF1.j.T(bundle);
            if (bundle.size() > 0) {
                vVarF1.s = bundle;
            }
            vVarF1.j.h0();
            vVarF1.j.clear();
        }
        vVarF1.r = true;
        vVarF1.q = true;
        if ((i2 != 108 && i2 != 0) || this.s == null || (vVarF0 = f0(0, false)) == null) {
            return;
        }
        vVarF0.m = false;
        C0(vVarF0, null);
    }

    void X() {
        f0 f0Var = this.z;
        if (f0Var != null) {
            f0Var.b();
        }
    }

    @Override // androidx.appcompat.view.menu.g.a
    public boolean a(androidx.appcompat.view.menu.g gVar, MenuItem menuItem) {
        v vVarA0;
        Window.Callback callbackH0 = h0();
        if (callbackH0 == null || this.S || (vVarA0 = a0(gVar.F())) == null) {
            return false;
        }
        return callbackH0.onMenuItemSelected(vVarA0.f248a, menuItem);
    }

    v a0(Menu menu) {
        v[] vVarArr = this.N;
        int length = vVarArr != null ? vVarArr.length : 0;
        for (int i2 = 0; i2 < length; i2++) {
            v vVar = vVarArr[i2];
            if (vVar != null && vVar.j == menu) {
                return vVar;
            }
        }
        return null;
    }

    @Override // androidx.appcompat.view.menu.g.a
    public void b(androidx.appcompat.view.menu.g gVar) {
        D0(true);
    }

    final Context c0() {
        androidx.appcompat.app.a aVarN = n();
        Context contextK = aVarN != null ? aVarN.k() : null;
        return contextK == null ? this.l : contextK;
    }

    @Override // androidx.appcompat.app.g
    public void d(View view, ViewGroup.LayoutParams layoutParams) {
        Y();
        ((ViewGroup) this.C.findViewById(R.id.content)).addView(view, layoutParams);
        this.n.a().onContentChanged();
    }

    @Override // androidx.appcompat.app.g
    public Context f(Context context) {
        this.Q = true;
        int iP0 = p0(context, L());
        Configuration configurationB0 = null;
        if (f225i && (context instanceof ContextThemeWrapper)) {
            try {
                t.a((ContextThemeWrapper) context, R(context, iP0, null));
                return context;
            } catch (IllegalStateException unused) {
            }
        }
        if (context instanceof b.a.o.d) {
            try {
                ((b.a.o.d) context).a(R(context, iP0, null));
                return context;
            } catch (IllegalStateException unused2) {
            }
        }
        if (!f224h) {
            return super.f(context);
        }
        if (Build.VERSION.SDK_INT >= 17) {
            Configuration configuration = new Configuration();
            configuration.uiMode = -1;
            configuration.fontScale = 0.0f;
            Configuration configuration2 = l.a(context, configuration).getResources().getConfiguration();
            Configuration configuration3 = context.getResources().getConfiguration();
            configuration2.uiMode = configuration3.uiMode;
            if (!configuration2.equals(configuration3)) {
                configurationB0 = b0(configuration2, configuration3);
            }
        }
        Configuration configurationR = R(context, iP0, configurationB0);
        b.a.o.d dVar = new b.a.o.d(context, b.a.i.f2497d);
        dVar.a(configurationR);
        boolean z = false;
        try {
            z = context.getTheme() != null;
        } catch (NullPointerException unused3) {
        }
        if (z) {
            androidx.core.content.d.j.g.a(dVar.getTheme());
        }
        return super.f(dVar);
    }

    protected v f0(int i2, boolean z) {
        v[] vVarArr = this.N;
        if (vVarArr == null || vVarArr.length <= i2) {
            v[] vVarArr2 = new v[i2 + 1];
            if (vVarArr != null) {
                System.arraycopy(vVarArr, 0, vVarArr2, 0, vVarArr.length);
            }
            this.N = vVarArr2;
            vVarArr = vVarArr2;
        }
        v vVar = vVarArr[i2];
        if (vVar != null) {
            return vVar;
        }
        v vVar2 = new v(i2);
        vVarArr[i2] = vVar2;
        return vVar2;
    }

    final CharSequence g0() {
        Object obj = this.k;
        return obj instanceof Activity ? ((Activity) obj).getTitle() : this.r;
    }

    final Window.Callback h0() {
        return this.m.getCallback();
    }

    @Override // androidx.appcompat.app.g
    public <T extends View> T i(int i2) {
        Y();
        return (T) this.m.findViewById(i2);
    }

    @Override // androidx.appcompat.app.g
    public final androidx.appcompat.app.b.InterfaceC0010b k() {
        return new C0011h();
    }

    @Override // androidx.appcompat.app.g
    public int l() {
        return this.U;
    }

    @Override // androidx.appcompat.app.g
    public MenuInflater m() {
        if (this.q == null) {
            i0();
            androidx.appcompat.app.a aVar = this.p;
            this.q = new b.a.o.g(aVar != null ? aVar.k() : this.l);
        }
        return this.q;
    }

    @Override // androidx.appcompat.app.g
    public androidx.appcompat.app.a n() {
        i0();
        return this.p;
    }

    @Override // androidx.appcompat.app.g
    public void o() {
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(this.l);
        if (layoutInflaterFrom.getFactory() == null) {
            b.g.l.j.b(layoutInflaterFrom, this);
        } else {
            if (layoutInflaterFrom.getFactory2() instanceof h) {
                return;
            }
            Log.i("AppCompatDelegate", "The Activity's LayoutInflater already has a Factory installed so we can not install AppCompat's");
        }
    }

    public boolean o0() {
        return this.A;
    }

    @Override // android.view.LayoutInflater.Factory2
    public final View onCreateView(View view, String str, Context context, AttributeSet attributeSet) {
        return T(view, str, context, attributeSet);
    }

    @Override // androidx.appcompat.app.g
    public void p() {
        androidx.appcompat.app.a aVarN = n();
        if (aVarN == null || !aVarN.l()) {
            m0(0);
        }
    }

    int p0(Context context, int i2) {
        if (i2 == -100) {
            return -1;
        }
        if (i2 != -1) {
            if (i2 == 0) {
                if (Build.VERSION.SDK_INT < 23 || ((UiModeManager) context.getApplicationContext().getSystemService("uimode")).getNightMode() != 0) {
                    return e0(context).c();
                }
                return -1;
            }
            if (i2 != 1 && i2 != 2) {
                if (i2 == 3) {
                    return d0(context).c();
                }
                throw new IllegalStateException("Unknown value set for night mode. Please use one of the MODE_NIGHT values from AppCompatDelegate.");
            }
        }
        return i2;
    }

    @Override // androidx.appcompat.app.g
    public void q(Configuration configuration) {
        androidx.appcompat.app.a aVarN;
        if (this.H && this.B && (aVarN = n()) != null) {
            aVarN.m(configuration);
        }
        androidx.appcompat.widget.k.b().g(this.l);
        this.T = new Configuration(this.l.getResources().getConfiguration());
        I(false);
    }

    boolean q0() {
        b.a.o.b bVar = this.v;
        if (bVar != null) {
            bVar.c();
            return true;
        }
        androidx.appcompat.app.a aVarN = n();
        return aVarN != null && aVarN.h();
    }

    @Override // androidx.appcompat.app.g
    public void r(Bundle bundle) {
        this.Q = true;
        I(false);
        Z();
        Object obj = this.k;
        if (obj instanceof Activity) {
            String strC = null;
            try {
                strC = androidx.core.app.h.c((Activity) obj);
            } catch (IllegalArgumentException unused) {
            }
            if (strC != null) {
                androidx.appcompat.app.a aVarA0 = A0();
                if (aVarA0 == null) {
                    this.d0 = true;
                } else {
                    aVarA0.r(true);
                }
            }
            androidx.appcompat.app.g.c(this);
        }
        this.T = new Configuration(this.l.getResources().getConfiguration());
        this.R = true;
    }

    boolean r0(int i2, KeyEvent keyEvent) {
        if (i2 == 4) {
            this.P = (keyEvent.getFlags() & 128) != 0;
        } else if (i2 == 82) {
            s0(0, keyEvent);
            return true;
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0045  */
    @Override // androidx.appcompat.app.g
    public void s() {
        if (this.k instanceof Activity) {
            androidx.appcompat.app.g.y(this);
        }
        if (this.a0) {
            this.m.getDecorView().removeCallbacks(this.c0);
        }
        this.S = true;
        if (this.U != -100) {
            Object obj = this.k;
            if ((obj instanceof Activity) && ((Activity) obj).isChangingConfigurations()) {
                f221e.put(this.k.getClass().getName(), Integer.valueOf(this.U));
            } else {
                f221e.remove(this.k.getClass().getName());
            }
        } else {
            f221e.remove(this.k.getClass().getName());
        }
        androidx.appcompat.app.a aVar = this.p;
        if (aVar != null) {
            aVar.n();
        }
        O();
    }

    @Override // androidx.appcompat.app.g
    public void t(Bundle bundle) {
        Y();
    }

    boolean t0(int i2, KeyEvent keyEvent) {
        androidx.appcompat.app.a aVarN = n();
        if (aVarN != null && aVarN.o(i2, keyEvent)) {
            return true;
        }
        v vVar = this.O;
        if (vVar != null && B0(vVar, keyEvent.getKeyCode(), keyEvent, 1)) {
            v vVar2 = this.O;
            if (vVar2 != null) {
                vVar2.n = true;
            }
            return true;
        }
        if (this.O == null) {
            v vVarF0 = f0(0, true);
            C0(vVarF0, keyEvent);
            boolean zB0 = B0(vVarF0, keyEvent.getKeyCode(), keyEvent, 1);
            vVarF0.m = false;
            if (zB0) {
                return true;
            }
        }
        return false;
    }

    @Override // androidx.appcompat.app.g
    public void u() {
        androidx.appcompat.app.a aVarN = n();
        if (aVarN != null) {
            aVarN.x(true);
        }
    }

    boolean u0(int i2, KeyEvent keyEvent) {
        if (i2 == 4) {
            boolean z = this.P;
            this.P = false;
            v vVarF0 = f0(0, false);
            if (vVarF0 != null && vVarF0.o) {
                if (!z) {
                    Q(vVarF0, true);
                }
                return true;
            }
            if (q0()) {
                return true;
            }
        } else if (i2 == 82) {
            v0(0, keyEvent);
            return true;
        }
        return false;
    }

    @Override // androidx.appcompat.app.g
    public void v(Bundle bundle) {
    }

    @Override // androidx.appcompat.app.g
    public void w() {
        H();
    }

    void w0(int i2) {
        androidx.appcompat.app.a aVarN;
        if (i2 != 108 || (aVarN = n()) == null) {
            return;
        }
        aVarN.i(true);
    }

    @Override // androidx.appcompat.app.g
    public void x() {
        androidx.appcompat.app.a aVarN = n();
        if (aVarN != null) {
            aVarN.x(false);
        }
    }

    void x0(int i2) {
        if (i2 == 108) {
            androidx.appcompat.app.a aVarN = n();
            if (aVarN != null) {
                aVarN.i(false);
                return;
            }
            return;
        }
        if (i2 == 0) {
            v vVarF0 = f0(i2, true);
            if (vVarF0.o) {
                Q(vVarF0, false);
            }
        }
    }

    void y0(ViewGroup viewGroup) {
    }

    h(Dialog dialog, androidx.appcompat.app.f fVar) {
        this(dialog.getContext(), dialog.getWindow(), fVar, dialog);
    }

    @Override // android.view.LayoutInflater.Factory
    public View onCreateView(String str, Context context, AttributeSet attributeSet) {
        return onCreateView(null, str, context, attributeSet);
    }

    private h(Context context, Window window, androidx.appcompat.app.f fVar, Object obj) {
        b.d.g<String, Integer> gVar;
        Integer num;
        androidx.appcompat.app.e eVarK0;
        this.z = null;
        this.A = true;
        this.U = -100;
        this.c0 = new b();
        this.l = context;
        this.o = fVar;
        this.k = obj;
        if (this.U == -100 && (obj instanceof Dialog) && (eVarK0 = K0()) != null) {
            this.U = eVarK0.I().l();
        }
        if (this.U == -100 && (num = (gVar = f221e).get(obj.getClass().getName())) != null) {
            this.U = num.intValue();
            gVar.remove(obj.getClass().getName());
        }
        if (window != null) {
            K(window);
        }
        androidx.appcompat.widget.k.h();
    }

    /* JADX INFO: compiled from: AppCompatDelegateImpl.java */
    class p extends b.a.o.i {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private i f239c;

        p(Window.Callback callback) {
            super(callback);
        }

        void b(i iVar) {
            this.f239c = iVar;
        }

        final ActionMode c(ActionMode.Callback callback) {
            b.a.o.f.a aVar = new b.a.o.f.a(h.this.l, callback);
            b.a.o.b bVarH0 = h.this.H0(aVar);
            if (bVarH0 != null) {
                return aVar.e(bVarH0);
            }
            return null;
        }

        @Override // b.a.o.i, android.view.Window.Callback
        public boolean dispatchKeyEvent(KeyEvent keyEvent) {
            return h.this.V(keyEvent) || super.dispatchKeyEvent(keyEvent);
        }

        @Override // b.a.o.i, android.view.Window.Callback
        public boolean dispatchKeyShortcutEvent(KeyEvent keyEvent) {
            return super.dispatchKeyShortcutEvent(keyEvent) || h.this.t0(keyEvent.getKeyCode(), keyEvent);
        }

        @Override // android.view.Window.Callback
        public void onContentChanged() {
        }

        @Override // b.a.o.i, android.view.Window.Callback
        public boolean onCreatePanelMenu(int i2, Menu menu) {
            if (i2 != 0 || (menu instanceof androidx.appcompat.view.menu.g)) {
                return super.onCreatePanelMenu(i2, menu);
            }
            return false;
        }

        @Override // b.a.o.i, android.view.Window.Callback
        public View onCreatePanelView(int i2) {
            View viewOnCreatePanelView;
            i iVar = this.f239c;
            return (iVar == null || (viewOnCreatePanelView = iVar.onCreatePanelView(i2)) == null) ? super.onCreatePanelView(i2) : viewOnCreatePanelView;
        }

        @Override // b.a.o.i, android.view.Window.Callback
        public boolean onMenuOpened(int i2, Menu menu) {
            super.onMenuOpened(i2, menu);
            h.this.w0(i2);
            return true;
        }

        @Override // b.a.o.i, android.view.Window.Callback
        public void onPanelClosed(int i2, Menu menu) {
            super.onPanelClosed(i2, menu);
            h.this.x0(i2);
        }

        @Override // b.a.o.i, android.view.Window.Callback
        public boolean onPreparePanel(int i2, View view, Menu menu) {
            androidx.appcompat.view.menu.g gVar = menu instanceof androidx.appcompat.view.menu.g ? (androidx.appcompat.view.menu.g) menu : null;
            if (i2 == 0 && gVar == null) {
                return false;
            }
            if (gVar != null) {
                gVar.e0(true);
            }
            i iVar = this.f239c;
            boolean zOnPreparePanel = iVar != null && iVar.a(i2);
            if (!zOnPreparePanel) {
                zOnPreparePanel = super.onPreparePanel(i2, view, menu);
            }
            if (gVar != null) {
                gVar.e0(false);
            }
            return zOnPreparePanel;
        }

        @Override // b.a.o.i, android.view.Window.Callback
        public void onProvideKeyboardShortcuts(List<KeyboardShortcutGroup> list, Menu menu, int i2) {
            androidx.appcompat.view.menu.g gVar;
            v vVarF0 = h.this.f0(0, true);
            if (vVarF0 == null || (gVar = vVarF0.j) == null) {
                super.onProvideKeyboardShortcuts(list, menu, i2);
            } else {
                super.onProvideKeyboardShortcuts(list, gVar, i2);
            }
        }

        @Override // b.a.o.i, android.view.Window.Callback
        public ActionMode onWindowStartingActionMode(ActionMode.Callback callback) {
            if (Build.VERSION.SDK_INT >= 23) {
                return null;
            }
            return h.this.o0() ? c(callback) : super.onWindowStartingActionMode(callback);
        }

        @Override // b.a.o.i, android.view.Window.Callback
        public ActionMode onWindowStartingActionMode(ActionMode.Callback callback, int i2) {
            if (h.this.o0() && i2 == 0) {
                return c(callback);
            }
            return super.onWindowStartingActionMode(callback, i2);
        }
    }
}
