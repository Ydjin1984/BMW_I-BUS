package com.e39.ak.e39ibus.app.d3.c;

import android.hardware.usb.UsbRequest;
import java.lang.reflect.Field;
import java.nio.ByteBuffer;

/* JADX INFO: compiled from: SafeUsbRequest.java */
/* JADX INFO: loaded from: classes.dex */
public class b extends UsbRequest {
    @Override // android.hardware.usb.UsbRequest
    public boolean queue(ByteBuffer byteBuffer, int i2) {
        try {
            Field declaredField = UsbRequest.class.getDeclaredField("mBuffer");
            Field declaredField2 = UsbRequest.class.getDeclaredField("mLength");
            declaredField.setAccessible(true);
            declaredField2.setAccessible(true);
            declaredField.set(this, byteBuffer);
            declaredField2.set(this, Integer.valueOf(i2));
            return super.queue(byteBuffer, i2);
        } catch (Exception e2) {
            throw new RuntimeException(e2);
        }
    }
}
