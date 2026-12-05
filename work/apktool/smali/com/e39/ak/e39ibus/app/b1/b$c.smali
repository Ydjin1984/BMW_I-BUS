.class public Lcom/e39/ak/e39ibus/app/b1/b$c;
.super Ljava/lang/Thread;
.source "CodingDataGM.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/b1/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/b1/b;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/b1/b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/b$c;->b:Lcom/e39/ak/e39ibus/app/b1/b;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 1
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/b$c;->b:Lcom/e39/ak/e39ibus/app/b1/b;

    const/4 v1, 0x0

    iput v1, v0, Lcom/e39/ak/e39ibus/app/b1/b;->x1:I

    .line 3
    iput v1, v0, Lcom/e39/ak/e39ibus/app/b1/b;->h:I

    .line 4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/b$c;->b:Lcom/e39/ak/e39ibus/app/b1/b;

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/b1/b;->e(I)[I

    move-result-object v0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 6
    :cond_0
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/c1;->d0:Z

    if-eqz v0, :cond_3

    const-wide/16 v4, 0x96

    add-long/2addr v4, v2

    .line 7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    cmp-long v0, v4, v6

    if-gez v0, :cond_1

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/b$c;->b:Lcom/e39/ak/e39ibus/app/b1/b;

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/b1/b;->e(I)[I

    move-result-object v0

    invoke-static {v0, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/b$c;->b:Lcom/e39/ak/e39ibus/app/b1/b;

    iget v4, v0, Lcom/e39/ak/e39ibus/app/b1/b;->x1:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v0, Lcom/e39/ak/e39ibus/app/b1/b;->x1:I

    .line 11
    :cond_1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/c1;->d0:Z

    if-nez v0, :cond_2

    goto :goto_0

    .line 12
    :cond_2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/b$c;->b:Lcom/e39/ak/e39ibus/app/b1/b;

    iget v4, v0, Lcom/e39/ak/e39ibus/app/b1/b;->x1:I

    const/16 v5, 0xa

    if-ne v4, v5, :cond_0

    .line 13
    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/b1/b;->e:Landroid/content/Context;

    const v3, 0x7f120395

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/e39/ak/e39ibus/app/b1/b;->a(Ljava/lang/String;)V

    .line 14
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/b$c;->b:Lcom/e39/ak/e39ibus/app/b1/b;

    iput v1, v0, Lcom/e39/ak/e39ibus/app/b1/b;->x1:I

    .line 15
    :cond_3
    :goto_0
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/c1;->d0:Z

    return-void
.end method
