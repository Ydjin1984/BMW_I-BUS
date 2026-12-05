package com.onegravity.colorpicker;

import android.R;
import android.annotation.SuppressLint;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TabHost;

/* JADX INFO: compiled from: ColorPicker.java */
/* JADX INFO: loaded from: classes.dex */
public class a implements e, TabHost.OnTabChangeListener {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static int f7164b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final int f7165c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Context f7166d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final int f7167e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f7168f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final boolean f7169g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Dialog f7170h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final com.onegravity.colorpicker.b f7171i;
    private com.onegravity.colorpicker.c j;
    private com.onegravity.colorpicker.d k;
    private String l;

    /* JADX INFO: renamed from: com.onegravity.colorpicker.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: ColorPicker.java */
    class DialogInterfaceOnCancelListenerC0184a implements DialogInterface.OnCancelListener {
        DialogInterfaceOnCancelListenerC0184a() {
        }

        @Override // android.content.DialogInterface.OnCancelListener
        public void onCancel(DialogInterface dialogInterface) {
            a aVar = a.this;
            aVar.l(aVar.f7167e);
        }
    }

    /* JADX INFO: compiled from: ColorPicker.java */
    class b implements DialogInterface.OnClickListener {
        b() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            a aVar = a.this;
            aVar.l(aVar.f7167e);
        }
    }

    /* JADX INFO: compiled from: ColorPicker.java */
    class c implements DialogInterface.OnClickListener {
        c() {
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i2) {
            a aVar = a.this;
            aVar.l(aVar.f7168f);
        }
    }

    /* JADX INFO: compiled from: ColorPicker.java */
    class d implements TabHost.TabContentFactory {
        d() {
        }

        @Override // android.widget.TabHost.TabContentFactory
        public View createTabContent(String str) {
            if (str.equals("wheel")) {
                a aVar = a.this;
                aVar.j = new com.onegravity.colorpicker.c(aVar.f7167e, a.this.f7168f, a.this.f7169g, a.this);
                return a.this.j.b(a.this.f7166d);
            }
            if (!str.equals("exact")) {
                return null;
            }
            a aVar2 = a.this;
            aVar2.k = new com.onegravity.colorpicker.d(aVar2.f7167e, a.this.f7168f, a.this.f7169g, a.this);
            return a.this.k.j(a.this.f7166d);
        }
    }

    public a(Context context, int i2, boolean z, com.onegravity.colorpicker.b bVar) {
        int i3 = f7164b;
        f7164b = i3 + 1;
        this.f7165c = i3;
        this.f7166d = context;
        this.f7167e = i2;
        this.f7168f = i2;
        this.f7169g = z;
        this.f7171i = bVar;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void l(int i2) {
        com.onegravity.colorpicker.b bVar = this.f7171i;
        if (bVar != null) {
            bVar.b(i2);
            this.f7171i.a();
        }
    }

    private void m(View view) {
        TabHost tabHost = (TabHost) view.findViewById(R.id.tabhost);
        tabHost.setup();
        tabHost.clearAllTabs();
        tabHost.setOnTabChangedListener(null);
        d dVar = new d();
        tabHost.addTab(tabHost.newTabSpec("wheel").setIndicator(this.f7166d.getString(j.f7216b)).setContent(dVar));
        tabHost.addTab(tabHost.newTabSpec("exact").setIndicator(this.f7166d.getString(j.f7215a)).setContent(dVar));
        tabHost.setOnTabChangedListener(this);
        String str = this.l;
        tabHost.setCurrentTabByTag(str != null ? str : "wheel");
    }

    @Override // com.onegravity.colorpicker.e
    public void b(int i2) {
        this.f7168f = i2;
        com.onegravity.colorpicker.b bVar = this.f7171i;
        if (bVar != null) {
            bVar.b(i2);
        }
    }

    @SuppressLint({"InflateParams"})
    public int n() {
        View viewInflate = LayoutInflater.from(this.f7166d).inflate(i.f7211b, (ViewGroup) null);
        m(viewInflate);
        androidx.appcompat.app.d dVarA = new androidx.appcompat.app.d.a(this.f7166d).r(viewInflate).d(true).m(R.string.ok, new c()).i(R.string.cancel, new b()).k(new DialogInterfaceOnCancelListenerC0184a()).a();
        this.f7170h = dVarA;
        dVarA.setCanceledOnTouchOutside(false);
        this.f7170h.show();
        this.f7170h.getWindow().clearFlags(131080);
        return this.f7165c;
    }

    @Override // android.widget.TabHost.OnTabChangeListener
    public void onTabChanged(String str) {
        this.l = str;
        if (str.equals("wheel") && this.j != null) {
            this.k.k(this.f7166d);
            this.j.a(this.f7168f);
        } else {
            if (!str.equals("exact") || this.k == null) {
                return;
            }
            this.j.c();
            this.k.i(this.f7166d, this.f7168f);
        }
    }
}
