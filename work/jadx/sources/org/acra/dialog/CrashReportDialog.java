package org.acra.dialog;

import android.R;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.text.Editable;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import e.t.d.g;
import org.acra.config.i;

/* JADX INFO: compiled from: CrashReportDialog.kt */
/* JADX INFO: loaded from: classes.dex */
public class CrashReportDialog extends Activity implements DialogInterface.OnClickListener {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f7849b = new a(null);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private LinearLayout f7850c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private EditText f7851d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private EditText f7852e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private org.acra.g.a f7853f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private i f7854g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private d f7855h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private int f7856i;
    protected AlertDialog j;

    /* JADX INFO: compiled from: CrashReportDialog.kt */
    public static final class a {
        private a() {
        }

        public /* synthetic */ a(g gVar) {
            this();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void c(CrashReportDialog crashReportDialog, DialogInterface dialogInterface) {
        e.t.d.i.f(crashReportDialog, "this$0");
        crashReportDialog.finish();
    }

    protected void a(View view) {
        e.t.d.i.f(view, "v");
        LinearLayout linearLayout = this.f7850c;
        if (linearLayout == null) {
            e.t.d.i.r("scrollable");
            linearLayout = null;
        }
        linearLayout.addView(view);
    }

    protected void b(Bundle bundle) {
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        i iVar = this.f7854g;
        i iVar2 = null;
        if (iVar == null) {
            e.t.d.i.r("dialogConfiguration");
            iVar = null;
        }
        String strK = iVar.k();
        if (strK != null) {
            if (!(strK.length() > 0)) {
                strK = null;
            }
            if (strK != null) {
                builder.setTitle(strK);
            }
        }
        i iVar3 = this.f7854g;
        if (iVar3 == null) {
            e.t.d.i.r("dialogConfiguration");
            iVar3 = null;
        }
        Integer numValueOf = Integer.valueOf(iVar3.h());
        if (!(numValueOf.intValue() != 0)) {
            numValueOf = null;
        }
        if (numValueOf != null) {
            builder.setIcon(numValueOf.intValue());
        }
        AlertDialog.Builder view = builder.setView(d(bundle));
        i iVar4 = this.f7854g;
        if (iVar4 == null) {
            e.t.d.i.r("dialogConfiguration");
            iVar4 = null;
        }
        String strF = iVar4.f();
        if (strF == null) {
            strF = getString(R.string.ok);
            e.t.d.i.e(strF, "getString(android.R.string.ok)");
        }
        AlertDialog.Builder positiveButton = view.setPositiveButton(strF, this);
        i iVar5 = this.f7854g;
        if (iVar5 == null) {
            e.t.d.i.r("dialogConfiguration");
        } else {
            iVar2 = iVar5;
        }
        String strD = iVar2.d();
        if (strD == null) {
            strD = getString(R.string.cancel);
            e.t.d.i.e(strD, "getString(android.R.string.cancel)");
        }
        positiveButton.setNegativeButton(strD, this);
        AlertDialog alertDialogCreate = builder.create();
        e.t.d.i.e(alertDialogCreate, "dialogBuilder.create()");
        m(alertDialogCreate);
        g().setCanceledOnTouchOutside(false);
        g().setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: org.acra.dialog.a
            @Override // android.content.DialogInterface.OnDismissListener
            public final void onDismiss(DialogInterface dialogInterface) {
                CrashReportDialog.c(this.f7857b, dialogInterface);
            }
        });
        g().show();
    }

    protected View d(Bundle bundle) {
        ScrollView scrollView = new ScrollView(this);
        int i2 = this.f7856i;
        scrollView.setPadding(i2, i2, i2, i2);
        scrollView.setLayoutParams(new ViewGroup.LayoutParams(-1, -1));
        scrollView.setFocusable(true);
        scrollView.setFocusableInTouchMode(true);
        LinearLayout linearLayout = this.f7850c;
        if (linearLayout == null) {
            e.t.d.i.r("scrollable");
            linearLayout = null;
        }
        scrollView.addView(linearLayout);
        a(j());
        View viewE = e();
        if (viewE != null) {
            viewE.setPadding(viewE.getPaddingLeft(), this.f7856i, viewE.getPaddingRight(), viewE.getPaddingBottom());
            a(viewE);
            EditText editTextF = f(bundle != null ? bundle.getString("comment") : null);
            a(editTextF);
            this.f7851d = editTextF;
        }
        View viewH = h();
        if (viewH != null) {
            viewH.setPadding(viewH.getPaddingLeft(), this.f7856i, viewH.getPaddingRight(), viewH.getPaddingBottom());
            a(viewH);
            EditText editTextI = i(bundle != null ? bundle.getString("email") : null);
            a(editTextI);
            this.f7852e = editTextI;
        }
        return scrollView;
    }

    protected View e() {
        i iVar = this.f7854g;
        if (iVar == null) {
            e.t.d.i.r("dialogConfiguration");
            iVar = null;
        }
        String strA = iVar.a();
        if (strA == null) {
            return null;
        }
        if (!(strA.length() > 0)) {
            strA = null;
        }
        if (strA == null) {
            return null;
        }
        TextView textView = new TextView(this);
        textView.setText(strA);
        return textView;
    }

