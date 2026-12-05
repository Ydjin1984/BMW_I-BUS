package com.e39.ak.e39ibus.app.p028;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.Build;
import android.util.Log;
import com.e39.ak.e39ibus.app.UsbService;
import java.io.BufferedReader;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.KeyStore;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.security.cert.Certificate;
import java.security.cert.CertificateException;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLHandshakeException;
import javax.net.ssl.TrustManagerFactory;
import javax.net.ssl.X509TrustManager;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: ActivationService.java */
/* JADX INFO: loaded from: classes.dex */
public class d {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f5618c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private String f5619d;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f5622g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private String f5623h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f5624i;
    private String j;
    private String k;
    private String q;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private String f5616a = d.a.a.a.a(3269098411078648101L);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private ArrayList<String> f5617b = new ArrayList<>();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private String f5620e = d.a.a.a.a(3269098406783680805L);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f5621f = d.a.a.a.a(3269098385308844325L);
    private String l = d.a.a.a.a(3269098381013877029L);
    private String m = d.a.a.a.a(3269098393898778917L);
    private String n = d.a.a.a.a(3269098389603811621L);
    private String o = d.a.a.a.a(3269098368128975141L);
    private String p = d.a.a.a.a(3269098363834007845L);
    private String r = d.a.a.a.a(3269098372423942437L);
    private int s = 0;

    public d(String str, String str2, int i2, String str3, String str4, String str5, String str6, boolean z) {
        this.q = d.a.a.a.a(3269098376718909733L);
        this.f5618c = str;
        this.f5619d = str2;
        this.f5622g = i2;
        this.f5623h = str3;
        this.q = str4;
        this.j = str5;
        this.k = str6;
        this.f5624i = z;
    }

