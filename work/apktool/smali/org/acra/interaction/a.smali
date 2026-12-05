.class public final synthetic Lorg/acra/interaction/a;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:Lorg/acra/interaction/ReportInteraction;

.field public final synthetic b:Lorg/acra/interaction/c;

.field public final synthetic c:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lorg/acra/interaction/ReportInteraction;Lorg/acra/interaction/c;Ljava/io/File;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/acra/interaction/a;->a:Lorg/acra/interaction/ReportInteraction;

    iput-object p2, p0, Lorg/acra/interaction/a;->b:Lorg/acra/interaction/c;

    iput-object p3, p0, Lorg/acra/interaction/a;->c:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Lorg/acra/interaction/a;->a:Lorg/acra/interaction/ReportInteraction;

    iget-object v1, p0, Lorg/acra/interaction/a;->b:Lorg/acra/interaction/c;

    iget-object v2, p0, Lorg/acra/interaction/a;->c:Ljava/io/File;

    invoke-static {v0, v1, v2}, Lorg/acra/interaction/c;->b(Lorg/acra/interaction/ReportInteraction;Lorg/acra/interaction/c;Ljava/io/File;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
