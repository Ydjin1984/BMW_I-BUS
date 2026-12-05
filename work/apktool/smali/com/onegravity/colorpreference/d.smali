.class public final enum Lcom/onegravity/colorpreference/d;
.super Ljava/lang/Enum;
.source "PreviewSize.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/onegravity/colorpreference/d;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum b:Lcom/onegravity/colorpreference/d;

.field public static final enum c:Lcom/onegravity/colorpreference/d;

.field private static final synthetic d:[Lcom/onegravity/colorpreference/d;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    new-instance v0, Lcom/onegravity/colorpreference/d;

    const-string v1, "NORMAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/onegravity/colorpreference/d;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/onegravity/colorpreference/d;->b:Lcom/onegravity/colorpreference/d;

    new-instance v1, Lcom/onegravity/colorpreference/d;

    const-string v3, "LARGE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/onegravity/colorpreference/d;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/onegravity/colorpreference/d;->c:Lcom/onegravity/colorpreference/d;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/onegravity/colorpreference/d;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    .line 2
    sput-object v3, Lcom/onegravity/colorpreference/d;->d:[Lcom/onegravity/colorpreference/d;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static a(I)Lcom/onegravity/colorpreference/d;
    .locals 1

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    .line 1
    sget-object p0, Lcom/onegravity/colorpreference/d;->c:Lcom/onegravity/colorpreference/d;

    return-object p0

    .line 2
    :cond_0
    sget-object p0, Lcom/onegravity/colorpreference/d;->b:Lcom/onegravity/colorpreference/d;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/onegravity/colorpreference/d;
    .locals 1

    .line 1
    const-class v0, Lcom/onegravity/colorpreference/d;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/onegravity/colorpreference/d;

    return-object p0
.end method

.method public static values()[Lcom/onegravity/colorpreference/d;
    .locals 1

    .line 1
    sget-object v0, Lcom/onegravity/colorpreference/d;->d:[Lcom/onegravity/colorpreference/d;

    invoke-virtual {v0}, [Lcom/onegravity/colorpreference/d;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/onegravity/colorpreference/d;

    return-object v0
.end method
