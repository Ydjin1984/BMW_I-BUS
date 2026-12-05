package f.a.a.a;

import android.content.Context;
import android.os.Build;
import android.view.View;
import android.widget.Toast;
import java.lang.reflect.Field;

/* JADX INFO: compiled from: ToastCompat.java */
/* JADX INFO: loaded from: classes.dex */
public final class c extends Toast {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final Toast f7342a;

    private c(Context context, Toast toast) {
        super(context);
        this.f7342a = toast;
    }

    public static c a(Context context, CharSequence charSequence, int i2) {
        Toast toastMakeText = Toast.makeText(context, charSequence, i2);
        c(toastMakeText.getView(), new b(context, toastMakeText));
        return new c(context, toastMakeText);
    }

    private static void c(View view, Context context) {
        if (Build.VERSION.SDK_INT == 25) {
            try {
                Field declaredField = View.class.getDeclaredField("mContext");
                declaredField.setAccessible(true);
                declaredField.set(view, context);
            } catch (Throwable th) {
                th.printStackTrace();
            }
        }
    }

    public c b(a aVar) {
        Context context = getView().getContext();
        if (context instanceof b) {
            ((b) context).c(aVar);
        }
        return this;
    }

    @Override // android.widget.Toast
    public int getDuration() {
        return this.f7342a.getDuration();
    }

    @Override // android.widget.Toast
    public int getGravity() {
        return this.f7342a.getGravity();
    }

    @Override // android.widget.Toast
    public float getHorizontalMargin() {
        return this.f7342a.getHorizontalMargin();
    }

    @Override // android.widget.Toast
    public float getVerticalMargin() {
        return this.f7342a.getVerticalMargin();
    }

    @Override // android.widget.Toast
    public View getView() {
        return this.f7342a.getView();
    }

    @Override // android.widget.Toast
    public int getXOffset() {
        return this.f7342a.getXOffset();
    }

    @Override // android.widget.Toast
    public int getYOffset() {
        return this.f7342a.getYOffset();
    }

    @Override // android.widget.Toast
    public void setDuration(int i2) {
        this.f7342a.setDuration(i2);
    }

    @Override // android.widget.Toast
    public void setGravity(int i2, int i3, int i4) {
        this.f7342a.setGravity(i2, i3, i4);
    }

    @Override // android.widget.Toast
    public void setMargin(float f2, float f3) {
        this.f7342a.setMargin(f2, f3);
    }

    @Override // android.widget.Toast
    public void setText(int i2) {
        this.f7342a.setText(i2);
    }

    @Override // android.widget.Toast
    public void setView(View view) {
        this.f7342a.setView(view);
        c(view, new b(view.getContext(), this));
    }

    @Override // android.widget.Toast
    public void show() {
        this.f7342a.show();
    }

    @Override // android.widget.Toast
    public void setText(CharSequence charSequence) {
        this.f7342a.setText(charSequence);
    }
}
