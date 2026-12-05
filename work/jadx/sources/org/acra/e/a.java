package org.acra.e;

import android.content.Context;
import android.util.Base64;
import android.util.Log;
import e.o;
import e.t.d.i;
import e.t.d.v;
import java.io.BufferedOutputStream;
import java.io.FilterOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.SocketTimeoutException;
import java.net.URL;
import java.net.URLConnection;
import java.nio.charset.Charset;
import java.security.GeneralSecurityException;
import java.security.KeyManagementException;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;
import java.util.Map;
import java.util.zip.GZIPOutputStream;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSocketFactory;
import javax.net.ssl.TrustManagerFactory;
import org.acra.config.f;
import org.acra.config.k;
import org.acra.sender.HttpSender;

/* JADX INFO: compiled from: BaseHttpRequest.kt */
/* JADX INFO: loaded from: classes.dex */
public abstract class a<T> {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final f f7867a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Context f7868b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final HttpSender.Method f7869c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final String f7870d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final String f7871e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final int f7872f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final int f7873g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final Map<String, String> f7874h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final k f7875i;

    public a(f fVar, Context context, HttpSender.Method method, String str, String str2, int i2, int i3, Map<String, String> map) {
        i.f(fVar, "config");
        i.f(context, "context");
        i.f(method, "method");
        this.f7867a = fVar;
        this.f7868b = context;
        this.f7869c = method;
        this.f7870d = str;
        this.f7871e = str2;
        this.f7872f = i2;
        this.f7873g = i3;
        this.f7874h = map;
        this.f7875i = (k) org.acra.config.b.b(fVar, k.class);
    }

    protected final void a(HttpURLConnection httpURLConnection, String str, String str2, Map<String, String> map, T t) {
        i.f(httpURLConnection, "connection");
        v vVar = v.f7296a;
        String str3 = String.format("Android ACRA %1$s", Arrays.copyOf(new Object[]{"5.9.6"}, 1));
        i.e(str3, "format(format, *args)");
        httpURLConnection.setRequestProperty("User-Agent", str3);
        httpURLConnection.setRequestProperty("Accept", "text/html,application/xml,application/json,application/xhtml+xml,text/html;q=0.9,text/plain;q=0.8,image/png,*/*;q=0.5");
        httpURLConnection.setRequestProperty("Content-Type", e(this.f7868b, t));
        if (str != null && str2 != null) {
            String str4 = str + ":" + str2;
            Charset charset = e.y.c.f7317b;
            byte[] bytes = str4.getBytes(charset);
            i.e(bytes, "this as java.lang.String).getBytes(charset)");
            byte[] bArrEncode = Base64.encode(bytes, 2);
            i.e(bArrEncode, "encode(\"$login:$password…s.UTF_8), Base64.NO_WRAP)");
            httpURLConnection.setRequestProperty("Authorization", "Basic " + new String(bArrEncode, charset));
        }
        if (this.f7875i.g()) {
            httpURLConnection.setRequestProperty("Content-Encoding", "gzip");
        }
        if (map != null) {
            for (Map.Entry<String, String> entry : map.entrySet()) {
                httpURLConnection.setRequestProperty(entry.getKey(), entry.getValue());
            }
        }
    }

    protected final void b(HttpsURLConnection httpsURLConnection) throws NoSuchAlgorithmException, KeyStoreException, KeyManagementException {
        i.f(httpsURLConnection, "connection");
        TrustManagerFactory trustManagerFactory = TrustManagerFactory.getInstance(TrustManagerFactory.getDefaultAlgorithm());
        trustManagerFactory.init(org.acra.security.d.f7921a.a(this.f7868b, this.f7867a));
        SSLContext sSLContext = SSLContext.getInstance("TLS");
        sSLContext.init(null, trustManagerFactory.getTrustManagers(), null);
        SSLSocketFactory socketFactory = sSLContext.getSocketFactory();
        i.e(socketFactory, "sslContext.socketFactory");
        httpsURLConnection.setSSLSocketFactory(new org.acra.security.f(socketFactory, this.f7875i.o()));
    }

