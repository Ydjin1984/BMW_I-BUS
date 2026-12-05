.class Landroidx/appcompat/app/h$r$a;
.super Landroid/content/BroadcastReceiver;
.source "AppCompatDelegateImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/appcompat/app/h$r;->e()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroidx/appcompat/app/h$r;


# direct methods
.method constructor <init>(Landroidx/appcompat/app/h$r;)V
    .locals 0

    .line 1
    iput-object p1, p0, Landroidx/appcompat/app/h$r$a;->a:Landroidx/appcompat/app/h$r;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 1
    iget-object p1, p0, Landroidx/appcompat/app/h$r$a;->a:Landroidx/appcompat/app/h$r;

    invoke-virtual {p1}, Landroidx/appcompat/app/h$r;->d()V

    return-void
.end method
