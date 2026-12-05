.class Lcom/e39/ak/e39ibus/app/r1/f$j;
.super Ljava/lang/Object;
.source "ServiceInfoFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/r1/f;->Y1(Landroid/widget/TextView;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Landroid/widget/TextView;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/r1/f;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/r1/f;Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/r1/f$j;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/r1/f$j;->c:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 16

    move-object/from16 v0, p0

    .line 1
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v3, v3, Lcom/e39/ak/e39ibus/app/r1/f;->e0:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const-string v2, "id"

    const v4, 0x7f060034

    const/16 v6, 0x8

    const/4 v8, 0x1

    if-eqz v1, :cond_6

    .line 2
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->c:Landroid/widget/TextView;

    iget-object v9, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->b:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "Date"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v12, "---"

    invoke-interface {v9, v10, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->b:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v1, v9, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v9, "/"

    .line 4
    invoke-virtual {v1, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_6

    .line 5
    iget-object v10, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v10, v10, Lcom/e39/ak/e39ibus/app/r1/f;->g0:[Landroid/widget/TextView;

    array-length v11, v10

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_0
    if-ge v12, v11, :cond_1

    aget-object v14, v10, v12

    .line 6
    invoke-virtual {v14}, Landroid/widget/TextView;->getId()I

    move-result v14

    iget-object v15, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    invoke-virtual {v15}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v15

    iget-object v5, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->b:Ljava/lang/String;

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    .line 7
    invoke-virtual {v7}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v7

    invoke-virtual {v7}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v7

    .line 8
    invoke-virtual {v15, v5, v2, v7}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-ne v14, v5, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v13, v13, 0x1

    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    .line 9
    :cond_1
    :goto_1
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v5

    const/4 v7, 0x2

    .line 10
    invoke-virtual {v5, v7}, Ljava/util/Calendar;->get(I)I

    move-result v7

    add-int/2addr v7, v8

    .line 11
    invoke-virtual {v5, v8}, Ljava/util/Calendar;->get(I)I

    move-result v5

    .line 12
    invoke-virtual {v1, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 13
    aget-object v9, v1, v8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-lt v5, v9, :cond_5

    .line 14
    aget-object v9, v1, v3

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-lt v7, v9, :cond_3

    .line 15
    iget-object v9, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/r1/f;->y0:[Landroid/widget/TextView;

    aget-object v9, v9, v13

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 16
    iget-object v9, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v9, v9, v13

    invoke-virtual {v9, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 17
    iget-object v9, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v9, v9, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v9, v9, v13

    invoke-virtual {v9}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v9

    invoke-virtual {v9}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v9

    iget-object v10, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    invoke-virtual {v10}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v10

    sget-object v11, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v9, v10, v11}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 18
    iget-object v9, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->c:Landroid/widget/TextView;

    iget-object v10, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    invoke-virtual {v10}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 19
    aget-object v9, v1, v3

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-le v7, v9, :cond_2

    .line 20
    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->c:Landroid/widget/TextView;

    iget-object v9, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    invoke-virtual {v9}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f0600d0

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getColor(I)I

    move-result v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 21
    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v7, v7, v13

    invoke-virtual {v7}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v7

    iget-object v9, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    invoke-virtual {v9}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getColor(I)I

    move-result v9

    sget-object v10, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v7, v9, v10}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    :cond_2
    const/4 v7, 0x1

    goto :goto_2

    :cond_3
    const/4 v7, 0x0

    .line 22
    :goto_2
    aget-object v1, v1, v8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-le v5, v1, :cond_4

    .line 23
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->y0:[Landroid/widget/TextView;

    aget-object v1, v1, v13

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 24
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v1, v1, v13

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 25
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v1, v1, v13

    invoke-virtual {v1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iget-object v5, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    invoke-virtual {v5}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    const v7, 0x7f0600d0

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    sget-object v9, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v5, v9}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 26
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->c:Landroid/widget/TextView;

    iget-object v5, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    invoke-virtual {v5}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_3

    :cond_4
    move v8, v7

    goto :goto_3

    .line 27
    :cond_5
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->y0:[Landroid/widget/TextView;

    aget-object v1, v1, v13

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 28
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v1, v1, v13

    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 29
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->c:Landroid/widget/TextView;

    iget-object v5, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    invoke-virtual {v5}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    const v7, 0x7f0600e4

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 30
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v1, v1, v13

    invoke-virtual {v1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iget-object v5, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    invoke-virtual {v5}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v5, v7}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    :cond_6
    const/4 v8, 0x0

    .line 31
    :goto_3
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/r1/f;->f0:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->b:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 32
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v7, v7, Lcom/e39/ak/e39ibus/app/r1/f;->e0:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->b:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 33
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->c:Landroid/widget/TextView;

    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_7
    const-string v1, ""

    .line 34
    :goto_4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->b:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "KM"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v10, "0"

    invoke-interface {v1, v7, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v7, v1, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    const v11, 0x7f1202b2

    invoke-virtual {v1, v11}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v1

    const-string v11, "km"

    invoke-interface {v7, v1, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 35
    iget-object v5, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->c:Landroid/widget/TextView;

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 36
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->g0:[Landroid/widget/TextView;

    array-length v5, v1

    const/4 v7, 0x0

    const/4 v11, 0x0

    :goto_5
    if-ge v7, v5, :cond_9

    aget-object v12, v1, v7

    .line 37
    invoke-virtual {v12}, Landroid/widget/TextView;->getId()I

    move-result v12

    iget-object v13, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    invoke-virtual {v13}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v13

    iget-object v14, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->b:Ljava/lang/String;

    iget-object v15, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    .line 38
    invoke-virtual {v15}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v15

    invoke-virtual {v15}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v15

    .line 39
    invoke-virtual {v13, v14, v2, v15}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v13

    if-ne v12, v13, :cond_8

    goto :goto_6

    :cond_8
    add-int/lit8 v11, v11, 0x1

    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    .line 40
    :cond_9
    :goto_6
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->b:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x7d0

    if-gt v1, v2, :cond_b

    .line 41
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->y0:[Landroid/widget/TextView;

    aget-object v1, v1, v11

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 42
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v1, v1, v11

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 43
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v1, v1, v11

    invoke-virtual {v1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    if-nez v8, :cond_a

    .line 44
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->c:Landroid/widget/TextView;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 45
    :cond_a
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->c0:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-gtz v1, :cond_d

    .line 46
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->c:Landroid/widget/TextView;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0600d0

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 47
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v1, v1, v11

    invoke-virtual {v1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_8

    .line 48
    :cond_b
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->y0:[Landroid/widget/TextView;

    aget-object v1, v1, v11

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 49
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v1, v1, v11

    invoke-virtual {v1, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    if-nez v8, :cond_c

    .line 50
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->c:Landroid/widget/TextView;

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0600e4

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_7

    :cond_c
    const v3, 0x7f0600e4

    .line 51
    :goto_7
    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/r1/f;->H0:[Landroid/widget/ImageView;

    aget-object v1, v1, v11

    invoke-virtual {v1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iget-object v2, v0, Lcom/e39/ak/e39ibus/app/r1/f$j;->d:Lcom/e39/ak/e39ibus/app/r1/f;

    invoke-virtual {v2}, Landroidx/fragment/app/Fragment;->R()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 52
    :cond_d
    :goto_8
    invoke-interface/range {p1 .. p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
