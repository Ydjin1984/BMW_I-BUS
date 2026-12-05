package com.e39.ak.e39ibus.app.d3.b;

import android.util.Log;

/* JADX INFO: compiled from: UsbSerialDebugger.java */
/* JADX INFO: loaded from: classes.dex */
public class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f5007a = "h";

    public static void a(byte[] bArr, boolean z) {
        if (!z) {
            Log.i(f5007a, "Data obtained from write buffer: " + new String(bArr));
            return;
        }
        String str = f5007a;
        Log.i(str, "Data obtained from write buffer: " + new String(bArr));
        Log.i(str, "Raw data from write buffer: " + com.e39.ak.e39ibus.app.d3.c.a.a(bArr));
        Log.i(str, "Number of bytes obtained from write buffer: " + bArr.length);
    }

    public static void b(byte[] bArr, boolean z) {
        if (!z) {
            Log.i(f5007a, "Data obtained pushed to write buffer: " + new String(bArr));
            return;
        }
        String str = f5007a;
        Log.i(str, "Data obtained pushed to write buffer: " + new String(bArr));
        Log.i(str, "Raw data pushed to write buffer: " + com.e39.ak.e39ibus.app.d3.c.a.a(bArr));
        Log.i(str, "Number of bytes pushed from write buffer: " + bArr.length);
    }

    public static void c(byte[] bArr, boolean z) {
        if (!z) {
            Log.i(f5007a, "Data obtained from Read buffer: " + new String(bArr));
            return;
        }
        String str = f5007a;
        Log.i(str, "Data obtained from Read buffer: " + new String(bArr));
        Log.i(str, "Raw data from Read buffer: " + com.e39.ak.e39ibus.app.d3.c.a.a(bArr));
        Log.i(str, "Number of bytes obtained from Read buffer: " + bArr.length);
    }
}
