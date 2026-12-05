.class Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;
.super Ljava/lang/Object;
.source "PrefsFragment.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/PrefsFragment;->t2(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Landroid/widget/TextView;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/PrefsFragment;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->c:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 2

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 2
    sget-object p1, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->a:Ljava/lang/String;

    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v0, 0x2d5e414738230125L    # 3.713114707045522E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->b:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 4
    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->c:Landroid/widget/TextView;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->a:Ljava/lang/String;

    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v0, 0x7f12019f

    invoke-virtual {p3, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 6
    sput p2, Lcom/e39/ak/e39ibus/app/o1;->d2:I

    .line 7
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->a:Ljava/lang/String;

    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v0, 0x7f1201f1

    invoke-virtual {p3, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 8
    sput p2, Lcom/e39/ak/e39ibus/app/o1;->T:I

    .line 9
    :cond_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->a:Ljava/lang/String;

    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v0, 0x7f120295

    invoke-virtual {p3, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 10
    sput p2, Lcom/e39/ak/e39ibus/app/o1;->c2:I

    .line 11
    :cond_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->a:Ljava/lang/String;

    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v0, 0x7f1201c7

    invoke-virtual {p3, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 12
    sput p2, Lcom/e39/ak/e39ibus/app/f1/a;->s:I

    .line 13
    :cond_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->a:Ljava/lang/String;

    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v0, 0x7f1201c8

    invoke-virtual {p3, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 14
    sput p2, Lcom/e39/ak/e39ibus/app/f1/a;->g:I

    .line 15
    :cond_4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->a:Ljava/lang/String;

    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v0, 0x7f120234

    invoke-virtual {p3, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 16
    sput p2, Lcom/e39/ak/e39ibus/app/o1;->N1:I

    .line 17
    :cond_5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->a:Ljava/lang/String;

    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v0, 0x7f120181

    invoke-virtual {p3, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 18
    sput p2, Lcom/e39/ak/e39ibus/app/o1;->O1:I

    .line 19
    :cond_6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->a:Ljava/lang/String;

    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v0, 0x7f12028f

    invoke-virtual {p3, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    mul-int/lit8 p1, p2, 0xa

    .line 20
    sput p1, Lcom/e39/ak/e39ibus/app/x2;->f0:I

    .line 21
    sget-object p3, Lcom/e39/ak/e39ibus/app/MainActivity;->y:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->a:Ljava/lang/String;

    invoke-interface {p3, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 22
    :cond_7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->a:Ljava/lang/String;

    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v0, 0x7f1201a1

    invoke-virtual {p3, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 23
    sput p2, Lcom/e39/ak/e39ibus/app/o1;->c5:I

    .line 24
    :cond_8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->a:Ljava/lang/String;

    iget-object p3, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c2;->d:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    const v0, 0x7f1201ed

    invoke-virtual {p3, v0}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 25
    sput p2, Lcom/e39/ak/e39ibus/app/o1;->h3:I

    :cond_9
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method
