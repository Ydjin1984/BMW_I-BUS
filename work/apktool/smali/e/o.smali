.class public final Le/o;
.super Ljava/lang/Object;
.source "Unit.kt"


# static fields
.field public static final a:Le/o;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Le/o;

    invoke-direct {v0}, Le/o;-><init>()V

    sput-object v0, Le/o;->a:Le/o;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    const-string v0, "kotlin.Unit"

    return-object v0
.end method
