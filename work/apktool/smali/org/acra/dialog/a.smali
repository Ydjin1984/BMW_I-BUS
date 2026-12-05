.class public final synthetic Lorg/acra/dialog/a;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic b:Lorg/acra/dialog/CrashReportDialog;


# direct methods
.method public synthetic constructor <init>(Lorg/acra/dialog/CrashReportDialog;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/acra/dialog/a;->b:Lorg/acra/dialog/CrashReportDialog;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    iget-object v0, p0, Lorg/acra/dialog/a;->b:Lorg/acra/dialog/CrashReportDialog;

    invoke-static {v0, p1}, Lorg/acra/dialog/CrashReportDialog;->k(Lorg/acra/dialog/CrashReportDialog;Landroid/content/DialogInterface;)V

    return-void
.end method
