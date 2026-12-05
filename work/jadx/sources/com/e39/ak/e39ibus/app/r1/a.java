package com.e39.ak.e39ibus.app.r1;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.graphics.PorterDuff;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import com.e39.ak.e39ibus.app.R;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.Objects;

/* JADX INFO: compiled from: CheckControlFragment.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends Fragment {
    ArrayList<String> c0;
    TextView d0;
    TextView e0;
    TextView f0;
    TextView g0;
    ImageView h0;
    Button i0;
    SharedPreferences j0;
    BroadcastReceiver k0 = new C0146a();

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.r1.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: CheckControlFragment.java */
    class C0146a extends BroadcastReceiver {
        C0146a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            try {
                if (Objects.equals(intent.getAction(), d.a.a.a.a(3269282918578716965L))) {
                    a.this.X1(intent.getIntArrayExtra(d.a.a.a.a(3269282763959894309L)));
                }
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
    }

    /* JADX INFO: compiled from: CheckControlFragment.java */
    class b implements View.OnClickListener {
        b() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            a.this.c0.clear();
            a.this.g0.setText(d.a.a.a.a(3269282609341071653L));
            a.this.e0.setVisibility(0);
            a.this.f0.setVisibility(0);
            a.this.h0.setVisibility(8);
            a.this.j0.edit().putString(d.a.a.a.a(3269282587866235173L), d.a.a.a.a(3269282497671921957L)).apply();
        }
    }

    /* JADX INFO: compiled from: CheckControlFragment.java */
    class c implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String f5737b;

        c(String str) {
            this.f5737b = str;
        }

        @Override // java.lang.Runnable
        public void run() {
            String str = (String) a.this.g0.getText();
            if (!str.equals(d.a.a.a.a(3269282510556823845L))) {
                str = str + d.a.a.a.a(3269282506261856549L);
            }
            a.this.g0.setText(str + this.f5737b);
            a.this.f0.setVisibility(8);
            a.this.e0.setVisibility(8);
            a.this.h0.setVisibility(0);
        }
    }

    public static String U1(int i2) {
        switch (i2) {
            case 160:
                return d.a.a.a.a(3269282480492052773L);
            case 161:
                return d.a.a.a.a(3269282489081987365L);
            case 162:
                return d.a.a.a.a(3269282463312183589L);
            case 163:
                return d.a.a.a.a(3269282471902118181L);
            case 164:
                return d.a.a.a.a(3269282446132314405L);
            case 165:
                return d.a.a.a.a(3269282454722248997L);
            case 166:
                return d.a.a.a.a(3269282428952445221L);
            case 167:
            default:
                return d.a.a.a.a(3269282411772576037L);
            case 168:
                return d.a.a.a.a(3269282437542379813L);
        }
    }

    public static void Y1(int[] iArr, SharedPreferences sharedPreferences) {
        boolean z;
        StringBuilder sb = new StringBuilder();
        int length = iArr.length - 2;
        StringBuilder sb2 = new StringBuilder();
        for (int i2 = 6; i2 <= length; i2++) {
            if (U1(iArr[i2]).equals(d.a.a.a.a(3269282424657477925L))) {
                sb2.append((char) Integer.parseInt(Integer.toHexString(iArr[i2]), 16));
            } else {
                sb2.append(U1(iArr[i2]));
            }
        }
        String[] strArrSplit = sb2.toString().split(d.a.a.a.a(3269282420362510629L));
        boolean z2 = false;
        for (String str : strArrSplit) {
            if (!str.equals(d.a.a.a.a(3269282394592706853L))) {
                sb.append(str);
                sb.append(d.a.a.a.a(3269282407477608741L));
            }
        }
        String[] strArrSplit2 = sharedPreferences.getString(d.a.a.a.a(3269282381707804965L), d.a.a.a.a(3269283391025119525L)).split(d.a.a.a.a(3269283403910021413L));
        int length2 = strArrSplit2.length;
        int i3 = 0;
        while (true) {
            z = true;
            if (i3 >= length2) {
                break;
            }
            if (strArrSplit2[i3].equalsIgnoreCase(sb.toString())) {
                z2 = true;
                break;
            }
            i3++;
        }
        if (!sb.toString().toUpperCase().contains(d.a.a.a.a(3269283378140217637L)) && !sb.toString().toUpperCase().contains(d.a.a.a.a(3269283369550283045L)) && !sb.toString().toUpperCase().contains(d.a.a.a.a(3269283339485511973L)) && !sb.toString().toUpperCase().contains(d.a.a.a.a(3269283326600610085L)) && !sb.toString().toUpperCase().contains(d.a.a.a.a(3269283309420740901L)) && !sb.toString().isEmpty()) {
            z = z2;
        }
        if (z) {
            return;
        }
        sharedPreferences.edit().putString(d.a.a.a.a(3269283275061002533L), sharedPreferences.getString(d.a.a.a.a(3269283184866689317L), d.a.a.a.a(3269283111852245285L)) + (sb.toString() + d.a.a.a.a(3269283300830806309L))).apply();
    }

    @Override // androidx.fragment.app.Fragment
    public void L0() {
        super.L0();
        try {
            b.o.a.a.b(o()).e(this.k0);
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void Q0() {
        super.Q0();
        try {
            b.o.a.a.b(o()).c(this.k0, new IntentFilter(d.a.a.a.a(3269281479764672805L)));
        } catch (Exception e2) {
            e2.printStackTrace();
        }
    }

    void T1() {
        int iB = com.e39.ak.e39ibus.app.j2.c.b.b(R());
        int i2 = iB - 2;
        Z1(this.d0, iB);
        Z1(this.g0, iB);
        Z1(this.e0, i2);
        Z1(this.f0, i2);
        Z1(this.i0, iB - 8);
        try {
            ViewGroup.LayoutParams layoutParams = this.h0.getLayoutParams();
            layoutParams.height = (int) V1(iB + 5);
            this.h0.setLayoutParams(layoutParams);
        } catch (Exception unused) {
        }
    }

    public float V1(float f2) {
        return f2 * (o().getResources().getDisplayMetrics().densityDpi / 160.0f);
    }

    public String[] W1() {
        return this.j0.getString(d.a.a.a.a(3269282978708259109L), d.a.a.a.a(3269281806182187301L)).split(d.a.a.a.a(3269281801887220005L));
    }

    public void X1(int[] iArr) {
        boolean z;
        StringBuilder sb = new StringBuilder();
        int length = iArr.length - 2;
        StringBuilder sb2 = new StringBuilder();
        for (int i2 = 6; i2 <= length; i2++) {
            if (U1(iArr[i2]).equals(d.a.a.a.a(3269281776117416229L))) {
                sb2.append((char) Integer.parseInt(Integer.toHexString(iArr[i2]), 16));
            } else {
                sb2.append(U1(iArr[i2]));
            }
        }
        String[] strArrSplit = sb2.toString().split(d.a.a.a.a(3269281789002318117L));
        boolean z2 = false;
        for (String str : strArrSplit) {
            if (!str.equals(d.a.a.a.a(3269281763232514341L))) {
                sb.append(str);
                sb.append(d.a.a.a.a(3269281758937547045L));
            }
        }
        Iterator<String> it = this.c0.iterator();
        while (true) {
            z = true;
            if (it.hasNext()) {
                if (it.next().equalsIgnoreCase(sb.toString())) {
                    z2 = true;
                    break;
                }
            } else {
                break;
            }
        }
        if (!sb.toString().toUpperCase().contains(d.a.a.a.a(3269281767527481637L)) && !sb.toString().toUpperCase().contains(d.a.a.a.a(3269281724577808677L)) && !sb.toString().toUpperCase().contains(d.a.a.a.a(3269281711692906789L)) && !sb.toString().toUpperCase().contains(d.a.a.a.a(3269281715987874085L)) && !sb.toString().toUpperCase().contains(d.a.a.a.a(3269281698808004901L)) && !sb.toString().isEmpty()) {
            z = z2;
        }
        if (z) {
            return;
        }
        String string = sb.toString();
        this.c0.add(string);
        o().runOnUiThread(new c(string));
        this.j0.edit().putString(d.a.a.a.a(3269281655858331941L), this.j0.getString(d.a.a.a.a(3269281582843887909L), d.a.a.a.a(3269281492649574693L)) + string + d.a.a.a.a(3269281471174738213L)).apply();
    }

    void Z1(TextView textView, int i2) {
        if (textView != null) {
            textView.setTextSize(2, i2);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(R.layout.fragment_check_control, viewGroup, false);
        this.j0 = PreferenceManager.getDefaultSharedPreferences(o());
        this.c0 = new ArrayList<>();
        this.c0.addAll(Arrays.asList(W1()));
        this.g0 = (TextView) viewInflate.findViewById(R.id.check_control_messages);
        this.d0 = (TextView) viewInflate.findViewById(R.id.check_control);
        this.e0 = (TextView) viewInflate.findViewById(R.id.check_ok);
        this.f0 = (TextView) viewInflate.findViewById(R.id.check_ok_message);
        this.h0 = (ImageView) viewInflate.findViewById(R.id.alert_check_control);
        this.i0 = (Button) viewInflate.findViewById(R.id.delete_cc);
        this.h0.getDrawable().mutate().setColorFilter(R().getColor(R.color.color_amber_old), PorterDuff.Mode.SRC_IN);
        if (this.j0.getString(d.a.a.a.a(3269283107557277989L), d.a.a.a.a(3269283000183095589L)).equals(d.a.a.a.a(3269282995888128293L))) {
            this.e0.setVisibility(0);
            this.f0.setVisibility(0);
            this.h0.setVisibility(8);
        } else {
            this.f0.setVisibility(8);
            this.e0.setVisibility(8);
            this.h0.setVisibility(0);
            for (String str : this.c0) {
                String str2 = (String) this.g0.getText();
                if (!str2.equals(d.a.a.a.a(3269283008773030181L))) {
                    str2 = str2 + d.a.a.a.a(3269283004478062885L);
                }
                this.g0.setText(str2 + str);
            }
        }
        this.i0.setOnClickListener(new b());
        T1();
        return viewInflate;
    }
}
