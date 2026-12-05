.class public Lb/e/a/c;
.super Ljava/lang/Object;
.source "Cache.java"


# instance fields
.field a:Lb/e/a/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lb/e/a/f<",
            "Lb/e/a/b;",
            ">;"
        }
    .end annotation
.end field

.field b:Lb/e/a/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lb/e/a/f<",
            "Lb/e/a/b;",
            ">;"
        }
    .end annotation
.end field

.field c:Lb/e/a/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lb/e/a/f<",
            "Lb/e/a/i;",
            ">;"
        }
    .end annotation
.end field

.field d:[Lb/e/a/i;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Lb/e/a/g;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Lb/e/a/g;-><init>(I)V

    iput-object v0, p0, Lb/e/a/c;->a:Lb/e/a/f;

    .line 3
    new-instance v0, Lb/e/a/g;

    invoke-direct {v0, v1}, Lb/e/a/g;-><init>(I)V

    iput-object v0, p0, Lb/e/a/c;->b:Lb/e/a/f;

    .line 4
    new-instance v0, Lb/e/a/g;

    invoke-direct {v0, v1}, Lb/e/a/g;-><init>(I)V

    iput-object v0, p0, Lb/e/a/c;->c:Lb/e/a/f;

    const/16 v0, 0x20

    new-array v0, v0, [Lb/e/a/i;

    .line 5
    iput-object v0, p0, Lb/e/a/c;->d:[Lb/e/a/i;

    return-void
.end method
