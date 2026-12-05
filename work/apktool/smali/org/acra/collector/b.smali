.class public final synthetic Lorg/acra/collector/b;
.super Ljava/lang/Object;
.source "Collector.kt"


# direct methods
.method public static synthetic a(Lorg/acra/collector/Collector;Lorg/acra/config/f;)Z
    .locals 0

    invoke-static {p0, p1}, Lorg/acra/plugins/a;->a(Lorg/acra/plugins/b;Lorg/acra/config/f;)Z

    move-result p1

    return p1
.end method

.method public static b(Lorg/acra/collector/Collector;)Lorg/acra/collector/Collector$Order;
    .locals 1
    .param p0, "_this"    # Lorg/acra/collector/Collector;

    .line 1
    sget-object v0, Lorg/acra/collector/Collector$Order;->NORMAL:Lorg/acra/collector/Collector$Order;

    return-object v0
.end method
