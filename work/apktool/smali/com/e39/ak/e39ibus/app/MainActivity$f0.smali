.class Lcom/e39/ak/e39ibus/app/MainActivity$f0;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/MainActivity;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$f0;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$f0;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/MainActivity;->d0(Lcom/e39/ak/e39ibus/app/MainActivity;)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$f0;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    const-class v1, Lcom/e39/ak/e39ibus/app/UsbService;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/MainActivity;->e0(Lcom/e39/ak/e39ibus/app/MainActivity;)Landroid/content/ServiceConnection;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/e39/ak/e39ibus/app/MainActivity;->f0(Lcom/e39/ak/e39ibus/app/MainActivity;Ljava/lang/Class;Landroid/content/ServiceConnection;Landroid/os/Bundle;)V

    .line 3
    new-instance v0, Ljava/util/Locale;

    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->S0:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    .line 4
    new-instance v1, Landroid/content/res/Configuration;

    invoke-direct {v1}, Landroid/content/res/Configuration;-><init>()V

    .line 5
    iput-object v0, v1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$f0;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$f0;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    .line 7
    invoke-virtual {v2}, Landroidx/appcompat/app/e;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    .line 8
    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    .line 9
    :goto_0
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    return-void
.end method
