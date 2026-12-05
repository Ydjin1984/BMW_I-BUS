.class Lcom/e39/ak/e39ibus/app/PrefsFragment$c4;
.super Ljava/lang/Object;
.source "PrefsFragment.java"

# interfaces
.implements Landroidx/preference/Preference$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/PrefsFragment;->b2(Landroid/os/Bundle;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/e39/ak/e39ibus/app/PrefsFragment;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/PrefsFragment;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/PrefsFragment$c4;->a:Lcom/e39/ak/e39ibus/app/PrefsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroidx/preference/Preference;Ljava/lang/Object;)Z
    .locals 3

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    sput p1, Lcom/e39/ak/e39ibus/app/UsbService;->A:I

    const/4 p2, 0x0

    if-nez p1, :cond_0

    .line 2
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz p1, :cond_0

    .line 3
    sget-object p1, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-virtual {p1, p2}, Lcom/e39/ak/e39ibus/app/d3/b/i;->x(I)V

    .line 4
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/UsbService;->Q:Z

    if-nez p1, :cond_0

    .line 5
    new-instance p1, Lcom/e39/ak/e39ibus/app/UsbService$j;

    invoke-direct {p1}, Lcom/e39/ak/e39ibus/app/UsbService$j;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 6
    :cond_0
    sget p1, Lcom/e39/ak/e39ibus/app/UsbService;->A:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 7
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/UsbService;->u:Z

    if-eqz p1, :cond_1

    .line 8
    sget-object p1, Lcom/e39/ak/e39ibus/app/UsbService;->x:Lcom/e39/ak/e39ibus/app/d3/b/i;

    invoke-virtual {p1, v0}, Lcom/e39/ak/e39ibus/app/d3/b/i;->x(I)V

    .line 9
    sget-boolean p1, Lcom/e39/ak/e39ibus/app/UsbService;->Q:Z

    if-eqz p1, :cond_1

    .line 10
    sput-boolean p2, Lcom/e39/ak/e39ibus/app/UsbService;->Q:Z

    .line 11
    :cond_1
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-wide v1, 0x2d5e460538230125L    # 3.7153881290833607E-90

    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lcom/e39/ak/e39ibus/app/UsbService;->A:I

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return v0
.end method
