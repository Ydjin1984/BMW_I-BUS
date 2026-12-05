package com.e39.ak.e39ibus.app.d3.b;

import android.hardware.usb.UsbDevice;
import android.hardware.usb.UsbDeviceConnection;
import android.hardware.usb.UsbEndpoint;
import android.hardware.usb.UsbInterface;
import android.os.Build;
import android.util.Log;
import java.util.Arrays;

/* JADX INFO: compiled from: FTDISerialDevice.java */
/* JADX INFO: loaded from: classes.dex */
public class e extends i {
    private static final String m = "e";
    private static final byte[] n = new byte[0];
    private static final byte[] o = new byte[2];
    private UsbEndpoint A;
    private j.f B;
    private j.d C;
    private j.e D;
    private j.a E;
    private final UsbInterface p;
    public a q;
    private int r;
    private boolean s;
    private boolean t;
    private boolean u;
    private boolean v;
    private boolean w;
    private j.b x;
    private j.c y;
    private UsbEndpoint z;

    /* JADX INFO: compiled from: FTDISerialDevice.java */
    public class a {
        public a() {
        }

        public void a(byte[] bArr) {
            if (bArr.length == 0) {
                return;
            }
            boolean z = (bArr[0] & 16) == 16;
            boolean z2 = (bArr[0] & 32) == 32;
            if (e.this.w) {
                e.this.u = z;
                e.this.v = z2;
                if (e.this.s && e.this.x != null) {
                    e.this.x.a(e.this.u);
                }
                if (e.this.t && e.this.y != null) {
                    e.this.y.a(e.this.v);
                }
                e.this.w = false;
                return;
            }
            if (e.this.s && z != e.this.u && e.this.x != null) {
                e eVar = e.this;
                eVar.u = !eVar.u;
                e.this.x.a(e.this.u);
            }
            if (e.this.t && z2 != e.this.v && e.this.y != null) {
                e eVar2 = e.this;
                eVar2.v = !eVar2.v;
                e.this.y.a(e.this.v);
            }
            if (e.this.B != null && (bArr[1] & 4) == 4) {
                e.this.B.a();
            }
            if (e.this.C != null && (bArr[1] & 8) == 8) {
                e.this.C.a();
            }
            if (e.this.D != null && (bArr[1] & 2) == 2) {
                e.this.D.a();
            }
            if (e.this.E == null || (bArr[1] & 16) != 16) {
                return;
            }
            e.this.E.a();
        }
    }

    public e(UsbDevice usbDevice, UsbDeviceConnection usbDeviceConnection, int i2) {
        super(usbDevice, usbDeviceConnection);
        this.r = 0;
        this.q = new a();
        this.s = false;
        this.t = false;
        this.u = true;
        this.v = true;
        this.w = true;
        this.p = usbDevice.getInterface(i2 < 0 ? 0 : i2);
    }

    static byte[] Q(byte[] bArr) {
        int length = bArr.length;
        int i2 = 64;
        if (length <= 64) {
            return length == 2 ? n : Arrays.copyOfRange(bArr, 2, length);
        }
        int i3 = 1;
        while (i2 < length) {
            i3++;
            i2 = i3 * 64;
        }
        byte[] bArr2 = new byte[length - (i3 * 2)];
        R(bArr, bArr2);
        return bArr2;
    }

    private static void R(byte[] bArr, byte[] bArr2) {
        int i2 = 0;
        int i3 = 2;
        while (i3 - 2 <= bArr.length - 64) {
            System.arraycopy(bArr, i3, bArr2, i2, 62);
            i3 += 64;
            i2 += 62;
        }
        int length = (bArr.length - i3) + 2;
        if (length > 0) {
            System.arraycopy(bArr, i3, bArr2, i2, length - 2);
        }
    }

    private short[] S(int i2) {
        int i3;
        int i4;
        int i5;
        short[] sArr = new short[2];
        byte[] bArr = {0, 3, 2, 4, 1, 5, 6, 7};
        byte[] bArr2 = {0, 1, 0, 1, 0, -1, 2, 1, 0, -1, -2, -3, 4, 3, 2, 1};
        short sT = T();
        if (sT == -1) {
            return null;
        }
        boolean z = sT == 512 && U() == 0;
        boolean z2 = sT == 1280 || sT == 1792 || sT == 2048 || sT == 2304 || sT == 4096;
        boolean z3 = sT == 1792 || sT == 2048 || sT == 2304;
        if (i2 < 1200 || !z3) {
            i3 = 3000000;
            i4 = 0;
        } else {
            i3 = 12000000;
            i4 = 131072;
        }
        if (i2 < (i3 >> 14) || i2 > i3) {
            return null;
        }
        int i6 = (i3 << 4) / i2;
        int i7 = i6 & 15;
        if (i7 == 1) {
            i5 = i6 & (-8);
        } else {
            i5 = z ? bArr2[i7] + i6 : i6 + 1;
        }
        int i8 = i5 >> 1;
        if (!V((i3 << 3) / i8, i2)) {
            return null;
        }
        int i9 = i8 & 7;
        int i10 = i8 >> 3;
        if (i10 == 1) {
            if (i9 == 0) {
                i10 = 0;
            } else {
                i9 = 0;
            }
        }
        int i11 = (bArr[i9] << 14) | i4 | i10;
        sArr[0] = (short) i11;
        sArr[1] = (short) (i11 >> 16);
        if (z2) {
            sArr[1] = (short) (sArr[1] << 8);
        }
        return sArr;
    }

