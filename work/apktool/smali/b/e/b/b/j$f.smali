.class final enum Lb/e/b/b/j$f;
.super Ljava/lang/Enum;
.source "MotionLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lb/e/b/b/j;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "f"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lb/e/b/b/j$f;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum b:Lb/e/b/b/j$f;

.field public static final enum c:Lb/e/b/b/j$f;

.field public static final enum d:Lb/e/b/b/j$f;

.field public static final enum e:Lb/e/b/b/j$f;

.field private static final synthetic f:[Lb/e/b/b/j$f;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lb/e/b/b/j$f;

    const-string v1, "UNDEFINED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lb/e/b/b/j$f;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lb/e/b/b/j$f;->b:Lb/e/b/b/j$f;

    .line 2
    new-instance v0, Lb/e/b/b/j$f;

    const-string v1, "SETUP"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lb/e/b/b/j$f;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lb/e/b/b/j$f;->c:Lb/e/b/b/j$f;

    .line 3
    new-instance v0, Lb/e/b/b/j$f;

    const-string v1, "MOVING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lb/e/b/b/j$f;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lb/e/b/b/j$f;->d:Lb/e/b/b/j$f;

    .line 4
    new-instance v0, Lb/e/b/b/j$f;

    const-string v1, "FINISHED"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lb/e/b/b/j$f;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lb/e/b/b/j$f;->e:Lb/e/b/b/j$f;

    .line 5
    invoke-static {}, Lb/e/b/b/j$f;->a()[Lb/e/b/b/j$f;

    move-result-object v0

    sput-object v0, Lb/e/b/b/j$f;->f:[Lb/e/b/b/j$f;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method private static synthetic a()[Lb/e/b/b/j$f;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lb/e/b/b/j$f;

    .line 1
    sget-object v1, Lb/e/b/b/j$f;->b:Lb/e/b/b/j$f;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lb/e/b/b/j$f;->c:Lb/e/b/b/j$f;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lb/e/b/b/j$f;->d:Lb/e/b/b/j$f;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lb/e/b/b/j$f;->e:Lb/e/b/b/j$f;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lb/e/b/b/j$f;
    .locals 1

    .line 1
    const-class v0, Lb/e/b/b/j$f;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lb/e/b/b/j$f;

    return-object p0
.end method

.method public static values()[Lb/e/b/b/j$f;
    .locals 1

    .line 1
    sget-object v0, Lb/e/b/b/j$f;->f:[Lb/e/b/b/j$f;

    invoke-virtual {v0}, [Lb/e/b/b/j$f;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lb/e/b/b/j$f;

    return-object v0
.end method
