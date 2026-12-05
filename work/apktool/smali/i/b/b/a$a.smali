.class final Li/b/b/a$a;
.super Ljava/lang/Object;
.source "JsonUtil.java"

# interfaces
.implements Li/b/b/b/a/f/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Li/b/b/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/util/List;
    .locals 1

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public b()Ljava/util/Map;
    .locals 1

    .line 1
    new-instance v0, Li/b/b/a$b;

    invoke-direct {v0}, Li/b/b/a$b;-><init>()V

    return-object v0
.end method