    private short T() {
        if (Build.VERSION.SDK_INT < 13) {
            return (short) -1;
        }
        byte[] rawDescriptors = this.f5010c.getRawDescriptors();
        return (short) ((rawDescriptors[12] << 8) + rawDescriptors[13]);
    }

    private byte U() {
        if (Build.VERSION.SDK_INT >= 13) {
            return this.f5010c.getRawDescriptors()[16];
        }
        return (byte) -1;
    }

    private boolean V(long j, long j2) {
        long j3 = j2 * 100;
        return j >= j3 / 103 && j <= j3 / 97;
    }

    private boolean W() {
        if (!this.f5010c.claimInterface(this.p, true)) {
            Log.i(m, "Interface could not be claimed");
            return false;
        }
        Log.i(m, "Interface succesfully claimed");
        int endpointCount = this.p.getEndpointCount();
        for (int i2 = 0; i2 <= endpointCount - 1; i2++) {
            UsbEndpoint endpoint = this.p.getEndpoint(i2);
            if (endpoint.getType() == 2 && endpoint.getDirection() == 128) {
                this.z = endpoint;
            } else {
                this.A = endpoint;
            }
        }
        this.w = true;
        if (X(0, 0, 0) < 0 || X(4, 8, 0) < 0) {
            return false;
        }
        this.r = 8;
        if (X(1, 257, 0) < 0 || X(1, 514, 0) < 0 || X(2, 0, 0) < 0 || X(3, 16696, 0) < 0) {
            return false;
        }
        this.s = false;
        this.t = false;
        return true;
    }

    private int X(int i2, int i3, int i4) {
        int iControlTransfer = this.f5010c.controlTransfer(64, i2, i3, this.p.getId() + 1 + i4, null, 0, 0);
        Log.i(m, "Control Transfer Response: " + String.valueOf(iControlTransfer));
        return iControlTransfer;
    }

    private void Y(short[] sArr) {
        this.f5010c.controlTransfer(64, 3, sArr[0], sArr[1], null, 0, 0);
    }

