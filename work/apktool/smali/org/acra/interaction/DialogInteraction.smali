.class public Lorg/acra/interaction/DialogInteraction;
.super Lorg/acra/plugins/HasConfigPlugin;
.source "DialogInteraction.kt"

# interfaces
.implements Lorg/acra/interaction/ReportInteraction;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/acra/interaction/DialogInteraction$a;
    }
.end annotation


# static fields
.field public static final Companion:Lorg/acra/interaction/DialogInteraction$a;

.field public static final EXTRA_REPORT_CONFIG:Ljava/lang/String; = "REPORT_CONFIG"

.field public static final EXTRA_REPORT_FILE:Ljava/lang/String; = "REPORT_FILE"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lorg/acra/interaction/DialogInteraction$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/acra/interaction/DialogInteraction$a;-><init>(Le/t/d/g;)V

    sput-object v0, Lorg/acra/interaction/DialogInteraction;->Companion:Lorg/acra/interaction/DialogInteraction$a;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    const-class v0, Lorg/acra/config/i;

    invoke-direct {p0, v0}, Lorg/acra/plugins/HasConfigPlugin;-><init>(Ljava/lang/Class;)V

    return-void
.end method

.method private createCrashReportDialogIntent(Landroid/content/Context;Lorg/acra/config/f;Ljava/io/File;)Landroid/content/Intent;
    .locals 4

    .line 1
    sget-boolean v0, Lorg/acra/a;->b:Z

    if-eqz v0, :cond_0

    sget-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v1, Lorg/acra/a;->c:Ljava/lang/String;

    .line 2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Creating DialogIntent for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    :cond_0
    new-instance v0, Landroid/content/Intent;

    .line 4
    const-class v1, Lorg/acra/config/i;

    invoke-static {p2, v1}, Lorg/acra/config/b;->b(Lorg/acra/config/f;Ljava/lang/Class;)Lorg/acra/config/c;

    move-result-object v1

    check-cast v1, Lorg/acra/config/i;

    .line 5
    invoke-virtual {v1}, Lorg/acra/config/i;->g()Ljava/lang/Class;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p1, "REPORT_FILE"

    .line 6
    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    const-string p1, "REPORT_CONFIG"

    .line 7
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    return-object v0
.end method


# virtual methods
.method public performInteraction(Landroid/content/Context;Lorg/acra/config/f;Ljava/io/File;)Z
    .locals 5

    const-string v0, "context"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "config"

    invoke-static {p2, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reportFile"

    invoke-static {p3, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v0, Lorg/acra/g/a;

    invoke-direct {v0, p1, p2}, Lorg/acra/g/a;-><init>(Landroid/content/Context;Lorg/acra/config/f;)V

    invoke-virtual {v0}, Lorg/acra/g/a;->a()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "acra.alwaysaccept"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 2
    :cond_0
    sget-boolean v0, Lorg/acra/a;->b:Z

    if-eqz v0, :cond_1

    sget-object v0, Lorg/acra/a;->d:Lorg/acra/f/a;

    sget-object v1, Lorg/acra/a;->c:Ljava/lang/String;

    .line 3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Creating CrashReportDialog for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v1, v3}, Lorg/acra/f/a;->g(Ljava/lang/String;Ljava/lang/String;)I

    .line 4
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lorg/acra/interaction/DialogInteraction;->createCrashReportDialogIntent(Landroid/content/Context;Lorg/acra/config/f;Ljava/io/File;)Landroid/content/Intent;

    move-result-object p2

    const/high16 p3, 0x10000000

    .line 5
    invoke-virtual {p2, p3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 6
    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return v2
.end method
