.class Lcom/e39/ak/e39ibus/app/PrefsFragment$d1;
.super Ljava/lang/Object;
.source "PrefsFragment.java"

# interfaces
.implements Landroidx/preference/Preference$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/PrefsFragment;->b2(Landroid/os/Bundle;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/PrefsFragment;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$d1;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 0

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    .line 2
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->A()[I

    move-result-object p1

    invoke-static {p1, p2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    goto :goto_0

    .line 3
    :cond_0
    invoke-static {}, Lcom/e39/ak/e39ibus/app/o1;->z()[I

    move-result-object p1

    invoke-static {p1, p2}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    :goto_0
    const/4 p1, 0x1

    return p1
.end method
