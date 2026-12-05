package com.e39.ak.e39ibus.app.d3.b;

import android.hardware.usb.UsbDevice;
import android.hardware.usb.UsbDeviceConnection;
import android.hardware.usb.UsbEndpoint;
import android.hardware.usb.UsbInterface;
import android.util.Log;

/* JADX INFO: compiled from: CH34xSerialDevice.java */
/* JADX INFO: loaded from: classes.dex */
public class c extends i {
    private static final String m = "c";
    private UsbInterface n;
    private UsbEndpoint o;
    private UsbEndpoint p;
    private b q;
    private j.b r;
    private j.c s;
    private boolean t;
    private boolean u;
    private boolean v;
    private boolean w;
    private boolean x;
    private boolean y;
    private boolean z;

    /* JADX INFO: compiled from: CH34xSerialDevice.java */
    private class b extends com.e39.ak.e39ibus.app.d3.b.a {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final long f4996e;

        private b() {
            this.f4996e = 1L;
        }

        @Override // com.e39.ak.e39ibus.app.d3.b.a
        public void a() {
            if (this.f4993b) {
                if (c.this.t && c.this.r != null) {
                    c.this.r.a(c.this.x);
                }
                if (c.this.u && c.this.s != null) {
                    c.this.s.a(c.this.y);
                }
                this.f4993b = false;
                return;
            }
            if (c.this.t) {
                if (c.this.x != c()) {
                    c cVar = c.this;
                    cVar.x = !cVar.x;
                    if (c.this.r != null) {
                        c.this.r.a(c.this.x);
                    }
                }
            }
            if (c.this.u) {
                if (c.this.y != d()) {
                    c cVar2 = c.this;
                    cVar2.y = !cVar2.y;
                    if (c.this.s != null) {
                        c.this.s.a(c.this.y);
                    }
                }
            }
        }

        public boolean c() {
            synchronized (this) {
                try {
                    wait(1L);
                } catch (InterruptedException e2) {
                    e2.printStackTrace();
                }
            }
            return c.this.M();
        }

        public boolean d() {
            synchronized (this) {
                try {
                    wait(1L);
                } catch (InterruptedException e2) {
                    e2.printStackTrace();
                }
            }
            return c.this.N();
        }
    }

