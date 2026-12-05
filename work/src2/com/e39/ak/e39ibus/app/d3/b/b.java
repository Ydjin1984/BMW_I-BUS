package com.e39.ak.e39ibus.app.d3.b;

import android.hardware.usb.UsbDevice;
import android.hardware.usb.UsbDeviceConnection;
import android.hardware.usb.UsbEndpoint;
import android.hardware.usb.UsbInterface;
import android.util.Log;

/* JADX INFO: compiled from: CDCSerialDevice.java */
/* JADX INFO: loaded from: classes.dex */
public class b extends i {
    private static final String m = "b";
    private static final byte[] n = {0, -62, 1, 0, 0, 0, 8};
    private final UsbInterface o;
    private UsbEndpoint p;
    private UsbEndpoint q;
    private int r;
    private int s;

    public b(UsbDevice usbDevice, UsbDeviceConnection usbDeviceConnection, int i2) {
        super(usbDevice, usbDeviceConnection);
        this.r = 0;
        this.s = 3;
        this.o = usbDevice.getInterface(i2 < 0 ? C(usbDevice) : i2);
    }

    private static int C(UsbDevice usbDevice) {
        int interfaceCount = usbDevice.getInterfaceCount();
        for (int i2 = 0; i2 < interfaceCount; i2++) {
            if (usbDevice.getInterface(i2).getInterfaceClass() == 10) {
                return i2;
            }
        }
        Log.i(m, "There is no CDC class interface");
        return -1;
    }

    private byte[] F() {
        byte[] bArr = new byte[7];
        int iControlTransfer = this.f5010c.controlTransfer(161, 33, 0, 0, bArr, 7, 0);
        Log.i(m, "Control Transfer Response: " + String.valueOf(iControlTransfer));
        return bArr;
    }

    private boolean G() {
        if (!this.f5010c.claimInterface(this.o, true)) {
            Log.i(m, "Interface could not be claimed");
            return false;
        }
        Log.i(m, "Interface succesfully claimed");
        int endpointCount = this.o.getEndpointCount();
        for (int i2 = 0; i2 <= endpointCount - 1; i2++) {
            UsbEndpoint endpoint = this.o.getEndpoint(i2);
            if (endpoint.getType() == 2 && endpoint.getDirection() == 128) {
                this.p = endpoint;
            } else if (endpoint.getType() == 2 && endpoint.getDirection() == 0) {
                this.q = endpoint;
            }
        }
        if (this.q == null || this.p == null) {
            Log.i(m, "Interface does not have an IN or OUT interface");
            return false;
        }
        H(32, 0, E());
        H(34, 3, null);
        return true;
    }

    private int H(int i2, int i3, byte[] bArr) {
        int iControlTransfer = this.f5010c.controlTransfer(33, i2, i3, 0, bArr, bArr != null ? bArr.length : 0, 0);
        Log.i(m, "Control Transfer Response: " + String.valueOf(iControlTransfer));
        return iControlTransfer;
    }

    public int D() {
        return this.r;
    }

    protected byte[] E() {
        int iD = D();
        if (iD <= 0) {
            return n;
        }
        byte[] bArr = (byte[]) n.clone();
        for (int i2 = 0; i2 < 4; i2++) {
            bArr[i2] = (byte) ((iD >> (i2 * 8)) & 255);
        }
        return bArr;
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.j
    public void a(j.b bVar) {
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.j
    public void b(boolean z) {
        if (z) {
            this.s |= 1;
        } else {
            this.s &= -2;
        }
        H(34, this.s, null);
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.j
    public void c(boolean z) {
        if (z) {
            this.s |= 2;
        } else {
            this.s &= -3;
        }
        H(34, this.s, null);
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void h() {
        H(34, 0, null);
        o();
        p();
        this.f5010c.releaseInterface(this.o);
        this.f5010c.close();
        this.f5016i = false;
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public boolean q() {
        if (!G()) {
            this.f5016i = false;
            return false;
        }
        com.e39.ak.e39ibus.app.d3.c.b bVar = new com.e39.ak.e39ibus.app.d3.c.b();
        bVar.initialize(this.f5010c, this.p);
        s();
        t();
        A(bVar, this.q);
        this.f5015h = true;
        this.f5016i = true;
        return true;
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void u(int i2) {
        byte[] bArrF = F();
        bArrF[0] = (byte) (i2 & 255);
        bArrF[1] = (byte) ((i2 >> 8) & 255);
        bArrF[2] = (byte) ((i2 >> 16) & 255);
        bArrF[3] = (byte) ((i2 >> 24) & 255);
        H(32, 0, bArrF);
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void w(int i2) {
        byte[] bArrF = F();
        if (i2 == 5) {
            bArrF[6] = 5;
        } else if (i2 == 6) {
            bArrF[6] = 6;
        } else if (i2 == 7) {
            bArrF[6] = 7;
        } else if (i2 != 8) {
            return;
        } else {
            bArrF[6] = 8;
        }
        H(32, 0, bArrF);
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void x(int i2) {
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void y(int i2) {
        byte[] bArrF = F();
        if (i2 == 0) {
            bArrF[5] = 0;
        } else if (i2 == 1) {
            bArrF[5] = 1;
        } else if (i2 == 2) {
            bArrF[5] = 2;
        } else if (i2 == 3) {
            bArrF[5] = 3;
        } else if (i2 != 4) {
            return;
        } else {
            bArrF[5] = 4;
        }
        H(32, 0, bArrF);
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void z(int i2) {
        byte[] bArrF = F();
        if (i2 == 1) {
            bArrF[4] = 0;
        } else if (i2 == 2) {
            bArrF[4] = 2;
        } else if (i2 != 3) {
            return;
        } else {
            bArrF[4] = 1;
        }
        H(32, 0, bArrF);
    }
}
