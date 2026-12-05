.class Lcom/e39/ak/e39ibus/app/n2$b;
.super Ljava/lang/Object;
.source "PDCReceiver.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/n2;->d([ILandroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private b:I

.field private c:I

.field private d:F

.field private e:F

.field final synthetic f:[I

.field final synthetic g:Lcom/e39/ak/e39ibus/app/n2;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/n2;[I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/n2$b;->g:Lcom/e39/ak/e39ibus/app/n2;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/n2$b;->f:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 7

    .line 1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_3

    if-eq p1, v2, :cond_2

    if-eq p1, v0, :cond_0

    return v1

    .line 2
    :cond_0
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n2$b;->g:Lcom/e39/ak/e39ibus/app/n2;

    iput-boolean v2, p1, Lcom/e39/ak/e39ibus/app/n2;->m:Z

    .line 3
    iget-wide v0, p1, Lcom/e39/ak/e39ibus/app/n2;->j:J

    const-wide/16 v3, 0x2bc

    add-long/2addr v0, v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    cmp-long p1, v0, v3

    if-gez p1, :cond_1

    .line 4
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n2$b;->g:Lcom/e39/ak/e39ibus/app/n2;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n2;->l:Landroid/view/WindowManager$LayoutParams;

    iget v0, p0, Lcom/e39/ak/e39ibus/app/n2$b;->b:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iget v3, p0, Lcom/e39/ak/e39ibus/app/n2$b;->d:F

    sub-float/2addr v1, v3

    float-to-int v1, v1

    add-int/2addr v0, v1

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n2$b;->g:Lcom/e39/ak/e39ibus/app/n2;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n2;->l:Landroid/view/WindowManager$LayoutParams;

    iget v0, p0, Lcom/e39/ak/e39ibus/app/n2$b;->c:I

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v1, p0, Lcom/e39/ak/e39ibus/app/n2$b;->e:F

    sub-float/2addr p2, v1

    float-to-int p2, p2

    add-int/2addr v0, p2

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 6
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n2$b;->g:Lcom/e39/ak/e39ibus/app/n2;

    iget-object p2, p1, Lcom/e39/ak/e39ibus/app/n2;->e:Landroid/view/WindowManager;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n2;->d:Lcom/e39/ak/e39ibus/app/o2;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/o2;->c()Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n2$b;->g:Lcom/e39/ak/e39ibus/app/n2;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/n2;->l:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p2, p1, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    return v2

    .line 7
    :cond_2
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n2$b;->g:Lcom/e39/ak/e39ibus/app/n2;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n2;->k:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n2$b;->g:Lcom/e39/ak/e39ibus/app/n2;

    iget-object v0, p2, Lcom/e39/ak/e39ibus/app/n2;->g:Ljava/lang/String;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/n2;->l:Landroid/view/WindowManager$LayoutParams;

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 8
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n2$b;->g:Lcom/e39/ak/e39ibus/app/n2;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n2;->k:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object p2, p0, Lcom/e39/ak/e39ibus/app/n2$b;->g:Lcom/e39/ak/e39ibus/app/n2;

    iget-object v0, p2, Lcom/e39/ak/e39ibus/app/n2;->h:Ljava/lang/String;

    iget-object p2, p2, Lcom/e39/ak/e39ibus/app/n2;->l:Landroid/view/WindowManager$LayoutParams;

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 9
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n2$b;->g:Lcom/e39/ak/e39ibus/app/n2;

    iput-boolean v1, p1, Lcom/e39/ak/e39ibus/app/n2;->m:Z

    return v2

    .line 10
    :cond_3
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n2$b;->g:Lcom/e39/ak/e39ibus/app/n2;

    iput-boolean v2, p1, Lcom/e39/ak/e39ibus/app/n2;->m:Z

    .line 11
    iget-wide v3, p1, Lcom/e39/ak/e39ibus/app/n2;->j:J

    const-wide/16 v5, 0x1f4

    add-long/2addr v3, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    cmp-long p1, v3, v5

    if-lez p1, :cond_5

    .line 12
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n2$b;->g:Lcom/e39/ak/e39ibus/app/n2;

    iget-object v3, p1, Lcom/e39/ak/e39ibus/app/n2;->l:Landroid/view/WindowManager$LayoutParams;

    iget v4, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    add-int/lit8 v4, v4, 0x64

    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 13
    iget v5, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    add-int/lit8 v5, v5, 0x64

    iput v5, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 14
    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/n2$b;->f:[I

    aget v0, v5, v0

    if-le v4, v0, :cond_4

    .line 15
    aget v0, v5, v2

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 16
    aget v0, v5, v2

    iput v0, v3, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 17
    iput v1, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 18
    iput v1, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 19
    :cond_4
    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n2;->k:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/n2$b;->g:Lcom/e39/ak/e39ibus/app/n2;

    iget-object v1, v0, Lcom/e39/ak/e39ibus/app/n2;->i:Ljava/lang/String;

    iget-object v0, v0, Lcom/e39/ak/e39ibus/app/n2;->l:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 20
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n2$b;->g:Lcom/e39/ak/e39ibus/app/n2;

    iget-object v0, p1, Lcom/e39/ak/e39ibus/app/n2;->e:Landroid/view/WindowManager;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n2;->d:Lcom/e39/ak/e39ibus/app/o2;

    invoke-virtual {p1}, Lcom/e39/ak/e39ibus/app/o2;->c()Landroid/view/View;

    move-result-object p1

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/n2$b;->g:Lcom/e39/ak/e39ibus/app/n2;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/n2;->l:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, p1, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 21
    :cond_5
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n2$b;->g:Lcom/e39/ak/e39ibus/app/n2;

    iget-object p1, p1, Lcom/e39/ak/e39ibus/app/n2;->l:Landroid/view/WindowManager$LayoutParams;

    iget v0, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v0, p0, Lcom/e39/ak/e39ibus/app/n2$b;->b:I

    .line 22
    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/e39/ak/e39ibus/app/n2$b;->c:I

    .line 23
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/e39/ak/e39ibus/app/n2$b;->d:F

    .line 24
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/e39/ak/e39ibus/app/n2$b;->e:F

    .line 25
    iget-object p1, p0, Lcom/e39/ak/e39ibus/app/n2$b;->g:Lcom/e39/ak/e39ibus/app/n2;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/e39/ak/e39ibus/app/n2;->j:J

    return v2
.end method
