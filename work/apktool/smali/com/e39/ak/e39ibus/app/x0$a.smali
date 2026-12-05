.class Lcom/e39/ak/e39ibus/app/x0$a;
.super Ljava/util/TimerTask;
.source "CD_Changer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/x0;->n()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/x0;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/x0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/x0$a;->b:Lcom/e39/ak/e39ibus/app/x0;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/x0$a;->b:Lcom/e39/ak/e39ibus/app/x0;

    invoke-virtual {v0}, Lcom/e39/ak/e39ibus/app/x0;->g()V

    return-void
.end method
