.class Lcom/e39/ak/e39ibus/app/MainActivity$y;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$y;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x2d5ee4c138230125L    # 3.7914859692230696E-90

    .line 2
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-wide v0, 0x2d5ee4a738230125L    # 3.791437279788981E-90

    .line 3
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/NetworkInfo;

    .line 4
    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnectedOrConnecting()Z

    move-result p1

    .line 5
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$y;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-boolean v0, p2, Lcom/e39/ak/e39ibus/app/MainActivity;->p0:Z

    if-eq p1, v0, :cond_1

    if-eqz p1, :cond_0

    .line 6
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    const v1, 0x7f12029c

    invoke-virtual {p2, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x1

    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 7
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$y;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/MainActivity;->M:Lcom/e39/ak/e39ibus/app/p028/h;

    iget-boolean v0, p2, Lcom/e39/ak/e39ibus/app/p028/h;->b:Z

    if-nez v0, :cond_0

    .line 8
    iput-boolean v1, p2, Lcom/e39/ak/e39ibus/app/p028/h;->b:Z

    .line 9
    invoke-virtual {p2}, Lcom/e39/ak/e39ibus/app/p028/h;->j()V

    .line 10
    sget-boolean p2, Lcom/e39/ak/e39ibus/app/UsbService;->w:Z

    if-eqz p2, :cond_0

    .line 11
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$y;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/MainActivity;->N:Lcom/e39/ak/e39ibus/app/p028/e;

    iput-boolean v1, p2, Lcom/e39/ak/e39ibus/app/p028/e;->b:Z

    .line 12
    invoke-virtual {p2}, Lcom/e39/ak/e39ibus/app/p028/e;->n()V

    :cond_0
    const-wide v0, 0x2d5ee49b38230125L    # 3.7914148077424783E-90

    .line 13
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v1, 0x2d5ee48d38230125L    # 3.791388590354892E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    :cond_1
    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/MainActivity$y;->a:Lcom/e39/ak/e39ibus/app/MainActivity;

    iput-boolean p1, p2, Lcom/e39/ak/e39ibus/app/MainActivity;->p0:Z

    :cond_2
    return-void
.end method
