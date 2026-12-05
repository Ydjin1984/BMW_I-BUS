.class Lcom/e39/ak/e39ibus/app/j2/a$e0;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a;->b2(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/y1;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/j2/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a;Lcom/e39/ak/e39ibus/app/y1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$e0;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$e0;->b:Lcom/e39/ak/e39ibus/app/y1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$e0;->b:Lcom/e39/ak/e39ibus/app/y1;

    const-wide v0, 0x2d5e0aac38230125L    # 3.6869366455406253E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/e39/ak/e39ibus/app/x0;

    invoke-direct {v1}, Lcom/e39/ak/e39ibus/app/x0;-><init>()V

    invoke-virtual {p1, v0, v1}, Lcom/e39/ak/e39ibus/app/y1;->c(Ljava/lang/String;Lcom/e39/ak/e39ibus/app/x0;)V

    return-void
.end method
