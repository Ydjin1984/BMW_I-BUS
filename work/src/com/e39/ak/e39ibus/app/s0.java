package com.e39.ak.e39ibus.app;

import android.app.Activity;
import android.content.SharedPreferences;
import android.os.CountDownTimer;
import android.preference.PreferenceManager;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.Toast;

/* JADX INFO: compiled from: ActiveLights.java */
/* JADX INFO: loaded from: classes.dex */
public class s0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    Activity f5928a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    View f5929b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    CountDownTimer f5930c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    int f5931d = 200;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    boolean f5932e = false;

    /* JADX INFO: compiled from: ActiveLights.java */
    class a implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ SharedPreferences f5933b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ ImageView f5934c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ ImageView f5935d;

        a(SharedPreferences sharedPreferences, ImageView imageView, ImageView imageView2) {
            this.f5933b = sharedPreferences;
            this.f5934c = imageView;
            this.f5935d = imageView2;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (this.f5933b.getBoolean("AngleEyes", false)) {
                this.f5934c.setImageResource(R.drawable.front_park_lights_left);
                this.f5935d.setImageResource(R.drawable.front_park_lights_right);
                this.f5933b.edit().putBoolean("AngleEyes", false).apply();
            } else {
                this.f5934c.setImageResource(R.drawable.front_angle_eyes_left);
                this.f5935d.setImageResource(R.drawable.front_angle_eyes_right);
                this.f5933b.edit().putBoolean("AngleEyes", true).apply();
            }
        }
    }

    /* JADX INFO: compiled from: ActiveLights.java */
    class b implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ SharedPreferences f5937b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ ImageView f5938c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ ImageView f5939d;

        b(SharedPreferences sharedPreferences, ImageView imageView, ImageView imageView2) {
            this.f5937b = sharedPreferences;
            this.f5938c = imageView;
            this.f5939d = imageView2;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (this.f5937b.getBoolean("AngleEyes", false)) {
                this.f5938c.setImageResource(R.drawable.front_park_lights_left);
                this.f5939d.setImageResource(R.drawable.front_park_lights_right);
                this.f5937b.edit().putBoolean("AngleEyes", false).apply();
            } else {
                this.f5938c.setImageResource(R.drawable.front_angle_eyes_left);
                this.f5939d.setImageResource(R.drawable.front_angle_eyes_right);
                this.f5937b.edit().putBoolean("AngleEyes", true).apply();
            }
        }
    }

    /* JADX INFO: compiled from: ActiveLights.java */
    class c implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ SharedPreferences f5941b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Activity f5942c;

        c(SharedPreferences sharedPreferences, Activity activity) {
            this.f5941b = sharedPreferences;
            this.f5942c = activity;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            this.f5941b.edit().putBoolean("InnerParkLights", !this.f5941b.getBoolean("InnerParkLights", true)).apply();
            if (this.f5941b.getBoolean("InnerParkLights", true)) {
                Toast.makeText(this.f5942c, "Innere Standlichter hinten deaktiviert!", 0).show();
            } else {
                Toast.makeText(this.f5942c, "Innere Standlichter hinten aktiviert!", 0).show();
            }
        }
    }

    /* JADX INFO: compiled from: ActiveLights.java */
    class d implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ SharedPreferences f5944b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ Activity f5945c;

        d(SharedPreferences sharedPreferences, Activity activity) {
            this.f5944b = sharedPreferences;
            this.f5945c = activity;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            this.f5944b.edit().putBoolean("InnerParkLights", !this.f5944b.getBoolean("InnerParkLights", true)).apply();
            if (this.f5944b.getBoolean("InnerParkLights", true)) {
                Toast.makeText(this.f5945c, "Innere Standlichter hinten deaktiviert!", 0).show();
            } else {
                Toast.makeText(this.f5945c, "Innere Standlichter hinten aktiviert!", 0).show();
            }
        }
    }

    /* JADX INFO: compiled from: ActiveLights.java */
    class e extends CountDownTimer {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ View f5947a;

        /* JADX INFO: compiled from: ActiveLights.java */
        class a implements Runnable {

            /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.s0$e$a$a, reason: collision with other inner class name */
            /* JADX INFO: compiled from: ActiveLights.java */
            class RunnableC0150a implements Runnable {

                /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.s0$e$a$a$a, reason: collision with other inner class name */
                /* JADX INFO: compiled from: ActiveLights.java */
                class RunnableC0151a implements Runnable {
                    RunnableC0151a() {
                    }

                    @Override // java.lang.Runnable
                    public void run() {
                        e.this.f5947a.setVisibility(0);
                    }
                }

                /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.s0$e$a$a$b */
                /* JADX INFO: compiled from: ActiveLights.java */
                class b implements Runnable {
                    b() {
                    }

                    @Override // java.lang.Runnable
                    public void run() {
                        e.this.f5947a.findViewById(R.id.indicator_right).setVisibility(8);
                        e.this.f5947a.findViewById(R.id.indicator_left).setVisibility(8);
                        e.this.f5947a.setVisibility(4);
                    }
                }

                RunnableC0150a() {
                }

                @Override // java.lang.Runnable
                public void run() {
                    try {
                        Thread.sleep(150L);
                    } catch (InterruptedException e2) {
                        e2.printStackTrace();
                    }
                    Activity activity = s0.this.f5928a;
                    if (activity != null) {
                        activity.runOnUiThread(new RunnableC0151a());
                    }
                    try {
                        Thread.sleep(150L);
                    } catch (InterruptedException e3) {
                        e3.printStackTrace();
                    }
                    Activity activity2 = s0.this.f5928a;
                    if (activity2 != null) {
                        activity2.runOnUiThread(new b());
                    }
                }
            }

            a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                try {
                    e.this.f5947a.setVisibility(4);
                    Log.i("indicTimer", "end");
                    if (o1.n.O || o1.n.F) {
                        new Thread(new RunnableC0150a()).start();
                    } else {
                        e.this.f5947a.findViewById(R.id.indicator_right).setVisibility(8);
                        e.this.f5947a.findViewById(R.id.indicator_left).setVisibility(8);
                    }
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
                o1.n.w = false;
                o1.n.v = false;
                s0.this.f5932e = false;
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        e(long j, long j2, View view) {
            super(j, j2);
            this.f5947a = view;
        }

        @Override // android.os.CountDownTimer
        public void onFinish() {
            if (s0.this.f5928a.isFinishing()) {
                return;
            }
            s0.this.f5928a.runOnUiThread(new a());
        }

        @Override // android.os.CountDownTimer
        public void onTick(long j) {
        }
    }

    private boolean b(ImageView imageView, int i2) {
        return imageView.getDrawable().getConstantState() != androidx.core.content.a.e(this.f5928a, i2).getConstantState();
    }

    private void c(View view) {
        int i2 = (o1.n.F || o1.n.O) ? 150 : 200;
        if (this.f5932e) {
            return;
        }
        CountDownTimer countDownTimer = this.f5930c;
        if (countDownTimer != null) {
            countDownTimer.cancel();
        }
        long j = i2;
        e eVar = new e(j, j, view);
        this.f5930c = eVar;
        this.f5932e = true;
        eVar.start();
        Log.i("indicTimer", i2 + "ms start");
    }

    public void a(Activity activity, View view, boolean z) {
        View viewInflate;
        View viewInflate2;
        View viewInflate3;
        this.f5928a = activity;
        RelativeLayout relativeLayout = (RelativeLayout) view.findViewById(R.id.lights_front);
        RelativeLayout relativeLayout2 = (RelativeLayout) view.findViewById(R.id.lights_back);
        RelativeLayout relativeLayout3 = (RelativeLayout) view.findViewById(R.id.indicators);
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(view.getContext());
        if (relativeLayout == null || relativeLayout2 == null || relativeLayout3 == null || !defaultSharedPreferences.getBoolean(view.getContext().getString(R.string.Key_ShowLightsOn), true)) {
            return;
        }
        if (relativeLayout.getChildCount() > 0) {
            viewInflate = relativeLayout.getChildAt(0);
        } else {
            viewInflate = activity.getLayoutInflater().inflate(R.layout.lights_front, (ViewGroup) null);
            relativeLayout.addView(viewInflate);
        }
        ImageView imageView = (ImageView) viewInflate.findViewById(R.id.park_front_left);
        ImageView imageView2 = (ImageView) viewInflate.findViewById(R.id.park_front_right);
        if (defaultSharedPreferences.getBoolean("AngleEyes", false)) {
            if (b(imageView, R.drawable.front_angle_eyes_left)) {
                imageView.setImageResource(R.drawable.front_angle_eyes_left);
            }
            if (b(imageView2, R.drawable.front_angle_eyes_right)) {
                imageView2.setImageResource(R.drawable.front_angle_eyes_right);
            }
        } else {
            if (b(imageView, R.drawable.front_park_lights_left)) {
                imageView.setImageResource(R.drawable.front_park_lights_left);
            }
            if (b(imageView2, R.drawable.front_park_lights_right)) {
                imageView2.setImageResource(R.drawable.front_park_lights_right);
            }
        }
        imageView.setOnClickListener(new a(defaultSharedPreferences, imageView, imageView2));
        imageView2.setOnClickListener(new b(defaultSharedPreferences, imageView, imageView2));
        if (o1.n.f5554d) {
            imageView.setVisibility(0);
            imageView2.setVisibility(0);
        } else {
            if (o1.n.f5557g) {
                imageView.setVisibility(0);
            } else {
                imageView.setVisibility(8);
            }
            if (o1.n.f5557g) {
                imageView2.setVisibility(0);
            } else {
                imageView2.setVisibility(8);
            }
        }
        if (o1.n.f5555e) {
            viewInflate.findViewById(R.id.low_beam_left).setVisibility(0);
            viewInflate.findViewById(R.id.low_beam_right).setVisibility(0);
        } else {
            if (o1.n.k) {
                viewInflate.findViewById(R.id.low_beam_left).setVisibility(0);
            } else {
                viewInflate.findViewById(R.id.low_beam_left).setVisibility(8);
            }
            if (o1.n.l) {
                viewInflate.findViewById(R.id.low_beam_right).setVisibility(0);
            } else {
                viewInflate.findViewById(R.id.low_beam_right).setVisibility(8);
            }
        }
        if (o1.n.f5556f) {
            viewInflate.findViewById(R.id.high_beam_left).setVisibility(0);
            viewInflate.findViewById(R.id.high_beam_right).setVisibility(0);
        } else {
            if (o1.n.m) {
                viewInflate.findViewById(R.id.high_beam_left).setVisibility(0);
            } else {
                viewInflate.findViewById(R.id.high_beam_left).setVisibility(8);
            }
            if (o1.n.n) {
                viewInflate.findViewById(R.id.high_beam_right).setVisibility(0);
            } else {
                viewInflate.findViewById(R.id.high_beam_right).setVisibility(8);
            }
        }
        if (o1.n.o) {
            viewInflate.findViewById(R.id.fog_front_left).setVisibility(0);
            viewInflate.findViewById(R.id.fog_front_right).setVisibility(0);
        } else {
            if (o1.n.q) {
                viewInflate.findViewById(R.id.fog_front_left).setVisibility(0);
            } else {
                viewInflate.findViewById(R.id.fog_front_left).setVisibility(8);
            }
            if (o1.n.p) {
                viewInflate.findViewById(R.id.fog_front_right).setVisibility(0);
            } else {
                viewInflate.findViewById(R.id.fog_front_right).setVisibility(8);
            }
        }
        if (o1.n.T) {
            if (o1.n.G) {
                viewInflate.findViewById(R.id.park_front_left).setVisibility(8);
            }
            if (o1.n.H) {
                viewInflate.findViewById(R.id.low_beam_left).setVisibility(8);
            }
            if (o1.n.I) {
                viewInflate.findViewById(R.id.high_beam_left).setVisibility(8);
            }
            if (o1.n.J) {
                viewInflate.findViewById(R.id.fog_front_left).setVisibility(8);
            }
        }
        if (o1.n.S) {
            if (o1.n.G) {
                viewInflate.findViewById(R.id.park_front_right).setVisibility(8);
            }
            if (o1.n.H) {
                viewInflate.findViewById(R.id.low_beam_right).setVisibility(8);
            }
            if (o1.n.I) {
                viewInflate.findViewById(R.id.high_beam_right).setVisibility(8);
            }
            if (o1.n.J) {
                viewInflate.findViewById(R.id.fog_front_right).setVisibility(8);
            }
        }
        if (relativeLayout2.getChildCount() > 0) {
            viewInflate2 = relativeLayout2.getChildAt(0);
        } else {
            viewInflate2 = activity.getLayoutInflater().inflate(R.layout.lights_back, (ViewGroup) null);
            relativeLayout2.addView(viewInflate2);
        }
        ImageView imageView3 = (ImageView) viewInflate2.findViewById(R.id.park_rear_left);
        ImageView imageView4 = (ImageView) viewInflate2.findViewById(R.id.park_rear_right);
        imageView3.setOnClickListener(new c(defaultSharedPreferences, activity));
        imageView4.setOnClickListener(new d(defaultSharedPreferences, activity));
        if (o1.n.f5554d) {
            imageView3.setVisibility(0);
            imageView4.setVisibility(0);
        } else {
            if (o1.n.f5559i) {
                imageView3.setVisibility(0);
            } else {
                imageView3.setVisibility(8);
            }
            if (o1.n.j) {
                imageView4.setVisibility(0);
            } else {
                imageView4.setVisibility(8);
            }
        }
        if (o1.n.s) {
            viewInflate2.findViewById(R.id.fog_rear_left).setVisibility(0);
            viewInflate2.findViewById(R.id.fog_rear_right).setVisibility(0);
        } else {
            if (o1.n.t) {
                viewInflate2.findViewById(R.id.fog_rear_left).setVisibility(0);
            } else {
                viewInflate2.findViewById(R.id.fog_rear_left).setVisibility(8);
            }
            if (o1.n.u) {
                viewInflate2.findViewById(R.id.fog_rear_right).setVisibility(0);
            } else {
                viewInflate2.findViewById(R.id.fog_rear_right).setVisibility(8);
            }
        }
        if (o1.n.z || o1.n.A || o1.n.B || o1.n.C) {
            viewInflate2.findViewById(R.id.brake_lights).setVisibility(0);
        } else {
            viewInflate2.findViewById(R.id.brake_lights).setVisibility(8);
        }
        if (o1.Q0 == 'R') {
            viewInflate2.findViewById(R.id.reverse_lights_left).setVisibility(0);
            viewInflate2.findViewById(R.id.reverse_lights_right).setVisibility(0);
        } else {
            if (o1.n.D) {
                viewInflate2.findViewById(R.id.reverse_lights_left).setVisibility(0);
            } else {
                viewInflate2.findViewById(R.id.reverse_lights_left).setVisibility(8);
            }
            if (o1.n.E) {
                viewInflate2.findViewById(R.id.reverse_lights_right).setVisibility(0);
            } else {
                viewInflate2.findViewById(R.id.reverse_lights_right).setVisibility(8);
            }
        }
        if (o1.n.U) {
            if (o1.n.G) {
                viewInflate2.findViewById(R.id.park_rear_left).setVisibility(8);
            }
            if (o1.n.K) {
                viewInflate2.findViewById(R.id.fog_rear_left).setVisibility(8);
            }
            if (o1.n.P) {
                viewInflate2.findViewById(R.id.reverse_lights_left).setVisibility(8);
            }
        }
        if (o1.n.V) {
            if (o1.n.G) {
                viewInflate2.findViewById(R.id.park_rear_right).setVisibility(8);
            }
            if (o1.n.K) {
                viewInflate2.findViewById(R.id.fog_rear_right).setVisibility(8);
            }
            if (o1.n.P) {
                viewInflate2.findViewById(R.id.reverse_lights_right).setVisibility(8);
            }
        }
        if (z) {
            if (relativeLayout3.getChildCount() > 0) {
                viewInflate3 = relativeLayout3.getChildAt(0);
            } else {
                viewInflate3 = activity.getLayoutInflater().inflate(R.layout.lights_indicator, (ViewGroup) null);
                relativeLayout3.addView(viewInflate3);
            }
            viewInflate3.setVisibility(0);
            this.f5929b = viewInflate3;
            if (o1.n.y || o1.n.x) {
                if (o1.n.x) {
                    viewInflate3.findViewById(R.id.indicator_right).setVisibility(0);
                }
                if (o1.n.y) {
                    viewInflate3.findViewById(R.id.indicator_left).setVisibility(0);
                    return;
                }
                return;
            }
            if (o1.n.v && o1.n.w) {
                viewInflate3.findViewById(R.id.indicator_right).setVisibility(0);
                viewInflate3.findViewById(R.id.indicator_left).setVisibility(0);
                c(viewInflate3);
                return;
            }
            if (o1.n.v) {
                viewInflate3.findViewById(R.id.indicator_left).setVisibility(8);
                viewInflate3.findViewById(R.id.indicator_right).setVisibility(0);
                c(viewInflate3);
            } else if (o1.n.w) {
                viewInflate3.findViewById(R.id.indicator_left).setVisibility(0);
                viewInflate3.findViewById(R.id.indicator_right).setVisibility(8);
                c(viewInflate3);
            } else {
                viewInflate3.findViewById(R.id.indicator_right).setVisibility(8);
                viewInflate3.findViewById(R.id.indicator_left).setVisibility(8);
                CountDownTimer countDownTimer = this.f5930c;
                if (countDownTimer != null) {
                    countDownTimer.cancel();
                }
                viewInflate3.setVisibility(4);
            }
        }
    }
}
