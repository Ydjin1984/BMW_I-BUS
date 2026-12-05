.class Lcom/e39/ak/e39ibus/app/j2/a$p0;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->U0:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 2
    sput p1, Lcom/e39/ak/e39ibus/app/o1;->h1:I

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$p0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->q3:Landroid/widget/TextView;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/j2/a;->I2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 4
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-wide v0, 0x2d5e0f7038230125L    # 3.689221303601715E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/e39/ak/e39ibus/app/o1;->h1:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    const v2, 0x7f12042e

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5e0f6738230125L    # 3.689204449566838E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    const v2, 0x7f12052c

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/j2/a;->T2(Ljava/lang/String;)V

    goto :goto_0

    .line 6
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->q3:Landroid/widget/TextView;

    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->K:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/e39/ak/e39ibus/app/j2/a;->I2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
