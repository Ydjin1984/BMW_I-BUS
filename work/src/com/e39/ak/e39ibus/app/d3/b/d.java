package com.e39.ak.e39ibus.app.d3.b;

import android.hardware.usb.UsbDevice;
import android.hardware.usb.UsbDeviceConnection;
import android.hardware.usb.UsbEndpoint;
import android.hardware.usb.UsbInterface;
import android.util.Log;

/* JADX INFO: compiled from: CP2102SerialDevice.java */
/* JADX INFO: loaded from: classes.dex */
public class d extends i {
    private static final String m = "d";
    private final UsbInterface n;
    private boolean o;
    private boolean p;
    private boolean q;
    private boolean r;
    private j.b s;
    private j.c t;
    private UsbEndpoint u;
    private UsbEndpoint v;
    private b w;

    /* JADX INFO: compiled from: CP2102SerialDevice.java */
    private class b extends com.e39.ak.e39ibus.app.d3.b.a {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final long f4998e;

        private b() {
            this.f4998e = 2L;
        }

        private byte[] c() {
            synchronized (this) {
                try {
                    wait(2L);
                } catch (InterruptedException e2) {
                    e2.printStackTrace();
                }
            }
            return d.this.O();
        }

        @Override // com.e39.ak.e39ibus.app.d3.b.a
        public void a() {
            if (this.f4993b) {
                if (d.this.o && d.this.s != null) {
                    d.this.s.a(d.this.q);
                }
                if (d.this.p && d.this.t != null) {
                    d.this.t.a(d.this.r);
                }
                this.f4993b = false;
                return;
            }
            byte[] bArrC = c();
            if (d.this.o) {
                if (d.this.q != ((bArrC[0] & 16) == 16)) {
                    d dVar = d.this;
                    dVar.q = !dVar.q;
                    if (d.this.s != null) {
                        d.this.s.a(d.this.q);
                    }
                }
            }
            if (d.this.p) {
                if (d.this.r != ((bArrC[0] & 32) == 32)) {
                    d dVar2 = d.this;
                    dVar2.r = !dVar2.r;
                    if (d.this.t != null) {
                        d.this.t.a(d.this.r);
                    }
                }
            }
        }
    }

    public d(UsbDevice usbDevice, UsbDeviceConnection usbDeviceConnection, int i2) {
        super(usbDevice, usbDeviceConnection);
        this.o = false;
        this.p = false;
        this.q = true;
        this.r = true;
        this.n = usbDevice.getInterface(i2 < 0 ? 0 : i2);
    }

    private void L() {
        this.w = new b();
    }

    private short M() {
        byte[] bArr = new byte[2];
        this.f5010c.controlTransfer(193, 4, 0, this.n.getId(), bArr, 2, 0);
        return (short) ((bArr[0] & 255) | (bArr[1] << 8));
    }

