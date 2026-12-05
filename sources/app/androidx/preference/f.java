package androidx.preference;

import android.R;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.lifecycle.x;

/* JADX INFO: compiled from: PreferenceDialogFragmentCompat.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class f extends androidx.fragment.app.d implements DialogInterface.OnClickListener {
    private DialogPreference s0;
    private CharSequence t0;
    private CharSequence u0;
    private CharSequence v0;
    private CharSequence w0;
    private int x0;
    private BitmapDrawable y0;
    private int z0;

    private void n2(Dialog dialog) {
        dialog.getWindow().setSoftInputMode(5);
    }

    @Override // androidx.fragment.app.d, androidx.fragment.app.Fragment
    public void R0(Bundle bundle) {
        super.R0(bundle);
        bundle.putCharSequence("PreferenceDialogFragment.title", this.t0);
        bundle.putCharSequence("PreferenceDialogFragment.positiveText", this.u0);
        bundle.putCharSequence("PreferenceDialogFragment.negativeText", this.v0);
        bundle.putCharSequence("PreferenceDialogFragment.message", this.w0);
        bundle.putInt("PreferenceDialogFragment.layout", this.x0);
        BitmapDrawable bitmapDrawable = this.y0;
        if (bitmapDrawable != null) {
            bundle.putParcelable("PreferenceDialogFragment.icon", bitmapDrawable.getBitmap());
        }
    }

    @Override // androidx.fragment.app.d
    public Dialog a2(Bundle bundle) {
        androidx.fragment.app.e eVarO = o();
        this.z0 = -2;
        androidx.appcompat.app.d.a aVarJ = new androidx.appcompat.app.d.a(eVarO).q(this.t0).f(this.y0).n(this.u0, this).j(this.v0, this);
        View viewK2 = k2(eVarO);
        if (viewK2 != null) {
            j2(viewK2);
            aVarJ.r(viewK2);
        } else {
            aVarJ.g(this.w0);
        }
        m2(aVarJ);
        androidx.appcompat.app.d dVarA = aVarJ.a();
        if (i2()) {
            n2(dVarA);
        }
        return dVarA;
    }

    public DialogPreference h2() {
        if (this.s0 == null) {
            this.s0 = (DialogPreference) ((DialogPreference.a) Z()).h(t().getString("key"));
        }
        return this.s0;
    }

    protected boolean i2() {
        return false;
    }

    protected void j2(View view) {
        View viewFindViewById = view.findViewById(R.id.message);
        if (viewFindViewById != null) {
            CharSequence charSequence = this.w0;
            int i2 = 8;
            if (!TextUtils.isEmpty(charSequence)) {
                if (viewFindViewById instanceof TextView) {
                    ((TextView) viewFindViewById).setText(charSequence);
                }
                i2 = 0;
            }
            if (viewFindViewById.getVisibility() != i2) {
                viewFindViewById.setVisibility(i2);
            }
        }
    }

    protected View k2(Context context) {
        int i2 = this.x0;
        if (i2 == 0) {
            return null;
        }
        return G().inflate(i2, (ViewGroup) null);
    }

    public abstract void l2(boolean z);

    protected void m2(androidx.appcompat.app.d.a aVar) {
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i2) {
        this.z0 = i2;
    }

    @Override // androidx.fragment.app.d, android.content.DialogInterface.OnDismissListener
    public void onDismiss(DialogInterface dialogInterface) {
        super.onDismiss(dialogInterface);
        l2(this.z0 == -1);
    }

    @Override // androidx.fragment.app.d, androidx.fragment.app.Fragment
    public void v0(Bundle bundle) {
        super.v0(bundle);
        x xVarZ = Z();
        if (!(xVarZ instanceof DialogPreference.a)) {
            throw new IllegalStateException("Target fragment must implement TargetFragment interface");
        }
        DialogPreference.a aVar = (DialogPreference.a) xVarZ;
        String string = t().getString("key");
        if (bundle != null) {
            this.t0 = bundle.getCharSequence("PreferenceDialogFragment.title");
            this.u0 = bundle.getCharSequence("PreferenceDialogFragment.positiveText");
            this.v0 = bundle.getCharSequence("PreferenceDialogFragment.negativeText");
            this.w0 = bundle.getCharSequence("PreferenceDialogFragment.message");
            this.x0 = bundle.getInt("PreferenceDialogFragment.layout", 0);
            Bitmap bitmap = (Bitmap) bundle.getParcelable("PreferenceDialogFragment.icon");
            if (bitmap != null) {
                this.y0 = new BitmapDrawable(R(), bitmap);
                return;
            }
            return;
        }
        DialogPreference dialogPreference = (DialogPreference) aVar.h(string);
        this.s0 = dialogPreference;
        this.t0 = dialogPreference.P0();
        this.u0 = this.s0.R0();
        this.v0 = this.s0.Q0();
        this.w0 = this.s0.O0();
        this.x0 = this.s0.N0();
        Drawable drawableM0 = this.s0.M0();
        if (drawableM0 == null || (drawableM0 instanceof BitmapDrawable)) {
            this.y0 = (BitmapDrawable) drawableM0;
            return;
        }
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(drawableM0.getIntrinsicWidth(), drawableM0.getIntrinsicHeight(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        drawableM0.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
        drawableM0.draw(canvas);
        this.y0 = new BitmapDrawable(R(), bitmapCreateBitmap);
    }
}
