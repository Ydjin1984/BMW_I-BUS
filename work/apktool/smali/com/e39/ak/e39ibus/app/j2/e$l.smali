.class Lcom/e39/ak/e39ibus/app/j2/e$l;
.super Ljava/lang/Object;
.source "PDC.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/e;->U1([II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:[I

.field final synthetic c:Lcom/e39/ak/e39ibus/app/j2/e;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/e;[I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$l;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/e$l;->b:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$l;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/e$l;->b:[I

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/j2/e;->W1([I)V

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$l;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/e$l;->b:[I

    invoke-virtual {v0, v1}, Lcom/e39/ak/e39ibus/app/j2/e;->Y1([I)V

    return-void
.end method
