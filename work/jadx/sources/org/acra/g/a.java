package org.acra.g;

import android.content.Context;
import android.content.SharedPreferences;
import android.preference.PreferenceManager;
import e.t.d.g;
import e.t.d.i;
import org.acra.config.f;

/* JADX INFO: compiled from: SharedPreferencesFactory.kt */
/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final C0202a f7879a = new C0202a(null);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Context f7880b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final f f7881c;

    /* JADX INFO: renamed from: org.acra.g.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: SharedPreferencesFactory.kt */
    public static final class C0202a {
        private C0202a() {
        }

        public /* synthetic */ C0202a(g gVar) {
            this();
        }

        public final boolean a(SharedPreferences sharedPreferences) {
            i.f(sharedPreferences, "prefs");
            try {
                return sharedPreferences.getBoolean("acra.enable", sharedPreferences.getBoolean("acra.disable", false) ? false : true);
            } catch (Exception unused) {
                return true;
            }
        }
    }

    public a(Context context, f fVar) {
        i.f(context, "context");
        i.f(fVar, "config");
        this.f7880b = context;
        this.f7881c = fVar;
    }

    public final SharedPreferences a() {
        if (i.a("", this.f7881c.C())) {
            SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(this.f7880b);
            i.e(defaultSharedPreferences, "{\n            @Suppress(…rences(context)\n        }");
            return defaultSharedPreferences;
        }
        SharedPreferences sharedPreferences = this.f7880b.getSharedPreferences(this.f7881c.C(), 0);
        i.e(sharedPreferences, "{\n            context.ge…t.MODE_PRIVATE)\n        }");
        return sharedPreferences;
    }
}
