package c.b.a.b.t;

import android.R;
import android.app.Dialog;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Build;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;

/* JADX INFO: compiled from: InsetDialogOnTouchListener.java */
/* JADX INFO: loaded from: classes.dex */
public class a implements View.OnTouchListener {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Dialog f4152b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final int f4153c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final int f4154d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final int f4155e;

    public a(Dialog dialog, Rect rect) {
        this.f4152b = dialog;
        this.f4153c = rect.left;
        this.f4154d = rect.top;
        this.f4155e = ViewConfiguration.get(dialog.getContext()).getScaledWindowTouchSlop();
    }

    @Override // android.view.View.OnTouchListener
    public boolean onTouch(View view, MotionEvent motionEvent) {
        View viewFindViewById = view.findViewById(R.id.content);
        int left = this.f4153c + viewFindViewById.getLeft();
        int width = viewFindViewById.getWidth() + left;
        int top = this.f4154d + viewFindViewById.getTop();
        if (new RectF(left, top, width, viewFindViewById.getHeight() + top).contains(motionEvent.getX(), motionEvent.getY())) {
            return false;
        }
        MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
        if (motionEvent.getAction() == 1) {
            motionEventObtain.setAction(4);
        }
        if (Build.VERSION.SDK_INT < 28) {
            motionEventObtain.setAction(0);
            int i2 = this.f4155e;
            motionEventObtain.setLocation((-i2) - 1, (-i2) - 1);
        }
        view.performClick();
        return this.f4152b.onTouchEvent(motionEventObtain);
    }
}
