.class public final Lorg/acra/config/g;
.super Ljava/lang/Object;
.source "CoreConfigurationDsl.kt"


# annotations
.annotation build Lcom/faendir/kotlin/autodsl/DslInspect;
.end annotation


# static fields
.field static final synthetic a:[Le/w/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Le/w/f<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final A:Le/u/c;

.field private final B:Le/u/c;

.field private final C:Le/u/c;

.field private final D:Le/u/c;

.field private b:I

.field private final c:Le/u/c;

.field private final d:Le/u/c;

.field private final e:Le/u/c;

.field private final f:Le/u/c;

.field private final g:Le/u/c;

.field private final h:Le/u/c;

.field private final i:Le/u/c;

.field private final j:Le/u/c;

.field private final k:Le/u/c;

.field private final l:Le/u/c;

.field private final m:Le/u/c;

.field private final n:Le/u/c;

.field private final o:Le/u/c;

.field private final p:Le/u/c;

.field private final q:Le/u/c;

.field private final r:Le/u/c;

.field private final s:Le/u/c;

.field private final t:Le/u/c;

.field private final u:Le/u/c;

.field private final v:Le/u/c;

.field private final w:Le/u/c;

.field private final x:Le/u/c;

.field private final y:Le/u/c;

.field private final z:Le/u/c;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const-class v0, Lorg/acra/config/g;

    const/16 v1, 0x1c

    new-array v1, v1, [Le/w/f;

    .line 1
    new-instance v2, Le/t/d/l;

    const-string v3, "sharedPreferencesName"

    const-string v4, "getSharedPreferencesName()Ljava/lang/String;"

    const/4 v5, 0x0

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    aput-object v2, v1, v5

    .line 2
    new-instance v2, Le/t/d/l;

    const-string v3, "includeDropBoxSystemTags"

    const-string v4, "getIncludeDropBoxSystemTags()Ljava/lang/Boolean;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 3
    new-instance v2, Le/t/d/l;

    const-string v3, "additionalDropBoxTags"

    const-string v4, "getAdditionalDropBoxTags()Ljava/util/List;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    .line 4
    new-instance v2, Le/t/d/l;

    const-string v3, "dropboxCollectionMinutes"

    const-string v4, "getDropboxCollectionMinutes()Ljava/lang/Integer;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v1, v3

    .line 5
    new-instance v2, Le/t/d/l;

    const-string v3, "logcatArguments"

    const-string v4, "getLogcatArguments()Ljava/util/List;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x4

    aput-object v2, v1, v3

    .line 6
    new-instance v2, Le/t/d/l;

    const-string v3, "reportContent"

    const-string v4, "getReportContent()Ljava/util/List;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x5

    aput-object v2, v1, v3

    .line 7
    new-instance v2, Le/t/d/l;

    const-string v3, "deleteUnapprovedReportsOnApplicationStart"

    const-string v4, "getDeleteUnapprovedReportsOnApplicationStart()Ljava/lang/Boolean;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x6

    aput-object v2, v1, v3

    .line 8
    new-instance v2, Le/t/d/l;

    const-string v3, "alsoReportToAndroidFramework"

    const-string v4, "getAlsoReportToAndroidFramework()Ljava/lang/Boolean;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/4 v3, 0x7

    aput-object v2, v1, v3

    .line 9
    new-instance v2, Le/t/d/l;

    const-string v3, "additionalSharedPreferences"

    const-string v4, "getAdditionalSharedPreferences()Ljava/util/List;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0x8

    aput-object v2, v1, v3

    .line 10
    new-instance v2, Le/t/d/l;

    const-string v3, "logcatFilterByPid"

    const-string v4, "getLogcatFilterByPid()Ljava/lang/Boolean;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0x9

    aput-object v2, v1, v3

    .line 11
    new-instance v2, Le/t/d/l;

    const-string v3, "logcatReadNonBlocking"

    const-string v4, "getLogcatReadNonBlocking()Ljava/lang/Boolean;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0xa

    aput-object v2, v1, v3

    .line 12
    new-instance v2, Le/t/d/l;

    const-string v3, "sendReportsInDevMode"

    const-string v4, "getSendReportsInDevMode()Ljava/lang/Boolean;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0xb

    aput-object v2, v1, v3

    .line 13
    new-instance v2, Le/t/d/l;

    const-string v3, "excludeMatchingSharedPreferencesKeys"

    const-string v4, "getExcludeMatchingSharedPreferencesKeys()Ljava/util/List;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0xc

    aput-object v2, v1, v3

    .line 14
    new-instance v2, Le/t/d/l;

    const-string v3, "excludeMatchingSettingsKeys"

    const-string v4, "getExcludeMatchingSettingsKeys()Ljava/util/List;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0xd

    aput-object v2, v1, v3

    .line 15
    new-instance v2, Le/t/d/l;

    const-string v3, "buildConfigClass"

    const-string v4, "getBuildConfigClass()Ljava/lang/Class;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0xe

    aput-object v2, v1, v3

    .line 16
    new-instance v2, Le/t/d/l;

    const-string v3, "applicationLogFile"

    const-string v4, "getApplicationLogFile()Ljava/lang/String;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0xf

    aput-object v2, v1, v3

    .line 17
    new-instance v2, Le/t/d/l;

    const-string v3, "applicationLogFileLines"

    const-string v4, "getApplicationLogFileLines()Ljava/lang/Integer;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0x10

    aput-object v2, v1, v3

    .line 18
    new-instance v2, Le/t/d/l;

    const-string v3, "applicationLogFileDir"

    const-string v4, "getApplicationLogFileDir()Lorg/acra/file/Directory;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0x11

    aput-object v2, v1, v3

    .line 19
    new-instance v2, Le/t/d/l;

    const-string v3, "retryPolicyClass"

    const-string v4, "getRetryPolicyClass()Ljava/lang/Class;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0x12

    aput-object v2, v1, v3

    .line 20
    new-instance v2, Le/t/d/l;

    const-string v3, "stopServicesOnCrash"

    const-string v4, "getStopServicesOnCrash()Ljava/lang/Boolean;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0x13

    aput-object v2, v1, v3

    .line 21
    new-instance v2, Le/t/d/l;

    const-string v3, "attachmentUris"

    const-string v4, "getAttachmentUris()Ljava/util/List;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0x14

    aput-object v2, v1, v3

    .line 22
    new-instance v2, Le/t/d/l;

    const-string v3, "attachmentUriProvider"

    const-string v4, "getAttachmentUriProvider()Ljava/lang/Class;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0x15

    aput-object v2, v1, v3

    .line 23
    new-instance v2, Le/t/d/l;

    const-string v3, "reportSendSuccessToast"

    const-string v4, "getReportSendSuccessToast()Ljava/lang/String;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0x16

    aput-object v2, v1, v3

    .line 24
    new-instance v2, Le/t/d/l;

    const-string v3, "reportSendFailureToast"

    const-string v4, "getReportSendFailureToast()Ljava/lang/String;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0x17

    aput-object v2, v1, v3

    .line 25
    new-instance v2, Le/t/d/l;

    const-string v3, "reportFormat"

    const-string v4, "getReportFormat()Lorg/acra/data/StringFormat;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0x18

    aput-object v2, v1, v3

    .line 26
    new-instance v2, Le/t/d/l;

    const-string v3, "parallel"

    const-string v4, "getParallel()Ljava/lang/Boolean;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0x19

    aput-object v2, v1, v3

    .line 27
    new-instance v2, Le/t/d/l;

    const-string v3, "pluginLoader"

    const-string v4, "getPluginLoader()Lorg/acra/plugins/PluginLoader;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v2

    const/16 v3, 0x1a

    aput-object v2, v1, v3

    .line 28
    new-instance v2, Le/t/d/l;

    const-string v3, "pluginConfigurations"

    const-string v4, "getPluginConfigurations()Ljava/util/List;"

    invoke-direct {v2, v0, v3, v4, v5}, Le/t/d/l;-><init>(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v2}, Le/t/d/t;->c(Le/t/d/k;)Le/w/d;

    move-result-object v0

    const/16 v2, 0x1b

    aput-object v0, v1, v2

    sput-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 2
    iput v0, p0, Lorg/acra/config/g;->b:I

    .line 3
    sget-object v0, Le/u/a;->a:Le/u/a;

    .line 4
    new-instance v0, Lorg/acra/config/g$k;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$k;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 5
    iput-object v0, p0, Lorg/acra/config/g;->c:Le/u/c;

    .line 6
    new-instance v0, Lorg/acra/config/g$u;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$u;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 7
    iput-object v0, p0, Lorg/acra/config/g;->d:Le/u/c;

    .line 8
    new-instance v0, Lorg/acra/config/g$v;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$v;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 9
    iput-object v0, p0, Lorg/acra/config/g;->e:Le/u/c;

    .line 10
    new-instance v0, Lorg/acra/config/g$w;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$w;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 11
    iput-object v0, p0, Lorg/acra/config/g;->f:Le/u/c;

    .line 12
    new-instance v0, Lorg/acra/config/g$x;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$x;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 13
    iput-object v0, p0, Lorg/acra/config/g;->g:Le/u/c;

    .line 14
    new-instance v0, Lorg/acra/config/g$y;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$y;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 15
    iput-object v0, p0, Lorg/acra/config/g;->h:Le/u/c;

    .line 16
    new-instance v0, Lorg/acra/config/g$z;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$z;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 17
    iput-object v0, p0, Lorg/acra/config/g;->i:Le/u/c;

    .line 18
    new-instance v0, Lorg/acra/config/g$a0;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$a0;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 19
    iput-object v0, p0, Lorg/acra/config/g;->j:Le/u/c;

    .line 20
    new-instance v0, Lorg/acra/config/g$b0;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$b0;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 21
    iput-object v0, p0, Lorg/acra/config/g;->k:Le/u/c;

    .line 22
    new-instance v0, Lorg/acra/config/g$a;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$a;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 23
    iput-object v0, p0, Lorg/acra/config/g;->l:Le/u/c;

    .line 24
    new-instance v0, Lorg/acra/config/g$b;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$b;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 25
    iput-object v0, p0, Lorg/acra/config/g;->m:Le/u/c;

    .line 26
    new-instance v0, Lorg/acra/config/g$c;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$c;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 27
    iput-object v0, p0, Lorg/acra/config/g;->n:Le/u/c;

    .line 28
    new-instance v0, Lorg/acra/config/g$d;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$d;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 29
    iput-object v0, p0, Lorg/acra/config/g;->o:Le/u/c;

    .line 30
    new-instance v0, Lorg/acra/config/g$e;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$e;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 31
    iput-object v0, p0, Lorg/acra/config/g;->p:Le/u/c;

    .line 32
    new-instance v0, Lorg/acra/config/g$f;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$f;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 33
    iput-object v0, p0, Lorg/acra/config/g;->q:Le/u/c;

    .line 34
    new-instance v0, Lorg/acra/config/g$g;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$g;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 35
    iput-object v0, p0, Lorg/acra/config/g;->r:Le/u/c;

    .line 36
    new-instance v0, Lorg/acra/config/g$h;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$h;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 37
    iput-object v0, p0, Lorg/acra/config/g;->s:Le/u/c;

    .line 38
    new-instance v0, Lorg/acra/config/g$i;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$i;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 39
    iput-object v0, p0, Lorg/acra/config/g;->t:Le/u/c;

    .line 40
    new-instance v0, Lorg/acra/config/g$j;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$j;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 41
    iput-object v0, p0, Lorg/acra/config/g;->u:Le/u/c;

    .line 42
    new-instance v0, Lorg/acra/config/g$l;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$l;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 43
    iput-object v0, p0, Lorg/acra/config/g;->v:Le/u/c;

    .line 44
    new-instance v0, Lorg/acra/config/g$m;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$m;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 45
    iput-object v0, p0, Lorg/acra/config/g;->w:Le/u/c;

    .line 46
    new-instance v0, Lorg/acra/config/g$n;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$n;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 47
    iput-object v0, p0, Lorg/acra/config/g;->x:Le/u/c;

    .line 48
    new-instance v0, Lorg/acra/config/g$o;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$o;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 49
    iput-object v0, p0, Lorg/acra/config/g;->y:Le/u/c;

    .line 50
    new-instance v0, Lorg/acra/config/g$p;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$p;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 51
    iput-object v0, p0, Lorg/acra/config/g;->z:Le/u/c;

    .line 52
    new-instance v0, Lorg/acra/config/g$q;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$q;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 53
    iput-object v0, p0, Lorg/acra/config/g;->A:Le/u/c;

    .line 54
    new-instance v0, Lorg/acra/config/g$r;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$r;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 55
    iput-object v0, p0, Lorg/acra/config/g;->B:Le/u/c;

    .line 56
    new-instance v0, Lorg/acra/config/g$s;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$s;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 57
    iput-object v0, p0, Lorg/acra/config/g;->C:Le/u/c;

    .line 58
    new-instance v0, Lorg/acra/config/g$t;

    invoke-direct {v0, v1, p0}, Lorg/acra/config/g$t;-><init>(Ljava/lang/Object;Lorg/acra/config/g;)V

    .line 59
    iput-object v0, p0, Lorg/acra/config/g;->D:Le/u/c;

    return-void
.end method

.method public static final synthetic a(Lorg/acra/config/g;)I
    .locals 0

    .line 1
    iget p0, p0, Lorg/acra/config/g;->b:I

    return p0
.end method

.method public static final synthetic b(Lorg/acra/config/g;I)V
    .locals 0

    .line 1
    iput p1, p0, Lorg/acra/config/g;->b:I

    return-void
.end method


# virtual methods
.method public final A()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->y:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0x16

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final B()Ljava/lang/Class;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Lorg/acra/config/n;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->u:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0x12

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    return-object v0
.end method

.method public final C()Ljava/lang/Boolean;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->n:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0xb

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public final D()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->c:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final E()Ljava/lang/Boolean;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->v:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0x13

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public final F(Ljava/lang/Class;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->q:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0xe

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1, p1}, Le/u/c;->a(Ljava/lang/Object;Le/w/f;Ljava/lang/Object;)V

    return-void
.end method

.method public final G(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lorg/acra/config/c;",
            ">;)V"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->D:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0x1b

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1, p1}, Le/u/c;->a(Ljava/lang/Object;Le/w/f;Ljava/lang/Object;)V

    return-void
.end method

.method public final H(Lorg/acra/data/StringFormat;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->A:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0x18

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1, p1}, Le/u/c;->a(Ljava/lang/Object;Le/w/f;Ljava/lang/Object;)V

    return-void
.end method

.method public final I(Ljava/lang/Class;)Lorg/acra/config/g;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lorg/acra/config/g;"
        }
    .end annotation

    .line 1
    invoke-virtual {p0, p1}, Lorg/acra/config/g;->F(Ljava/lang/Class;)V

    return-object p0
.end method

.method public final varargs J([Lorg/acra/config/c;)Lorg/acra/config/g;
    .locals 1

    const-string v0, "pluginConfigurations"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-static {p1}, Le/p/b;->i([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/acra/config/g;->G(Ljava/util/List;)V

    return-object p0
.end method

.method public final K(Lorg/acra/data/StringFormat;)Lorg/acra/config/g;
    .locals 1

    const-string v0, "reportFormat"

    invoke-static {p1, v0}, Le/t/d/i;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0, p1}, Lorg/acra/config/g;->H(Lorg/acra/data/StringFormat;)V

    return-object p0
.end method

.method public final c()Lorg/acra/config/f;
    .locals 28

    const-class v0, Ljava/lang/String;

    const-class v1, Lorg/acra/config/f;

    const/16 v2, 0x1e

    new-array v3, v2, [Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    .line 1
    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v5, v3, v6

    const-class v7, Ljava/util/List;

    const/4 v8, 0x2

    aput-object v7, v3, v8

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v9, 0x3

    aput-object v7, v3, v9

    const-class v10, Ljava/util/List;

    const/4 v11, 0x4

    aput-object v10, v3, v11

    const-class v10, Ljava/util/List;

    const/4 v12, 0x5

    aput-object v10, v3, v12

    const/4 v10, 0x6

    aput-object v5, v3, v10

    const/4 v13, 0x7

    aput-object v5, v3, v13

    const-class v14, Ljava/util/List;

    const/16 v15, 0x8

    aput-object v14, v3, v15

    const/16 v14, 0x9

    aput-object v5, v3, v14

    const/16 v16, 0xa

    aput-object v5, v3, v16

    const/16 v17, 0xb

    aput-object v5, v3, v17

    const-class v18, Ljava/util/List;

    const/16 v19, 0xc

    aput-object v18, v3, v19

    const-class v18, Ljava/util/List;

    const/16 v20, 0xd

    aput-object v18, v3, v20

    const-class v18, Ljava/lang/Class;

    const/16 v21, 0xe

    aput-object v18, v3, v21

    const/16 v18, 0xf

    aput-object v0, v3, v18

    const/16 v22, 0x10

    aput-object v7, v3, v22

    const-class v23, Lorg/acra/file/Directory;

    const/16 v24, 0x11

    aput-object v23, v3, v24

    const-class v23, Ljava/lang/Class;

    const/16 v25, 0x12

    aput-object v23, v3, v25

    const/16 v23, 0x13

    aput-object v5, v3, v23

    const/16 v26, 0x14

    const-class v27, Ljava/util/List;

    aput-object v27, v3, v26

    const/16 v26, 0x15

    const-class v27, Ljava/lang/Class;

    aput-object v27, v3, v26

    const/16 v26, 0x16

    aput-object v0, v3, v26

    const/16 v26, 0x17

    aput-object v0, v3, v26

    const/16 v0, 0x18

    const-class v26, Lorg/acra/data/StringFormat;

    aput-object v26, v3, v0

    const/16 v0, 0x19

    aput-object v5, v3, v0

    const/16 v0, 0x1a

    const-class v5, Lorg/acra/plugins/c;

    aput-object v5, v3, v0

    const/16 v0, 0x1b

    const-class v5, Ljava/util/List;

    aput-object v5, v3, v0

    const/16 v0, 0x1c

    aput-object v7, v3, v0

    const/16 v0, 0x1d

    const-class v5, Le/t/d/g;

    aput-object v5, v3, v0

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    .line 2
    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->D()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v4

    .line 3
    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->q()Ljava/lang/Boolean;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v1, v6

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->d()Ljava/util/List;

    move-result-object v2

    aput-object v2, v1, v8

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->n()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v9

    .line 4
    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->r()Ljava/util/List;

    move-result-object v2

    aput-object v2, v1, v11

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->x()Ljava/util/List;

    move-result-object v2

    aput-object v2, v1, v12

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->m()Ljava/lang/Boolean;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    :goto_2
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v1, v10

    .line 5
    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->f()Ljava/lang/Boolean;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    goto :goto_3

    :cond_3
    const/4 v2, 0x0

    :goto_3
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v1, v13

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->e()Ljava/util/List;

    move-result-object v2

    aput-object v2, v1, v15

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->s()Ljava/lang/Boolean;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    goto :goto_4

    :cond_4
    const/4 v2, 0x0

    .line 6
    :goto_4
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v1, v14

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->t()Ljava/lang/Boolean;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    goto :goto_5

    :cond_5
    const/4 v2, 0x0

    :goto_5
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v1, v16

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->C()Ljava/lang/Boolean;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    goto :goto_6

    :cond_6
    const/4 v2, 0x0

    :goto_6
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v1, v17

    .line 7
    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->p()Ljava/util/List;

    move-result-object v2

    aput-object v2, v1, v19

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->o()Ljava/util/List;

    move-result-object v2

    aput-object v2, v1, v20

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->l()Ljava/lang/Class;

    move-result-object v2

    aput-object v2, v1, v21

    .line 8
    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->g()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v18

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->i()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_7

    :cond_7
    const/4 v2, 0x0

    :goto_7
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v22

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->h()Lorg/acra/file/Directory;

    move-result-object v2

    aput-object v2, v1, v24

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->B()Ljava/lang/Class;

    move-result-object v2

    aput-object v2, v1, v25

    .line 9
    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->E()Ljava/lang/Boolean;

    move-result-object v2

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    goto :goto_8

    :cond_8
    const/4 v2, 0x0

    :goto_8
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v1, v23

    const/16 v2, 0x14

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->k()Ljava/util/List;

    move-result-object v3

    aput-object v3, v1, v2

    const/16 v2, 0x15

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->j()Ljava/lang/Class;

    move-result-object v3

    aput-object v3, v1, v2

    const/16 v2, 0x16

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->A()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/16 v2, 0x17

    .line 10
    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->z()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/16 v2, 0x18

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->y()Lorg/acra/data/StringFormat;

    move-result-object v3

    aput-object v3, v1, v2

    const/16 v2, 0x19

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->u()Ljava/lang/Boolean;

    move-result-object v3

    if-eqz v3, :cond_9

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    :cond_9
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v1, v2

    const/16 v2, 0x1a

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->w()Lorg/acra/plugins/c;

    move-result-object v3

    aput-object v3, v1, v2

    const/16 v2, 0x1b

    invoke-virtual/range {p0 .. p0}, Lorg/acra/config/g;->v()Ljava/util/List;

    move-result-object v3

    aput-object v3, v1, v2

    const/16 v2, 0x1c

    move-object/from16 v3, p0

    .line 11
    iget v4, v3, Lorg/acra/config/g;->b:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    const/16 v2, 0x1d

    const/4 v4, 0x0

    aput-object v4, v1, v2

    .line 12
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "CoreConfiguration::class\u2026_defaultsBitField0, null)"

    invoke-static {v0, v1}, Le/t/d/i;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lorg/acra/config/f;

    return-object v0
.end method

.method public final d()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->e:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public final e()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->k:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0x8

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public final f()Ljava/lang/Boolean;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->j:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/4 v2, 0x7

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public final g()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->r:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0xf

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final h()Lorg/acra/file/Directory;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->t:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0x11

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/acra/file/Directory;

    return-object v0
.end method

.method public final i()Ljava/lang/Integer;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->s:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0x10

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method public final j()Ljava/lang/Class;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Lorg/acra/attachment/a;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->x:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0x15

    aget-object v1, v1, v2

    .line 2
    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    return-object v0
.end method

.method public final k()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->w:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0x14

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public final l()Ljava/lang/Class;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->q:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0xe

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    return-object v0
.end method

.method public final m()Ljava/lang/Boolean;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->i:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/4 v2, 0x6

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public final n()Ljava/lang/Integer;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->f:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/4 v2, 0x3

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    return-object v0
.end method

.method public final o()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->p:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0xd

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public final p()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->o:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0xc

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public final q()Ljava/lang/Boolean;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->d:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public final r()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->g:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/4 v2, 0x4

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public final s()Ljava/lang/Boolean;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->l:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0x9

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public final t()Ljava/lang/Boolean;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->m:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0xa

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public final u()Ljava/lang/Boolean;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->B:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0x19

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    return-object v0
.end method

.method public final v()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/acra/config/c;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->D:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0x1b

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public final w()Lorg/acra/plugins/c;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->C:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0x1a

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/acra/plugins/c;

    return-object v0
.end method

.method public final x()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/acra/ReportField;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->h:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/4 v2, 0x5

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public final y()Lorg/acra/data/StringFormat;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->A:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0x18

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/acra/data/StringFormat;

    return-object v0
.end method

.method public final z()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lorg/acra/config/g;->z:Le/u/c;

    sget-object v1, Lorg/acra/config/g;->a:[Le/w/f;

    const/16 v2, 0x17

    aget-object v1, v1, v2

    invoke-interface {v0, p0, v1}, Le/u/c;->b(Ljava/lang/Object;Le/w/f;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method
