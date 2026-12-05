.class public Lcom/e39/ak/e39ibus/app/r1/b/e;
.super Ljava/lang/Object;
.source "CodesPDC.java"


# static fields
.field private static final a:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final b:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final c:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final d:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final e:[Lcom/e39/ak/e39ibus/app/r1/b/j;

.field private static final f:[Lcom/e39/ak/e39ibus/app/r1/b/j;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    const/16 v0, 0xe

    new-array v1, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 1
    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/4 v3, 0x1

    const-string v4, "Wandler vorne Mitte rechts"

    invoke-direct {v2, v3, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v4, 0x0

    aput-object v2, v1, v4

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/4 v5, 0x2

    const-string v6, "Wandler vorne Mitte links"

    invoke-direct {v2, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v3

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/4 v6, 0x4

    const-string v7, "Wandler vorne rechts"

    invoke-direct {v2, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v5

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/4 v7, 0x5

    const-string v8, "Weggeber"

    invoke-direct {v2, v7, v8}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v8, 0x3

    aput-object v2, v1, v8

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/4 v9, 0x6

    const-string v10, "Wandler vorne links"

    invoke-direct {v2, v9, v10}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v6

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v10, 0x8

    const-string v11, "Wandler hinten Mitte rechts"

    invoke-direct {v2, v10, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v7

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v11, 0x9

    const-string v12, "Tongeber vorne"

    invoke-direct {v2, v11, v12}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v9

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v12, 0xa

    const-string v13, "Wandler hinten Mitte links"

    invoke-direct {v2, v12, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v13, 0x7

    aput-object v2, v1, v13

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v14, 0xc

    const-string v15, "Wandler hinten rechts"

    invoke-direct {v2, v14, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v10

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v15, 0xd

    const-string v0, "Wandler hinten links"

    invoke-direct {v2, v15, v0}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v11

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x13

    const-string v11, "Taste"

    invoke-direct {v0, v2, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v12

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v11, 0x15

    const-string v12, "Tongeber hinten"

    invoke-direct {v0, v11, v12}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v12, 0xb

    aput-object v0, v1, v12

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v12, 0x16

    const-string v10, "Kontrollsignal"

    invoke-direct {v0, v12, v10}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v14

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v10, 0xff

    const-string v12, "unbekannter Fehlerort"

    invoke-direct {v0, v10, v12}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v15

    sput-object v1, Lcom/e39/ak/e39ibus/app/r1/b/e;->a:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    new-array v0, v2, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 2
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v10, 0x10

    const-string v12, "Wandler hinten links"

    invoke-direct {v1, v10, v12}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v12, 0x11

    const-string v4, "Wandler hinten rechts"

    invoke-direct {v1, v12, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v4, 0x12

    const-string v3, "Wandler hinten Mitte links"

    invoke-direct {v1, v4, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v3, "Wandler hinten Mitte rechts"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v8

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v3, 0x14

    const-string v2, "Wandler vorne links"

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Wandler vorne rechts"

    invoke-direct {v1, v11, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x16

    const-string v3, "Wandler vorne Mitte links"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x17

    const-string v3, "Wandler vorne Mitte rechts"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x18

    const-string v3, "Spannung Wandler allgemein"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x8

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x20

    const-string v3, "Tongeber hinten aus"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x9

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x21

    const-string v3, "Tongeber hinten ein"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0xa

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x22

    const-string v3, "Tongeber vorne aus"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0xb

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x23

    const-string v3, "Tongeber vorne ein"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v14

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x24

    const-string v3, "Funktionsanzeige aus"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x25

    const-string v3, "Funktionsanzeige ein"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0xe

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x26

    const-string v3, "Weggeber"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0xf

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x27

    const-string v3, "Taste"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v10

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x28

    const-string v3, "Mikrocomputer"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0xff

    const-string v3, "unbekannter Fehlerort"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/e;->b:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v0, 0xe

    new-array v1, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 3
    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "--"

    const/4 v3, 0x0

    invoke-direct {v0, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v3

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Wandlerleitung: Kurzschluss gegen Masse"

    invoke-direct {v0, v5, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v2, 0x1

    aput-object v0, v1, v2

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Leitungsunterbrechung"

    invoke-direct {v0, v8, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Ausschwingfehler (Wandler schwingt zu lange nach)"

    invoke-direct {v0, v6, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v8

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Schirm: Kurzschluss gegen Masse"

    invoke-direct {v0, v7, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v6

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Kurzschluss Schirm Wandlerleitung"

    invoke-direct {v0, v9, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v7

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Fehler momentan vorhanden"

    invoke-direct {v0, v13, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v9

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v3, "sporadischer Fehler"

    const/16 v11, 0x8

    invoke-direct {v0, v11, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v13

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v12, "Kurzschluss gegen U-Batt"

    invoke-direct {v0, v10, v12}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v11

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v11, 0x20

    const-string v12, "Kurzschluss gegen Masse"

    invoke-direct {v0, v11, v12}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v11, 0x9

    aput-object v0, v1, v11

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v11, 0x30

    const-string v12, "Leitungsunterbrechung"

    invoke-direct {v0, v11, v12}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v11, 0xa

    aput-object v0, v1, v11

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v11, 0x70

    invoke-direct {v0, v11, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v11, 0xb

    aput-object v0, v1, v11

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v11, 0x80

    invoke-direct {v0, v11, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v14

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v11, 0xff

    const-string v12, "--"

    invoke-direct {v0, v11, v12}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v15

    sput-object v1, Lcom/e39/ak/e39ibus/app/r1/b/e;->c:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    new-array v0, v4, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 4
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v11, "--"

    const/4 v12, 0x0

    invoke-direct {v1, v12, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v11, "Kurzschluss Datenleitung gegen U-Batt"

    const/4 v12, 0x1

    invoke-direct {v1, v12, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v11, "Kurzschluss Versorgungs-/Datenleitung gegen Masse"

    invoke-direct {v1, v5, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v11, "Leitungsunterbrechung"

    invoke-direct {v1, v8, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v8

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v11, "Ausschwingfehler"

    invoke-direct {v1, v6, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    invoke-direct {v1, v7, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    invoke-direct {v1, v9, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v11, "Kurzschluss gegen U-Batt"

    invoke-direct {v1, v13, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v11, "Kurzschluss gegen Masse"

    const/16 v12, 0x8

    invoke-direct {v1, v12, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v11, "Leitungsunterbrechung"

    const/16 v12, 0x9

    invoke-direct {v1, v12, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v11, 0xa

    invoke-direct {v1, v11, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v11

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v11, 0xb

    invoke-direct {v1, v11, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v11

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v11, "Fehler im RAM"

    invoke-direct {v1, v14, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v14

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v11, "Fehler Checksumme ROM"

    invoke-direct {v1, v15, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v11, "Fehler Checksumme EEPROM"

    const/16 v12, 0xe

    invoke-direct {v1, v12, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v11, 0xf

    invoke-direct {v1, v11, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0xf

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    invoke-direct {v1, v10, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v10

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0xff

    const-string v3, "--"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x11

    aput-object v1, v0, v2

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/e;->d:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    new-array v0, v15, [Lcom/e39/ak/e39ibus/app/r1/b/j;

    .line 5
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_0

    invoke-direct {v1, v15, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_1

    invoke-direct {v1, v14, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_2

    const/16 v3, 0xa

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_3

    const/16 v3, 0x8

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    aput-object v1, v0, v8

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_4

    invoke-direct {v1, v9, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_5

    invoke-direct {v1, v6, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_6

    invoke-direct {v1, v5, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_7

    const/4 v3, 0x1

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_8

    const/16 v3, 0x15

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    const/16 v2, 0x8

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_9

    const/16 v3, 0x9

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_a

    const/16 v3, 0x16

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    const/16 v2, 0xa

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_b

    invoke-direct {v1, v7, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    const/16 v2, 0xb

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_c

    const/16 v3, 0x13

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    aput-object v1, v0, v14

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/e;->e:[Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v0, v4, [Lcom/e39/ak/e39ibus/app/r1/b/j;

    .line 6
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_d

    invoke-direct {v1, v10, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_e

    const/16 v3, 0x11

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_f

    invoke-direct {v1, v4, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_10

    const/16 v3, 0x13

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    aput-object v1, v0, v8

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_11

    const/16 v3, 0x14

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_12

    const/16 v3, 0x15

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_13

    const/16 v3, 0x16

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_14

    const/16 v3, 0x17

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_15

    const/16 v3, 0x18

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    const/16 v2, 0x8

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_16

    const/16 v3, 0x20

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    const/16 v2, 0x9

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_17

    const/16 v3, 0x21

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    const/16 v2, 0xa

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_18

    const/16 v3, 0x22

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    const/16 v2, 0xb

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_19

    const/16 v3, 0x23

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    aput-object v1, v0, v14

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_1a

    const/16 v3, 0x24

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_1b

    const/16 v3, 0x25

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    const/16 v2, 0xe

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_1c

    const/16 v3, 0x26

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    const/16 v2, 0xf

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_1d

    const/16 v3, 0x27

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    aput-object v1, v0, v10

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/j;

    new-array v2, v10, [I

    fill-array-data v2, :array_1e

    const/16 v3, 0x28

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/j;-><init>(I[I)V

    const/16 v2, 0x11

    aput-object v1, v0, v2

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/e;->f:[Lcom/e39/ak/e39ibus/app/r1/b/j;

    return-void

    nop

    :array_0
    .array-data 4
        0xff
        0xff
        0x0
        0x2
        0x0
        0x3
        0x0
        0x4
        0x0
        0x5
        0x0
        0x6
        0x0
        0x7
        0x0
        0x8
    .end array-data

    :array_1
    .array-data 4
        0xff
        0xff
        0x0
        0x2
        0x0
        0x3
        0x0
        0x4
        0x0
        0x5
        0x0
        0x6
        0x0
        0x7
        0x0
        0x8
    .end array-data

    :array_2
    .array-data 4
        0xff
        0xff
        0x0
        0x2
        0x0
        0x3
        0x0
        0x4
        0x0
        0x5
        0x0
        0x6
        0x0
        0x7
        0x0
        0x8
    .end array-data

    :array_3
    .array-data 4
        0xff
        0xff
        0x0
        0x2
        0x0
        0x3
        0x0
        0x4
        0x0
        0x5
        0x0
        0x6
        0x0
        0x7
        0x0
        0x8
    .end array-data

    :array_4
    .array-data 4
        0xff
        0xff
        0x0
        0x2
        0x0
        0x3
        0x0
        0x4
        0x0
        0x5
        0x0
        0x6
        0x0
        0x7
        0x0
        0x8
    .end array-data

    :array_5
    .array-data 4
        0xff
        0xff
        0x0
        0x2
        0x0
        0x3
        0x0
        0x4
        0x0
        0x5
        0x0
        0x6
        0x0
        0x7
        0x0
        0x8
    .end array-data

    :array_6
    .array-data 4
        0xff
        0xff
        0x0
        0x2
        0x0
        0x3
        0x0
        0x4
        0x0
        0x5
        0x0
        0x6
        0x0
        0x7
        0x0
        0x8
    .end array-data

    :array_7
    .array-data 4
        0xff
        0xff
        0x0
        0x2
        0x0
        0x3
        0x0
        0x4
        0x0
        0x5
        0x0
        0x6
        0x0
        0x7
        0x0
        0x8
    .end array-data

    :array_8
    .array-data 4
        0x0
        0x10
        0x0
        0x20
        0x0
        0x30
        0xff
        0xff
        0xff
        0xff
        0xff
        0xff
        0x0
        0x70
        0x0
        0x80
    .end array-data

    :array_9
    .array-data 4
        0x0
        0x10
        0x0
        0x20
        0x0
        0x30
        0xff
        0xff
        0xff
        0xff
        0xff
        0xff
        0x0
        0x70
        0x0
        0x80
    .end array-data

    :array_a
    .array-data 4
        0x0
        0x10
        0x0
        0x20
        0x0
        0x30
        0xff
        0xff
        0xff
        0xff
        0xff
        0xff
        0x0
        0x70
        0x0
        0x80
    .end array-data

    :array_b
    .array-data 4
        0x0
        0x10
        0x0
        0x20
        0x0
        0x30
        0xff
        0xff
        0xff
        0xff
        0xff
        0xff
        0x0
        0x70
        0x0
        0x80
    .end array-data

    :array_c
    .array-data 4
        0x0
        0x10
        0x0
        0x20
        0x0
        0x30
        0xff
        0xff
        0xff
        0xff
        0xff
        0xff
        0x0
        0x70
        0x0
        0x80
    .end array-data

    :array_d
    .array-data 4
        0x0
        0x1
        0x0
        0x2
        0x0
        0x3
        0x0
        0x4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x5
        0x0
        0x6
    .end array-data

    :array_e
    .array-data 4
        0x0
        0x1
        0x0
        0x2
        0x0
        0x3
        0x0
        0x4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x5
        0x0
        0x6
    .end array-data

    :array_f
    .array-data 4
        0x0
        0x1
        0x0
        0x2
        0x0
        0x3
        0x0
        0x4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x5
        0x0
        0x6
    .end array-data

    :array_10
    .array-data 4
        0x0
        0x1
        0x0
        0x2
        0x0
        0x3
        0x0
        0x4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x5
        0x0
        0x6
    .end array-data

    :array_11
    .array-data 4
        0x0
        0x1
        0x0
        0x2
        0x0
        0x3
        0x0
        0x4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x5
        0x0
        0x6
    .end array-data

    :array_12
    .array-data 4
        0x0
        0x1
        0x0
        0x2
        0x0
        0x3
        0x0
        0x4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x5
        0x0
        0x6
    .end array-data

    :array_13
    .array-data 4
        0x0
        0x1
        0x0
        0x2
        0x0
        0x3
        0x0
        0x4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x5
        0x0
        0x6
    .end array-data

    :array_14
    .array-data 4
        0x0
        0x1
        0x0
        0x2
        0x0
        0x3
        0x0
        0x4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x5
        0x0
        0x6
    .end array-data

    :array_15
    .array-data 4
        0x0
        0x7
        0x0
        0x8
        0x0
        0x9
        0xff
        0xff
        0x0
        0x0
        0x0
        0x0
        0x0
        0xa
        0x0
        0xb
    .end array-data

    :array_16
    .array-data 4
        0x0
        0x7
        0x0
        0x8
        0x0
        0x9
        0xff
        0xff
        0x0
        0x0
        0x0
        0x0
        0x0
        0xa
        0x0
        0xb
    .end array-data

    :array_17
    .array-data 4
        0x0
        0x7
        0x0
        0x8
        0x0
        0x9
        0xff
        0xff
        0x0
        0x0
        0x0
        0x0
        0x0
        0xa
        0x0
        0xb
    .end array-data

    :array_18
    .array-data 4
        0x0
        0x7
        0x0
        0x8
        0x0
        0x9
        0xff
        0xff
        0x0
        0x0
        0x0
        0x0
        0x0
        0xa
        0x0
        0xb
    .end array-data

    :array_19
    .array-data 4
        0x0
        0x7
        0x0
        0x8
        0x0
        0x9
        0xff
        0xff
        0x0
        0x0
        0x0
        0x0
        0x0
        0xa
        0x0
        0xb
    .end array-data

    :array_1a
    .array-data 4
        0x0
        0x7
        0x0
        0x8
        0x0
        0x9
        0xff
        0xff
        0x0
        0x0
        0x0
        0x0
        0x0
        0xa
        0x0
        0xb
    .end array-data

    :array_1b
    .array-data 4
        0x0
        0x7
        0x0
        0x8
        0x0
        0x9
        0xff
        0xff
        0x0
        0x0
        0x0
        0x0
        0x0
        0xa
        0x0
        0xb
    .end array-data

    :array_1c
    .array-data 4
        0x0
        0x7
        0x0
        0x8
        0x0
        0x9
        0xff
        0xff
        0x0
        0x0
        0x0
        0x0
        0x0
        0xa
        0x0
        0xb
    .end array-data

    :array_1d
    .array-data 4
        0x0
        0x7
        0x0
        0x8
        0x0
        0x9
        0xff
        0xff
        0x0
        0x0
        0x0
        0x0
        0x0
        0xa
        0x0
        0xb
    .end array-data

    :array_1e
    .array-data 4
        0x0
        0xc
        0x0
        0xd
        0x0
        0xe
        0xff
        0xff
        0x0
        0x0
        0x0
        0x0
        0x0
        0xf
        0x0
        0x10
    .end array-data
.end method

.method public static a(I)Ljava/lang/String;
    .locals 5

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/r1/b/e;->b:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 2
    iget v4, v3, Lcom/e39/ak/e39ibus/app/r1/b/i;->a:I

    if-ne v4, p0, :cond_0

    .line 3
    iget-object p0, v3, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 4
    :cond_1
    sget-object p0, Lcom/e39/ak/e39ibus/app/r1/b/e;->b:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    aget-object p0, p0, v0

    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0
.end method

.method public static b(I)Ljava/lang/String;
    .locals 5

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/r1/b/e;->d:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 2
    iget v4, v3, Lcom/e39/ak/e39ibus/app/r1/b/i;->a:I

    if-ne v4, p0, :cond_0

    .line 3
    iget-object p0, v3, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 4
    :cond_1
    sget-object p0, Lcom/e39/ak/e39ibus/app/r1/b/e;->d:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    aget-object p0, p0, v0

    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0
.end method

.method public static c(II)[Ljava/lang/String;
    .locals 9

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/r1/b/e;->f:[Lcom/e39/ak/e39ibus/app/r1/b/j;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const-string v4, ";"

    const/4 v5, 0x1

    const-string v6, ""

    if-ge v3, v1, :cond_3

    aget-object v7, v0, v3

    .line 2
    iget v8, v7, Lcom/e39/ak/e39ibus/app/r1/b/j;->a:I

    if-ne v8, p0, :cond_2

    const/4 p0, 0x0

    :goto_1
    const/16 v0, 0x8

    if-ge p0, v0, :cond_3

    shl-int v0, v5, p0

    and-int v1, p1, v0

    if-ne v1, v0, :cond_0

    .line 3
    iget-object v0, v7, Lcom/e39/ak/e39ibus/app/r1/b/j;->b:[I

    mul-int/lit8 v1, p0, 0x2

    add-int/2addr v1, v5

    aget v0, v0, v1

    goto :goto_2

    .line 4
    :cond_0
    iget-object v0, v7, Lcom/e39/ak/e39ibus/app/r1/b/j;->b:[I

    mul-int/lit8 v1, p0, 0x2

    aget v0, v0, v1

    :goto_2
    if-eqz v0, :cond_1

    const/16 v1, 0xff

    if-eq v0, v1, :cond_1

    .line 5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/r1/b/e;->b(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 6
    :cond_3
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_4

    .line 7
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result p0

    sub-int/2addr p0, v5

    invoke-virtual {v6, v2, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 8
    :cond_4
    invoke-virtual {v6, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static d(I)Ljava/lang/String;
    .locals 5

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/r1/b/e;->a:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 2
    iget v4, v3, Lcom/e39/ak/e39ibus/app/r1/b/i;->a:I

    if-ne v4, p0, :cond_0

    .line 3
    iget-object p0, v3, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 4
    :cond_1
    sget-object p0, Lcom/e39/ak/e39ibus/app/r1/b/e;->a:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    aget-object p0, p0, v0

    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0
.end method

.method public static e(I)Ljava/lang/String;
    .locals 5

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/r1/b/e;->c:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 2
    iget v4, v3, Lcom/e39/ak/e39ibus/app/r1/b/i;->a:I

    if-ne v4, p0, :cond_0

    .line 3
    iget-object p0, v3, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 4
    :cond_1
    sget-object p0, Lcom/e39/ak/e39ibus/app/r1/b/e;->c:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    aget-object p0, p0, v0

    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0
.end method

.method public static f(II)[Ljava/lang/String;
    .locals 9

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/r1/b/e;->e:[Lcom/e39/ak/e39ibus/app/r1/b/j;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const-string v4, ";"

    const/4 v5, 0x1

    const-string v6, ""

    if-ge v3, v1, :cond_3

    aget-object v7, v0, v3

    .line 2
    iget v8, v7, Lcom/e39/ak/e39ibus/app/r1/b/j;->a:I

    if-ne v8, p0, :cond_2

    const/4 p0, 0x0

    :goto_1
    const/16 v0, 0x8

    if-ge p0, v0, :cond_3

    shl-int v0, v5, p0

    and-int v1, p1, v0

    if-ne v1, v0, :cond_0

    .line 3
    iget-object v0, v7, Lcom/e39/ak/e39ibus/app/r1/b/j;->b:[I

    mul-int/lit8 v1, p0, 0x2

    add-int/2addr v1, v5

    aget v0, v0, v1

    goto :goto_2

    .line 4
    :cond_0
    iget-object v0, v7, Lcom/e39/ak/e39ibus/app/r1/b/j;->b:[I

    mul-int/lit8 v1, p0, 0x2

    aget v0, v0, v1

    :goto_2
    if-eqz v0, :cond_1

    const/16 v1, 0xff

    if-eq v0, v1, :cond_1

    .line 5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/e39/ak/e39ibus/app/r1/b/e;->e(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 6
    :cond_3
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_4

    .line 7
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result p0

    sub-int/2addr p0, v5

    invoke-virtual {v6, v2, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 8
    :cond_4
    invoke-virtual {v6, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static g(I)I
    .locals 2

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/r1/b/e;->b:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    if-le p0, v1, :cond_0

    .line 2
    array-length p0, v0

    add-int/lit8 p0, p0, -0x1

    aget-object p0, v0, p0

    iget p0, p0, Lcom/e39/ak/e39ibus/app/r1/b/i;->a:I

    return p0

    .line 3
    :cond_0
    aget-object p0, v0, p0

    iget p0, p0, Lcom/e39/ak/e39ibus/app/r1/b/i;->a:I

    return p0
.end method
