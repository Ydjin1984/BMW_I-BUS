package androidx.preference;

import android.R;
import android.util.SparseArray;
import android.view.View;
import androidx.recyclerview.widget.RecyclerView;

/* JADX INFO: compiled from: PreferenceViewHolder.java */
/* JADX INFO: loaded from: classes.dex */
public class l extends RecyclerView.d0 {
    private final SparseArray<View> t;
    private boolean u;
    private boolean v;

    l(View view) {
        super(view);
        SparseArray<View> sparseArray = new SparseArray<>(4);
        this.t = sparseArray;
        sparseArray.put(R.id.title, view.findViewById(R.id.title));
        sparseArray.put(R.id.summary, view.findViewById(R.id.summary));
        sparseArray.put(R.id.icon, view.findViewById(R.id.icon));
        int i2 = p.f2024a;
        sparseArray.put(i2, view.findViewById(i2));
        sparseArray.put(R.id.icon_frame, view.findViewById(R.id.icon_frame));
    }

    public View M(int i2) {
        View view = this.t.get(i2);
        if (view != null) {
            return view;
        }
        View viewFindViewById = this.f2104b.findViewById(i2);
        if (viewFindViewById != null) {
            this.t.put(i2, viewFindViewById);
        }
        return viewFindViewById;
    }

    public boolean N() {
        return this.u;
    }

    public boolean O() {
        return this.v;
    }

    public void P(boolean z) {
        this.u = z;
    }

    public void Q(boolean z) {
        this.v = z;
    }
}
