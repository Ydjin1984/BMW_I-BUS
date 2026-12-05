.class Lcom/e39/ak/e39ibus/app/s2$a;
.super Ljava/lang/Object;
.source "ReverserPDCOptionReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/s2;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Landroid/content/Intent;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/s2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/s2;Landroid/content/Intent;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/s2$a;->c:Lcom/e39/ak/e39ibus/app/s2;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/s2$a;->b:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s2$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ACTIVATEREVERSEOPTIONS"

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s2$a;->c:Lcom/e39/ak/e39ibus/app/s2;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/s2;->a()V

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s2$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DEACTIVATEREVERSEOPTIONS"

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s2$a;->c:Lcom/e39/ak/e39ibus/app/s2;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/s2;->b()V

    .line 5
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s2$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "VOLUMEDOWN"

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 6
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->v:Z

    if-eqz v0, :cond_2

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->w:Z

    if-nez v0, :cond_2

    .line 7
    sget v0, Lcom/e39/ak/e39ibus/app/o1;->N1:I

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/s2$a;->c:Lcom/e39/ak/e39ibus/app/s2;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/s2;->a:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {v1}, Lcom/e39/ak/e39ibus/app/g3/a;->b()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s2$a;->c:Lcom/e39/ak/e39ibus/app/s2;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s2;->a:Lcom/e39/ak/e39ibus/app/g3/a;

    sget v1, Lcom/e39/ak/e39ibus/app/o1;->N1:I

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/g3/a;->f(I)V

    const/4 v0, 0x1

    .line 9
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->w:Z

    .line 10
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s2$a;->b:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "VOLUMEUP"

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 11
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->v:Z

    if-eqz v0, :cond_3

    sget-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->w:Z

    if-eqz v0, :cond_3

    .line 12
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/s2$a;->c:Lcom/e39/ak/e39ibus/app/s2;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/s2;->a:Lcom/e39/ak/e39ibus/app/g3/a;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/g3/a;->b()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/g3/a;->f(I)V

    const/4 v0, 0x0

    .line 13
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/o1;->w:Z

    :cond_3
    return-void
.end method
