.class public final Lorg/acra/config/j$c;
.super Le/u/b;
.source "Delegates.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/acra/config/j;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Le/u/b<",
        "Ljava/lang/Class<",
        "+",
        "Landroid/app/Activity;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic b:Lorg/acra/config/j;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Lorg/acra/config/j;)V
    .locals 0

    iput-object p2, p0, Lorg/acra/config/j$c;->b:Lorg/acra/config/j;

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
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;)V"
        }
    .end annotation

    const-string v0, "property"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    check-cast p3, Ljava/lang/Class;

    check-cast p2, Ljava/lang/Class;

    .line 2
    iget-object p1, p0, Lorg/acra/config/j$c;->b:Lorg/acra/config/j;

    invoke-static {p1}, Lorg/acra/config/j;->a(Lorg/acra/config/j;)I

    move-result p2

    and-int/lit8 p2, p2, -0x3

    invoke-static {p1, p2}, Lorg/acra/config/j;->b(Lorg/acra/config/j;I)V

    return-void
.end method
