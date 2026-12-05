package com.e39.ak.e39ibus.app.d3.b;

import android.content.Context;
import android.content.Intent;
import android.hardware.usb.UsbDevice;
import android.hardware.usb.UsbDeviceConnection;
import android.hardware.usb.UsbEndpoint;
import android.hardware.usb.UsbInterface;
import android.hardware.usb.UsbRequest;
import android.os.Build;
import android.util.Log;

/* JADX INFO: compiled from: UsbSerialDevice.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class i implements j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static final boolean f5008a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected final UsbDevice f5009b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected UsbDeviceConnection f5010c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected c f5012e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected d f5013f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected b f5014g;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected boolean f5016i;
    private Context l;
    private String j = "";
    private int k = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected boolean f5015h = true;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected g f5011d = new g(f5008a);

    /* JADX INFO: compiled from: UsbSerialDevice.java */
    protected class b extends com.e39.ak.e39ibus.app.d3.b.a {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final i f5017e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private j.g f5018f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private UsbEndpoint f5019g;

        public b(i iVar) {
            this.f5017e = iVar;
        }

        private void c(byte[] bArr) {
            j.g gVar = this.f5018f;
            if (gVar != null) {
                gVar.a(bArr);
            }
        }

        @Override // com.e39.ak.e39ibus.app.d3.b.a
        public void a() {
            UsbEndpoint usbEndpoint = this.f5019g;
            int iBulkTransfer = 0;
            if (usbEndpoint != null) {
                i iVar = i.this;
                iBulkTransfer = iVar.f5010c.bulkTransfer(usbEndpoint, iVar.f5011d.c(), 16384, 0);
            }
            if (iBulkTransfer > 0) {
                byte[] bArrE = i.this.f5011d.e(iBulkTransfer);
                if (!i.this.l()) {
                    c(bArrE);
                    return;
                }
                ((e) this.f5017e).q.a(bArrE);
                if (bArrE.length > 2) {
                    c(e.Q(bArrE));
                }
            }
        }

        public void d(j.g gVar) {
            this.f5018f = gVar;
        }

        public void e(UsbEndpoint usbEndpoint) {
            this.f5019g = usbEndpoint;
        }
    }

    /* JADX INFO: compiled from: UsbSerialDevice.java */
    protected class c extends com.e39.ak.e39ibus.app.d3.b.a {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private final i f5021e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        private j.g f5022f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        private UsbRequest f5023g;

        public c(i iVar) {
            this.f5021e = iVar;
        }

        private void d(byte[] bArr) {
            j.g gVar = this.f5022f;
            if (gVar != null) {
                gVar.a(bArr);
            }
        }

        @Override // com.e39.ak.e39ibus.app.d3.b.a
        public void a() {
            UsbRequest usbRequestRequestWait = i.this.f5010c.requestWait();
            if (usbRequestRequestWait != null && usbRequestRequestWait.getEndpoint().getType() == 2 && usbRequestRequestWait.getEndpoint().getDirection() == 128) {
                byte[] bArrD = i.this.f5011d.d();
                if (i.this.l()) {
                    ((e) this.f5021e).q.a(bArrD);
                    i.this.f5011d.b();
                    if (bArrD.length > 2) {
                        d(e.Q(bArrD));
                    }
                } else {
                    i.this.f5011d.b();
                    d(bArrD);
                }
                this.f5023g.queue(i.this.f5011d.f(), 16384);
            }
        }

        public UsbRequest c() {
            return this.f5023g;
        }

        public void e(j.g gVar) {
            this.f5022f = gVar;
        }

        public void f(UsbRequest usbRequest) {
            this.f5023g = usbRequest;
        }
    }

    /* JADX INFO: compiled from: UsbSerialDevice.java */
    private class d extends com.e39.ak.e39ibus.app.d3.b.a {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private UsbEndpoint f5025e;

        private d() {
        }

        @Override // com.e39.ak.e39ibus.app.d3.b.a
        public void a() {
            byte[] bArrG = i.this.f5011d.g();
            if (bArrG.length > 0) {
                int iBulkTransfer = i.this.f5010c.bulkTransfer(this.f5025e, bArrG, bArrG.length, 0);
                if (iBulkTransfer == -1 && i.this.k == -1) {
                    Log.w("UsbSerialDevice", "connection lost, try reconnect");
                    if (i.this.l != null) {
                        Intent intent = new Intent("com.e39.ak.e39ibus.app.usbservice.FIND_DEVICE");
                        intent.putExtra("reconnect", true);
                        i.this.l.sendBroadcast(intent);
                    }
                }
                i.this.k = iBulkTransfer;
            }
        }

        public void c(UsbEndpoint usbEndpoint) {
            this.f5025e = usbEndpoint;
        }
    }

    static {
        f5008a = Build.VERSION.SDK_INT > 17;
    }

    public i(UsbDevice usbDevice, UsbDeviceConnection usbDeviceConnection) {
        this.f5009b = usbDevice;
        this.f5010c = usbDeviceConnection;
    }

    public static i i(UsbDevice usbDevice, UsbDeviceConnection usbDeviceConnection) {
        return j(usbDevice, usbDeviceConnection, -1);
    }

    public static i j(UsbDevice usbDevice, UsbDeviceConnection usbDeviceConnection, int i2) {
        try {
            int vendorId = usbDevice.getVendorId();
            int productId = usbDevice.getProductId();
            if (com.e39.ak.e39ibus.app.d3.a.c.a(vendorId, productId)) {
                return new e(usbDevice, usbDeviceConnection, i2);
            }
            if (com.e39.ak.e39ibus.app.d3.a.b.a(vendorId, productId)) {
                return new com.e39.ak.e39ibus.app.d3.b.d(usbDevice, usbDeviceConnection, i2);
            }
            if (com.e39.ak.e39ibus.app.d3.a.d.a(vendorId, productId)) {
                return new f(usbDevice, usbDeviceConnection, i2);
            }
            if (com.e39.ak.e39ibus.app.d3.a.a.a(vendorId, productId)) {
                return new com.e39.ak.e39ibus.app.d3.b.c(usbDevice, usbDeviceConnection, i2);
            }
            if (k(usbDevice)) {
                return new com.e39.ak.e39ibus.app.d3.b.b(usbDevice, usbDeviceConnection, i2);
            }
            return null;
        } catch (Exception unused) {
        }
    }

    public static boolean k(UsbDevice usbDevice) {
        int interfaceCount = usbDevice.getInterfaceCount();
        for (int i2 = 0; i2 <= interfaceCount - 1; i2++) {
            UsbInterface usbInterface = usbDevice.getInterface(i2);
            Log.i("usbInterface", usbInterface.getInterfaceClass() + "");
            if (usbInterface.getInterfaceClass() == 10) {
                Log.i("usbInterface", "isCDC");
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean l() {
        return this instanceof e;
    }

    public static boolean n(UsbDevice usbDevice) {
        int vendorId = usbDevice.getVendorId();
        int productId = usbDevice.getProductId();
        return com.e39.ak.e39ibus.app.d3.a.c.a(vendorId, productId) || com.e39.ak.e39ibus.app.d3.a.b.a(vendorId, productId) || com.e39.ak.e39ibus.app.d3.a.d.a(vendorId, productId) || com.e39.ak.e39ibus.app.d3.a.a.a(vendorId, productId) || k(usbDevice);
    }

    protected void A(UsbRequest usbRequest, UsbEndpoint usbEndpoint) {
        this.f5013f.c(usbEndpoint);
        if (f5008a) {
            this.f5012e.f(usbRequest);
        } else {
            this.f5014g.e(usbRequest.getEndpoint());
        }
    }

    public void B(byte[] bArr) {
        if (this.f5015h) {
            this.f5011d.h(bArr);
        }
    }

    public abstract void h();

    public boolean m() {
        return this.f5016i;
    }

    protected void o() {
        b bVar;
        c cVar;
        boolean z = f5008a;
        if (z && (cVar = this.f5012e) != null) {
            cVar.b();
            this.f5012e = null;
        } else {
            if (z || (bVar = this.f5014g) == null) {
                return;
            }
            bVar.b();
            this.f5014g = null;
        }
    }

    protected void p() {
        d dVar = this.f5013f;
        if (dVar != null) {
            dVar.b();
            this.f5013f = null;
        }
    }

    public abstract boolean q();

    public int r(j.g gVar) {
        if (!this.f5015h) {
            return -1;
        }
        if (!f5008a) {
            this.f5014g.d(gVar);
            return 0;
        }
        c cVar = this.f5012e;
        if (cVar == null) {
            return 0;
        }
        cVar.e(gVar);
        this.f5012e.c().queue(this.f5011d.f(), 16384);
        return 0;
    }

    protected void s() {
        boolean z = f5008a;
        if (z && this.f5012e == null) {
            c cVar = new c(this);
            this.f5012e = cVar;
            cVar.start();
            while (!this.f5012e.isAlive()) {
            }
            return;
        }
        if (z || this.f5014g != null) {
            return;
        }
        b bVar = new b(this);
        this.f5014g = bVar;
        bVar.start();
        while (!this.f5014g.isAlive()) {
        }
    }

    protected void t() {
        if (this.f5013f == null) {
            d dVar = new d();
            this.f5013f = dVar;
            dVar.start();
            while (!this.f5013f.isAlive()) {
            }
        }
    }

    public abstract void u(int i2);

    public void v(Context context) {
        this.l = context;
    }

    public abstract void w(int i2);

    public abstract void x(int i2);

    public abstract void y(int i2);

    public abstract void z(int i2);
}
