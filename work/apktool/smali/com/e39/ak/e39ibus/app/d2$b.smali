.class Lcom/e39/ak/e39ibus/app/d2$b;
.super Ljava/lang/Object;
.source "Musicreceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/d2;->b(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/d2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/d2;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/d2$b;->c:Lcom/e39/ak/e39ibus/app/d2;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/d2$b;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const/4 v0, 0x1

    .line 1
    :try_start_0
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/d2;->b:Z

    .line 2
    sget v1, Lcom/e39/ak/e39ibus/app/d2;->c:I

    add-int/2addr v1, v0

    sput v1, Lcom/e39/ak/e39ibus/app/d2;->c:I

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$b;->b:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x14

    if-le v0, v1, :cond_0

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$b;->b:Ljava/lang/String;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/d2;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 5
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/d2$b;->b:Ljava/lang/String;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->b(Ljava/lang/String;)V

    :goto_0
    const/4 v0, 0x0

    .line 6
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/d2;->b:Z

    .line 7
    sget v1, Lcom/e39/ak/e39ibus/app/d2;->c:I

    const/16 v2, 0x64

    if-ne v1, v2, :cond_1

    .line 8
    sput v0, Lcom/e39/ak/e39ibus/app/d2;->c:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method
