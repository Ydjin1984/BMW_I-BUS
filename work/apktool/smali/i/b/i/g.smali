.class public final enum Li/b/i/g;
.super Ljava/lang/Enum;
.source "KeyPersuasion.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Li/b/i/g;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum b:Li/b/i/g;

.field public static final enum c:Li/b/i/g;

.field public static final enum d:Li/b/i/g;

.field private static final synthetic e:[Li/b/i/g;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    new-instance v0, Li/b/i/g;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Li/b/i/g;-><init>(Ljava/lang/String;I)V

    sput-object v0, Li/b/i/g;->b:Li/b/i/g;

    new-instance v1, Li/b/i/g;

    const-string v3, "SYMMETRIC"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Li/b/i/g;-><init>(Ljava/lang/String;I)V

    sput-object v1, Li/b/i/g;->c:Li/b/i/g;

    new-instance v3, Li/b/i/g;

    const-string v5, "ASYMMETRIC"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Li/b/i/g;-><init>(Ljava/lang/String;I)V

    sput-object v3, Li/b/i/g;->d:Li/b/i/g;

    const/4 v5, 0x3

    new-array v5, v5, [Li/b/i/g;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    .line 2
    sput-object v5, Li/b/i/g;->e:[Li/b/i/g;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Li/b/i/g;
    .locals 1

    .line 1
    const-class v0, Li/b/i/g;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Li/b/i/g;

    return-object p0
.end method

.method public static values()[Li/b/i/g;
    .locals 1

    .line 1
    sget-object v0, Li/b/i/g;->e:[Li/b/i/g;

    invoke-virtual {v0}, [Li/b/i/g;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Li/b/i/g;

    return-object v0
.end method
