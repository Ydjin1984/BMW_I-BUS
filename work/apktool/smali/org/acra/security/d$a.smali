.class final Lorg/acra/security/d$a;
.super Le/t/d/j;
.source "KeyStoreHelper.kt"

# interfaces
.implements Le/t/c/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/acra/security/d;->a(Landroid/content/Context;Lorg/acra/config/f;)Ljava/security/KeyStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Le/t/d/j;",
        "Le/t/c/a<",
        "Lorg/acra/security/c;",
        ">;"
    }
.end annotation


# static fields
.field public static final c:Lorg/acra/security/d$a;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lorg/acra/security/d$a;

    invoke-direct {v0}, Lorg/acra/security/d$a;-><init>()V

    sput-object v0, Lorg/acra/security/d$a;->c:Lorg/acra/security/d$a;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Le/t/d/j;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic a()Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lorg/acra/security/d$a;->g()Lorg/acra/security/c;

    move-result-object v0

    return-object v0
.end method

.method public final g()Lorg/acra/security/c;
    .locals 1

    .line 1
    new-instance v0, Lorg/acra/security/e;

    invoke-direct {v0}, Lorg/acra/security/e;-><init>()V

    return-object v0
.end method
