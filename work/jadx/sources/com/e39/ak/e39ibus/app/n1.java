package com.e39.ak.e39ibus.app;

import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.os.Handler;
import android.preference.PreferenceManager;
import android.text.InputFilter;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.Animation;
import android.view.animation.TranslateAnimation;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.fragment.app.Fragment;

/* JADX INFO: compiled from: HeightControl.java */
/* JADX INFO: loaded from: classes.dex */
public class n1 extends Fragment implements View.OnClickListener {
    SharedPreferences E0;
    Button c0;
    Button d0;
    Button e0;
    Button f0;
    Button g0;
    Button h0;
    ImageView i0;
    ImageView j0;
    ImageView k0;
    TextView l0;
    TextView m0;
    TextView n0;
    TextView o0;
    TextView p0;
    TextView q0;
    TextView r0;
    TextView s0;
    TextView t0;
    EditText u0;
    e1 y0;
    boolean z0;
    boolean v0 = false;
    int w0 = -1;
    int x0 = -1;
    boolean A0 = false;
    float B0 = -1.0f;
    boolean C0 = false;
    boolean D0 = false;
    BroadcastReceiver F0 = new n();

    /* JADX INFO: compiled from: HeightControl.java */
    class a implements DialogInterface.OnClickListener {
        a() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            int i3 = Integer.parseInt(n1.this.m0.getText().toString());
            int i4 = Integer.parseInt(n1.this.n0.getText().toString());
            boolean z = Integer.parseInt(n1.this.p0.getText().toString()) <= i3;
            o1.F(z, i3, i4);
            n1.this.Z1(z, true, true);
        }
    }

    /* JADX INFO: compiled from: HeightControl.java */
    class b implements DialogInterface.OnClickListener {
        b() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: HeightControl.java */
    class c implements CompoundButton.OnCheckedChangeListener {
        c() {
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            n1.this.E0.edit().putBoolean("showHeightControlWarning", !z).apply();
        }
    }

    /* JADX INFO: compiled from: HeightControl.java */
    class d implements CompoundButton.OnCheckedChangeListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ Button f5498a;

        d(Button button) {
            this.f5498a = button;
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            if (z) {
                this.f5498a.setEnabled(true);
                this.f5498a.setVisibility(0);
            } else {
                this.f5498a.setEnabled(false);
                this.f5498a.setVisibility(4);
            }
        }
    }

    /* JADX INFO: compiled from: HeightControl.java */
    class e implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ AlertDialog f5500b;

        e(AlertDialog alertDialog) {
            this.f5500b = alertDialog;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            this.f5500b.dismiss();
        }
    }

    /* JADX INFO: compiled from: HeightControl.java */
    class f implements DialogInterface.OnClickListener {
        f() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            n1 n1Var = n1.this;
            n1Var.A0 = true;
            n1Var.X1(R.id.start_height);
        }
    }

    /* JADX INFO: compiled from: HeightControl.java */
    class g implements DialogInterface.OnClickListener {
        g() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
            if (n1.this.o() != null) {
                n1.this.o().z().l().q(R.id.container, new x2()).i();
            }
        }
    }

    /* JADX INFO: compiled from: HeightControl.java */
    class h implements View.OnLongClickListener {
        h() {
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            n1.this.W1();
            return true;
        }
    }

    /* JADX INFO: compiled from: HeightControl.java */
    class i implements View.OnLongClickListener {
        i() {
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            n1.this.W1();
            return true;
        }
    }

    /* JADX INFO: compiled from: HeightControl.java */
    class j implements View.OnLongClickListener {
        j() {
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            n1.this.W1();
            return true;
        }
    }

    /* JADX INFO: compiled from: HeightControl.java */
    class k implements View.OnTouchListener {
        k() {
        }

        @Override // android.view.View.OnTouchListener
        public boolean onTouch(View view, MotionEvent motionEvent) {
            float f2 = n1.this.B0;
            if (f2 != -1.0f) {
                if (f2 > motionEvent.getY() + 20.0f) {
                    n1 n1Var = n1.this;
                    if (!n1Var.C0) {
                        o1.F(true, Integer.parseInt(n1Var.p0.getText().toString()) + Integer.parseInt(n1.this.u0.getText().toString()), Integer.parseInt(n1.this.q0.getText().toString()) + Integer.parseInt(n1.this.u0.getText().toString()));
                        n1.this.Z1(true, true, true);
                        n1.this.C0 = true;
                    }
                } else {
                    float y = motionEvent.getY();
                    n1 n1Var2 = n1.this;
                    if (y > n1Var2.B0 + 20.0f && !n1Var2.C0) {
                        o1.F(false, Integer.parseInt(n1Var2.p0.getText().toString()) - Integer.parseInt(n1.this.u0.getText().toString()), Integer.parseInt(n1.this.q0.getText().toString()) - Integer.parseInt(n1.this.u0.getText().toString()));
                        n1.this.Z1(false, true, true);
                        n1.this.C0 = true;
                    }
                }
            }
            if (motionEvent.getAction() == 1) {
                n1.this.C0 = false;
            }
            if (motionEvent.getAction() == 2) {
                n1.this.B0 = motionEvent.getY();
            } else {
                n1.this.B0 = -1.0f;
            }
            return true;
        }
    }

    /* JADX INFO: compiled from: HeightControl.java */
    class l implements View.OnClickListener {
        l() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            n1.this.X1(R.id.start_height);
        }
    }

    /* JADX INFO: compiled from: HeightControl.java */
    class m implements Runnable {
        m() {
        }

        @Override // java.lang.Runnable
        public void run() {
            n1.this.i0.setImageResource(R.drawable.e39_touring_back);
        }
    }

    /* JADX INFO: compiled from: HeightControl.java */
    class n extends BroadcastReceiver {
        n() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent.getAction().equals("com.e39.ak.e39ibus.app.DEEP_OBD_OBD_DATA") && intent.hasExtra("OBD_OFFSET_HL") && intent.hasExtra("OBD_OFFSET_HR")) {
                int i2 = Byte.parseByte(intent.getStringExtra("OBD_OFFSET_HL").trim()) & 255;
                int i3 = Byte.parseByte(intent.getStringExtra("OBD_OFFSET_HR").trim()) & 255;
                try {
                    n1 n1Var = n1.this;
                    n1Var.D0 = true;
                    if (!n1Var.z0) {
                        n1Var.m0.setText(String.valueOf(i2));
                        n1.this.n0.setText(String.valueOf(i3));
                        n1 n1Var2 = n1.this;
                        n1Var2.z0 = true;
                        n1Var2.r0.setVisibility(8);
                    }
                    n1.this.p0.setText(String.valueOf(i2));
                    n1.this.q0.setText(String.valueOf(i3));
                    Log.i("HeightControl", "OBD EHC OFFSET L: " + intent.getStringExtra("OBD_OFFSET_HL").trim() + " R: " + intent.getStringExtra("OBD_OFFSET_HR").trim());
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
            if (intent.getAction().equals("com.e39.ak.e39ibus.app.NEW_OBC_DATA") && intent.hasExtra("com.e39.ak.e39ibus.app.NEW_SPEED_DATA") && intent.hasExtra("com.e39.ak.e39ibus.app.NEW_RPM_DATA")) {
                if (Integer.parseInt(intent.getStringExtra("com.e39.ak.e39ibus.app.NEW_SPEED_DATA")) != 0 || Integer.parseInt(intent.getStringExtra("com.e39.ak.e39ibus.app.NEW_RPM_DATA")) <= 0) {
                    n1.this.Y1(false);
                } else {
                    n1.this.Y1(true);
                }
                if (Integer.parseInt(intent.getStringExtra("com.e39.ak.e39ibus.app.NEW_SPEED_DATA")) == 0) {
                    n1.this.k0.setVisibility(8);
                    n1.this.t0.setVisibility(8);
                    n1.this.k0.clearAnimation();
                } else {
                    n1.this.k0.setVisibility(0);
                    n1.this.t0.setVisibility(0);
                    n1 n1Var3 = n1.this;
                    n1Var3.k0.setAnimation(n1Var3.a2());
                }
                if (Integer.parseInt(intent.getStringExtra("com.e39.ak.e39ibus.app.NEW_RPM_DATA")) > 0) {
                    n1.this.j0.setVisibility(8);
                    n1.this.s0.setVisibility(8);
                } else {
                    n1.this.j0.setVisibility(0);
                    n1.this.s0.setVisibility(0);
                }
            }
        }
    }

    /* JADX INFO: compiled from: HeightControl.java */
    class o implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ int f5511b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ EditText f5512c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ EditText f5513d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        final /* synthetic */ AlertDialog.Builder f5514e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        final /* synthetic */ LinearLayout f5515f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        final /* synthetic */ TextView f5516g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        final /* synthetic */ TextView f5517h;

        o(int i2, EditText editText, EditText editText2, AlertDialog.Builder builder, LinearLayout linearLayout, TextView textView, TextView textView2) {
            this.f5511b = i2;
            this.f5512c = editText;
            this.f5513d = editText2;
            this.f5514e = builder;
            this.f5515f = linearLayout;
            this.f5516g = textView;
            this.f5517h = textView2;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            switch (this.f5511b) {
                case R.id.current_height /* 2131296654 */:
                    n1.this.p0.setText(this.f5512c.getText());
                    n1.this.q0.setText(this.f5513d.getText());
                    boolean z = Integer.parseInt(n1.this.p0.getText().toString()) <= Integer.parseInt(this.f5512c.getText().toString());
                    o1.F(z, Integer.parseInt(this.f5512c.getText().toString()), Integer.parseInt(n1.this.q0.getText().toString()) + Integer.parseInt(n1.this.u0.getText().toString()));
                    n1.this.Z1(z, true, true);
                    break;
                case R.id.current_height_l /* 2131296655 */:
                    n1.this.p0.setText(this.f5512c.getText());
                    boolean z2 = Integer.parseInt(n1.this.p0.getText().toString()) <= Integer.parseInt(this.f5512c.getText().toString());
                    o1.F(z2, Integer.parseInt(this.f5512c.getText().toString()), Integer.parseInt(n1.this.q0.getText().toString()));
                    n1.this.Z1(z2, true, false);
                    break;
                case R.id.current_height_r /* 2131296656 */:
                    n1.this.q0.setText(this.f5513d.getText());
                    boolean z3 = Integer.parseInt(n1.this.q0.getText().toString()) <= Integer.parseInt(this.f5513d.getText().toString());
                    o1.F(z3, Integer.parseInt(n1.this.p0.getText().toString()), Integer.parseInt(this.f5513d.getText().toString()));
                    n1.this.Z1(z3, false, true);
                    break;
                case R.id.start_height /* 2131297317 */:
                    n1.this.m0.setText(this.f5512c.getText());
                    n1.this.n0.setText(this.f5513d.getText());
                    n1 n1Var = n1.this;
                    if (!n1Var.z0) {
                        n1Var.p0.setText(this.f5512c.getText());
                        n1.this.q0.setText(this.f5513d.getText());
                        n1 n1Var2 = n1.this;
                        n1Var2.z0 = true;
                        n1Var2.r0.setVisibility(8);
                    }
                    break;
                case R.id.start_height_l /* 2131297318 */:
                    this.f5514e.setMessage(n1.this.l0.getText());
                    this.f5512c.setText(n1.this.m0.getText());
                    this.f5515f.addView(this.f5516g);
                    this.f5515f.addView(this.f5512c);
                    n1 n1Var3 = n1.this;
                    if (!n1Var3.z0) {
                        n1Var3.p0.setText(this.f5512c.getText());
                    }
                    break;
                case R.id.start_height_r /* 2131297321 */:
                    this.f5514e.setMessage(n1.this.l0.getText());
                    this.f5513d.setText(n1.this.n0.getText());
                    this.f5515f.addView(this.f5517h);
                    this.f5515f.addView(this.f5513d);
                    n1 n1Var4 = n1.this;
                    if (!n1Var4.z0) {
                        n1Var4.q0.setText(this.f5513d.getText());
                        n1 n1Var5 = n1.this;
                        n1Var5.z0 = true;
                        n1Var5.r0.setVisibility(8);
                    }
                    break;
            }
        }
    }

    /* JADX INFO: compiled from: HeightControl.java */
    class p implements DialogInterface.OnClickListener {
        p() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Animation a2() {
        TranslateAnimation translateAnimation = new TranslateAnimation(1, 0.5f, 1, -0.5f, 2, 0.0f, 2, 0.0f);
        translateAnimation.setDuration(3000L);
        translateAnimation.setRepeatCount(-1);
        translateAnimation.setInterpolator(new AccelerateInterpolator(1.0f));
        return translateAnimation;
    }

    @Override // androidx.fragment.app.Fragment
    public void L0() {
        super.L0();
        b.o.a.a.b(o()).e(this.F0);
        b2();
    }

    @Override // androidx.fragment.app.Fragment
    public void Q0() {
        super.Q0();
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("com.e39.ak.e39ibus.app.DEEP_OBD_OBD_DATA");
        intentFilter.addAction("com.e39.ak.e39ibus.app.NEW_OBC_DATA");
        b.o.a.a.b(o()).c(this.F0, intentFilter);
        c2();
        SharedPreferences defaultSharedPreferences = PreferenceManager.getDefaultSharedPreferences(o());
        this.E0 = defaultSharedPreferences;
        if (defaultSharedPreferences.getBoolean("showHeightControlWarning", true)) {
            U1();
        }
    }

    public void U1() {
        AlertDialog alertDialogCreate = new AlertDialog.Builder(o()).create();
        View viewInflate = LayoutInflater.from(o()).inflate(R.layout.checkbox, (ViewGroup) null);
        CheckBox checkBox = (CheckBox) viewInflate.findViewById(R.id.checkboxdisable);
        CheckBox checkBox2 = (CheckBox) viewInflate.findViewById(R.id.checkboxaccept);
        Button button = (Button) viewInflate.findViewById(R.id.buttonattention);
        alertDialogCreate.setView(viewInflate);
        alertDialogCreate.setCancelable(false);
        button.setEnabled(false);
        button.setVisibility(4);
        ((TextView) viewInflate.findViewById(R.id.starttext)).setText(R().getString(R.string.WarningEHC));
        checkBox.setOnCheckedChangeListener(new c());
        checkBox2.setOnCheckedChangeListener(new d(button));
        button.setOnClickListener(new e(alertDialogCreate));
        alertDialogCreate.setTitle(R().getString(R.string.Attention));
        alertDialogCreate.show();
    }

    void V1() {
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        builder.setTitle(R().getString(R.string.Attention));
        builder.setMessage(R().getString(R.string.EHCNoStartLevel));
        builder.setPositiveButton(X(android.R.string.yes), new f());
        builder.setNegativeButton(X(android.R.string.cancel), new g());
        builder.show();
    }

    void W1() {
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        builder.setTitle("Höhe zurücksetzen");
        builder.setMessage("Soll die Höhe auf die Startwerte zurückgesetzt werden?");
        builder.setPositiveButton(X(android.R.string.yes), new a());
        builder.setNegativeButton(X(android.R.string.cancel), new b());
        builder.show();
    }

    void X1(int i2) {
        AlertDialog.Builder builder = new AlertDialog.Builder(v());
        builder.setTitle("Neue Höhe setzen");
        LinearLayout linearLayout = new LinearLayout(o());
        linearLayout.setGravity(17);
        linearLayout.setLayoutParams(new LinearLayout.LayoutParams(-1, -1));
        TextView textView = new TextView(o());
        textView.setText("L:");
        TextView textView2 = new TextView(o());
        textView2.setText("R:");
        EditText editText = new EditText(o());
        editText.setInputType(2);
        editText.setFilters(new InputFilter[]{new c2("0", "255", v())});
        EditText editText2 = new EditText(o());
        editText2.setInputType(2);
        editText2.setFilters(new InputFilter[]{new c2("0", "255", v())});
        switch (i2) {
            case R.id.current_height /* 2131296654 */:
                builder.setMessage(this.o0.getText());
                editText.setText(this.p0.getText());
                editText2.setText(this.q0.getText());
                linearLayout.addView(textView);
                linearLayout.addView(editText);
                linearLayout.addView(textView2);
                linearLayout.addView(editText2);
                break;
            case R.id.current_height_l /* 2131296655 */:
                builder.setMessage(this.o0.getText());
                editText.setText(this.p0.getText());
                linearLayout.addView(textView);
                linearLayout.addView(editText);
                break;
            case R.id.current_height_r /* 2131296656 */:
                builder.setMessage(this.o0.getText());
                editText2.setText(this.q0.getText());
                linearLayout.addView(textView2);
                linearLayout.addView(editText2);
                break;
            case R.id.start_height /* 2131297317 */:
                builder.setMessage(this.l0.getText());
                editText.setText(this.m0.getText());
                editText2.setText(this.n0.getText());
                linearLayout.addView(textView);
                linearLayout.addView(editText);
                linearLayout.addView(textView2);
                linearLayout.addView(editText2);
                break;
            case R.id.start_height_l /* 2131297318 */:
                builder.setMessage(this.l0.getText());
                editText.setText(this.m0.getText());
                linearLayout.addView(textView);
                linearLayout.addView(editText);
                break;
            case R.id.start_height_r /* 2131297321 */:
                builder.setMessage(this.l0.getText());
                editText2.setText(this.n0.getText());
                linearLayout.addView(textView2);
                linearLayout.addView(editText2);
                break;
        }
        builder.setView(linearLayout);
        builder.setPositiveButton(X(android.R.string.yes), new o(i2, editText, editText2, builder, linearLayout, textView, textView2));
        builder.setNegativeButton(X(android.R.string.cancel), new p());
        builder.show();
    }

    void Y1(boolean z) {
        this.c0.setEnabled(z);
        this.d0.setEnabled(z);
        this.e0.setEnabled(z);
        this.f0.setEnabled(z);
        this.g0.setEnabled(z);
        this.h0.setEnabled(z);
        this.o0.setEnabled(z);
        this.p0.setEnabled(z);
        this.q0.setEnabled(z);
        this.u0.setEnabled(z);
        this.i0.setEnabled(z);
    }

    public void Z1(boolean z, boolean z2, boolean z3) {
        if (!z2 || z3) {
            if (z2 || !z3) {
                if (z) {
                    this.i0.setImageResource(R.drawable.e39_touring_back_up);
                } else {
                    this.i0.setImageResource(R.drawable.e39_touring_back_down);
                }
            } else if (z) {
                this.i0.setImageResource(R.drawable.e39_touring_back_up_r);
            } else {
                this.i0.setImageResource(R.drawable.e39_touring_back_down_r);
            }
        } else if (z) {
            this.i0.setImageResource(R.drawable.e39_touring_back_up_l);
        } else {
            this.i0.setImageResource(R.drawable.e39_touring_back_down_l);
        }
        new Handler().postDelayed(new m(), 1000L);
    }

    void b2() {
        Intent intent = new Intent("de.holeschak.bmw_deep_obd.Action.Command");
        intent.putExtra("action", "new_page:I-BUS_App");
        o().sendBroadcast(intent);
    }

    void c2() {
        Intent intent = new Intent("de.holeschak.bmw_deep_obd.Action.Command");
        intent.putExtra("action", "new_page:EHC");
        o().sendBroadcast(intent);
    }

    public void d2(View view) {
        this.c0 = (Button) view.findViewById(R.id.ha_up);
        this.d0 = (Button) view.findViewById(R.id.ha_down);
        this.e0 = (Button) view.findViewById(R.id.hl_up);
        this.f0 = (Button) view.findViewById(R.id.hl_down);
        this.g0 = (Button) view.findViewById(R.id.hr_up);
        this.h0 = (Button) view.findViewById(R.id.hr_down);
    }

    void e2(View view) {
        this.l0 = (TextView) view.findViewById(R.id.start_height);
        this.m0 = (TextView) view.findViewById(R.id.start_height_l);
        this.n0 = (TextView) view.findViewById(R.id.start_height_r);
        this.o0 = (TextView) view.findViewById(R.id.current_height);
        this.p0 = (TextView) view.findViewById(R.id.current_height_l);
        this.q0 = (TextView) view.findViewById(R.id.current_height_r);
        this.u0 = (EditText) view.findViewById(R.id.new_height_value);
        this.r0 = (TextView) view.findViewById(R.id.start_height_note);
        this.s0 = (TextView) view.findViewById(R.id.engine_note);
        this.t0 = (TextView) view.findViewById(R.id.vehicle_note);
        this.k0 = (ImageView) view.findViewById(R.id.vehicle_moving);
        this.j0 = (ImageView) view.findViewById(R.id.engine_off);
        this.l0.setOnClickListener(this);
        this.l0.setOnLongClickListener(new h());
        this.o0.setOnLongClickListener(new i());
        this.i0.setOnLongClickListener(new j());
        this.i0.setOnTouchListener(new k());
        this.m0.setOnClickListener(this);
        this.n0.setOnClickListener(this);
        this.o0.setOnClickListener(this);
        this.p0.setOnClickListener(this);
        this.q0.setOnClickListener(this);
        this.c0.setOnClickListener(this);
        this.d0.setOnClickListener(this);
        this.e0.setOnClickListener(this);
        this.f0.setOnClickListener(this);
        this.g0.setOnClickListener(this);
        this.h0.setOnClickListener(this);
        this.r0.setOnClickListener(new l());
        this.u0.setFilters(new InputFilter[]{new c2("1", "50", v())});
        this.u0.setTextSize(this.m0.getTextSize());
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (!this.z0) {
            V1();
            return;
        }
        switch (view.getId()) {
            case R.id.current_height /* 2131296654 */:
            case R.id.current_height_l /* 2131296655 */:
            case R.id.current_height_r /* 2131296656 */:
            case R.id.start_height /* 2131297317 */:
            case R.id.start_height_l /* 2131297318 */:
            case R.id.start_height_r /* 2131297321 */:
                X1(view.getId());
                break;
            case R.id.ha_down /* 2131296781 */:
                o1.F(false, Integer.parseInt(this.p0.getText().toString()) - Integer.parseInt(this.u0.getText().toString()), Integer.parseInt(this.q0.getText().toString()) - Integer.parseInt(this.u0.getText().toString()));
                Z1(false, true, true);
                break;
            case R.id.ha_up /* 2131296782 */:
                o1.F(true, Integer.parseInt(this.p0.getText().toString()) + Integer.parseInt(this.u0.getText().toString()), Integer.parseInt(this.q0.getText().toString()) + Integer.parseInt(this.u0.getText().toString()));
                Z1(true, true, true);
                break;
            case R.id.hl_down /* 2131296788 */:
                o1.F(false, Integer.parseInt(this.p0.getText().toString()) - Integer.parseInt(this.u0.getText().toString()), Integer.parseInt(this.q0.getText().toString()));
                Z1(false, true, false);
                break;
            case R.id.hl_up /* 2131296789 */:
                o1.F(true, Integer.parseInt(this.p0.getText().toString()) + Integer.parseInt(this.u0.getText().toString()), Integer.parseInt(this.q0.getText().toString()));
                Z1(true, true, false);
                break;
            case R.id.hr_down /* 2131296794 */:
                o1.F(false, Integer.parseInt(this.p0.getText().toString()), Integer.parseInt(this.q0.getText().toString()) - Integer.parseInt(this.u0.getText().toString()));
                Z1(false, false, true);
                break;
            case R.id.hr_up /* 2131296795 */:
                o1.F(true, Integer.parseInt(this.p0.getText().toString()), Integer.parseInt(this.q0.getText().toString()) + Integer.parseInt(this.u0.getText().toString()));
                Z1(true, false, true);
                break;
        }
        if (this.A0) {
            this.z0 = false;
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(R.layout.height_control, viewGroup, false);
        this.i0 = (ImageView) viewInflate.findViewById(R.id.e39_ha);
        d2(viewInflate);
        e2(viewInflate);
        this.y0 = new e1(o());
        this.k0.setVisibility(8);
        this.t0.setVisibility(8);
        this.k0.clearAnimation();
        return viewInflate;
    }
}
