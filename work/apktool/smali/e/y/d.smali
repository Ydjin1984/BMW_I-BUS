.class final Le/y/d;
.super Ljava/lang/Object;
.source "Strings.kt"

# interfaces
.implements Le/x/b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Le/x/b<",
        "Le/v/c;",
        ">;"
    }
.end annotation


# instance fields
.field private final a:Ljava/lang/CharSequence;

.field private final b:I

.field private final c:I

.field private final d:Le/t/c/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Le/t/c/p<",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/Integer;",
            "Le/i<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/CharSequence;IILe/t/c/p;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "II",
            "Le/t/c/p<",
            "-",
            "Ljava/lang/CharSequence;",
            "-",
            "Ljava/lang/Integer;",
            "Le/i<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;>;)V"
        }
    .end annotation

    const-string v0, "input"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "getNextMatch"

    invoke-static {p4, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Le/y/d;->a:Ljava/lang/CharSequence;

    .line 3
    iput p2, p0, Le/y/d;->b:I

    .line 4
    iput p3, p0, Le/y/d;->c:I

    .line 5
    iput-object p4, p0, Le/y/d;->d:Le/t/c/p;

    return-void
.end method

.method public static final synthetic a(Le/y/d;)Le/t/c/p;
    .locals 0

    .line 1
    iget-object p0, p0, Le/y/d;->d:Le/t/c/p;

    return-object p0
.end method

.method public static final synthetic b(Le/y/d;)Ljava/lang/CharSequence;
    .locals 0

    .line 1
    iget-object p0, p0, Le/y/d;->a:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public static final synthetic c(Le/y/d;)I
    .locals 0

    .line 1
    iget p0, p0, Le/y/d;->c:I

    return p0
.end method

.method public static final synthetic d(Le/y/d;)I
    .locals 0

    .line 1
    iget p0, p0, Le/y/d;->b:I

    return p0
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Le/v/c;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Le/y/d$a;

    invoke-direct {v0, p0}, Le/y/d$a;-><init>(Le/y/d;)V

    return-object v0
.end method
