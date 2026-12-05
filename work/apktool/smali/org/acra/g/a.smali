.class public final Lorg/acra/g/a;
.super Ljava/lang/Object;
.source "SharedPreferencesFactory.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/acra/g/a$a;
    }
.end annotation


# static fields
.field public static final a:Lorg/acra/g/a$a;


# instance fields
.field private final b:Landroid/content/Context;

.field private final c:Lorg/acra/config/f;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lorg/acra/g/a$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/acra/g/a$a;-><init>(Le/t/d/g;)V

    sput-object v0, Lorg/acra/g/a;->a:Lorg/acra/g/a$a;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lorg/acra/config/f;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "config"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/acra/g/a;->b:Landroid/content/Context;

    iput-object p2, p0, Lorg/acra/g/a;->c:Lorg/acra/config/f;

    return-void
.end method


# virtual methods
.method public final a()Landroid/content/SharedPreferences;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/g/a;->c:Lorg/acra/config/f;

    invoke-virtual {v0}, Lorg/acra/config/f;->C()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-static {v1, v0}, Le/t/d/i;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2
    iget-object v0, p0, Lorg/acra/g/a;->b:Landroid/content/Context;

    iget-object v1, p0, Lorg/acra/g/a;->c:Lorg/acra/config/f;

    invoke-virtual {v1}, Lorg/acra/config/f;->C()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "{\n            context.ge\u2026t.MODE_PRIVATE)\n        }"

    .line 3
    invoke-static {v0, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    .line 4
    :cond_0
    iget-object v0, p0, Lorg/acra/g/a;->b:Landroid/content/Context;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "{\n            @Suppress(\u2026rences(context)\n        }"

    .line 5
    invoke-static {v0, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    return-object v0
.end method
