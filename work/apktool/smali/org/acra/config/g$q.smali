.class public final Lorg/acra/config/g$q;
.super Le/u/b;
.source "Delegates.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/acra/config/g;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Le/u/b<",
        "Lorg/acra/data/StringFormat;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic b:Lorg/acra/config/g;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Lorg/acra/config/g;)V
    .locals 0

    iput-object p2, p0, Lorg/acra/config/g$q;->b:Lorg/acra/config/g;

    .line 1
    invoke-direct {p0, p1}, Le/u/b;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected c(Le/w/f;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Le/w/f<",
            "*>;",
            "Lorg/acra/data/StringFormat;",
            "Lorg/acra/data/StringFormat;",
            ")V"
        }
    .end annotation

    const-string v0, "property"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    check-cast p3, Lorg/acra/data/StringFormat;

    check-cast p2, Lorg/acra/data/StringFormat;

    .line 2
    iget-object p1, p0, Lorg/acra/config/g$q;->b:Lorg/acra/config/g;

    invoke-static {p1}, Lorg/acra/config/g;->a(Lorg/acra/config/g;)I

    move-result p2

    const p3, -0x1000001

    and-int/2addr p2, p3

    invoke-static {p1, p2}, Lorg/acra/config/g;->b(Lorg/acra/config/g;I)V

    return-void
.end method
