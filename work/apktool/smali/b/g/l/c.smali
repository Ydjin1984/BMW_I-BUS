.class public final synthetic Lb/g/l/c;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnUnhandledKeyEventListener;


# instance fields
.field public final synthetic a:Lb/g/l/b0$v;


# direct methods
.method public synthetic constructor <init>(Lb/g/l/b0$v;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb/g/l/c;->a:Lb/g/l/b0$v;

    return-void
.end method


# virtual methods
.method public final onUnhandledKeyEvent(Landroid/view/View;Landroid/view/KeyEvent;)Z
    .locals 1

    iget-object v0, p0, Lb/g/l/c;->a:Lb/g/l/b0$v;

    invoke-interface {v0, p1, p2}, Lb/g/l/b0$v;->onUnhandledKeyEvent(Landroid/view/View;Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
