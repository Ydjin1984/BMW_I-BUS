.class public Lcom/e39/ak/e39ibus/app/m2$e;
.super Ljava/lang/Thread;
.source "PDCCoding.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/e39/ak/e39ibus/app/m2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "e"
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/m2;


# direct methods
.method public constructor <init>(Lcom/e39/ak/e39ibus/app/m2;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/m2$e;->b:Lcom/e39/ak/e39ibus/app/m2;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    aput v1, v0, v1

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/m2$e;->b:Lcom/e39/ak/e39ibus/app/m2;

    invoke-virtual {v1, v0}, Lcom/e39/ak/e39ibus/app/m2;->f([I)V

    return-void
.end method
