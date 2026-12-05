.class Lcom/e39/ak/e39ibus/app/j2/a$r0;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a;->a2()V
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$r0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 4

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$r0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->a2:Z

    .line 2
    iput-boolean v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->b2:Z

    .line 3
    :try_start_0
    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->m3:Landroid/widget/TextView;

    const-wide v1, 0x2d5e0f5138230125L    # 3.689163250814917E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$r0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->o3:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$r0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->n3:Landroid/widget/TextView;

    const-wide v1, 0x2d5e0f5238230125L    # 3.689165123485459E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$r0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->o3:Landroid/widget/TextView;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$r0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->n3:Landroid/widget/TextView;

    invoke-virtual {p1, v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$r0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->n3:Landroid/widget/TextView;

    const v3, 0x7f0600e4

    invoke-virtual {p1, v1, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->O2(Landroid/widget/TextView;I)V

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$r0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->o3:Landroid/widget/TextView;

    invoke-virtual {p1, v1, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->O2(Landroid/widget/TextView;I)V

    .line 10
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$r0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->F3:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 11
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v0
.end method
