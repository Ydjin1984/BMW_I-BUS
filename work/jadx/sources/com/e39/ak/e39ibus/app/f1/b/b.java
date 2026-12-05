package com.e39.ak.e39ibus.app.f1.b;

import android.content.SharedPreferences;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.SeekBar;
import androidx.fragment.app.Fragment;
import com.e39.ak.e39ibus.app.MainActivity;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.UsbService;
import java.util.Objects;

/* JADX INFO: compiled from: Raum_Hall.java */
/* JADX INFO: loaded from: classes.dex */
public class b extends Fragment {
    public static boolean c0 = true;
    public SeekBar d0;
    public SeekBar e0;
    SharedPreferences f0;

    /* JADX INFO: compiled from: Raum_Hall.java */
    class a implements SeekBar.OnSeekBarChangeListener {
        a() {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i2, boolean z) {
            System.out.println("Seekbar progress room " + i2);
            if (b.c0) {
                UsbService.w(com.e39.ak.e39ibus.app.f1.a.p(i2), false);
            }
            b.this.f0.edit().putInt("room", i2).apply();
            if (i2 == 0) {
                b.this.e0.setProgress(0);
            }
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
        }
    }

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.f1.b.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: Raum_Hall.java */
    class C0107b implements SeekBar.OnSeekBarChangeListener {
        C0107b() {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i2, boolean z) {
            System.out.println("Seekbar progress echo " + i2);
            if (b.c0) {
                UsbService.w(com.e39.ak.e39ibus.app.f1.a.n(i2), false);
            }
            b.this.f0.edit().putInt("echo", i2).apply();
            if (i2 == 0) {
                b.this.d0.setProgress(0);
            }
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void L0() {
        super.L0();
        Log.i("RaumHall", "paused");
    }

    @Override // androidx.fragment.app.Fragment
    public void Q0() {
        super.Q0();
        Log.i("RaumHall", "resumed");
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    void T1(View view) {
        int i2;
        int i3;
        String string = this.f0.getString(X(R.string.Key_Theme), "Dark");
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
        int i4 = R.color.white;
        switch (b2) {
            case 0:
                i2 = R.drawable.seekbar_background_volume_yellow;
                i3 = R.drawable.custom_thumb_yellow;
                break;
            case 1:
                i2 = R.drawable.seekbar_background_volume_red;
                i3 = R.drawable.custom_thumb_red;
                break;
            case 2:
                i2 = R.drawable.seekbar_background_volume_blue;
                i3 = R.drawable.custom_thumb_blue;
                break;
            case 3:
                i2 = R.drawable.seekbar_background_volume_green;
                i3 = R.drawable.custom_thumb_green;
                break;
            case 4:
                i4 = R.color.black;
                i2 = R.drawable.seekbar_background_volume_light;
                i3 = R.drawable.custom_thumb_light;
                break;
            case 5:
                i2 = R.drawable.seekbar_background_volume_white;
                i3 = R.drawable.custom_thumb_white;
                break;
            default:
                i2 = R.drawable.seekbar_background_volume;
                i3 = R.drawable.custom_thumb;
                break;
        }
        new com.e39.ak.e39ibus.app.j2.c.b().a((ViewGroup) view, androidx.core.content.a.c(v(), i4));
        this.e0.setThumb(R().getDrawable(i3));
        this.d0.setThumb(R().getDrawable(i3));
        this.e0.setProgressDrawable(R().getDrawable(i2));
        this.d0.setProgressDrawable(R().getDrawable(i2));
    }

    public void U1() {
        this.e0.setEnabled(false);
        this.d0.setEnabled(false);
    }

    public void V1() {
        this.e0.setEnabled(true);
        this.d0.setEnabled(true);
    }

    public void W1(View view) {
        SeekBar seekBar = (SeekBar) view.findViewById(R.id.seekBar_Room);
        this.d0 = seekBar;
        seekBar.setProgress(this.f0.getInt("room", 0));
        this.d0.setMax(7);
        this.d0.setOnSeekBarChangeListener(new a());
        SeekBar seekBar2 = (SeekBar) view.findViewById(R.id.seekBar_Echo);
        this.e0 = seekBar2;
        seekBar2.setProgress(this.f0.getInt("echo", 0));
        this.e0.setMax(7);
        this.e0.setOnSeekBarChangeListener(new C0107b());
    }

    @Override // androidx.fragment.app.Fragment
    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(R.layout.fragment_hall, viewGroup, false);
        this.f0 = PreferenceManager.getDefaultSharedPreferences(o().getBaseContext());
        if (Objects.equals(MainActivity.x, "Light")) {
            viewInflate.setBackgroundColor(R().getColor(R.color.lightgrey));
        } else {
            viewInflate.setBackgroundColor(R().getColor(R.color.black));
        }
        W1(viewInflate);
        T1(viewInflate);
        return viewInflate;
    }
}
