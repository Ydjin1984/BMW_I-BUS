.class public final enum Lorg/acra/security/TLS;
.super Ljava/lang/Enum;
.source "TLS.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/acra/security/TLS;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/acra/security/TLS;

.field public static final enum V1:Lorg/acra/security/TLS;

.field public static final enum V1_1:Lorg/acra/security/TLS;

.field public static final enum V1_2:Lorg/acra/security/TLS;

.field public static final enum V1_3:Lorg/acra/security/TLS;


# instance fields
.field private final id:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lorg/acra/security/TLS;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Lorg/acra/security/TLS;

    sget-object v1, Lorg/acra/security/TLS;->V1:Lorg/acra/security/TLS;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lorg/acra/security/TLS;->V1_1:Lorg/acra/security/TLS;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lorg/acra/security/TLS;->V1_2:Lorg/acra/security/TLS;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lorg/acra/security/TLS;->V1_3:Lorg/acra/security/TLS;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Lorg/acra/security/TLS;

    const-string v1, "V1"

    const/4 v2, 0x0

    const-string v3, "TLSv1"

    invoke-direct {v0, v1, v2, v3}, Lorg/acra/security/TLS;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/acra/security/TLS;->V1:Lorg/acra/security/TLS;

    new-instance v0, Lorg/acra/security/TLS;

    const-string v1, "V1_1"

    const/4 v2, 0x1

    const-string v3, "TLSv1.1"

    invoke-direct {v0, v1, v2, v3}, Lorg/acra/security/TLS;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/acra/security/TLS;->V1_1:Lorg/acra/security/TLS;

    new-instance v0, Lorg/acra/security/TLS;

    const-string v1, "V1_2"

    const/4 v2, 0x2

    const-string v3, "TLSv1.2"

    invoke-direct {v0, v1, v2, v3}, Lorg/acra/security/TLS;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/acra/security/TLS;->V1_2:Lorg/acra/security/TLS;

    new-instance v0, Lorg/acra/security/TLS;

    const-string v1, "V1_3"

    const/4 v2, 0x3

    const-string v3, "TLSv1.3"

    invoke-direct {v0, v1, v2, v3}, Lorg/acra/security/TLS;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lorg/acra/security/TLS;->V1_3:Lorg/acra/security/TLS;

    invoke-static {}, Lorg/acra/security/TLS;->$values()[Lorg/acra/security/TLS;

    move-result-object v0

    sput-object v0, Lorg/acra/security/TLS;->$VALUES:[Lorg/acra/security/TLS;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lorg/acra/security/TLS;->id:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/acra/security/TLS;
    .locals 1

    const-class v0, Lorg/acra/security/TLS;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/acra/security/TLS;

    return-object p0
.end method

.method public static values()[Lorg/acra/security/TLS;
    .locals 1

    sget-object v0, Lorg/acra/security/TLS;->$VALUES:[Lorg/acra/security/TLS;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/acra/security/TLS;

    return-object v0
.end method


# virtual methods
.method public final getId()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lorg/acra/security/TLS;->id:Ljava/lang/String;

    return-object v0
.end method
