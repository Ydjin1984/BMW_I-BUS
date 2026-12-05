.class public Lcom/e39/ak/e39ibus/app/b1/e;
.super Ljava/lang/Object;
.source "CodingItem.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/e39/ak/e39ibus/app/b1/e$a;
    }
.end annotation


# instance fields
.field a:I

.field b:Ljava/lang/String;

.field c:I

.field d:Ljava/lang/String;

.field e:Ljava/lang/String;

.field f:Ljava/lang/String;

.field g:Ljava/lang/String;

.field h:Ljava/lang/String;

.field public i:Ljava/lang/String;

.field j:Ljava/lang/String;

.field public k:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/e39/ak/e39ibus/app/b1/e$a;",
            ">;"
        }
    .end annotation
.end field

.field l:Lcom/e39/ak/e39ibus/app/b1/e$a;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "X"

    .line 2
    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/e;->j:Ljava/lang/String;

    .line 3
    new-instance v0, Lcom/e39/ak/e39ibus/app/b1/e$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/b1/e$a;-><init>(Lcom/e39/ak/e39ibus/app/b1/e;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    .line 4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/e;->k:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method a()V
    .locals 1

    .line 1
    new-instance v0, Lcom/e39/ak/e39ibus/app/b1/e$a;

    invoke-direct {v0, p0}, Lcom/e39/ak/e39ibus/app/b1/e$a;-><init>(Lcom/e39/ak/e39ibus/app/b1/e;)V

    iput-object v0, p0, Lcom/e39/ak/e39ibus/app/b1/e;->l:Lcom/e39/ak/e39ibus/app/b1/e$a;

    return-void
.end method
