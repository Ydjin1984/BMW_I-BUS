.class public final enum Lcom/github/anastr/speedviewlib/e/d/a$c;
.super Ljava/lang/Enum;
.source "Note.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/github/anastr/speedviewlib/e/d/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/github/anastr/speedviewlib/e/d/a$c;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum b:Lcom/github/anastr/speedviewlib/e/d/a$c;

.field public static final enum c:Lcom/github/anastr/speedviewlib/e/d/a$c;

.field public static final enum d:Lcom/github/anastr/speedviewlib/e/d/a$c;

.field public static final enum e:Lcom/github/anastr/speedviewlib/e/d/a$c;

.field public static final enum f:Lcom/github/anastr/speedviewlib/e/d/a$c;

.field public static final enum g:Lcom/github/anastr/speedviewlib/e/d/a$c;

.field private static final synthetic h:[Lcom/github/anastr/speedviewlib/e/d/a$c;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x6

    new-array v0, v0, [Lcom/github/anastr/speedviewlib/e/d/a$c;

    new-instance v1, Lcom/github/anastr/speedviewlib/e/d/a$c;

    const-string v2, "TopIndicator"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/github/anastr/speedviewlib/e/d/a$c;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/github/anastr/speedviewlib/e/d/a$c;->b:Lcom/github/anastr/speedviewlib/e/d/a$c;

    aput-object v1, v0, v3

    new-instance v1, Lcom/github/anastr/speedviewlib/e/d/a$c;

    const-string v2, "CenterIndicator"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/github/anastr/speedviewlib/e/d/a$c;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/github/anastr/speedviewlib/e/d/a$c;->c:Lcom/github/anastr/speedviewlib/e/d/a$c;

    aput-object v1, v0, v3

    new-instance v1, Lcom/github/anastr/speedviewlib/e/d/a$c;

    const-string v2, "BottomIndicator"

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Lcom/github/anastr/speedviewlib/e/d/a$c;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/github/anastr/speedviewlib/e/d/a$c;->d:Lcom/github/anastr/speedviewlib/e/d/a$c;

    aput-object v1, v0, v3

    new-instance v1, Lcom/github/anastr/speedviewlib/e/d/a$c;

    const-string v2, "TopSpeedometer"

    const/4 v3, 0x3

    invoke-direct {v1, v2, v3}, Lcom/github/anastr/speedviewlib/e/d/a$c;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/github/anastr/speedviewlib/e/d/a$c;->e:Lcom/github/anastr/speedviewlib/e/d/a$c;

    aput-object v1, v0, v3

    new-instance v1, Lcom/github/anastr/speedviewlib/e/d/a$c;

    const-string v2, "CenterSpeedometer"

    const/4 v3, 0x4

    invoke-direct {v1, v2, v3}, Lcom/github/anastr/speedviewlib/e/d/a$c;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/github/anastr/speedviewlib/e/d/a$c;->f:Lcom/github/anastr/speedviewlib/e/d/a$c;

    aput-object v1, v0, v3

    new-instance v1, Lcom/github/anastr/speedviewlib/e/d/a$c;

    const-string v2, "QuarterSpeedometer"

    const/4 v3, 0x5

    invoke-direct {v1, v2, v3}, Lcom/github/anastr/speedviewlib/e/d/a$c;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/github/anastr/speedviewlib/e/d/a$c;->g:Lcom/github/anastr/speedviewlib/e/d/a$c;

    aput-object v1, v0, v3

    sput-object v0, Lcom/github/anastr/speedviewlib/e/d/a$c;->h:[Lcom/github/anastr/speedviewlib/e/d/a$c;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/github/anastr/speedviewlib/e/d/a$c;
    .locals 1

    const-class v0, Lcom/github/anastr/speedviewlib/e/d/a$c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/github/anastr/speedviewlib/e/d/a$c;

    return-object p0
.end method

.method public static values()[Lcom/github/anastr/speedviewlib/e/d/a$c;
    .locals 1

    sget-object v0, Lcom/github/anastr/speedviewlib/e/d/a$c;->h:[Lcom/github/anastr/speedviewlib/e/d/a$c;

    invoke-virtual {v0}, [Lcom/github/anastr/speedviewlib/e/d/a$c;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/github/anastr/speedviewlib/e/d/a$c;

    return-object v0
.end method
