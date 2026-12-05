.class public Lcom/onegravity/colorpicker/c;
.super Ljava/lang/Object;
.source "ColorWheelComponent.java"


# instance fields
.field private final a:Lcom/onegravity/colorpicker/e;

.field private final b:I

.field private final c:Z

.field private final d:I

.field private e:Lcom/onegravity/colorpicker/ColorWheelView;


# direct methods
.method constructor <init>(IIZLcom/onegravity/colorpicker/e;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput p1, p0, Lcom/onegravity/colorpicker/c;->b:I

    .line 3
    iput p2, p0, Lcom/onegravity/colorpicker/c;->d:I

    .line 4
    iput-boolean p3, p0, Lcom/onegravity/colorpicker/c;->c:Z

    .line 5
    iput-object p4, p0, Lcom/onegravity/colorpicker/c;->a:Lcom/onegravity/colorpicker/e;

    return-void
.end method


# virtual methods
.method a(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/onegravity/colorpicker/c;->e:Lcom/onegravity/colorpicker/ColorWheelView;

    invoke-virtual {v0, p1}, Lcom/onegravity/colorpicker/ColorWheelView;->setColor(I)V

    return-void
.end method

.method b(Landroid/content/Context;)Landroid/view/View;
    .locals 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InflateParams"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/onegravity/colorpicker/i;->c:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 2
    sget v0, Lcom/onegravity/colorpicker/h;->g:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/onegravity/colorpicker/ColorWheelView;

    iput-object v0, p0, Lcom/onegravity/colorpicker/c;->e:Lcom/onegravity/colorpicker/ColorWheelView;

    .line 3
    sget v0, Lcom/onegravity/colorpicker/h;->j:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/onegravity/colorpicker/ValueBar;

    if-eqz v0, :cond_0

    .line 4
    iget-object v1, p0, Lcom/onegravity/colorpicker/c;->e:Lcom/onegravity/colorpicker/ColorWheelView;

    invoke-virtual {v1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->c(Lcom/onegravity/colorpicker/ValueBar;)V

    .line 5
    :cond_0
    sget v0, Lcom/onegravity/colorpicker/h;->i:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/onegravity/colorpicker/SaturationBar;

    if-eqz v0, :cond_1

    .line 6
    iget-object v1, p0, Lcom/onegravity/colorpicker/c;->e:Lcom/onegravity/colorpicker/ColorWheelView;

    invoke-virtual {v1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->b(Lcom/onegravity/colorpicker/SaturationBar;)V

    .line 7
    :cond_1
    sget v0, Lcom/onegravity/colorpicker/h;->f:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/onegravity/colorpicker/OpacityBar;

    if-eqz v0, :cond_4

    .line 8
    iget-boolean v1, p0, Lcom/onegravity/colorpicker/c;->c:Z

    if-eqz v1, :cond_2

    .line 9
    iget-object v1, p0, Lcom/onegravity/colorpicker/c;->e:Lcom/onegravity/colorpicker/ColorWheelView;

    invoke-virtual {v1, v0}, Lcom/onegravity/colorpicker/ColorWheelView;->a(Lcom/onegravity/colorpicker/OpacityBar;)V

    .line 10
    :cond_2
    iget-boolean v1, p0, Lcom/onegravity/colorpicker/c;->c:Z

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    goto :goto_0

    :cond_3
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 11
    :cond_4
    iget-object v0, p0, Lcom/onegravity/colorpicker/c;->e:Lcom/onegravity/colorpicker/ColorWheelView;

    iget v1, p0, Lcom/onegravity/colorpicker/c;->b:I

    invoke-virtual {v0, v1}, Lcom/onegravity/colorpicker/ColorWheelView;->setOldCenterColor(I)V

    .line 12
    iget-object v0, p0, Lcom/onegravity/colorpicker/c;->e:Lcom/onegravity/colorpicker/ColorWheelView;

    iget v1, p0, Lcom/onegravity/colorpicker/c;->d:I

    invoke-virtual {v0, v1}, Lcom/onegravity/colorpicker/ColorWheelView;->setColor(I)V

    .line 13
    iget-object v0, p0, Lcom/onegravity/colorpicker/c;->e:Lcom/onegravity/colorpicker/ColorWheelView;

    iget-object v1, p0, Lcom/onegravity/colorpicker/c;->a:Lcom/onegravity/colorpicker/e;

    invoke-virtual {v0, v1}, Lcom/onegravity/colorpicker/ColorWheelView;->setOnColorChangedListener(Lcom/onegravity/colorpicker/e;)V

    return-object p1
.end method

.method c()V
    .locals 0

    return-void
.end method
