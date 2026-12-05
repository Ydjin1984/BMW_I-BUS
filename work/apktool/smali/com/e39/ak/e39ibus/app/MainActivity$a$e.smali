.class Lcom/e39/ak/e39ibus/app/MainActivity$a$e;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/MainActivity$a;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/content/Context;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/MainActivity$a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity$a;Landroid/content/Context;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a$e;->c:Lcom/e39/ak/e39ibus/app/MainActivity$a;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a$e;->b:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    const-wide p1, 0x2d5ee09938230125L    # 3.7894934477665126E-90

    .line 1
    invoke-static {p1, p2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a$e;->b:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-static {p1, v0, p2}, Lcom/e39/ak/e39ibus/app/t1/c;->D(Ljava/lang/String;Ljava/lang/Object;Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 2
    sput-boolean p1, Lcom/e39/ak/e39ibus/app/t1/c;->h:Z

    return-void
.end method
