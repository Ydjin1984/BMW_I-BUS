package com.e39.ak.e39ibus.app;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.location.Address;
import android.location.Geocoder;
import android.location.Location;
import android.location.LocationListener;
import android.location.LocationManager;
import android.os.Bundle;
import android.os.CountDownTimer;
import android.os.Looper;
import android.preference.PreferenceManager;
import android.util.Log;
import java.util.List;
import java.util.Locale;
import java.util.Objects;

/* JADX INFO: compiled from: LocationHandler.java */
/* JADX INFO: loaded from: classes.dex */
public class x1 implements LocationListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static boolean f6244a = false;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static boolean f6245b = true;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    Context f6246c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    SharedPreferences f6247d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    LocationManager f6248e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    Geocoder f6249f = null;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    final int f6250g = 1000;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    final int f6251h = 0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    final String f6252i = "android.location.GPS_FIX_CHANGE";
    final String j = "android.location.GPS_ENABLED_CHANGE";
    String k = "";
    BroadcastReceiver l = new b();
    BroadcastReceiver m = new d();
    CountDownTimer n = new e(10000, 2000);

    /* JADX INFO: compiled from: LocationHandler.java */
    class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Location f6253b;

        a(Location location) {
            this.f6253b = location;
        }

        /* JADX WARN: Code duplicated, block: B:205:0x040f  */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r20v0 */
        /* JADX WARN: Type inference failed for: r20v1 */
        /* JADX WARN: Type inference failed for: r20v10 */
        /* JADX WARN: Type inference failed for: r20v11 */
        /* JADX WARN: Type inference failed for: r20v12 */
        /* JADX WARN: Type inference failed for: r20v13 */
        /* JADX WARN: Type inference failed for: r20v14 */
        /* JADX WARN: Type inference failed for: r20v2 */
        /* JADX WARN: Type inference failed for: r20v3 */
        /* JADX WARN: Type inference failed for: r20v4 */
        /* JADX WARN: Type inference failed for: r20v5 */
        /* JADX WARN: Type inference failed for: r20v6 */
        /* JADX WARN: Type inference failed for: r20v7 */
        /* JADX WARN: Type inference failed for: r20v9 */
        /* JADX WARN: Type inference failed for: r23v1 */
        /* JADX WARN: Type inference failed for: r23v3 */
        /* JADX WARN: Type inference failed for: r23v4 */
        /* JADX WARN: Type inference failed for: r23v5 */
        /* JADX WARN: Type inference failed for: r23v6 */
        /* JADX WARN: Type inference failed for: r23v7 */
        /* JADX WARN: Type inference failed for: r23v8 */
        /* JADX WARN: Type inference failed for: r23v9 */
        /* JADX WARN: Type inference failed for: r2v62, types: [java.lang.String] */
        /* JADX WARN: Type inference failed for: r2v71, types: [java.lang.String] */
        /* JADX WARN: Type inference failed for: r2v8, types: [java.lang.String] */
        /* JADX WARN: Type inference failed for: r2v84, types: [java.lang.String] */
        /* JADX WARN: Type inference failed for: r5v3 */
        /* JADX WARN: Type inference failed for: r9v2 */
        /* JADX WARN: Type inference failed for: r9v22 */
        /* JADX WARN: Type inference failed for: r9v23 */
        /* JADX WARN: Type inference failed for: r9v24 */
        /* JADX WARN: Type inference failed for: r9v3, types: [java.lang.CharSequence] */
        /* JADX WARN: Type inference failed for: r9v6 */
        /* JADX WARN: Type inference failed for: r9v7 */
        /* JADX WARN: Type inference failed for: r9v8, types: [java.lang.CharSequence] */
        @Override // java.lang.Runnable
        public void run() {
            int i2;
            int i3;
            ?? r20;
            CharSequence charSequence;
            ?? r9;
            String string;
            String str;
            CharSequence charSequence2;
            ?? r23;
            ?? r21;
            ?? r10;
            ?? r11;
            long jCurrentTimeMillis;
            long time;
            int i4;
            Location location = this.f6253b;
            if (location != null) {
                double altitude = location.getAltitude();
                double speed = this.f6253b.getSpeed();
                int i5 = q2.s;
                int iB = q2.b(speed, altitude);
                if (o1.i1 && !o1.u5) {
                    if (this.f6253b.getTime() > System.currentTimeMillis()) {
                        jCurrentTimeMillis = this.f6253b.getTime();
                        time = System.currentTimeMillis();
                    } else {
                        jCurrentTimeMillis = System.currentTimeMillis();
                        time = this.f6253b.getTime();
                    }
                    if (jCurrentTimeMillis - time < 60000 && (((i4 = o1.T0) == 0 || i4 == 2 || i4 == 4) && !com.e39.ak.e39ibus.app.j2.a.D0)) {
                        UsbService.w(o1.o1(), false);
                        UsbService.w(o1.m1(), false);
                        o1.u5 = true;
                    }
                }
                double latitude = this.f6253b.getLatitude();
                double longitude = this.f6253b.getLongitude();
                double bearing = this.f6253b.getBearing();
                if (Geocoder.isPresent()) {
                    x1 x1Var = x1.this;
                    if (x1Var.f6249f == null) {
                        x1Var.f6249f = new Geocoder(x1.this.f6246c, Locale.getDefault());
                    }
                }
                if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.t0, "km")) {
                    i2 = (int) altitude;
                    o1.T1 = String.valueOf(i2) + " m";
                } else {
                    i2 = (int) (altitude * 3.28084d);
                    o1.T1 = String.valueOf(i2) + " ft";
                }
                if (Objects.equals(com.e39.ak.e39ibus.app.j2.a.r0, "km/h")) {
                    Double.isNaN(speed);
                    i3 = (int) (3.6d * speed);
                } else {
                    Double.isNaN(speed);
                    i3 = (int) (0.6214d * speed * 3.6d);
                }
                Intent intent = new Intent("com.e39.ak.e39ibus.app.NEW_OBC_DATA");
                if (i3 > 0) {
                    intent.putExtra("com.e39.ak.e39ibus.app.NEW_POWER_DATA", iB);
                } else {
                    intent.putExtra("com.e39.ak.e39ibus.app.NEW_POWER_DATA", 0);
                }
                b.o.a.a.b(x1.this.f6246c).d(intent);
                o1.V1 = Double.valueOf(speed);
                o1.W1 = System.currentTimeMillis();
                o1.U1 = String.valueOf(i3) + " " + com.e39.ak.e39ibus.app.j2.a.r0;
                if (bearing != 0.0d) {
                    o1.X1 = String.valueOf(bearing);
                }
                if (MainActivity.w.contains("address")) {
                    ?? r22 = "bearing";
                    try {
                        if (x1.this.f6249f != null) {
                            try {
                                if (x1.f6245b) {
                                    boolean unused = x1.f6245b = false;
                                    Geocoder geocoder = x1.this.f6249f;
                                    charSequence2 = "altitude";
                                    ?? r24 = r22;
                                    int i6 = i2;
                                    i2 = R.string.No_internet_connection;
                                    List<Address> fromLocation = geocoder.getFromLocation(latitude, longitude, 1);
                                    if (fromLocation == null) {
                                        string = x1.this.f6246c.getResources().getString(R.string.unknown_address);
                                        r21 = i6;
                                        r23 = r24;
                                    } else if (fromLocation.isEmpty()) {
                                        string = "";
                                        r21 = i6;
                                        r23 = r24;
                                    } else {
                                        Address address = fromLocation.get(0);
                                        StringBuilder sb = new StringBuilder();
                                        if (address.getMaxAddressLineIndex() == 0) {
                                            String[] strArrSplit = address.getAddressLine(0).split(",");
                                            for (int i7 = 0; i7 < strArrSplit.length - 1; i7++) {
                                                sb.append(strArrSplit[i7]);
                                            }
                                        } else {
                                            for (int i8 = 0; i8 < address.getMaxAddressLineIndex(); i8++) {
                                                sb.append(address.getAddressLine(i8));
                                                sb.append(" ");
                                            }
                                        }
                                        o1.R1 = sb.toString();
                                        o1.S1 = sb.toString();
                                        string = sb.toString();
                                        r21 = i6;
                                        r23 = r24;
                                    }
                                } else {
                                    charSequence2 = "altitude";
                                    r23 = r22;
                                    r21 = i2;
                                    i2 = R.string.No_internet_connection;
                                    string = x1.this.f6246c.getResources().getString(R.string.No_internet_connection);
                                }
                            } catch (Exception e2) {
                                e = e2;
                                Log.e("LocationHandler", "Geocoder " + e.toString());
                                string = x1.this.f6246c.getResources().getString(R.string.no_address);
                                r21 = r22;
                            }
                        } else {
                            charSequence2 = "altitude";
                            r23 = r22;
                            r21 = i2;
                            i2 = R.string.No_internet_connection;
                            string = "address not supported with your device";
                        }
                    } catch (Exception e3) {
                        e = e3;
                        charSequence2 = "altitude";
                        r23 = r22;
                        r22 = i2;
                        i2 = R.string.No_internet_connection;
                    }
                    if (!string.equals(x1.this.f6246c.getResources().getString(i2))) {
                        boolean unused2 = x1.f6245b = true;
                    }
                    charSequence = charSequence2;
                    if (MainActivity.w.contains(charSequence) || MainActivity.w.contains("speed")) {
                        r10 = r23;
                    } else {
                        r11 = r23;
                        if (MainActivity.w.contains(r11)) {
                        }
                    }
                    r9 = r11;
                    r20 = r21;
                    r10 = r11;
                    string = string + " | ";
                    r9 = r10;
                    r20 = r21;
                } else {
                    r20 = i2;
                    charSequence = "altitude";
                    r9 = "bearing";
                    string = "";
                }
                r9 = r11;
                r20 = r21;
                r10 = r11;
                if (MainActivity.w.contains(charSequence)) {
                    o1.R1 = o1.T1;
                    string = Objects.equals(string, "") ? o1.T1 : string + o1.T1;
                    if (MainActivity.w.contains("speed") || MainActivity.w.contains(r9)) {
                        string = string + " | ";
                    }
                }
                if (MainActivity.w.contains("speed")) {
                    o1.R1 = o1.U1;
                    string = Objects.equals(string, "") ? o1.U1 : string + o1.U1;
                    if (MainActivity.w.contains(r9)) {
                        string = string + " | ";
                    }
                }
                if (MainActivity.w.contains(r9)) {
                    if (Objects.equals(o1.S0, "de")) {
                        str = (bearing <= 337.5d || bearing >= 22.5d) ? "" : "N";
                        if (bearing > 22.5d && bearing < 67.5d) {
                            str = "NO";
                        }
                        if (bearing > 67.5d && bearing < 112.5d) {
                            str = "O";
                        }
                        if (bearing > 112.5d && bearing < 157.5d) {
                            str = "SO";
                        }
                        if (bearing > 157.5d && bearing < 202.5d) {
                            str = "S";
                        }
                        if (bearing > 202.5d && bearing < 247.5d) {
                            str = "SW";
                        }
                        if (bearing > 247.5d && bearing < 292.5d) {
                            str = "W";
                        }
                        if (bearing > 292.5d && bearing < 337.5d) {
                            str = "NW";
                        }
                        if (bearing == 0.0d && speed == 0.0d) {
                            str = "";
                        }
                    } else {
                        str = (bearing <= 337.5d || bearing >= 22.5d) ? "" : "N";
                        if (bearing > 22.5d && bearing < 67.5d) {
                            str = "NE";
                        }
                        if (bearing > 67.5d && bearing < 112.5d) {
                            str = "E";
                        }
                        if (bearing > 112.5d && bearing < 157.5d) {
                            str = "SE";
                        }
                        if (bearing > 157.5d && bearing < 202.5d) {
                            str = "S";
                        }
                        if (bearing > 202.5d && bearing < 247.5d) {
                            str = "SW";
                        }
                        if (bearing > 247.5d && bearing < 292.5d) {
                            str = "W";
                        }
                        if (bearing > 292.5d && bearing < 337.5d) {
                            str = "NW";
                        }
                        if (bearing == 0.0d && speed == 0.0d) {
                            str = "";
                        }
                    }
                    o1.R1 = str;
                    o1.X1 = str;
                    string = Objects.equals(string, "") ? str : string + str;
                }
                x1.this.f6247d.edit().putString("GPSLongitude", String.valueOf(this.f6253b.getLongitude())).apply();
                x1.this.f6247d.edit().putString("GPSLatitude", String.valueOf(this.f6253b.getLatitude())).apply();
                Intent intent2 = new Intent("com.e39.ak.e39ibus.app.NEW_LOCATION_DATA");
                intent2.putExtra("SPEED", i3);
                intent2.putExtra("ALTITUDE", r20 == true ? 1 : 0);
                intent2.putExtra("com.e39.ak.e39ibus.app.NEW_LOCATION_DATA", string);
                b.o.a.a.b(x1.this.f6246c).d(intent2);
            }
        }
    }

    /* JADX INFO: compiled from: LocationHandler.java */
    class b extends BroadcastReceiver {
        b() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent.getAction().equals("CURRENT_LOCATION")) {
                x1.this.c();
            }
        }
    }

    /* JADX INFO: compiled from: LocationHandler.java */
    class c implements LocationListener {
        c() {
        }

        @Override // android.location.LocationListener
        public void onLocationChanged(Location location) {
            x1.this.d(location);
        }

        @Override // android.location.LocationListener
        public void onProviderDisabled(String str) {
        }

        @Override // android.location.LocationListener
        public void onProviderEnabled(String str) {
        }

        @Override // android.location.LocationListener
        public void onStatusChanged(String str, int i2, Bundle bundle) {
        }
    }

    /* JADX INFO: compiled from: LocationHandler.java */
    class d extends BroadcastReceiver {
        d() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            Log.i("LocationHandler", "GPS FIX CHANGE RECEIVED");
            if (intent.getAction().equals("android.location.GPS_FIX_CHANGE")) {
                x1.f6244a = intent.getBooleanExtra("enabled", false);
                Log.i("LocationHandler", "GPS FIX CHANGE " + intent.getBooleanExtra("enabled", false));
            }
        }
    }

    /* JADX INFO: compiled from: LocationHandler.java */
    class e extends CountDownTimer {
        e(long j, long j2) {
            super(j, j2);
        }

        @Override // android.os.CountDownTimer
        public void onFinish() {
            x1.f6244a = false;
            Log.i("LocationHandler", "No Location updates for 10 s, no GPS fix");
        }

        @Override // android.os.CountDownTimer
        public void onTick(long j) {
            if (j < 9000) {
                Log.i("LocationHandler", "No Location updates for " + (10000 - j) + " ms");
            }
        }
    }

    public x1(Context context) {
        this.f6246c = context;
        this.f6247d = PreferenceManager.getDefaultSharedPreferences(context);
        this.f6248e = (LocationManager) this.f6246c.getSystemService("location");
        e();
        b.o.a.a.b(context).c(this.l, new IntentFilter("CURRENT_LOCATION"));
        IntentFilter intentFilter = new IntentFilter("android.location.GPS_ENABLED_CHANGE");
        intentFilter.addAction("android.location.GPS_FIX_CHANGE");
        context.registerReceiver(this.m, intentFilter);
    }

    void c() {
        if (androidx.core.content.a.a(this.f6246c, "android.permission.ACCESS_FINE_LOCATION") != 0 && androidx.core.content.a.a(this.f6246c, "android.permission.ACCESS_COARSE_LOCATION") != 0) {
            Log.i("LocationHandler", "No GPS Permission");
        } else {
            Log.i("LocationHandler", "Request Single Update");
            this.f6248e.requestSingleUpdate("gps", new c(), (Looper) null);
        }
    }

    public void d(Location location) {
        new Thread(new a(location)).start();
    }

    void e() {
        try {
            if ((androidx.core.content.a.a(this.f6246c, "android.permission.ACCESS_FINE_LOCATION") == 0 || androidx.core.content.a.a(this.f6246c, "android.permission.ACCESS_COARSE_LOCATION") == 0) && this.f6248e.getAllProviders().contains("gps")) {
                this.f6248e.requestLocationUpdates("gps", 1000L, 0.0f, this);
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    @Override // android.location.LocationListener
    public void onLocationChanged(Location location) {
        f6244a = true;
        d(location);
        if (this.f6247d.getBoolean(this.f6246c.getString(R.string.Key_CHLHUndergroundParking), false)) {
            this.n.cancel();
            this.n.start();
        }
    }

    @Override // android.location.LocationListener
    public void onProviderDisabled(String str) {
        if (str.equalsIgnoreCase("gps")) {
            Log.i("LocationHandler", "disabled");
        }
        f6244a = false;
    }

    @Override // android.location.LocationListener
    public void onProviderEnabled(String str) {
        if (str.equals("gps")) {
            Log.i("LocationHandler", "enabled");
        }
    }

    @Override // android.location.LocationListener
    public void onStatusChanged(String str, int i2, Bundle bundle) {
        Log.i("LocationHandler", "status change " + i2 + "bundle ");
    }
}
