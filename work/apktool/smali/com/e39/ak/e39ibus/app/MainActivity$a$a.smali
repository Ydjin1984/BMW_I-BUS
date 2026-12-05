.class Lcom/e39/ak/e39ibus/app/MainActivity$a$a;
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
.field final synthetic b:Lcom/e39/ak/e39ibus/app/MainActivity$a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a$a;->b:Lcom/e39/ak/e39ibus/app/MainActivity$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 2
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a$a;->b:Lcom/e39/ak/e39ibus/app/MainActivity$a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    const-class v0, Lcom/e39/ak/e39ibus/app/ActivityA;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-wide v0, 0x2d5ee0af38230125L    # 3.789534646518434E-90

    .line 3
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 4
    sget-boolean p2, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    if-eqz p2, :cond_0

    .line 5
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a$a;->b:Lcom/e39/ak/e39ibus/app/MainActivity$a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    const/4 v0, 0x7

    invoke-virtual {p2, p1, v0}, Landroidx/activity/ComponentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 6
    :cond_0
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$a$a;->b:Lcom/e39/ak/e39ibus/app/MainActivity$a;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/MainActivity$a;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {p2, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method
