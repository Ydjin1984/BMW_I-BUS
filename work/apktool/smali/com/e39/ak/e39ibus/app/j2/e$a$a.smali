.class Lcom/e39/ak/e39ibus/app/j2/e$a$a;
.super Ljava/lang/Object;
.source "PDC.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/e$a;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/e$a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/e$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/e$a$a;->b:Lcom/e39/ak/e39ibus/app/j2/e$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a$a;->b:Lcom/e39/ak/e39ibus/app/j2/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e$a;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iget v1, v0, Lcom/e39/ak/e39ibus/app/j2/e;->P0:I

    rem-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_0

    .line 2
    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e;->x0:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a$a;->b:Lcom/e39/ak/e39ibus/app/j2/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e$a;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e;->y0:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a$a;->b:Lcom/e39/ak/e39ibus/app/j2/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e$a;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e;->z0:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a$a;->b:Lcom/e39/ak/e39ibus/app/j2/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e$a;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e;->A0:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a$a;->b:Lcom/e39/ak/e39ibus/app/j2/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e$a;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e;->t0:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 7
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a$a;->b:Lcom/e39/ak/e39ibus/app/j2/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e$a;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e;->u0:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a$a;->b:Lcom/e39/ak/e39ibus/app/j2/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e$a;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e;->v0:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a$a;->b:Lcom/e39/ak/e39ibus/app/j2/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e$a;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e;->w0:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 10
    :cond_0
    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e;->x0:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 11
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a$a;->b:Lcom/e39/ak/e39ibus/app/j2/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e$a;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e;->y0:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 12
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a$a;->b:Lcom/e39/ak/e39ibus/app/j2/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e$a;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e;->z0:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a$a;->b:Lcom/e39/ak/e39ibus/app/j2/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e$a;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e;->A0:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 14
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a$a;->b:Lcom/e39/ak/e39ibus/app/j2/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e$a;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e;->t0:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 15
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a$a;->b:Lcom/e39/ak/e39ibus/app/j2/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e$a;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e;->u0:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 16
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a$a;->b:Lcom/e39/ak/e39ibus/app/j2/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e$a;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e;->v0:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 17
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/e$a$a;->b:Lcom/e39/ak/e39ibus/app/j2/e$a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e$a;->c:Lcom/e39/ak/e39ibus/app/j2/e;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/e;->w0:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_0
    return-void
.end method
