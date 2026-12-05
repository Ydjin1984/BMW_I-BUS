.class Lcom/e39/ak/e39ibus/app/p028/e$f$a;
.super Ljava/lang/Object;
.source "FirmwareUpdateCheck.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/p028/e$f;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/p028/e$f;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/p028/e$f;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/p028/e$f$a;->c:Lcom/e39/ak/e39ibus/app/p028/e$f;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/e$f$a;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1
    new-instance p1, Lcom/e39/ak/e39ibus/app/t1/b;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/p028/e$f$a;->c:Lcom/e39/ak/e39ibus/app/p028/e$f;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/e$f;->b:Lcom/e39/ak/e39ibus/app/p028/e;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/p028/e;->d:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-direct {p1, p2, v0}, Lcom/e39/ak/e39ibus/app/t1/b;-><init>(Landroid/content/Context;Z)V

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/String;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/p028/e$f$a;->b:Ljava/lang/String;

    aput-object v1, p2, v0

    invoke-virtual {p1, p2}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method
