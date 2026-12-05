package com.e39.ak.e39ibus.app.m1.d;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;

/* JADX INFO: compiled from: LogsUtil.java */
/* JADX INFO: loaded from: classes.dex */
public class a {
    public static StringBuilder a() {
        StringBuilder sb = new StringBuilder();
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(Runtime.getRuntime().exec("logcat -d").getInputStream()));
            while (true) {
                String line = bufferedReader.readLine();
                if (line == null) {
                    break;
                }
                sb.append(line + "\n");
            }
        } catch (IOException e2) {
            e2.printStackTrace();
        }
        return sb;
    }
}
