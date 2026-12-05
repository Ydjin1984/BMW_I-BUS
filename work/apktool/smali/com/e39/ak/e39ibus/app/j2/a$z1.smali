.class Lcom/e39/ak/e39ibus/app/j2/a$z1;
.super Ljava/util/TimerTask;
.source "Bordcomputer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a;->r2(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$z1;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    :try_start_0
    sget-object v0, Lcom/e39/ak/e39ibus/app/o1;->N:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$z1;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/j2/a;->q2(Z)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
