.class public Lcom/onegravity/colorpreference/ColorPreferenceCompat;
.super Landroidx/preference/Preference;
.source "ColorPreferenceCompat.java"

# interfaces
.implements Lcom/onegravity/colorpreference/a$a;


# instance fields
.field private R:[I

.field private S:I

.field private final T:I

.field private final U:I

.field private V:I

.field private W:Lcom/onegravity/colorpreference/b;

.field private X:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 19
    invoke-direct {p0, p1}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    new-array v0, p1, [I

    .line 20
    iput-object v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->R:[I

    .line 21
    iput p1, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->S:I

    .line 22
    sget v0, Lcom/onegravity/colorpicker/i;->d:I

    iput v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->T:I

    .line 23
    sget v0, Lcom/onegravity/colorpicker/i;->e:I

    iput v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->U:I

    const/4 v0, 0x5

    .line 24
    iput v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->V:I

    .line 25
    sget-object v0, Lcom/onegravity/colorpreference/b;->b:Lcom/onegravity/colorpreference/b;

    iput-object v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->W:Lcom/onegravity/colorpreference/b;

    const/4 v0, 0x1

    .line 26
    iput-boolean v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->X:Z

    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, v0, p1}, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->O0(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 10
    invoke-direct {p0, p1, p2}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    new-array v0, p1, [I

    .line 11
    iput-object v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->R:[I

    .line 12
    iput p1, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->S:I

    .line 13
    sget v0, Lcom/onegravity/colorpicker/i;->d:I

    iput v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->T:I

    .line 14
    sget v0, Lcom/onegravity/colorpicker/i;->e:I

    iput v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->U:I

    const/4 v0, 0x5

    .line 15
    iput v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->V:I

    .line 16
    sget-object v0, Lcom/onegravity/colorpreference/b;->b:Lcom/onegravity/colorpreference/b;

    iput-object v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->W:Lcom/onegravity/colorpreference/b;

    const/4 v0, 0x1

    .line 17
    iput-boolean v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->X:Z

    .line 18
    invoke-direct {p0, p2, p1}, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->O0(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 1
    invoke-direct {p0, p1, p2, p3}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    new-array v0, p1, [I

    .line 2
    iput-object v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->R:[I

    .line 3
    iput p1, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->S:I

    .line 4
    sget p1, Lcom/onegravity/colorpicker/i;->d:I

    iput p1, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->T:I

    .line 5
    sget p1, Lcom/onegravity/colorpicker/i;->e:I

    iput p1, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->U:I

    const/4 p1, 0x5

    .line 6
    iput p1, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->V:I

    .line 7
    sget-object p1, Lcom/onegravity/colorpreference/b;->b:Lcom/onegravity/colorpreference/b;

    iput-object p1, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->W:Lcom/onegravity/colorpreference/b;

    const/4 p1, 0x1

    .line 8
    iput-boolean p1, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->X:Z

    .line 9
    invoke-direct {p0, p2, p3}, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->O0(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private O0(Landroid/util/AttributeSet;I)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroidx/preference/Preference;->k()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    sget-object v1, Lcom/onegravity/colorpicker/k;->C:[I

    invoke-virtual {v0, p1, v1, p2, p2}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 2
    :try_start_0
    sget p2, Lcom/onegravity/colorpicker/k;->F:I

    iget v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->V:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    iput p2, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->V:I

    .line 3
    sget p2, Lcom/onegravity/colorpicker/k;->E:I

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    invoke-static {p2}, Lcom/onegravity/colorpreference/b;->a(I)Lcom/onegravity/colorpreference/b;

    move-result-object p2

    iput-object p2, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->W:Lcom/onegravity/colorpreference/b;

    .line 4
    sget p2, Lcom/onegravity/colorpicker/k;->H:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    invoke-static {p2}, Lcom/onegravity/colorpreference/d;->a(I)Lcom/onegravity/colorpreference/d;

    move-result-object p2

    .line 5
    sget v1, Lcom/onegravity/colorpicker/k;->G:I

    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->X:Z

    .line 6
    sget v0, Lcom/onegravity/colorpicker/k;->D:I

    sget v1, Lcom/onegravity/colorpicker/f;->a:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    .line 7
    invoke-virtual {p0}, Landroidx/preference/Preference;->k()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/onegravity/colorpreference/c;->b(ILandroid/content/Context;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->R:[I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 8
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 9
    sget-object p1, Lcom/onegravity/colorpreference/d;->b:Lcom/onegravity/colorpreference/d;

    if-ne p2, p1, :cond_0

    iget p1, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->T:I

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->U:I

    :goto_0
    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->G0(I)V

    return-void

    :catchall_0
    move-exception p2

    .line 10
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 11
    throw p2
.end method


# virtual methods
.method public M0()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "color_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroidx/preference/Preference;->r()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public N0()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->S:I

    return v0
.end method

.method public P0(I)V
    .locals 1

    .line 1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/preference/Preference;->d(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    iput p1, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->S:I

    .line 3
    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->i0(I)Z

    .line 4
    invoke-virtual {p0}, Landroidx/preference/Preference;->N()V

    :cond_0
    return-void
.end method

.method public Q()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroidx/preference/Preference;->Q()V

    .line 2
    iget-boolean v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->X:Z

    if-eqz v0, :cond_0

    .line 3
    invoke-virtual {p0}, Landroidx/preference/Preference;->k()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->M0()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p0, v1}, Lcom/onegravity/colorpreference/c;->a(Landroid/content/Context;Lcom/onegravity/colorpreference/a$a;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public T(Landroidx/preference/l;)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Landroidx/preference/Preference;->T(Landroidx/preference/l;)V

    .line 2
    sget v0, Lcom/onegravity/colorpicker/h;->a:I

    invoke-virtual {p1, v0}, Landroidx/preference/l;->M(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    if-eqz p1, :cond_0

    .line 3
    instance-of v0, p1, Lcom/onegravity/colorpreference/ColorPreferenceView;

    if-eqz v0, :cond_0

    .line 4
    check-cast p1, Lcom/onegravity/colorpreference/ColorPreferenceView;

    .line 5
    iget v0, p0, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->S:I

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/onegravity/colorpreference/ColorPreferenceView;->i(IZ)V

    :cond_0
    return-void
.end method

.method protected X(Landroid/content/res/TypedArray;I)Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method protected e0(ZLjava/lang/Object;)V
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 1
    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->w(I)I

    move-result p1

    goto :goto_0

    :cond_0
    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :goto_0
    invoke-virtual {p0, p1}, Lcom/onegravity/colorpreference/ColorPreferenceCompat;->P0(I)V

    return-void
.end method
