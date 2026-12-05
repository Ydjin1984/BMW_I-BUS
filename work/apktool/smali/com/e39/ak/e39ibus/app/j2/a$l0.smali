.class Lcom/e39/ak/e39ibus/app/j2/a$l0;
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
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$l0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    const/4 p1, 0x0

    .line 1
    :try_start_0
    sput-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->k0:Z

    .line 2
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$l0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->t2:Z

    const/4 v2, 0x1

    if-nez v1, :cond_0

    iget-boolean v3, v0, Lcom/e39/ak/e39ibus/app/j2/a;->u2:Z

    if-nez v3, :cond_0

    .line 3
    iput-boolean v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->u2:Z

    goto :goto_0

    .line 4
    :cond_0
    iget-boolean v3, v0, Lcom/e39/ak/e39ibus/app/j2/a;->u2:Z

    if-eqz v3, :cond_1

    if-nez v1, :cond_1

    .line 5
    iput-boolean p1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->u2:Z

    .line 6
    iput-boolean v2, v0, Lcom/e39/ak/e39ibus/app/j2/a;->t2:Z

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    .line 7
    iput-boolean p1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->u2:Z

    .line 8
    iput-boolean p1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->t2:Z

    .line 9
    :cond_2
    :goto_0
    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-wide v3, 0x2d5e09dd38230125L    # 3.686549002738457E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/j2/a$l0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v3, v3, Lcom/e39/ak/e39ibus/app/j2/a;->t2:Z

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$l0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-wide v3, 0x2d5e09d338230125L    # 3.686530276033038E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/j2/a$l0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v3, v3, Lcom/e39/ak/e39ibus/app/j2/a;->u2:Z

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 11
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$l0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->t2:Z

    if-eqz v1, :cond_3

    .line 12
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/j2/a;->k0:Z

    .line 13
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->s3:Landroid/widget/TextView;

    const v2, 0x7f12033a

    invoke-virtual {v0, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 14
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$l0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->u3:Landroid/widget/TextView;

    const-wide v2, 0x2d5e09c138230125L    # 3.6864965679632842E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 15
    :cond_3
    iget-boolean v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->u2:Z

    if-eqz v1, :cond_5

    .line 16
    sput-boolean v2, Lcom/e39/ak/e39ibus/app/j2/a;->k0:Z

    .line 17
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->s3:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f120425

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 18
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$l0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const v3, 0x7f120290

    invoke-virtual {v0, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 19
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$l0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->u3:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120427

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_1

    .line 20
    :cond_4
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$l0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->u3:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120428

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_1

    .line 21
    :cond_5
    sput-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->k0:Z

    .line 22
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->s3:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120373

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 23
    sget-boolean v0, Lcom/e39/ak/e39ibus/app/q2;->p:Z

    if-eqz v0, :cond_6

    .line 24
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$l0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->u3:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120377

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_1

    .line 25
    :cond_6
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$l0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->u3:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120376

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 26
    :goto_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$l0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->t3:Landroid/widget/TextView;

    const-wide v2, 0x2d5e09c038230125L    # 3.6864946952927424E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 27
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$l0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->H3:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1, p1}, Lcom/e39/ak/e39ibus/app/j2/a;->Y1(Landroid/widget/ProgressBar;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 28
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method
