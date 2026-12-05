.class public final synthetic Lc/b/c/b/c;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic a:Lc/b/c/b/f$a;


# direct methods
.method public synthetic constructor <init>(Lc/b/c/b/f$a;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc/b/c/b/c;->a:Lc/b/c/b/f$a;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lc/b/c/b/c;->a:Lc/b/c/b/f$a;

    check-cast p1, Ljava/util/Map$Entry;

    invoke-virtual {v0, p1}, Lc/b/c/b/f$a;->g(Ljava/util/Map$Entry;)Ljava/util/Map$Entry;

    move-result-object p1

    return-object p1
.end method
