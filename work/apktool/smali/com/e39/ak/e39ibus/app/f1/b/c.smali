.class public Lcom/e39/ak/e39ibus/app/f1/b/c;
.super Landroidx/fragment/app/Fragment;
.source "Tone.java"


# instance fields
.field c0:Landroid/widget/SeekBar;

.field d0:Landroid/widget/SeekBar;

.field e0:Landroid/widget/SeekBar;

.field f0:Landroid/widget/SeekBar;

.field g0:Landroid/widget/Button;

.field h0:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method public L0()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->L0()V

    const-string v0, "Tone"

    const-string v1, "paused"

    .line 2
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public Q0()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->Q0()V

    const-string v0, "Tone"

    const-string v1, "resumed"

    .line 2
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method T1(Landroid/view/View;)V
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->h0:Landroid/content/SharedPreferences;

    const v1, 0x7f120255

    invoke-virtual {p0, v1}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Dark"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "White"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x5

    goto :goto_0

    :sswitch_1
    const-string v1, "Light"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x4

    goto :goto_0

    :sswitch_2
    const-string v1, "Green"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_3
    const-string v1, "Blue"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_4
    const-string v1, "Red"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_5
    const-string v1, "Yellow"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v2, 0x0

    :goto_0
    const v0, 0x7f080368

    const v1, 0x7f0600e4

    packed-switch v2, :pswitch_data_0

    const v2, 0x7f0801d7

    const v3, 0x7f080366

    const v4, 0x7f0801f8

    goto :goto_1

    :pswitch_0
    const v2, 0x7f0801dd

    const v3, 0x7f080374

    const v4, 0x7f0801fd

    goto :goto_1

    :pswitch_1
    const v2, 0x7f0801db

    const v1, 0x7f060022

    const v3, 0x7f08036b

    const v0, 0x7f080369

    const v4, 0x7f0801fb

    goto :goto_1

    :pswitch_2
    const v2, 0x7f0801e1

    const v3, 0x7f08036a

    const v4, 0x7f0801fa

    goto :goto_1

    :pswitch_3
    const v2, 0x7f0801d9

    const v3, 0x7f080367

    const v4, 0x7f0801f9

    goto :goto_1

    :pswitch_4
    const v2, 0x7f0801dc

    const v3, 0x7f08036c

    const v4, 0x7f0801fc

    goto :goto_1

    :pswitch_5
    const v2, 0x7f0801ea

    const v3, 0x7f080375

    const v0, 0x7f080373

    const v4, 0x7f0801fe

    .line 3
    :goto_1
    new-instance v5, Lcom/e39/ak/e39ibus/app/j2/c/b;

    invoke-direct {v5}, Lcom/e39/ak/e39ibus/app/j2/c/b;-><init>()V

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->v()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v1}, Landroidx/core/content/a;->c(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v5, p1, v1}, Lcom/e39/ak/e39ibus/app/j2/c/b;->a(Landroid/view/ViewGroup;I)V

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->e0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->f0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->e0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 7
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->f0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->d0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->c0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setThumb(Landroid/graphics/drawable/Drawable;)V

    .line 10
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->d0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 11
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->c0:Landroid/widget/SeekBar;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 12
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->g0:Landroid/widget/Button;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x625eaf6c -> :sswitch_5
        0x14071 -> :sswitch_4
        0x1fa47a -> :sswitch_3
        0x41ddee3 -> :sswitch_2
        0x46044f6 -> :sswitch_1
        0x4fadc09 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method U1(Landroid/view/View;)V
    .locals 5

    const v0, 0x7f0903d3

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->c0:Landroid/widget/SeekBar;

    .line 2
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->h0:Landroid/content/SharedPreferences;

    const-string v2, "balance"

    const/16 v3, 0xf

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->c0:Landroid/widget/SeekBar;

    const/16 v1, 0x1e

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    const v0, 0x7f090382

    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->g0:Landroid/widget/Button;

    .line 5
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->c0:Landroid/widget/SeekBar;

    new-instance v2, Lcom/e39/ak/e39ibus/app/f1/b/c$a;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/f1/b/c$a;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/c;)V

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f0903d5

    .line 6
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->d0:Landroid/widget/SeekBar;

    .line 7
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->h0:Landroid/content/SharedPreferences;

    const-string v4, "fader"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 8
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->d0:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 9
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->d0:Landroid/widget/SeekBar;

    new-instance v2, Lcom/e39/ak/e39ibus/app/f1/b/c$b;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/f1/b/c$b;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/c;)V

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f0903d7

    .line 10
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->e0:Landroid/widget/SeekBar;

    .line 11
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->h0:Landroid/content/SharedPreferences;

    const-string v4, "treble"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 12
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->e0:Landroid/widget/SeekBar;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 13
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->e0:Landroid/widget/SeekBar;

    new-instance v2, Lcom/e39/ak/e39ibus/app/f1/b/c$c;

    invoke-direct {v2, p0}, Lcom/e39/ak/e39ibus/app/f1/b/c$c;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/c;)V

    invoke-virtual {v0, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f0903d4

    .line 14
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->f0:Landroid/widget/SeekBar;

    .line 15
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->h0:Landroid/content/SharedPreferences;

    const-string v2, "bass"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 16
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->f0:Landroid/widget/SeekBar;

    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 17
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->f0:Landroid/widget/SeekBar;

    new-instance v0, Lcom/e39/ak/e39ibus/app/f1/b/c$d;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/f1/b/c$d;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/c;)V

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 18
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->g0:Landroid/widget/Button;

    new-instance v0, Lcom/e39/ak/e39ibus/app/f1/b/c$e;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/f1/b/c$e;-><init>(Lcom/e39/ak/e39ibus/app/f1/b/c;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public z0(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0069

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 2
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object p2

    invoke-virtual {p2}, Landroid/app/Activity;->getBaseContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/f1/b/c;->h0:Landroid/content/SharedPreferences;

    .line 3
    sget-object p2, Lcom/e39/ak/e39ibus/app/MainActivity;->x:Ljava/lang/String;

    const-string p3, "Light"

    invoke-static {p2, p3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 4
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f06006c

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_0

    .line 5
    :cond_0
    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f060022

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 6
    :goto_0
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/f1/b/c;->U1(Landroid/view/View;)V

    .line 7
    invoke-virtual {p0, p1}, Lcom/e39/ak/e39ibus/app/f1/b/c;->T1(Landroid/view/View;)V

    return-object p1
.end method
