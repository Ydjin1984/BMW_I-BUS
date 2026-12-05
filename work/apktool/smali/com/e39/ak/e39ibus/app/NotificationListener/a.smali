.class public final synthetic Lcom/e39/ak/e39ibus/app/NotificationListener/a;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;


# instance fields
.field public final synthetic a:Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;

.field public final synthetic b:Landroid/content/ComponentName;


# direct methods
.method public synthetic constructor <init>(Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;Landroid/content/ComponentName;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/a;->a:Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/a;->b:Landroid/content/ComponentName;

    return-void
.end method


# virtual methods
.method public final onActiveSessionsChanged(Ljava/util/List;)V
    .locals 2

    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/a;->a:Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/NotificationListener/a;->b:Landroid/content/ComponentName;

    invoke-virtual {v0, v1, p1}, Lcom/e39/ak/e39ibus/app/NotificationListener/NotificationService;->g(Landroid/content/ComponentName;Ljava/util/List;)V

    return-void
.end method
