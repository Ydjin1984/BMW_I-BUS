package com.e39.ak.e39ibus.app.p028;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.AsyncTask;
import android.os.Build;
import android.util.Base64;
import android.util.Log;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.UsbService;
import com.e39.ak.e39ibus.app.g1;
import com.e39.ak.e39ibus.app.j1;
import com.e39.ak.e39ibus.app.o1;
import e.y.o;
import java.io.IOException;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.security.NoSuchProviderException;
import java.security.SignatureException;
import java.security.UnrecoverableEntryException;
import java.security.cert.CertificateException;
import javax.crypto.BadPaddingException;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;

/* JADX INFO: compiled from: c2.kt */
/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f5684a = new a(null);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f5685b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private Context f5686c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private Activity f5687d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private SharedPreferences f5688e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f5689f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private String f5690g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private String f5691h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private String f5692i;
    private int j;
    private String k;
    private com.e39.ak.e39ibus.app.p028.a l;
    private boolean m;
    private String n;
    private String o;
    private final j1 p;
    private g1 q;

    /* JADX INFO: compiled from: c2.kt */
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(e.t.d.g gVar) {
            this();
        }

        public final String a(int[] iArr, String str) {
            e.t.d.i.f(iArr, "input");
            e.t.d.i.f(str, "key");
            String strA = "";
            int length = iArr.length;
            for (int i2 = 0; i2 < length; i2++) {
                strA = strA + ((char) ((iArr[i2] - 48) ^ str.charAt(i2 % (str.length() - 1))));
            }
            return strA;
        }
    }

    /* JADX INFO: compiled from: c2.kt */
    private final class b extends AsyncTask<Void, Void, Void> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private com.e39.ak.e39ibus.app.p028.b f5693a;

        public b() {
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public Void doInBackground(Void... voidArr) {
            e.t.d.i.f(voidArr, "arg0");
            com.e39.ak.e39ibus.app.p028.b bVarC = new d(i.this.f5689f, i.this.f5690g, i.this.j, i.this.k, i.this.n, i.this.f5691h, i.this.f5692i, false).c(i.this.k());
            this.f5693a = bVarC;
            e.t.d.i.c(bVarC);
            if (bVarC.g() != f.t) {
                return null;
            }
            String strA = "";
            String str = Build.SERIAL;
            if (!e.t.d.i.a(str, "unknown")) {
                try {
                    SharedPreferences.Editor editorEdit = i.this.n().edit();
                    String str2 = f.o;
                    i iVar = i.this;
                    e.t.d.i.e(str, "SERIAL");
                    editorEdit.putString(str2, iVar.j(str, i.this.m().getPackageName() + ".device")).apply();
                    i.this.n().edit().putString(f.p, Base64.encodeToString(i.this.p.b(), 0)).apply();
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
            try {
                SharedPreferences.Editor editorEdit2 = i.this.n().edit();
                String str3 = f.k;
                i iVar2 = i.this;
                com.e39.ak.e39ibus.app.p028.a aVarL = iVar2.l();
                com.e39.ak.e39ibus.app.p028.b bVar = this.f5693a;
                e.t.d.i.c(bVar);
                String strB = aVarL.b(c.JjEw21yA(bVar.c().toArray(), i.this.f5689f));
                e.t.d.i.e(strB, "aesCrypt.encrypt(c.JjEw2…Array.toArray(), carVIN))");
                String packageName = i.this.m().getPackageName();
                e.t.d.i.e(packageName, "appContext.packageName");
                editorEdit2.putString(str3, iVar2.j(strB, packageName)).apply();
                i.this.n().edit().putString(f.m, Base64.encodeToString(i.this.p.b(), 0)).apply();
            } catch (Exception e3) {
                e3.printStackTrace();
            }
            try {
                SharedPreferences.Editor editorEdit3 = i.this.n().edit();
                String str4 = f.f5657i;
                i iVar3 = i.this;
                com.e39.ak.e39ibus.app.p028.a aVarL2 = iVar3.l();
                com.e39.ak.e39ibus.app.p028.b bVar2 = this.f5693a;
                e.t.d.i.c(bVar2);
                String strB2 = aVarL2.b(c.eru38zdIx3(bVar2.c().toArray()));
                e.t.d.i.e(strB2, "aesCrypt.encrypt(c.eru38…nSuccessArray.toArray()))");
                String string = i.this.m().getString(R.string.app_name);
                e.t.d.i.e(string, "appContext.getString(R.string.app_name)");
                editorEdit3.putString(str4, iVar3.j(strB2, string)).apply();
                i.this.n().edit().putString(f.l, Base64.encodeToString(i.this.p.b(), 0)).apply();
            } catch (Exception e4) {
                e4.printStackTrace();
            }
            try {
                SharedPreferences.Editor editorEdit4 = i.this.n().edit();
                String str5 = f.j;
                i iVar4 = i.this;
                com.e39.ak.e39ibus.app.p028.a aVarL3 = iVar4.l();
                com.e39.ak.e39ibus.app.p028.b bVar3 = this.f5693a;
                e.t.d.i.c(bVar3);
                String strB3 = aVarL3.b(c.ZnndT4t80(bVar3.c().toArray()));
                e.t.d.i.e(strB3, "aesCrypt.encrypt(c.ZnndT…nSuccessArray.toArray()))");
                editorEdit4.putString(str5, iVar4.j(strB3, i.this.m().getPackageName() + ".2")).apply();
                i.this.n().edit().putString(f.n, Base64.encodeToString(i.this.p.b(), 0)).apply();
            } catch (Exception e5) {
                e5.printStackTrace();
            }
            try {
                SharedPreferences.Editor editorEdit5 = i.this.n().edit();
                String str6 = f.l + f.m;
                com.e39.ak.e39ibus.app.p028.a aVarL4 = i.this.l();
                com.e39.ak.e39ibus.app.p028.b bVar4 = this.f5693a;
                e.t.d.i.c(bVar4);
                editorEdit5.putString(str6, aVarL4.b(c.aQmcxS5k9pL(bVar4.c().toArray()))).apply();
            } catch (Exception e6) {
                e6.printStackTrace();
            }
            com.e39.ak.e39ibus.app.p028.b bVar5 = this.f5693a;
            e.t.d.i.c(bVar5);
            int iWIl30UcaA = c.wIl30UcaA(bVar5.c().toArray());
            Integer numValueOf = Integer.valueOf("40");
            if (numValueOf != null && iWIl30UcaA == numValueOf.intValue()) {
                if (!e.t.d.i.a(o1.S0, "de")) {
                    strA = "O";
                }
                strA = strA + "BC ";
                o1.Q = o1.A0();
                try {
                    SharedPreferences.Editor editorEdit6 = i.this.n().edit();
                    String str7 = f.f5657i + f.k;
                    String strB4 = new com.e39.ak.e39ibus.app.p028.a("30fjdnj$V2o(3urcS2Hx2/2th1niuw23ez34u3f57bxm5dzb0").b(new com.e39.ak.e39ibus.app.p028.a(o1.A0()).b("30fjdnj$V2o(3urcS2Hx2/2th1niuw23ez34u3f57bxm5dzb0"));
                    e.t.d.i.e(strB4, "AESCrypt(IBUS.secret).en…()).encrypt(IBUS.secret))");
                    editorEdit6.putString(str7, new e.y.e("() ").c(strB4, "")).apply();
                    o1.o1 = new com.e39.ak.e39ibus.app.p028.a(o1.A0()).b("30fjdnj$V2o(3urcS2Hx2/2th1niuw23ez34u3f57bxm5dzb0");
                } catch (Exception e7) {
                    e7.printStackTrace();
                }
            }
            int iIntValue = Integer.valueOf("8").intValue();
            Integer numValueOf2 = Integer.valueOf("40");
            e.t.d.i.e(numValueOf2, "valueOf(SomeConstants.o4 + SomeConstants.o0)");
            if (iWIl30UcaA == iIntValue + numValueOf2.intValue()) {
                if (!e.t.d.i.a(o1.S0, "de")) {
                    strA = "O";
                }
                String str8 = strA + "BC ";
                o1.Q = o1.A0();
                try {
                    SharedPreferences.Editor editorEdit7 = i.this.n().edit();
                    String str9 = f.f5657i + f.k;
                    String strB5 = new com.e39.ak.e39ibus.app.p028.a("30fjdnj$V2o(3urcS2Hx2/2th1niuw23ez34u3f57bxm5dzb0").b(new com.e39.ak.e39ibus.app.p028.a(o1.A0()).b("30fjdnj$V2o(3urcS2Hx2/2th1niuw23ez34u3f57bxm5dzb0"));
                    e.t.d.i.e(strB5, "AESCrypt(IBUS.secret).en…()).encrypt(IBUS.secret))");
                    editorEdit7.putString(str9, new e.y.e("() ").c(strB5, "")).apply();
                    o1.o1 = new com.e39.ak.e39ibus.app.p028.a(o1.A0()).b("30fjdnj$V2o(3urcS2Hx2/2th1niuw23ez34u3f57bxm5dzb0");
                } catch (Exception e8) {
                    e8.printStackTrace();
                }
                String str10 = str8 + " & DSP ";
                try {
                    SharedPreferences.Editor editorEdit8 = i.this.n().edit();
                    String str11 = f.j + f.k;
                    String strB6 = new com.e39.ak.e39ibus.app.p028.a("30fjdnj$V2o(3urcS2Hx2/2th1niuw23ez34u3f57bxm5dzb0").b(new com.e39.ak.e39ibus.app.p028.a(o1.A0()).b("30fjdnj$V2o(3urcS2Hx2/2th1niuw23ez34u3f57bxm5dzb0" + o1.q1));
                    e.t.d.i.e(strB6, "AESCrypt(IBUS.secret).en…et + IBUS.appUnlockText))");
                    editorEdit8.putString(str11, new e.y.e("() ").c(strB6, "")).apply();
                    o1.p1 = new com.e39.ak.e39ibus.app.p028.a(o1.A0()).b("30fjdnj$V2o(3urcS2Hx2/2th1niuw23ez34u3f57bxm5dzb0" + o1.q1);
                } catch (Exception e9) {
                    e9.printStackTrace();
                }
            }
            if (!UsbService.w) {
                return null;
            }
            com.e39.ak.e39ibus.app.p028.b bVar6 = this.f5693a;
            e.t.d.i.c(bVar6);
            com.e39.ak.e39ibus.app.t1.c.f(bVar6.f());
            try {
                SharedPreferences.Editor editorEdit9 = i.this.n().edit();
                String str12 = f.p + f.l;
                com.e39.ak.e39ibus.app.p028.a aVarL5 = i.this.l();
                com.e39.ak.e39ibus.app.p028.b bVar7 = this.f5693a;
                e.t.d.i.c(bVar7);
                editorEdit9.putString(str12, aVarL5.b(bVar7.f())).apply();
                return null;
            } catch (Exception e10) {
                e10.printStackTrace();
                return null;
            }
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public void onPostExecute(Void r3) {
            super.onPostExecute(r3);
            "";
            new com.e39.ak.e39ibus.app.d(i.this.k()).e();
        }

        @Override // android.os.AsyncTask
        protected void onPreExecute() {
            super.onPreExecute();
        }
    }

    static {
        System.loadLibrary("native-lib");
        f5685b = i.class.getSimpleName();
    }

    public i(Context context, Activity activity) {
        e.t.d.i.f(context, "appContext");
        e.t.d.i.f(activity, "activity");
        this.f5686c = context;
        this.f5687d = activity;
        this.l = new com.e39.ak.e39ibus.app.p028.a("");
        this.m = true;
        SharedPreferences sharedPreferences = this.f5686c.getSharedPreferences(f.f5656h, 0);
        e.t.d.i.e(sharedPreferences, "appContext.getSharedPref…FS, Context.MODE_PRIVATE)");
        this.f5688e = sharedPreferences;
        a aVar = f5684a;
        int[] iArrEz8ak29V = c.ez8ak29V(2);
        e.t.d.i.e(iArrEz8ak29V, "ez8ak29V(2)");
        String strM = c.m(c.ez8ak29V(0), c.do84BxL1nR());
        e.t.d.i.e(strM, "jkA0sr3d(c.ez8ak29V(0), c.do84BxL1nR())");
        f.f5651c = aVar.a(iArrEz8ak29V, strM);
        f.f5652d = c.m(c.ez8ak29V(1), c.m(c.ez8ak29V(0), c.do84BxL1nR()));
        f.f5653e = c.m(c.ez8ak29V(4), c.m(c.ez8ak29V(0), c.do84BxL1nR()));
        f.f5654f = c.m(c.ez8ak29V(3), c.m(c.ez8ak29V(0), c.do84BxL1nR()));
        f.f5655g = c.m(c.ez8ak29V(5), c.m(c.ez8ak29V(0), c.do84BxL1nR()));
        this.p = new j1();
        try {
            this.q = new g1();
        } catch (IOException e2) {
            e2.printStackTrace();
        } catch (KeyStoreException e3) {
            e3.printStackTrace();
        } catch (NoSuchAlgorithmException e4) {
            e4.printStackTrace();
        } catch (CertificateException e5) {
            e5.printStackTrace();
        }
        this.o = "";
        try {
            PackageInfo packageInfo = this.f5686c.getPackageManager().getPackageInfo(this.f5686c.getPackageName(), 0);
            this.f5690g = packageInfo.versionName;
            this.j = packageInfo.versionCode;
            StringBuilder sb = new StringBuilder();
            sb.append(Build.MANUFACTURER);
            sb.append(" ");
            sb.append(Build.MODEL);
            sb.append(" ");
            String strL = c.l();
            if (o.d(strL, "unknown", true)) {
                try {
                    if (Build.VERSION.SDK_INT >= 26) {
                        strL = Build.getSerial();
                    }
                } catch (SecurityException e6) {
                    Log.d("responseData", String.valueOf(e6.getMessage()));
                }
            }
            sb.append(strL);
            String string = sb.toString();
            e.t.d.i.e(string, "sb.toString()");
            this.k = string;
            this.n = Build.VERSION.RELEASE + ' ' + Build.VERSION.SDK_INT;
            this.l = new com.e39.ak.e39ibus.app.p028.a(this.k);
            o();
        } catch (PackageManager.NameNotFoundException e7) {
            e7.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final String j(String str, String str2) {
        String strA = "";
        try {
            String strEncodeToString = Base64.encodeToString(this.p.a(str2, str, this.f5686c), 0);
            e.t.d.i.e(strEncodeToString, "encodeToString(encryptedText, Base64.DEFAULT)");
            return strEncodeToString;
        } catch (IOException | InvalidKeyException | KeyStoreException | NoSuchAlgorithmException | NoSuchProviderException | UnrecoverableEntryException | NoSuchPaddingException unused) {
            return strA;
        } catch (InvalidAlgorithmParameterException e2) {
            e2.printStackTrace();
            return strA;
        } catch (SignatureException e3) {
            e3.printStackTrace();
            return strA;
        } catch (BadPaddingException e4) {
            e4.printStackTrace();
            return strA;
        } catch (IllegalBlockSizeException e5) {
            e5.printStackTrace();
            return strA;
        }
    }

    public final Activity k() {
        return this.f5687d;
    }

    public final com.e39.ak.e39ibus.app.p028.a l() {
        return this.l;
    }

    public final Context m() {
        return this.f5686c;
    }

    public final SharedPreferences n() {
        return this.f5688e;
    }

    public final void o() {
        String strA0 = o1.A0();
        if (UsbService.w) {
            this.f5691h = com.e39.ak.e39ibus.app.t1.c.f6084c;
            String str = com.e39.ak.e39ibus.app.t1.c.f6085d;
            this.f5692i = str;
            if (str == null || str.length() == 0) {
                this.f5692i = com.e39.ak.e39ibus.app.t1.c.f6086e;
            }
        }
        if (strA0.length() == 7) {
            this.f5689f = strA0;
            new b().execute(new Void[0]);
        }
    }
}
