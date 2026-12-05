.class public final Lorg/acra/config/l$i;
.super Le/u/b;
.source "Delegates.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/acra/config/l;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Le/u/b<",
        "Lorg/acra/sender/HttpSender$Method;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic b:Lorg/acra/config/l;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Lorg/acra/config/l;)V
    .locals 0

    iput-object p2, p0, Lorg/acra/config/l$i;->b:Lorg/acra/config/l;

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
            "Lorg/acra/sender/HttpSender$Method;",
            "Lorg/acra/sender/HttpSender$Method;",
            ")V"
        }
    .end annotation

    const-string v0, "property"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    check-cast p3, Lorg/acra/sender/HttpSender$Method;

    check-cast p2, Lorg/acra/sender/HttpSender$Method;

    .line 2
    iget-object p1, p0, Lorg/acra/config/l$i;->b:Lorg/acra/config/l;

    invoke-static {p1}, Lorg/acra/config/l;->a(Lorg/acra/config/l;)I

    move-result p2

    and-int/lit8 p2, p2, -0x11

    invoke-static {p1, p2}, Lorg/acra/config/l;->b(Lorg/acra/config/l;I)V

    return-void
.end method
