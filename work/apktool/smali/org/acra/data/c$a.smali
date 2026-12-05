.class public final Lorg/acra/data/c$a;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/acra/data/c;-><init>(Landroid/content/Context;Lorg/acra/config/f;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# instance fields
.field final synthetic a:Lorg/acra/data/c;


# direct methods
.method public constructor <init>(Lorg/acra/data/c;)V
    .locals 0

    iput-object p1, p0, Lorg/acra/data/c$a;->a:Lorg/acra/data/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 1
    check-cast p1, Lorg/acra/collector/Collector;

    .line 2
    iget-object v0, p0, Lorg/acra/data/c$a;->a:Lorg/acra/data/c;

    invoke-static {v0, p1}, Lorg/acra/data/c;->a(Lorg/acra/data/c;Lorg/acra/collector/Collector;)Lorg/acra/collector/Collector$Order;

    move-result-object p1

    check-cast p2, Lorg/acra/collector/Collector;

    iget-object v0, p0, Lorg/acra/data/c$a;->a:Lorg/acra/data/c;

    invoke-static {v0, p2}, Lorg/acra/data/c;->a(Lorg/acra/data/c;Lorg/acra/collector/Collector;)Lorg/acra/collector/Collector$Order;

    move-result-object p2

    invoke-static {p1, p2}, Le/q/a;->a(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method
