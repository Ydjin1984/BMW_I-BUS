package com.e39.ak.e39ibus.app.r1;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.graphics.PorterDuff;
import android.os.Build;
import android.os.Bundle;
import android.preference.PreferenceManager;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.DatePicker;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.NumberPicker;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.o1;
import java.io.PrintStream;
import java.lang.reflect.Field;
import java.util.Calendar;
import java.util.Objects;

/* JADX INFO: compiled from: ServiceInfoFragment.java */
/* JADX INFO: loaded from: classes.dex */
public class f extends Fragment {
    TextView A0;
    TextView B0;
    TextView C0;
    TextView D0;
    TextView E0;
    TextView F0;
    TextView G0;
    ImageView[] H0;
    ImageView I0;
    ImageView J0;
    ImageView K0;
    ImageView L0;
    ImageView M0;
    ImageView N0;
    ImageView O0;
    ImageView P0;
    SharedPreferences c0;
    String d0 = "Next Alert ";
    String e0 = "DateOption ";
    String f0 = "KMOption ";
    TextView[] g0;
    TextView h0;
    TextView i0;
    TextView j0;
    TextView k0;
    TextView l0;
    TextView m0;
    TextView n0;
    TextView o0;
    TextView[] p0;
    TextView q0;
    TextView r0;
    TextView s0;
    TextView t0;
    TextView u0;
    TextView v0;
    TextView w0;
    TextView x0;
    TextView[] y0;
    TextView z0;

    /* JADX INFO: compiled from: ServiceInfoFragment.java */
    class a implements DatePicker.OnDateChangedListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ String f5839a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ CheckBox f5840b;

        a(String str, CheckBox checkBox) {
            this.f5839a = str;
            this.f5840b = checkBox;
        }

