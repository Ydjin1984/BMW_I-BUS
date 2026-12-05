.class public final enum Lc/a/a/a/c/g$a;
.super Ljava/lang/Enum;
.source "LimitLine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/a/a/a/c/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lc/a/a/a/c/g$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum b:Lc/a/a/a/c/g$a;

.field public static final enum c:Lc/a/a/a/c/g$a;

.field public static final enum d:Lc/a/a/a/c/g$a;

.field public static final enum e:Lc/a/a/a/c/g$a;

.field private static final synthetic f:[Lc/a/a/a/c/g$a;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 1
    new-instance v0, Lc/a/a/a/c/g$a;

    const-string v1, "LEFT_TOP"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lc/a/a/a/c/g$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lc/a/a/a/c/g$a;->b:Lc/a/a/a/c/g$a;

    new-instance v1, Lc/a/a/a/c/g$a;

    const-string v3, "LEFT_BOTTOM"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lc/a/a/a/c/g$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lc/a/a/a/c/g$a;->c:Lc/a/a/a/c/g$a;

    new-instance v3, Lc/a/a/a/c/g$a;

    const-string v5, "RIGHT_TOP"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lc/a/a/a/c/g$a;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lc/a/a/a/c/g$a;->d:Lc/a/a/a/c/g$a;

    new-instance v5, Lc/a/a/a/c/g$a;

    const-string v7, "RIGHT_BOTTOM"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lc/a/a/a/c/g$a;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lc/a/a/a/c/g$a;->e:Lc/a/a/a/c/g$a;

    const/4 v7, 0x4

    new-array v7, v7, [Lc/a/a/a/c/g$a;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    .line 2
    sput-object v7, Lc/a/a/a/c/g$a;->f:[Lc/a/a/a/c/g$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lc/a/a/a/c/g$a;
    .locals 1

    .line 1
    const-class v0, Lc/a/a/a/c/g$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lc/a/a/a/c/g$a;

    return-object p0
.end method

.method public static values()[Lc/a/a/a/c/g$a;
    .locals 1

    .line 1
    sget-object v0, Lc/a/a/a/c/g$a;->f:[Lc/a/a/a/c/g$a;

    invoke-virtual {v0}, [Lc/a/a/a/c/g$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lc/a/a/a/c/g$a;

    return-object v0
.end method
