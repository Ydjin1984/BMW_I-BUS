.class Lcom/e39/ak/e39ibus/app/j2/a$a$a;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a$a;->onTick(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/a$a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$a$a;->b:Lcom/e39/ak/e39ibus/app/j2/a$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    :try_start_0
    sget v0, Lcom/e39/ak/e39ibus/app/j2/a;->J1:I

    add-int/lit8 v0, v0, 0x2

    sput v0, Lcom/e39/ak/e39ibus/app/j2/a;->J1:I

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$a$a;->b:Lcom/e39/ak/e39ibus/app/j2/a$a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a$a;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a;->B3:Landroid/widget/ProgressBar;

    if-eqz v2, :cond_0

    iget-boolean v3, v1, Lcom/e39/ak/e39ibus/app/j2/a;->q2:Z

    if-nez v3, :cond_0

    iget-boolean v1, v1, Lcom/e39/ak/e39ibus/app/j2/a;->r2:Z

    if-nez v1, :cond_0

    mul-int/lit8 v0, v0, 0x64

    .line 3
    invoke-static {}, Lcom/e39/ak/e39ibus/app/k1;->c()I

    move-result v1

    div-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x32

    invoke-virtual {v2, v0}, Landroid/widget/ProgressBar;->setProgress(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
