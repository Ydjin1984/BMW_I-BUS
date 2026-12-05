package androidx.appcompat.view.menu;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AbsListView;
import android.widget.CheckBox;
import android.widget.CompoundButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.TextView;
import androidx.appcompat.widget.b1;
import b.g.l.b0;

/* JADX INFO: loaded from: classes.dex */
public class ListMenuItemView extends LinearLayout implements n.a, AbsListView.SelectionBoundsAdjuster {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private i f333b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private ImageView f334c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private RadioButton f335d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private TextView f336e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private CheckBox f337f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private TextView f338g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private ImageView f339h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private ImageView f340i;
    private LinearLayout j;
    private Drawable k;
    private int l;
    private Context m;
    private boolean n;
    private Drawable o;
    private boolean p;
    private LayoutInflater q;
    private boolean r;

    public ListMenuItemView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, b.a.a.G);
    }

    private void a(View view) {
        b(view, -1);
    }

    private void b(View view, int i2) {
        LinearLayout linearLayout = this.j;
        if (linearLayout != null) {
            linearLayout.addView(view, i2);
        } else {
            addView(view, i2);
        }
    }

    private void c() {
        CheckBox checkBox = (CheckBox) getInflater().inflate(b.a.g.f2483h, (ViewGroup) this, false);
        this.f337f = checkBox;
        a(checkBox);
    }

    private void f() {
        ImageView imageView = (ImageView) getInflater().inflate(b.a.g.f2484i, (ViewGroup) this, false);
        this.f334c = imageView;
        b(imageView, 0);
    }

    private void g() {
        RadioButton radioButton = (RadioButton) getInflater().inflate(b.a.g.k, (ViewGroup) this, false);
        this.f335d = radioButton;
        a(radioButton);
    }

    private LayoutInflater getInflater() {
        if (this.q == null) {
            this.q = LayoutInflater.from(getContext());
        }
        return this.q;
    }

    private void setSubMenuArrowVisible(boolean z) {
        ImageView imageView = this.f339h;
        if (imageView != null) {
            imageView.setVisibility(z ? 0 : 8);
        }
    }

    @Override // android.widget.AbsListView.SelectionBoundsAdjuster
    public void adjustListItemSelectionBounds(Rect rect) {
        ImageView imageView = this.f340i;
        if (imageView == null || imageView.getVisibility() != 0) {
            return;
        }
        LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) this.f340i.getLayoutParams();
        rect.top += this.f340i.getHeight() + layoutParams.topMargin + layoutParams.bottomMargin;
    }

    @Override // androidx.appcompat.view.menu.n.a
    public boolean d() {
        return false;
    }

    @Override // androidx.appcompat.view.menu.n.a
    public void e(i iVar, int i2) {
        this.f333b = iVar;
        setVisibility(iVar.isVisible() ? 0 : 8);
        setTitle(iVar.i(this));
        setCheckable(iVar.isCheckable());
        h(iVar.A(), iVar.g());
        setIcon(iVar.getIcon());
        setEnabled(iVar.isEnabled());
        setSubMenuArrowVisible(iVar.hasSubMenu());
        setContentDescription(iVar.getContentDescription());
    }

    @Override // androidx.appcompat.view.menu.n.a
    public i getItemData() {
        return this.f333b;
    }

    public void h(boolean z, char c2) {
        int i2 = (z && this.f333b.A()) ? 0 : 8;
        if (i2 == 0) {
            this.f338g.setText(this.f333b.h());
        }
        if (this.f338g.getVisibility() != i2) {
            this.f338g.setVisibility(i2);
        }
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        b0.u0(this, this.k);
        TextView textView = (TextView) findViewById(b.a.f.M);
        this.f336e = textView;
        int i2 = this.l;
        if (i2 != -1) {
            textView.setTextAppearance(this.m, i2);
        }
        this.f338g = (TextView) findViewById(b.a.f.F);
        ImageView imageView = (ImageView) findViewById(b.a.f.I);
        this.f339h = imageView;
        if (imageView != null) {
            imageView.setImageDrawable(this.o);
        }
        this.f340i = (ImageView) findViewById(b.a.f.r);
        this.j = (LinearLayout) findViewById(b.a.f.l);
    }

    @Override // android.widget.LinearLayout, android.view.View
    protected void onMeasure(int i2, int i3) {
        if (this.f334c != null && this.n) {
            ViewGroup.LayoutParams layoutParams = getLayoutParams();
            LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) this.f334c.getLayoutParams();
            int i4 = layoutParams.height;
            if (i4 > 0 && layoutParams2.width <= 0) {
                layoutParams2.width = i4;
            }
        }
        super.onMeasure(i2, i3);
    }

    public void setCheckable(boolean z) {
        CompoundButton compoundButton;
        CompoundButton compoundButton2;
        if (!z && this.f335d == null && this.f337f == null) {
            return;
        }
        if (this.f333b.m()) {
            if (this.f335d == null) {
                g();
            }
            compoundButton = this.f335d;
            compoundButton2 = this.f337f;
        } else {
            if (this.f337f == null) {
                c();
            }
            compoundButton = this.f337f;
            compoundButton2 = this.f335d;
        }
        if (z) {
            compoundButton.setChecked(this.f333b.isChecked());
            if (compoundButton.getVisibility() != 0) {
                compoundButton.setVisibility(0);
            }
            if (compoundButton2 == null || compoundButton2.getVisibility() == 8) {
                return;
            }
            compoundButton2.setVisibility(8);
            return;
        }
        CheckBox checkBox = this.f337f;
        if (checkBox != null) {
            checkBox.setVisibility(8);
        }
        RadioButton radioButton = this.f335d;
        if (radioButton != null) {
            radioButton.setVisibility(8);
        }
    }

    public void setChecked(boolean z) {
        CompoundButton compoundButton;
        if (this.f333b.m()) {
            if (this.f335d == null) {
                g();
            }
            compoundButton = this.f335d;
        } else {
            if (this.f337f == null) {
                c();
            }
            compoundButton = this.f337f;
        }
        compoundButton.setChecked(z);
    }

    public void setForceShowIcon(boolean z) {
        this.r = z;
        this.n = z;
    }

    public void setGroupDividerEnabled(boolean z) {
        ImageView imageView = this.f340i;
        if (imageView != null) {
            imageView.setVisibility((this.p || !z) ? 8 : 0);
        }
    }

    public void setIcon(Drawable drawable) {
        boolean z = this.f333b.z() || this.r;
        if (z || this.n) {
            ImageView imageView = this.f334c;
            if (imageView == null && drawable == null && !this.n) {
                return;
            }
            if (imageView == null) {
                f();
            }
            if (drawable == null && !this.n) {
                this.f334c.setVisibility(8);
                return;
            }
            ImageView imageView2 = this.f334c;
            if (!z) {
                drawable = null;
            }
            imageView2.setImageDrawable(drawable);
            if (this.f334c.getVisibility() != 0) {
                this.f334c.setVisibility(0);
            }
        }
    }

    public void setTitle(CharSequence charSequence) {
        if (charSequence == null) {
            if (this.f336e.getVisibility() != 8) {
                this.f336e.setVisibility(8);
            }
        } else {
            this.f336e.setText(charSequence);
            if (this.f336e.getVisibility() != 0) {
                this.f336e.setVisibility(0);
            }
        }
    }

    public ListMenuItemView(Context context, AttributeSet attributeSet, int i2) {
        super(context, attributeSet);
        b1 b1VarV = b1.v(getContext(), attributeSet, b.a.j.b2, i2, 0);
        this.k = b1VarV.g(b.a.j.d2);
        this.l = b1VarV.n(b.a.j.c2, -1);
        this.n = b1VarV.a(b.a.j.e2, false);
        this.m = context;
        this.o = b1VarV.g(b.a.j.f2);
        TypedArray typedArrayObtainStyledAttributes = context.getTheme().obtainStyledAttributes(null, new int[]{R.attr.divider}, b.a.a.C, 0);
        this.p = typedArrayObtainStyledAttributes.hasValue(0);
        b1VarV.w();
        typedArrayObtainStyledAttributes.recycle();
    }
}