    private byte[] N() {
        byte[] bArr = new byte[19];
        this.f5010c.controlTransfer(193, 16, 0, this.n.getId(), bArr, 19, 0);
        return bArr;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public byte[] O() {
        byte[] bArr = new byte[1];
        this.f5010c.controlTransfer(193, 8, 0, this.n.getId(), bArr, 1, 0);
        return bArr;
    }

    private boolean P() {
        if (!this.f5010c.claimInterface(this.n, true)) {
            Log.i(m, "Interface could not be claimed");
            return false;
        }
        Log.i(m, "Interface succesfully claimed");
        int endpointCount = this.n.getEndpointCount();
        for (int i2 = 0; i2 <= endpointCount - 1; i2++) {
            UsbEndpoint endpoint = this.n.getEndpoint(i2);
            if (endpoint.getType() == 2 && endpoint.getDirection() == 128) {
                this.u = endpoint;
            } else {
                this.v = endpoint;
            }
        }
        if (Q(0, 1, null) < 0) {
            return false;
        }
        u(9600);
        if (Q(3, 2048, null) < 0) {
            return false;
        }
        x(0);
        return Q(7, 0, null) >= 0;
    }

    private int Q(int i2, int i3, byte[] bArr) {
        return this.f5010c.controlTransfer(65, i2, i3, this.n.getId(), bArr, bArr != null ? bArr.length : 0, 0);
    }

    private void R() {
        if (this.w.isAlive()) {
            return;
        }
        this.w.start();
    }

    private void S() {
        b bVar = this.w;
        if (bVar != null) {
            bVar.b();
            this.w = null;
        }
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.j
    public void a(j.b bVar) {
        this.s = bVar;
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.j
    public void b(boolean z) {
        if (z) {
            Q(7, 257, null);
        } else {
            Q(7, 256, null);
        }
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.j
    public void c(boolean z) {
        if (z) {
            Q(7, 514, null);
        } else {
            Q(7, 512, null);
        }
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void h() {
        Q(18, 15, null);
        Q(0, 0, null);
        o();
        p();
        S();
        this.f5010c.releaseInterface(this.n);
        this.f5016i = false;
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public boolean q() {
        if (!P()) {
            this.f5016i = false;
            return false;
        }
        com.e39.ak.e39ibus.app.d3.c.b bVar = new com.e39.ak.e39ibus.app.d3.c.b();
        bVar.initialize(this.f5010c, this.u);
        s();
        t();
        L();
        A(bVar, this.v);
        this.f5015h = true;
        this.f5016i = true;
        return true;
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void u(int i2) {
        Q(30, 0, new byte[]{(byte) (i2 & 255), (byte) ((i2 >> 8) & 255), (byte) ((i2 >> 16) & 255), (byte) ((i2 >> 24) & 255)});
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void w(int i2) {
        int i3;
        short sM = (short) (M() & (-3841));
        if (i2 == 5) {
            i3 = sM | 1280;
        } else if (i2 == 6) {
            i3 = sM | 1536;
        } else if (i2 == 7) {
            i3 = sM | 1792;
        } else if (i2 != 8) {
            return;
        } else {
            i3 = sM | 2048;
        }
        Q(3, (short) i3, null);
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void x(int i2) {
        if (i2 == 0) {
            this.o = false;
            this.p = false;
            Q(19, 0, new byte[]{1, 0, 0, 0, 64, 0, 0, 0, 0, -128, 0, 0, 0, 32, 0, 0});
            return;
        }
        if (i2 == 1) {
            this.o = true;
            this.p = false;
            Q(19, 0, new byte[]{9, 0, 0, 0, 64, 0, 0, 0, 0, -128, 0, 0, 0, 32, 0, 0});
            Q(7, 514, null);
            this.q = (N()[4] & 1) == 0;
            R();
            return;
        }
        if (i2 != 2) {
            if (i2 != 3) {
                return;
            }
            Q(25, 0, new byte[]{0, 0, 0, 0, 17, 19});
            Q(19, 0, new byte[]{1, 0, 0, 0, 67, 0, 0, 0, 0, -128, 0, 0, 0, 32, 0, 0});
            return;
        }
        this.p = true;
        this.o = false;
        Q(19, 0, new byte[]{17, 0, 0, 0, 64, 0, 0, 0, 0, -128, 0, 0, 0, 32, 0, 0});
        Q(7, 257, null);
        this.r = (N()[4] & 2) == 0;
        R();
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void y(int i2) {
        int i3;
        short sM = (short) (M() & (-241));
        if (i2 == 0) {
            i3 = sM | 0;
        } else if (i2 == 1) {
            i3 = sM | 16;
        } else if (i2 == 2) {
            i3 = sM | 32;
        } else if (i2 == 3) {
            i3 = sM | 48;
        } else if (i2 != 4) {
            return;
        } else {
            i3 = sM | 64;
        }
        Q(3, (short) i3, null);
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void z(int i2) {
        int i3;
        short sM = (short) (M() & (-4));
        if (i2 == 1) {
            i3 = sM | 0;
        } else if (i2 == 2) {
            i3 = sM | 2;
        } else if (i2 != 3) {
            return;
        } else {
            i3 = sM | 1;
        }
        Q(3, (short) i3, null);
    }
}