    public c(UsbDevice usbDevice, UsbDeviceConnection usbDeviceConnection, int i2) {
        super(usbDevice, usbDeviceConnection);
        this.v = false;
        this.w = false;
        this.x = false;
        this.y = false;
        this.z = false;
        this.t = false;
        this.u = false;
        this.n = usbDevice.getInterface(i2 < 0 ? 0 : i2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean M() {
        byte[] bArr = new byte[2];
        int iV = V(149, 1798, 0, bArr);
        if (iV == 2) {
            return (bArr[0] & 1) == 0;
        }
        Log.i(m, "Expected 2 bytes, but get " + iV);
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean N() {
        byte[] bArr = new byte[2];
        int iV = V(149, 1798, 0, bArr);
        if (iV == 2) {
            return (2 & bArr[0]) == 0;
        }
        Log.i(m, "Expected 2 bytes, but get " + iV);
        return false;
    }

    private int O(String str, int i2, int i3, int[] iArr) {
        int iV = V(i2, i3, 0, new byte[iArr.length]);
        if (iV == iArr.length) {
            return 0;
        }
        Log.i(m, "Expected " + iArr.length + " bytes, but get " + iV + " [" + str + "]");
        return -1;
    }

    private void P() {
        this.q = new b();
    }

    private int Q() {
        if (W(161, 49820, 45753, null) < 0) {
            Log.i(m, "init failed! #1");
            return -1;
        }
        if (O("init #4", 149, 1798, new int[]{159, 238}) == -1) {
            return -1;
        }
        if (W(154, 10023, 0, null) < 0) {
            Log.i(m, "init failed! #5");
            return -1;
        }
        if (W(154, 4882, 45698, null) < 0) {
            Log.i(m, "init failed! #6");
            return -1;
        }
        if (W(154, 3884, 8, null) < 0) {
            Log.i(m, "init failed! #7");
            return -1;
        }
        if (W(154, 9496, 195, null) < 0) {
            Log.i(m, "init failed! #8");
            return -1;
        }
        if (O("init #9", 149, 1798, new int[]{159, 238}) == -1) {
            return -1;
        }
        if (W(154, 10023, 0, null) >= 0) {
            return 0;
        }
        Log.i(m, "init failed! #10");
        return -1;
    }

    private boolean R() {
        if (!this.f5010c.claimInterface(this.n, true)) {
            Log.i(m, "Interface could not be claimed");
            return false;
        }
        Log.i(m, "Interface succesfully claimed");
        int endpointCount = this.n.getEndpointCount();
        for (int i2 = 0; i2 <= endpointCount - 1; i2++) {
            UsbEndpoint endpoint = this.n.getEndpoint(i2);
            if (endpoint.getType() == 2 && endpoint.getDirection() == 128) {
                this.o = endpoint;
            } else if (endpoint.getType() == 2 && endpoint.getDirection() == 0) {
                this.p = endpoint;
            }
        }
        return Q() == 0;
    }

    private int S(int i2, int i3) {
        return (W(154, 4882, i2, null) >= 0 && W(154, 3884, i3, null) >= 0 && O("set_baud_rate", 149, 1798, new int[]{159, 238}) != -1 && W(154, 10023, 0, null) >= 0) ? 0 : -1;
    }

    private int T(int i2) {
        return (O("set_flow_control", 149, 1798, new int[]{159, 238}) == -1 || W(154, 10023, i2, null) == -1) ? -1 : 0;
    }

    private int U(int i2) {
        return (W(154, 9496, i2, null) >= 0 && O("set_parity", 149, 1798, new int[]{159, 238}) != -1 && W(154, 10023, 0, null) >= 0) ? 0 : -1;
    }

    private int V(int i2, int i3, int i4, byte[] bArr) {
        return this.f5010c.controlTransfer(192, i2, i3, i4, bArr, bArr != null ? bArr.length : 0, 0);
    }

    private int W(int i2, int i3, int i4, byte[] bArr) {
        return this.f5010c.controlTransfer(64, i2, i3, i4, bArr, bArr != null ? bArr.length : 0, 0);
    }

    private void X() {
        if (this.q.isAlive()) {
            return;
        }
        this.q.start();
    }

    private void Y() {
        b bVar = this.q;
        if (bVar != null) {
            bVar.b();
            this.q = null;
        }
    }

    private int Z() {
        if (W(164, ((this.v ? 32 : 0) | (this.w ? 64 : 0)) ^ (-1), 0, null) >= 0) {
            return 0;
        }
        Log.i(m, "Failed to set handshake byte");
        return -1;
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.j
    public void a(j.b bVar) {
        this.r = bVar;
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.j
    public void b(boolean z) {
        this.v = z;
        Z();
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.j
    public void c(boolean z) {
        this.w = z;
        Z();
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void h() {
        o();
        p();
        Y();
        this.f5010c.releaseInterface(this.n);
        this.f5016i = false;
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public boolean q() {
        if (!R()) {
            this.f5016i = false;
            return false;
        }
        com.e39.ak.e39ibus.app.d3.c.b bVar = new com.e39.ak.e39ibus.app.d3.c.b();
        bVar.initialize(this.f5010c, this.o);
        s();
        t();
        P();
        A(bVar, this.p);
        this.f5015h = true;
        this.f5016i = true;
        return true;
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void u(int i2) {
        if (i2 <= 300) {
            if (S(55680, 235) == -1) {
                Log.i(m, "SetBaudRate failed!");
                return;
            }
            return;
        }
        if (i2 > 300 && i2 <= 600) {
            if (S(25729, 118) == -1) {
                Log.i(m, "SetBaudRate failed!");
                return;
            }
            return;
        }
        if (i2 > 600 && i2 <= 1200) {
            if (S(45697, 59) == -1) {
                Log.i(m, "SetBaudRate failed!");
                return;
            }
            return;
        }
        if (i2 > 1200 && i2 <= 2400) {
            if (S(55681, 30) == -1) {
                Log.i(m, "SetBaudRate failed!");
                return;
            }
            return;
        }
        if (i2 > 2400 && i2 <= 4800) {
            if (S(25730, 15) == -1) {
                Log.i(m, "SetBaudRate failed!");
                return;
            }
            return;
        }
        if (i2 > 4800 && i2 <= 9600) {
            if (S(45698, 8) == -1) {
                Log.i(m, "SetBaudRate failed!");
                return;
            }
            return;
        }
        if (i2 > 9600 && i2 <= 19200) {
            if (S(55682, 7) == -1) {
                Log.i(m, "SetBaudRate failed!");
                return;
            }
            return;
        }
        if (i2 > 19200 && i2 <= 38400) {
            if (S(25731, 7) == -1) {
                Log.i(m, "SetBaudRate failed!");
                return;
            }
            return;
        }
        if (i2 > 38400 && i2 <= 57600) {
            if (S(39043, 7) == -1) {
                Log.i(m, "SetBaudRate failed!");
                return;
            }
            return;
        }
        if (i2 > 57600 && i2 <= 115200) {
            if (S(52355, 7) == -1) {
                Log.i(m, "SetBaudRate failed!");
                return;
            }
            return;
        }
        if (i2 > 115200 && i2 <= 230400) {
            if (S(59011, 7) == -1) {
                Log.i(m, "SetBaudRate failed!");
            }
        } else if (i2 > 230400 && i2 <= 460800) {
            if (S(62339, 7) == -1) {
                Log.i(m, "SetBaudRate failed!");
            }
        } else {
            if (i2 <= 460800 || i2 > 921600 || S(62343, 7) != -1) {
                return;
            }
            Log.i(m, "SetBaudRate failed!");
        }
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void w(int i2) {
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void x(int i2) {
        if (i2 == 0) {
            this.t = false;
            this.u = false;
            T(0);
        } else {
            if (i2 == 1) {
                this.t = true;
                this.u = false;
                T(257);
                this.x = M();
                X();
                return;
            }
            if (i2 != 2) {
                return;
            }
            this.t = false;
            this.u = true;
            T(514);
            this.y = N();
            X();
        }
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void y(int i2) {
        if (i2 == 0) {
            U(195);
            return;
        }
        if (i2 == 1) {
            U(203);
            return;
        }
        if (i2 == 2) {
            U(219);
        } else if (i2 == 3) {
            U(235);
        } else {
            if (i2 != 4) {
                return;
            }
            U(251);
        }
    }

    @Override // com.e39.ak.e39ibus.app.d3.b.i
    public void z(int i2) {
    }
}