    protected final void c(HttpURLConnection httpURLConnection, int i2, int i3) {
        i.f(httpURLConnection, "connection");
        httpURLConnection.setConnectTimeout(i2);
        httpURLConnection.setReadTimeout(i3);
    }

    protected final HttpURLConnection d(URL url) throws IOException {
        i.f(url, "url");
        URLConnection uRLConnectionOpenConnection = url.openConnection();
        i.d(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
        return (HttpURLConnection) uRLConnectionOpenConnection;
    }

    protected abstract String e(Context context, T t);

    protected final void f(int i2, String str) throws IOException {
        i.f(str, "responseMessage");
        if (org.acra.a.f7687b) {
            org.acra.a.f7689d.g(org.acra.a.f7688c, "Request response : " + i2 + " : " + str);
        }
        if (i2 >= 200 && i2 < 300) {
            org.acra.a.f7689d.b(org.acra.a.f7688c, "Request received by server");
            return;
        }
        if (i2 == 408 || i2 >= 500) {
            org.acra.a.f7689d.f(org.acra.a.f7688c, "Could not send ACRA Post responseCode=" + i2 + " message=" + str);
            throw new IOException("Host returned error code " + i2);
        }
        if (i2 >= 400) {
            org.acra.a.f7689d.f(org.acra.a.f7688c, i2 + ": Client error - request will be discarded");
            return;
        }
        org.acra.a.f7689d.f(org.acra.a.f7688c, "Could not send ACRA Post - request will be discarded. responseCode=" + i2 + " message=" + str);
    }

    public void g(URL url, T t) throws IOException {
        i.f(url, "url");
        HttpURLConnection httpURLConnectionD = d(url);
        if (httpURLConnectionD instanceof HttpsURLConnection) {
            try {
                b((HttpsURLConnection) httpURLConnectionD);
            } catch (GeneralSecurityException e2) {
                org.acra.a.f7689d.e(org.acra.a.f7688c, "Could not configure SSL for ACRA request to " + url, e2);
            }
        }
        c(httpURLConnectionD, this.f7872f, this.f7873g);
        a(httpURLConnectionD, this.f7870d, this.f7871e, this.f7874h, t);
        if (org.acra.a.f7687b) {
            org.acra.a.f7689d.g(org.acra.a.f7688c, "Sending request to " + url);
        }
        if (org.acra.a.f7687b) {
            org.acra.a.f7689d.g(org.acra.a.f7688c, "Http " + this.f7869c.name() + " content : ");
        }
        if (org.acra.a.f7687b) {
            org.acra.a.f7689d.g(org.acra.a.f7688c, String.valueOf(t));
        }
        try {
            i(httpURLConnectionD, this.f7869c, t);
            int responseCode = httpURLConnectionD.getResponseCode();
            String responseMessage = httpURLConnectionD.getResponseMessage();
            i.e(responseMessage, "urlConnection.responseMessage");
            f(responseCode, responseMessage);
            httpURLConnectionD.disconnect();
        } catch (SocketTimeoutException e3) {
            if (!this.f7875i.i()) {
                throw e3;
            }
            Log.w(org.acra.a.f7688c, "Dropped report due to timeout");
        }
    }

    protected abstract void h(OutputStream outputStream, T t);

    protected final void i(HttpURLConnection httpURLConnection, HttpSender.Method method, T t) throws IOException {
        i.f(httpURLConnection, "connection");
        i.f(method, "method");
        httpURLConnection.setRequestMethod(method.name());
        httpURLConnection.setDoOutput(true);
        System.setProperty("http.keepAlive", "false");
        httpURLConnection.connect();
        FilterOutputStream gZIPOutputStream = this.f7875i.g() ? new GZIPOutputStream(httpURLConnection.getOutputStream(), 8192) : new BufferedOutputStream(httpURLConnection.getOutputStream());
        try {
            h(gZIPOutputStream, t);
            gZIPOutputStream.flush();
            o oVar = o.f7256a;
            e.s.b.a(gZIPOutputStream, null);
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                e.s.b.a(gZIPOutputStream, th);
                throw th2;
            }
        }
    }
}
