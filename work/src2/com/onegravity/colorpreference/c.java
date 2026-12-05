package com.onegravity.colorpreference;

import android.app.Activity;
import android.content.Context;
import android.graphics.Color;

/* JADX INFO: compiled from: ColorUtils.java */
/* JADX INFO: loaded from: classes.dex */
class c {
    static void a(Context context, a.InterfaceC0185a interfaceC0185a, String str) {
        a aVar;
        Activity activityA = e.a(context);
        if (activityA == null || (aVar = (a) activityA.getFragmentManager().findFragmentByTag(str)) == null) {
            return;
        }
        aVar.a(interfaceC0185a);
    }

    static int[] b(int i2, Context context) {
        String[] stringArray = context.getResources().getStringArray(i2);
        int[] intArray = context.getResources().getIntArray(i2);
        boolean z = stringArray[0] != null;
        int length = z ? stringArray.length : intArray.length;
        int[] iArr = new int[length];
        for (int i3 = 0; i3 < length; i3++) {
            iArr[i3] = z ? Color.parseColor(stringArray[i3]) : intArray[i3];
        }
        return iArr;
    }
}
