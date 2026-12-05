.class Lcom/e39/ak/e39ibus/app/r1/g$f;
.super Landroid/content/BroadcastReceiver;
.source "VehicleInfoFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/r1/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/r1/g;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/g;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$f;->a:Lcom/e39/ak/e39ibus/app/r1/g;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "com.e39.ak.e39ibus.app.NEW_VEHINF_DATA"

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "com.e39.ak.e39ibus.app.NEW_VEHINF"

    .line 2
    invoke-virtual {p2, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$f;->a:Lcom/e39/ak/e39ibus/app/r1/g;

    iput-boolean v0, p1, Lcom/e39/ak/e39ibus/app/r1/g;->t0:Z

    :cond_0
    const-string p1, "com.e39.ak.e39ibus.app.NEW_COUNTRYCODE"

    .line 4
    invoke-virtual {p2, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$f;->a:Lcom/e39/ak/e39ibus/app/r1/g;

    iput-boolean v0, p1, Lcom/e39/ak/e39ibus/app/r1/g;->u0:Z

    .line 6
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/g$f;->a:Lcom/e39/ak/e39ibus/app/r1/g;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/r1/g;->Y1()V

    :cond_2
    return-void
.end method
