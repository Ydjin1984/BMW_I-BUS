package com.e39.ak.e39ibus.app;

import android.annotation.SuppressLint;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ImageButton;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import java.util.Objects;
import java.util.Timer;
import java.util.TimerTask;

/* JADX INFO: compiled from: CD_Changer_Fragment.java */
/* JADX INFO: loaded from: classes.dex */
public class y0 extends Fragment implements View.OnClickListener {
    public static final String c0 = d.a.a.a.a(3269196430822277413L);
    public static final String d0 = d.a.a.a.a(3269196405052473637L);
    public static final String e0 = d.a.a.a.a(3269196349217898789L);
    public static final String f0 = d.a.a.a.a(3269196271908487461L);
    public static final String g0 = d.a.a.a.a(3269196233253781797L);
    static final String h0 = d.a.a.a.a(3269203758036484389L);
    static final String i0 = d.a.a.a.a(3269203719381778725L);
    x0 j0;
    ImageButton k0;
    ImageButton l0;
    ImageButton m0;
    ImageButton n0;
    ImageButton o0;
    Button p0;
    Button q0;
    Button r0;
    Button s0;
    Button t0;
    Button u0;
    Button v0;
    Button w0;
    TextView x0;
    BroadcastReceiver y0 = new a();

    /* JADX INFO: compiled from: CD_Changer_Fragment.java */
    class a extends BroadcastReceiver {
        a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (Objects.equals(intent.getAction(), d.a.a.a.a(3269198389327364389L))) {
                try {
                    if (intent.hasExtra(d.a.a.a.a(3269197118017044773L))) {
                        boolean booleanExtra = intent.getBooleanExtra(d.a.a.a.a(3269197075067371813L), false);
                        x0.f6234a = booleanExtra;
                        if (booleanExtra) {
                            y0.this.m0.setImageResource(android.R.drawable.ic_media_pause);
                        } else {
                            y0.this.m0.setImageResource(android.R.drawable.ic_media_play);
                        }
                    }
                    if (intent.hasExtra(d.a.a.a.a(3269196997757960485L))) {
                        y0.this.j0.f6236c = intent.getBooleanExtra(d.a.a.a.a(3269196941923385637L), false);
                    }
                    if (intent.hasExtra(d.a.a.a.a(3269196903268679973L)) && intent.hasExtra(d.a.a.a.a(3269196847434105125L))) {
                        String strC = y0.this.j0.c(intent.getIntExtra(d.a.a.a.a(3269196787304562981L), 0), intent.getIntExtra(d.a.a.a.a(3269196761534759205L), 0));
                        if (y0.this.j0.f6236c) {
                            strC = strC + d.a.a.a.a(3269196688520315173L);
                        }
                        y0.this.x0.setText(strC);
                    }
                    if (intent.hasExtra(d.a.a.a.a(3269196667045478693L))) {
                        y0.this.j0.f6240g = intent.getBooleanArrayExtra(d.a.a.a.a(3269196645570642213L));
                    }
                } catch (Exception unused) {
                    Log.e(d.a.a.a.a(3269197706427564325L), d.a.a.a.a(3269197659182924069L));
                }
            }
        }
    }

    /* JADX INFO: compiled from: CD_Changer_Fragment.java */
    class b implements View.OnTouchListener {
        b() {
        }

        @Override // android.view.View.OnTouchListener
        public boolean onTouch(View view, MotionEvent motionEvent) {
            int action = motionEvent.getAction();
            if (action == 0) {
                y0.this.j0.e();
            } else if (action == 1) {
                y0.this.j0.m();
            }
            return true;
        }
    }

    /* JADX INFO: compiled from: CD_Changer_Fragment.java */
    class c implements View.OnTouchListener {
        c() {
        }

        @Override // android.view.View.OnTouchListener
        public boolean onTouch(View view, MotionEvent motionEvent) {
            int action = motionEvent.getAction();
            if (action == 0) {
                y0.this.j0.f();
            } else if (action == 1) {
                y0.this.j0.m();
            }
            return true;
        }
    }

    /* JADX INFO: compiled from: CD_Changer_Fragment.java */
    class d implements Runnable {

        /* JADX INFO: compiled from: CD_Changer_Fragment.java */
        class a implements Runnable {

            /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.y0$d$a$a, reason: collision with other inner class name */
            /* JADX INFO: compiled from: CD_Changer_Fragment.java */
            class C0164a extends TimerTask {
                C0164a() {
                }

                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    try {
                        Intent intent = new Intent(y0.this.o(), (Class<?>) MainActivity.class);
                        intent.addFlags(268435456);
                        y0.this.v().getApplicationContext().startActivity(intent);
                    } catch (Error | Exception e2) {
                        e2.printStackTrace();
                    }
                }
            }

            /* JADX INFO: compiled from: CD_Changer_Fragment.java */
            class b extends TimerTask {
                b() {
                }

                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    try {
                        Intent intent = new Intent(y0.this.o(), (Class<?>) MainActivity.class);
                        intent.addFlags(268435456);
                        y0.this.v().getApplicationContext().startActivity(intent);
                    } catch (Error | Exception e2) {
                        e2.printStackTrace();
                    }
                }
            }

            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                if (x0.f6234a) {
                    return;
                }
                try {
                    Intent launchIntentForPackage = y0.this.o().getPackageManager().getLaunchIntentForPackage(d.a.a.a.a(3269197560398676261L));
                    if (!o1.o0()) {
                        y0.this.v().getApplicationContext().startActivity(launchIntentForPackage);
                        new Timer().schedule(new b(), 2000L);
                    } else if (PreferenceManager.getDefaultSharedPreferences(y0.this.o()).getString(y0.this.X(R.string.Key_DSPCDChanger), d.a.a.a.a(3269197478794297637L)).equals(d.a.a.a.a(3269197457319461157L))) {
                        UsbService.w(o1.l0(com.e39.ak.e39ibus.app.f1.a.f5059e), false);
                        new e1(y0.this.o()).c(y0.this.X(R.string.DSP_set_cd));
                        PreferenceManager.getDefaultSharedPreferences(y0.this.o()).edit().putString(d.a.a.a.a(3269197453024493861L), d.a.a.a.a(3269197388599984421L)).apply();
                    } else {
                        y0.this.v().getApplicationContext().startActivity(launchIntentForPackage);
                        new Timer().schedule(new C0164a(), 2000L);
                    }
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
                y0.this.j0.m();
            }
        }

        d() {
        }

        @Override // java.lang.Runnable
        public void run() {
            try {
                Thread.sleep(100L);
            } catch (InterruptedException e2) {
                e2.printStackTrace();
            }
            if (!y0.this.f0() || y0.this.o() == null) {
                return;
            }
            y0.this.o().runOnUiThread(new a());
        }
    }

    public static void U1(View view, int i2, int i3, int i4, int i5) {
        if (view.getLayoutParams() instanceof ViewGroup.MarginLayoutParams) {
            ((ViewGroup.MarginLayoutParams) view.getLayoutParams()).setMargins(i2, i3, i4, i5);
            view.requestLayout();
        }
    }

    private void V1(View view) {
        if (view != null) {
            view.setOnClickListener(this);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void L0() {
        super.L0();
        Log.i(d.a.a.a.a(3269195872476528933L), d.a.a.a.a(3269195812346986789L));
        o().unregisterReceiver(this.y0);
    }

    @Override // androidx.fragment.app.Fragment
    public void Q0() {
        super.Q0();
        Log.i(d.a.a.a.a(3269197375715082533L), d.a.a.a.a(3269197349945278757L));
        new IntentFilter().addAction(d.a.a.a.a(3269197315585540389L));
        o().registerReceiver(this.y0, new IntentFilter(d.a.a.a.a(3269196044275220773L)));
        this.j0.o();
        new Thread(new d()).start();
    }

    @SuppressLint({"ClickableViewAccessibility"})
    public void T1(View view) {
        this.k0 = (ImageButton) view.findViewById(R.id.cd_next);
        this.l0 = (ImageButton) view.findViewById(R.id.cd_previous);
        this.m0 = (ImageButton) view.findViewById(R.id.cd_play);
        this.n0 = (ImageButton) view.findViewById(R.id.cd_fastforward);
        this.o0 = (ImageButton) view.findViewById(R.id.cd_rewind);
        this.p0 = (Button) view.findViewById(R.id.cd_1);
        this.q0 = (Button) view.findViewById(R.id.cd_2);
        this.r0 = (Button) view.findViewById(R.id.cd_3);
        this.s0 = (Button) view.findViewById(R.id.cd_4);
        this.t0 = (Button) view.findViewById(R.id.cd_5);
        this.u0 = (Button) view.findViewById(R.id.cd_6);
        this.v0 = (Button) view.findViewById(R.id.cd_stop);
        this.w0 = (Button) view.findViewById(R.id.cd_random);
        this.x0 = (TextView) view.findViewById(R.id.cd_state);
        V1(this.k0);
        V1(this.l0);
        V1(this.m0);
        this.n0.setOnTouchListener(new b());
        this.o0.setOnTouchListener(new c());
        V1(this.p0);
        V1(this.q0);
        V1(this.r0);
        V1(this.s0);
        V1(this.t0);
        V1(this.u0);
        V1(this.v0);
        V1(this.w0);
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        switch (view.getId()) {
            case R.id.cd_1 /* 2131296546 */:
                if (!this.j0.a(1).equals(d.a.a.a.a(3269195696382869797L))) {
                    this.x0.setText(d.a.a.a.a(3269195674908033317L));
                }
                break;
            case R.id.cd_2 /* 2131296547 */:
                if (!this.j0.a(2).equals(d.a.a.a.a(3269195640548294949L))) {
                    this.x0.setText(d.a.a.a.a(3269195636253327653L));
                }
                break;
            case R.id.cd_3 /* 2131296548 */:
                if (!this.j0.a(3).equals(d.a.a.a.a(3269195601893589285L))) {
                    this.x0.setText(d.a.a.a.a(3269195614778491173L));
                }
                break;
            case R.id.cd_4 /* 2131296549 */:
                if (!this.j0.a(4).equals(d.a.a.a.a(3269195580418752805L))) {
                    this.x0.setText(d.a.a.a.a(3269195576123785509L));
                }
                break;
            case R.id.cd_5 /* 2131296550 */:
                if (!this.j0.a(5).equals(d.a.a.a.a(3269195541764047141L))) {
                    this.x0.setText(d.a.a.a.a(3269195520289210661L));
                }
                break;
            case R.id.cd_6 /* 2131296551 */:
                if (!this.j0.a(6).equals(d.a.a.a.a(3269196585441100069L))) {
                    this.x0.setText(d.a.a.a.a(3269196581146132773L));
                }
                break;
            case R.id.cd_next /* 2131296555 */:
                this.j0.h();
                break;
            case R.id.cd_play /* 2131296556 */:
                if (!x0.f6234a) {
                    this.j0.m();
                    if (PreferenceManager.getDefaultSharedPreferences(o()).getString(X(R.string.Key_DSPCDChanger), d.a.a.a.a(3269195799462084901L)).equals(d.a.a.a.a(3269195760807379237L))) {
                        UsbService.w(o1.l0(com.e39.ak.e39ibus.app.f1.a.f5059e), false);
                        new e1(o()).c(X(R.string.DSP_set_cd));
                        PreferenceManager.getDefaultSharedPreferences(o()).edit().putString(d.a.a.a.a(3269195739332542757L), d.a.a.a.a(3269195692087902501L)).apply();
                    }
                } else {
                    this.j0.i();
                }
                break;
            case R.id.cd_previous /* 2131296557 */:
                this.j0.j();
                break;
            case R.id.cd_random /* 2131296558 */:
                x0 x0Var = this.j0;
                if (!x0Var.f6236c) {
                    x0Var.l();
                } else {
                    x0Var.k();
                }
                break;
            case R.id.cd_stop /* 2131296561 */:
                this.j0.p();
                if (PreferenceManager.getDefaultSharedPreferences(o()).getString(X(R.string.Key_DSPCDChanger), d.a.a.a.a(3269196546786394405L)).equals(d.a.a.a.a(3269196542491427109L))) {
                    UsbService.w(o1.l0(com.e39.ak.e39ibus.app.f1.a.f5058d), false);
                    new e1(o()).c(X(R.string.DSP_set_tuner));
                    PreferenceManager.getDefaultSharedPreferences(o()).edit().putString(d.a.a.a.a(3269196521016590629L), d.a.a.a.a(3269196473771950373L)).apply();
                }
                break;
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(R.layout.fragment_cd_changer, viewGroup, false);
        try {
            ((MainActivity) o()).J().y(X(R.string.CDChanger));
        } catch (NullPointerException e2) {
            e2.printStackTrace();
        }
        U1(viewInflate, 0, x2.f0, 0, 0);
        this.j0 = new x0();
        T1(viewInflate);
        return viewInflate;
    }
}
