.class public Lcom/e39/ak/e39ibus/app/b1/a;
.super Ljava/lang/Object;
.source "CodingBlock.java"


# instance fields
.field a:I

.field b:I

.field public c:Ljava/lang/String;

.field public d:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/e39/ak/e39ibus/app/b1/e;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/a;->c:Ljava/lang/String;

    .line 3
    iput p2, p0, Lcom/e39/ak/e39ibus/app/b1/a;->b:I

    .line 4
    iput p3, p0, Lcom/e39/ak/e39ibus/app/b1/a;->a:I

    .line 5
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/b1/a;->d:Ljava/util/ArrayList;

    return-void
.end method