        @Override // android.widget.DatePicker.OnDateChangedListener
        public void onDateChanged(DatePicker datePicker, int i2, int i3, int i4) {
            f.this.c0.edit().putString(this.f5839a + "Date", Integer.toString(i3 + 1) + "/" + Integer.toString(i2)).apply();
            this.f5840b.setChecked(true);
        }
    }

    /* JADX INFO: compiled from: ServiceInfoFragment.java */
    class b implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ EditText f5842b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ TextView f5843c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        final /* synthetic */ String f5844d;

        b(EditText editText, TextView textView, String str) {
            this.f5842b = editText;
            this.f5843c = textView;
            this.f5844d = str;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            if (this.f5842b.getText().toString().equals(this.f5843c.getText().toString())) {
                return;
            }
            f.this.c0.edit().putString(this.f5844d + "_custom_name", this.f5842b.getText().toString()).apply();
            this.f5843c.setText(this.f5842b.getText().toString());
        }
    }

    /* JADX INFO: compiled from: ServiceInfoFragment.java */
    class c implements DialogInterface.OnClickListener {
        c() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            dialogInterface.dismiss();
        }
    }

    /* JADX INFO: compiled from: ServiceInfoFragment.java */
    class d implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ TextView f5847b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ int f5848c;

        d(TextView textView, int i2) {
            this.f5847b = textView;
            this.f5848c = i2;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            f fVar = f.this;
            fVar.Y1(this.f5847b, fVar.p0[this.f5848c]);
        }
    }

    /* JADX INFO: compiled from: ServiceInfoFragment.java */
    class e implements View.OnLongClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ int f5850b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ TextView f5851c;

        e(int i2, TextView textView) {
            this.f5850b = i2;
            this.f5851c = textView;
        }

        @Override // android.view.View.OnLongClickListener
        public boolean onLongClick(View view) {
            f fVar = f.this;
            fVar.T1(fVar.p0[this.f5850b], this.f5851c);
            return true;
        }
    }

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.r1.f$f, reason: collision with other inner class name */
    /* JADX INFO: compiled from: ServiceInfoFragment.java */
    class ViewOnClickListenerC0148f implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ TextView f5853b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ int f5854c;

        ViewOnClickListenerC0148f(TextView textView, int i2) {
            this.f5853b = textView;
            this.f5854c = i2;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (o1.i0()) {
                f fVar = f.this;
                fVar.Y1(this.f5853b, fVar.p0[this.f5854c]);
            }
        }
    }

    /* JADX INFO: compiled from: ServiceInfoFragment.java */
    class g implements CompoundButton.OnCheckedChangeListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ String f5856a;

        g(String str) {
            this.f5856a = str;
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            f.this.c0.edit().putBoolean(f.this.e0 + this.f5856a, z).apply();
        }
    }

    /* JADX INFO: compiled from: ServiceInfoFragment.java */
    class h implements CompoundButton.OnCheckedChangeListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ String f5858a;

        h(String str) {
            this.f5858a = str;
        }

        @Override // android.widget.CompoundButton.OnCheckedChangeListener
        public void onCheckedChanged(CompoundButton compoundButton, boolean z) {
            f.this.c0.edit().putBoolean(f.this.f0 + this.f5858a, z).apply();
        }
    }

    /* JADX INFO: compiled from: ServiceInfoFragment.java */
    class i implements NumberPicker.OnValueChangeListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ String f5860a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String[] f5861b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ CheckBox f5862c;

        i(String str, String[] strArr, CheckBox checkBox) {
            this.f5860a = str;
            this.f5861b = strArr;
            this.f5862c = checkBox;
        }

        @Override // android.widget.NumberPicker.OnValueChangeListener
        public void onValueChange(NumberPicker numberPicker, int i2, int i3) {
            f.this.c0.edit().putString(this.f5860a + "KM", this.f5861b[i3]).apply();
            this.f5862c.setChecked(true);
        }
    }

    /* JADX INFO: compiled from: ServiceInfoFragment.java */
    class j implements DialogInterface.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ String f5864b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        final /* synthetic */ TextView f5865c;

        j(String str, TextView textView) {
            this.f5864b = str;
            this.f5865c = textView;
        }

        /* JADX WARN: Code duplicated, block: B:26:0x01d1  */
        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            int i3;
            boolean z;
            boolean z2 = true;
            if (f.this.c0.getBoolean(f.this.e0 + this.f5864b, false)) {
                this.f5865c.setText(f.this.c0.getString(this.f5864b + "Date", "---"));
                String string = f.this.c0.getString(this.f5864b + "Date", "---");
                if (string.contains("/")) {
                    TextView[] textViewArr = f.this.g0;
                    int length = textViewArr.length;
                    int i4 = 0;
                    for (int i5 = 0; i5 < length && textViewArr[i5].getId() != f.this.R().getIdentifier(this.f5864b, "id", f.this.o().getPackageName()); i5++) {
                        i4++;
                    }
                    Calendar calendar = Calendar.getInstance();
                    int i6 = calendar.get(2) + 1;
                    int i7 = calendar.get(1);
                    String[] strArrSplit = string.split("/");
                    if (i7 >= Integer.valueOf(strArrSplit[1]).intValue()) {
                        if (i6 >= Integer.valueOf(strArrSplit[0]).intValue()) {
                            f.this.y0[i4].setVisibility(8);
                            f.this.H0[i4].setVisibility(0);
                            f.this.H0[i4].getDrawable().mutate().setColorFilter(f.this.R().getColor(R.color.color_amber_old), PorterDuff.Mode.SRC_IN);
                            this.f5865c.setTextColor(f.this.R().getColor(R.color.color_amber_old));
                            if (i6 > Integer.valueOf(strArrSplit[0]).intValue()) {
                                this.f5865c.setTextColor(f.this.R().getColor(R.color.red));
                                f.this.H0[i4].getDrawable().mutate().setColorFilter(f.this.R().getColor(R.color.red), PorterDuff.Mode.SRC_IN);
                            }
                            z = true;
                        } else {
                            z = false;
                        }
                        if (i7 > Integer.valueOf(strArrSplit[1]).intValue()) {
                            f.this.y0[i4].setVisibility(8);
                            f.this.H0[i4].setVisibility(0);
                            f.this.H0[i4].getDrawable().mutate().setColorFilter(f.this.R().getColor(R.color.red), PorterDuff.Mode.SRC_IN);
                            this.f5865c.setTextColor(f.this.R().getColor(R.color.red));
                        } else {
                            z2 = z;
                        }
                    } else {
                        f.this.y0[i4].setVisibility(0);
                        f.this.H0[i4].setVisibility(8);
                        this.f5865c.setTextColor(f.this.R().getColor(R.color.white));
                        f.this.H0[i4].getDrawable().mutate().setColorFilter(f.this.R().getColor(R.color.white), PorterDuff.Mode.SRC_IN);
                        z2 = false;
                    }
                } else {
                    z2 = false;
                }
            } else {
                z2 = false;
            }
            if (f.this.c0.getBoolean(f.this.f0 + this.f5864b, false)) {
                String str = f.this.c0.getBoolean(f.this.e0 + this.f5864b, false) ? ((Object) this.f5865c.getText()) + ", " : "";
                StringBuilder sb = new StringBuilder();
                sb.append(str);
                sb.append(f.this.c0.getString(this.f5864b + "KM", "0"));
                sb.append(" ");
                f fVar = f.this;
                sb.append(fVar.c0.getString(fVar.X(R.string.Key_unit_range), "km"));
                this.f5865c.setText(sb.toString());
                TextView[] textViewArr2 = f.this.g0;
                int length2 = textViewArr2.length;
                int i8 = 0;
                for (int i9 = 0; i9 < length2 && textViewArr2[i9].getId() != f.this.R().getIdentifier(this.f5864b, "id", f.this.o().getPackageName()); i9++) {
                    i8++;
                }
                if (Integer.valueOf(f.this.c0.getString(this.f5864b + "KM", "0")).intValue() <= 2000) {
                    f.this.y0[i8].setVisibility(8);
                    f.this.H0[i8].setVisibility(0);
                    f.this.H0[i8].getDrawable().mutate().setColorFilter(f.this.R().getColor(R.color.color_amber_old), PorterDuff.Mode.SRC_IN);
                    if (!z2) {
                        this.f5865c.setTextColor(f.this.R().getColor(R.color.color_amber_old));
                    }
                    if (Integer.valueOf(f.this.c0.getString(this.f5864b + "KM", "0")).intValue() <= 0) {
                        this.f5865c.setTextColor(f.this.R().getColor(R.color.red));
                        f.this.H0[i8].getDrawable().mutate().setColorFilter(f.this.R().getColor(R.color.red), PorterDuff.Mode.SRC_IN);
                    }
                } else {
                    f.this.y0[i8].setVisibility(0);
                    f.this.H0[i8].setVisibility(8);
                    if (z2) {
                        i3 = R.color.white;
                    } else {
                        TextView textView = this.f5865c;
                        Resources resourcesR = f.this.R();
                        i3 = R.color.white;
                        textView.setTextColor(resourcesR.getColor(R.color.white));
                    }
                    f.this.H0[i8].getDrawable().mutate().setColorFilter(f.this.R().getColor(i3), PorterDuff.Mode.SRC_IN);
                }
            }
            dialogInterface.dismiss();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void L0() {
        super.L0();
        Log.i("ServiceInfo", "paused");
    }

    @Override // androidx.fragment.app.Fragment
    public void Q0() {
        super.Q0();
        Log.i("ServiceInfo", "resumed");
    }

    public void T1(TextView textView, TextView textView2) {
        AlertDialog.Builder builder = new AlertDialog.Builder(v());
        String resourceEntryName = R().getResourceEntryName(textView2.getId());
        EditText editText = new EditText(v());
        StringBuilder sb = new StringBuilder();
        sb.append("Edit ");
        sb.append(this.c0.getString(resourceEntryName + "_custom_name", textView.getText().toString()));
        builder.setTitle(sb.toString());
        editText.setText(this.c0.getString(resourceEntryName + "_custom_name", textView.getText().toString()));
        builder.setView(editText);
        builder.setPositiveButton(X(android.R.string.ok), new b(editText, textView, resourceEntryName));
        builder.setNegativeButton(X(android.R.string.cancel), new c());
        builder.show();
    }

    void U1(View view) {
        V1((ViewGroup) view, com.e39.ak.e39ibus.app.j2.c.b.b(R()));
    }

    public void V1(ViewGroup viewGroup, int i2) {
        if (viewGroup.getChildCount() != 0) {
            for (int i3 = 0; i3 < viewGroup.getChildCount(); i3++) {
                try {
                    V1((ViewGroup) viewGroup.getChildAt(i3), i2);
                } catch (Exception unused) {
                }
                if (viewGroup.getChildAt(i3) instanceof TextView) {
                    Z1((TextView) viewGroup.getChildAt(i3), i2);
                }
                if (viewGroup.getChildAt(i3) instanceof ImageView) {
                    ViewGroup.LayoutParams layoutParams = viewGroup.getChildAt(i3).getLayoutParams();
                    layoutParams.height = (int) W1(i2 + 3);
                    viewGroup.getChildAt(i3).setLayoutParams(layoutParams);
                }
            }
        }
    }

    public float W1(float f2) {
        return f2 * (o().getResources().getDisplayMetrics().densityDpi / 160.0f);
    }

    public void X1(DatePicker datePicker, String str, String str2, CheckBox checkBox) {
        View viewFindViewById;
        int year = datePicker.getYear();
        int month = datePicker.getMonth();
        if (!str.equals("---") && str.contains("/")) {
            String[] strArrSplit = str.split("/");
            year = Integer.valueOf(strArrSplit[1]).intValue();
            month = Integer.valueOf(strArrSplit[0]).intValue() - 1;
        }
        datePicker.init(year, month, 1, new a(str2, checkBox));
        if (Build.VERSION.SDK_INT >= 21) {
            int identifier = Resources.getSystem().getIdentifier("day", "id", "android");
            if (identifier == 0 || (viewFindViewById = datePicker.findViewById(identifier)) == null) {
                return;
            }
            viewFindViewById.setVisibility(8);
            return;
        }
        for (Field field : datePicker.getClass().getDeclaredFields()) {
            if (field.getName().equals("mDayPicker") || field.getName().equals("mDaySpinner")) {
                field.setAccessible(true);
                Object obj = null;
                try {
                    obj = field.get(datePicker);
                } catch (IllegalAccessException e2) {
                    e2.printStackTrace();
                }
                ((View) obj).setVisibility(8);
            }
        }
    }

    public void Y1(TextView textView, TextView textView2) {
        AlertDialog.Builder builder = new AlertDialog.Builder(o());
        View viewInflate = LayoutInflater.from(o()).inflate(R.layout.alert_service, (ViewGroup) null);
        builder.setTitle(textView2.getText());
        CheckBox checkBox = (CheckBox) viewInflate.findViewById(R.id.rb_kilometers);
        CheckBox checkBox2 = (CheckBox) viewInflate.findViewById(R.id.rb_date);
        DatePicker datePicker = (DatePicker) viewInflate.findViewById(R.id.service_datepicker);
        NumberPicker numberPicker = (NumberPicker) viewInflate.findViewById(R.id.service_numberpicker);
        String resourceEntryName = R().getResourceEntryName(textView.getId());
        if (this.c0.getBoolean(this.e0 + resourceEntryName, false)) {
            checkBox2.setChecked(true);
        }
        if (this.c0.getBoolean(this.f0 + resourceEntryName, false)) {
            checkBox.setChecked(true);
        }
        X1(datePicker, this.c0.getString(resourceEntryName + "Date", "---"), resourceEntryName, checkBox2);
        checkBox2.setOnCheckedChangeListener(new g(resourceEntryName));
        checkBox.setOnCheckedChangeListener(new h(resourceEntryName));
        String[] strArr = new String[101];
        for (int i2 = 0; i2 < 101; i2++) {
            strArr[i2] = String.valueOf(i2 * 1000);
        }
        numberPicker.setDisplayedValues(strArr);
        numberPicker.setMinValue(0);
        numberPicker.setMaxValue(100);
        numberPicker.setOnValueChangedListener(new i(resourceEntryName, strArr, checkBox));
        builder.setNeutralButton(X(R.string.ok), new j(resourceEntryName, textView));
        builder.setView(viewInflate);
        builder.show();
    }

    void Z1(TextView textView, int i2) {
        if (textView != null) {
            textView.setTextSize(2, i2);
        }
    }

    public String a2(String str) {
        String str2 = (Objects.equals(o1.S0, "") || Objects.equals(o1.S0, "en")) ? "," : ".";
        if (str.length() <= 3) {
            return str;
        }
        String strSubstring = str.substring(0, str.length() - 3);
        String strSubstring2 = str.substring(str.length() - 3, str.length());
        if (strSubstring.length() > 3) {
            strSubstring = strSubstring.substring(0, strSubstring.length() - 3) + str2 + strSubstring.substring(strSubstring.length() - 3, strSubstring.length());
        }
        return strSubstring + str2 + strSubstring2;
    }

    /* JADX WARN: Code duplicated, block: B:20:0x033c A[Catch: Exception -> 0x0513, TryCatch #0 {Exception -> 0x0513, blocks: (B:3:0x0014, B:5:0x021a, B:7:0x0241, B:9:0x0263, B:11:0x0280, B:13:0x028d, B:15:0x02fd, B:18:0x0330, B:20:0x033c, B:23:0x037d, B:25:0x0397, B:27:0x03ed, B:29:0x040c, B:31:0x042d, B:33:0x045c, B:34:0x0467, B:36:0x0486, B:38:0x04b2, B:40:0x04e2, B:41:0x0502, B:28:0x0409, B:42:0x050f), top: B:47:0x0014 }] */
    /* JADX WARN: Code duplicated, block: B:21:0x0376  */
    /* JADX WARN: Code duplicated, block: B:22:0x0379  */
    /* JADX WARN: Code duplicated, block: B:37:0x04b1  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v0 */
    /* JADX WARN: Type inference failed for: r10v1, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r10v5 */
    @Override // androidx.fragment.app.Fragment
    public View z0(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        String str;
        boolean z;
        char c2;
        boolean z2;
        String str2 = "/";
        View viewInflate = layoutInflater.inflate(R.layout.fragment_serviceinfo, viewGroup, false);
        try {
            this.c0 = PreferenceManager.getDefaultSharedPreferences(o());
            this.h0 = (TextView) viewInflate.findViewById(R.id.next_alert_brakefluid);
            this.m0 = (TextView) viewInflate.findViewById(R.id.next_alert_brakepads_front);
            this.n0 = (TextView) viewInflate.findViewById(R.id.next_alert_brakepads_rear);
            this.j0 = (TextView) viewInflate.findViewById(R.id.next_alert_coolant);
            this.l0 = (TextView) viewInflate.findViewById(R.id.next_alert_vehicle_check);
            this.k0 = (TextView) viewInflate.findViewById(R.id.next_alert_vehicle_inspection);
            this.i0 = (TextView) viewInflate.findViewById(R.id.next_alert_engine_oil);
            this.o0 = (TextView) viewInflate.findViewById(R.id.next_alert_gearbox_service);
            this.q0 = (TextView) viewInflate.findViewById(R.id.name_brakefluid);
            this.v0 = (TextView) viewInflate.findViewById(R.id.name_brakepads_front);
            this.w0 = (TextView) viewInflate.findViewById(R.id.name_brakepads_rear);
            this.s0 = (TextView) viewInflate.findViewById(R.id.name_coolant);
            this.u0 = (TextView) viewInflate.findViewById(R.id.name_vehicle_check);
            this.t0 = (TextView) viewInflate.findViewById(R.id.name_vehicle_inspection);
            this.r0 = (TextView) viewInflate.findViewById(R.id.name_engine_oil);
            this.x0 = (TextView) viewInflate.findViewById(R.id.name_gearbox_service);
            this.z0 = (TextView) viewInflate.findViewById(R.id.check_ok_brakefluid);
            this.E0 = (TextView) viewInflate.findViewById(R.id.check_ok_brakepads_front);
            this.F0 = (TextView) viewInflate.findViewById(R.id.check_ok_brakepads_rear);
            this.B0 = (TextView) viewInflate.findViewById(R.id.check_ok_coolant);
            this.D0 = (TextView) viewInflate.findViewById(R.id.check_ok_vehicle_check);
            this.C0 = (TextView) viewInflate.findViewById(R.id.check_ok_vehicle_inspection);
            this.A0 = (TextView) viewInflate.findViewById(R.id.check_ok_engine_oil);
            this.G0 = (TextView) viewInflate.findViewById(R.id.check_ok_gearbox_service);
            this.I0 = (ImageView) viewInflate.findViewById(R.id.alert_brakefluid);
            this.N0 = (ImageView) viewInflate.findViewById(R.id.alert_brakepads_front);
            this.O0 = (ImageView) viewInflate.findViewById(R.id.alert_brakepads_rear);
            this.K0 = (ImageView) viewInflate.findViewById(R.id.alert_coolant);
            this.M0 = (ImageView) viewInflate.findViewById(R.id.alert_vehicle_check);
            this.L0 = (ImageView) viewInflate.findViewById(R.id.alert_vehicle_inspection);
            this.J0 = (ImageView) viewInflate.findViewById(R.id.alert_engine_oil);
            ImageView imageView = (ImageView) viewInflate.findViewById(R.id.alert_gearbox_service);
            this.P0 = imageView;
            ?? r10 = 1;
            int i2 = 2;
            this.H0 = new ImageView[]{this.I0, this.J0, this.L0, this.M0, this.K0, this.O0, this.N0, imageView};
            this.y0 = new TextView[]{this.z0, this.A0, this.C0, this.D0, this.B0, this.F0, this.E0, this.G0};
            this.p0 = new TextView[]{this.q0, this.r0, this.t0, this.u0, this.s0, this.w0, this.v0, this.x0};
            TextView[] textViewArr = {this.h0, this.i0, this.k0, this.l0, this.j0, this.n0, this.m0, this.o0};
            this.g0 = textViewArr;
            int length = textViewArr.length;
            int i3 = 0;
            int i4 = 0;
            while (i3 < length) {
                TextView textView = textViewArr[i3];
                String resourceEntryName = R().getResourceEntryName(textView.getId());
                if (this.c0.getBoolean(this.e0 + resourceEntryName, r10)) {
                    String string = this.c0.getString(resourceEntryName + "Date", "---");
                    textView.setText(string);
                    if (string.contains(str2)) {
                        Calendar calendar = Calendar.getInstance();
                        int i5 = calendar.get(i2) + r10;
                        int i6 = calendar.get(r10);
                        String[] strArrSplit = string.split(str2);
                        if (i6 >= Integer.valueOf(strArrSplit[r10]).intValue()) {
                            if (i5 >= Integer.valueOf(strArrSplit[0]).intValue()) {
                                PrintStream printStream = System.out;
                                StringBuilder sb = new StringBuilder();
                                str = str2;
                                sb.append("index ");
                                sb.append(i4);
                                sb.append("id ");
                                sb.append(this.H0[i4].getId());
                                printStream.println(sb.toString());
                                this.y0[i4].setVisibility(8);
                                this.H0[i4].setVisibility(0);
                                this.H0[i4].getDrawable().mutate().setColorFilter(R().getColor(R.color.color_amber_old), PorterDuff.Mode.SRC_IN);
                                textView.setTextColor(R().getColor(R.color.color_amber_old));
                                if (i5 > Integer.valueOf(strArrSplit[0]).intValue()) {
                                    textView.setTextColor(R().getColor(R.color.red));
                                    this.H0[i4].getDrawable().mutate().setColorFilter(R().getColor(R.color.red), PorterDuff.Mode.SRC_IN);
                                    c2 = 1;
                                    z2 = true;
                                }
                                if (i6 > Integer.valueOf(strArrSplit[c2]).intValue()) {
                                    this.y0[i4].setVisibility(8);
                                    this.H0[i4].setVisibility(0);
                                    this.H0[i4].getDrawable().mutate().setColorFilter(R().getColor(R.color.red), PorterDuff.Mode.SRC_IN);
                                    textView.setTextColor(R().getColor(R.color.red));
                                    z = true;
                                } else {
                                    z = z2;
                                }
                            } else {
                                str = str2;
                            }
                            c2 = 1;
                            z2 = false;
                            if (i6 > Integer.valueOf(strArrSplit[c2]).intValue()) {
                                this.y0[i4].setVisibility(8);
                                this.H0[i4].setVisibility(0);
                                this.H0[i4].getDrawable().mutate().setColorFilter(R().getColor(R.color.red), PorterDuff.Mode.SRC_IN);
                                textView.setTextColor(R().getColor(R.color.red));
                                z = true;
                            } else {
                                z = z2;
                            }
                        } else {
                            str = str2;
                            z = false;
                        }
                    } else {
                        str = str2;
                        z = false;
                    }
                } else {
                    str = str2;
                    z = false;
                }
                if (this.c0.getBoolean(this.f0 + resourceEntryName, false)) {
                    StringBuilder sb2 = new StringBuilder();
                    sb2.append(a2(this.c0.getString(resourceEntryName + "KM", "0")));
                    sb2.append(" ");
                    sb2.append(this.c0.getString(X(R.string.Key_unit_range), "km"));
                    String string2 = sb2.toString();
                    if (this.c0.getBoolean(this.e0 + resourceEntryName, false)) {
                        textView.setText(((Object) textView.getText()) + ", " + string2);
                    } else {
                        textView.setText(string2);
                    }
                    if (Integer.valueOf(this.c0.getString(resourceEntryName + "KM", "0")).intValue() <= 2000) {
                        this.y0[i4].setVisibility(8);
                        this.H0[i4].setVisibility(0);
                        this.H0[i4].getDrawable().mutate().setColorFilter(R().getColor(R.color.color_amber_old), PorterDuff.Mode.SRC_IN);
                        if (!z) {
                            textView.setTextColor(R().getColor(R.color.color_amber_old));
                        }
                        if (Integer.valueOf(this.c0.getString(resourceEntryName + "KM", "0")).intValue() <= 0) {
                            textView.setTextColor(R().getColor(R.color.red));
                            this.H0[i4].getDrawable().mutate().setColorFilter(R().getColor(R.color.red), PorterDuff.Mode.SRC_IN);
                        }
                    }
                }
                this.p0[i4].setText(this.c0.getString(resourceEntryName + "_custom_name", this.p0[i4].getText().toString()));
                if (o1.e0()) {
                    textView.setOnClickListener(new d(textView, i4));
                    this.p0[i4].setOnLongClickListener(new e(i4, textView));
                    this.p0[i4].setOnClickListener(new ViewOnClickListenerC0148f(textView, i4));
                }
                i4++;
                i3++;
                str2 = str;
                r10 = 1;
                i2 = 2;
            }
            U1(viewInflate);
        } catch (Exception e2) {
            e2.printStackTrace();
        }
        return viewInflate;
    }
}
