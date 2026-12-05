package com.bytehamster.lib.preferencesearch;

import android.R;
import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;

/* JADX INFO: compiled from: SearchConfiguration.java */
/* JADX INFO: loaded from: classes.dex */
public class t {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private androidx.appcompat.app.e f4303f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private String f4306i;
    private String j;
    private String k;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private ArrayList<b> f4298a = new ArrayList<>();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private boolean f4299b = true;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private boolean f4300c = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f4301d = true;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f4302e = true;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f4304g = R.id.content;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private com.bytehamster.lib.preferencesearch.y.b f4305h = null;

    t() {
    }

    static t a(Bundle bundle) {
        t tVar = new t();
        tVar.f4298a = bundle.getParcelableArrayList("items");
        tVar.f4299b = bundle.getBoolean("history_enabled");
        tVar.f4305h = (com.bytehamster.lib.preferencesearch.y.b) bundle.getParcelable("reveal_anim_setting");
        tVar.f4301d = bundle.getBoolean("fuzzy");
        tVar.f4300c = bundle.getBoolean("breadcrumbs_enabled");
        tVar.f4302e = bundle.getBoolean("search_bar_enabled");
        tVar.k = bundle.getString("text_hint");
        tVar.f4306i = bundle.getString("text_clear_history");
        tVar.j = bundle.getString("text_no_results");
        return tVar;
    }

    private Bundle p() {
        Bundle bundle = new Bundle();
        bundle.putParcelableArrayList("items", this.f4298a);
        bundle.putBoolean("history_enabled", this.f4299b);
        bundle.putParcelable("reveal_anim_setting", this.f4305h);
        bundle.putBoolean("fuzzy", this.f4301d);
        bundle.putBoolean("breadcrumbs_enabled", this.f4300c);
        bundle.putBoolean("search_bar_enabled", this.f4302e);
        bundle.putString("text_hint", this.k);
        bundle.putString("text_clear_history", this.f4306i);
        bundle.putString("text_no_results", this.j);
        return bundle;
    }

    ArrayList<b> b() {
        return this.f4298a;
    }

    com.bytehamster.lib.preferencesearch.y.b c() {
        return this.f4305h;
    }

    public String d() {
        return this.k;
    }

    public String e() {
        return this.j;
    }

    public b f(int i2) {
        b bVar = new b(i2, this);
        this.f4298a.add(bVar);
        return bVar;
    }

    boolean g() {
        return this.f4300c;
    }

    boolean h() {
        return this.f4301d;
    }

    boolean i() {
        return this.f4299b;
    }

    boolean j() {
        return this.f4302e;
    }

    public void k(androidx.appcompat.app.e eVar) {
        this.f4303f = eVar;
        if (!(eVar instanceof x)) {
            throw new IllegalArgumentException("Activity must implement SearchPreferenceResultListener");
        }
    }

    public void l(String str) {
        this.f4306i = str;
    }

    public void m(String str) {
        this.k = str;
    }

    public void n(String str) {
        this.j = str;
    }

    public v o() {
        if (this.f4303f == null) {
            throw new IllegalStateException("setActivity() not called");
        }
        Bundle bundleP = p();
        v vVar = new v();
        vVar.D1(bundleP);
        this.f4303f.z().l().b(this.f4304g, vVar, "SearchPreferenceFragment").g("SearchPreferenceFragment").i();
        return vVar;
    }

    /* JADX INFO: compiled from: SearchConfiguration.java */
    public static class b implements Parcelable {
        public static final Parcelable.Creator<b> CREATOR = new a();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private String f4307b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final int f4308c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private final t f4309d;

        /* JADX INFO: compiled from: SearchConfiguration.java */
        static class a implements Parcelable.Creator<b> {
            a() {
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public b createFromParcel(Parcel parcel) {
                return new b(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
            public b[] newArray(int i2) {
                return new b[i2];
            }
        }

        @Override // android.os.Parcelable
        public int describeContents() {
            return 0;
        }

        String j() {
            return this.f4307b;
        }

        int k() {
            return this.f4308c;
        }

        @Override // android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i2) {
            parcel.writeString(this.f4307b);
            parcel.writeInt(this.f4308c);
        }

        private b(int i2, t tVar) {
            this.f4307b = "";
            this.f4308c = i2;
            this.f4309d = tVar;
        }

        private b(Parcel parcel) {
            this.f4307b = "";
            this.f4307b = parcel.readString();
            this.f4308c = parcel.readInt();
            this.f4309d = null;
        }
    }
}
