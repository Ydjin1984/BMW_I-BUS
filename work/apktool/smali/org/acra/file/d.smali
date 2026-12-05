.class public final Lorg/acra/file/d;
.super Ljava/lang/Object;
.source "ReportLocator.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/acra/file/d$a;
    }
.end annotation


# static fields
.field public static final a:Lorg/acra/file/d$a;


# instance fields
.field private final b:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lorg/acra/file/d$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/acra/file/d$a;-><init>(Le/t/d/g;)V

    sput-object v0, Lorg/acra/file/d;->a:Lorg/acra/file/d$a;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/acra/file/d;->b:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final a()Ljava/io/File;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/file/d;->b:Landroid/content/Context;

    const-string v1, "ACRA-approved"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v0

    const-string v1, "context.getDir(APPROVED_\u2026ME, Context.MODE_PRIVATE)"

    invoke-static {v0, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public final b()[Ljava/io/File;
    .locals 3

    .line 1
    invoke-virtual {p0}, Lorg/acra/file/d;->a()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2
    new-instance v2, Lorg/acra/file/d$b;

    invoke-direct {v2}, Lorg/acra/file/d$b;-><init>()V

    invoke-static {v0, v2}, Le/p/b;->h([Ljava/lang/Object;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    new-array v2, v1, [Ljava/io/File;

    .line 3
    invoke-interface {v0, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type kotlin.Array<T of kotlin.collections.ArraysKt__ArraysJVMKt.toTypedArray>"

    invoke-static {v0, v2}, Le/t/d/i;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    check-cast v0, [Ljava/io/File;

    if-nez v0, :cond_1

    :cond_0
    new-array v0, v1, [Ljava/io/File;

    :cond_1
    return-object v0
.end method

.method public final c()Ljava/io/File;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/file/d;->b:Landroid/content/Context;

    const-string v1, "ACRA-unapproved"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v0

    const-string v1, "context.getDir(UNAPPROVE\u2026ME, Context.MODE_PRIVATE)"

    invoke-static {v0, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public final d()[Ljava/io/File;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/acra/file/d;->c()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/io/File;

    :cond_0
    return-object v0
.end method
