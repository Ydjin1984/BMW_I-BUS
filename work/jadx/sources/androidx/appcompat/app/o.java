package androidx.appcompat.app;

import android.annotation.SuppressLint;
import android.content.Context;
import android.location.Location;
import android.location.LocationManager;
import android.util.Log;
import java.util.Calendar;

/* JADX INFO: compiled from: TwilightManager.java */
/* JADX INFO: loaded from: classes.dex */
class o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static o f301a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Context f302b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final LocationManager f303c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final a f304d = new a();

    /* JADX INFO: compiled from: TwilightManager.java */
    private static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        boolean f305a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        long f306b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        long f307c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        long f308d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        long f309e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        long f310f;

        a() {
        }
    }

    o(Context context, LocationManager locationManager) {
        this.f302b = context;
        this.f303c = locationManager;
    }

    static o a(Context context) {
        if (f301a == null) {
            Context applicationContext = context.getApplicationContext();
            f301a = new o(applicationContext, (LocationManager) applicationContext.getSystemService("location"));
        }
        return f301a;
    }

    @SuppressLint({"MissingPermission"})
    private Location b() {
        Location locationC = androidx.core.content.c.b(this.f302b, "android.permission.ACCESS_COARSE_LOCATION") == 0 ? c("network") : null;
        Location locationC2 = androidx.core.content.c.b(this.f302b, "android.permission.ACCESS_FINE_LOCATION") == 0 ? c("gps") : null;
        if (locationC2 == null || locationC == null) {
            return locationC2 != null ? locationC2 : locationC;
        }
        return locationC2.getTime() > locationC.getTime() ? locationC2 : locationC;
    }

    private Location c(String str) {
        try {
            if (this.f303c.isProviderEnabled(str)) {
                return this.f303c.getLastKnownLocation(str);
            }
            return null;
        } catch (Exception e2) {
            Log.d("TwilightManager", "Failed to get last known location", e2);
            return null;
        }
    }

    private boolean e() {
        return this.f304d.f310f > System.currentTimeMillis();
    }

    private void f(Location location) {
        long j;
        long j2;
        a aVar = this.f304d;
        long jCurrentTimeMillis = System.currentTimeMillis();
        n nVarB = n.b();
        nVarB.a(jCurrentTimeMillis - 86400000, location.getLatitude(), location.getLongitude());
        long j3 = nVarB.f298b;
        nVarB.a(jCurrentTimeMillis, location.getLatitude(), location.getLongitude());
        boolean z = nVarB.f300d == 1;
        long j4 = nVarB.f299c;
        long j5 = nVarB.f298b;
        boolean z2 = z;
        nVarB.a(86400000 + jCurrentTimeMillis, location.getLatitude(), location.getLongitude());
        long j6 = nVarB.f299c;
        if (j4 == -1 || j5 == -1) {
            j = 43200000 + jCurrentTimeMillis;
        } else {
            if (jCurrentTimeMillis > j5) {
                j2 = 0 + j6;
            } else {
                j2 = jCurrentTimeMillis > j4 ? 0 + j5 : 0 + j4;
            }
            j = j2 + 60000;
        }
        aVar.f305a = z2;
        aVar.f306b = j3;
        aVar.f307c = j4;
        aVar.f308d = j5;
        aVar.f309e = j6;
        aVar.f310f = j;
    }

    boolean d() {
        a aVar = this.f304d;
        if (e()) {
            return aVar.f305a;
        }
        Location locationB = b();
        if (locationB != null) {
            f(locationB);
            return aVar.f305a;
        }
        Log.i("TwilightManager", "Could not get last known location. This is probably because the app does not have any location permissions. Falling back to hardcoded sunrise/sunset values.");
        int i2 = Calendar.getInstance().get(11);
        return i2 < 6 || i2 >= 22;
    }
}
