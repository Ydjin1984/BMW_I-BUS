.class Lcom/e39/ak/e39ibus/app/j2/a$p$b;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a$p;->onLongClick(Landroid/view/View;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/widget/RelativeLayout;

.field final synthetic b:Landroid/view/ViewGroup;

.field final synthetic c:Landroid/widget/LinearLayout;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/j2/a$p;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a$p;Landroid/widget/RelativeLayout;Landroid/view/ViewGroup;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p$b;->d:Lcom/e39/ak/e39ibus/app/j2/a$p;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/j2/a$p$b;->a:Landroid/widget/RelativeLayout;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/j2/a$p$b;->b:Landroid/view/ViewGroup;

    iput-object p4, p0, Lcom/e39/ak/e39ibus/app/j2/a$p$b;->c:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 6

    .line 1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p$b;->d:Lcom/e39/ak/e39ibus/app/j2/a$p;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a$p;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-boolean v0, p1, Lcom/e39/ak/e39ibus/app/j2/a;->i4:Z

    if-eqz v0, :cond_1

    .line 2
    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    const-wide v0, 0x2d5e040a38230125L    # 3.6837568509605184E-90

    invoke-static {v0, v1}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x40400000    # 3.0f

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    .line 3
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$p$b;->d:Lcom/e39/ak/e39ibus/app/j2/a$p;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$p;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v0}, Landroidx/fragment/app/Fragment;->o()Landroidx/fragment/app/e;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 4
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 5
    invoke-virtual {v0, v1}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 6
    iget v0, v1, Landroid/graphics/Point;->y:I

    const/high16 v1, 0x40800000    # 4.0f

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_0

    const/high16 p1, 0x40000000    # 2.0f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr p1, v1

    .line 7
    :goto_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p$b;->d:Lcom/e39/ak/e39ibus/app/j2/a$p;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a$p;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-wide v2, 0x2d5e04f738230125L    # 3.684200673878943E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 8
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p$b;->d:Lcom/e39/ak/e39ibus/app/j2/a$p;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a$p;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v2, v1, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/j2/a$p$b;->d:Lcom/e39/ak/e39ibus/app/j2/a$p;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a$p;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a;->z2:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v4, 0x2d5e04e038230125L    # 3.68415760245648E-90

    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v4, Lcom/e39/ak/e39ibus/app/o1;->T0:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/e39/ak/e39ibus/app/j2/a$p$b;->d:Lcom/e39/ak/e39ibus/app/j2/a$p;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a$p;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v4, v4, Lcom/e39/ak/e39ibus/app/j2/a;->w2:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x2d5e04e238230125L    # 3.6841613477975638E-90

    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->F2([Ljava/lang/String;)V

    .line 9
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    int-to-float v0, v0

    div-float/2addr v0, p1

    float-to-int p1, v0

    const/4 v0, -0x1

    invoke-direct {v1, v0, p1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 p1, 0xd

    .line 10
    invoke-virtual {v1, p1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 11
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p$b;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 12
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p$b;->a:Landroid/widget/RelativeLayout;

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$p$b;->d:Lcom/e39/ak/e39ibus/app/j2/a$p;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/j2/a$p;->c:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/j2/a;->g2(Lcom/e39/ak/e39ibus/app/j2/a;)Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->startAnimation(Landroid/view/animation/Animation;)V

    goto :goto_1

    .line 13
    :cond_1
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$p$b;->a:Landroid/widget/RelativeLayout;

    invoke-static {p1}, Lcom/e39/ak/e39ibus/app/j2/a;->h2(Lcom/e39/ak/e39ibus/app/j2/a;)Landroid/view/animation/Animation;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/RelativeLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 14
    :goto_1
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$p$b;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getAnimation()Landroid/view/animation/Animation;

    move-result-object p1

    new-instance v0, Lcom/e39/ak/e39ibus/app/j2/a$p$b$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/j2/a$p$b$a;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$p$b;)V

    invoke-virtual {p1, v0}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method
