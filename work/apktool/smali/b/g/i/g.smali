.class public Lb/g/i/g;
.super Ljava/lang/Object;
.source "FontsContractCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lb/g/i/g$c;,
        Lb/g/i/g$a;,
        Lb/g/i/g$b;
    }
.end annotation


# direct methods
.method public static a(Landroid/content/Context;Landroid/os/CancellationSignal;[Lb/g/i/g$b;)Landroid/graphics/Typeface;
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-static {p0, p1, p2, v0}, Lb/g/e/e;->b(Landroid/content/Context;Landroid/os/CancellationSignal;[Lb/g/i/g$b;I)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method public static b(Landroid/content/Context;Landroid/os/CancellationSignal;Lb/g/i/e;)Lb/g/i/g$a;
    .locals 0

    .line 1
    invoke-static {p0, p2, p1}, Lb/g/i/d;->d(Landroid/content/Context;Lb/g/i/e;Landroid/os/CancellationSignal;)Lb/g/i/g$a;

    move-result-object p0

    return-object p0
.end method

.method public static c(Landroid/content/Context;Lb/g/i/e;IZILandroid/os/Handler;Lb/g/i/g$c;)Landroid/graphics/Typeface;
    .locals 1

    .line 1
    new-instance v0, Lb/g/i/b;

    invoke-direct {v0, p6, p5}, Lb/g/i/b;-><init>(Lb/g/i/g$c;Landroid/os/Handler;)V

    if-eqz p3, :cond_0

    .line 2
    invoke-static {p0, p1, v0, p2, p4}, Lb/g/i/f;->e(Landroid/content/Context;Lb/g/i/e;Lb/g/i/b;II)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p3, 0x0

    .line 3
    invoke-static {p0, p1, p2, p3, v0}, Lb/g/i/f;->d(Landroid/content/Context;Lb/g/i/e;ILjava/util/concurrent/Executor;Lb/g/i/b;)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method
