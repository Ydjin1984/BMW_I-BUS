package com.e39.ak.e39ibus.app.d3.b;

import android.hardware.usb.UsbDevice;
import android.hardware.usb.UsbDeviceConnection;
import android.hardware.usb.UsbEndpoint;
import android.hardware.usb.UsbInterface;
import android.util.Log;

/* JADX INFO: compiled from: PL2303SerialDevice.java */
/* JADX INFO: loaded from: classes.dex */
public class f extends i {
    private static final String m = "f";
    private final byte[] n;
    private final UsbInterface o;
    private UsbEndpoint p;
    private UsbEndpoint q;

    public f(UsbDevice usbDevice, UsbDeviceConnection usbDeviceConnection, int i2) {
        super(usbDevice, usbDeviceConnection);
        this.n = new byte[]{-128, 37, 0, 0, 0, 0, 8};
        if (i2 > 1) {
            throw new IllegalArgumentException("Multi-interface PL2303 devices not supported!");
        }
        this.o = usbDevice.getInterface(i2 < 0 ? 0 : i2);
    }

    private boolean C() {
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
        byte[] bArr = new byte[1];
        return D(192, 1, 33924, 0, bArr) >= 0 && D(64, 1, 1028, 0, null) >= 0 && D(192, 1, 33924, 0, bArr) >= 0 && D(192, 1, 33667, 0, bArr) >= 0 && D(192, 1, 33924, 0, bArr) >= 0 && D(64, 1, 1028, 1, null) >= 0 && D(192, 1, 33924, 0, bArr) >= 0 && D(192, 1, 33667, 0, bArr) >= 0 && D(64, 1, 0, 1, null) >= 0 && D(64, 1, 1, 0, null) >= 0 && D(64, 1, 2, 68, null) >= 0 && D(33, 34, 3, 0, null) >= 0 && D(33, 32, 0, 0, this.n) >= 0 && D(64, 1, 1285, 4881, null) >= 0;
    }

    private int D(int i2, int i3, int i4, int i5, byte[] bArr) {
        int iControlTransfer = this.f5010c.controlTransfer(i2, i3, i4, i5, bArr, bArr != null ? bArr.length : 0, 0);
        Log.i(m, "Control Transfer Response: " + String.valueOf(iControlTransfer));
        return iControlTransfer;
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.j
    public void a(j.b bVar) {
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.j
    public void b(boolean z) {
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.j
    public void c(boolean z) {
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void h() {
        o();
        p();
        this.f5010c.releaseInterface(this.o);
        this.f5016i = false;
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public boolean q() {
        if (!C()) {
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
        byte[] bArr = {(byte) (i2 & 255), (byte) ((i2 >> 8) & 255), (byte) ((i2 >> 16) & 255), (byte) ((i2 >> 24) & 255)};
        byte b2 = bArr[0];
        byte[] bArr2 = this.n;
        if (b2 == bArr2[0] && bArr[1] == bArr2[1] && bArr[2] == bArr2[2] && bArr[3] == bArr2[3]) {
            return;
        }
        bArr2[0] = bArr[0];
        bArr2[1] = bArr[1];
        bArr2[2] = bArr[2];
        bArr2[3] = bArr[3];
        D(33, 32, 0, 0, bArr2);
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void w(int i2) {
        if (i2 == 5) {
            byte[] bArr = this.n;
            if (bArr[6] != 5) {
                bArr[6] = 5;
                D(33, 32, 0, 0, bArr);
                return;
            }
            return;
        }
        if (i2 == 6) {
            byte[] bArr2 = this.n;
            if (bArr2[6] != 6) {
                bArr2[6] = 6;
                D(33, 32, 0, 0, bArr2);
                return;
            }
            return;
        }
        if (i2 == 7) {
            byte[] bArr3 = this.n;
            if (bArr3[6] != 7) {
                bArr3[6] = 7;
                D(33, 32, 0, 0, bArr3);
                return;
            }
            return;
        }
        if (i2 != 8) {
            return;
        }
        byte[] bArr4 = this.n;
        if (bArr4[6] != 8) {
            bArr4[6] = 8;
            D(33, 32, 0, 0, bArr4);
        }
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void x(int i2) {
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void y(int i2) {
        if (i2 == 0) {
            byte[] bArr = this.n;
            if (bArr[5] != 0) {
                bArr[5] = 0;
                D(33, 32, 0, 0, bArr);
                return;
            }
            return;
        }
        if (i2 == 1) {
            byte[] bArr2 = this.n;
            if (bArr2[5] != 1) {
                bArr2[5] = 1;
                D(33, 32, 0, 0, bArr2);
                return;
            }
            return;
        }
        if (i2 == 2) {
            byte[] bArr3 = this.n;
            if (bArr3[5] != 2) {
                bArr3[5] = 2;
                D(33, 32, 0, 0, bArr3);
                return;
            }
            return;
        }
        if (i2 == 3) {
            byte[] bArr4 = this.n;
            if (bArr4[5] != 3) {
                bArr4[5] = 3;
                D(33, 32, 0, 0, bArr4);
                return;
            }
            return;
        }
        if (i2 != 4) {
            return;
        }
        byte[] bArr5 = this.n;
        if (bArr5[5] != 4) {
            bArr5[5] = 4;
            D(33, 32, 0, 0, bArr5);
        }
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void z(int i2) {
        if (i2 == 1) {
            byte[] bArr = this.n;
            if (bArr[4] != 0) {
                bArr[4] = 0;
                D(33, 32, 0, 0, bArr);
                return;
            }
            return;
        }
        if (i2 == 2) {
            byte[] bArr2 = this.n;
            if (bArr2[4] != 2) {
                bArr2[4] = 2;
                D(33, 32, 0, 0, bArr2);
                return;
            }
            return;
        }
        if (i2 != 3) {
            return;
        }
        byte[] bArr3 = this.n;
        if (bArr3[4] != 1) {
            bArr3[4] = 1;
            D(33, 32, 0, 0, bArr3);
        }
    }
}
