.class Lcom/e39/ak/e39ibus/app/t0$d;
.super Ljava/lang/Object;
.source "ApkUpdateAsyncTask.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/t0;->c(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/content/Intent;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/t0;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/t0;Landroid/content/Intent;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/t0$d;->c:Lcom/e39/ak/e39ibus/app/t0;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/t0$d;->b:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t0$d;->c:Lcom/e39/ak/e39ibus/app/t0;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/t0;->a(Lcom/e39/ak/e39ibus/app/t0;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/t0$d;->c:Lcom/e39/ak/e39ibus/app/t0;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/t0;->a(Lcom/e39/ak/e39ibus/app/t0;)Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/t0$d;->b:Landroid/content/Intent;

    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method
