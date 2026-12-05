.class public final enum Li/b/e/b$b;
.super Ljava/lang/Enum;
.source "JsonWebKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Li/b/e/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Li/b/e/b$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum b:Li/b/e/b$b;

.field public static final enum c:Li/b/e/b$b;

.field public static final enum d:Li/b/e/b$b;

.field private static final synthetic e:[Li/b/e/b$b;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    new-instance v0, Li/b/e/b$b;

    const-string v1, "INCLUDE_PRIVATE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Li/b/e/b$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Li/b/e/b$b;->b:Li/b/e/b$b;

    new-instance v1, Li/b/e/b$b;

    const-string v3, "INCLUDE_SYMMETRIC"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Li/b/e/b$b;-><init>(Ljava/lang/String;I)V

    sput-object v1, Li/b/e/b$b;->c:Li/b/e/b$b;

    new-instance v3, Li/b/e/b$b;

    const-string v5, "PUBLIC_ONLY"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Li/b/e/b$b;-><init>(Ljava/lang/String;I)V

    sput-object v3, Li/b/e/b$b;->d:Li/b/e/b$b;

    const/4 v5, 0x3

    new-array v5, v5, [Li/b/e/b$b;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Li/b/e/b$b;->e:[Li/b/e/b$b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Li/b/e/b$b;
    .locals 1

    .line 1
    const-class v0, Li/b/e/b$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Li/b/e/b$b;

    return-object p0
.end method

.method public static values()[Li/b/e/b$b;
    .locals 1

    .line 1
    sget-object v0, Li/b/e/b$b;->e:[Li/b/e/b$b;

    invoke-virtual {v0}, [Li/b/e/b$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Li/b/e/b$b;

    return-object v0
.end method
