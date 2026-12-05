.class Lb/e/b/b/j$a;
.super Ljava/lang/Object;
.source "MotionLayout.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lb/e/b/b/j;->onAttachedToWindow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lb/e/b/b/j;


# direct methods
.method constructor <init>(Lb/e/b/b/j;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lb/e/b/b/j$a;->b:Lb/e/b/b/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1
    iget-object v0, p0, Lb/e/b/b/j$a;->b:Lb/e/b/b/j;

    invoke-static {v0}, Lb/e/b/b/j;->B(Lb/e/b/b/j;)Lb/e/b/b/j$d;

    move-result-object v0

    invoke-virtual {v0}, Lb/e/b/b/j$d;->a()V

    return-void
.end method
