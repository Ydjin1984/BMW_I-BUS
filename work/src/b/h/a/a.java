package b.h.a;

import android.content.Context;
import android.database.ContentObserver;
import android.database.Cursor;
import android.database.DataSetObserver;
import android.os.Handler;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.Filter;
import android.widget.Filterable;

/* JADX INFO: compiled from: CursorAdapter.java */
/* JADX INFO: loaded from: classes.dex */
public abstract class a extends BaseAdapter implements Filterable, b.h.a.b.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected boolean f3275b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected boolean f3276c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected Cursor f3277d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected Context f3278e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected int f3279f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected C0059a f3280g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected DataSetObserver f3281h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected b.h.a.b f3282i;

    /* JADX INFO: renamed from: b.h.a.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: CursorAdapter.java */
    private class C0059a extends ContentObserver {
        C0059a() {
            super(new Handler());
        }

        @Override // android.database.ContentObserver
        public boolean deliverSelfNotifications() {
            return true;
        }

        @Override // android.database.ContentObserver
        public void onChange(boolean z) {
            a.this.i();
        }
    }

    /* JADX INFO: compiled from: CursorAdapter.java */
    private class b extends DataSetObserver {
        b() {
        }

        @Override // android.database.DataSetObserver
        public void onChanged() {
            a aVar = a.this;
            aVar.f3275b = true;
            aVar.notifyDataSetChanged();
        }

        @Override // android.database.DataSetObserver
        public void onInvalidated() {
            a aVar = a.this;
            aVar.f3275b = false;
            aVar.notifyDataSetInvalidated();
        }
    }

    public a(Context context, Cursor cursor, boolean z) {
        f(context, cursor, z ? 1 : 2);
    }

    public abstract CharSequence a(Cursor cursor);

    public void b(Cursor cursor) {
        Cursor cursorJ = j(cursor);
        if (cursorJ != null) {
            cursorJ.close();
        }
    }

    @Override // b.h.a.b.a
    public Cursor c() {
        return this.f3277d;
    }

    public abstract void e(View view, Context context, Cursor cursor);

    void f(Context context, Cursor cursor, int i2) {
        if ((i2 & 1) == 1) {
            i2 |= 2;
            this.f3276c = true;
        } else {
            this.f3276c = false;
        }
        boolean z = cursor != null;
        this.f3277d = cursor;
        this.f3275b = z;
        this.f3278e = context;
        this.f3279f = z ? cursor.getColumnIndexOrThrow("_id") : -1;
        if ((i2 & 2) == 2) {
            this.f3280g = new C0059a();
            this.f3281h = new b();
        } else {
            this.f3280g = null;
            this.f3281h = null;
        }
        if (z) {
            C0059a c0059a = this.f3280g;
            if (c0059a != null) {
                cursor.registerContentObserver(c0059a);
            }
            DataSetObserver dataSetObserver = this.f3281h;
            if (dataSetObserver != null) {
                cursor.registerDataSetObserver(dataSetObserver);
            }
        }
    }

    public abstract View g(Context context, Cursor cursor, ViewGroup viewGroup);

    @Override // android.widget.Adapter
    public int getCount() {
        Cursor cursor;
        if (!this.f3275b || (cursor = this.f3277d) == null) {
            return 0;
        }
        return cursor.getCount();
    }

    @Override // android.widget.BaseAdapter, android.widget.SpinnerAdapter
    public View getDropDownView(int i2, View view, ViewGroup viewGroup) {
        if (!this.f3275b) {
            return null;
        }
        this.f3277d.moveToPosition(i2);
        if (view == null) {
            view = g(this.f3278e, this.f3277d, viewGroup);
        }
        e(view, this.f3278e, this.f3277d);
        return view;
    }

    @Override // android.widget.Filterable
    public Filter getFilter() {
        if (this.f3282i == null) {
            this.f3282i = new b.h.a.b(this);
        }
        return this.f3282i;
    }

    @Override // android.widget.Adapter
    public Object getItem(int i2) {
        Cursor cursor;
        if (!this.f3275b || (cursor = this.f3277d) == null) {
            return null;
        }
        cursor.moveToPosition(i2);
        return this.f3277d;
    }

    @Override // android.widget.Adapter
    public long getItemId(int i2) {
        Cursor cursor;
        if (this.f3275b && (cursor = this.f3277d) != null && cursor.moveToPosition(i2)) {
            return this.f3277d.getLong(this.f3279f);
        }
        return 0L;
    }

    @Override // android.widget.Adapter
    public View getView(int i2, View view, ViewGroup viewGroup) {
        if (!this.f3275b) {
            throw new IllegalStateException("this should only be called when the cursor is valid");
        }
        if (this.f3277d.moveToPosition(i2)) {
            if (view == null) {
                view = h(this.f3278e, this.f3277d, viewGroup);
            }
            e(view, this.f3278e, this.f3277d);
            return view;
        }
        throw new IllegalStateException("couldn't move cursor to position " + i2);
    }

    public abstract View h(Context context, Cursor cursor, ViewGroup viewGroup);

    protected void i() {
        Cursor cursor;
        if (!this.f3276c || (cursor = this.f3277d) == null || cursor.isClosed()) {
            return;
        }
        this.f3275b = this.f3277d.requery();
    }

    public Cursor j(Cursor cursor) {
        Cursor cursor2 = this.f3277d;
        if (cursor == cursor2) {
            return null;
        }
        if (cursor2 != null) {
            C0059a c0059a = this.f3280g;
            if (c0059a != null) {
                cursor2.unregisterContentObserver(c0059a);
            }
            DataSetObserver dataSetObserver = this.f3281h;
            if (dataSetObserver != null) {
                cursor2.unregisterDataSetObserver(dataSetObserver);
            }
        }
        this.f3277d = cursor;
        if (cursor != null) {
            C0059a c0059a2 = this.f3280g;
            if (c0059a2 != null) {
                cursor.registerContentObserver(c0059a2);
            }
            DataSetObserver dataSetObserver2 = this.f3281h;
            if (dataSetObserver2 != null) {
                cursor.registerDataSetObserver(dataSetObserver2);
            }
            this.f3279f = cursor.getColumnIndexOrThrow("_id");
            this.f3275b = true;
            notifyDataSetChanged();
        } else {
            this.f3279f = -1;
            this.f3275b = false;
            notifyDataSetInvalidated();
        }
        return cursor2;
    }
}
