package com.e39.ak.e39ibus.app.f1.b;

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
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.SeekBar;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import com.e39.ak.e39ibus.app.MainActivity;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.UsbService;
import com.e39.ak.e39ibus.app.e1;
import com.e39.ak.e39ibus.app.o1;
import com.e39.ak.e39ibus.app.u1;
import java.io.PrintStream;
import java.util.Objects;

/* JADX INFO: compiled from: Equalizer.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends Fragment {
    static boolean c0 = false;
    static boolean d0 = true;
    static int[] e0 = {63, 4, 106, 8, 83, 10};
    static int[] f0 = {63, 4, 106, 8, 69, 28};
    TextView A0;
    TextView B0;
    TextView C0;
    TextView D0;
    com.e39.ak.e39ibus.app.g3.a E0;
    int F0;
    e1 H0;
    SharedPreferences g0;
    SeekBar h0;
    SeekBar i0;
    SeekBar j0;
    SeekBar k0;
    SeekBar l0;
    SeekBar m0;
    SeekBar n0;
    SeekBar o0;
    Button p0;
    Button q0;
    Button r0;
    Button s0;
    Button t0;
    TextView u0;
    TextView v0;
    TextView w0;
    TextView x0;
    TextView y0;
    TextView z0;
    int G0 = 0;
    BroadcastReceiver I0 = new j();

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.f1.b.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: Equalizer.java */
    class C0101a implements SeekBar.OnSeekBarChangeListener {
        C0101a() {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i2, boolean z) {
            PrintStream printStream = System.out;
            StringBuilder sb = new StringBuilder();
            sb.append("Seekbar progress 5kHz ");
            int i3 = i2 * 5;
            sb.append(i3);
            printStream.println(sb.toString());
            if (a.d0) {
                UsbService.w(com.e39.ak.e39ibus.app.f1.a.j(i3), false);
                a.this.v0.setText(String.valueOf(i3));
            }
            a.this.g0.edit().putInt("5kHz", i2).apply();
            a.this.C0.setText(String.valueOf(i3));
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
            a.this.v0.setVisibility(0);
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
            a.this.v0.setVisibility(4);
        }
    }

    /* JADX INFO: compiled from: Equalizer.java */
    class b implements SeekBar.OnSeekBarChangeListener {
        b() {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i2, boolean z) {
            PrintStream printStream = System.out;
            StringBuilder sb = new StringBuilder();
            sb.append("Seekbar progress 12kHz ");
            int i3 = i2 * 5;
            sb.append(i3);
            printStream.println(sb.toString());
            if (a.d0) {
                UsbService.w(com.e39.ak.e39ibus.app.f1.a.e(i3), false);
                a.this.v0.setText(String.valueOf(i3));
            }
            a.this.g0.edit().putInt("12kHz", i2).apply();
            a.this.D0.setText(String.valueOf(i3));
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
            a.this.v0.setVisibility(0);
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
            a.this.v0.setVisibility(4);
        }
    }

    /* JADX INFO: compiled from: Equalizer.java */
    class c implements View.OnClickListener {

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.f1.b.a$c$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: Equalizer.java */
        class RunnableC0102a implements Runnable {
            RunnableC0102a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                u1.f6131e = true;
                Intent intent = new Intent("com.microntek.irkeyDown");
                intent.putExtra("keyCode", 273);
                a.this.o().sendBroadcast(intent);
                try {
                    Thread.sleep(100L);
                } catch (InterruptedException e2) {
                    e2.printStackTrace();
                }
                u1.f6131e = false;
            }
        }

        c() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            a aVar = a.this;
            aVar.w0.setText(String.valueOf(aVar.E0.b() + 1));
            new Thread(new RunnableC0102a()).start();
        }
    }

    /* JADX INFO: compiled from: Equalizer.java */
    class d implements View.OnClickListener {

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.f1.b.a$d$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: Equalizer.java */
        class RunnableC0103a implements Runnable {
            RunnableC0103a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                u1.f6131e = true;
                Intent intent = new Intent("com.microntek.irkeyDown");
                intent.putExtra("keyCode", 281);
                a.this.o().sendBroadcast(intent);
                try {
                    Thread.sleep(100L);
                } catch (InterruptedException e2) {
                    e2.printStackTrace();
                }
                u1.f6131e = false;
            }
        }

        d() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (a.this.E0.b() == 0) {
                a.this.w0.setText(String.valueOf(0));
            } else {
                a aVar = a.this;
                aVar.w0.setText(String.valueOf(aVar.E0.b() - 1));
            }
            new Thread(new RunnableC0103a()).start();
        }
    }

    /* JADX INFO: compiled from: Equalizer.java */
    class e implements SeekBar.OnSeekBarChangeListener {

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.f1.b.a$e$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: Equalizer.java */
        class RunnableC0104a implements Runnable {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ int f5071b;

            RunnableC0104a(int i2) {
                this.f5071b = i2;
            }

            @Override // java.lang.Runnable
            public void run() {
                Intent intent = new Intent("com.microntek.irkeyDown");
                int iB = a.this.E0.b();
                if (iB > this.f5071b) {
                    intent.putExtra("keyCode", 281);
                } else {
                    intent.putExtra("keyCode", 273);
                }
                while (true) {
                    int i2 = this.f5071b;
                    if (iB == i2) {
                        break;
                    }
                    if (iB > i2) {
                        intent.putExtra("keyCode", 281);
                        iB--;
                    } else {
                        intent.putExtra("keyCode", 273);
                        iB++;
                    }
                    if (!a.this.f0() || a.this.o() == null) {
                        break;
                    }
                    a.this.o().sendBroadcast(intent);
                    try {
                        Thread.sleep(30L);
                    } catch (InterruptedException e2) {
                        e2.printStackTrace();
                    }
                }
                try {
                    Thread.sleep(100L);
                } catch (InterruptedException e3) {
                    e3.printStackTrace();
                }
                u1.f6131e = false;
            }
        }

        e() {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i2, boolean z) {
            System.out.println("Seekbar progress volume " + i2);
            a.this.E0.b();
            if (a.d0) {
                new Thread(new RunnableC0104a(i2)).start();
                a.this.v0.setText(String.valueOf(i2));
            }
            a.this.w0.setText(String.valueOf(i2));
            a.this.F0 = i2;
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
            a.this.v0.setVisibility(0);
            u1.f6131e = true;
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
            a.this.v0.setVisibility(4);
        }
    }

    /* JADX INFO: compiled from: Equalizer.java */
    class f implements View.OnClickListener {
        f() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            int i2 = com.e39.ak.e39ibus.app.f1.a.f5060f;
            if (i2 < 15) {
                com.e39.ak.e39ibus.app.f1.a.f5060f = i2;
                int i3 = com.e39.ak.e39ibus.app.f1.a.f5061g + com.e39.ak.e39ibus.app.f1.a.f5060f;
                com.e39.ak.e39ibus.app.f1.a.f5061g = i3;
                if (i3 > 87) {
                    com.e39.ak.e39ibus.app.f1.a.f5061g = 87;
                }
                a.this.g0.edit().putInt(a.this.X(R.string.Key_DSP_start_level), com.e39.ak.e39ibus.app.f1.a.f5061g).apply();
                UsbService.w(com.e39.ak.e39ibus.app.f1.a.b(com.e39.ak.e39ibus.app.f1.a.f5060f, false), false);
            }
            a.this.H0.a();
            a.this.H0.c(a.this.X(R.string.DSP_level_increase) + " " + String.valueOf(com.e39.ak.e39ibus.app.f1.a.f5061g));
        }
    }

    /* JADX INFO: compiled from: Equalizer.java */
    class g implements View.OnClickListener {
        g() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (com.e39.ak.e39ibus.app.f1.a.f5060f > 0) {
                int i2 = com.e39.ak.e39ibus.app.f1.a.f5061g - com.e39.ak.e39ibus.app.f1.a.f5060f;
                com.e39.ak.e39ibus.app.f1.a.f5061g = i2;
                if (i2 < 0) {
                    com.e39.ak.e39ibus.app.f1.a.f5061g = 0;
                }
                com.e39.ak.e39ibus.app.f1.a.f5060f = com.e39.ak.e39ibus.app.f1.a.f5060f;
                a.this.g0.edit().putInt(a.this.X(R.string.Key_DSP_start_level), com.e39.ak.e39ibus.app.f1.a.f5061g).apply();
                UsbService.w(com.e39.ak.e39ibus.app.f1.a.b(com.e39.ak.e39ibus.app.f1.a.f5060f, true), false);
            }
            a.this.H0.a();
            a.this.H0.c(a.this.X(R.string.DSP_level_decrease) + " " + String.valueOf(com.e39.ak.e39ibus.app.f1.a.f5061g));
        }
    }

    /* JADX INFO: compiled from: Equalizer.java */
    class h implements SeekBar.OnSeekBarChangeListener {

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.f1.b.a$h$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: Equalizer.java */
        class RunnableC0105a implements Runnable {

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            final /* synthetic */ int f5076b;

            RunnableC0105a(int i2) {
                this.f5076b = i2;
            }

            @Override // java.lang.Runnable
            public void run() {
                com.e39.ak.e39ibus.app.f1.a.c(this.f5076b);
            }
        }

        h() {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i2, boolean z) {
            System.out.println("Seekbar progress volume " + i2);
            int i3 = com.e39.ak.e39ibus.app.f1.a.f5061g;
            com.e39.ak.e39ibus.app.f1.a.f5061g = i2;
            if (a.d0) {
                new Thread(new RunnableC0105a(i3)).start();
                a.this.v0.setText(String.valueOf(i2));
            }
            a.this.g0.edit().putInt(a.this.X(R.string.Key_DSP_start_level), com.e39.ak.e39ibus.app.f1.a.f5061g).apply();
            a.this.F0 = i2;
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
            a.this.v0.setVisibility(0);
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
            a.this.v0.setVisibility(4);
        }
    }

    /* JADX INFO: compiled from: Equalizer.java */
    class i implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ int[] f5078b;

        i(int[] iArr) {
            this.f5078b = iArr;
        }

        /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
        /* JADX WARN: Code duplicated, block: B:110:0x02f6  */
        /* JADX WARN: Code duplicated, block: B:135:0x0358  */
        /* JADX WARN: Code duplicated, block: B:160:0x03ba  */
        /* JADX WARN: Code duplicated, block: B:185:0x041c  */
        /* JADX WARN: Code duplicated, block: B:35:0x01d2  */
        /* JADX WARN: Code duplicated, block: B:60:0x0234  */
        /* JADX WARN: Code duplicated, block: B:85:0x0296  */
        @Override // java.lang.Runnable
        public void run() {
            int i2;
            int i3;
            int i4;
            int i5;
            int i6;
            int i7;
            int i8;
            a.d0 = false;
            switch (this.f5078b[4]) {
                case 1:
                    a aVar = a.this;
                    aVar.u0.setText(aVar.R().getString(R.string.Concert_hall));
                    a.this.U1();
                    a.this.g0.edit().putString("DSP-Memo", a.this.R().getString(R.string.Concert_hall)).apply();
                    break;
                case 2:
                    a aVar2 = a.this;
                    aVar2.u0.setText(aVar2.R().getString(R.string.Jazzclub));
                    a.this.U1();
                    a.this.g0.edit().putString("DSP-Memo", a.this.R().getString(R.string.Jazzclub)).apply();
                    break;
                case 3:
                    a aVar3 = a.this;
                    aVar3.u0.setText(aVar3.R().getString(R.string.Cathedral));
                    a.this.U1();
                    a.this.g0.edit().putString("DSP-Memo", a.this.R().getString(R.string.Cathedral)).apply();
                    break;
                case 4:
                    a aVar4 = a.this;
                    aVar4.u0.setText(aVar4.R().getString(R.string.save1));
                    a.this.V1();
                    a.this.g0.edit().putString("DSP-Memo", a.this.R().getString(R.string.save1)).apply();
                    break;
                case 5:
                    a aVar5 = a.this;
                    aVar5.u0.setText(aVar5.R().getString(R.string.save2));
                    a.this.V1();
                    a.this.g0.edit().putString("DSP-Memo", a.this.R().getString(R.string.save2)).apply();
                    break;
                case 6:
                    a aVar6 = a.this;
                    aVar6.u0.setText(aVar6.R().getString(R.string.save3));
                    a.this.V1();
                    a.this.g0.edit().putString("DSP-Memo", a.this.R().getString(R.string.save3)).apply();
                    break;
            }
            a.this.g0.edit().putInt("room", this.f5078b[5]).apply();
            a.this.g0.edit().putInt("echo", this.f5078b[6] - 32).apply();
            int i9 = this.f5078b[7];
            switch (i9) {
                case 0:
                    i2 = 50;
                    break;
                case 1:
                    i2 = 55;
                    break;
                case 2:
                    i2 = 60;
                    break;
                case 3:
                    i2 = 65;
                    break;
                case 4:
                    i2 = 70;
                    break;
                case 5:
                    i2 = 75;
                    break;
                case 6:
                    i2 = 80;
                    break;
                case 7:
                    i2 = 85;
                    break;
                case 8:
                    i2 = 90;
                    break;
                case 9:
                    i2 = 95;
                    break;
                case 10:
                    i2 = 100;
                    break;
                default:
                    switch (i9) {
                        case 17:
                            i2 = 45;
                            break;
                        case 18:
                            i2 = 40;
                            break;
                        case 19:
                            i2 = 35;
                            break;
                        case 20:
                            i2 = 30;
                            break;
                        case 21:
                            i2 = 25;
                            break;
                        case 22:
                            i2 = 20;
                            break;
                        case 23:
                            i2 = 15;
                            break;
                        case 24:
                            i2 = 10;
                            break;
                        case 25:
                            i2 = 5;
                            break;
                        case 26:
                            i2 = 26;
                            break;
                        default:
                            i2 = 50;
                            break;
                    }
                    break;
            }
            int i10 = i2 / 5;
            a.this.h0.setProgress(i10);
            a.this.g0.edit().putInt("80Hz", i10).apply();
            int i11 = this.f5078b[8];
            switch (i11) {
                case 32:
                    i3 = 50;
                    break;
                case 33:
                    i3 = 55;
                    break;
                case 34:
                    i3 = 60;
                    break;
                case 35:
                    i3 = 65;
                    break;
                case 36:
                    i3 = 70;
                    break;
                case 37:
                    i3 = 75;
                    break;
                case 38:
                    i3 = 80;
                    break;
                case 39:
                    i3 = 85;
                    break;
                case 40:
                    i3 = 90;
                    break;
                case 41:
                    i3 = 95;
                    break;
                case 42:
                    i3 = 100;
                    break;
                default:
                    switch (i11) {
                        case 49:
                            i3 = 45;
                            break;
                        case 50:
                            i3 = 40;
                            break;
                        case 51:
                            i3 = 35;
                            break;
                        case 52:
                            i3 = 30;
                            break;
                        case 53:
                            i3 = 25;
                            break;
                        case 54:
                            i3 = 20;
                            break;
                        case 55:
                            i3 = 15;
                            break;
                        case 56:
                            i3 = 10;
                            break;
                        case 57:
                            i3 = 5;
                            break;
                        case 58:
                            i3 = 0;
                            break;
                        default:
                            i3 = 50;
                            break;
                    }
                    break;
            }
            int i12 = i3 / 5;
            a.this.i0.setProgress(i12);
            a.this.g0.edit().putInt("200Hz", i12).apply();
            int i13 = this.f5078b[9];
            switch (i13) {
                case 64:
                    i4 = 50;
                    break;
                case 65:
                    i4 = 55;
                    break;
                case 66:
                    i4 = 60;
                    break;
                case 67:
                    i4 = 65;
                    break;
                case 68:
                    i4 = 70;
                    break;
                case 69:
                    i4 = 75;
                    break;
                case 70:
                    i4 = 80;
                    break;
                case 71:
                    i4 = 85;
                    break;
                case 72:
                    i4 = 90;
                    break;
                case 73:
                    i4 = 95;
                    break;
                case 74:
                    i4 = 100;
                    break;
                default:
                    switch (i13) {
                        case 81:
                            i4 = 45;
                            break;
                        case 82:
                            i4 = 40;
                            break;
                        case 83:
                            i4 = 35;
                            break;
                        case 84:
                            i4 = 30;
                            break;
                        case 85:
                            i4 = 25;
                            break;
                        case 86:
                            i4 = 20;
                            break;
                        case 87:
                            i4 = 15;
                            break;
                        case 88:
                            i4 = 10;
                            break;
                        case 89:
                            i4 = 5;
                            break;
                        case 90:
                            i4 = 0;
                            break;
                        default:
                            i4 = 50;
                            break;
                    }
                    break;
            }
            int i14 = i4 / 5;
            a.this.j0.setProgress(i14);
            a.this.g0.edit().putInt("500Hz", i14).apply();
            int i15 = this.f5078b[10];
            switch (i15) {
                case 96:
                    i5 = 50;
                    break;
                case 97:
                    i5 = 55;
                    break;
                case 98:
                    i5 = 60;
                    break;
                case 99:
                    i5 = 65;
                    break;
                case 100:
                    i5 = 70;
                    break;
                case 101:
                    i5 = 75;
                    break;
                case 102:
                    i5 = 80;
                    break;
                case 103:
                    i5 = 85;
                    break;
                case 104:
                    i5 = 90;
                    break;
                case 105:
                    i5 = 95;
                    break;
                case 106:
                    i5 = 100;
                    break;
                default:
                    switch (i15) {
                        case 113:
                            i5 = 45;
                            break;
                        case 114:
                            i5 = 40;
                            break;
                        case 115:
                            i5 = 35;
                            break;
                        case 116:
                            i5 = 30;
                            break;
                        case 117:
                            i5 = 25;
                            break;
                        case 118:
                            i5 = 20;
                            break;
                        case 119:
                            i5 = 15;
                            break;
                        case 120:
                            i5 = 10;
                            break;
                        case 121:
                            i5 = 5;
                            break;
                        case 122:
                            i5 = 0;
                            break;
                        default:
                            i5 = 50;
                            break;
                    }
                    break;
            }
            int i16 = i5 / 5;
            a.this.k0.setProgress(i16);
            a.this.g0.edit().putInt("1kHz", i16).apply();
            int i17 = this.f5078b[11];
            switch (i17) {
                case 128:
                    i6 = 50;
                    break;
                case 129:
                    i6 = 55;
                    break;
                case 130:
                    i6 = 60;
                    break;
                case 131:
                    i6 = 65;
                    break;
                case 132:
                    i6 = 70;
                    break;
                case 133:
                    i6 = 75;
                    break;
                case 134:
                    i6 = 80;
                    break;
                case 135:
                    i6 = 85;
                    break;
                case 136:
                    i6 = 90;
                    break;
                case 137:
                    i6 = 95;
                    break;
                case 138:
                    i6 = 100;
                    break;
                default:
                    switch (i17) {
                        case 145:
                            i6 = 45;
                            break;
                        case 146:
                            i6 = 40;
                            break;
                        case 147:
                            i6 = 35;
                            break;
                        case 148:
                            i6 = 30;
                            break;
                        case 149:
                            i6 = 25;
                            break;
                        case 150:
                            i6 = 20;
                            break;
                        case 151:
                            i6 = 15;
                            break;
                        case 152:
                            i6 = 10;
                            break;
                        case 153:
                            i6 = 5;
                            break;
                        case 154:
                            i6 = 0;
                            break;
                        default:
                            i6 = 50;
                            break;
                    }
                    break;
            }
            int i18 = i6 / 5;
            a.this.l0.setProgress(i18);
            a.this.g0.edit().putInt("2kHz", i18).apply();
            int i19 = this.f5078b[12];
            switch (i19) {
                case 160:
                    i7 = 50;
                    break;
                case 161:
                    i7 = 55;
                    break;
                case 162:
                    i7 = 60;
                    break;
                case 163:
                    i7 = 65;
                    break;
                case 164:
                    i7 = 70;
                    break;
                case 165:
                    i7 = 75;
                    break;
                case 166:
                    i7 = 80;
                    break;
                case 167:
                    i7 = 85;
                    break;
                case 168:
                    i7 = 90;
                    break;
                case 169:
                    i7 = 95;
                    break;
                case 170:
                    i7 = 100;
                    break;
                default:
                    switch (i19) {
                        case 177:
                            i7 = 45;
                            break;
                        case 178:
                            i7 = 40;
                            break;
                        case 179:
                            i7 = 35;
                            break;
                        case 180:
                            i7 = 30;
                            break;
                        case 181:
                            i7 = 25;
                            break;
                        case 182:
                            i7 = 20;
                            break;
                        case 183:
                            i7 = 15;
                            break;
                        case 184:
                            i7 = 10;
                            break;
                        case 185:
                            i7 = 5;
                            break;
                        case 186:
                            i7 = 0;
                            break;
                        default:
                            i7 = 50;
                            break;
                    }
                    break;
            }
            int i20 = i7 / 5;
            a.this.m0.setProgress(i20);
            a.this.g0.edit().putInt("5kHz", i20).apply();
            int i21 = this.f5078b[13];
            switch (i21) {
                case 192:
                    i8 = 50;
                    break;
                case 193:
                    i8 = 55;
                    break;
                case 194:
                    i8 = 60;
                    break;
                case 195:
                    i8 = 65;
                    break;
                case 196:
                    i8 = 70;
                    break;
                case 197:
                    i8 = 75;
                    break;
                case 198:
                    i8 = 80;
                    break;
                case 199:
                    i8 = 85;
                    break;
                case 200:
                    i8 = 90;
                    break;
                case 201:
                    i8 = 95;
                    break;
                case 202:
                    i8 = 100;
                    break;
                default:
                    switch (i21) {
                        case 209:
                            i8 = 45;
                            break;
                        case 210:
                            i8 = 40;
                            break;
                        case 211:
                            i8 = 35;
                            break;
                        case 212:
                            i8 = 30;
                            break;
                        case 213:
                            i8 = 25;
                            break;
                        case 214:
                            i8 = 20;
                            break;
                        case 215:
                            i8 = 15;
                            break;
                        case 216:
                            i8 = 10;
                            break;
                        case 217:
                            i8 = 5;
                            break;
                        case 218:
                            i8 = 0;
                            break;
                        default:
                            i8 = 50;
                            break;
                    }
                    break;
            }
            int i22 = i8 / 5;
            a.this.n0.setProgress(i22);
            a.this.g0.edit().putInt("12kHz", i22).apply();
            a.d0 = true;
        }
    }

    /* JADX INFO: compiled from: Equalizer.java */
    class j extends BroadcastReceiver {
        j() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (Objects.equals(intent.getAction(), "com.e39.ak.e39ibus.app.NEW_DSP_DATA")) {
                if (intent.hasExtra("com.e39.ak.e39ibus.app.NEW_DSP_VOLUME")) {
                    a.this.b2(intent.getIntExtra("com.e39.ak.e39ibus.app.NEW_DSP_VOLUME", 0));
                }
                if (intent.hasExtra("com.e39.ak.e39ibus.app.NEW_DSP_EQ_DATA")) {
                    a.this.W1(intent.getIntArrayExtra("com.e39.ak.e39ibus.app.NEW_DSP_EQ_DATA"));
                }
            }
        }
    }

    /* JADX INFO: compiled from: Equalizer.java */
    class k implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ ArrayAdapter f5081b;

        k(ArrayAdapter arrayAdapter) {
            this.f5081b = arrayAdapter;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            if (i2 == 0) {
                UsbService.w(com.e39.ak.e39ibus.app.f1.a.l, true);
                return;
            }
            if (i2 == 1) {
                UsbService.w(com.e39.ak.e39ibus.app.f1.a.m, true);
                return;
            }
            if (i2 == 2) {
                UsbService.w(com.e39.ak.e39ibus.app.f1.a.n, true);
                return;
            }
            if (i2 == 3) {
                UsbService.w(com.e39.ak.e39ibus.app.f1.a.o, true);
            } else if (i2 == 4) {
                UsbService.w(com.e39.ak.e39ibus.app.f1.a.p, true);
            } else {
                if (i2 != 5) {
                    return;
                }
                UsbService.w(com.e39.ak.e39ibus.app.f1.a.q, true);
            }
        }
    }

    /* JADX INFO: compiled from: Equalizer.java */
    class l implements DialogInterface.OnClickListener {
        l() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            if (i2 == 0) {
                UsbService.w(o1.l0(com.e39.ak.e39ibus.app.f1.a.f5058d), false);
                a aVar = a.this;
                aVar.H0.c(aVar.X(R.string.DSP_set_tuner));
                a.this.g0.edit().putString("DSP Source", "Tuner").apply();
            } else if (i2 == 1) {
                UsbService.w(o1.l0(com.e39.ak.e39ibus.app.f1.a.f5059e), false);
                a aVar2 = a.this;
                aVar2.H0.c(aVar2.X(R.string.DSP_set_cd));
                a.this.g0.edit().putString("DSP Source", "CD").apply();
            }
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: Equalizer.java */
    class m implements View.OnClickListener {
        m() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            a.this.X1();
        }
    }

    /* JADX INFO: compiled from: Equalizer.java */
    class n implements View.OnClickListener {
        n() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            a.this.Y1();
        }
    }

    /* JADX INFO: compiled from: Equalizer.java */
    class o implements View.OnClickListener {

        /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.f1.b.a$o$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: Equalizer.java */
        class RunnableC0106a implements Runnable {
            RunnableC0106a() {
            }

            @Override // java.lang.Runnable
            public void run() {
                com.e39.ak.e39ibus.app.f1.a.a();
            }
        }

        o() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            new Thread(new RunnableC0106a()).start();
            a aVar = a.this;
            aVar.H0.c(aVar.X(R.string.DSPStartsend));
        }
    }

    /* JADX INFO: compiled from: Equalizer.java */
    class p implements SeekBar.OnSeekBarChangeListener {
        p() {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i2, boolean z) {
            PrintStream printStream = System.out;
            StringBuilder sb = new StringBuilder();
            sb.append("Seekbar progress 80kHz ");
            int i3 = i2 * 5;
            sb.append(i3);
            printStream.println(sb.toString());
            if (a.d0) {
                UsbService.w(com.e39.ak.e39ibus.app.f1.a.k(i3), false);
                a.this.v0.setText(String.valueOf(i3));
            }
            a.this.g0.edit().putInt("80Hz", i2).apply();
            a.this.x0.setText(String.valueOf(i3));
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
            a.this.v0.setVisibility(0);
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
            a.this.v0.setVisibility(4);
        }
    }

    /* JADX INFO: compiled from: Equalizer.java */
    class q implements SeekBar.OnSeekBarChangeListener {
        q() {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i2, boolean z) {
            PrintStream printStream = System.out;
            StringBuilder sb = new StringBuilder();
            sb.append("Seekbar progress 200kHz ");
            int i3 = i2 * 5;
            sb.append(i3);
            printStream.println(sb.toString());
            if (a.d0) {
                UsbService.w(com.e39.ak.e39ibus.app.f1.a.g(i3), false);
                a.this.v0.setText(String.valueOf(i3));
            }
            a.this.g0.edit().putInt("200Hz", i2).apply();
            a.this.y0.setText(String.valueOf(i3));
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
            a.this.v0.setVisibility(0);
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
            a.this.v0.setVisibility(4);
        }
    }

    /* JADX INFO: compiled from: Equalizer.java */
    class r implements SeekBar.OnSeekBarChangeListener {
        r() {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i2, boolean z) {
            PrintStream printStream = System.out;
            StringBuilder sb = new StringBuilder();
            sb.append("Seekbar progress 500kHz ");
            int i3 = i2 * 5;
            sb.append(i3);
            printStream.println(sb.toString());
            if (a.d0) {
                UsbService.w(com.e39.ak.e39ibus.app.f1.a.i(i3), false);
                a.this.v0.setText(String.valueOf(i3));
            }
            a.this.g0.edit().putInt("500Hz", i2).apply();
            a.this.z0.setText(String.valueOf(i3));
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
            a.this.v0.setVisibility(0);
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
            a.this.v0.setVisibility(4);
        }
    }

    /* JADX INFO: compiled from: Equalizer.java */
    class s implements SeekBar.OnSeekBarChangeListener {
        s() {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i2, boolean z) {
            PrintStream printStream = System.out;
            StringBuilder sb = new StringBuilder();
            sb.append("Seekbar progress 1kHz ");
            int i3 = i2 * 5;
            sb.append(i3);
            printStream.println(sb.toString());
            if (a.d0) {
                UsbService.w(com.e39.ak.e39ibus.app.f1.a.f(i3), false);
                a.this.v0.setText(String.valueOf(i3));
            }
            a.this.g0.edit().putInt("1kHz", i2).apply();
            a.this.A0.setText(String.valueOf(i3));
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
            a.this.v0.setVisibility(0);
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
            a.this.v0.setVisibility(4);
        }
    }

    /* JADX INFO: compiled from: Equalizer.java */
    class t implements SeekBar.OnSeekBarChangeListener {
        t() {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i2, boolean z) {
            PrintStream printStream = System.out;
            StringBuilder sb = new StringBuilder();
            sb.append("Seekbar progress 2kHz ");
            int i3 = i2 * 5;
            sb.append(i3);
            printStream.println(sb.toString());
            if (a.d0) {
                UsbService.w(com.e39.ak.e39ibus.app.f1.a.h(i3), false);
                a.this.v0.setText(String.valueOf(i3));
            }
            a.this.g0.edit().putInt("2kHz", i2).apply();
            a.this.B0.setText(String.valueOf(i3));
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
            a.this.v0.setVisibility(0);
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
            a.this.v0.setVisibility(4);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void L0() {
        super.L0();
        Log.i("Equalizer", "resumed");
        try {
            b.o.a.a.b(o()).e(this.I0);
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void Q0() {
        super.Q0();
        Log.i("Equalizer", "paused");
        try {
            b.o.a.a.b(o()).c(this.I0, new IntentFilter("com.e39.ak.e39ibus.app.NEW_DSP_DATA"));
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        if (this.g0.getBoolean(X(R.string.Key_FixedRadioVolume), false) && this.g0.getBoolean(X(R.string.Key_PX5PX3Device), true)) {
            b2(this.E0.b());
        } else {
            b2(this.g0.getInt(X(R.string.Key_DSP_start_level), 40));
        }
        String string = this.g0.getString("DSP-Memo", X(R.string.save1));
        d0 = true;
        this.u0.setText(string);
        if (Objects.equals(string, R().getString(R.string.Concert_hall))) {
            U1();
            UsbService.w(com.e39.ak.e39ibus.app.f1.a.l, false);
        }
        if (Objects.equals(string, R().getString(R.string.Jazzclub))) {
            U1();
            UsbService.w(com.e39.ak.e39ibus.app.f1.a.m, false);
        }
        if (Objects.equals(string, R().getString(R.string.Cathedral))) {
            U1();
            UsbService.w(com.e39.ak.e39ibus.app.f1.a.n, false);
        }
        if (Objects.equals(string, R().getString(R.string.save1))) {
            V1();
            UsbService.w(com.e39.ak.e39ibus.app.f1.a.o, false);
        }
        if (Objects.equals(string, R().getString(R.string.save2))) {
            V1();
            UsbService.w(com.e39.ak.e39ibus.app.f1.a.p, false);
        }
        if (Objects.equals(string, R().getString(R.string.save3))) {
            V1();
            UsbService.w(com.e39.ak.e39ibus.app.f1.a.q, false);
        }
        if (this.g0.getBoolean(X(R.string.Key_DSPEqualizerValues), false)) {
            this.w0.setVisibility(0);
            this.x0.setVisibility(0);
            this.y0.setVisibility(0);
            this.z0.setVisibility(0);
            this.A0.setVisibility(0);
            this.B0.setVisibility(0);
            this.C0.setVisibility(0);
            this.D0.setVisibility(0);
            return;
        }
        this.w0.setVisibility(8);
        this.x0.setVisibility(8);
        this.y0.setVisibility(8);
        this.z0.setVisibility(8);
        this.A0.setVisibility(8);
        this.B0.setVisibility(8);
        this.C0.setVisibility(8);
        this.D0.setVisibility(8);
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    void T1(View view) {
        int i2;
        int i3;
        int i4;
        int i5;
        String string = this.g0.getString(X(R.string.Key_Theme), "Dark");
        string.hashCode();
        byte b2 = -1;
        switch (string.hashCode()) {
            case -1650372460:
                if (string.equals("Yellow")) {
                    b2 = 0;
                }
                break;
            case 82033:
                if (string.equals("Red")) {
                    b2 = 1;
                }
                break;
            case 2073722:
                if (string.equals("Blue")) {
                    b2 = 2;
                }
                break;
            case 69066467:
                if (string.equals("Green")) {
                    b2 = 3;
                }
                break;
            case 73417974:
                if (string.equals("Light")) {
                    b2 = 4;
                }
                break;
            case 83549193:
                if (string.equals("White")) {
                    b2 = 5;
                }
                break;
        }
        int i6 = R.color.white;
        switch (b2) {
            case 0:
                i2 = R.drawable.button_yellow;
                i3 = R.drawable.seekbar_background_yellow;
                i4 = R.drawable.seekbar_background_volume_yellow;
                i5 = R.drawable.custom_thumb_yellow;
                break;
            case 1:
                i2 = R.drawable.button_border_red;
                i3 = R.drawable.seekbar_background_red;
                i4 = R.drawable.seekbar_background_volume_red;
                i5 = R.drawable.custom_thumb_red;
                break;
            case 2:
                i2 = R.drawable.button_border_blue;
                i3 = R.drawable.seekbar_background_blue;
                i4 = R.drawable.seekbar_background_volume_blue;
                i5 = R.drawable.custom_thumb_blue;
                break;
            case 3:
                i2 = R.drawable.button_green;
                i3 = R.drawable.seekbar_background_green;
                i4 = R.drawable.seekbar_background_volume_green;
                i5 = R.drawable.custom_thumb_green;
                break;
            case 4:
                i2 = R.drawable.button_border_light;
                i6 = R.color.black;
                i3 = R.drawable.seekbar_background_light;
                i4 = R.drawable.seekbar_background_volume_light;
                i5 = R.drawable.custom_thumb_light;
                break;
            case 5:
                i2 = R.drawable.button_border_white;
                i3 = R.drawable.seekbar_background_white;
                i4 = R.drawable.seekbar_background_volume_white;
                i5 = R.drawable.custom_thumb_white;
                break;
            default:
                i2 = R.drawable.button_border;
                i3 = R.drawable.seekbar_background;
                i4 = R.drawable.seekbar_background_volume;
                i5 = R.drawable.custom_thumb;
                break;
        }
        if (Build.VERSION.SDK_INT >= 23) {
            this.r0.setBackground(o().getDrawable(i2));
            this.s0.setBackground(o().getDrawable(i2));
            this.t0.setBackground(o().getDrawable(i2));
            Button button = this.q0;
            if (button != null && this.p0 != null) {
                button.setBackground(o().getDrawable(i2));
                this.p0.setBackground(o().getDrawable(i2));
            }
        } else {
            this.r0.setBackground(R().getDrawable(i2));
            this.s0.setBackground(R().getDrawable(i2));
            this.t0.setBackground(R().getDrawable(i2));
            Button button2 = this.q0;
            if (button2 != null && this.p0 != null) {
                button2.setBackground(R().getDrawable(i2));
                this.p0.setBackground(R().getDrawable(i2));
            }
        }
        this.o0.setThumb(R().getDrawable(i5));
        this.k0.setThumb(R().getDrawable(i5));
        this.l0.setThumb(R().getDrawable(i5));
        this.m0.setThumb(R().getDrawable(i5));
        this.n0.setThumb(R().getDrawable(i5));
        this.h0.setThumb(R().getDrawable(i5));
        this.i0.setThumb(R().getDrawable(i5));
        this.j0.setThumb(R().getDrawable(i5));
        this.o0.setProgressDrawable(R().getDrawable(i4));
        this.k0.setProgressDrawable(R().getDrawable(i3));
        this.l0.setProgressDrawable(R().getDrawable(i3));
        this.m0.setProgressDrawable(R().getDrawable(i3));
        this.n0.setProgressDrawable(R().getDrawable(i3));
        this.h0.setProgressDrawable(R().getDrawable(i3));
        this.i0.setProgressDrawable(R().getDrawable(i3));
        this.j0.setProgressDrawable(R().getDrawable(i3));
        new com.e39.ak.e39ibus.app.j2.c.b().a((ViewGroup) view, androidx.core.content.a.c(v(), i6));
    }

    public void U1() {
        this.h0.setEnabled(false);
        this.i0.setEnabled(false);
        this.j0.setEnabled(false);
        this.k0.setEnabled(false);
        this.l0.setEnabled(false);
        this.m0.setEnabled(false);
        this.n0.setEnabled(false);
    }

    public void V1() {
        this.h0.setEnabled(true);
        this.i0.setEnabled(true);
        this.j0.setEnabled(true);
        this.k0.setEnabled(true);
        this.l0.setEnabled(true);
        this.m0.setEnabled(true);
        this.n0.setEnabled(true);
    }

    public void W1(int[] iArr) {
        o().runOnUiThread(new i(iArr));
    }

    public void X1() {
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        builder.setTitle(X(R.string.DSPSource));
        builder.setSingleChoiceItems(new String[]{X(R.string.DSPTuner), X(R.string.CDChanger)}, !this.g0.getString("DSP Source", "Tuner").equals("Tuner") ? 1 : 0, new l());
        builder.show();
    }

    public void Y1() {
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        LayoutInflater.from(o());
        ArrayAdapter arrayAdapter = new ArrayAdapter(o(), android.R.layout.select_dialog_item);
        arrayAdapter.add(R().getString(R.string.Concert_hall));
        arrayAdapter.add(R().getString(R.string.Jazzclub));
        arrayAdapter.add(R().getString(R.string.Cathedral));
        arrayAdapter.add(R().getString(R.string.save1));
        arrayAdapter.add(R().getString(R.string.save2));
        arrayAdapter.add(R().getString(R.string.save3));
        builder.setAdapter(arrayAdapter, new k(arrayAdapter));
        builder.show();
    }

    void Z1(View view) {
        Button button = (Button) view.findViewById(R.id.DSP_Source);
        this.r0 = button;
        button.setOnClickListener(new m());
        TextView textView = (TextView) view.findViewById(R.id.currentmemo);
        this.u0 = textView;
        textView.setTextSize(com.e39.ak.e39ibus.app.j2.c.b.b(R()));
        this.v0 = (TextView) view.findViewById(R.id.currentprogress);
        this.t0 = (Button) view.findViewById(R.id.DSP_Start);
        this.p0 = (Button) view.findViewById(R.id.DSP_increase_volume);
        this.q0 = (Button) view.findViewById(R.id.DSP_decrease_volume);
        this.s0 = (Button) view.findViewById(R.id.DSP_Memo_Button);
        this.k0 = (SeekBar) view.findViewById(R.id.seekBar_1kHz);
        this.l0 = (SeekBar) view.findViewById(R.id.seekBar_2kHz);
        this.m0 = (SeekBar) view.findViewById(R.id.seekBar_5kHz);
        this.n0 = (SeekBar) view.findViewById(R.id.seekBar_12kHz);
        this.h0 = (SeekBar) view.findViewById(R.id.seekBar_80Hz);
        this.i0 = (SeekBar) view.findViewById(R.id.seekBar_200Hz);
        this.j0 = (SeekBar) view.findViewById(R.id.seekBar_500Hz);
        this.o0 = (SeekBar) view.findViewById(R.id.seekbar_volume);
        this.w0 = (TextView) view.findViewById(R.id.DSPVolume_value);
        this.x0 = (TextView) view.findViewById(R.id.Hz80_value);
        this.y0 = (TextView) view.findViewById(R.id.Hz200_value);
        this.z0 = (TextView) view.findViewById(R.id.Hz500_value);
        this.A0 = (TextView) view.findViewById(R.id.kHz1_value);
        this.B0 = (TextView) view.findViewById(R.id.kHz2_value);
        this.C0 = (TextView) view.findViewById(R.id.kHz5_value);
        this.D0 = (TextView) view.findViewById(R.id.kHz12_value);
    }

    void a2(View view) {
        this.s0.setOnClickListener(new n());
        c0 = this.g0.getBoolean(X(R.string.Key_ShowDSPVolumeButtons), false);
        this.t0.setOnClickListener(new o());
        this.h0.setProgress(this.g0.getInt("80Hz", 10));
        this.h0.setMax(20);
        this.h0.setOnSeekBarChangeListener(new p());
        this.i0.setProgress(this.g0.getInt("200Hz", 10));
        this.i0.setMax(20);
        this.i0.setOnSeekBarChangeListener(new q());
        this.j0.setProgress(this.g0.getInt("500Hz", 10));
        this.j0.setMax(20);
        this.j0.setOnSeekBarChangeListener(new r());
        this.k0.setProgress(this.g0.getInt("1kHz", 10));
        this.k0.setMax(20);
        this.k0.setOnSeekBarChangeListener(new s());
        this.l0.setProgress(this.g0.getInt("2kHz", 10));
        this.l0.setMax(20);
        this.l0.setOnSeekBarChangeListener(new t());
        this.m0.setProgress(this.g0.getInt("2kHz", 10));
        this.m0.setMax(20);
        this.m0.setOnSeekBarChangeListener(new C0101a());
        this.n0.setProgress(this.g0.getInt("12kHz", 10));
        this.n0.setMax(20);
        this.n0.setOnSeekBarChangeListener(new b());
        if (this.g0.getBoolean(X(R.string.Key_FixedRadioVolume), false) && this.g0.getBoolean(X(R.string.Key_PX5PX3Device), true)) {
            this.p0.setOnClickListener(new c());
            this.q0.setOnClickListener(new d());
            this.o0.setMax(30);
            this.o0.setProgress(this.E0.b());
            this.o0.setOnSeekBarChangeListener(new e());
        } else {
            this.p0.setOnClickListener(new f());
            this.q0.setOnClickListener(new g());
            this.o0.setProgress(this.g0.getInt(X(R.string.DSP_start_level), 10));
            this.o0.setMax(87);
            this.o0.setOnSeekBarChangeListener(new h());
        }
        this.w0.setText(String.valueOf(this.o0.getProgress()));
        this.x0.setText(String.valueOf(this.h0.getProgress()));
        this.y0.setText(String.valueOf(this.i0.getProgress()));
        this.z0.setText(String.valueOf(this.j0.getProgress()));
        this.A0.setText(String.valueOf(this.k0.getProgress()));
        this.B0.setText(String.valueOf(this.l0.getProgress()));
        this.C0.setText(String.valueOf(this.m0.getProgress()));
        this.D0.setText(String.valueOf(this.n0.getProgress()));
        if (c0) {
            this.o0.setVisibility(8);
            this.q0.setVisibility(0);
            this.p0.setVisibility(0);
        } else {
            this.o0.setVisibility(0);
            this.q0.setVisibility(8);
            this.p0.setVisibility(8);
        }
    }

    public void b2(int i2) {
        d0 = false;
        this.o0.setProgress(i2);
        d0 = true;
    }

    @Override // androidx.fragment.app.Fragment
    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.H0 = new e1(v());
        View viewInflate = layoutInflater.inflate(R.layout.fragment_dsp_equalizer, viewGroup, false);
        this.g0 = PreferenceManager.getDefaultSharedPreferences(o().getBaseContext());
        this.E0 = new com.e39.ak.e39ibus.app.g3.a(new com.e39.ak.e39ibus.app.f3.b(), o());
        try {
            ((MainActivity) o()).J().y("");
        } catch (NullPointerException e2) {
            e2.printStackTrace();
        }
        if (Objects.equals(MainActivity.x, "Light")) {
            viewInflate.setBackgroundColor(R().getColor(R.color.lightgrey));
        } else {
            viewInflate.setBackgroundColor(R().getColor(R.color.black));
        }
        Z1(viewInflate);
        a2(viewInflate);
        T1(viewInflate);
        return viewInflate;
    }
}
