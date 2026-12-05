package com.e39.ak.e39ibus.app.d3.b;

import java.io.EOFException;
import java.nio.ByteBuffer;
import java.util.Arrays;

/* JADX INFO: compiled from: SerialBuffer.java */
/* JADX INFO: loaded from: classes.dex */
public class g {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private ByteBuffer f5002b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private byte[] f5003c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f5004d = false;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final a f5001a = new a();

    /* JADX INFO: compiled from: SerialBuffer.java */
    private class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final h.c f5005a = new h.c();

        a() {
        }

        /* JADX WARN: Code duplicated, block: B:12:0x0028 A[Catch: all -> 0x004c, TRY_LEAVE, TryCatch #2 {, blocks: (B:3:0x0001, B:6:0x000d, B:10:0x001c, B:12:0x0028, B:15:0x0035, B:17:0x003d, B:14:0x002f, B:21:0x0044, B:9:0x0012), top: B:31:0x0001, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:17:0x003d A[Catch: all -> 0x004c, TRY_LEAVE, TryCatch #2 {, blocks: (B:3:0x0001, B:6:0x000d, B:10:0x001c, B:12:0x0028, B:15:0x0035, B:17:0x003d, B:14:0x002f, B:21:0x0044, B:9:0x0012), top: B:31:0x0001, inners: #0, #1 }] */
        /* JADX WARN: Code duplicated, block: B:27:0x002f A[EXC_TOP_SPLITTER, SYNTHETIC] */
        synchronized byte[] a() {
            byte[] bArrD;
            if (this.f5005a.f() == 0) {
                try {
                    wait();
                } catch (InterruptedException e2) {
                    e2.printStackTrace();
                    Thread.currentThread().interrupt();
                }
                if (this.f5005a.f() <= 16384) {
                    bArrD = this.f5005a.c();
                } else {
                    try {
                        bArrD = this.f5005a.d(16384L);
                    } catch (EOFException e3) {
                        e3.printStackTrace();
                        return new byte[0];
                    }
                }
                if (g.this.f5004d) {
                    h.a(bArrD, true);
                }
            } else {
                if (this.f5005a.f() <= 16384) {
                    bArrD = this.f5005a.c();
                } else {
                    bArrD = this.f5005a.d(16384L);
                }
                if (g.this.f5004d) {
                    h.a(bArrD, true);
                }
            }
            throw th;
            return bArrD;
        }

        synchronized void b(byte[] bArr) {
            if (bArr != null) {
                if (bArr.length != 0) {
                    if (g.this.f5004d) {
                        h.b(bArr, true);
                    }
                    this.f5005a.j(bArr);
                    notify();
                }
            }
        }
    }

    public g(boolean z) {
        if (z) {
            this.f5002b = ByteBuffer.allocate(16384);
        } else {
            this.f5003c = new byte[16384];
        }
    }

    public void b() {
        synchronized (this) {
            this.f5002b.clear();
        }
    }

    public byte[] c() {
        return this.f5003c;
    }

    public byte[] d() {
        byte[] bArr;
        synchronized (this) {
            int iPosition = this.f5002b.position();
            bArr = new byte[iPosition];
            this.f5002b.position(0);
            this.f5002b.get(bArr, 0, iPosition);
            if (this.f5004d) {
                h.c(bArr, true);
            }
        }
        return bArr;
    }

    public byte[] e(int i2) {
        return Arrays.copyOfRange(this.f5003c, 0, i2);
    }

    public ByteBuffer f() {
        ByteBuffer byteBuffer;
        synchronized (this) {
            byteBuffer = this.f5002b;
        }
        return byteBuffer;
    }

    public byte[] g() {
        return this.f5001a.a();
    }

    public void h(byte[] bArr) {
        this.f5001a.b(bArr);
    }
}
