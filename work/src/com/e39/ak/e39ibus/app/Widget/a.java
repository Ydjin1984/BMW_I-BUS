package com.e39.ak.e39ibus.app.Widget;

import android.os.Bundle;
import android.preference.MultiSelectListPreference;
import android.preference.PreferenceFragment;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.widget.Toolbar;
import com.e39.ak.e39ibus.app.R;
import com.e39.ak.e39ibus.app.x2;

/* JADX INFO: compiled from: PreferencesWidget.java */
/* JADX INFO: loaded from: classes.dex */
public class a extends PreferenceFragment {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    Toolbar f4772b;

    /* JADX INFO: renamed from: com.e39.ak.e39ibus.app.Widget.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: PreferencesWidget.java */
    class ViewOnClickListenerC0094a implements View.OnClickListener {
        ViewOnClickListenerC0094a() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            a.this.getActivity().finish();
        }
    }

    @Override // android.preference.PreferenceFragment, android.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        addPreferencesFromResource(R.xml.preferences_widget);
        String[] strArr = {getString(R.string.Range), getString(R.string.Outdoor_Temperature), getString(R.string.Consumption1), getString(R.string.Consumption2), getString(R.string.AVG_Speed), getString(R.string.Cooling_Temperature), getString(R.string.Oil_Temp), getString(R.string.Speed), getString(R.string.RPM), getString(R.string.fuellevel), getString(R.string.Voltage), getString(R.string.Mileage), getString(R.string.OBDBoost), getString(R.string.Gearbox)};
        MultiSelectListPreference multiSelectListPreference = (MultiSelectListPreference) findPreference(getString(R.string.Key_WidgetValues));
        multiSelectListPreference.setEntryValues(strArr);
        multiSelectListPreference.setEntries(strArr);
    }

    @Override // android.preference.PreferenceFragment, android.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(R.layout.preference, viewGroup, false);
        Toolbar toolbar = (Toolbar) viewInflate.findViewById(R.id.toolbar2);
        this.f4772b = toolbar;
        if (toolbar != null) {
            toolbar.setTitle(getResources().getString(R.string.title_activity_settings));
            this.f4772b.setTitleTextColor(getResources().getColor(R.color.white));
            this.f4772b.setNavigationOnClickListener(new ViewOnClickListenerC0094a());
            ViewGroup.LayoutParams layoutParams = this.f4772b.getLayoutParams();
            layoutParams.height = x2.f0;
            this.f4772b.setLayoutParams(layoutParams);
            this.f4772b.setMinimumHeight(x2.f0);
        }
        return viewInflate;
    }
}
