.class Lcom/e39/ak/e39ibus/app/q1$a;
.super Ljava/util/TimerTask;
.source "IDriveLauncherReceiver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/q1;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Landroid/content/Context;

.field final synthetic d:Lcom/e39/ak/e39ibus/app/q1;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/q1;Ljava/lang/String;Landroid/content/Context;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/q1$a;->d:Lcom/e39/ak/e39ibus/app/q1;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/q1$a;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/q1$a;->c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 1
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/q1$a;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide v2, 0x2d5ec82638230125L    # 3.777772402844905E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 3
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 4
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-wide v4, 0x2d5ec81438230125L    # 3.7777386947751514E-90

    .line 5
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ec80d38230125L    # 3.7777255860813583E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ec80b38230125L    # 3.7777218407402745E-90

    .line 6
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/q1$a;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f120389

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ec80238230125L    # 3.7777049867053976E-90

    .line 7
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/o1;->F:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ec8f438230125L    # 3.778158172976532E-90

    .line 8
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->t0:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 9
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 10
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-wide v4, 0x2d5ec8ef38230125L    # 3.7781488096238225E-90

    .line 11
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ec8e438230125L    # 3.778128210247862E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ec8d138230125L    # 3.778092629507566E-90

    .line 12
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/q1$a;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f12034b

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ec8c838230125L    # 3.7780757754726893E-90

    .line 13
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/o1;->B:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ec8c238230125L    # 3.778064539449438E-90

    .line 14
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->w0:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 15
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 16
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-wide v4, 0x2d5ec8b538230125L    # 3.7780401947323936E-90

    .line 17
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ec8b238230125L    # 3.778034576720768E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ec8a138230125L    # 3.778002741321556E-90

    .line 18
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/q1$a;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f120097

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ec89838230125L    # 3.777985887286679E-90

    .line 19
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/o1;->C:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ec89238230125L    # 3.777974651263428E-90

    .line 20
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->v0:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 21
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 22
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-wide v4, 0x2d5ec88538230125L    # 3.7779503065463835E-90

    .line 23
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ec88238230125L    # 3.777944688534758E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecf7138230125L    # 3.7812686787465893E-90

    .line 24
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/q1$a;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f12009a

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecf6838230125L    # 3.7812518247117125E-90

    .line 25
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/o1;->D:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecf6238230125L    # 3.781240588688461E-90

    .line 26
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->v0:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 27
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 28
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-wide v4, 0x2d5ecf5538230125L    # 3.781216243971417E-90

    .line 29
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ecf5238230125L    # 3.781210625959791E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecf4538230125L    # 3.7811862812427468E-90

    .line 30
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/q1$a;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const/high16 v6, 0x7f120000

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecf3c38230125L    # 3.78116942720787E-90

    .line 31
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/o1;->E:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecf3638230125L    # 3.7811581911846186E-90

    .line 32
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->r0:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 33
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 34
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-wide v4, 0x2d5ecf2938230125L    # 3.781133846467574E-90

    .line 35
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ecf2638230125L    # 3.7811282284559486E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecf1c38230125L    # 3.78110950175053E-90

    .line 36
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/q1$a;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f1203da

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecf1738230125L    # 3.7811001383978204E-90

    .line 37
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget v5, Lcom/e39/ak/e39ibus/app/o1;->S:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecf0938230125L    # 3.781073921010234E-90

    .line 38
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->r0:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 39
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 40
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-wide v4, 0x2d5ecf0038230125L    # 3.7810570669753573E-90

    .line 41
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ecff938230125L    # 3.7815233619402846E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecff538230125L    # 3.781515871258117E-90

    .line 42
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/q1$a;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f12037f

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecfec38230125L    # 3.78149901722324E-90

    .line 43
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/o1;->N:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecfe638230125L    # 3.781487781199989E-90

    .line 44
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/q1$a;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f120382

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 45
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 46
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-wide v4, 0x2d5ecfd938230125L    # 3.7814634364829445E-90

    .line 47
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ecfd638230125L    # 3.781457818471319E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecfce38230125L    # 3.781442837106984E-90

    .line 48
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/q1$a;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f1200a7

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecfc138230125L    # 3.7814184923899395E-90

    .line 49
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/o1;->G:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecfbb38230125L    # 3.7814072563666882E-90

    .line 50
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->w0:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 51
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 52
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-wide v4, 0x2d5ecfb238230125L    # 3.7813904023318113E-90

    .line 53
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ecfab38230125L    # 3.781377293638018E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecfa338230125L    # 3.781362312273683E-90

    .line 54
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/q1$a;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f12033f

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecf9a38230125L    # 3.7813454582388063E-90

    .line 55
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/o1;->H:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecf8c38230125L    # 3.78131924085122E-90

    .line 56
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->w0:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 57
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 58
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-wide v4, 0x2d5ecf8738230125L    # 3.7813098774985106E-90

    .line 59
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ece7c38230125L    # 3.7808098744638295E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ece7738230125L    # 3.78080051111112E-90

    .line 60
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/q1$a;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f120342

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ece6e38230125L    # 3.7807836570762432E-90

    .line 61
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget v5, Lcom/e39/ak/e39ibus/app/o1;->e0:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ece6038230125L    # 3.780757439688657E-90

    .line 62
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ece5b38230125L    # 3.7807480763359476E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 63
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 64
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-wide v4, 0x2d5ece5a38230125L    # 3.7807462036654057E-90

    .line 65
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ece5338230125L    # 3.7807330949716126E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ece4638230125L    # 3.780708750254568E-90

    .line 66
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/q1$a;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f1200fd

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 67
    sget-boolean v4, Lcom/e39/ak/e39ibus/app/j2/a;->I1:Z

    if-eqz v4, :cond_0

    const-wide v4, 0x2d5ece3938230125L    # 3.7806844055375238E-90

    .line 68
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/q1$a;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f120102

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    :cond_0
    const-wide v4, 0x2d5ece3338230125L    # 3.7806731695142725E-90

    .line 69
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/q1$a;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f120100

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :goto_0
    const-wide v4, 0x2d5ece2538230125L    # 3.7806469521266862E-90

    .line 70
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ece1c38230125L    # 3.7806300980918093E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 71
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 72
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-wide v4, 0x2d5ece1f38230125L    # 3.780635716103435E-90

    .line 73
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ece1438230125L    # 3.7806151167274743E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ece0c38230125L    # 3.7806001353631393E-90

    .line 74
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/q1$a;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f1202f0

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ece0738230125L    # 3.78059077201043E-90

    .line 75
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/o1;->K:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecef938230125L    # 3.781043958281564E-90

    .line 76
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->t0:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 77
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 78
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-wide v4, 0x2d5ecef038230125L    # 3.7810271042466872E-90

    .line 79
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ecee938230125L    # 3.781013995552894E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecee338230125L    # 3.781002759529643E-90

    .line 80
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/q1$a;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f1204b4

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5eceda38230125L    # 3.780985905494766E-90

    .line 81
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/o1;->J:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ececc38230125L    # 3.7809596881071797E-90

    .line 82
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/j2/a;->y0:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 83
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 84
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-wide v4, 0x2d5ecec738230125L    # 3.7809503247544703E-90

    .line 85
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x2d5ecebc38230125L    # 3.7809297253785096E-90

    invoke-static {v5, v6}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5eceb438230125L    # 3.7809147440141746E-90

    .line 86
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/q1$a;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f120454

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5eceaf38230125L    # 3.7809053806614652E-90

    .line 87
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/e39/ak/e39ibus/app/o1;->I:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-wide v4, 0x2d5ecea138230125L    # 3.780879163273879E-90

    .line 88
    invoke-static {v4, v5}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/e39/ak/e39ibus/app/q1$a;->c:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f120457

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 89
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 90
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-wide v3, 0x2d5ece9838230125L    # 3.780862309239002E-90

    .line 91
    invoke-static {v3, v4}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 92
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    const-wide v2, 0x2d5ece9038230125L    # 3.780847327874667E-90

    .line 93
    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 94
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/q1$a;->c:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method
