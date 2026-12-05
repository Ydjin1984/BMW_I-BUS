.class public Lcom/e39/ak/e39ibus/app/b1/c$f;
.super Ljava/lang/Thread;
.source "CodingDataLCM.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/b1/c;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "f"
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/b1/c;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/b1/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/c$f;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 1
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/c$f;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    const/4 v1, 0x0

    iput v1, v0, Lcom/e39/ak/e39ibus/app/b1/c;->C:I

    .line 3
    iget v2, v0, Lcom/e39/ak/e39ibus/app/b1/c;->f:I

    const/16 v3, 0x31

    if-ge v2, v3, :cond_0

    .line 4
    iput v1, v0, Lcom/e39/ak/e39ibus/app/b1/c;->i:I

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    .line 5
    iput v2, v0, Lcom/e39/ak/e39ibus/app/b1/c;->i:I

    .line 6
    :goto_0
    iget v0, v0, Lcom/e39/ak/e39ibus/app/b1/c;->i:I

    .line 7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 8
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/b1/c$f;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    invoke-virtual {v4, v0}, Lcom/e39/ak/e39ibus/app/b1/c;->h(I)[I

    move-result-object v4

    invoke-static {v4, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 9
    :cond_1
    sget-boolean v4, Lcom/e39/ak/e39ibus/app/c1;->c0:Z

    if-eqz v4, :cond_4

    const-wide/16 v4, 0x96

    add-long/2addr v4, v2

    .line 10
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    cmp-long v8, v4, v6

    if-gez v8, :cond_2

    .line 11
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/b1/c$f;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    invoke-virtual {v2, v0}, Lcom/e39/ak/e39ibus/app/b1/c;->h(I)[I

    move-result-object v2

    invoke-static {v2, v1}, Lcom/e39/ak/e39ibus/app/UsbService;->w([IZ)V

    .line 12
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 13
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/b1/c$f;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v5, v4, Lcom/e39/ak/e39ibus/app/b1/c;->C:I

    add-int/lit8 v5, v5, 0x1

    iput v5, v4, Lcom/e39/ak/e39ibus/app/b1/c;->C:I

    .line 14
    :cond_2
    sget-boolean v4, Lcom/e39/ak/e39ibus/app/c1;->c0:Z

    if-nez v4, :cond_3

    goto :goto_1

    .line 15
    :cond_3
    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/b1/c$f;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iget v5, v4, Lcom/e39/ak/e39ibus/app/b1/c;->C:I

    const/16 v6, 0xa

    if-ne v5, v6, :cond_1

    .line 16
    iget-object v0, v4, Lcom/e39/ak/e39ibus/app/b1/c;->g:Landroid/content/Context;

    const v2, 0x7f120395

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Lcom/e39/ak/e39ibus/app/b1/c;->a(Ljava/lang/String;)V

    .line 17
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/c$f;->b:Lcom/e39/ak/e39ibus/app/b1/c;

    iput v1, v0, Lcom/e39/ak/e39ibus/app/b1/c;->C:I

    .line 18
    :cond_4
    :goto_1
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/c1;->c0:Z

    return-void
.end method
