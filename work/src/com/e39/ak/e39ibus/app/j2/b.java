package com.e39.ak.e39ibus.app.j2;

import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.text.InputFilter;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AlphaAnimation;
import android.view.animation.Animation;
import android.widget.Button;
import android.widget.CompoundButton;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.TextView;
import android.widget.Toast;
import androidx.fragment.app.Fragment;
import com.e39.ak.e39ibus.app.MainActivity;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.UsbService;
import com.e39.ak.e39ibus.app.a2;
import com.e39.ak.e39ibus.app.b2;
import com.e39.ak.e39ibus.app.b3;
import com.e39.ak.e39ibus.app.c2;
import com.e39.ak.e39ibus.app.e1;
import com.e39.ak.e39ibus.app.o1;
import com.e39.ak.e39ibus.app.y0;
import java.util.ArrayList;
import java.util.Objects;

/* JADX INFO: compiled from: Control.java */
/* JADX INFO: loaded from: classes.dex */
public class b extends Fragment {
    static boolean G0;
    static boolean H0;
    static boolean I0;
    public static boolean c0;
    public static boolean d0;
    Animation D1;
    String E1;
    SharedPreferences O0;
    e1 P0;
    Button R0;
    Button S0;
    Button T0;
    Button U0;
    Button V0;
    Button W0;
    Button X0;
    Button Y0;
    Button Z0;
    Button a1;
    CompoundButton b1;
    CompoundButton c1;
    CompoundButton d1;
    CompoundButton e1;
    CompoundButton f1;
    TextView g1;
    boolean h1;
    boolean i1;
    TextView j1;
    TextView k1;
    TextView l1;
    ImageView m1;
    public static int[] e0 = {63, 6, 0, 12, 1, 49, 1, 4};
    public static int[] f0 = {63, 6, 0, 12, 1, 48, 1, 5};
    public static int[] g0 = {63, 6, 0, 12, 2, 49, 1, 7};
    public static int[] h0 = {63, 6, 0, 12, 2, 48, 1, 6};
    public static int[] i0 = {63, 6, 0, 12, 1, 57, 1, 0};
    public static int[] j0 = {63, 6, 0, 12, 1, 58, 1, 0};
    public static int[] k0 = {63, 6, 0, 12, 2, 57, 1, 0};
    public static int[] l0 = {63, 6, 0, 12, 2, 58, 1, 0};
    public static int[] m0 = {63, 5, 155, 12, 5, 0, 0};
    public static int[] n0 = {63, 5, 155, 12, 6, 0, 0};
    public static int[] o0 = {63, 5, 81, 12, 5, 0, 0};
    public static int[] p0 = {63, 5, 81, 12, 6, 0, 0};
    public static int[] q0 = {63, 6, 0, 12, 3, 2, 1, 0};
    public static int[] r0 = {63, 6, 0, 12, 3, 6, 1, 0};
    public static int[] s0 = {63, 6, 0, 12, 1, 25, 1, 0};
    public static int[] t0 = {63, 6, 0, 12, 2, 33, 1, 0};
    public static int[] u0 = {63, 5, 0, 12, 0, 70, 0};
    public static int[] v0 = {63, 5, 0, 12, 0, 68, 0};
    public static int[] w0 = {63, 5, 0, 12, 127, 1, 0};
    public static int[] x0 = {63, 5, 8, 12, 2, 1, 0};
    public static int[] y0 = {63, 5, 0, 12, 83, 1, 0};
    public static int[] z0 = {63, 5, 0, 12, 85, 1, 0};
    public static int[] A0 = {63, 5, 0, 12, 66, 1, 0};
    public static int[] B0 = {63, 5, 0, 12, 67, 1, 0};
    public static int[] C0 = {63, 5, 0, 12, 83, 1, 0};
    public static int[] D0 = {63, 5, 0, 12, 85, 1, 0};
    public static int[] E0 = {63, 5, 0, 12, 66, 1, 0};
    public static int[] F0 = {63, 5, 0, 12, 67, 1, 0};
    static int[] J0 = {63, 5, 0, 12, 131, 1, 0};
    static int[] K0 = {63, 5, 0, 12, 130, 1, 0};
    static int[] L0 = {63, 5, 0, 12, 127, 1, 0};
    static int[] M0 = {63, 6, 156, 12, 0, 227, 0, 0};
    static int[] N0 = {63, 6, 156, 12, 0, 39, 0, 0};
    b2 Q0 = new b2();
    boolean n1 = false;
    int[] o1 = {63, 5, 0, 12, 0, 68, 0};
    int[] p1 = {63, 5, 0, 12, 0, 69, 0};
    int[] q1 = {63, 5, 0, 12, 0, 70, 0};
    int[] r1 = {63, 5, 0, 12, 0, 71, 0};
    int[] s1 = {63, 5, 0, 12, 0, 101, 0};
    int[] t1 = {63, 5, 0, 12, 0, 102, 0};
    int[] u1 = {63, 5, 0, 12, 0, 11, 0};
    int[] v1 = {63, 5, 0, 12, 0, 64, 0};
    int[] w1 = {63, 5, 0, 12, 0, 0, 0};
    int[] x1 = {63, 5, 0, 12, 0, 1, 0};
    int[] y1 = {59, 4, 128, 65, 17, 0};
    int[] z1 = {59, 4, 128, 65, 18, 0};
    ArrayList<String> A1 = new ArrayList<>();
    ArrayList<Byte> B1 = new ArrayList<>();
    long C1 = 10;
    BroadcastReceiver F1 = new k();

