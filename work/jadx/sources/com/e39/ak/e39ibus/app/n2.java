package com.e39.ak.e39ibus.app;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Point;
import android.os.Build;
import android.os.CountDownTimer;
import android.preference.PreferenceManager;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import com.e39.ak.e39ibus.app.p028.TestActivity;
import java.util.Objects;

/* JADX INFO: compiled from: PDCReceiver.java */
/* JADX INFO: loaded from: classes.dex */
public class n2 extends BroadcastReceiver {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    static final String f5520a = d.a.a.a.a(3269118674734350629L);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    static final String f5521b = d.a.a.a.a(3269119619627155749L);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    static boolean f5522c = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    o2 f5523d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    WindowManager f5524e;
    WindowManager.LayoutParams l;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    boolean f5525f = false;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    String f5526g = d.a.a.a.a(3269112515751248165L);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    String f5527h = d.a.a.a.a(3269120156498067749L);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    String f5528i = d.a.a.a.a(3269120083483623717L);
    long j = 0;
    SharedPreferences k = null;
    boolean m = false;
    CountDownTimer n = new a(2000, 1000);

    /* JADX INFO: compiled from: PDCReceiver.java */
    class a extends CountDownTimer {
        a(long j, long j2) {
            super(j, j2);
        }

        @Override // android.os.CountDownTimer
        public void onFinish() {
            if (n2.this.f5524e != null) {
                try {
                    Log.e(d.a.a.a.a(3269112584470724901L), d.a.a.a.a(3269112532931117349L));
                    n2 n2Var = n2.this;
                    n2Var.f5524e.removeViewImmediate(n2Var.f5523d.c());
                    n2 n2Var2 = n2.this;
                    n2Var2.f5523d.f5566f = null;
                    n2Var2.f5523d = null;
                    n2Var2.f5525f = false;
                    n2.f5522c = false;
                } catch (Error | Exception e2) {
                    e2.printStackTrace();
                }
            }
        }

        @Override // android.os.CountDownTimer
        public void onTick(long j) {
        }
    }

    /* JADX INFO: compiled from: PDCReceiver.java */
    class b implements View.OnTouchListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private int f5530b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private int f5531c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private float f5532d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private float f5533e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        final /* synthetic */ int[] f5534f;

        b(int[] iArr) {
            this.f5534f = iArr;
        }

