package androidx.preference;

import android.content.Context;
import android.content.res.TypedArray;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.Log;
import android.view.KeyEvent;
import android.view.View;
import android.widget.SeekBar;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public class SeekBarPreference extends Preference {
    int R;
    int S;
    private int T;
    private int U;
    boolean V;
    SeekBar W;
    private TextView X;
    boolean Y;
    private boolean Z;
    boolean a0;
    private SeekBar.OnSeekBarChangeListener b0;
    private View.OnKeyListener c0;

    class a implements SeekBar.OnSeekBarChangeListener {
        a() {
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i2, boolean z) {
            if (z) {
                SeekBarPreference seekBarPreference = SeekBarPreference.this;
                if (seekBarPreference.a0 || !seekBarPreference.V) {
                    seekBarPreference.Q0(seekBar);
                    return;
                }
            }
            SeekBarPreference seekBarPreference2 = SeekBarPreference.this;
            seekBarPreference2.R0(i2 + seekBarPreference2.S);
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
            SeekBarPreference.this.V = true;
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
            SeekBarPreference.this.V = false;
            int progress = seekBar.getProgress();
            SeekBarPreference seekBarPreference = SeekBarPreference.this;
            if (progress + seekBarPreference.S != seekBarPreference.R) {
                seekBarPreference.Q0(seekBar);
            }
        }
    }

    class b implements View.OnKeyListener {
        b() {
        }

        @Override // android.view.View.OnKeyListener
        public boolean onKey(View view, int i2, KeyEvent keyEvent) {
            if (keyEvent.getAction() != 0) {
                return false;
            }
            SeekBarPreference seekBarPreference = SeekBarPreference.this;
            if ((!seekBarPreference.Y && (i2 == 21 || i2 == 22)) || i2 == 23 || i2 == 66) {
                return false;
            }
            SeekBar seekBar = seekBarPreference.W;
            if (seekBar != null) {
                return seekBar.onKeyDown(i2, keyEvent);
            }
            Log.e("SeekBarPreference", "SeekBar view is null and hence cannot be adjusted.");
            return false;
        }
    }

    public SeekBarPreference(Context context, AttributeSet attributeSet, int i2, int i3) {
        super(context, attributeSet, i2, i3);
        this.b0 = new a();
        this.c0 = new b();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, t.t1, i2, i3);
        this.S = typedArrayObtainStyledAttributes.getInt(t.w1, 0);
        M0(typedArrayObtainStyledAttributes.getInt(t.u1, 100));
        N0(typedArrayObtainStyledAttributes.getInt(t.x1, 0));
        this.Y = typedArrayObtainStyledAttributes.getBoolean(t.v1, true);
        this.Z = typedArrayObtainStyledAttributes.getBoolean(t.y1, false);
        this.a0 = typedArrayObtainStyledAttributes.getBoolean(t.z1, false);
        typedArrayObtainStyledAttributes.recycle();
    }

    private void P0(int i2, boolean z) {
        int i3 = this.S;
        if (i2 < i3) {
            i2 = i3;
        }
        int i4 = this.T;
        if (i2 > i4) {
            i2 = i4;
        }
        if (i2 != this.R) {
            this.R = i2;
            R0(i2);
            i0(i2);
            if (z) {
                N();
            }
        }
    }

    public final void M0(int i2) {
        int i3 = this.S;
        if (i2 < i3) {
            i2 = i3;
        }
        if (i2 != this.T) {
            this.T = i2;
            N();
        }
    }

    public final void N0(int i2) {
        if (i2 != this.U) {
            this.U = Math.min(this.T - this.S, Math.abs(i2));
            N();
        }
    }

    public void O0(int i2) {
        P0(i2, true);
    }

    void Q0(SeekBar seekBar) {
        int progress = this.S + seekBar.getProgress();
        if (progress != this.R) {
            if (d(Integer.valueOf(progress))) {
                P0(progress, false);
            } else {
                seekBar.setProgress(this.R - this.S);
                R0(this.R);
            }
        }
    }

    void R0(int i2) {
        TextView textView = this.X;
        if (textView != null) {
            textView.setText(String.valueOf(i2));
        }
    }

    @Override // androidx.preference.Preference
    public void T(l lVar) {
        super.T(lVar);
        lVar.f2104b.setOnKeyListener(this.c0);
        this.W = (SeekBar) lVar.M(p.f2026c);
        TextView textView = (TextView) lVar.M(p.f2027d);
        this.X = textView;
        if (this.Z) {
            textView.setVisibility(0);
        } else {
            textView.setVisibility(8);
            this.X = null;
        }
        SeekBar seekBar = this.W;
        if (seekBar == null) {
            Log.e("SeekBarPreference", "SeekBar view is null in onBindViewHolder.");
            return;
        }
        seekBar.setOnSeekBarChangeListener(this.b0);
        this.W.setMax(this.T - this.S);
        int i2 = this.U;
        if (i2 != 0) {
            this.W.setKeyProgressIncrement(i2);
        } else {
            this.U = this.W.getKeyProgressIncrement();
        }
        this.W.setProgress(this.R - this.S);
        R0(this.R);
        this.W.setEnabled(I());
    }

    @Override // androidx.preference.Preference
    protected Object X(TypedArray typedArray, int i2) {
        return Integer.valueOf(typedArray.getInt(i2, 0));
    }

    @Override // androidx.preference.Preference
    protected void b0(Parcelable parcelable) {
        if (!parcelable.getClass().equals(c.class)) {
            super.b0(parcelable);
            return;
        }
        c cVar = (c) parcelable;
        super.b0(cVar.getSuperState());
        this.R = cVar.f1956b;
        this.S = cVar.f1957c;
        this.T = cVar.f1958d;
        N();
    }

    @Override // androidx.preference.Preference
    protected Parcelable c0() {
        Parcelable parcelableC0 = super.c0();
        if (K()) {
            return parcelableC0;
        }
        c cVar = new c(parcelableC0);
        cVar.f1956b = this.R;
        cVar.f1957c = this.S;
        cVar.f1958d = this.T;
        return cVar;
    }

    @Override // androidx.preference.Preference
    protected void d0(Object obj) {
        if (obj == null) {
            obj = 0;
        }
        O0(w(((Integer) obj).intValue()));
    }

    private static class c extends Preference.b {
        public static final Parcelable.Creator<c> CREATOR = new a();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        int f1956b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        int f1957c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        int f1958d;

        static class a implements Parcelable.Creator<c> {
            a() {
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
            public c createFromParcel(Parcel parcel) {
                return new c(parcel);
            }

            @Override // android.os.Parcelable.Creator
            /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
            public c[] newArray(int i2) {
                return new c[i2];
            }
        }

        c(Parcel parcel) {
            super(parcel);
            this.f1956b = parcel.readInt();
            this.f1957c = parcel.readInt();
            this.f1958d = parcel.readInt();
        }

        @Override // android.view.AbsSavedState, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i2) {
            super.writeToParcel(parcel, i2);
            parcel.writeInt(this.f1956b);
            parcel.writeInt(this.f1957c);
            parcel.writeInt(this.f1958d);
        }

        c(Parcelable parcelable) {
            super(parcelable);
        }
    }

    public SeekBarPreference(Context context, AttributeSet attributeSet, int i2) {
        this(context, attributeSet, i2, 0);
    }

    public SeekBarPreference(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, m.k);
    }
}
