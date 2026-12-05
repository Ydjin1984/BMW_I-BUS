package com.e39.ak.e39ibus.app.p028;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.AsyncTask;
import android.os.Build;
import android.util.Base64;
import android.util.Log;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.UsbService;
import com.e39.ak.e39ibus.app.e1;
import com.e39.ak.e39ibus.app.g1;
import com.e39.ak.e39ibus.app.j1;
import com.e39.ak.e39ibus.app.o1;
import java.io.IOException;
import java.lang.reflect.Method;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.security.NoSuchProviderException;
import java.security.SignatureException;
import java.security.UnrecoverableEntryException;
import java.security.cert.CertificateException;
import java.util.Objects;
import javax.crypto.BadPaddingException;
import javax.crypto.IllegalBlockSizeException;
import javax.crypto.NoSuchPaddingException;

/* JADX INFO: loaded from: classes.dex */
public class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static final String f5600a = "c";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    Context f5602c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    Activity f5603d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    SharedPreferences f5604e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    e1 f5605f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    String f5606g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    com.e39.ak.e39ibus.app.p028.a f5607h;
    private String j;
    private String k;
    private int l;
    private String m;
    private String n;
    private String o;
    private String p;
    private j1 q;
    private g1 r;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f5601b = true;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    int f5608i = 0;

    class a implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Context f5609b;

        a(Context context) {
            this.f5609b = context;
        }

        @Override // java.lang.Runnable
        public void run() {
            c.this.f5605f = new e1(this.f5609b);
        }
    }

    class b implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String f5611b;

        b(String str) {
            this.f5611b = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (c.this.f5603d.isFinishing()) {
                return;
            }
            c.this.f5605f.c(this.f5611b);
        }
    }

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.p028.c$c, reason: collision with other inner class name */
    private final class AsyncTaskC0140c extends AsyncTask<Void, Void, Void> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private com.e39.ak.e39ibus.app.p028.b f5613a;

        private AsyncTaskC0140c() {
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public Void doInBackground(Void... voidArr) {
            com.e39.ak.e39ibus.app.p028.b bVarC = new com.e39.ak.e39ibus.app.p028.d(c.this.j, c.this.k, c.this.l, c.this.m, c.this.n, c.this.o, c.this.p, false).c(c.this.f5603d);
            this.f5613a = bVarC;
            if (bVarC.g() != f.t) {
                return null;
            }
            d.a.a.a.a(3269103444780319013L);
            String str = Build.SERIAL;
            if (!Objects.equals(str, d.a.a.a.a(3269103440485351717L))) {
                try {
                    c.this.f5604e.edit().putString(f.o, c.this.k(str, c.this.f5602c.getPackageName() + d.a.a.a.a(3269103406125613349L))).apply();
                    c.this.f5604e.edit().putString(f.p, Base64.encodeToString(c.this.q.b(), 0)).apply();
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
            try {
                SharedPreferences.Editor editorEdit = c.this.f5604e.edit();
                String str2 = f.k;
                c cVar = c.this;
                editorEdit.putString(str2, cVar.k(cVar.f5607h.b(cVar.uH8euzg3rDd6(this.f5613a.c().toArray(), c.this.j)), c.this.f5602c.getPackageName())).apply();
                c.this.f5604e.edit().putString(f.m, Base64.encodeToString(c.this.q.b(), 0)).apply();
            } catch (Exception e3) {
                e3.printStackTrace();
            }
            try {
                SharedPreferences.Editor editorEdit2 = c.this.f5604e.edit();
                String str3 = f.f5657i;
                c cVar2 = c.this;
                editorEdit2.putString(str3, cVar2.k(cVar2.f5607h.b(cVar2.iEj6vpS2Y(this.f5613a.c().toArray())), c.this.f5602c.getString(R.string.app_name))).apply();
                c.this.f5604e.edit().putString(f.l, Base64.encodeToString(c.this.q.b(), 0)).apply();
            } catch (Exception e4) {
                e4.printStackTrace();
            }
            try {
                SharedPreferences.Editor editorEdit3 = c.this.f5604e.edit();
                String str4 = f.j;
                c cVar3 = c.this;
                editorEdit3.putString(str4, cVar3.k(cVar3.f5607h.b(cVar3.lLwM3j7Sz(this.f5613a.c().toArray())), c.this.f5602c.getPackageName() + d.a.a.a.a(3269103371765874981L))).apply();
                c.this.f5604e.edit().putString(f.n, Base64.encodeToString(c.this.q.b(), 0)).apply();
            } catch (Exception e5) {
                e5.printStackTrace();
            }
            try {
                SharedPreferences.Editor editorEdit4 = c.this.f5604e.edit();
                String str5 = f.l + f.m;
                c cVar4 = c.this;
                editorEdit4.putString(str5, cVar4.f5607h.b(cVar4.drzi3zFjdu7r(this.f5613a.c().toArray()))).apply();
            } catch (Exception e6) {
                e6.printStackTrace();
            }
            if (!UsbService.w) {
                return null;
            }
            com.e39.ak.e39ibus.app.t1.c.f(this.f5613a.f());
            try {
                c.this.f5604e.edit().putString(f.p + f.l, c.this.f5607h.b(this.f5613a.f())).apply();
                return null;
            } catch (Exception e7) {
                e7.printStackTrace();
                return null;
            }
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.os.AsyncTask
        /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
        public void onPostExecute(Void r9) {
            super.onPostExecute(r9);
            String strA = d.a.a.a.a(3269103358880973093L);
            if (this.f5613a.g() == f.t) {
                String strA2 = d.a.a.a.a(3269103354586005797L);
                int iWIl30UcaA = c.wIl30UcaA(this.f5613a.c().toArray());
                if (iWIl30UcaA == Integer.valueOf(d.a.a.a.a(3269103333111169317L)).intValue()) {
                    if (!o1.S0.equals(d.a.a.a.a(3269103337406136613L))) {
                        strA2 = d.a.a.a.a(3269103324521234725L);
                    }
                    strA2 = strA2 + d.a.a.a.a(3269103298751430949L);
                    o1.Q = o1.A0();
                    try {
                        c.this.f5604e.edit().putString(f.f5657i + f.k, new com.e39.ak.e39ibus.app.p028.a(d.a.a.a.a(3269103281571561765L)).b(new com.e39.ak.e39ibus.app.p028.a(o1.A0()).b(d.a.a.a.a(3269104183514693925L))).replaceAll(d.a.a.a.a(3269103951586459941L), d.a.a.a.a(3269103934406590757L))).apply();
                        o1.o1 = new com.e39.ak.e39ibus.app.p028.a(o1.A0()).b(d.a.a.a.a(3269103930111623461L));
                        c.this.f5604e.edit().putString(f.j + f.k, new com.e39.ak.e39ibus.app.p028.a(d.a.a.a.a(3269103732543127845L)).b(new com.e39.ak.e39ibus.app.p028.a(o1.A0()).b(d.a.a.a.a(3269111197196288293L))).replaceAll(d.a.a.a.a(3269110973857988901L), d.a.a.a.a(3269110956678119717L))).apply();
                    } catch (Exception e2) {
                        e2.printStackTrace();
                    }
                }
                if (iWIl30UcaA == Integer.valueOf(d.a.a.a.a(3269110969563021605L)).intValue() + Integer.valueOf(d.a.a.a.a(3269110943793217829L)).intValue()) {
                    if (!o1.S0.equals(d.a.a.a.a(3269110948088185125L))) {
                        strA2 = d.a.a.a.a(3269110935203283237L);
                    }
                    String str = strA2 + d.a.a.a.a(3269110909433479461L);
                    o1.Q = o1.A0();
                    try {
                        c.this.f5604e.edit().putString(f.f5657i + f.k, new com.e39.ak.e39ibus.app.p028.a(d.a.a.a.a(3269110892253610277L)).b(new com.e39.ak.e39ibus.app.p028.a(o1.A0()).b(d.a.a.a.a(3269111794196742437L))).replaceAll(d.a.a.a.a(3269111562268508453L), d.a.a.a.a(3269111545088639269L))).apply();
                        o1.o1 = new com.e39.ak.e39ibus.app.p028.a(o1.A0()).b(d.a.a.a.a(3269111540793671973L));
                    } catch (Exception e3) {
                        e3.printStackTrace();
                    }
                    strA2 = str + d.a.a.a.a(3269110243713548581L);
                    try {
                        c.this.f5604e.edit().putString(f.j + f.k, new com.e39.ak.e39ibus.app.p028.a(d.a.a.a.a(3269110209353810213L)).b(new com.e39.ak.e39ibus.app.p028.a(o1.A0()).b(d.a.a.a.a(3269109977425576229L) + o1.q1)).replaceAll(d.a.a.a.a(3269109779857080613L), d.a.a.a.a(3269109762677211429L))).apply();
                        o1.p1 = new com.e39.ak.e39ibus.app.p028.a(o1.A0()).b(d.a.a.a.a(3269110840714002725L) + o1.q1);
                    } catch (Exception e4) {
                        e4.printStackTrace();
                    }
                }
                new com.e39.ak.e39ibus.app.d(c.this.f5603d).e();
                if (!strA2.equals(d.a.a.a.a(3269110643145507109L)) || com.e39.ak.e39ibus.app.t1.c.f(this.f5613a.f())) {
                    if (com.e39.ak.e39ibus.app.t1.c.f(this.f5613a.f())) {
                        if (!strA2.isEmpty()) {
                            strA2 = strA2 + d.a.a.a.a(3269110638850539813L);
                        }
                        String str2 = strA2 + d.a.a.a.a(3269110621670670629L);
                        if (!o1.S0.equals(d.a.a.a.a(3269110578720997669L))) {
                            str2 = str2 + d.a.a.a.a(3269110565836095781L);
                        }
                        strA2 = str2 + d.a.a.a.a(3269110574426030373L);
                    }
                    c.this.f5606g = strA2 + c.this.f5602c.getResources().getString(R.string.Activation_success);
                    c cVar = c.this;
                    cVar.q(cVar.f5606g);
                } else {
                    c cVar2 = c.this;
                    cVar2.f5606g = cVar2.f5602c.getResources().getString(R.string.Activation_failed);
                    c cVar3 = c.this;
                    cVar3.q(cVar3.f5606g);
                }
            } else if (this.f5613a.g() == f.u) {
                c cVar4 = c.this;
                cVar4.f5606g = cVar4.f5602c.getString(R.string.No_internet_connection);
                c cVar5 = c.this;
                cVar5.q(cVar5.f5606g);
            } else {
                c.this.f5606g = d.a.a.a.a(3269110548656226597L) + this.f5613a.b() + d.a.a.a.a(3269110522886422821L) + c.this.f5602c.getString(R.string.ConnectionProblem);
                c cVar6 = c.this;
                cVar6.q(cVar6.f5606g);
            }
            if (o1.a0() && !o1.r1) {
                o1.w();
            }
            c.this.a();
            String str3 = strA + this.f5613a.h();
        }

        @Override // android.os.AsyncTask
        protected void onPreExecute() {
            super.onPreExecute();
        }

        /* synthetic */ AsyncTaskC0140c(c cVar, a aVar) {
            this();
        }
    }

    public class d extends Thread {
        public d() {
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            do {
                c cVar = c.this;
                int i2 = cVar.f5608i + 1;
                cVar.f5608i = i2;
                if (i2 >= 10) {
                    if (UsbService.u) {
                        cVar.f5606g = cVar.f5602c.getString(R.string.No_answer);
                        c cVar2 = c.this;
                        cVar2.q(cVar2.f5606g);
                    } else {
                        cVar.f5606g = cVar.f5602c.getResources().getString(R.string.Not_connected);
                        c cVar3 = c.this;
                        cVar3.q(cVar3.f5602c.getResources().getString(R.string.Not_connected));
                        StringBuilder sb = new StringBuilder();
                        c cVar4 = c.this;
                        sb.append(cVar4.f5606g);
                        sb.append(d.a.a.a.a(3269110497116619045L));
                        sb.append(c.this.f5602c.getString(R.string.NotConnectedExtraText));
                        cVar4.f5606g = sb.toString();
                    }
                    c.this.a();
                    c.this.f5608i = 0;
                    return;
                }
                cVar.n();
                try {
                    Thread.sleep(300L);
                } catch (InterruptedException e2) {
                    e2.printStackTrace();
                }
            } while (!o1.N0());
            c.this.o();
            o1.i1(false);
            c.this.f5608i = 0;
        }
    }

    static {
        System.loadLibrary(d.a.a.a.a(3269109380425122085L));
    }

    public c(Context context, Activity activity) {
        this.f5602c = context;
        this.f5603d = activity;
        this.f5604e = context.getSharedPreferences(f.f5656h, 0);
        this.f5603d.runOnUiThread(new a(context));
        f.f5651c = m(ez8ak29V(2), m(ez8ak29V(0), do84BxL1nR()));
        f.f5652d = m(ez8ak29V(1), m(ez8ak29V(0), do84BxL1nR()));
        f.f5653e = m(ez8ak29V(4), m(ez8ak29V(0), do84BxL1nR()));
        f.f5654f = m(ez8ak29V(3), m(ez8ak29V(0), do84BxL1nR()));
        f.f5655g = m(ez8ak29V(5), m(ez8ak29V(0), do84BxL1nR()));
        this.q = new j1();
        try {
            this.r = new g1();
        } catch (IOException | KeyStoreException | NoSuchAlgorithmException | CertificateException e2) {
            e2.printStackTrace();
        }
        this.f5606g = d.a.a.a.a(3269110505706553637L);
        try {
            PackageInfo packageInfo = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
            this.k = packageInfo.versionName;
            this.l = packageInfo.versionCode;
            StringBuilder sb = new StringBuilder();
            sb.append(Build.MANUFACTURER);
            sb.append(d.a.a.a.a(3269110501411586341L));
            sb.append(Build.MODEL);
            sb.append(d.a.a.a.a(3269110475641782565L));
            String strL = l();
            if (strL.equalsIgnoreCase(d.a.a.a.a(3269110484231717157L))) {
                try {
                    if (Build.VERSION.SDK_INT >= 26) {
                        strL = Build.getSerial();
                    }
                } catch (SecurityException e3) {
                    Log.d(d.a.a.a.a(3269110449871978789L), String.valueOf(e3.getMessage()));
                }
            }
            sb.append(strL);
            this.m = sb.toString();
            this.n = Build.VERSION.RELEASE + d.a.a.a.a(3269110376857534757L) + String.valueOf(Build.VERSION.SDK_INT);
            this.f5607h = new com.e39.ak.e39ibus.app.p028.a(this.m);
        } catch (PackageManager.NameNotFoundException e4) {
            e4.printStackTrace();
        }
    }

    public static native String JjEw21yA(Object[] objArr, String str);

    public static native String ZnndT4t80(Object[] objArr);

    public static native String aQmcxS5k9pL(Object[] objArr);

    public static native String do84BxL1nR();

    public static native String eru38zdIx3(Object[] objArr);

    public static native int[] ez8ak29V(int i2);

    /* JADX INFO: Access modifiers changed from: private */
    public String k(String str, String str2) {
        String strA = d.a.a.a.a(3269108955223359781L);
        try {
            return Base64.encodeToString(this.q.a(str2, str, this.f5602c), 0);
        } catch (IOException e2) {
            e = e2;
            Log.e(f5600a, d.a.a.a.a(3269108933748523301L) + e.getMessage(), e);
            return strA;
        } catch (InvalidAlgorithmParameterException e3) {
            e = e3;
            e.printStackTrace();
            return strA;
        } catch (InvalidKeyException e4) {
            e = e4;
            Log.e(f5600a, d.a.a.a.a(3269108933748523301L) + e.getMessage(), e);
            return strA;
        } catch (KeyStoreException e5) {
            e = e5;
            Log.e(f5600a, d.a.a.a.a(3269108933748523301L) + e.getMessage(), e);
            return strA;
        } catch (NoSuchAlgorithmException e6) {
            e = e6;
            Log.e(f5600a, d.a.a.a.a(3269108933748523301L) + e.getMessage(), e);
            return strA;
        } catch (NoSuchProviderException e7) {
            e = e7;
            Log.e(f5600a, d.a.a.a.a(3269108933748523301L) + e.getMessage(), e);
            return strA;
        } catch (SignatureException e8) {
            e = e8;
            e.printStackTrace();
            return strA;
        } catch (UnrecoverableEntryException e9) {
            e = e9;
            Log.e(f5600a, d.a.a.a.a(3269108933748523301L) + e.getMessage(), e);
            return strA;
        } catch (BadPaddingException e10) {
            e = e10;
            e.printStackTrace();
            return strA;
        } catch (IllegalBlockSizeException e11) {
            e = e11;
            e.printStackTrace();
            return strA;
        } catch (NoSuchPaddingException e12) {
            e = e12;
            Log.e(f5600a, d.a.a.a.a(3269108933748523301L) + e.getMessage(), e);
            return strA;
        }
    }

    public static String l() {
        String strA;
        try {
            Class<?> cls = Class.forName(d.a.a.a.a(3269108787719635237L));
            Method method = cls.getMethod(d.a.a.a.a(3269108667460550949L), String.class);
            strA = (String) method.invoke(cls, d.a.a.a.a(3269109749792309541L));
            if (strA.equals(d.a.a.a.a(3269109715432571173L))) {
                strA = (String) method.invoke(cls, d.a.a.a.a(3269109711137603877L));
            }
            if (strA.equals(d.a.a.a.a(3269109620943290661L))) {
                strA = (String) method.invoke(cls, d.a.a.a.a(3269109616648323365L));
            }
            if (strA.equals(d.a.a.a.a(3269109565108715813L))) {
                strA = (String) method.invoke(cls, d.a.a.a.a(3269109577993617701L));
            }
            if (strA.equals(d.a.a.a.a(3269109504979173669L))) {
                strA = Build.SERIAL;
            }
            if (strA.equals(d.a.a.a.a(3269109483504337189L))) {
                strA = d.a.a.a.a(3269109479209369893L);
            }
        } catch (Exception e2) {
            e2.printStackTrace();
            strA = d.a.a.a.a(3269109444849631525L);
        }
        Log.d(d.a.a.a.a(3269109410489893157L), strA);
        return strA;
    }

    public static String m(int[] iArr, String str) {
        String strA = d.a.a.a.a(3269110385447469349L);
        for (int i2 = 0; i2 < iArr.length; i2++) {
            strA = strA + ((char) ((iArr[i2] - 48) ^ str.charAt(i2 % (str.length() - 1))));
        }
        return strA;
    }

    public static native int wIl30UcaA(Object[] objArr);

    public void a() {
        b.o.a.a.b(this.f5602c).d(new Intent(this.f5602c.getPackageName() + d.a.a.a.a(3269110381152502053L)));
    }

    public native String drzi3zFjdu7r(Object[] objArr);

    public native String iEj6vpS2Y(Object[] objArr);

    public native String lLwM3j7Sz(Object[] objArr);

    public void n() {
        try {
            if (com.e39.ak.e39ibus.app.t1.c.f6090i == null && UsbService.w) {
                com.e39.ak.e39ibus.app.t1.d.e0 = true;
                for (int i2 = 0; i2 < 2; i2++) {
                    com.e39.ak.e39ibus.app.t1.c.w();
                    try {
                        Thread.sleep(100L);
                    } catch (InterruptedException e2) {
                        e2.printStackTrace();
                    }
                    if (!com.e39.ak.e39ibus.app.t1.d.e0) {
                        break;
                    }
                }
                if (com.e39.ak.e39ibus.app.t1.d.e0) {
                    Intent intent = new Intent(d.a.a.a.a(3269110303843090725L));
                    com.e39.ak.e39ibus.app.t1.d.f0 = true;
                    for (int i3 = 0; i3 < 2; i3++) {
                        com.e39.ak.e39ibus.app.t1.c.f6088g = false;
                        UsbService.s(true);
                        UsbService.s(false);
                        try {
                            Thread.sleep(500L);
                        } catch (InterruptedException e3) {
                            e3.printStackTrace();
                        }
                        if (!com.e39.ak.e39ibus.app.t1.d.f0) {
                            break;
                        }
                    }
                    if (com.e39.ak.e39ibus.app.t1.d.f0) {
                        intent.putExtra(d.a.a.a.a(3269109071187476773L), this.f5602c.getString(R.string.ModuleError));
                    } else {
                        com.e39.ak.e39ibus.app.t1.d.e0 = true;
                        for (int i4 = 0; i4 < 2; i4++) {
                            com.e39.ak.e39ibus.app.t1.c.w();
                            try {
                                Thread.sleep(100L);
                            } catch (InterruptedException e4) {
                                e4.printStackTrace();
                            }
                            if (!com.e39.ak.e39ibus.app.t1.d.e0) {
                                break;
                            }
                        }
                        if (com.e39.ak.e39ibus.app.t1.d.e0) {
                            intent.putExtra(d.a.a.a.a(3269109015352901925L), this.f5602c.getString(R.string.FirmwareError));
                        }
                    }
                    b.o.a.a.b(this.f5602c).d(intent);
                }
            }
            if (o1.q0 != d.a.a.a.a(3269108976698196261L)) {
                UsbService.w(o1.F0, false);
            } else {
                UsbService.w(o1.G0, false);
            }
        } catch (Exception e5) {
            e5.printStackTrace();
        }
    }

    public void o() {
        String strA0 = o1.A0();
        if (UsbService.w) {
            this.o = com.e39.ak.e39ibus.app.t1.c.f6084c;
            this.p = com.e39.ak.e39ibus.app.t1.c.f6085d;
        }
        if (strA0.length() == 7) {
            this.j = strA0;
            new AsyncTaskC0140c(this, null).execute(new Void[0]);
        }
    }

    public void p() {
        new d().start();
    }

    public void q(String str) {
        Activity activity;
        if (this.f5601b && (activity = this.f5603d) != null) {
            activity.runOnUiThread(new b(str));
        }
        this.f5601b = true;
    }

    public native String uH8euzg3rDd6(Object[] objArr, String str);
}
