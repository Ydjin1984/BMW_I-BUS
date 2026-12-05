package com.e39.ak.e39ibus.app.j2.c.a;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileFilter;
import java.io.FileReader;
import java.util.ArrayList;
import java.util.regex.Pattern;

/* JADX INFO: compiled from: CPUInfo.java */
/* JADX INFO: loaded from: classes.dex */
public class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static int f5362a = -1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f5363b = c();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String[] f5364c = {"/sys/devices/system/cpu/cpu0/cpufreq/cpu_temp", "/sys/devices/system/cpu/cpu0/cpufreq/FakeShmoo_cpu_temp", "/sys/devices/platform/tegra-i2c.3/i2c-4/4-004c/temperature", "/sys/devices/platform/omap/omap_temp_sensor.0/temperature", "/sys/devices/platform/tegra_tmon/temp1_input", "/sys/devices/platform/s5p-tmu/temperature", "/sys/devices/platform/s5p-tmu/curr_temp", "/sys/devices/virtual/thermal/thermal_zone1/temp", "/sys/devices/virtual/thermal/thermal_zone0/temp", "/sys/class/thermal/thermal_zone0/temp", "/sys/class/thermal/thermal_zone1/temp", "/sys/class/thermal/thermal_zone3/temp", "/sys/class/thermal/thermal_zone4/temp", "/sys/class/hwmon/hwmon0/device/temp1_input", "/sys/class/i2c-adapter/i2c-4/4-004c/temperature", "/sys/kernel/debug/tegra_thermal/temp_tj", "/sys/htc/cpu_temp", "/sys/devices/platform/tegra-i2c.3/i2c-4/4-004c/ext_temperature", "/sys/devices/platform/tegra-tsensor/tsensor_temperature"};

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String[] f5365d = {"/sys/class/hwmon/hwmon0/device/soc_temp_input", "/sys/class/hwmon/hwmon1/device/soc_temp_input", "/sys/class/hwmon/hwmon2/device/soc_temp_input", "/sys/class/hwmon/hwmon0/temp1_input", "/sys/class/hwmon/hwmon1/temp1_input", "/sys/class/hwmon/hwmon2/temp1_input", "/sys/class/hwmon/hwmon3/temp1_input", "/sys/class/hwmon/hwmon4/temp1_input", "/sys/class/hwmon/hwmon5/temp1_input", "/sys/class/hwmon/hwmon6/temp1_input", "/sys/class/hwmon/hwmon7/temp1_input", "/sys/class/hwmon/hwmon8/temp1_input", "/sys/class/hwmon/hwmon9/temp1_input", "/sys/class/hwmon/hwmon10/temp1_input", "/sys/class/thermal/thermal_zone0/temp", "/sys/class/thermal/thermal_zone1/temp", "/sys/class/thermal/thermal_zone2/temp", "/sys/class/thermal/thermal_zone3/temp", "/sys/class/thermal/thermal_zone4/temp", "/sys/class/thermal/thermal_zone5/temp", "/sys/class/thermal/thermal_zone6/temp", "/sys/class/thermal/thermal_zone7/temp", "/sys/class/thermal/thermal_zone8/temp", "/sys/class/thermal/thermal_zone9/temp", "/sys/class/thermal/thermal_zone10/temp", "/sys/class/thermal/thermal_zone11/temp", "/sys/class/thermal/thermal_zone12/temp", "/sys/class/thermal/thermal_zone13/temp", "/sys/class/thermal/thermal_zone14/temp", "/sys/class/thermal/thermal_zone15/temp", "/sys/class/thermal/thermal_zone16/temp", "/sys/class/thermal/thermal_zone17/temp"};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String[] f5366e = {"/sys/class/hwmon/hwmon0/device/name", "/sys/class/hwmon/hwmon1/device/name", "/sys/class/hwmon/hwmon2/device/name", "/sys/class/hwmon/hwmon0/name", "/sys/class/hwmon/hwmon1/name", "/sys/class/hwmon/hwmon2/name", "/sys/class/hwmon/hwmon3/name", "/sys/class/hwmon/hwmon4/name", "/sys/class/hwmon/hwmon5/name", "/sys/class/hwmon/hwmon6/name", "/sys/class/hwmon/hwmon7/name", "/sys/class/hwmon/hwmon8/name", "/sys/class/hwmon/hwmon9/name", "/sys/class/hwmon/hwmon10/name", "/sys/class/thermal/thermal_zone0/type", "/sys/class/thermal/thermal_zone1/type", "/sys/class/thermal/thermal_zone2/type", "/sys/class/thermal/thermal_zone3/type", "/sys/class/thermal/thermal_zone4/type", "/sys/class/thermal/thermal_zone5/type", "/sys/class/thermal/thermal_zone6/type", "/sys/class/thermal/thermal_zone7/type", "/sys/class/thermal/thermal_zone8/type", "/sys/class/thermal/thermal_zone9/type", "/sys/class/thermal/thermal_zone10/type", "/sys/class/thermal/thermal_zone11/type", "/sys/class/thermal/thermal_zone12/type", "/sys/class/thermal/thermal_zone13/type", "/sys/class/thermal/thermal_zone14/type", "/sys/class/thermal/thermal_zone15/type", "/sys/class/thermal/thermal_zone16/type", "/sys/class/thermal/thermal_zone17/type"};

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private byte[] f5367f = new byte[4096];

    /* JADX INFO: compiled from: CPUInfo.java */
    private static class b implements FileFilter {
        @Override // java.io.FileFilter
        public boolean accept(File file) {
            return Pattern.matches("cpu[0-9]+", file.getName());
        }

        private b() {
        }
    }

    /* JADX INFO: compiled from: CPUInfo.java */
    public class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        int f5368a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        String f5369b;

        public c(int i2, String str) {
            this.f5369b = str;
            this.f5368a = i2;
        }
    }

    private static int b(int i2) {
        if (i2 < 100) {
            return i2;
        }
        do {
            i2 /= 10;
        } while (i2 >= 100);
        return i2;
    }

    private static int c() {
        try {
            return new File("/sys/devices/system/cpu/").listFiles(new b()).length;
        } catch (Exception e2) {
            e2.printStackTrace();
            return 1;
        }
    }

    public static String d(String str) {
        File file = new File(str);
        if (file.exists()) {
            try {
                FileReader fileReader = new FileReader(file);
                BufferedReader bufferedReader = new BufferedReader(fileReader);
                String line = bufferedReader.readLine();
                bufferedReader.close();
                fileReader.close();
                return line;
            } catch (Exception e2) {
                e2.printStackTrace();
            }
        }
        return "";
    }

    public static int e(String str) {
        File file = new File(str);
        if (!file.exists()) {
            return 0;
        }
        try {
            FileReader fileReader = new FileReader(file);
            BufferedReader bufferedReader = new BufferedReader(fileReader);
            String line = bufferedReader.readLine();
            bufferedReader.close();
            fileReader.close();
            int iB = Integer.parseInt(line);
            try {
                iB = b(iB);
            } catch (Exception e2) {
                e2.printStackTrace();
            }
            if (iB > 0) {
                return iB;
            }
            return 0;
        } catch (Exception e3) {
            e3.printStackTrace();
            return 0;
        }
    }

    public int a() {
        ArrayList arrayList = new ArrayList();
        int i2 = 0;
        while (true) {
            String[] strArr = f5365d;
            if (i2 >= strArr.length) {
                break;
            }
            int iE = e(strArr[i2]);
            if (iE != 0) {
                String[] strArr2 = f5366e;
                String strD = d(strArr2[i2]);
                if (strD.isEmpty()) {
                    strD = strArr2[i2];
                }
                arrayList.add(new c(iE, strD));
            }
            i2++;
        }
        int i3 = 0;
        int i4 = 0;
        for (int i5 = 0; i5 < arrayList.size(); i5++) {
            if (((c) arrayList.get(i5)).f5369b.contains("cpu")) {
                i3++;
                i4 += ((c) arrayList.get(i5)).f5368a;
            }
        }
        if (i3 == 0) {
            for (int i6 = 0; i6 < arrayList.size(); i6++) {
                if (((c) arrayList.get(i6)).f5369b.contains("soc")) {
                    i3++;
                    i4 += ((c) arrayList.get(i6)).f5368a;
                }
            }
        }
        if (i3 != 0) {
            f5362a = i4 / i3;
        }
        return f5362a;
    }
}
