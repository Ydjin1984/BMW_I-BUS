.class public final enum Lcom/github/anastr/speedviewlib/e/d/a$a;
.super Ljava/lang/Enum;
.source "Note.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/github/anastr/speedviewlib/e/d/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/github/anastr/speedviewlib/e/d/a$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum b:Lcom/github/anastr/speedviewlib/e/d/a$a;

.field public static final enum c:Lcom/github/anastr/speedviewlib/e/d/a$a;

.field public static final enum d:Lcom/github/anastr/speedviewlib/e/d/a$a;

.field public static final enum e:Lcom/github/anastr/speedviewlib/e/d/a$a;

.field private static final synthetic f:[Lcom/github/anastr/speedviewlib/e/d/a$a;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/github/anastr/speedviewlib/e/d/a$a;

    new-instance v1, Lcom/github/anastr/speedviewlib/e/d/a$a;

    const-string v2, "Left"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/github/anastr/speedviewlib/e/d/a$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/github/anastr/speedviewlib/e/d/a$a;->b:Lcom/github/anastr/speedviewlib/e/d/a$a;

    aput-object v1, v0, v3

    new-instance v1, Lcom/github/anastr/speedviewlib/e/d/a$a;

    const-string v2, "Top"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/github/anastr/speedviewlib/e/d/a$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/github/anastr/speedviewlib/e/d/a$a;->c:Lcom/github/anastr/speedviewlib/e/d/a$a;

    aput-object v1, v0, v3

    new-instance v1, Lcom/github/anastr/speedviewlib/e/d/a$a;

    const-string v2, "Right"

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Lcom/github/anastr/speedviewlib/e/d/a$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/github/anastr/speedviewlib/e/d/a$a;->d:Lcom/github/anastr/speedviewlib/e/d/a$a;

    aput-object v1, v0, v3

    new-instance v1, Lcom/github/anastr/speedviewlib/e/d/a$a;

    const-string v2, "Bottom"

    const/4 v3, 0x3

    invoke-direct {v1, v2, v3}, Lcom/github/anastr/speedviewlib/e/d/a$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/github/anastr/speedviewlib/e/d/a$a;->e:Lcom/github/anastr/speedviewlib/e/d/a$a;

    aput-object v1, v0, v3

    sput-object v0, Lcom/github/anastr/speedviewlib/e/d/a$a;->f:[Lcom/github/anastr/speedviewlib/e/d/a$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/github/anastr/speedviewlib/e/d/a$a;
    .locals 1

    const-class v0, Lcom/github/anastr/speedviewlib/e/d/a$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/github/anastr/speedviewlib/e/d/a$a;

    return-object p0
.end method

.method public static values()[Lcom/github/anastr/speedviewlib/e/d/a$a;
    .locals 1

    sget-object v0, Lcom/github/anastr/speedviewlib/e/d/a$a;->f:[Lcom/github/anastr/speedviewlib/e/d/a$a;

    invoke-virtual {v0}, [Lcom/github/anastr/speedviewlib/e/d/a$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/github/anastr/speedviewlib/e/d/a$a;

    return-object v0
.end method
