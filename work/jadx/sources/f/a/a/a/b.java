package f.a.a.a;

import android.content.Context;
import android.content.ContextWrapper;
import android.util.Log;
import android.view.Display;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.Toast;

/* JADX INFO: compiled from: SafeToastContext.java */
/* JADX INFO: loaded from: classes.dex */
final class b extends ContextWrapper {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private Toast f7337a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private f.a.a.a.a f7338b;

    /* JADX INFO: renamed from: f.a.a.a.b$b, reason: collision with other inner class name */
    /* JADX INFO: compiled from: SafeToastContext.java */
    private final class C0189b extends ContextWrapper {
        @Override // android.content.ContextWrapper, android.content.Context
        public Object getSystemService(String str) {
            return "window".equals(str) ? new c((WindowManager) getBaseContext().getSystemService(str)) : super.getSystemService(str);
        }

        private C0189b(Context context) {
            super(context);
        }
    }

    /* JADX INFO: compiled from: SafeToastContext.java */
    private final class c implements WindowManager {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final WindowManager f7340b;

        @Override // android.view.ViewManager
        public void addView(View view, ViewGroup.LayoutParams layoutParams) {
            try {
                Log.d("WindowManagerWrapper", "WindowManager's addView(view, params) has been hooked.");
                this.f7340b.addView(view, layoutParams);
            } catch (WindowManager.BadTokenException e2) {
                Log.i("WindowManagerWrapper", e2.getMessage());
                if (b.this.f7338b != null) {
                    b.this.f7338b.a(b.this.f7337a);
                }
            } catch (Throwable th) {
                Log.e("WindowManagerWrapper", "[addView]", th);
            }
        }

        @Override // android.view.WindowManager
        public Display getDefaultDisplay() {
            return this.f7340b.getDefaultDisplay();
        }

        @Override // android.view.ViewManager
        public void removeView(View view) {
            this.f7340b.removeView(view);
        }

        @Override // android.view.WindowManager
        public void removeViewImmediate(View view) {
            this.f7340b.removeViewImmediate(view);
        }

        @Override // android.view.ViewManager
        public void updateViewLayout(View view, ViewGroup.LayoutParams layoutParams) {
            this.f7340b.updateViewLayout(view, layoutParams);
        }

        private c(WindowManager windowManager) {
            this.f7340b = windowManager;
        }
    }

    b(Context context, Toast toast) {
        super(context);
        this.f7337a = toast;
    }

    public void c(f.a.a.a.a aVar) {
        this.f7338b = aVar;
    }

    @Override // android.content.ContextWrapper, android.content.Context
    public Context getApplicationContext() {
        return new C0189b(getBaseContext().getApplicationContext());
    }
}
