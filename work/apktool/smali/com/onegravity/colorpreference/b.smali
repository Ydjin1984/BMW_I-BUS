.class public final enum Lcom/onegravity/colorpreference/b;
.super Ljava/lang/Enum;
.source "ColorShape.java"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/onegravity/colorpreference/b;",
        ">;",
        "Ljava/io/Serializable;"
    }
.end annotation


# static fields
.field public static final enum b:Lcom/onegravity/colorpreference/b;

.field public static final enum c:Lcom/onegravity/colorpreference/b;

.field private static final synthetic d:[Lcom/onegravity/colorpreference/b;


# instance fields
.field private final e:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 1
    new-instance v0, Lcom/onegravity/colorpreference/b;

    const-string v1, "CIRCLE"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/onegravity/colorpreference/b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/onegravity/colorpreference/b;->b:Lcom/onegravity/colorpreference/b;

    new-instance v1, Lcom/onegravity/colorpreference/b;

    const-string v4, "SQUARE"

    const/4 v5, 0x2

    invoke-direct {v1, v4, v3, v5}, Lcom/onegravity/colorpreference/b;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/onegravity/colorpreference/b;->c:Lcom/onegravity/colorpreference/b;

    new-array v4, v5, [Lcom/onegravity/colorpreference/b;

    aput-object v0, v4, v2

    aput-object v1, v4, v3

    .line 2
    sput-object v4, Lcom/onegravity/colorpreference/b;->d:[Lcom/onegravity/colorpreference/b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    iput p3, p0, Lcom/onegravity/colorpreference/b;->e:I

    return-void
.end method

.method public static a(I)Lcom/onegravity/colorpreference/b;
    .locals 1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    .line 1
    sget-object p0, Lcom/onegravity/colorpreference/b;->b:Lcom/onegravity/colorpreference/b;

    return-object p0

    .line 2
    :cond_0
    sget-object p0, Lcom/onegravity/colorpreference/b;->c:Lcom/onegravity/colorpreference/b;

    return-object p0

    .line 3
    :cond_1
    sget-object p0, Lcom/onegravity/colorpreference/b;->b:Lcom/onegravity/colorpreference/b;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/onegravity/colorpreference/b;
    .locals 1

    .line 1
    const-class v0, Lcom/onegravity/colorpreference/b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/onegravity/colorpreference/b;

    return-object p0
.end method

.method public static values()[Lcom/onegravity/colorpreference/b;
    .locals 1

    .line 1
    sget-object v0, Lcom/onegravity/colorpreference/b;->d:[Lcom/onegravity/colorpreference/b;

    invoke-virtual {v0}, [Lcom/onegravity/colorpreference/b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/onegravity/colorpreference/b;

    return-object v0
.end method