    /* JADX INFO: compiled from: Control.java */
    class a implements View.OnClickListener {
        a() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            UsbService.w(o1.l0(b.N0), false);
        }
    }

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.j2.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: Control.java */
    class ViewOnClickListenerC0130b implements View.OnClickListener {
        ViewOnClickListenerC0130b() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            UsbService.w(o1.l0(b.M0), false);
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class c implements View.OnClickListener {
        c() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            b.this.o().z().l().q(R.id.container, new y0()).i();
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class d implements View.OnClickListener {
        d() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            com.e39.ak.e39ibus.app.b1.c cVar = new com.e39.ak.e39ibus.app.b1.c(b.this.v());
            int i2 = MainActivity.y.getInt("LCM CI", 0);
            cVar.f4815f = i2;
            if (i2 < 20) {
                cVar.a(b.this.X(R.string.NoBackupData));
                return;
            }
            if (i2 > 36) {
                cVar.f4814e = "LSZ";
            } else {
                cVar.f4814e = "LCM";
            }
            cVar.g();
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class e implements CompoundButton.OnCheckedChangeListener {
        e() {
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            b bVar = b.this;
            if (bVar.n1) {
                if (com.e39.ak.e39ibus.app.j2.a.D0) {
                    bVar.o().z().l().q(R.id.container, new a2()).i();
                    if (z) {
                        b.this.d1.setChecked(false);
                        return;
                    }
                    return;
                }
                if (z) {
                    UsbService.w(o1.J(), true);
                    b.this.h1 = true;
                } else {
                    UsbService.w(o1.I(), true);
                    b.this.h1 = false;
                }
            }
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class f implements CompoundButton.OnCheckedChangeListener {
        f() {
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            b bVar = b.this;
            if (bVar.n1) {
                if (com.e39.ak.e39ibus.app.j2.a.D0) {
                    bVar.o().z().l().q(R.id.container, new a2()).i();
                    if (z) {
                        b.this.e1.setChecked(false);
                        return;
                    }
                    return;
                }
                if (z) {
                    UsbService.w(o1.L(), true);
                    b.this.i1 = true;
                } else {
                    UsbService.w(o1.K(), true);
                    b.this.i1 = false;
                }
            }
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class g implements CompoundButton.OnCheckedChangeListener {
        g() {
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            b bVar = b.this;
            if (!bVar.n1 || b.c0) {
                return;
            }
            if (com.e39.ak.e39ibus.app.j2.a.D0) {
                bVar.o().z().l().q(R.id.container, new a2()).i();
                if (z) {
                    b.this.b1.setChecked(false);
                    return;
                }
                return;
            }
            if (z) {
                UsbService.w(o1.w1(), true);
            } else {
                UsbService.w(o1.v1(), true);
            }
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class h implements CompoundButton.OnCheckedChangeListener {
        h() {
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            b bVar = b.this;
            if (!bVar.n1 || b.d0) {
                return;
            }
            if (com.e39.ak.e39ibus.app.j2.a.D0) {
                bVar.o().z().l().q(R.id.container, new a2()).i();
                if (z) {
                    b.this.c1.setChecked(false);
                    return;
                }
                return;
            }
            if (z) {
                UsbService.w(o1.y1(), true);
            } else {
                UsbService.w(o1.x1(), true);
            }
            b.H0 = z;
            MainActivity.y.edit().putBoolean("SwitchTimer2", z).apply();
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class i implements View.OnClickListener {
        i() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            b.this.o().z().l().q(R.id.container, new a2()).i();
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class j implements CompoundButton.OnCheckedChangeListener {
        j() {
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            b bVar = b.this;
            if (bVar.n1) {
                if (com.e39.ak.e39ibus.app.j2.a.D0) {
                    bVar.o().z().l().q(R.id.container, new a2()).i();
                    if (z) {
                        b.this.f1.setChecked(false);
                    }
                } else if (z) {
                    UsbService.w(o1.u1(), true);
                } else {
                    UsbService.w(o1.t1(), true);
                }
            }
            b.I0 = z;
            MainActivity.y.edit().putBoolean("SwitchLimit", z).apply();
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class k extends BroadcastReceiver {
        k() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (Objects.equals(intent.getAction(), "com.e39.ak.e39ibus.app.NEW_CONTROL_DATA")) {
                b.this.U1(intent.getIntArrayExtra("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA"));
            }
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class l implements View.OnClickListener {
        l() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (com.e39.ak.e39ibus.app.j2.a.D0) {
                b.this.o().z().l().q(R.id.container, new a2()).i();
            } else {
                if (b.this.o().isFinishing()) {
                    return;
                }
                b.this.V1();
            }
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class m implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ boolean f5342b;

        m(boolean z) {
            this.f5342b = z;
        }

        @Override // java.lang.Runnable
        public void run() {
            b bVar = b.this;
            bVar.n1 = false;
            if (this.f5342b) {
                if (!bVar.b1.isChecked()) {
                    b.this.b1.setChecked(true);
                }
            } else if (bVar.b1.isChecked()) {
                b.this.b1.setChecked(false);
            }
            b.this.n1 = true;
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class n implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ boolean f5344b;

        n(boolean z) {
            this.f5344b = z;
        }

        @Override // java.lang.Runnable
        public void run() {
            b bVar = b.this;
            bVar.n1 = false;
            if (this.f5344b) {
                if (!bVar.c1.isChecked()) {
                    b.this.c1.setChecked(true);
                }
            } else if (bVar.c1.isChecked()) {
                b.this.c1.setChecked(false);
            }
            b.this.n1 = true;
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class o implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ int[] f5346b;

        o(int[] iArr) {
            this.f5346b = iArr;
        }

        @Override // java.lang.Runnable
        public void run() {
            b.this.n1 = false;
            if (o1.D0(this.f5346b[5], 1, 1) == 1 || o1.D0(this.f5346b[5], 0, 3) == 1) {
                b.this.m1.setVisibility(0);
                b.this.m1.clearAnimation();
            }
            if (o1.D0(this.f5346b[5], 1, 0) == 1) {
                b.this.m1.setVisibility(0);
                b bVar = b.this;
                bVar.m1.startAnimation(bVar.D1);
                int i2 = o1.T0;
                if (i2 == 1 || i2 == 3) {
                    b.this.d1.setChecked(true);
                } else {
                    b.this.e1.setChecked(true);
                }
            } else {
                int i3 = o1.T0;
                if (i3 == 1 || i3 == 3) {
                    b.this.d1.setChecked(false);
                } else {
                    b.this.e1.setChecked(false);
                }
            }
            if (o1.D0(this.f5346b[5], 0, 2) == 1) {
                b.this.m1.setVisibility(0);
                b bVar2 = b.this;
                bVar2.m1.startAnimation(bVar2.D1);
                b.this.d1.setChecked(true);
            } else if (b.this.d1.isChecked()) {
                b.this.d1.setChecked(false);
            }
            int i4 = o1.T0;
            if (i4 != 1 && i4 != 3) {
                if (o1.D0(this.f5346b[5], 1, 1) == 1) {
                    if (!b.this.b1.isChecked()) {
                        b.this.b1.setChecked(true);
                    }
                    b bVar3 = b.this;
                    bVar3.Z1(bVar3.j1, "*" + b.this.j1.getText().toString().replace("*", ""));
                } else {
                    if (b.this.b1.isChecked()) {
                        b.this.b1.setChecked(false);
                    }
                    b bVar4 = b.this;
                    TextView textView = bVar4.j1;
                    bVar4.Z1(textView, textView.getText().toString().replace("*", ""));
                }
                if (o1.D0(this.f5346b[5], 0, 3) == 1) {
                    if (!b.this.c1.isChecked()) {
                        b.this.c1.setChecked(true);
                    }
                    b bVar5 = b.this;
                    bVar5.Z1(bVar5.k1, "*" + b.this.k1.getText().toString().replace("*", ""));
                } else {
                    if (b.this.c1.isChecked()) {
                        b.this.c1.setChecked(false);
                    }
                    b bVar6 = b.this;
                    TextView textView2 = bVar6.k1;
                    bVar6.Z1(textView2, textView2.getText().toString().replace("*", ""));
                }
            }
            if (o1.D0(this.f5346b[5], 1, 1) != 1 && o1.D0(this.f5346b[5], 0, 3) != 1 && o1.D0(this.f5346b[5], 1, 0) != 1 && o1.D0(this.f5346b[5], 0, 2) != 1) {
                b.this.m1.setVisibility(4);
                b.this.m1.clearAnimation();
                if (b.this.e1.isChecked()) {
                    b.this.e1.setChecked(false);
                }
                if (b.this.d1.isChecked()) {
                    b.this.d1.setChecked(false);
                }
            }
            b.this.n1 = true;
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class p implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ EditText f5348b;

        p(EditText editText) {
            this.f5348b = editText;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            b.this.E1 = this.f5348b.getText().toString();
            if (b.this.E1.compareTo("") == 0) {
                Toast.makeText(b.this.o(), b.this.o().getResources().getString(R.string.No_Limit), 0).show();
                dialogInterface.dismiss();
                return;
            }
            b.this.f1.setChecked(true);
            if (com.e39.ak.e39ibus.app.j2.a.D0) {
                UsbService.w(b.this.Q0.e(9, false), false);
                b.this.Q0.f();
                b bVar = b.this;
                bVar.Q0.p(bVar.E1);
                b.this.Q0.f();
            } else {
                UsbService.w(o1.n1(Integer.valueOf(b.this.E1).intValue()), true);
            }
            b.this.g1.setText(b.this.E1 + " " + com.e39.ak.e39ibus.app.j2.a.q0);
            MainActivity.y.edit().putString("SpeedLimit", b.this.E1).apply();
            o1.P = b.this.E1;
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class q implements DialogInterface.OnClickListener {
        q() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.cancel();
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class r implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ TextView f5351b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ String f5352c;

        r(TextView textView, String str) {
            this.f5351b = textView;
            this.f5352c = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            this.f5351b.setText(this.f5352c);
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class s implements View.OnClickListener {
        s() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (com.e39.ak.e39ibus.app.j2.a.D0) {
                b.this.o().z().l().q(R.id.container, new a2()).i();
            } else {
                b.c0 = true;
                new b3().show(b.this.o().getFragmentManager(), "TimePicker");
            }
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class t implements View.OnLongClickListener {
        t() {
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            b.this.o().sendBroadcast(new Intent("com.e39.ak.e39ibus.app.usbservice.RTS_LOW"));
            b.this.P0.c("RTS low");
            return true;
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class u implements View.OnClickListener {
        u() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (com.e39.ak.e39ibus.app.j2.a.D0) {
                b.this.o().z().l().q(R.id.container, new a2()).i();
            } else {
                b.d0 = true;
                new b3().show(b.this.o().getFragmentManager(), "TimePicker");
            }
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class v implements View.OnLongClickListener {
        v() {
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            b.this.o().sendBroadcast(new Intent("com.e39.ak.e39ibus.app.usbservice.RTS_HIGH"));
            b.this.P0.c("RTS high");
            return true;
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class w implements View.OnClickListener {
        w() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            new o1.m().start();
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class x implements View.OnLongClickListener {
        x() {
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            b.this.O0.edit().putBoolean(b.this.X(R.string.Key_mirrorfold), true).apply();
            b.this.P0.c(b.this.X(R.string.title_mirror_fold) + " " + b.this.R().getStringArray(R.array.us_sidemark_array)[1]);
            return true;
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class y implements View.OnClickListener {
        y() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            new o1.o().start();
        }
    }

    /* JADX INFO: compiled from: Control.java */
    class z implements View.OnLongClickListener {
        z() {
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            b.this.O0.edit().putBoolean(b.this.X(R.string.Key_mirrorfold), false).apply();
            b.this.P0.c(b.this.X(R.string.title_mirror_fold) + " " + b.this.R().getStringArray(R.array.us_sidemark_array)[0]);
            return true;
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void L0() {
        super.L0();
        Log.i("Control", "paused");
        try {
            b.o.a.a.b(o()).e(this.F1);
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void Q0() {
        super.Q0();
        Log.i("Control", "resumed");
        try {
            T1();
            W1();
            if (this.O0.getBoolean(X(R.string.Key_CDChanger), false)) {
                this.Y0.setVisibility(0);
            } else {
                this.Y0.setVisibility(4);
            }
            b.o.a.a.b(o()).c(this.F1, new IntentFilter("com.e39.ak.e39ibus.app.NEW_CONTROL_DATA"));
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    void T1() {
        int i2;
        int i3;
        String str = MainActivity.x;
        str.hashCode();
        switch (str) {
            case "Yellow":
                i2 = R.drawable.button_border_yellow;
                i3 = R.drawable.button_yellow;
                break;
            case "Red":
                i2 = R.drawable.button_border_red;
                i3 = R.drawable.button_red;
                break;
            case "Blue":
                i2 = R.drawable.button_border_blue;
                i3 = R.drawable.button_blue;
                break;
            case "Green":
                i2 = R.drawable.button_border_green;
                i3 = R.drawable.button_green;
                break;
            case "Light":
                i2 = R.drawable.button_border_light;
                i3 = R.drawable.button_light;
                if (Build.VERSION.SDK_INT >= 23) {
                    this.b1.setTextColor(o().getColor(R.color.black));
                    this.c1.setTextColor(o().getColor(R.color.black));
                    this.d1.setTextColor(o().getColor(R.color.black));
                    this.e1.setTextColor(o().getColor(R.color.black));
                    this.f1.setTextColor(o().getColor(R.color.black));
                    this.l1.setTextColor(o().getColor(R.color.black));
                    this.j1.setTextColor(o().getColor(R.color.black));
                    this.k1.setTextColor(o().getColor(R.color.black));
                    this.g1.setTextColor(o().getColor(R.color.black));
                    this.Y0.setTextColor(o().getColor(R.color.black));
                    if (a0() != null) {
                        a0().setBackgroundColor(o().getColor(R.color.lightgrey));
                    }
                    break;
                } else {
                    this.b1.setTextColor(R().getColor(R.color.black));
                    this.c1.setTextColor(R().getColor(R.color.black));
                    this.d1.setTextColor(R().getColor(R.color.black));
                    this.e1.setTextColor(R().getColor(R.color.black));
                    this.f1.setTextColor(R().getColor(R.color.black));
                    this.l1.setTextColor(R().getColor(R.color.black));
                    this.j1.setTextColor(R().getColor(R.color.black));
                    this.k1.setTextColor(R().getColor(R.color.black));
                    this.g1.setTextColor(R().getColor(R.color.black));
                    if (a0() != null) {
                        a0().setBackgroundColor(R().getColor(R.color.lightgrey));
                    }
                    break;
                }
                break;
            case "White":
                i2 = R.drawable.button_border_white;
                i3 = R.drawable.button_white;
                break;
            default:
                i2 = R.drawable.button_border;
                i3 = R.drawable.button_dark;
                break;
        }
        if (Build.VERSION.SDK_INT >= 23) {
            this.R0.setBackground(o().getDrawable(i2));
            this.S0.setBackground(o().getDrawable(i2));
            this.U0.setBackground(o().getDrawable(i2));
            this.V0.setBackground(o().getDrawable(i2));
            this.Y0.setBackground(o().getDrawable(i2));
            this.W0.setBackground(o().getDrawable(i2));
            this.X0.setBackground(o().getDrawable(i2));
            this.T0.setBackground(o().getDrawable(i2));
            this.a1.setBackground(o().getDrawable(i2));
            this.Z0.setBackground(o().getDrawable(i3));
            return;
        }
        this.R0.setBackground(R().getDrawable(i2));
        this.S0.setBackground(R().getDrawable(i2));
        this.U0.setBackground(R().getDrawable(i2));
        this.V0.setBackground(R().getDrawable(i2));
        this.Y0.setBackground(R().getDrawable(i2));
        this.W0.setBackground(R().getDrawable(i2));
        this.X0.setBackground(R().getDrawable(i2));
        this.T0.setBackground(R().getDrawable(i2));
        this.a1.setBackground(R().getDrawable(i2));
        this.Z0.setBackground(R().getDrawable(i3));
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:26:0x0059  */
    public void U1(int[] iArr) {
        byte b2;
        boolean z2;
        boolean z3;
        int i2;
        boolean z4;
        boolean z5;
        int i3;
        String strM = o1.m(iArr);
        switch (strM) {
            case "AuxVentOn":
                b2 = 6;
                break;
            case "Timer1":
                b2 = 0;
                break;
            case "Timer2":
                b2 = 1;
                break;
            case "AuxVentOff":
                b2 = 5;
                break;
            case "Limit":
                b2 = 2;
                break;
            case "AuxHeatOff":
                b2 = 3;
                break;
            case "AuxHeatOn":
                b2 = 4;
                break;
            default:
                b2 = -1;
                break;
        }
        if (b2 == 0) {
            int i4 = o1.T0;
            if (i4 == 1 || i4 == 3) {
                int i5 = 4;
                while (true) {
                    if (i5 >= iArr.length) {
                        z2 = false;
                    } else if (iArr[i5] == 42) {
                        z2 = true;
                    } else {
                        i5++;
                    }
                }
                o().runOnUiThread(new m(z2));
                z3 = z2;
            } else {
                z3 = false;
            }
            String strReplaceAll = this.Q0.c(iArr, strM).replaceAll("[^\\d:-]", "");
            String strReplaceAll2 = this.Q0.c(iArr, strM).replaceAll("[^A-Z]", "");
            System.out.println(strReplaceAll);
            if (strReplaceAll.length() > 2) {
                if (z3) {
                    strReplaceAll = "*" + strReplaceAll;
                } else if (this.j1.getText().toString().contains("*") && (i2 = o1.T0) != 1 && i2 != 3) {
                    strReplaceAll = "*" + strReplaceAll;
                }
                if (strReplaceAll2.contains("AM")) {
                    strReplaceAll = strReplaceAll + " AM";
                }
                if (strReplaceAll2.contains("PM")) {
                    strReplaceAll = strReplaceAll + " PM";
                }
                Z1(this.j1, strReplaceAll);
            }
        } else if (b2 == 1) {
            int i6 = o1.T0;
            if (i6 == 1 || i6 == 3) {
                int i7 = 4;
                while (true) {
                    if (i7 >= iArr.length) {
                        z4 = false;
                    } else if (iArr[i7] == 42) {
                        z4 = true;
                    } else {
                        i7++;
                    }
                }
                o().runOnUiThread(new n(z4));
                z5 = z4;
            } else {
                z5 = false;
            }
            String strReplaceAll3 = this.Q0.c(iArr, strM).replaceAll("[^\\d:-]", "");
            String strReplaceAll4 = this.Q0.c(iArr, strM).replaceAll("[^A-Z]", "");
            System.out.println(strReplaceAll3);
            if (strReplaceAll3.length() > 2) {
                if (z5) {
                    strReplaceAll3 = "*" + strReplaceAll3;
                } else if (this.k1.getText().toString().contains("*") && (i3 = o1.T0) != 1 && i3 != 3) {
                    strReplaceAll3 = "*" + strReplaceAll3;
                }
                if (strReplaceAll4.contains("AM")) {
                    strReplaceAll3 = strReplaceAll3 + " AM";
                }
                if (strReplaceAll4.contains("PM")) {
                    strReplaceAll3 = strReplaceAll3 + " PM";
                }
                Z1(this.k1, strReplaceAll3);
            }
        } else if (b2 == 2) {
            Z1(this.g1, o1.W(iArr, strM));
        }
        if (iArr[3] == 42) {
            X1(iArr);
        }
    }

    void V1() {
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        builder.setTitle(o().getResources().getString(R.string.Limit));
        builder.setMessage(o().getResources().getString(R.string.Set_Limit));
        EditText editText = new EditText(o());
        editText.setInputType(2);
        editText.setFilters(new InputFilter[]{new c2("0", "255", v())});
        builder.setView(editText);
        builder.setIcon(R.drawable.logo_limit);
        editText.setTextColor(R().getColor(R.color.white));
        builder.setPositiveButton(o().getResources().getString(R.string.updateyes), new p(editText));
        builder.setNegativeButton(o().getResources().getString(R.string.updateno), new q());
        builder.show();
    }

    void W1() {
        int iB = com.e39.ak.e39ibus.app.j2.c.b.b(R());
        Y1(this.l1, iB);
        float f2 = iB;
        this.d1.setTextSize(f2);
        this.e1.setTextSize(f2);
        float f3 = iB - 8;
        this.R0.setTextSize(f3);
        this.S0.setTextSize(f3);
        this.b1.setTextSize(f2);
        this.c1.setTextSize(f2);
        this.U0.setTextSize(f3);
        this.V0.setTextSize(f3);
        this.Y0.setTextSize(f3);
        this.W0.setTextSize(f3);
        this.X0.setTextSize(f3);
        this.f1.setTextSize(f2);
        this.T0.setTextSize(f3);
        Y1(this.j1, iB);
        Y1(this.k1, iB);
    }

    public void X1(int[] iArr) {
        o().runOnUiThread(new o(iArr));
    }

    void Y1(TextView textView, int i2) {
        if (textView != null) {
            textView.setTextSize(2, i2);
        }
    }

    public void Z1(TextView textView, String str) {
        if (textView == null || !f0() || o() == null) {
            return;
        }
        o().runOnUiThread(new r(textView, str));
    }

    @Override // androidx.fragment.app.Fragment
    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        int i2;
        View viewInflate = layoutInflater.inflate(R.layout.fragment_control, viewGroup, false);
        this.O0 = PreferenceManager.getDefaultSharedPreferences(o());
        this.P0 = new e1(o());
        this.d1 = (CompoundButton) viewInflate.findViewById(R.id.switch_auxheat);
        this.e1 = (CompoundButton) viewInflate.findViewById(R.id.switch_auxvent);
        this.R0 = (Button) viewInflate.findViewById(R.id.SetButton_Timer1);
        this.S0 = (Button) viewInflate.findViewById(R.id.SetButton_Timer2);
        this.b1 = (CompoundButton) viewInflate.findViewById(R.id.switch_Timer1);
        this.c1 = (CompoundButton) viewInflate.findViewById(R.id.switch_Timer2);
        this.U0 = (Button) viewInflate.findViewById(R.id.mirror_button1);
        this.V0 = (Button) viewInflate.findViewById(R.id.mirror_button2);
        this.W0 = (Button) viewInflate.findViewById(R.id.top_close);
        this.X0 = (Button) viewInflate.findViewById(R.id.top_open);
        this.Y0 = (Button) viewInflate.findViewById(R.id.cd_changer);
        this.Z0 = (Button) viewInflate.findViewById(R.id.panic);
        this.a1 = (Button) viewInflate.findViewById(R.id.MID);
        this.f1 = (CompoundButton) viewInflate.findViewById(R.id.switchLimit);
        this.T0 = (Button) viewInflate.findViewById(R.id.SetButton_Limit2);
        this.g1 = (TextView) viewInflate.findViewById(R.id.Limit_value);
        this.j1 = (TextView) viewInflate.findViewById(R.id.Timer1_value);
        this.k1 = (TextView) viewInflate.findViewById(R.id.Timer2_value);
        this.l1 = (TextView) viewInflate.findViewById(R.id.mirror);
        this.m1 = (ImageView) viewInflate.findViewById(R.id.auxLED);
        AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
        this.D1 = alphaAnimation;
        alphaAnimation.setDuration(500L);
        this.D1.setStartOffset(20L);
        this.D1.setRepeatMode(2);
        this.D1.setRepeatCount(-1);
        if (com.e39.ak.e39ibus.app.j2.a.D0 || (i2 = o1.T0) == 1 || i2 == 3) {
            this.g1.setVisibility(8);
            this.f1.setVisibility(8);
            this.T0.setVisibility(8);
        }
        this.R0.setOnClickListener(new s());
        this.R0.setOnLongClickListener(new t());
        this.S0.setOnClickListener(new u());
        this.S0.setOnLongClickListener(new v());
        this.U0.setOnClickListener(new w());
        this.U0.setOnLongClickListener(new x());
        this.V0.setOnClickListener(new y());
        this.V0.setOnLongClickListener(new z());
        View viewFindViewById = viewInflate.findViewById(R.id.convertible_control);
        if (this.O0.getBoolean(X(R.string.Key_ConvertibleTop), false)) {
            viewFindViewById.setVisibility(0);
            this.W0.setOnClickListener(new a());
            this.X0.setOnClickListener(new ViewOnClickListenerC0130b());
        } else {
            viewFindViewById.setVisibility(8);
        }
        this.Y0.setOnClickListener(new c());
        this.Z0.setOnClickListener(new d());
        this.d1.setOnCheckedChangeListener(new e());
        this.e1.setOnCheckedChangeListener(new f());
        this.b1.setOnCheckedChangeListener(new g());
        this.c1.setOnCheckedChangeListener(new h());
        this.a1.setOnClickListener(new i());
        this.f1.setOnCheckedChangeListener(new j());
        this.T0.setOnClickListener(new l());
        G0 = MainActivity.y.getBoolean("SwitchTimer1", false);
        H0 = MainActivity.y.getBoolean("SwitchTimer2", false);
        I0 = MainActivity.y.getBoolean("SwitchLimit", false);
        this.n1 = false;
        this.n1 = true;
        o1.P = MainActivity.y.getString("SpeedLimit", "");
        this.g1.setText(o1.P + " " + com.e39.ak.e39ibus.app.j2.a.q0);
        if (MainActivity.y.getBoolean(X(R.string.Key_MirrorButtons), true)) {
            viewInflate.findViewById(R.id.mirror_control).setVisibility(0);
        } else {
            viewInflate.findViewById(R.id.mirror_control).setVisibility(8);
        }
        if (o1.Z) {
            this.d1.setVisibility(0);
        } else {
            this.d1.setVisibility(8);
        }
        if (com.e39.ak.e39ibus.app.j2.a.D0) {
            this.d1.setVisibility(8);
            this.e1.setVisibility(8);
            this.b1.setVisibility(8);
            this.c1.setVisibility(8);
            this.R0.setVisibility(8);
            this.S0.setVisibility(8);
            this.j1.setVisibility(8);
            this.k1.setVisibility(8);
            this.a1.setVisibility(0);
        } else {
            this.f1.setChecked(I0);
        }
        return viewInflate;
    }
}
