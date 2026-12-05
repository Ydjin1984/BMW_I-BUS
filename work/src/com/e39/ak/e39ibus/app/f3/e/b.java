package com.e39.ak.e39ibus.app.f3.e;

import android.annotation.SuppressLint;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.graphics.SurfaceTexture;
import android.hardware.Camera;
import android.media.CamcorderProfile;
import android.media.CameraProfile;
import android.os.Handler;
import java.io.IOException;
import java.util.List;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;

/* JADX INFO: compiled from: CameraManager.java */
/* JADX INFO: loaded from: classes.dex */
public class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    Camera.CameraInfo f5118a;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private com.e39.ak.e39ibus.app.f3.e.a f5125h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private Camera f5126i;
    private com.e39.ak.e39ibus.app.f3.e.c l;
    private Context n;
    private Boolean o;
    private SurfaceTexture w;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String[] f5119b = {"backview", "backview_cvbs", "backview_usb", "frontview", "rightview", "avin", "dtv", "dvr", "dvd", "view_back", "view_back_cvbs", "view_back_usb", "view_front", "view_right", "front"};

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int[] f5120c = {0, 128, 1, 0, 1, 1, 0, 2, 0, 0, 1, 6, 0, 1, 7, 1, 1, 2, 2, 1, 3, 6, 1, 4, 3, 1, 5, 4, 128, 1, 4, 1, 1, 4, 2, 1, 4, 1, 6, 4, 1, 7, 5, 2, 0};
    private int p = 0;
    private int s = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f5122e = 7;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f5121d = false;
    private int j = 0;
    private int k = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private boolean f5123f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f5124g = 0;
    private Lock r = new ReentrantLock();
    private CamcorderProfile t = null;
    private String m = null;
    private Handler q = new Handler();
    private Runnable v = new a();
    private BroadcastReceiver u = new C0110b();

    /* JADX INFO: compiled from: CameraManager.java */
    class a implements Runnable {
        a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            b.this.f5124g++;
            b bVar = b.this;
            bVar.l(bVar.f5124g == 20);
            if (b.this.f5124g < 20) {
                b.this.q.postDelayed(this, 200L);
            }
        }
    }

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.f3.e.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: CameraManager.java */
    class C0110b extends BroadcastReceiver {
        C0110b() {
        }

        @Override // android.content.BroadcastReceiver
        @SuppressLint({"WrongConstant"})
        public void onReceive(Context context, Intent intent) {
            if (intent.getAction().equals("android.intent.action.USB_CAMERA") && intent.getFlags() != 32785 && intent.getFlags() == 32786) {
                b.this.l(false);
            }
        }
    }

    /* JADX INFO: compiled from: CameraManager.java */
    class c implements Camera.ErrorCallback {
        c() {
        }

        @Override // android.hardware.Camera.ErrorCallback
        public void onError(int i2, Camera camera) {
            b.this.b("CAMERA ERR " + i2);
            b.this.q.removeCallbacks(b.this.v);
            b.this.j();
        }
    }

    public b(Context context) {
        this.o = Boolean.FALSE;
        this.o = Boolean.valueOf(new com.e39.ak.e39ibus.app.f3.b().d("cvbs_available"));
        this.n = context;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0044  */
    /* JADX WARN: Code duplicated, block: B:22:0x0067  */
    /* JADX WARN: Code duplicated, block: B:25:0x0083 A[LOOP:0: B:3:0x0006->B:25:0x0083, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:55:0x0087 A[EDGE_INSN: B:55:0x0087->B:27:0x0087 BREAK  A[LOOP:0: B:3:0x0006->B:25:0x0083], SYNTHETIC] */
    /* JADX WARN: Instruction removed from duplicated block: B:15:0x0044, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:22:0x0067, please report this as an issue */
    private void a() {
        int i2;
        int numberOfCameras = Camera.getNumberOfCameras();
        int iM = 0;
        int i3 = 0;
        while (true) {
            if (i3 >= numberOfCameras) {
                i3 = -1;
                break;
            }
            Camera.CameraInfo cameraInfo = new Camera.CameraInfo();
            Camera.getCameraInfo(i3, cameraInfo);
            if (this.o.booleanValue() && i3 == 0) {
                b("camera" + i3 + ":CVBS");
                if (this.k == 1) {
                    break;
                    break;
                }
                i3++;
            } else if (cameraInfo.facing != 0) {
                b("camera" + i3 + ":FRONT");
                if (this.k != 2 || this.f5122e != 5) {
                    b("camera" + i3 + ":BACK");
                    if (this.k != 2 && ((i2 = this.f5122e) == 0 || i2 == 4)) {
                        break;
                    }
                    b("camera" + i3 + ":CVBS");
                    if (this.k == 1) {
                        break;
                    } else {
                        i3++;
                    }
                } else {
                    break;
                }
            } else {
                b("camera" + i3 + ":BACK");
                if (this.k != 2) {
                    b("camera" + i3 + ":CVBS");
                    if (this.k == 1) {
                        break;
                        break;
                    }
                    i3++;
                } else {
                    b("camera" + i3 + ":CVBS");
                    if (this.k == 1) {
                        break;
                        break;
                    }
                    i3++;
                }
            }
        }
        this.j = i3;
        if (i3 == -1 || this.f5121d) {
            return;
        }
        b("open camera " + this.j);
        try {
            this.f5126i = Camera.open(this.j);
        } catch (Exception unused) {
            this.f5126i = null;
            b("Camera Open fail!! ");
        }
        Camera camera = this.f5126i;
        if (camera != null) {
            camera.lock();
            this.f5126i.setErrorCallback(new c());
            try {
                if (this.k == 1) {
                    q(this.f5126i, this.j);
                } else {
                    Camera.CameraInfo cameraInfo2 = new Camera.CameraInfo();
                    this.f5118a = cameraInfo2;
                    Camera.getCameraInfo(this.j, cameraInfo2);
                    iM = m(this.f5118a);
                    p(this.f5126i, this.j);
                }
            } catch (Exception unused2) {
            }
            this.f5126i.setDisplayOrientation(iM);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(String str) {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void j() {
        this.r.lock();
        if (this.f5126i != null) {
            if (this.f5121d) {
                com.e39.ak.e39ibus.app.f3.e.a aVar = this.f5125h;
                if (aVar != null) {
                    try {
                        aVar.b();
                    } catch (Exception unused) {
                    }
                }
                try {
                    this.f5126i.stopPreview();
                } catch (Exception unused2) {
                    b("Camera.stopGLPreview Exception");
                }
            }
            try {
                this.f5126i.lock();
            } catch (Exception unused3) {
                b("Camera.release Exception");
            }
            try {
                this.f5126i.release();
            } catch (Exception unused4) {
                b("Camera.release Exception");
            }
            this.f5121d = false;
            this.f5126i = null;
        }
        this.r.unlock();
    }

    private void k() {
        this.r.lock();
        if (this.f5126i == null) {
            a();
            Camera camera = this.f5126i;
            if (camera != null) {
                try {
                    camera.setPreviewTexture(this.w);
                    try {
                        this.f5126i.startPreview();
                        this.f5121d = true;
                        com.e39.ak.e39ibus.app.f3.e.a aVar = this.f5125h;
                        if (aVar != null) {
                            try {
                                aVar.a(this.k == 1);
                            } catch (Exception unused) {
                            }
                        }
                        this.r.unlock();
                        return;
                    } catch (Exception unused2) {
                        b("Camera.startPreview Exception");
                        this.r.unlock();
                        return;
                    }
                } catch (IOException unused3) {
                    b("Camera.setPreviewTexture Exception");
                    this.r.unlock();
                    return;
                }
            }
        }
        this.r.unlock();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void l(boolean z) {
        boolean z2 = this.f5123f;
        try {
            if (z2 && this.k == 1) {
                if (n(2) < 0) {
                    return;
                }
                this.q.removeCallbacks(this.v);
                this.n.unregisterReceiver(this.u);
                j();
                this.l.h(this.f5122e, 130);
            } else {
                if (!z2 || this.k != 2 || this.f5126i != null || !z) {
                    if (this.f5126i == null && this.k == 2) {
                        k();
                        return;
                    }
                    return;
                }
                if (n(1) < 0) {
                    return;
                }
                this.q.removeCallbacks(this.v);
                this.n.unregisterReceiver(this.u);
                j();
                this.l.h(this.f5122e, 129);
            }
        } catch (Exception unused) {
        }
    }

    private int m(Camera.CameraInfo cameraInfo) {
        return cameraInfo.facing == 1 ? (360 - ((cameraInfo.orientation + 0) % 360)) % 360 : ((cameraInfo.orientation + 0) + 360) % 360;
    }

    private int n(int i2) {
        int i3;
        int numberOfCameras = Camera.getNumberOfCameras();
        for (int i4 = 0; i4 < numberOfCameras; i4++) {
            Camera.CameraInfo cameraInfo = new Camera.CameraInfo();
            Camera.getCameraInfo(i4, cameraInfo);
            if (this.o.booleanValue() && i4 == 0) {
                b("camera" + i4 + ":CVBS");
                if (i2 == 1) {
                    return i4;
                }
            } else if (cameraInfo.facing == 0) {
                b("camera" + i4 + ":BACK");
                if (i2 == 2 && ((i3 = this.f5122e) == 0 || i3 == 4)) {
                    return i4;
                }
            } else {
                b("camera" + i4 + ":FRONT");
                if (i2 == 2 && this.f5122e == 5) {
                    return i4;
                }
            }
        }
        return -1;
    }

    private boolean o(String str, List<String> list) {
        return list != null && list.indexOf(str) >= 0;
    }

    private void p(Camera camera, int i2) {
        if (camera != null) {
            Camera.Parameters parameters = camera.getParameters();
            parameters.get("video-frame-format");
            List<Camera.Size> supportedPictureSizes = parameters.getSupportedPictureSizes();
            List<Camera.Size> supportedPreviewSizes = parameters.getSupportedPreviewSizes();
            List<Integer> supportedPreviewFormats = parameters.getSupportedPreviewFormats();
            List<Integer> supportedPreviewFrameRates = parameters.getSupportedPreviewFrameRates();
            List<int[]> supportedPreviewFpsRange = parameters.getSupportedPreviewFpsRange();
            List<String> supportedFocusModes = parameters.getSupportedFocusModes();
            if (supportedPictureSizes != null && supportedPictureSizes.size() > 0) {
                parameters.setPictureSize(supportedPictureSizes.get(0).width, supportedPictureSizes.get(0).height);
                for (int i3 = 0; i3 < supportedPictureSizes.size(); i3++) {
                }
            }
            if (parameters.get("picture-size-values") == null) {
                parameters.get("picture-size-value");
            }
            boolean z = true;
            if (supportedPreviewSizes != null && supportedPreviewSizes.size() > 0) {
                Camera.Size size = supportedPreviewSizes.get(0);
                for (int i4 = 1; i4 < supportedPreviewSizes.size(); i4++) {
                    if (supportedPreviewSizes.get(i4).height * supportedPreviewSizes.get(i4).width > size.width * size.height) {
                        size = supportedPreviewSizes.get(i4);
                    }
                }
                parameters.setPreviewSize(size.width, size.height);
            }
            if (parameters.get("preview-size-values") == null) {
                parameters.get("preview-size-value");
            }
            if (supportedPreviewFormats != null && supportedPreviewFormats.size() > 0) {
                parameters.setPreviewFormat(supportedPreviewFormats.get(0).intValue());
                for (int i5 = 0; i5 < supportedPreviewFormats.size(); i5++) {
                }
            }
            if (supportedPreviewFpsRange == null || supportedPreviewFpsRange.size() <= 0) {
                z = false;
            } else {
                int[] iArr = supportedPreviewFpsRange.get(0);
                if (iArr.length > 0) {
                    parameters.setPreviewFpsRange(iArr[0], iArr[1]);
                    z = false;
                }
            }
            if (supportedPreviewFrameRates != null && supportedPreviewFrameRates.size() > 0) {
                if (z) {
                    parameters.setPreviewFrameRate(supportedPreviewFrameRates.get(0).intValue());
                }
                for (int i6 = 0; i6 < supportedPreviewFrameRates.size(); i6++) {
                }
            }
            if (o("continuous-video", supportedFocusModes)) {
                parameters.setFocusMode("continuous-video");
            }
            if ("true".equals(parameters.get("video-stabilization-supported"))) {
                parameters.set("video-stabilization", "true");
            }
            parameters.setJpegQuality(CameraProfile.getJpegEncodingQualityParameter(i2, 2));
            parameters.set("watermark-en", "true");
            parameters.set("recording-hint", "true");
            camera.setParameters(parameters);
        }
    }

    private void q(Camera camera, int i2) {
        if (camera != null) {
            Camera.Parameters parameters = camera.getParameters();
            parameters.setPreviewSize(720, 480);
            parameters.set("soc_camera_channel", "ProxyInfo.LOCAL_EXCL_LIST" + this.p);
            camera.setParameters(parameters);
        }
    }
}
