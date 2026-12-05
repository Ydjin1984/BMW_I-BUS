.class Lb/s/m$d;
.super Ljava/lang/Object;
.source "Transition.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lb/s/m;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "d"
.end annotation


# instance fields
.field a:Landroid/view/View;

.field b:Ljava/lang/String;

.field c:Lb/s/s;

.field d:Lb/s/m0;

.field e:Lb/s/m;


# direct methods
.method constructor <init>(Landroid/view/View;Ljava/lang/String;Lb/s/m;Lb/s/m0;Lb/s/s;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lb/s/m$d;->a:Landroid/view/View;

    .line 3
    iput-object p2, p0, Lb/s/m$d;->b:Ljava/lang/String;

    .line 4
    iput-object p5, p0, Lb/s/m$d;->c:Lb/s/s;

    .line 5
    iput-object p4, p0, Lb/s/m$d;->d:Lb/s/m0;

    .line 6
    iput-object p3, p0, Lb/s/m$d;->e:Lb/s/m;

    return-void
.end method
