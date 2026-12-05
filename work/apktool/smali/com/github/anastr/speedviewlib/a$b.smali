.class public final Lcom/github/anastr/speedviewlib/a$b;
.super Ljava/lang/Object;
.source "Gauge.kt"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/github/anastr/speedviewlib/a;->t()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/github/anastr/speedviewlib/a;


# direct methods
.method constructor <init>(Lcom/github/anastr/speedviewlib/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/github/anastr/speedviewlib/a$b;->a:Lcom/github/anastr/speedviewlib/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/a$b;->a:Lcom/github/anastr/speedviewlib/a;

    invoke-static {p1}, Lcom/github/anastr/speedviewlib/a;->a(Lcom/github/anastr/speedviewlib/a;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 2
    iget-object p1, p0, Lcom/github/anastr/speedviewlib/a$b;->a:Lcom/github/anastr/speedviewlib/a;

    invoke-virtual {p1}, Lcom/github/anastr/speedviewlib/a;->C()V

    :cond_0
    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Le/t/d/i;->g(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
