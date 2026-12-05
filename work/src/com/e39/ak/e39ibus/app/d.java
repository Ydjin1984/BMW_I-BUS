package com.e39.ak.e39ibus.app;

import android.app.Activity;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.AsyncTask;
import android.os.Build;
import android.util.Base64;
import android.util.Log;
import java.io.IOException;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.security.NoSuchProviderException;
import java.security.UnrecoverableEntryException;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import javax.crypto.BadPaddingException;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;

/* JADX INFO: compiled from: d.kt */
/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f4955a = new a(null);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Activity f4956b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private g1 f4957c;

    /* JADX INFO: compiled from: d.kt */
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(e.t.d.g gVar) {
            this();
        }
    }

    /* JADX INFO: compiled from: d.kt */
    private final class b extends AsyncTask<Void, String, Long[]> {
        public b() {
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public Long[] doInBackground(Void... voidArr) {
            e.t.d.i.f(voidArr, "voids");
            try {
                ZipEntry entry = new ZipFile(d.this.f4956b.getPackageCodePath()).getEntry("classes.dex");
                long jCurrentTimeMillis = System.currentTimeMillis();
                d.this.rt479bDs2nAi();
                return new Long[]{Long.valueOf(entry.getCrc()), Long.valueOf(System.currentTimeMillis() - jCurrentTimeMillis)};
            } catch (Exception e2) {
                e2.printStackTrace();
                return null;
            }
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public void onPostExecute(Long[] lArr) {
            super.onPostExecute(lArr);
            if (lArr != null) {
                d.this.ieIo0sLapQ21(lArr[0].longValue()).equals("kerwi47rfb");
            }
        }
    }

    /* JADX INFO: compiled from: d.kt */
    private final class c extends AsyncTask<Void, Void, Boolean> {
        public c() {
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public Boolean doInBackground(Void... voidArr) {
            e.t.d.i.f(voidArr, "p0");
            return Boolean.valueOf(d.this.f());
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public void onPostExecute(Boolean bool) {
            super.onPostExecute(bool);
            Log.i("unlock check", String.valueOf(bool));
            b.o.a.a.b(d.this.f4956b).d(new Intent("CHECK_READY"));
        }
    }

    static {
        System.loadLibrary("native-lib");
    }

    public d(Activity activity) {
        e.t.d.i.f(activity, "activity");
        this.f4956b = activity;
        try {
            this.f4957c = new g1();
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    private final String d(String str, String str2, String str3) {
        String strA = "";
        try {
            g1 g1Var = this.f4957c;
            e.t.d.i.c(g1Var);
            String strA2 = g1Var.a(str3, Base64.decode(str, 0), Base64.decode(str2, 0));
            e.t.d.i.e(strA2, "decryptor!!.decryptData(…code(IV, Base64.DEFAULT))");
            return strA2;
        } catch (IOException | InvalidKeyException | KeyStoreException | NoSuchAlgorithmException | NoSuchProviderException | UnrecoverableEntryException | NoSuchPaddingException unused) {
            return strA;
        } catch (InvalidAlgorithmParameterException e2) {
            e2.printStackTrace();
            return strA;
        } catch (BadPaddingException e3) {
            e3.printStackTrace();
            return strA;
        } catch (IllegalBlockSizeException e4) {
            e4.printStackTrace();
            return strA;
        }
    }

    public static final native String i0H73mKs94rT(String[] strArr);

    public final int b(SharedPreferences sharedPreferences, com.e39.ak.e39ibus.app.p028.a aVar) {
        e.t.d.i.f(sharedPreferences, "SPUNLOCK");
        e.t.d.i.f(aVar, "aesCrypt");
        try {
            String string = sharedPreferences.getString(com.e39.ak.e39ibus.app.p028.f.k, "");
            String string2 = sharedPreferences.getString(com.e39.ak.e39ibus.app.p028.f.m, "");
            String packageName = this.f4956b.getPackageName();
            e.t.d.i.e(packageName, "activity.packageName");
            o1.Q = aVar.a(d(string, string2, packageName));
            String string3 = sharedPreferences.getString(com.e39.ak.e39ibus.app.p028.f.f5657i, "");
            String string4 = sharedPreferences.getString(com.e39.ak.e39ibus.app.p028.f.l, "");
            String string5 = this.f4956b.getString(R.string.app_name);
            e.t.d.i.e(string5, "activity.getString(R.string.app_name)");
            o1.A1(aVar.a(d(string3, string4, string5)));
            o1.C1(aVar.a(d(sharedPreferences.getString(com.e39.ak.e39ibus.app.p028.f.j, ""), sharedPreferences.getString(com.e39.ak.e39ibus.app.p028.f.n, ""), this.f4956b.getPackageName() + ".2")));
            o1.o1 = new com.e39.ak.e39ibus.app.p028.a("30fjdnj$V2o(3urcS2Hx2/2th1niuw23ez34u3f57bxm5dzb0").a(sharedPreferences.getString(com.e39.ak.e39ibus.app.p028.f.f5657i + com.e39.ak.e39ibus.app.p028.f.k, ""));
            o1.p1 = new com.e39.ak.e39ibus.app.p028.a("30fjdnj$V2o(3urcS2Hx2/2th1niuw23ez34u3f57bxm5dzb0").a(sharedPreferences.getString(com.e39.ak.e39ibus.app.p028.f.j + com.e39.ak.e39ibus.app.p028.f.k, ""));
            o1.B1(aVar.a(sharedPreferences.getString(com.e39.ak.e39ibus.app.p028.f.l + com.e39.ak.e39ibus.app.p028.f.m, "")));
            if (!UsbService.w) {
                return 0;
            }
            o1.D1(aVar.a(sharedPreferences.getString(com.e39.ak.e39ibus.app.p028.f.p + com.e39.ak.e39ibus.app.p028.f.l, "")));
            return 0;
        } catch (Exception e2) {
            e2.printStackTrace();
            return 1;
        }
    }

    public final void c() {
        new b().execute(new Void[0]);
    }

    public final void e() {
        new c().execute(new Void[0]);
    }

    /* JADX WARN: Code duplicated, block: B:35:0x01cc  */
    public final boolean f() {
        boolean z = false;
        SharedPreferences sharedPreferences = this.f4956b.getSharedPreferences(com.e39.ak.e39ibus.app.p028.f.f5656h, 0);
        StringBuilder sb = new StringBuilder();
        sb.append(Build.MANUFACTURER);
        sb.append(" ");
        sb.append(Build.MODEL);
        sb.append(" ");
        String strL = com.e39.ak.e39ibus.app.p028.c.l();
        if (e.y.o.d(strL, "unknown", true)) {
            try {
                if (Build.VERSION.SDK_INT >= 26) {
                    strL = Build.getSerial();
                }
            } catch (SecurityException e2) {
                Log.d("responseData", String.valueOf(e2.getMessage()));
            }
        }
        sb.append(strL);
        new b().execute(new Void[0]);
        String string = sb.toString();
        e.t.d.i.e(string, "sb.toString()");
        com.e39.ak.e39ibus.app.p028.a aVar = new com.e39.ak.e39ibus.app.p028.a(string);
        StringBuilder sb2 = new StringBuilder();
        String str = Build.MANUFACTURER;
        sb2.append(str);
        sb2.append(" ");
        String str2 = Build.MODEL;
        sb2.append(str2);
        sb2.append(" ");
        sb2.append("unknown");
        String string2 = sb2.toString();
        e.t.d.i.e(string2, "sb2.toString()");
        com.e39.ak.e39ibus.app.p028.a aVar2 = new com.e39.ak.e39ibus.app.p028.a(string2);
        StringBuilder sb3 = new StringBuilder();
        sb3.append(str);
        sb3.append(" ");
        sb3.append(str2);
        sb3.append(" ");
        try {
            sb3.append(d(sharedPreferences.getString(com.e39.ak.e39ibus.app.p028.f.o, ""), sharedPreferences.getString(com.e39.ak.e39ibus.app.p028.f.p, ""), this.f4956b.getPackageName() + ".device"));
        } catch (Exception e3) {
            e3.printStackTrace();
        }
        String string3 = sb3.toString();
        e.t.d.i.e(string3, "sb3.toString()");
        com.e39.ak.e39ibus.app.p028.a aVar3 = new com.e39.ak.e39ibus.app.p028.a(string3);
        if (!e.t.d.i.a(sharedPreferences.getString(com.e39.ak.e39ibus.app.p028.f.k, ""), "")) {
            e.t.d.i.e(sharedPreferences, "SPUNLOCK");
            if (b(sharedPreferences, aVar) == 0 || b(sharedPreferences, aVar2) == 0 || b(sharedPreferences, aVar3) == 0) {
                z = true;
            }
        }
        if (e.t.d.i.a(o1.Q, "")) {
            o1.A1("");
        } else {
            int length = o1.Q.length();
            Integer numValueOf = Integer.valueOf("7");
            if (numValueOf == null || length != numValueOf.intValue() || e.t.d.i.a(o1.o1, "")) {
                o1.A1("");
            }
        }
        return z;
    }

    public final native String ieIo0sLapQ21(long j);

    public final native String rt479bDs2nAi();
}
