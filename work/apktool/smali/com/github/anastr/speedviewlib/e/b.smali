.class public final enum Lcom/github/anastr/speedviewlib/e/b;
.super Ljava/lang/Enum;
.source "Style.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/github/anastr/speedviewlib/e/b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum b:Lcom/github/anastr/speedviewlib/e/b;

.field public static final enum c:Lcom/github/anastr/speedviewlib/e/b;

.field public static final enum d:Lcom/github/anastr/speedviewlib/e/b;

.field private static final synthetic e:[Lcom/github/anastr/speedviewlib/e/b;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/github/anastr/speedviewlib/e/b;

    new-instance v1, Lcom/github/anastr/speedviewlib/e/b;

    const-string v2, "ROUND"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/github/anastr/speedviewlib/e/b;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/github/anastr/speedviewlib/e/b;->b:Lcom/github/anastr/speedviewlib/e/b;

    aput-object v1, v0, v3

    new-instance v1, Lcom/github/anastr/speedviewlib/e/b;

    const-string v2, "BUTT"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/github/anastr/speedviewlib/e/b;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/github/anastr/speedviewlib/e/b;->c:Lcom/github/anastr/speedviewlib/e/b;

    aput-object v1, v0, v3

    new-instance v1, Lcom/github/anastr/speedviewlib/e/b;

    const-string v2, "SQUARE"

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Lcom/github/anastr/speedviewlib/e/b;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/github/anastr/speedviewlib/e/b;->d:Lcom/github/anastr/speedviewlib/e/b;

    aput-object v1, v0, v3

    sput-object v0, Lcom/github/anastr/speedviewlib/e/b;->e:[Lcom/github/anastr/speedviewlib/e/b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/github/anastr/speedviewlib/e/b;
    .locals 1

    const-class v0, Lcom/github/anastr/speedviewlib/e/b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/github/anastr/speedviewlib/e/b;

    return-object p0
.end method

.method public static values()[Lcom/github/anastr/speedviewlib/e/b;
    .locals 1

    sget-object v0, Lcom/github/anastr/speedviewlib/e/b;->e:[Lcom/github/anastr/speedviewlib/e/b;

    invoke-virtual {v0}, [Lcom/github/anastr/speedviewlib/e/b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/github/anastr/speedviewlib/e/b;

    return-object v0
.end method
