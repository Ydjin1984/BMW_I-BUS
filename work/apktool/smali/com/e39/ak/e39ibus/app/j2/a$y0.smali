.class Lcom/e39/ak/e39ibus/app/j2/a$y0;
.super Ljava/lang/Object;
.source "Bordcomputer.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/j2/a;->Q0()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/e39/ak/e39ibus/app/j2/a;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/j2/a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/j2/a$y0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    const/4 v0, 0x1

    .line 1
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->N1:Z

    const-wide v1, 0x2d5e0c2c38230125L    # 3.687655751028706E-90

    .line 2
    invoke-static {v1, v2}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x2d5e0c2338230125L    # 3.687638896993829E-90

    invoke-static {v2, v3}, Ld/a/a/a;->a(J)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3
    :try_start_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$y0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v1}, Landroidx/fragment/app/Fragment;->f0()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 4
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$y0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/e39/ak/e39ibus/app/j2/a$y0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    const v4, 0x7f120174

    invoke-virtual {v3, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const-wide/16 v5, 0x3e8

    const-wide/16 v7, 0x3c

    if-lez v1, :cond_0

    .line 5
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->H1:Z

    .line 6
    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/j2/a$y0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    int-to-long v9, v1

    mul-long v9, v9, v7

    mul-long v9, v9, v5

    invoke-virtual {v2, v0, v9, v10}, Lcom/e39/ak/e39ibus/app/j2/a;->E2(IJ)V

    goto :goto_0

    .line 7
    :cond_0
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/j2/a;->H1:Z

    .line 8
    :goto_0
    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/j2/a$y0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    iget-object v1, v1, Lcom/e39/ak/e39ibus/app/j2/a;->y4:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, p0, Lcom/e39/ak/e39ibus/app/j2/a$y0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    invoke-virtual {v9, v4}, Landroidx/fragment/app/Fragment;->X(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-lez v1, :cond_1

    .line 9
    sput-boolean v0, Lcom/e39/ak/e39ibus/app/j2/a;->H1:Z

    .line 10
    iget-object v0, p0, Lcom/e39/ak/e39ibus/app/j2/a$y0;->b:Lcom/e39/ak/e39ibus/app/j2/a;

    int-to-long v1, v1

    mul-long v1, v1, v7

    mul-long v1, v1, v5

    invoke-virtual {v0, v4, v1, v2}, Lcom/e39/ak/e39ibus/app/j2/a;->E2(IJ)V

    goto :goto_1

    .line 11
    :cond_1
    sput-boolean v3, Lcom/e39/ak/e39ibus/app/j2/a;->H1:Z

    .line 12
    :goto_1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/e39/ak/e39ibus/app/j2/a$y0$a;

    invoke-direct {v1, p0}, Lcom/e39/ak/e39ibus/app/j2/a$y0$a;-><init>(Lcom/e39/ak/e39ibus/app/j2/a$y0;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 13
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 14
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_2
    return-void
.end method
