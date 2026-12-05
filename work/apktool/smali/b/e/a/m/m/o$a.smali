.class Lb/e/a/m/m/o$a;
.super Ljava/lang/Object;
.source "WidgetGroup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lb/e/a/m/m/o;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lb/e/a/m/e;",
            ">;"
        }
    .end annotation
.end field

.field b:I

.field c:I

.field d:I

.field e:I

.field f:I

.field g:I

.field final synthetic h:Lb/e/a/m/m/o;


# direct methods
.method public constructor <init>(Lb/e/a/m/m/o;Lb/e/a/m/e;Lb/e/a/d;I)V
    .locals 0

    .line 1
    iput-object p1, p0, Lb/e/a/m/m/o$a;->h:Lb/e/a/m/m/o;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lb/e/a/m/m/o$a;->a:Ljava/lang/ref/WeakReference;

    .line 3
    iget-object p1, p2, Lb/e/a/m/e;->O:Lb/e/a/m/d;

    invoke-virtual {p3, p1}, Lb/e/a/d;->x(Ljava/lang/Object;)I

    move-result p1

    iput p1, p0, Lb/e/a/m/m/o$a;->b:I

    .line 4
    iget-object p1, p2, Lb/e/a/m/e;->P:Lb/e/a/m/d;

    invoke-virtual {p3, p1}, Lb/e/a/d;->x(Ljava/lang/Object;)I

    move-result p1

    iput p1, p0, Lb/e/a/m/m/o$a;->c:I

    .line 5
    iget-object p1, p2, Lb/e/a/m/e;->Q:Lb/e/a/m/d;

    invoke-virtual {p3, p1}, Lb/e/a/d;->x(Ljava/lang/Object;)I

    move-result p1

    iput p1, p0, Lb/e/a/m/m/o$a;->d:I

    .line 6
    iget-object p1, p2, Lb/e/a/m/e;->R:Lb/e/a/m/d;

    invoke-virtual {p3, p1}, Lb/e/a/d;->x(Ljava/lang/Object;)I

    move-result p1

    iput p1, p0, Lb/e/a/m/m/o$a;->e:I

    .line 7
    iget-object p1, p2, Lb/e/a/m/e;->S:Lb/e/a/m/d;

    invoke-virtual {p3, p1}, Lb/e/a/d;->x(Ljava/lang/Object;)I

    move-result p1

    iput p1, p0, Lb/e/a/m/m/o$a;->f:I

    .line 8
    iput p4, p0, Lb/e/a/m/m/o$a;->g:I

    return-void
.end method
