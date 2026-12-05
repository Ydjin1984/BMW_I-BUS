.class Lcom/e39/ak/e39ibus/app/j2/a$p$a;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a$p;->onLongClick(Landroid/view/View;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/j2/a$p;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a$p;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p$a;->c:Lcom/e39/ak/e39ibus/app/j2/a$p;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p$a;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/v1;->f0:Z

    if-nez v0, :cond_1

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$p$a;->b:Ljava/lang/String;

    const-wide v1, 0x2d5e041438230125L    # 3.683775577665937E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 3
    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->x(I)V

    goto :goto_0

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$p$a;->b:Ljava/lang/String;

    const-wide v1, 0x2d5e040d38230125L    # 3.683762468972144E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5e040b38230125L    # 3.6837587236310602E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/o1;->x(I)V

    :cond_1
    :goto_0
    return-void
.end method
