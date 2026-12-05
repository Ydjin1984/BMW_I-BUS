.class Lcom/e39/ak/e39ibus/app/j2/a$m0;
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$m0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 1
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->U0:Z

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_8

    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->V0:Z

    if-nez p1, :cond_8

    .line 2
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->U0:Z

    .line 3
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/j2/a;->V0:Z

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$m0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, p1, Lcom/e39/ak/e39ibus/app/j2/a;->p3:Landroid/widget/TextView;

    const-wide v3, 0x2d5e09bc38230125L    # 3.686487204610575E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 5
    :try_start_0
    sget-object p1, Lcom/e39/ak/e39ibus/app/o1;->K:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 6
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$m0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const-wide v3, 0x2d5e09b938230125L    # 3.6864815865989492E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 7
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$m0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/j2/a;->r3:Landroid/widget/TextView;

    const-wide v4, 0x2d5e09ad38230125L    # 3.6864591145524467E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 8
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$m0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const-wide v3, 0x2d5e09a138230125L    # 3.686436642505944E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5e098d38230125L    # 3.6863991890951066E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5e098938230125L    # 3.686391698412939E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5e098b38230125L    # 3.686395443754023E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    goto :goto_0

    .line 9
    :cond_0
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$m0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v3, v2, Lcom/e39/ak/e39ibus/app/j2/a;->r3:Landroid/widget/TextView;

    const-wide v4, 0x2d5e098538230125L    # 3.6863842077307716E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 10
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$m0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const-wide v3, 0x2d5e087938230125L    # 3.6858823320255486E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5e086538230125L    # 3.685844878614711E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5e086138230125L    # 3.6858373879325436E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x2d5e086338230125L    # 3.6858411332736273E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    :goto_0
    const-wide v3, 0x2d5e085d38230125L    # 3.685829897250376E-90

    .line 11
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/j2/a$m0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v5, v4, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const v6, 0x7f1201dc

    invoke-virtual {v4, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    const-wide v7, 0x2d5e085138230125L    # 3.6858074252038735E-90

    invoke-static {v7, v8}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v4, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 12
    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/j2/a$m0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v3, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-virtual {v3, v6}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    const-wide v5, 0x2d5e085338230125L    # 3.6858111705449573E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, -0x1

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/16 v6, 0x31

    const/4 v7, 0x2

    if-eq v5, v6, :cond_3

    const v0, 0xbdb4

    if-eq v5, v0, :cond_2

    const v0, 0x16f901

    if-eq v5, v0, :cond_1

    goto :goto_1

    :cond_1
    const-wide v5, 0x2d5e084b38230125L    # 3.6857961891806223E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x2

    goto :goto_2

    :cond_2
    const-wide v5, 0x2d5e084f38230125L    # 3.68580367986279E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    goto :goto_2

    :cond_3
    const-wide v5, 0x2d5e084d38230125L    # 3.685799934521706E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v3, :cond_4

    goto :goto_2

    :cond_4
    :goto_1
    const/4 v0, -0x1

    :goto_2
    const-wide v3, 0x3f97dbf487fcb924L    # 0.0233

    if-eqz v0, :cond_7

    if-eq v0, v1, :cond_6

    if-eq v0, v7, :cond_5

    float-to-double v0, v2

    int-to-double v5, p1

    .line 13
    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v3

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_4

    :cond_5
    float-to-double v0, v2

    const-wide v2, 0x3f925460aa64c2f8L    # 0.0179

    int-to-double v4, p1

    .line 14
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_3

    :cond_6
    float-to-double v0, v2

    const-wide v2, 0x3f9b22d0e5604189L    # 0.0265

    int-to-double v4, p1

    .line 15
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    :goto_3
    mul-double v0, v0, v4

    goto :goto_5

    :cond_7
    float-to-double v0, v2

    int-to-double v5, p1

    .line 16
    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v3

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    :goto_4
    mul-double v0, v0, v5

    :goto_5
    double-to-float p1, v0

    .line 17
    :try_start_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$m0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->q3:Landroid/widget/TextView;

    float-to-int p1, p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/j2/a;->I2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_6

    :catch_0
    move-exception p1

    const-wide v0, 0x2d5e084638230125L    # 3.685786825827913E-90

    .line 18
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6

    .line 19
    :cond_8
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->U0:Z

    if-nez p1, :cond_9

    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->V0:Z

    if-eqz p1, :cond_9

    .line 20
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$m0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->r3:Landroid/widget/TextView;

    const v2, 0x7f1202f0

    invoke-virtual {p1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 21
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->U0:Z

    .line 22
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->V0:Z

    .line 23
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$m0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->p3:Landroid/widget/TextView;

    sget-object v1, Lcom/e39/ak/e39ibus/app/j2/a;->t0:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 24
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$m0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->q3:Landroid/widget/TextView;

    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->K:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/e39/ak/e39ibus/app/j2/a;->I2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_6

    .line 25
    :cond_9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$m0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, p1, Lcom/e39/ak/e39ibus/app/j2/a;->r3:Landroid/widget/TextView;

    const v3, 0x7f12042e

    invoke-virtual {p1, v3}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 26
    sput-boolean v1, Lcom/e39/ak/e39ibus/app/j2/a;->U0:Z

    .line 27
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->V0:Z

    .line 28
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$m0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->q3:Landroid/widget/TextView;

    sget v1, Lcom/e39/ak/e39ibus/app/o1;->h1:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/e39/ak/e39ibus/app/j2/a;->I2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 29
    :goto_6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$m0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$m0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a;->A2:Ljava/lang/String;

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/j2/a;->U0:Z

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 30
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$m0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-wide v0, 0x2d5e083738230125L    # 3.6857587357697847E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sget-boolean v1, Lcom/e39/ak/e39ibus/app/j2/a;->V0:Z

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
