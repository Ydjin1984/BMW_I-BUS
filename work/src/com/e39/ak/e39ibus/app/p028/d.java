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
    private String f5616a = "";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private ArrayList<String> f5617b = new ArrayList<>();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private String f5620e = "";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f5621f = "";
    private String l = "";
    private String m = "";
    private String n = "";
    private String o = "";
    private String p = "";
    private String r = "";
    private int s = 0;

    public d(String str, String str2, int i2, String str3, String str4, String str5, String str6, boolean z) {
        this.q = "";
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
        "";
        String strI = i(str4, "jwt=" + f(f.r, str, null, str3, str2, this.f5622g, this.f5623h, null, null, null), false);
        if (d(strI)) {
            try {
                JSONObject jSONObject = new JSONObject(strI);
                if (jSONObject.getString("sucess").equals("true")) {
                    this.f5620e = jSONObject.getString("apkurl");
                    this.l = jSONObject.getString("description");
                    this.n = jSONObject.getString("versionname");
                    if (jSONObject.has("beta")) {
                        this.n += " Beta " + jSONObject.getString("beta");
                    }
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    private void b(String str, String str2, String str3, String str4) throws IOException {
        String lowerCase = "FIRMWARE".toLowerCase();
        "";
        String strI = i(str4.substring(0, str4.length() - 7) + lowerCase, "jwt=" + f(f.s, str, null, str3, str2, this.f5622g, null, null, str, this.k), false);
        if (d(strI)) {
            try {
                JSONObject jSONObject = new JSONObject(strI);
                if (jSONObject.getString("sucess").equals("true")) {
                    this.f5621f = jSONObject.getString("binurl");
                    this.m = jSONObject.getString("description");
                    this.o = jSONObject.getString("fwname");
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    private boolean d(String str) {
        if (str == null || str.equals("")) {
            return false;
        }
        try {
            String string = new JSONObject(str).getString("sucess");
            return string.equals("true") || string.equals("false");
        } catch (JSONException e2) {
            e2.printStackTrace();
            this.r = str;
            return false;
        }
    }

    private void e(String str, String str2, String str3, String str4) throws IOException {
        "";
        String strI = i(str4, "jwt=" + f(f.q, this.f5619d, str, str3, str2, this.f5622g, this.f5623h, this.q, this.j, this.k), false);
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
            String string = jSONObject.getString("sucess");
            if (!string.equals("true")) {
                if (string.equals("v404")) {
                    this.f5616a = jSONObject.getString("description");
                    return;
                }
                return;
            }
            JSONArray jSONArray = jSONObject.getJSONArray("types");
            this.f5616a = jSONObject.getString("description");
            for (int i2 = 0; i2 < jSONArray.length(); i2++) {
                this.f5617b.add(jSONArray.getString(i2));
            }
            if (jSONObject.has("versioncode")) {
                this.p = jSONObject.getString("versioncode");
            }
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    @SuppressLint({"NewApi"})
    private String f(int i2, String str, String str2, String str3, String str4, int i3, String str5, String str6, String str7, String str8) {
        String strA = "";
        try {
            i.b.g.a aVar = new i.b.g.a();
            if (i2 == f.q) {
                aVar.a("vin", str2);
                aVar.a("username", str3);
                aVar.a("device", str5);
                aVar.a("version", Integer.valueOf(i3));
                aVar.a("appVersion", str);
                aVar.a("androidVersion", str6);
                if (UsbService.w) {
                    aVar.a("versionfw", str7);
                    aVar.a("versioncode", str8);
                }
            } else if (i2 == f.r) {
                aVar.a("version", str);
                aVar.a("code", Integer.valueOf(i3));
                if (this.f5624i) {
                    aVar.a("tester", "beta");
                    String[] strArrSplit = this.f5619d.split(" ");
                    if (strArrSplit.length > 2 && this.f5619d.contains("Beta")) {
                        aVar.a("beta", strArrSplit[2]);
                    }
                }
            } else if (i2 == f.s) {
                aVar.a("name", str7);
                aVar.a("version", str8);
            }
            i.b.f.d dVar = new i.b.f.d();
            dVar.C(aVar.b());
            dVar.r(new i.b.i.e(Arrays.copyOf(str4.getBytes(), 32)));
            dVar.p("typ", "JWT");
            dVar.p("api_token", f.f5655g);
            dVar.l("HS256");
            return dVar.t();
        } catch (Exception e2) {
            e2.printStackTrace();
            return strA;
        }
    }

    public static TrustManagerFactory g() throws NoSuchAlgorithmException, IOException, CertificateException, KeyStoreException {
        Certificate certificateGenerateCertificate = CertificateFactory.getInstance("X.509").generateCertificate(new ByteArrayInputStream("-----BEGIN CERTIFICATE-----\nMIIFazCCA1OgAwIBAgIRAIIQz7DSQONZRGPgu2OCiwAwDQYJKoZIhvcNAQELBQAw\nTzELMAkGA1UEBhMCVVMxKTAnBgNVBAoTIEludGVybmV0IFNlY3VyaXR5IFJlc2Vh\ncmNoIEdyb3VwMRUwEwYDVQQDEwxJU1JHIFJvb3QgWDEwHhcNMTUwNjA0MTEwNDM4\nWhcNMzUwNjA0MTEwNDM4WjBPMQswCQYDVQQGEwJVUzEpMCcGA1UEChMgSW50ZXJu\nZXQgU2VjdXJpdHkgUmVzZWFyY2ggR3JvdXAxFTATBgNVBAMTDElTUkcgUm9vdCBY\nMTCCAiIwDQYJKoZIhvcNAQEBBQADggIPADCCAgoCggIBAK3oJHP0FDfzm54rVygc\nh77ct984kIxuPOZXoHj3dcKi/vVqbvYATyjb3miGbESTtrFj/RQSa78f0uoxmyF+\n0TM8ukj13Xnfs7j/EvEhmkvBioZxaUpmZmyPfjxwv60pIgbz5MDmgK7iS4+3mX6U\nA5/TR5d8mUgjU+g4rk8Kb4Mu0UlXjIB0ttov0DiNewNwIRt18jA8+o+u3dpjq+sW\nT8KOEUt+zwvo/7V3LvSye0rgTBIlDHCNAymg4VMk7BPZ7hm/ELNKjD+Jo2FR3qyH\nB5T0Y3HsLuJvW5iB4YlcNHlsdu87kGJ55tukmi8mxdAQ4Q7e2RCOFvu396j3x+UC\nB5iPNgiV5+I3lg02dZ77DnKxHZu8A/lJBdiB3QW0KtZB6awBdpUKD9jf1b0SHzUv\nKBds0pjBqAlkd25HN7rOrFleaJ1/ctaJxQZBKT5ZPt0m9STJEadao0xAH0ahmbWn\nOlFuhjuefXKnEgV4We0+UXgVCwOPjdAvBbI+e0ocS3MFEvzG6uBQE3xDk3SzynTn\njh8BCNAw1FtxNrQHusEwMFxIt4I7mKZ9YIqioymCzLq9gwQbooMDQaHWBfEbwrbw\nqHyGO0aoSCqI3Haadr8faqU9GY/rOPNk3sgrDQoo//fb4hVC1CLQJ13hef4Y53CI\nrU7m2Ys6xt0nUW7/vGT1M0NPAgMBAAGjQjBAMA4GA1UdDwEB/wQEAwIBBjAPBgNV\nHRMBAf8EBTADAQH/MB0GA1UdDgQWBBR5tFnme7bl5AFzgAiIyBpY9umbbjANBgkq\nhkiG9w0BAQsFAAOCAgEAVR9YqbyyqFDQDLHYGmkgJykIrGF1XIpu+ILlaS/V9lZL\nubhzEFnTIZd+50xx+7LSYK05qAvqFyFWhfFQDlnrzuBZ6brJFe+GnY+EgPbk6ZGQ\n3BebYhtF8GaV0nxvwuo77x/Py9auJ/GpsMiu/X1+mvoiBOv/2X/qkSsisRcOj/KK\nNFtY2PwByVS5uCbMiogziUwthDyC3+6WVwW6LLv3xLfHTjuCvjHIInNzktHCgKQ5\nORAzI4JMPJ+GslWYHb4phowim57iaztXOoJwTdwJx4nLCgdNbOhdjsnvzqvHu7Ur\nTkXWStAmzOVyyghqpZXjFaH3pO3JLF+l+/+sKAIuvtd7u+Nxe5AW0wdeRlN8NwdC\njNPElpzVmbUq4JUagEiuTDkHzsxHpFKVK7q4+63SM1N95R1NbdWhscdCb+ZAJzVc\noyi3B43njTOQ5yOf+1CceWxG1bQVs5ZufpsMljq4Ui0/1lvh+wjChP4kqKOJ2qxq\n4RgqsahDYVvTH9w7jXbyLeiNdd8XM2w9U/t7y0Ff/9yi0GE44Za4rF2LN9d11TPA\nmRGunUHBcnWEvgJBQl9nJEiU0Zsnvgc/ubhPgXRR4Xq37Z0j4r7g1SgEEzwxA57d\nemyPxgcYxn/eR44/KJ4EBs+lVDR3veyJm+kXQ99b21/+jh5Xos1AnX5iItreGCc=\n-----END CERTIFICATE-----".getBytes(StandardCharsets.UTF_8)));
        KeyStore keyStore = KeyStore.getInstance(KeyStore.getDefaultType());
        keyStore.load(null, null);
        keyStore.setCertificateEntry("isrg_root", certificateGenerateCertificate);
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
            NetworkInfo activeNetworkInfo = ((ConnectivityManager) activity.getSystemService("connectivity")).getActiveNetworkInfo();
            return activeNetworkInfo == null || activeNetworkInfo.isConnectedOrConnecting();
        } catch (Exception unused) {
            return true;
        }
    }

    public String i(String str, String str2, boolean z) throws IOException {
        HttpURLConnection httpURLConnection;
        String strA = "";
        new HashMap().put("Authorization", "Bearer " + str2);
        HttpURLConnection httpURLConnection2 = null;
        try {
            URL url = new URL(str);
            TrustManagerFactory trustManagerFactoryG = g();
            if (Build.VERSION.SDK_INT <= 25) {
                if (z) {
                    HttpsURLConnection.setDefaultSSLSocketFactory(new g(trustManagerFactoryG));
                } else {
                    SSLContext sSLContext = SSLContext.getInstance("TLS");
                    sSLContext.init(null, trustManagerFactoryG.getTrustManagers(), null);
                    HttpsURLConnection.setDefaultSSLSocketFactory(sSLContext.getSocketFactory());
                }
            }
            httpURLConnection = (HttpURLConnection) url.openConnection();
            try {
                httpURLConnection.setRequestProperty("User-Agent", "Mozilla/4.76");
                httpURLConnection.setRequestProperty("Accept", "*/*");
                httpURLConnection.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");
                httpURLConnection.setRequestMethod("POST");
                httpURLConnection.setDoOutput(true);
                httpURLConnection.setDoInput(true);
                try {
                    OutputStreamWriter outputStreamWriter = new OutputStreamWriter(httpURLConnection.getOutputStream());
                    outputStreamWriter.write(str2);
                    outputStreamWriter.flush();
                    outputStreamWriter.close();
                    "";
                    InputStreamReader inputStreamReader = new InputStreamReader(httpURLConnection.getInputStream());
                    BufferedReader bufferedReader = new BufferedReader(inputStreamReader);
                    StringBuilder sb = new StringBuilder();
                    while (true) {
                        String line = bufferedReader.readLine();
                        if (line == null) {
                            break;
                        }
                        sb.append(line + "\n");
                    }
                    strA = sb.toString();
                    inputStreamReader.close();
                    bufferedReader.close();
                } catch (SSLHandshakeException e2) {
                    Log.e("SSLFailed", e2.toString() + ", TLS1 " + z);
                    e2.printStackTrace();
                    String string = e2.toString();
                    if (Build.VERSION.SDK_INT < 23) {
                        return i("http://oldandroid.vin.ibus-app.de/verify", str2, true);
                    }
                    return !z ? i(str, str2, true) : string;
                }
            } catch (Exception e3) {
                e = e3;
                httpURLConnection2 = httpURLConnection;
                Log.e("ConnectFailed", e.toString());
                e.printStackTrace();
                if (strA.isEmpty()) {
                    return e.getMessage();
                }
                httpURLConnection = httpURLConnection2;
            }
        } catch (Exception e4) {
            e = e4;
        }
        Log.i("Connect", "Message: " + httpURLConnection.getResponseMessage() + " Code: " + httpURLConnection.getResponseCode());
        int responseCode = httpURLConnection.getResponseCode();
        this.s = responseCode;
        if (responseCode != f.f5649a && responseCode == f.f5650b) {
        }
        return strA;
    }
}
