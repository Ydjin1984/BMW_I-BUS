.class public Li/b/j/c;
.super Ljava/lang/Object;
.source "DefaultByteGenerator.java"

# interfaces
.implements Li/b/j/a;


# instance fields
.field private final a:Ljava/security/SecureRandom;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    iput-object v0, p0, Li/b/j/c;->a:Ljava/security/SecureRandom;

    return-void
.end method


# virtual methods
.method public a(I)[B
    .locals 1

    .line 1
    new-array p1, p1, [B

    .line 2
    iget-object v0, p0, Li/b/j/c;->a:Ljava/security/SecureRandom;

    invoke-virtual {v0, p1}, Ljava/security/SecureRandom;->nextBytes([B)V

    return-object p1
.end method