    protected EditText f(CharSequence charSequence) {
        EditText editText = new EditText(this);
        editText.setLines(2);
        if (charSequence != null) {
            editText.setText(charSequence);
        }
        return editText;
    }

    protected AlertDialog g() {
        AlertDialog alertDialog = this.j;
        if (alertDialog != null) {
            return alertDialog;
        }
        e.t.d.i.r("dialog");
        return null;
    }

    protected View h() {
        i iVar = this.f7854g;
        if (iVar == null) {
            e.t.d.i.r("dialogConfiguration");
            iVar = null;
        }
        String strC = iVar.c();
        if (strC == null) {
            return null;
        }
        if (!(strC.length() > 0)) {
            strC = null;
        }
        if (strC == null) {
            return null;
        }
        TextView textView = new TextView(this);
        textView.setText(strC);
        return textView;
    }

    protected EditText i(CharSequence charSequence) {
        EditText editText = new EditText(this);
        editText.setSingleLine();
        editText.setInputType(33);
        if (charSequence == null) {
            org.acra.g.a aVar = this.f7853f;
            if (aVar == null) {
                e.t.d.i.r("sharedPreferencesFactory");
                aVar = null;
            }
            charSequence = aVar.a().getString("acra.user.email", "");
        }
        editText.setText(charSequence);
        return editText;
    }

    protected View j() {
        TextView textView = new TextView(this);
        i iVar = this.f7854g;
        if (iVar == null) {
            e.t.d.i.r("dialogConfiguration");
            iVar = null;
        }
        String strJ = iVar.j();
        if (strJ != null) {
            String str = strJ.length() > 0 ? strJ : null;
            if (str != null) {
                textView.setText(str);
            }
        }
        return textView;
    }

    protected int l() {
        TypedValue typedValue = new TypedValue();
        if (getTheme().resolveAttribute(R.attr.dialogPreferredPadding, typedValue, true)) {
            return TypedValue.complexToDimensionPixelSize(typedValue.data, getResources().getDisplayMetrics());
        }
        return 10;
    }

    protected void m(AlertDialog alertDialog) {
        e.t.d.i.f(alertDialog, "<set-?>");
        this.j = alertDialog;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i2) {
        String string;
        String string2;
        Editable text;
        Editable text2;
        e.t.d.i.f(dialogInterface, "dialog");
        d dVar = null;
        if (i2 == -1) {
            EditText editText = this.f7851d;
            if (editText == null || (text2 = editText.getText()) == null || (string = text2.toString()) == null) {
                string = "";
            }
            org.acra.g.a aVar = this.f7853f;
            if (aVar == null) {
                e.t.d.i.r("sharedPreferencesFactory");
                aVar = null;
            }
            SharedPreferences sharedPreferencesA = aVar.a();
            EditText editText2 = this.f7852e;
            if (editText2 == null || (text = editText2.getText()) == null || (string2 = text.toString()) == null) {
                string2 = sharedPreferencesA.getString("acra.user.email", "");
                e.t.d.i.c(string2);
            } else {
                sharedPreferencesA.edit().putString("acra.user.email", string2).apply();
            }
            d dVar2 = this.f7855h;
            if (dVar2 == null) {
                e.t.d.i.r("helper");
            } else {
                dVar = dVar2;
            }
            dVar.h(string, string2);
        } else {
            d dVar3 = this.f7855h;
            if (dVar3 == null) {
                e.t.d.i.r("helper");
            } else {
                dVar = dVar3;
            }
            dVar.b();
        }
        finish();
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        try {
            Intent intent = getIntent();
            e.t.d.i.e(intent, "intent");
            this.f7855h = new d(this, intent);
            LinearLayout linearLayout = new LinearLayout(this);
            this.f7850c = linearLayout;
            if (linearLayout == null) {
                e.t.d.i.r("scrollable");
                linearLayout = null;
            }
            boolean z = true;
            linearLayout.setOrientation(1);
            Context applicationContext = getApplicationContext();
            e.t.d.i.e(applicationContext, "applicationContext");
            d dVar = this.f7855h;
            if (dVar == null) {
                e.t.d.i.r("helper");
                dVar = null;
            }
            this.f7853f = new org.acra.g.a(applicationContext, dVar.d());
            d dVar2 = this.f7855h;
            if (dVar2 == null) {
                e.t.d.i.r("helper");
                dVar2 = null;
            }
            i iVar = (i) org.acra.config.b.b(dVar2.d(), i.class);
            this.f7854g = iVar;
            if (iVar == null) {
                e.t.d.i.r("dialogConfiguration");
                iVar = null;
            }
            Integer numI = iVar.i();
            if (numI != null && numI.intValue() == 0) {
                z = false;
            }
            Integer num = z ? numI : null;
            if (num != null) {
                setTheme(num.intValue());
            }
            this.f7856i = l();
            b(bundle);
        } catch (IllegalArgumentException unused) {
            finish();
        }
    }

    @Override // android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        Editable text;
        Editable text2;
        e.t.d.i.f(bundle, "outState");
        super.onSaveInstanceState(bundle);
        EditText editText = this.f7851d;
        if (editText != null && (text2 = editText.getText()) != null) {
            bundle.putString("comment", text2.toString());
        }
        EditText editText2 = this.f7852e;
        if (editText2 == null || (text = editText2.getText()) == null) {
            return;
        }
        bundle.putString("email", text.toString());
    }
}
