.class public final synthetic Lorg/acra/sender/b;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic b:Lorg/acra/sender/LegacySenderService;

.field public final synthetic c:Lorg/acra/config/f;

.field public final synthetic d:Landroid/content/Intent;


# direct methods
.method public synthetic constructor <init>(Lorg/acra/sender/LegacySenderService;Lorg/acra/config/f;Landroid/content/Intent;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/acra/sender/b;->b:Lorg/acra/sender/LegacySenderService;

    iput-object p2, p0, Lorg/acra/sender/b;->c:Lorg/acra/config/f;

    iput-object p3, p0, Lorg/acra/sender/b;->d:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lorg/acra/sender/b;->b:Lorg/acra/sender/LegacySenderService;

    iget-object v1, p0, Lorg/acra/sender/b;->c:Lorg/acra/config/f;

    iget-object v2, p0, Lorg/acra/sender/b;->d:Landroid/content/Intent;

    invoke-static {v0, v1, v2}, Lorg/acra/sender/LegacySenderService;->a(Lorg/acra/sender/LegacySenderService;Lorg/acra/config/f;Landroid/content/Intent;)V

    return-void
.end method
