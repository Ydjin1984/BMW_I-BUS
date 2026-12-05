.class Lb/e/a/h$a;
.super Ljava/lang/Object;
.source "PriorityGoalRow.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lb/e/a/h;->F(Lb/e/a/i;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lb/e/a/i;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lb/e/a/h;


# direct methods
.method constructor <init>(Lb/e/a/h;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lb/e/a/h$a;->a:Lb/e/a/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lb/e/a/i;Lb/e/a/i;)I
    .locals 0

    .line 1
    iget p1, p1, Lb/e/a/i;->e:I

    iget p2, p2, Lb/e/a/i;->e:I

    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 1
    check-cast p1, Lb/e/a/i;

    check-cast p2, Lb/e/a/i;

    invoke-virtual {p0, p1, p2}, Lb/e/a/h$a;->a(Lb/e/a/i;Lb/e/a/i;)I

    move-result p1

    return p1
.end method
