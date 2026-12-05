.class Lb/e/a/d$b;
.super Lb/e/a/b;
.source "LinearSystem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lb/e/a/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field final synthetic g:Lb/e/a/d;


# direct methods
.method public constructor <init>(Lb/e/a/d;Lb/e/a/c;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lb/e/a/d$b;->g:Lb/e/a/d;

    invoke-direct {p0}, Lb/e/a/b;-><init>()V

    .line 2
    new-instance p1, Lb/e/a/j;

    invoke-direct {p1, p0, p2}, Lb/e/a/j;-><init>(Lb/e/a/b;Lb/e/a/c;)V

    iput-object p1, p0, Lb/e/a/b;->e:Lb/e/a/b$a;

    return-void
.end method
