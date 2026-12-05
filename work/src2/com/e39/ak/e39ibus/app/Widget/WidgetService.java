package com.e39.ak.e39ibus.app.Widget;

import android.content.Intent;
import android.widget.RemoteViewsService;

/* JADX INFO: loaded from: classes.dex */
public class WidgetService extends RemoteViewsService {
    @Override // android.widget.RemoteViewsService
    public RemoteViewsService.RemoteViewsFactory onGetViewFactory(Intent intent) {
        return new b(getApplicationContext(), intent);
    }
}