    /* JADX WARN: Code duplicated, block: B:25:0x003c  */
    private void Z(int i2) {
        int i3 = 32771;
        if (i2 >= 0 && i2 <= 300) {
            i3 = 10000;
        } else if (i2 > 300 && i2 <= 600) {
            i3 = 5000;
        } else if (i2 > 600 && i2 <= 1200) {
            i3 = 2500;
        } else if (i2 > 1200 && i2 <= 2400) {
            i3 = 1250;
        } else if (i2 > 2400 && i2 <= 4800) {
            i3 = 625;
        } else if (i2 > 4800 && i2 <= 9600) {
            i3 = 16696;
        } else if (i2 > 9600 && i2 <= 19200) {
            i3 = 32924;
        } else if (i2 > 19200 && i2 <= 38400) {
            i3 = 49230;
        } else if (i2 > 19200 && i2 <= 57600) {
            i3 = 52;
        } else if (i2 > 57600 && i2 <= 115200) {
            i3 = 26;
        } else if (i2 > 115200 && i2 <= 230400) {
            i3 = 13;
        } else if (i2 > 230400 && i2 <= 460800) {
            i3 = 16390;
        } else if ((i2 <= 460800 || i2 > 921600) && i2 <= 921600) {
            i3 = 16696;
        }
        X(3, i3, 0);
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.j
    public void a(j.b bVar) {
        this.x = bVar;
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.j
    public void b(boolean z) {
        if (z) {
            X(1, 257, 0);
        } else {
            X(1, 256, 0);
        }
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.j
    public void c(boolean z) {
        if (z) {
            X(1, 514, 0);
        } else {
            X(1, 512, 0);
        }
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void h() {
        X(1, 256, 0);
        X(1, 512, 0);
        this.r = 0;
        o();
        p();
        this.f5010c.releaseInterface(this.p);
        this.f5016i = false;
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public boolean q() {
        if (!W()) {
            this.f5016i = false;
            return false;
        }
        com.e39.ak.e39ibus.app.d3.c.b bVar = new com.e39.ak.e39ibus.app.d3.c.b();
        bVar.initialize(this.f5010c, this.z);
        s();
        t();
        A(bVar, this.A);
        this.f5015h = true;
        this.f5016i = true;
        return true;
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void u(int i2) {
        short[] sArrS = S(i2);
        if (sArrS != null) {
            Y(sArrS);
        } else {
            Z(i2);
        }
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void w(int i2) {
        if (i2 == 5) {
            int i3 = this.r | 1;
            this.r = i3;
            int i4 = i3 & (-3);
            this.r = i4;
            int i5 = i4 | 4;
            this.r = i5;
            int i6 = i5 & (-9);
            this.r = i6;
            X(4, i6, 0);
            return;
        }
        if (i2 == 6) {
            int i7 = this.r & (-2);
            this.r = i7;
            int i8 = i7 | 2;
            this.r = i8;
            int i9 = i8 | 4;
            this.r = i9;
            int i10 = i9 & (-9);
            this.r = i10;
            X(4, i10, 0);
            return;
        }
        if (i2 == 7) {
            int i11 = this.r | 1;
            this.r = i11;
            int i12 = i11 | 2;
            this.r = i12;
            int i13 = i12 | 4;
            this.r = i13;
            int i14 = i13 & (-9);
            this.r = i14;
            X(4, i14, 0);
            return;
        }
        if (i2 != 8) {
            int i15 = this.r & (-2);
            this.r = i15;
            int i16 = i15 & (-3);
            this.r = i16;
            int i17 = i16 & (-5);
            this.r = i17;
            int i18 = i17 | 8;
            this.r = i18;
            X(4, i18, 0);
            return;
        }
        int i19 = this.r & (-2);
        this.r = i19;
        int i20 = i19 & (-3);
        this.r = i20;
        int i21 = i20 & (-5);
        this.r = i21;
        int i22 = i21 | 8;
        this.r = i22;
        X(4, i22, 0);
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void x(int i2) {
        if (i2 == 0) {
            X(2, 0, 0);
            this.s = false;
            this.t = false;
        } else if (i2 == 1) {
            this.s = true;
            this.t = false;
            X(2, 0, 1);
        } else if (i2 == 2) {
            this.t = true;
            this.s = false;
            X(2, 0, 2);
        } else if (i2 != 3) {
            X(2, 0, 0);
        } else {
            X(2, 4881, 4);
        }
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void y(int i2) {
        if (i2 == 0) {
            int i3 = this.r & (-257);
            this.r = i3;
            int i4 = i3 & (-513);
            this.r = i4;
            int i5 = i4 & (-1025);
            this.r = i5;
            X(4, i5, 0);
            return;
        }
        if (i2 == 1) {
            int i6 = this.r | 256;
            this.r = i6;
            int i7 = i6 & (-513);
            this.r = i7;
            int i8 = i7 & (-1025);
            this.r = i8;
            X(4, i8, 0);
            return;
        }
        if (i2 == 2) {
            int i9 = this.r & (-257);
            this.r = i9;
            int i10 = i9 | 512;
            this.r = i10;
            int i11 = i10 & (-1025);
            this.r = i11;
            X(4, i11, 0);
            return;
        }
        if (i2 == 3) {
            int i12 = this.r | 256;
            this.r = i12;
            int i13 = i12 | 512;
            this.r = i13;
            int i14 = i13 & (-1025);
            this.r = i14;
            X(4, i14, 0);
            return;
        }
        if (i2 != 4) {
            int i15 = this.r & (-257);
            this.r = i15;
            int i16 = i15 & (-513);
            this.r = i16;
            int i17 = i16 & (-1025);
            this.r = i17;
            X(4, i17, 0);
            return;
        }
        int i18 = this.r & (-257);
        this.r = i18;
        int i19 = i18 & (-513);
        this.r = i19;
        int i20 = i19 | 1024;
        this.r = i20;
        X(4, i20, 0);
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void z(int i2) {
        if (i2 == 1) {
            int i3 = this.r & (-2049);
            this.r = i3;
            int i4 = i3 & (-4097);
            this.r = i4;
            int i5 = i4 & (-8193);
            this.r = i5;
            X(4, i5, 0);
            return;
        }
        if (i2 == 2) {
            int i6 = this.r & (-2049);
            this.r = i6;
            int i7 = i6 | 4096;
            this.r = i7;
            int i8 = i7 & (-8193);
            this.r = i8;
            X(4, i8, 0);
            return;
        }
        if (i2 != 3) {
            int i9 = this.r & (-2049);
            this.r = i9;
            int i10 = i9 & (-4097);
            this.r = i10;
            int i11 = i10 & (-8193);
            this.r = i11;
            X(4, i11, 0);
            return;
        }
        int i12 = this.r | 2048;
        this.r = i12;
        int i13 = i12 & (-4097);
        this.r = i13;
        int i14 = i13 & (-8193);
        this.r = i14;
        X(4, i14, 0);
    }
}
