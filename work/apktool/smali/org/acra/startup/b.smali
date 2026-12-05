.class public final synthetic Lorg/acra/startup/b;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic b:Lorg/acra/startup/e;

.field public final synthetic c:Ljava/util/Calendar;

.field public final synthetic d:Z


# direct methods
.method public synthetic constructor <init>(Lorg/acra/startup/e;Ljava/util/Calendar;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/acra/startup/b;->b:Lorg/acra/startup/e;

    iput-object p2, p0, Lorg/acra/startup/b;->c:Ljava/util/Calendar;

    iput-boolean p3, p0, Lorg/acra/startup/b;->d:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lorg/acra/startup/b;->b:Lorg/acra/startup/e;

    iget-object v1, p0, Lorg/acra/startup/b;->c:Ljava/util/Calendar;

    iget-boolean v2, p0, Lorg/acra/startup/b;->d:Z

    invoke-static {v0, v1, v2}, Lorg/acra/startup/e;->b(Lorg/acra/startup/e;Ljava/util/Calendar;Z)V

    return-void
.end method