        @Override // android.view.View.OnTouchListener
        public boolean onTouch(View view, MotionEvent motionEvent) {
            int action = motionEvent.getAction();
            if (action != 0) {
                if (action == 1) {
                    SharedPreferences.Editor editorEdit = n2.this.k.edit();
                    n2 n2Var = n2.this;
                    editorEdit.putInt(n2Var.f5526g, n2Var.l.x).apply();
                    SharedPreferences.Editor editorEdit2 = n2.this.k.edit();
                    n2 n2Var2 = n2.this;
                    editorEdit2.putInt(n2Var2.f5527h, n2Var2.l.y).apply();
                    n2.this.m = false;
                    return true;
                }
                if (action != 2) {
                    return false;
                }
                n2 n2Var3 = n2.this;
                n2Var3.m = true;
                if (n2Var3.j + 700 < System.currentTimeMillis()) {
                    n2.this.l.x = this.f5530b + ((int) (motionEvent.getRawX() - this.f5532d));
                    n2.this.l.y = this.f5531c + ((int) (motionEvent.getRawY() - this.f5533e));
                    n2 n2Var4 = n2.this;
                    n2Var4.f5524e.updateViewLayout(n2Var4.f5523d.c(), n2.this.l);
                }
                return true;
            }
            n2 n2Var5 = n2.this;
            n2Var5.m = true;
            if (n2Var5.j + 500 > System.currentTimeMillis()) {
                n2 n2Var6 = n2.this;
                WindowManager.LayoutParams layoutParams = n2Var6.l;
                int i2 = layoutParams.width + 100;
                layoutParams.width = i2;
                layoutParams.height += 100;
                int[] iArr = this.f5534f;
                if (i2 > iArr[2]) {
                    layoutParams.width = iArr[1];
                    layoutParams.height = iArr[1];
                    layoutParams.x = 0;
                    layoutParams.y = 0;
                }
                SharedPreferences.Editor editorEdit3 = n2Var6.k.edit();
                n2 n2Var7 = n2.this;
                editorEdit3.putInt(n2Var7.f5528i, n2Var7.l.width).apply();
                n2 n2Var8 = n2.this;
                n2Var8.f5524e.updateViewLayout(n2Var8.f5523d.c(), n2.this.l);
            }
            WindowManager.LayoutParams layoutParams2 = n2.this.l;
            this.f5530b = layoutParams2.x;
            this.f5531c = layoutParams2.y;
            this.f5532d = motionEvent.getRawX();
            this.f5533e = motionEvent.getRawY();
            n2.this.j = System.currentTimeMillis();
            return true;
        }
    }

    public static int[] b(Context context) {
        switch (context.getResources().getDisplayMetrics().densityDpi) {
            case 120:
                return new int[]{200, 50, 800};
            case 160:
                return new int[]{300, 80, 900};
            case 213:
            case 240:
                return new int[]{400, 100, 1000};
            case 260:
            case 280:
            case 300:
            case 320:
                return new int[]{500, 200, 1200};
            case 340:
            case 360:
            case 400:
            case 420:
            case 480:
                return new int[]{600, 300, 1400};
            case 560:
            case 640:
                return new int[]{800, 400, 1600};
            default:
                return new int[]{400, 100, 1000};
        }
    }

    public void a(Context context) {
        Intent intent = new Intent(context, (Class<?>) MainActivity.class);
        intent.addFlags(268435456);
        context.startActivity(intent);
        Log.i(d.a.a.a.a(3269118760633696549L), d.a.a.a.a(3269118743453827365L));
        o1.y1 = true;
    }

    void c() {
        WindowManager windowManager = this.f5524e;
        if (windowManager != null) {
            try {
                windowManager.removeViewImmediate(this.f5523d.c());
                this.f5523d.f5566f = null;
                this.f5523d = null;
                this.f5525f = false;
                f5522c = false;
            } catch (Exception unused) {
            }
        }
    }

    public void d(int[] iArr, Context context) {
        this.f5524e = (WindowManager) context.getSystemService(d.a.a.a.a(3269118910957551909L));
        if (this.k == null) {
            this.k = PreferenceManager.getDefaultSharedPreferences(context);
        }
        int i2 = Build.VERSION.SDK_INT >= 26 ? 2038 : 2007;
        this.f5524e.getDefaultDisplay().getSize(new Point());
        int[] iArrB = b(context);
        LayoutInflater layoutInflater = (LayoutInflater) context.getSystemService(d.a.a.a.a(3269118880892780837L));
        if (this.f5523d == null) {
            this.f5523d = new o2(layoutInflater);
        }
        View viewC = this.f5523d.c();
        int i3 = this.k.getInt(this.f5528i, iArrB[0]);
        if (this.l == null || !this.f5525f) {
            WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams(i3, i3, i2, 552, -3);
            this.l = layoutParams;
            layoutParams.gravity = 17;
            layoutParams.x = this.k.getInt(this.f5526g, 0);
            this.l.y = this.k.getInt(this.f5527h, 0);
            viewC.setOnTouchListener(new b(iArrB));
            this.f5525f = true;
        }
        this.f5523d.b(viewC);
        boolean zE = this.f5523d.e(iArr);
        WindowManager windowManager = this.f5524e;
        if (windowManager == null || !zE) {
            return;
        }
        try {
            try {
                if (f5522c) {
                    windowManager.updateViewLayout(viewC, this.l);
                } else {
                    windowManager.addView(viewC, this.l);
                    Log.e(d.a.a.a.a(3269118812173304101L), d.a.a.a.a(3269118777813565733L));
                    f5522c = true;
                }
                this.n.cancel();
            } catch (Exception unused) {
                this.f5524e.addView(viewC, this.l);
            }
        } catch (Exception unused2) {
        }
        this.n.start();
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        if (intent != null) {
            try {
                if (Objects.equals(intent.getAction(), d.a.a.a.a(3269120014764146981L)) && intent.hasExtra(d.a.a.a.a(3269119860145324325L))) {
                    if (!o1.s || ActivityA.s || ActivityE.f4334b || TestActivity.f5572b) {
                        c();
                    } else {
                        d(intent.getIntArrayExtra(d.a.a.a.a(3269119838670487845L)), context);
                    }
                }
            } catch (Exception e2) {
                e2.printStackTrace();
                return;
            }
        }
        if (intent != null && Objects.equals(intent.getAction(), d.a.a.a.a(3269119834375520549L))) {
            c();
        }
        if (intent != null && Objects.equals(intent.getAction(), d.a.a.a.a(3269119671166763301L))) {
            if (PreferenceManager.getDefaultSharedPreferences(context).getBoolean(context.getString(R.string.Key_PDCFrontViewSwitch), false)) {
                Intent launchIntentForPackage = context.getPackageManager().getLaunchIntentForPackage(d.a.a.a.a(3269120624649503013L));
                if (launchIntentForPackage != null) {
                    p1.I = true;
                    launchIntentForPackage.addFlags(268435456);
                    context.getApplicationContext().startActivity(launchIntentForPackage);
                    Log.i(d.a.a.a.a(3269120521570287909L), d.a.a.a.a(3269120504390418725L) + p1.I);
                } else {
                    Log.e(d.a.a.a.a(3269120392721269029L), d.a.a.a.a(3269120375541399845L));
                }
            } else if (o1.s && !ActivityA.s && !ActivityE.f4334b && !TestActivity.f5572b && PreferenceManager.getDefaultSharedPreferences(context).getBoolean(context.getString(R.string.Key_PDC_to_front), false)) {
                a(context);
            }
        }
        if (intent != null && Objects.equals(intent.getAction(), d.a.a.a.a(3269120208037675301L)) && PreferenceManager.getDefaultSharedPreferences(context).getBoolean(context.getString(R.string.Key_PDCFrontViewSwitch), false) && p1.I) {
            a(context);
            p1.I = false;
        }
    }
}
