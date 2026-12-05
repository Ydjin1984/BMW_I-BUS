.class public final Le/x/i;
.super Ljava/lang/Object;
.source "Sequences.kt"

# interfaces
.implements Le/x/b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Le/x/b<",
        "TR;>;"
    }
.end annotation


# instance fields
.field private final a:Le/x/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Le/x/b<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final b:Le/t/c/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Le/t/c/l<",
            "TT;TR;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Le/x/b;Le/t/c/l;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Le/x/b<",
            "+TT;>;",
            "Le/t/c/l<",
            "-TT;+TR;>;)V"
        }
    .end annotation

    const-string v0, "sequence"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transformer"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Le/x/i;->a:Le/x/b;

    iput-object p2, p0, Le/x/i;->b:Le/t/c/l;

    return-void
.end method

.method public static final synthetic a(Le/x/i;)Le/x/b;
    .locals 0

    .line 1
    iget-object p0, p0, Le/x/i;->a:Le/x/b;

    return-object p0
.end method

.method public static final synthetic b(Le/x/i;)Le/t/c/l;
    .locals 0

    .line 1
    iget-object p0, p0, Le/x/i;->b:Le/t/c/l;

    return-object p0
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TR;>;"
        }
    .end annotation

    .line 1
    new-instance v0, Le/x/i$a;

    invoke-direct {v0, p0}, Le/x/i$a;-><init>(Le/x/i;)V

    return-object v0
.end method
