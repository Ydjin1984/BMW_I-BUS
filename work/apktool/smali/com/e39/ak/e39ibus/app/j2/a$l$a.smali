.class Lcom/e39/ak/e39ibus/app/j2/a$l$a;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a$l;->onTick(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/a$l;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a$l;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$l$a;->b:Lcom/e39/ak/e39ibus/app/j2/a$l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$l$a;->b:Lcom/e39/ak/e39ibus/app/j2/a$l;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$l;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->r4:Z

    if-eqz v1, :cond_3

    .line 2
    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->y3:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    const v1, 0x7f080214

    .line 3
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$l$a;->b:Lcom/e39/ak/e39ibus/app/j2/a$l;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$l;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    if-eqz v1, :cond_2

    iget-boolean v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->q2:Z

    if-nez v1, :cond_2

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->r2:Z

    if-nez v0, :cond_2

    .line 5
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v1, 0x2d5e043638230125L    # 3.683839248464361E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$l$a;->b:Lcom/e39/ak/e39ibus/app/j2/a$l;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$l;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f060022

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 7
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$l$a;->b:Lcom/e39/ak/e39ibus/app/j2/a$l;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$l;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0600e4

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 8
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$l$a;->b:Lcom/e39/ak/e39ibus/app/j2/a$l;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$l;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->r4:Z

    goto :goto_2

    .line 9
    :cond_3
    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->y3:Landroid/widget/ImageView;

    if-eqz v0, :cond_4

    const v1, 0x7f08023f

    .line 10
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 11
    :cond_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$l$a;->b:Lcom/e39/ak/e39ibus/app/j2/a$l;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$l;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    if-eqz v1, :cond_6

    iget-boolean v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->q2:Z

    if-nez v1, :cond_6

    iget-boolean v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->r2:Z

    if-nez v0, :cond_6

    .line 12
    sget-object v0, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-wide v1, 0x2d5e042c38230125L    # 3.683820521758942E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$l$a;->b:Lcom/e39/ak/e39ibus/app/j2/a$l;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$l;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f060033

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_1

    .line 14
    :cond_5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$l$a;->b:Lcom/e39/ak/e39ibus/app/j2/a$l;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$l;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->K2:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0600d0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 15
    :cond_6
    :goto_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$l$a;->b:Lcom/e39/ak/e39ibus/app/j2/a$l;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$l;->a:Lcom/e39/ak/e39ibus/app/j2/a;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->r4:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_2
    return-void
.end method
