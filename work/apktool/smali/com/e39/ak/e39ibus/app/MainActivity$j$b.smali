.class Lcom/e39/ak/e39ibus/app/MainActivity$j$b;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/MainActivity$j;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/MainActivity$j;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/MainActivity$j;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/MainActivity$j$b;->b:Lcom/e39/ak/e39ibus/app/MainActivity$j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/MainActivity$j$b;->b:Lcom/e39/ak/e39ibus/app/MainActivity$j;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/MainActivity$j;->b:Lcom/e39/ak/e39ibus/app/MainActivity;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/MainActivity;->s0()V

    return-void
.end method
