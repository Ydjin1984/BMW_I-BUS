.class Lcom/e39/ak/e39ibus/app/j2/a$n0;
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
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$n0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    .line 1
    :try_start_0
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->U0:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 2
    sput v0, Lcom/e39/ak/e39ibus/app/o1;->h1:I

    .line 3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$n0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->q3:Landroid/widget/TextView;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/j2/a;->I2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$n0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-wide v0, 0x2d5e082b38230125L    # 3.6857362637232822E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/e39/ak/e39ibus/app/o1;->h1:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$n0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$n0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    const v2, 0x7f12042e

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v1, 0x2d5e081e38230125L    # 3.685711919006238E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$n0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    const v2, 0x7f12052c

    invoke-virtual {v1, v2}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/j2/a;->T2(Ljava/lang/String;)V

    goto/16 :goto_6

    .line 6
    :cond_0
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/j2/a;->V0:Z

    if-eqz p1, :cond_9

    .line 7
    sget-object p1, Lcom/e39/ak/e39ibus/app/o1;->K:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 8
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$n0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const-wide v2, 0x2d5e081838230125L    # 3.6857006829829866E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    .line 9
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$n0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a;->r3:Landroid/widget/TextView;

    const-wide v4, 0x2d5e080c38230125L    # 3.685678210936484E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 10
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$n0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const-wide v4, 0x2d5e080038230125L    # 3.6856557388899815E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const-wide v4, 0x2d5e08ec38230125L    # 3.6860976891378645E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x2d5e08e838230125L    # 3.686090198455697E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const-wide v4, 0x2d5e08ea38230125L    # 3.6860939437967807E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    .line 11
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$n0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-wide v4, 0x2d5e08e438230125L    # 3.6860827077735294E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 12
    :cond_1
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$n0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a;->r3:Landroid/widget/TextView;

    const-wide v4, 0x2d5e08d838230125L    # 3.686060235727027E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 13
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$n0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const-wide v4, 0x2d5e08cc38230125L    # 3.6860377636805244E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const-wide v4, 0x2d5e08b838230125L    # 3.686000310269687E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x2d5e08b438230125L    # 3.6859928195875194E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    const-wide v4, 0x2d5e08b638230125L    # 3.685996564928603E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    .line 14
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$n0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-wide v4, 0x2d5e08b038230125L    # 3.685985328905352E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    :goto_0
    const-wide v4, 0x2d5e08a438230125L    # 3.6859628568588493E-90

    .line 15
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-wide v5, 0x2d5e089838230125L    # 3.685940384812347E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 16
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$n0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v2, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const v5, 0x7f1201dc

    invoke-virtual {v2, v5}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v2

    const-wide v5, 0x2d5e088e38230125L    # 3.685921658106928E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v2, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, -0x1

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/16 v6, 0x31

    const/4 v7, 0x2

    if-eq v5, v6, :cond_4

    const v0, 0xbdb4

    if-eq v5, v0, :cond_3

    const v0, 0x16f901

    if-eq v5, v0, :cond_2

    goto :goto_1

    :cond_2
    const-wide v5, 0x2d5e088638230125L    # 3.685906676742593E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x2

    goto :goto_2

    :cond_3
    const-wide v5, 0x2d5e088a38230125L    # 3.6859141674247605E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x1

    goto :goto_2

    :cond_4
    const-wide v5, 0x2d5e088838230125L    # 3.6859104220836768E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_5

    goto :goto_2

    :cond_5
    :goto_1
    const/4 v0, -0x1

    :goto_2
    const-wide v4, 0x3f97dbf487fcb924L    # 0.0233

    if-eqz v0, :cond_8

    if-eq v0, v3, :cond_7

    if-eq v0, v7, :cond_6

    float-to-double v0, v1

    int-to-double v2, p1

    .line 17
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_4

    :cond_6
    float-to-double v0, v1

    const-wide v2, 0x3f925460aa64c2f8L    # 0.0179

    int-to-double v4, p1

    .line 18
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    goto :goto_3

    :cond_7
    float-to-double v0, v1

    const-wide v2, 0x3f9b22d0e5604189L    # 0.0265

    int-to-double v4, p1

    .line 19
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    :goto_3
    mul-double v0, v0, v4

    goto :goto_5

    :cond_8
    float-to-double v0, v1

    int-to-double v2, p1

    .line 20
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    :goto_4
    mul-double v0, v0, v2

    :goto_5
    double-to-float p1, v0

    const-wide v0, 0x2d5e0f7d38230125L    # 3.6892456483187595E-90

    .line 21
    :try_start_1
    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$n0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->p3:Landroid/widget/TextView;

    const-wide v2, 0x2d5e0f7738230125L    # 3.6892344122955082E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 23
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$n0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/j2/a;->q3:Landroid/widget/TextView;

    float-to-int p1, p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/e39/ak/e39ibus/app/j2/a;->I2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/e39/ak/e39ibus/app/j2/a;->b3(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_6

    .line 24
    :cond_9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$n0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->q3:Landroid/widget/TextView;

    sget-object v1, Lcom/e39/ak/e39ibus/app/o1;->K:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/e39/ak/e39ibus/app/j2/a;->I2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_6

    :catch_0
    move-exception p1

    .line 25
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_6
    return-void
.end method
