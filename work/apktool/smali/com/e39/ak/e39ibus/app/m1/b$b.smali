.class Lcom/e39/ak/e39ibus/app/m1/b$b;
.super Ljava/net/Authenticator;
.source "LogUploadAsyncTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/e39/ak/e39ibus/app/m1/b;->f([Ljava/lang/String;Z[Ljava/lang/String;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/e39/ak/e39ibus/app/m1/b;


# direct methods
.method constructor <init>(Lcom/e39/ak/e39ibus/app/m1/b;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/e39/ak/e39ibus/app/m1/b$b;->c:Lcom/e39/ak/e39ibus/app/m1/b;

    iput-object p2, p0, Lcom/e39/ak/e39ibus/app/m1/b$b;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/e39/ak/e39ibus/app/m1/b$b;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/net/Authenticator;-><init>()V

    return-void
.end method


# virtual methods
.method protected getPasswordAuthentication()Ljava/net/PasswordAuthentication;
    .locals 3

    .line 1
    new-instance v0, Ljava/net/PasswordAuthentication;

    iget-object v1, p0, Lcom/e39/ak/e39ibus/app/m1/b$b;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/e39/ak/e39ibus/app/m1/b$b;->b:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/net/PasswordAuthentication;-><init>(Ljava/lang/String;[C)V

    return-object v0
.end method
