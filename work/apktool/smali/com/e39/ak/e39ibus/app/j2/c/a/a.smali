.class public Lcom/e39/ak/e39ibus/app/j2/c/a/a;
.super Ljava/lang/Object;
.source "CPUInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/j2/c/a/a$c;,
        Lcom/e39/ak/e39ibus/app/j2/c/a/a$b;
    }
.end annotation


# static fields
.field private static a:I = -0x1

.field public static final b:I

.field private static final c:[Ljava/lang/String;

.field private static final d:[Ljava/lang/String;

.field private static final e:[Ljava/lang/String;


# instance fields
.field private f:[B


# direct methods
.method static constructor <clinit>()V
    .locals 33

    .line 1
    invoke-static {}, Lcom/e39/ak/e39ibus/app/j2/c/a/a;->c()I

    move-result v0

    sput v0, Lcom/e39/ak/e39ibus/app/j2/c/a/a;->b:I

    const-string v1, "/sys/devices/system/cpu/cpu0/cpufreq/cpu_temp"

    const-string v2, "/sys/devices/system/cpu/cpu0/cpufreq/FakeShmoo_cpu_temp"

    const-string v3, "/sys/devices/platform/tegra-i2c.3/i2c-4/4-004c/temperature"

    const-string v4, "/sys/devices/platform/omap/omap_temp_sensor.0/temperature"

    const-string v5, "/sys/devices/platform/tegra_tmon/temp1_input"

    const-string v6, "/sys/devices/platform/s5p-tmu/temperature"

    const-string v7, "/sys/devices/platform/s5p-tmu/curr_temp"

    const-string v8, "/sys/devices/virtual/thermal/thermal_zone1/temp"

    const-string v9, "/sys/devices/virtual/thermal/thermal_zone0/temp"

    const-string v10, "/sys/class/thermal/thermal_zone0/temp"

    const-string v11, "/sys/class/thermal/thermal_zone1/temp"

    const-string v12, "/sys/class/thermal/thermal_zone3/temp"

    const-string v13, "/sys/class/thermal/thermal_zone4/temp"

    const-string v14, "/sys/class/hwmon/hwmon0/device/temp1_input"

    const-string v15, "/sys/class/i2c-adapter/i2c-4/4-004c/temperature"

    const-string v16, "/sys/kernel/debug/tegra_thermal/temp_tj"

    const-string v17, "/sys/htc/cpu_temp"

    const-string v18, "/sys/devices/platform/tegra-i2c.3/i2c-4/4-004c/ext_temperature"

    const-string v19, "/sys/devices/platform/tegra-tsensor/tsensor_temperature"

    .line 2
    filled-new-array/range {v1 .. v19}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/j2/c/a/a;->c:[Ljava/lang/String;

    const-string v1, "/sys/class/hwmon/hwmon0/device/soc_temp_input"

    const-string v2, "/sys/class/hwmon/hwmon1/device/soc_temp_input"

    const-string v3, "/sys/class/hwmon/hwmon2/device/soc_temp_input"

    const-string v4, "/sys/class/hwmon/hwmon0/temp1_input"

    const-string v5, "/sys/class/hwmon/hwmon1/temp1_input"

    const-string v6, "/sys/class/hwmon/hwmon2/temp1_input"

    const-string v7, "/sys/class/hwmon/hwmon3/temp1_input"

    const-string v8, "/sys/class/hwmon/hwmon4/temp1_input"

    const-string v9, "/sys/class/hwmon/hwmon5/temp1_input"

    const-string v10, "/sys/class/hwmon/hwmon6/temp1_input"

    const-string v11, "/sys/class/hwmon/hwmon7/temp1_input"

    const-string v12, "/sys/class/hwmon/hwmon8/temp1_input"

    const-string v13, "/sys/class/hwmon/hwmon9/temp1_input"

    const-string v14, "/sys/class/hwmon/hwmon10/temp1_input"

    const-string v15, "/sys/class/thermal/thermal_zone0/temp"

    const-string v16, "/sys/class/thermal/thermal_zone1/temp"

    const-string v17, "/sys/class/thermal/thermal_zone2/temp"

    const-string v18, "/sys/class/thermal/thermal_zone3/temp"

    const-string v19, "/sys/class/thermal/thermal_zone4/temp"

    const-string v20, "/sys/class/thermal/thermal_zone5/temp"

    const-string v21, "/sys/class/thermal/thermal_zone6/temp"

    const-string v22, "/sys/class/thermal/thermal_zone7/temp"

    const-string v23, "/sys/class/thermal/thermal_zone8/temp"

    const-string v24, "/sys/class/thermal/thermal_zone9/temp"

    const-string v25, "/sys/class/thermal/thermal_zone10/temp"

    const-string v26, "/sys/class/thermal/thermal_zone11/temp"

    const-string v27, "/sys/class/thermal/thermal_zone12/temp"

    const-string v28, "/sys/class/thermal/thermal_zone13/temp"

    const-string v29, "/sys/class/thermal/thermal_zone14/temp"

    const-string v30, "/sys/class/thermal/thermal_zone15/temp"

    const-string v31, "/sys/class/thermal/thermal_zone16/temp"

    const-string v32, "/sys/class/thermal/thermal_zone17/temp"

    .line 3
    filled-new-array/range {v1 .. v32}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/j2/c/a/a;->d:[Ljava/lang/String;

    const-string v1, "/sys/class/hwmon/hwmon0/device/name"

    const-string v2, "/sys/class/hwmon/hwmon1/device/name"

    const-string v3, "/sys/class/hwmon/hwmon2/device/name"

    const-string v4, "/sys/class/hwmon/hwmon0/name"

    const-string v5, "/sys/class/hwmon/hwmon1/name"

    const-string v6, "/sys/class/hwmon/hwmon2/name"

    const-string v7, "/sys/class/hwmon/hwmon3/name"

    const-string v8, "/sys/class/hwmon/hwmon4/name"

    const-string v9, "/sys/class/hwmon/hwmon5/name"

    const-string v10, "/sys/class/hwmon/hwmon6/name"

    const-string v11, "/sys/class/hwmon/hwmon7/name"

    const-string v12, "/sys/class/hwmon/hwmon8/name"

    const-string v13, "/sys/class/hwmon/hwmon9/name"

    const-string v14, "/sys/class/hwmon/hwmon10/name"

    const-string v15, "/sys/class/thermal/thermal_zone0/type"

    const-string v16, "/sys/class/thermal/thermal_zone1/type"

    const-string v17, "/sys/class/thermal/thermal_zone2/type"

    const-string v18, "/sys/class/thermal/thermal_zone3/type"

    const-string v19, "/sys/class/thermal/thermal_zone4/type"

    const-string v20, "/sys/class/thermal/thermal_zone5/type"

    const-string v21, "/sys/class/thermal/thermal_zone6/type"

    const-string v22, "/sys/class/thermal/thermal_zone7/type"

    const-string v23, "/sys/class/thermal/thermal_zone8/type"

    const-string v24, "/sys/class/thermal/thermal_zone9/type"

    const-string v25, "/sys/class/thermal/thermal_zone10/type"

    const-string v26, "/sys/class/thermal/thermal_zone11/type"

    const-string v27, "/sys/class/thermal/thermal_zone12/type"

    const-string v28, "/sys/class/thermal/thermal_zone13/type"

    const-string v29, "/sys/class/thermal/thermal_zone14/type"

    const-string v30, "/sys/class/thermal/thermal_zone15/type"

    const-string v31, "/sys/class/thermal/thermal_zone16/type"

    const-string v32, "/sys/class/thermal/thermal_zone17/type"

    .line 4
    filled-new-array/range {v1 .. v32}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/e39/ak/e39ibus/app/j2/c/a/a;->e:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1000

    new-array v0, v0, [B

    .line 2
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/c/a/a;->f:[B

    return-void
.end method

.method private static b(I)I
    .locals 1

    const/16 v0, 0x64

    if-ge p0, v0, :cond_0

    return p0

    .line 1
    :cond_0
    div-int/lit8 p0, p0, 0xa

    if-ge p0, v0, :cond_0

    return p0
.end method

.method private static c()I
    .locals 3

    .line 1
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "/sys/devices/system/cpu/"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcom/e39/ak/e39ibus/app/j2/c/a/a$b;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/e39/ak/e39ibus/app/j2/c/a/a$b;-><init>(Lcom/e39/ak/e39ibus/app/j2/c/a/a$a;)V

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0

    array-length v0, v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v0, 0x1

    return v0
.end method

.method public static d(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 3
    :try_start_0
    new-instance p0, Ljava/io/FileReader;

    invoke-direct {p0, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 4
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, p0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 5
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    .line 6
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 7
    invoke-virtual {p0}, Ljava/io/FileReader;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 8
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    const-string v1, ""

    :goto_0
    return-object v1
.end method

.method public static e(Ljava/lang/String;)I
    .locals 3

    .line 1
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    .line 3
    :try_start_0
    new-instance p0, Ljava/io/FileReader;

    invoke-direct {p0, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 4
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, p0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 5
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    .line 6
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V

    .line 7
    invoke-virtual {p0}, Ljava/io/FileReader;->close()V

    .line 8
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 9
    :try_start_1
    invoke-static {p0}, Lcom/e39/ak/e39ibus/app/j2/c/a/a;->b(I)I

    move-result p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 10
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :goto_0
    if-lez p0, :cond_0

    move v1, p0

    goto :goto_1

    :catch_1
    move-exception p0

    .line 11
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_1
    return v1
.end method


# virtual methods
.method public a()I
    .locals 7

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 2
    :goto_0
    sget-object v3, Lcom/e39/ak/e39ibus/app/j2/c/a/a;->d:[Ljava/lang/String;

    array-length v4, v3

    if-ge v2, v4, :cond_2

    .line 3
    aget-object v3, v3, v2

    invoke-static {v3}, Lcom/e39/ak/e39ibus/app/j2/c/a/a;->e(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_1

    .line 4
    sget-object v4, Lcom/e39/ak/e39ibus/app/j2/c/a/a;->e:[Ljava/lang/String;

    aget-object v5, v4, v2

    invoke-static {v5}, Lcom/e39/ak/e39ibus/app/j2/c/a/a;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 5
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 6
    aget-object v5, v4, v2

    .line 7
    :cond_0
    new-instance v4, Lcom/e39/ak/e39ibus/app/j2/c/a/a$c;

    invoke-direct {v4, p0, v3, v5}, Lcom/e39/ak/e39ibus/app/j2/c/a/a$c;-><init>(Lcom/e39/ak/e39ibus/app/j2/c/a/a;ILjava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 8
    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v2, v5, :cond_4

    .line 9
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/e39/ak/e39ibus/app/j2/c/a/a$c;

    iget-object v5, v5, Lcom/e39/ak/e39ibus/app/j2/c/a/a$c;->b:Ljava/lang/String;

    const-string v6, "cpu"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    add-int/lit8 v3, v3, 0x1

    .line 10
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/e39/ak/e39ibus/app/j2/c/a/a$c;

    iget v5, v5, Lcom/e39/ak/e39ibus/app/j2/c/a/a$c;->a:I

    add-int/2addr v4, v5

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_4
    if-nez v3, :cond_6

    .line 11
    :goto_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_6

    .line 12
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/e39/ak/e39ibus/app/j2/c/a/a$c;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/c/a/a$c;->b:Ljava/lang/String;

    const-string v5, "soc"

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5

    add-int/lit8 v3, v3, 0x1

    .line 13
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/e39/ak/e39ibus/app/j2/c/a/a$c;

    iget v2, v2, Lcom/e39/ak/e39ibus/app/j2/c/a/a$c;->a:I

    add-int/2addr v4, v2

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_6
    if-eqz v3, :cond_7

    .line 14
    div-int/2addr v4, v3

    sput v4, Lcom/e39/ak/e39ibus/app/j2/c/a/a;->a:I

    .line 15
    :cond_7
    sget v0, Lcom/e39/ak/e39ibus/app/j2/c/a/a;->a:I

    return v0
.end method
