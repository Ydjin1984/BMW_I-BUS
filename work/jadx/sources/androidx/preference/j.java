package androidx.preference;

import android.content.Context;
import android.content.SharedPreferences;

/* JADX INFO: compiled from: PreferenceManager.java */
/* JADX INFO: loaded from: classes.dex */
public class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Context f2000a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private SharedPreferences f2002c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private e f2003d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private SharedPreferences.Editor f2004e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f2005f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f2006g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f2007h;
    private PreferenceScreen j;
    private d k;
    private c l;
    private a m;
    private b n;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private long f2001b = 0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f2008i = 0;

    /* JADX INFO: compiled from: PreferenceManager.java */
    public interface a {
        void b(Preference preference);
    }

    /* JADX INFO: compiled from: PreferenceManager.java */
    public interface b {
        void f(PreferenceScreen preferenceScreen);
    }

    /* JADX INFO: compiled from: PreferenceManager.java */
    public interface c {
        boolean g(Preference preference);
    }

    /* JADX INFO: compiled from: PreferenceManager.java */
    public static abstract class d {
    }

    public j(Context context) {
        this.f2000a = context;
        s(d(context));
    }

    public static SharedPreferences b(Context context) {
        return context.getSharedPreferences(d(context), c());
    }

    private static int c() {
        return 0;
    }

    private static String d(Context context) {
        return context.getPackageName() + "_preferences";
    }

    private void n(boolean z) {
        SharedPreferences.Editor editor;
        if (!z && (editor = this.f2004e) != null) {
            editor.apply();
        }
        this.f2005f = z;
    }

    public <T extends Preference> T a(CharSequence charSequence) {
        PreferenceScreen preferenceScreen = this.j;
        if (preferenceScreen == null) {
            return null;
        }
        return (T) preferenceScreen.O0(charSequence);
    }

    SharedPreferences.Editor e() {
        if (this.f2003d != null) {
            return null;
        }
        if (!this.f2005f) {
            return l().edit();
        }
        if (this.f2004e == null) {
            this.f2004e = l().edit();
        }
        return this.f2004e;
    }

    long f() {
        long j;
        synchronized (this) {
            j = this.f2001b;
            this.f2001b = 1 + j;
        }
        return j;
    }

    public b g() {
        return this.n;
    }

    public c h() {
        return this.l;
    }

    public d i() {
        return this.k;
    }

    public e j() {
        return this.f2003d;
    }

    public PreferenceScreen k() {
        return this.j;
    }

    public SharedPreferences l() {
        if (j() != null) {
            return null;
        }
        if (this.f2002c == null) {
            this.f2002c = (this.f2008i != 1 ? this.f2000a : androidx.core.content.a.b(this.f2000a)).getSharedPreferences(this.f2006g, this.f2007h);
        }
        return this.f2002c;
    }

    public PreferenceScreen m(Context context, int i2, PreferenceScreen preferenceScreen) {
        n(true);
        PreferenceScreen preferenceScreen2 = (PreferenceScreen) new i(context, this).d(i2, preferenceScreen);
        preferenceScreen2.R(this);
        n(false);
        return preferenceScreen2;
    }

    public void o(a aVar) {
        this.m = aVar;
    }

    public void p(b bVar) {
        this.n = bVar;
    }

    public void q(c cVar) {
        this.l = cVar;
    }

    public boolean r(PreferenceScreen preferenceScreen) {
        PreferenceScreen preferenceScreen2 = this.j;
        if (preferenceScreen == preferenceScreen2) {
            return false;
        }
        if (preferenceScreen2 != null) {
            preferenceScreen2.W();
        }
        this.j = preferenceScreen;
        return true;
    }

    public void s(String str) {
        this.f2006g = str;
        this.f2002c = null;
    }

    boolean t() {
        return !this.f2005f;
    }

    public void u(Preference preference) {
        a aVar = this.m;
        if (aVar != null) {
            aVar.b(preference);
        }
    }
}