    @SuppressLint({"NewApi"})
    private void a(String str, String str2, String str3, String str4) throws IOException {
        d.a.a.a.a(3269098350949105957L);
        String strI = i(str4, d.a.a.a.a(3269098346654138661L) + f(f.r, str, null, str3, str2, this.f5622g, this.f5623h, null, null, null), false);
        if (d(strI)) {
            try {
                JSONObject jSONObject = new JSONObject(strI);
                if (jSONObject.getString(d.a.a.a.a(3269098342359171365L)).equals(d.a.a.a.a(3269098295114531109L))) {
                    this.f5620e = jSONObject.getString(d.a.a.a.a(3269098290819563813L));
                    this.l = jSONObject.getString(d.a.a.a.a(3269098243574923557L));
                    this.n = jSONObject.getString(d.a.a.a.a(3269097092523688229L));
                    if (jSONObject.has(d.a.a.a.a(3269097040984080677L))) {
                        this.n += d.a.a.a.a(3269097036689113381L) + jSONObject.getString(d.a.a.a.a(3269096989444473125L));
                    }
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    private void b(String str, String str2, String str3, String str4) throws IOException {
        String lowerCase = d.a.a.a.a(3269096985149505829L).toLowerCase();
        d.a.a.a.a(3269096946494800165L);
        String strI = i(str4.substring(0, str4.length() - 7) + lowerCase, d.a.a.a.a(3269096925019963685L) + f(f.s, str, null, str3, str2, this.f5622g, null, null, str, this.k), false);
        if (d(strI)) {
            try {
                JSONObject jSONObject = new JSONObject(strI);
                if (jSONObject.getString(d.a.a.a.a(3269096903545127205L)).equals(d.a.a.a.a(3269096873480356133L))) {
                    this.f5621f = jSONObject.getString(d.a.a.a.a(3269096852005519653L));
                    this.m = jSONObject.getString(d.a.a.a.a(3269096821940748581L));
                    this.o = jSONObject.getString(d.a.a.a.a(3269096770401141029L));
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    private boolean d(String str) {
        if (str == null || str.equals(d.a.a.a.a(3269095649414676773L))) {
            return false;
        }
        try {
            String string = new JSONObject(str).getString(d.a.a.a.a(3269095662299578661L));
            return string.equals(d.a.a.a.a(3269095615054938405L)) || string.equals(d.a.a.a.a(3269095610759971109L));
        } catch (JSONException e2) {
            e2.printStackTrace();
            this.r = str;
            return false;
        }
    }

    private void e(String str, String str2, String str3, String str4) throws IOException {
        d.a.a.a.a(3269096628667220261L);
        String strI = i(str4, d.a.a.a.a(3269096641552122149L) + f(f.q, this.f5619d, str, str3, str2, this.f5622g, this.f5623h, this.q, this.j, this.k), false);
        i.b.f.d dVar = new i.b.f.d();
        try {
            dVar.m(strI);
            dVar.r(new i.b.i.e(Arrays.copyOf(str2.getBytes(), 32)));
            strI = dVar.w();
        } catch (i.b.j.h unused) {
        }
        if (!d(strI)) {
            this.r = strI;
            return;
        }
        try {
            JSONObject jSONObject = new JSONObject(strI);
            String string = jSONObject.getString(d.a.a.a.a(3269096620077285669L));
            if (!string.equals(d.a.a.a.a(3269096590012514597L))) {
                if (string.equals(d.a.a.a.a(3269097470480810277L))) {
                    this.f5616a = jSONObject.getString(d.a.a.a.a(3269097466185842981L));
                    return;
                }
                return;
            }
            JSONArray jSONArray = jSONObject.getJSONArray(d.a.a.a.a(3269096568537678117L));
            this.f5616a = jSONObject.getString(d.a.a.a.a(3269097625099632933L));
            for (int i2 = 0; i2 < jSONArray.length(); i2++) {
                this.f5617b.add(jSONArray.getString(i2));
            }
            if (jSONObject.has(d.a.a.a.a(3269097573560025381L))) {
                this.p = jSONObject.getString(d.a.a.a.a(3269097522020417829L));
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    @SuppressLint({"NewApi"})
    private String f(int i2, String str, String str2, String str3, String str4, int i3, String str5, String str6, String str7, String str8) {
        String strA = d.a.a.a.a(3269097414646235429L);
        try {
            i.b.g.a aVar = new i.b.g.a();
            if (i2 == f.q) {
                aVar.a(d.a.a.a.a(3269097410351268133L), str2);
                aVar.a(d.a.a.a.a(3269097393171398949L), str3);
                aVar.a(d.a.a.a.a(3269097337336824101L), str5);
                aVar.a(d.a.a.a.a(3269097324451922213L), Integer.valueOf(i3));
                aVar.a(d.a.a.a.a(3269097290092183845L), str);
                aVar.a(d.a.a.a.a(3269097242847543589L), str6);
                if (UsbService.w) {
                    aVar.a(d.a.a.a.a(3269097161243164965L), str7);
                    aVar.a(d.a.a.a.a(3269097135473361189L), str8);
                }
            } else if (i2 == f.r) {
                aVar.a(d.a.a.a.a(3269095984422125861L), str);
                aVar.a(d.a.a.a.a(3269095950062387493L), Integer.valueOf(i3));
                if (this.f5624i) {
                    aVar.a(d.a.a.a.a(3269095911407681829L), d.a.a.a.a(3269095898522779941L));
                    String[] strArrSplit = this.f5619d.split(d.a.a.a.a(3269095859868074277L));
                    if (strArrSplit.length > 2 && this.f5619d.contains(d.a.a.a.a(3269095868458008869L))) {
                        aVar.a(d.a.a.a.a(3269095846983172389L), strArrSplit[2]);
                    }
                }
            } else if (i2 == f.s) {
                aVar.a(d.a.a.a.a(3269095808328466725L), str7);
                aVar.a(d.a.a.a.a(3269095786853630245L), str8);
            }
            i.b.f.d dVar = new i.b.f.d();
            dVar.C(aVar.b());
            dVar.r(new i.b.i.e(Arrays.copyOf(str4.getBytes(), 32)));
            dVar.p(d.a.a.a.a(3269095752493891877L), d.a.a.a.a(3269095735314022693L));
            dVar.p(d.a.a.a.a(3269095718134153509L), f.f5655g);
            dVar.l(d.a.a.a.a(3269095692364349733L));
            return dVar.t();
        } catch (Exception e2) {
            e2.printStackTrace();
            return strA;
        }
    }

    public static TrustManagerFactory g() throws NoSuchAlgorithmException, IOException, CertificateException, KeyStoreException {
        Certificate certificateGenerateCertificate = CertificateFactory.getInstance(d.a.a.a.a(3269103685298487589L)).generateCertificate(new ByteArrayInputStream(d.a.a.a.a(3269094421054030117L).getBytes(StandardCharsets.UTF_8)));
        KeyStore keyStore = KeyStore.getInstance(KeyStore.getDefaultType());
        keyStore.load(null, null);
        keyStore.setCertificateEntry(d.a.a.a.a(3269103642348814629L), certificateGenerateCertificate);
        TrustManagerFactory trustManagerFactory = TrustManagerFactory.getInstance(TrustManagerFactory.getDefaultAlgorithm());
        trustManagerFactory.init((KeyStore) null);
        int i2 = 0;
        for (X509Certificate x509Certificate : ((X509TrustManager) trustManagerFactory.getTrustManagers()[0]).getAcceptedIssuers()) {
            keyStore.setCertificateEntry(Integer.toString(i2), x509Certificate);
            i2++;
        }
        TrustManagerFactory trustManagerFactory2 = TrustManagerFactory.getInstance(TrustManagerFactory.getDefaultAlgorithm());
        trustManagerFactory2.init(keyStore);
        return trustManagerFactory2;
    }

    public b c(Activity activity) {
        if (!h(activity)) {
            return new b(f.u);
        }
        try {
            if (this.f5618c.length() == 7) {
                e(this.f5618c, f.f5651c, f.f5654f, f.f5652d);
            } else if (!this.f5618c.isEmpty() || !this.f5619d.isEmpty() || this.j.isEmpty() || this.k.isEmpty()) {
                a(this.f5619d, f.f5651c, f.f5654f, f.f5653e);
            } else {
                b(this.j, f.f5651c, f.f5654f, f.f5653e);
            }
            if (this.r.isEmpty()) {
                return new b(this.f5616a, this.f5617b, this.f5620e, this.f5621f, this.m, this.n, this.o, this.l, this.p, f.t);
            }
            b bVar = new b(this.s);
            bVar.j(this.r);
            return bVar;
        } catch (Exception e2) {
            e2.printStackTrace();
            b bVar2 = new b(this.s);
            bVar2.j(this.r);
            return bVar2;
        }
    }

    public boolean h(Activity activity) {
        try {
            NetworkInfo activeNetworkInfo = ((ConnectivityManager) activity.getSystemService(d.a.a.a.a(3269096684501795109L))).getActiveNetworkInfo();
            return activeNetworkInfo == null || activeNetworkInfo.isConnectedOrConnecting();
        } catch (Exception unused) {
            return true;
        }
    }

    public String i(String str, String str2, boolean z) throws IOException {
        HttpURLConnection httpURLConnection;
        String strA = d.a.a.a.a(3269095567810298149L);
        new HashMap().put(d.a.a.a.a(3269095529155592485L), d.a.a.a.a(3269095563515330853L) + str2);
        HttpURLConnection httpURLConnection2 = null;
        try {
            URL url = new URL(str);
            TrustManagerFactory trustManagerFactoryG = g();
            if (Build.VERSION.SDK_INT <= 25) {
                if (z) {
                    HttpsURLConnection.setDefaultSSLSocketFactory(new g(trustManagerFactoryG));
                } else {
                    SSLContext sSLContext = SSLContext.getInstance(d.a.a.a.a(3269095486205919525L));
                    sSLContext.init(null, trustManagerFactoryG.getTrustManagers(), null);
                    HttpsURLConnection.setDefaultSSLSocketFactory(sSLContext.getSocketFactory());
                }
            }
            httpURLConnection = (HttpURLConnection) url.openConnection();
            try {
                httpURLConnection.setRequestProperty(d.a.a.a.a(3269095469026050341L), d.a.a.a.a(3269096521293037861L));
                httpURLConnection.setRequestProperty(d.a.a.a.a(3269096465458463013L), d.a.a.a.a(3269096435393691941L));
                httpURLConnection.setRequestProperty(d.a.a.a.a(3269096418213822757L), d.a.a.a.a(3269096362379247909L));
                httpURLConnection.setRequestMethod(d.a.a.a.a(3269096199170490661L));
                httpURLConnection.setDoOutput(true);
                httpURLConnection.setDoInput(true);
                try {
                    OutputStreamWriter outputStreamWriter = new OutputStreamWriter(httpURLConnection.getOutputStream());
                    outputStreamWriter.write(str2);
                    outputStreamWriter.flush();
                    outputStreamWriter.close();
                    d.a.a.a.a(3269094824780955941L);
                    InputStreamReader inputStreamReader = new InputStreamReader(httpURLConnection.getInputStream());
                    BufferedReader bufferedReader = new BufferedReader(inputStreamReader);
                    StringBuilder sb = new StringBuilder();
                    while (true) {
                        String line = bufferedReader.readLine();
                        if (line == null) {
                            break;
                        }
                        sb.append(line + d.a.a.a.a(3269094837665857829L));
                    }
                    strA = sb.toString();
                    inputStreamReader.close();
                    bufferedReader.close();
                } catch (SSLHandshakeException e2) {
                    Log.e(d.a.a.a.a(3269096194875523365L), e2.toString() + d.a.a.a.a(3269096134745981221L) + z);
                    e2.printStackTrace();
                    String string = e2.toString();
                    if (Build.VERSION.SDK_INT < 23) {
                        return i(d.a.a.a.a(3269096100386242853L), str2, true);
                    }
                    return !z ? i(str, str2, true) : string;
                }
            } catch (Exception e3) {
                e = e3;
                httpURLConnection2 = httpURLConnection;
                Log.e(d.a.a.a.a(3269094811896054053L), e.toString());
                e.printStackTrace();
                if (strA.isEmpty()) {
                    return e.getMessage();
                }
                httpURLConnection = httpURLConnection2;
            }
        } catch (Exception e4) {
            e = e4;
        }
        Log.i(d.a.a.a.a(3269094768946381093L), d.a.a.a.a(3269094734586642725L) + httpURLConnection.getResponseMessage() + d.a.a.a.a(3269094674457100581L) + httpURLConnection.getResponseCode());
        int responseCode = httpURLConnection.getResponseCode();
        this.s = responseCode;
        if (responseCode != f.f5649a && responseCode == f.f5650b) {
        }
        return strA;
    }
}
