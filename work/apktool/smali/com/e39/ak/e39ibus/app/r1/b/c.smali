.class public Lcom/e39/ak/e39ibus/app/r1/b/c;
.super Ljava/lang/Object;
.source "CodesIHKA.java"


# static fields
.field private static final a:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final b:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final c:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final d:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final e:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final f:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final g:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final h:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final i:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final j:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final k:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final l:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final m:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final n:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final o:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final p:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final q:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final r:[Lcom/e39/ak/e39ibus/app/r1/b/i;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    const/16 v0, 0xa

    new-array v1, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 1
    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v3, 0x11

    const-string v4, "Innenraumtemperaturfuehler"

    invoke-direct {v2, v3, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v4, 0x0

    aput-object v2, v1, v4

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x12

    const-string v6, "Aussentemperatur"

    invoke-direct {v2, v5, v6}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v6, 0x1

    aput-object v2, v1, v6

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v7, 0x13

    const-string v8, "Verdampferfuehler"

    invoke-direct {v2, v7, v8}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v8, 0x2

    aput-object v2, v1, v8

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x14

    const-string v10, "Waermetauscherfuehler"

    invoke-direct {v2, v9, v10}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v10, 0x3

    aput-object v2, v1, v10

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v11, 0x21

    const-string v12, "Solarsensor links"

    invoke-direct {v2, v11, v12}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v11, 0x4

    aput-object v2, v1, v11

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v12, 0x22

    const-string v13, "Solarsensor rechts"

    invoke-direct {v2, v12, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v12, 0x5

    aput-object v2, v1, v12

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x31

    const-string v14, "Temperatur-Mischklappenmotor oder Potentiometer links"

    invoke-direct {v2, v13, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v13, 0x6

    aput-object v2, v1, v13

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v14, 0x32

    const-string v15, "Temperatur-Mischklappenmotor oder Potentiometer rechts"

    invoke-direct {v2, v14, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v14, 0x7

    aput-object v2, v1, v14

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v15, 0x33

    const-string v9, "Luftverteilungsklappenmotor oder Potentiometer"

    invoke-direct {v2, v15, v9}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x8

    aput-object v2, v1, v9

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v15, 0xff

    const-string v7, "unbekannter Fehlerort"

    invoke-direct {v2, v15, v7}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v7, 0x9

    aput-object v2, v1, v7

    sput-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->a:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v1, 0x44

    new-array v1, v1, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 2
    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v15, "Belueftungsklappenmotor links IHKA"

    invoke-direct {v2, v4, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v4

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v15, "Belueftungsklappenmotor rechts IHKA"

    invoke-direct {v2, v6, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v6

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v15, "Umluftklappenmotor IHKA"

    invoke-direct {v2, v8, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v8

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v15, "Entfrostungsklappenmotor IHKA"

    invoke-direct {v2, v10, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v10

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v15, "Fussraumklappenmotor links IHKA"

    invoke-direct {v2, v11, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v11

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v15, "Fussraumklappenmotor rechts IHKA"

    invoke-direct {v2, v12, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v12

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v15, "Schichtungsklappenmotor links IHKA"

    invoke-direct {v2, v13, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v13

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v15, "Schichtungsklappenmotor rechts IHKA"

    invoke-direct {v2, v14, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v14

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v15, "Fondraumklappenmotor IHKA"

    invoke-direct {v2, v9, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v9

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v15, "frei 0x09"

    invoke-direct {v2, v7, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v7

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v15, "Frischluftklappenmotor IHKA"

    invoke-direct {v2, v0, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v0

    new-instance v2, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v15, 0xb

    const-string v0, "Frischluftklappenmotor"

    invoke-direct {v2, v15, v0}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v2, v1, v15

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0xc

    const-string v15, "Zentralantrieb"

    invoke-direct {v0, v2, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v2

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v15, 0xd

    const-string v2, "Geblaesepotentiometer links IHKA"

    invoke-direct {v0, v15, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v15

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0xe

    const-string v15, "Geblaesepotentiometer rechts IHKA"

    invoke-direct {v0, v2, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v2

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v15, 0xf

    const-string v2, "AUC Sensor"

    invoke-direct {v0, v15, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v15

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x10

    const-string v15, "Waermetauscherfuehler links"

    invoke-direct {v0, v2, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v2

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v15, "Waermetauscherfuehler rechts"

    invoke-direct {v0, v3, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v3

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v15, "Verdampferfuehler"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v15, "Innenraumtemperaturfuehler"

    const/16 v5, 0x13

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Geblaesepotentiometer"

    const/16 v15, 0x14

    invoke-direct {v0, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v15

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x15

    const-string v15, "Klemme 30"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x16

    const-string v15, "Potentiometer Luftverteilung"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x17

    const-string v15, "Innenfuehlergeblaese"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v15, 0x18

    const-string v5, "frei 0x018"

    invoke-direct {v0, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x18

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x19

    const-string v15, "AUC Heizung"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1a

    const-string v15, "DME-KO"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1b

    const-string v15, "DME-AC"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1c

    const-string v15, "frei 0x1C"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1d

    const-string v15, "Fondraumschalter"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1e

    const-string v15, "frei 0x1E"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1f

    const-string v15, "frei 0x1F"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x20

    const-string v15, "Belueftungstemperaturfuehler links IHKA"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x21

    const-string v15, "Belueftungstemperaturfuehler rechts IHKA"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x22

    const-string v15, "Schichtungspotentiometer vorne IHKA"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x23

    const-string v15, "Schichtungspotentiometer hinten IHKA"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x24

    const-string v15, "LED Heckscheibenheizung"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x25

    const-string v15, "LED Klima"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x26

    const-string v15, "LED Umluft"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x27

    const-string v15, "frei 0x27"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x28

    const-string v15, "AUC Heizung"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x29

    const-string v15, "Relais Zusatzluefter"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2a

    const-string v15, "Relais Frontscheibenheizung"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2b

    const-string v15, "Relais Heckscheibenheizung"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2c

    const-string v15, "Magnetkupplung Klimakompressor"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2d

    const-string v15, "Zusatzwasserpumpe"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2e

    const-string v15, "Wasserventil links"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2f

    const-string v15, "Wasserventil rechts"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x30

    const-string v15, "Standheizung Sperrventil"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x31

    const-string v15, "Standheizung Weckleitung"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x32

    const-string v15, "Stellgroesse Y links"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x33

    const-string v15, "Stellgroesse Y rechts"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x34

    const-string v15, "Waermetauschersolltemperatur links"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x35

    const-string v15, "Waermetauschersolltemperatur rechts"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x36

    const-string v15, "Aussentemperatur"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x37

    const-string v15, "Fahrzeuggeschwindigkeit"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x38

    const-string v15, "Kuehlwassertemperatur"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x39

    const-string v15, "Motordrehzahl"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3a

    const-string v15, "Klemme 58 g"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3b

    const-string v15, "Motorhaube offen"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3c

    const-string v15, "Rueckwaertsgang eingelegt"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3d

    const-string v15, "Motor laeuft"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3e

    const-string v15, "Standlueftung ein/aus"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3f

    const-string v15, "Standheizung ein/aus"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x40

    const-string v15, "AUC Sensor"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x41

    const-string v15, "Eichschalter"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x42

    const-string v15, "Geblaesesteuerspannung"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0xff

    const-string v15, "unbekannter Fehlerort"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x43

    aput-object v0, v1, v5

    sput-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->b:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v0, 0x44

    new-array v0, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 3
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Belueftungsklappenmotor links"

    invoke-direct {v1, v4, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Belueftungsklappenmotor rechts"

    invoke-direct {v1, v6, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Umluftklappenmotor"

    invoke-direct {v1, v8, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v8

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Entfrostungsklappenmotor"

    invoke-direct {v1, v10, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v10

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Fussraumklappenmotor links"

    invoke-direct {v1, v11, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v11

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Fussraumklappenmotor rechts"

    invoke-direct {v1, v12, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Schichtungsklappenmotor links"

    invoke-direct {v1, v13, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Schichtungsklappenmotor rechts"

    invoke-direct {v1, v14, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v14

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Fondraumklappenmotor"

    invoke-direct {v1, v9, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x09"

    invoke-direct {v1, v7, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Frischluftklappenmotor"

    const/16 v15, 0xa

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Frischluftklappenmotor IHKR"

    const/16 v15, 0xb

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Zentralantrieb IHKR"

    const/16 v15, 0xc

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Geblaesepotentiometer links"

    const/16 v15, 0xd

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Geblaesepotentiometer rechts"

    const/16 v15, 0xe

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "AUC Sensor"

    const/16 v15, 0xf

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Waermetauscherfuehler links"

    invoke-direct {v1, v2, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Waermetauscherfuehler rechts"

    invoke-direct {v1, v3, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Verdampferfuehler"

    const/16 v15, 0x12

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Innenraumtemperaturfuehler"

    const/16 v15, 0x13

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Geblaesepotentiometer IHKR"

    const/16 v15, 0x14

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x15

    const-string v15, "Klemme 30"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x16

    const-string v15, "Potentiometer Luftverteilung IHKR"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Innenfuehlergeblaese"

    const/16 v15, 0x17

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x18

    const-string v15, "frei 0x18"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x19

    const-string v15, "AUC Heizung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1a

    const-string v15, "DME-KO"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1b

    const-string v15, "DME-AC"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1c

    const-string v15, "frei 0x1C"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1d

    const-string v15, "Fondraumschalter"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1e

    const-string v15, "frei 0x1E"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1f

    const-string v15, "frei 0x1F"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x20

    const-string v15, "Belueftungstemperaturfuehler links"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x21

    const-string v15, "Belueftungstemperaturfuehler rechts"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x22

    const-string v15, "Schichtungspotentiometer vorne"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x23

    const-string v15, "Schichtungspotentiometer hinten"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x24

    const-string v15, "LED Heckscheibenheizung IHKR"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x25

    const-string v15, "LED Klima IHKR"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x26

    const-string v15, "LED Umluft IHKR"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x27

    const-string v15, "frei 0x27"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x28

    const-string v15, "AUC Heizung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x29

    const-string v15, "Relais Zusatzluefter"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2a

    const-string v15, "Relais Frontscheibenheizung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2b

    const-string v15, "Relais Heckscheibenheizung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2c

    const-string v15, "Magnetkupplung Klimakompressor"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2d

    const-string v15, "Zusatzwasserpumpe"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2e

    const-string v15, "Wasserventil links"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2f

    const-string v15, "Wasserventil rechts"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x30

    const-string v15, "Standheizung Sperrventil"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x31

    const-string v15, "Standheizung Weckleitung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x32

    const-string v15, "Stellgroesse Y links"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x33

    const-string v15, "Stellgroesse Y rechts"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x34

    const-string v15, "Waermetauschersolltemperatur links"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x35

    const-string v15, "Waermetauschersolltemperatur rechts"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x36

    const-string v15, "Aussentemperatur"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x37

    const-string v15, "Fahrzeuggeschwindigkeit"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x38

    const-string v15, "Kuehlwassertemperatur"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x39

    const-string v15, "Motordrehzahl"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3a

    const-string v15, "Klemme 58 g"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3b

    const-string v15, "Motorhaube offen"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3c

    const-string v15, "Rueckwaertsgang eingelegt"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3d

    const-string v15, "Motor laeuft"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3e

    const-string v15, "Standlueftung ein/aus"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3f

    const-string v15, "Standheizung ein/aus"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x40

    const-string v15, "AUC Sensor"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x41

    const-string v15, "Eichschalter IHKR"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x42

    const-string v15, "Geblaesesteuerspannung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0xff

    const-string v15, "unbekannter Fehlerort"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x43

    aput-object v1, v0, v5

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/c;->c:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v0, 0x47

    new-array v0, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 4
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Belueftungsklappenmotor links"

    invoke-direct {v1, v4, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Belueftungsklappenmotor rechts"

    invoke-direct {v1, v6, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Umluftklappenmotor"

    invoke-direct {v1, v8, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v8

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Entfrostungsklappenmotor"

    invoke-direct {v1, v10, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v10

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Fussraumklappenmotor links"

    invoke-direct {v1, v11, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v11

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Fussraumklappenmotor rechts"

    invoke-direct {v1, v12, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Schichtungsklappenmotor links"

    invoke-direct {v1, v13, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Schichtungsklappenmotor rechts"

    invoke-direct {v1, v14, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v14

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Fondraumklappenmotor"

    invoke-direct {v1, v9, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x09"

    invoke-direct {v1, v7, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Frischluftklappenmotor"

    const/16 v15, 0xa

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x0B"

    const/16 v15, 0xb

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Innenraumtemperaturfuehler"

    const/16 v15, 0xc

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Verdampferfuehler"

    const/16 v15, 0xd

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Waermetauscherfuehler rechts"

    const/16 v15, 0xe

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Waermetauscherfuehler links"

    const/16 v15, 0xf

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x10"

    invoke-direct {v1, v2, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x11"

    invoke-direct {v1, v3, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x12"

    const/16 v15, 0x12

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x13"

    const/16 v15, 0x13

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Schichtungspotentiometer hinten"

    const/16 v15, 0x14

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x15

    const-string v15, "Schichtungspotentiometer vorne"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x16

    const-string v15, "Belueftungstemperaturfuehler rechts"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Belueftungstemperaturfuehler links"

    const/16 v15, 0x17

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x18

    const-string v15, "frei 0x18"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x19

    const-string v15, "frei 0x19"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1a

    const-string v15, "frei 0x1A"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1b

    const-string v15, "frei 0x1B"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1c

    const-string v15, "frei 0x1C"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1d

    const-string v15, "frei 0x1D"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1e

    const-string v15, "frei 0x1E"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1f

    const-string v15, "frei 0x1F"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x20

    const-string v15, "frei 0x20"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x21

    const-string v15, "frei 0x21"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x22

    const-string v15, "frei 0x22"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x23

    const-string v15, "frei 0x23"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x24

    const-string v15, "frei 0x24"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x25

    const-string v15, "frei 0x25"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x26

    const-string v15, "frei 0x26"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x27

    const-string v15, "frei 0x27"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x28

    const-string v15, "frei 0x28"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x29

    const-string v15, "Relais Zusatzluefter"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2a

    const-string v15, "Relais Frontscheibenheizung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2b

    const-string v15, "Relais Heckscheibenheizung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2c

    const-string v15, "Magnetkupplung Klimakompressor"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2d

    const-string v15, "Zusatzwasserpumpe"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2e

    const-string v15, "Wasserventil links"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2f

    const-string v15, "Wasserventil rechts"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x30

    const-string v15, "Standheizung Sperrventil"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x31

    const-string v15, "frei 0x31"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x32

    const-string v15, "frei 0x32"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x33

    const-string v15, "frei 0x33"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x34

    const-string v15, "frei 0x34"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x35

    const-string v15, "frei 0x35"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x36

    const-string v15, "frei 0x36"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x37

    const-string v15, "frei 0x37"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x38

    const-string v15, "frei 0x38"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x39

    const-string v15, "frei 0x39"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3a

    const-string v15, "frei 0x3A"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3b

    const-string v15, "frei 0x3B"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3c

    const-string v15, "frei 0x3C"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3d

    const-string v15, "frei 0x3D"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3e

    const-string v15, "frei 0x3E"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3f

    const-string v15, "frei 0x3F"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x40

    const-string v15, "AUC Sensor"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x41

    const-string v15, "frei 0x41"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x42

    const-string v15, "Geblaesesteuerspannung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x43

    const-string v15, "frei 0x43"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x44

    const-string v15, "frei 0x44"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x45

    const-string v15, "frei 0x45"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0xff

    const-string v15, "unbekannter Fehlerort"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x46

    aput-object v1, v0, v5

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/c;->d:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v0, 0x47

    new-array v0, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 5
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Belueftungsklappenmotor links"

    invoke-direct {v1, v4, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Belueftungsklappenmotor rechts"

    invoke-direct {v1, v6, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Umluftklappenmotor"

    invoke-direct {v1, v8, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v8

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Entfrostungsklappenmotor"

    invoke-direct {v1, v10, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v10

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Fussraumklappenmotor links"

    invoke-direct {v1, v11, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v11

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Fussraumklappenmotor rechts"

    invoke-direct {v1, v12, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Schichtungsklappenmotor links"

    invoke-direct {v1, v13, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Schichtungsklappenmotor rechts"

    invoke-direct {v1, v14, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v14

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Fondraumklappenmotor"

    invoke-direct {v1, v9, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x09"

    invoke-direct {v1, v7, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Frischluftklappenmotor"

    const/16 v15, 0xa

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x0B"

    const/16 v15, 0xb

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Innenraumtemperaturfuehler"

    const/16 v15, 0xc

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Verdampferfuehler"

    const/16 v15, 0xd

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Waermetauscherfuehler rechts"

    const/16 v15, 0xe

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Waermetauscherfuehler links"

    const/16 v15, 0xf

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x10"

    invoke-direct {v1, v2, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Drucksensor"

    invoke-direct {v1, v3, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x12"

    const/16 v15, 0x12

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Solarsensor rechts"

    const/16 v15, 0x13

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Schichtungspotentiometer hinten"

    const/16 v15, 0x14

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x15

    const-string v15, "Schichtungspotentiometer vorne"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x16

    const-string v15, "Belueftungstemperaturfuehler rechts"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Belueftungstemperaturfuehler links"

    const/16 v15, 0x17

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x18

    const-string v15, "frei 0x18"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x19

    const-string v15, "frei 0x19"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1a

    const-string v15, "frei 0x1A"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1b

    const-string v15, "Solarsensor links"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1c

    const-string v15, "frei 0x1C"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1d

    const-string v15, "frei 0x1D"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1e

    const-string v15, "frei 0x1E"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1f

    const-string v15, "frei 0x1F"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x20

    const-string v15, "Zuheizer"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x21

    const-string v15, "Standheizung Unterspannung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x22

    const-string v15, "Standheizung Stoerung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x23

    const-string v15, "frei 0x23"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x24

    const-string v15, "frei 0x24"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x25

    const-string v15, "frei 0x25"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x26

    const-string v15, "frei 0x26"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x27

    const-string v15, "frei 0x27"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x28

    const-string v15, "frei 0x28"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x29

    const-string v15, "Relais Zusatzluefter"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2a

    const-string v15, "Relais Frontscheibenheizung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2b

    const-string v15, "Relais Heckscheibenheizung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2c

    const-string v15, "Magnetkupplung Klimakompressor"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2d

    const-string v15, "Zusatzwasserpumpe"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2e

    const-string v15, "Wasserventil links"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2f

    const-string v15, "Wasserventil rechts"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x30

    const-string v15, "Standheizung Sperrventil"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x31

    const-string v15, "frei 0x31"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x32

    const-string v15, "frei 0x32"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x33

    const-string v15, "frei 0x33"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x34

    const-string v15, "frei 0x34"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x35

    const-string v15, "frei 0x35"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x36

    const-string v15, "frei 0x36"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x37

    const-string v15, "frei 0x37"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x38

    const-string v15, "frei 0x38"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x39

    const-string v15, "frei 0x39"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3a

    const-string v15, "frei 0x3A"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3b

    const-string v15, "frei 0x3B"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3c

    const-string v15, "frei 0x3C"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3d

    const-string v15, "frei 0x3D"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3e

    const-string v15, "frei 0x3E"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x3f

    const-string v15, "frei 0x3F"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x40

    const-string v15, "AUC Sensor"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x41

    const-string v15, "frei 0x41"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x42

    const-string v15, "Geblaesesteuerspannung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x43

    const-string v15, "frei 0x43"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x44

    const-string v15, "frei 0x44"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x45

    const-string v15, "frei 0x45"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0xff

    const-string v15, "unbekannter Fehlerort"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x46

    aput-object v1, v0, v5

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/c;->e:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v0, 0x30

    new-array v0, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 6
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Belueftungsklappenmotor"

    invoke-direct {v1, v4, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Umluftklappenmotor"

    invoke-direct {v1, v6, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Fussraumklappenmotor"

    invoke-direct {v1, v8, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v8

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Entfrostungsklappenmotor"

    invoke-direct {v1, v10, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v10

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Fondraumklappenmotor"

    invoke-direct {v1, v11, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v11

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Frischluftklappenmotor"

    invoke-direct {v1, v12, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Latentwaermespeicher Temperaturfuehler"

    invoke-direct {v1, v13, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Waermetauscherfuehler links"

    invoke-direct {v1, v14, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v14

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Waermetauscherfuehler rechts"

    invoke-direct {v1, v9, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Verdampferfuehler"

    invoke-direct {v1, v7, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "AUC Sensor"

    const/16 v15, 0xa

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Klemme 30"

    const/16 v15, 0xb

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x0C"

    const/16 v15, 0xc

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Innenraumtemperaturfuehler"

    const/16 v15, 0xd

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "AUC Heizung"

    const/16 v15, 0xe

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Relais Zusatzluefter"

    const/16 v15, 0xf

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Relais Spritzduesenheizung"

    invoke-direct {v1, v2, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Relais Heckscheibenheizung"

    invoke-direct {v1, v3, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Magnetkupplung Klimakompressor"

    const/16 v15, 0x12

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "DME-KO"

    const/16 v15, 0x13

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "DME-AC"

    const/16 v15, 0x14

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x15

    const-string v15, "Zusatzwasserpumpe"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x16

    const-string v15, "Wasserventil links"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Wasserventil rechts"

    const/16 v15, 0x17

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x18

    const-string v15, "Standheizung Sperrventil, Latentwaermespeicher Umschaltventil"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x19

    const-string v15, "Standheizung Weckleitung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1a

    const-string v15, "Geblaesesteuerspannung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1b

    const-string v15, "Stellgroesse Y links"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1c

    const-string v15, "Stellgroesse Y rechts"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1d

    const-string v15, "Waermetauschersolltemperatur links"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1e

    const-string v15, "Waermetauschersolltemperatur rechts"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1f

    const-string v15, "Aussentemperatur"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x20

    const-string v15, "Fahrzeuggeschwindigkeit"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x21

    const-string v15, "Kuehlwassertemperatur"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x22

    const-string v15, "Motordrehzahl"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x23

    const-string v15, "Klemme 58g"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x24

    const-string v15, "LCD Hinterleuchtung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x25

    const-string v15, "Latentwaermespeicher Absperrventil"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x26

    const-string v15, "Motor laeuft"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x27

    const-string v15, "Standlueftung ein/aus"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v15, "Standheizung ein/aus"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x28

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x29

    const-string v15, "Zuheizer"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2a

    const-string v15, "Innenfuehlergeblaese"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2b

    const-string v15, "Versorgungsspannung Fondraumpotentiometer"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2c

    const-string v15, "frei 0x2C"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2d

    const-string v15, "Fondraumpotentiometer"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2e

    const-string v15, "Drucksensor"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2f

    const-string v15, "unbekannter Fehlerort"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/c;->f:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v0, 0x36

    new-array v0, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 7
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Belueftungsklappenmotor"

    invoke-direct {v1, v4, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Staudruckklappenmotor"

    invoke-direct {v1, v6, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Fussraumklappenmotor"

    invoke-direct {v1, v8, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v8

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Entfrostungsklappenmotor"

    invoke-direct {v1, v10, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v10

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Fondraumklappenmotor"

    invoke-direct {v1, v11, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v11

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Frischluft/Umluftklappenmotor"

    invoke-direct {v1, v12, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Reserve-Motor"

    invoke-direct {v1, v13, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Geblaesesteuerspannung"

    invoke-direct {v1, v14, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v14

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Innenraumtemperaturfuehler im Bedienteil"

    invoke-direct {v1, v9, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Phototransistor im Bedienteil"

    invoke-direct {v1, v7, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "AUC Sensor"

    const/16 v15, 0xa

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Waermetauscherfuehler rechts"

    const/16 v15, 0xb

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Latentwaermespeicher Temperaturfuehler"

    const/16 v15, 0xc

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Beschlagsensor"

    const/16 v15, 0xd

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Fondraumpotentiometer"

    const/16 v15, 0xe

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Fondgeblaese"

    const/16 v15, 0xf

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Klemme 30"

    invoke-direct {v1, v2, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Solarsensor rechts"

    invoke-direct {v1, v3, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Verdampferfuehler"

    const/16 v15, 0x12

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Waermetauscherfuehler links"

    const/16 v15, 0x13

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Solarsensor links"

    const/16 v15, 0x14

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x15

    const-string v15, "Drucksensor"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x16

    const-string v15, "Versorgungsspannung Fondraumpotentiometer"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "AUC Heizung"

    const/16 v15, 0x17

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x18

    const-string v15, "Relais Zusatzluefter"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x19

    const-string v15, "Relais Spritzduesenheizung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1a

    const-string v15, "Relais Heckscheibenheizung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1b

    const-string v15, "Magnetkupplung Klimakompressor"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1c

    const-string v15, "frei 28"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1d

    const-string v15, "frei 29"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1e

    const-string v15, "Zusatzwasserpumpe"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1f

    const-string v15, "Wasserventil links"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x20

    const-string v15, "Wasserventil rechts"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x21

    const-string v15, "Standheizung Sperrventil, Latentwaermespeicher Umschaltventil"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x22

    const-string v15, "frei 34"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x23

    const-string v15, "Geblaesesteuerspannung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x24

    const-string v15, "Stellgroesse Y links"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x25

    const-string v15, "Stellgroesse Y rechts"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x26

    const-string v15, "Waermetauschersolltemperatur links"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x27

    const-string v15, "Waermetauschersolltemperatur rechts"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v15, "Aussentemperatur"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x28

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x29

    const-string v15, "Fahrzeuggeschwindigkeit"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2a

    const-string v15, "Kuehlwassertemperatur"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2b

    const-string v15, "Motordrehzahl"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2c

    const-string v15, "Klemme 58g"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2d

    const-string v15, "LCD Hinterleuchtung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2e

    const-string v15, "Latentwaermespeicher Absperrventil"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2f

    const-string v15, "Motor laeuft"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x30

    const-string v15, "Standlueftung ein/aus"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x31

    const-string v15, "Standheizung ein/aus"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x32

    const-string v15, "Zuheizer"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x33

    const-string v15, "Innenfuehlergeblaese"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x34

    const-string v15, "Energiesparmode aktiviert"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x35

    const-string v15, "unbekannter Fehlerort"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/c;->g:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v0, 0x13

    new-array v1, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 8
    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Frischluftklappenmotor"

    const/16 v15, 0xb

    invoke-direct {v0, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v4

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Sollwertsteller links"

    const/16 v15, 0xd

    invoke-direct {v0, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v6

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Sollwertsteller rechts"

    const/16 v15, 0xe

    invoke-direct {v0, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v8

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Waermetauscherfuehler links"

    invoke-direct {v0, v2, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v10

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Waermetauscherfuehler rechts"

    invoke-direct {v0, v3, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v11

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x20

    const-string v15, "Fussraumtemperaturfuehler links"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v12

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x21

    const-string v15, "Fussraumtemperaturfuehler rechts"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v13

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x24

    const-string v15, "Heckscheibenheizung Taste mit LED"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v14

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x26

    const-string v15, "Umluft Taste mit LED"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v9

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2a

    const-string v15, "Relais Spritzduesenheizung"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v7

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2b

    const-string v15, "Relais Heckscheibenheizung"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0xa

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2d

    const-string v15, "Zusatzwasserpumpe"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0xb

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2e

    const-string v15, "Wasserventil links"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0xc

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2f

    const-string v15, "Wasserventil rechts"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0xd

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x30

    const-string v15, "Standheizung Sperrventil, Latentwaermespeicher Umschaltventil"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0xe

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x31

    const-string v15, "Standheizung Weckleitung, Latentwaermespeicher Geblaeserelais"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0xf

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x32

    const-string v15, "Latentwaermespeicher Temperaturfuehler"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v2

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x33

    const-string v15, "Latentwaermespeicher Absperrventil"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v3

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0xff

    const-string v15, "unbekannter Fehlerort"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x12

    aput-object v0, v1, v5

    sput-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->h:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v0, 0x25

    new-array v0, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 9
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x00"

    invoke-direct {v1, v4, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Frischluftklappenmotor"

    invoke-direct {v1, v6, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Innenraumtemperaturfuehler ( Fussraum )"

    invoke-direct {v1, v8, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v8

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Waermetauscherfuehler"

    invoke-direct {v1, v10, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v10

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Verdampferfuehler"

    invoke-direct {v1, v11, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v11

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Drucksensor"

    invoke-direct {v1, v12, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Latentwaermespeicher Temperaturfuehler"

    invoke-direct {v1, v13, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Klemme 30"

    invoke-direct {v1, v14, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v14

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Geblaesepotentiometer"

    invoke-direct {v1, v9, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Sollwertsteller"

    invoke-direct {v1, v7, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Relais Zusatzluefter"

    const/16 v15, 0xa

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Relais Spritzduesenheizung"

    const/16 v15, 0xb

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Relais Heckscheibenheizung"

    const/16 v15, 0xc

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Magnetkupplung Klimakompressor"

    const/16 v15, 0xd

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Zusatzwasserpumpe"

    const/16 v15, 0xe

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Wasserventil"

    const/16 v15, 0xf

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Standheizung Sperrventil"

    invoke-direct {v1, v2, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Standheizung Weckleitung"

    invoke-direct {v1, v3, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Latentwaermespeicher Absperrventil"

    const/16 v15, 0x12

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Zuheizer"

    const/16 v15, 0x13

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Geblaesesteuerspannung"

    const/16 v15, 0x14

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x15

    const-string v15, "Versorgungsspannung Sensor"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x16

    const-string v15, "Stellgroesse Y"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Waermetauschersolltemperatur"

    const/16 v15, 0x17

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x18

    const-string v15, "DME-KO"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x19

    const-string v15, "DME-AC"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1a

    const-string v15, "Aussentemperatur"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1b

    const-string v15, "Fahrzeuggeschwindigkeit"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1c

    const-string v15, "Kuehlwassertemperatur"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1d

    const-string v15, "Motordrehzahl"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1e

    const-string v15, "Klemme 58g"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1f

    const-string v15, "frei 0x1F"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x20

    const-string v15, "Motor laeuft"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x21

    const-string v15, "Standlueftung ein/aus"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x22

    const-string v15, "Standheizung ein/aus"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x23

    const-string v15, "Energiesparmode aktiviert"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0xff

    const-string v15, "unbekannter Fehlerort"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x24

    aput-object v1, v0, v5

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/c;->i:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v0, 0x35

    new-array v0, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 10
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Belueftungsklappenmotor"

    invoke-direct {v1, v4, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Entfrostungsklappenmotor"

    invoke-direct {v1, v6, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Fussraumklappenmotor"

    invoke-direct {v1, v8, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v8

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Frischluft/Umluftklappenmotor links"

    invoke-direct {v1, v10, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v10

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Frischluft/Umluftklappenmotor rechts"

    invoke-direct {v1, v11, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v11

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 5"

    invoke-direct {v1, v12, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Drucksensor, AUC Versorgung"

    invoke-direct {v1, v13, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 7"

    invoke-direct {v1, v14, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v14

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 8"

    invoke-direct {v1, v9, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 9"

    invoke-direct {v1, v7, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 10"

    const/16 v15, 0xa

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Verdampferfuehler"

    const/16 v15, 0xb

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 12"

    const/16 v15, 0xc

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Waermetauscherfuehler"

    const/16 v15, 0xd

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 14"

    const/16 v15, 0xe

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 15"

    const/16 v15, 0xf

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 16"

    invoke-direct {v1, v2, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 17"

    invoke-direct {v1, v3, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Innenraumtemperaturfuehler"

    const/16 v15, 0x12

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 19"

    const/16 v15, 0x13

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 20"

    const/16 v15, 0x14

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x15

    const-string v15, "Relais Heckscheibenheizung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x16

    const-string v15, "Zuheizer, Relais Frontscheibenheizung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Zusatzwasserpumpe"

    const/16 v15, 0x17

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x18

    const-string v15, "Wasserventil"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x19

    const-string v15, "Geblaesesteuerspannung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1a

    const-string v15, "Innenfuehlergeblaese"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1b

    const-string v15, "Kommunikation mit dem Zuheizer"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1c

    const-string v15, "AUC Sensor"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1d

    const-string v15, "Drucksensor"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1e

    const-string v15, "AUC Heizung"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1f

    const-string v15, "Latentwaermespeicher Umschaltventil"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x20

    const-string v15, "Latentwaermespeicher Absperrventil"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x21

    const-string v15, "Solarsensor oder Latentwaermespeicher Temperaturfuehler"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x22

    const-string v15, "frei 34"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x23

    const-string v15, "frei 35"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x24

    const-string v15, "frei 36"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x25

    const-string v15, "frei 37"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x26

    const-string v15, "frei 38"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x27

    const-string v15, "frei 39"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x28

    const-string v15, "frei 40"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x29

    const-string v15, "frei 41"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2a

    const-string v15, "frei 42"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2b

    const-string v15, "frei 43"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2c

    const-string v15, "frei 44"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2d

    const-string v15, "frei 45"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2e

    const-string v15, "frei 46"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x2f

    const-string v15, "frei 47"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x30

    const-string v15, "frei 48"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x31

    const-string v15, "frei 49"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x32

    const-string v15, "Falscher Klimakasten verbaut"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0xff

    const-string v15, "Energiesparmode aktiviert"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x33

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v15, "unbekannter Fehlerort"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x34

    aput-object v1, v0, v5

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/c;->j:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v0, 0x17

    new-array v1, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 11
    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Belueftungsklappenmotor"

    invoke-direct {v0, v4, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v4

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Entfrostungsklappenmotor"

    invoke-direct {v0, v6, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v6

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Fussraumklappenmotor"

    invoke-direct {v0, v8, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v8

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Frischluft/Umluftklappenmotor links"

    invoke-direct {v0, v10, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v10

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Frischluft/Umluftklappenmotor rechts"

    invoke-direct {v0, v11, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v11

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Falsches Klimageraet IHKR"

    invoke-direct {v0, v12, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v12

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Drucksensor, AUC Versorgung"

    invoke-direct {v0, v13, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v13

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Verdampferfuehler"

    const/16 v15, 0xb

    invoke-direct {v0, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v14

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Waermetauscherfuehler"

    const/16 v15, 0xd

    invoke-direct {v0, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v9

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Innenraumtemperaturfuehler"

    const/16 v15, 0x12

    invoke-direct {v0, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v7

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Relais Heckscheibenheizung"

    const/16 v15, 0x17

    invoke-direct {v0, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0xa

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x18

    const-string v15, "Zuheizer Relais"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0xb

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x19

    const-string v15, "Zusatzwasserpumpe"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0xc

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1a

    const-string v15, "Wasserventil"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0xd

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1b

    const-string v15, "Geblaesesteuerspannung"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0xe

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1c

    const-string v15, "Innenfuehlergeblaese"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0xf

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1d

    const-string v15, "Kommunikation mit dem Zuheizer"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v2

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1e

    const-string v15, "AUC Sensor"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v3

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1f

    const-string v15, "Drucksensor"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x12

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x20

    const-string v15, "AUC Heizung"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x13

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x21

    const-string v15, "Solarsensor"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x14

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0xff

    const-string v15, "Energiesparmode aktiv"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x15

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x22

    const-string v15, "unbekannter Fehlerort"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x16

    aput-object v0, v1, v5

    sput-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->k:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v0, 0x22

    new-array v0, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 12
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Frischluft/Umluftklappenmotor links"

    invoke-direct {v1, v4, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Frischluft/Umluftklappenmotor rechts"

    invoke-direct {v1, v6, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Luftverteilung Motor"

    invoke-direct {v1, v8, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v8

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Waermetauscherfuehler"

    invoke-direct {v1, v10, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v10

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Verdampferfuehler"

    invoke-direct {v1, v11, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v11

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Drucksensor"

    invoke-direct {v1, v12, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Luftverteilung Potentiometer"

    invoke-direct {v1, v13, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x07"

    invoke-direct {v1, v14, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v14

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x08"

    invoke-direct {v1, v9, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x09"

    invoke-direct {v1, v7, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Gebl\u00e4seendstufe oder Gebl\u00e4semotor"

    const/16 v15, 0xa

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Sollwertsteller"

    const/16 v15, 0xb

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Geblaesesteuerspannung"

    const/16 v15, 0xc

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x0D"

    const/16 v15, 0xd

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x0E"

    const/16 v15, 0xe

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x0F"

    const/16 v15, 0xf

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x10"

    invoke-direct {v1, v2, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Relais Heckscheibenheizung"

    invoke-direct {v1, v3, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Wasserventil"

    const/16 v15, 0x12

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x13"

    const/16 v15, 0x13

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x14"

    const/16 v15, 0x14

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x15

    const-string v15, "Zusatzwasserpumpe"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x16

    const-string v15, "frei 0x16"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x17"

    const/16 v15, 0x17

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x18

    const-string v15, "frei 0x18"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x19

    const-string v15, "frei 0x19"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1a

    const-string v15, "frei 0x1A"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1b

    const-string v15, "frei 0x1B"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1c

    const-string v15, "frei 0x1C"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1d

    const-string v15, "frei 0x1D"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1e

    const-string v15, "Luftverteilung Schalter"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x32

    const-string v15, "Falscher Klimakasten verbaut"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x1f

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0xff

    const-string v15, "Energiesparmode aktiviert"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x20

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x33

    const-string v15, "unbekannter Fehlerort"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x21

    aput-object v1, v0, v5

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/c;->l:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v0, 0x15

    new-array v0, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 13
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Fussraumklappenmotor"

    invoke-direct {v1, v4, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Entfrostungsklappenmotor"

    invoke-direct {v1, v6, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Umluftklappenmotor"

    invoke-direct {v1, v8, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v8

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Belueftungsklappenmotor"

    invoke-direct {v1, v10, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v10

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Temperatur-Mischklappenmotor"

    invoke-direct {v1, v11, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v11

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Frischluftklappenmotor"

    invoke-direct {v1, v12, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Drucksensor"

    invoke-direct {v1, v13, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Verdampferfuehler"

    invoke-direct {v1, v14, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v14

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Klemme 30"

    invoke-direct {v1, v9, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Versorgungsspannung Sensor"

    invoke-direct {v1, v7, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Programmwahl Schalter Potentiometer"

    const/16 v15, 0xa

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Potentiometer Luftverteilung"

    const/16 v15, 0xb

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Sollwertsteller"

    const/16 v15, 0xc

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x0D"

    const/16 v15, 0xd

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Relais Heckscheibenheizung"

    const/16 v15, 0xe

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Relais Geblaese max"

    const/16 v15, 0xf

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Zusatzwasserpumpe"

    invoke-direct {v1, v2, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Standheizung Sperrventil"

    invoke-direct {v1, v3, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x12"

    const/16 v15, 0x12

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x13"

    const/16 v15, 0x13

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0xff

    const-string v15, "unbekannter Fehlerort"

    invoke-direct {v1, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x14

    aput-object v1, v0, v5

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/c;->m:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v0, 0x17

    new-array v1, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 14
    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Belueftungsklappenmotor"

    invoke-direct {v0, v4, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v4

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Entfrostungsklappenmotor"

    invoke-direct {v0, v6, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v6

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Fussraumklappenmotor"

    invoke-direct {v0, v8, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v8

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Frischluft/Umluftklappenmotor links"

    invoke-direct {v0, v10, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v10

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Frischluft/Umluftklappenmotor rechts"

    invoke-direct {v0, v11, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v11

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Falsches Klimageraet IHKR"

    invoke-direct {v0, v12, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v12

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Drucksensor, AUC Versorgung"

    invoke-direct {v0, v13, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v13

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Verdampferfuehler"

    const/16 v15, 0xb

    invoke-direct {v0, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v14

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Waermetauscherfuehler"

    const/16 v15, 0xd

    invoke-direct {v0, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v9

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Innenraumtemperaturfuehler"

    const/16 v15, 0x12

    invoke-direct {v0, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v7

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Relais Heckscheibenheizung"

    const/16 v15, 0x17

    invoke-direct {v0, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0xa

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x18

    const-string v15, "Zuheizer Relais"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0xb

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x19

    const-string v15, "Zusatzwasserpumpe"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0xc

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1a

    const-string v15, "Wasserventil"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0xd

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1b

    const-string v15, "Geblaesesteuerspannung"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0xe

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1c

    const-string v15, "Innenfuehlergeblaese"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0xf

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1d

    const-string v15, "Kommunikation mit dem Zuheizer"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v2

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1e

    const-string v15, "AUC Sensor"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v3

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x1f

    const-string v15, "Drucksensor"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x12

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x20

    const-string v15, "AUC Heizung"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x13

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x21

    const-string v15, "Solarsensor"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x14

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0xff

    const-string v15, "Energiesparmode aktiv"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x15

    aput-object v0, v1, v5

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v5, 0x22

    const-string v15, "unbekannter Fehlerort"

    invoke-direct {v0, v5, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v5, 0x16

    aput-object v0, v1, v5

    sput-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->n:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v0, 0x3d

    new-array v0, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 15
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Info Relais 1 HHS Monitor"

    invoke-direct {v1, v4, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Info Wasserventil Monitor"

    invoke-direct {v1, v6, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Kompressorkupplung"

    invoke-direct {v1, v8, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v8

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Info Klemme 15"

    invoke-direct {v1, v10, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v10

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Info Zusatzwasserpumpe Monitor"

    invoke-direct {v1, v11, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v11

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Info Klemme 30"

    invoke-direct {v1, v12, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Versorgung Drucksensor AUC"

    invoke-direct {v1, v13, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Info Geblaesesteuerspannung Ueberlast"

    invoke-direct {v1, v14, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v14

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Drucksensor"

    invoke-direct {v1, v9, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Info Verdampferf\u00fchler"

    invoke-direct {v1, v7, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Info Mischluftsensor 1"

    const/16 v15, 0xa

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Info Relais 2 HHS Monitor"

    const/16 v15, 0xb

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "frei 0x0C"

    const/16 v15, 0xc

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Info Innentemperatursensor"

    const/16 v15, 0xd

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Geblaesesteuerspannung"

    const/16 v15, 0xe

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "AUC Sensor"

    const/16 v15, 0xf

    invoke-direct {v1, v15, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v5, "Info Potentiometer Luftverteilung"

    invoke-direct {v1, v2, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Potentiometer Geblaese"

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Potentiometer Temperatur"

    const/16 v3, 0x12

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "frei 0x13"

    const/16 v3, 0x13

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "frei 0x14"

    const/16 v3, 0x14

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x15

    const-string v3, "frei 0x15"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x16

    const-string v3, "Relais 1 Heckscheibenheizung"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Relais 2 Heckscheibenheizung"

    const/16 v3, 0x17

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x18

    const-string v3, "Zusatzwasserpumpe"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x19

    const-string v3, "Info Kompressorkupplung"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x1a

    const-string v3, "Wasserventil"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x1b

    const-string v3, "frei 0x1B"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x1c

    const-string v3, "frei 0x1C"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x1d

    const-string v3, "frei 0x1D"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x1e

    const-string v3, "frei 0x1E"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x1f

    const-string v3, "Motor Defrostklappe"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x20

    const-string v3, "Motor Belueftungsklappe"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x21

    const-string v3, "Motor Fussraumklappe"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x22

    const-string v3, "Motor Frischluft/Umluftklappe"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x23

    const-string v3, "Motor Temperaturmischklappe"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x24

    const-string v3, "Motor Luftverteilung Kulissenscheibe"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x25

    const-string v3, "Innentemperatursensor"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x26

    const-string v3, "Verdampfertemperatursensor"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x27

    const-string v3, "Mischlufttemperatursensor"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x28

    const-string v3, "frei 0x28"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x29

    const-string v3, "frei 0x29"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x2a

    const-string v3, "frei 0x2A"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x2b

    const-string v3, "frei 0x2B"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x2c

    const-string v3, "frei 0x2C"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x2d

    const-string v3, "Info Innentemperatur Sollwert"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x2e

    const-string v3, "Info Reglergroesse Y 300"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x2f

    const-string v3, "Info Reglergroesse Y 100"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x30

    const-string v3, "Info Ausblas-Solltemperatur"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x31

    const-string v3, "frei 0x31"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x32

    const-string v3, "frei 0x32"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x33

    const-string v3, "K-Bus Aussentemperatur"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x34

    const-string v3, "K-Bus Geschwindigkeit"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x35

    const-string v3, "K-Bus Drehzahl"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x36

    const-string v3, "K-Bus Kuehlmitteltemperatur"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x37

    const-string v3, "Microschalter Kulissenscheibe"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x50

    const-string v3, "falscher Klimakasten verbaut"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x38

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x51

    const-string v3, "LL / RL unplausible Kodierung"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x39

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x56

    const-string v3, "Info falsche Checksumme"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x3a

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0xff

    const-string v3, "Energiesparmode aktiv"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x3b

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x57

    const-string v3, "unbekannter Fehlerort"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x3c

    aput-object v1, v0, v2

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/c;->o:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v0, 0xc

    new-array v1, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 16
    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Solarsensor Fehler"

    invoke-direct {v0, v6, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v4

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Innenraumtemperaturfuehler Fehler"

    invoke-direct {v0, v8, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v6

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Heizluft aus Fehler"

    invoke-direct {v0, v10, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v8

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Verteilung Fehler"

    invoke-direct {v0, v11, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v10

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Mischklappe Fehler"

    invoke-direct {v0, v12, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v11

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Geblaese (-) Fehler"

    invoke-direct {v0, v13, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v12

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Geblaese (+) Fehler"

    invoke-direct {v0, v14, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v13

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Absauggeraet Fehler"

    invoke-direct {v0, v9, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v14

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Luftverteilungsmotor Fehler"

    invoke-direct {v0, v7, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v9

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Mischklappenmotor Fehler"

    const/16 v3, 0xa

    invoke-direct {v0, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v7

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0xfe

    const-string v5, "Energiesparmode aktiviert"

    invoke-direct {v0, v2, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v3

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0xff

    const-string v3, "unbekannter Fehlerort"

    invoke-direct {v0, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0xb

    aput-object v0, v1, v2

    sput-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->p:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v0, 0xc

    new-array v1, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 17
    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Waermetauscherfuehler"

    invoke-direct {v0, v4, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v4

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "RMP Motor Temperaturmischklappe"

    invoke-direct {v0, v6, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v6

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Solarsensor"

    invoke-direct {v0, v11, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v8

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "RMP Motor Luftverteilungsklappe"

    invoke-direct {v0, v13, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v10

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Innenraumtemperaturfuehler"

    invoke-direct {v0, v14, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v11

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Versorgungsspannung RMP"

    invoke-direct {v0, v9, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v12

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Geblaesesteuerspannung"

    invoke-direct {v0, v7, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v13

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Innenfuehlergeblaese"

    const/16 v3, 0xa

    invoke-direct {v0, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v14

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Motor Luftverteilungsklappe"

    const/16 v3, 0xb

    invoke-direct {v0, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v9

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Motor Temperaturmischklappe"

    const/16 v3, 0xc

    invoke-direct {v0, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v0, v1, v7

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x63

    const-string v3, "Energiesparmode aktiv"

    invoke-direct {v0, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0xa

    aput-object v0, v1, v2

    new-instance v0, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0xff

    const-string v3, "unbekannter Fehlerort"

    invoke-direct {v0, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0xb

    aput-object v0, v1, v2

    sput-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->q:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    new-array v0, v9, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 18
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "--"

    invoke-direct {v1, v4, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Kurzschluss gegen U-Batt"

    invoke-direct {v1, v6, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Kurzschluss gegen Masse"

    invoke-direct {v1, v8, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v8

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Leitungsunterbrechung"

    invoke-direct {v1, v11, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v10

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "unplausibler Wert, ungueltiger Arbeitsbereich"

    invoke-direct {v1, v9, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v11

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x40

    const-string v3, "Fehler momentan vorhanden"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x80

    const-string v3, "sporadischer Fehler"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0xff

    const-string v3, "unbekannte Fehlerart"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v14

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/c;->r:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    return-void
.end method

.method public static a(Ljava/lang/String;I)Ljava/lang/String;
    .locals 5

    const/4 v0, 0x0

    new-array v1, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 1
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, -0x1

    sparse-switch v2, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v2, "IHR39"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 v4, 0x14

    goto/16 :goto_0

    :sswitch_1
    const-string v2, "ATC40"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v4, 0x13

    goto/16 :goto_0

    :sswitch_2
    const-string v2, "IHKAR50R"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v4, 0x12

    goto/16 :goto_0

    :sswitch_3
    const-string v2, "IHKA46 3"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto/16 :goto_0

    :cond_3
    const/16 v4, 0x11

    goto/16 :goto_0

    :sswitch_4
    const-string v2, "IHKA46 2"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto/16 :goto_0

    :cond_4
    const/16 v4, 0x10

    goto/16 :goto_0

    :sswitch_5
    const-string v2, "IHKA39 5"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto/16 :goto_0

    :cond_5
    const/16 v4, 0xf

    goto/16 :goto_0

    :sswitch_6
    const-string v2, "IHKA39 4"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto/16 :goto_0

    :cond_6
    const/16 v4, 0xe

    goto/16 :goto_0

    :sswitch_7
    const-string v2, "IHKA39 3"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto/16 :goto_0

    :cond_7
    const/16 v4, 0xd

    goto/16 :goto_0

    :sswitch_8
    const-string v2, "IHKA39 2"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    goto/16 :goto_0

    :cond_8
    const/16 v4, 0xc

    goto/16 :goto_0

    :sswitch_9
    const-string v2, "IHKA38 3"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    goto/16 :goto_0

    :cond_9
    const/16 v4, 0xb

    goto/16 :goto_0

    :sswitch_a
    const-string v2, "IHKA38 2"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a

    goto/16 :goto_0

    :cond_a
    const/16 v4, 0xa

    goto/16 :goto_0

    :sswitch_b
    const-string v2, "IHKSA85"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b

    goto/16 :goto_0

    :cond_b
    const/16 v4, 0x9

    goto/16 :goto_0

    :sswitch_c
    const-string v2, "IHKAR50"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c

    goto/16 :goto_0

    :cond_c
    const/16 v4, 0x8

    goto/16 :goto_0

    :sswitch_d
    const-string v2, "IHKS52"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_d

    goto :goto_0

    :cond_d
    const/4 v4, 0x7

    goto :goto_0

    :sswitch_e
    const-string v2, "IHKR46"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_e

    goto :goto_0

    :cond_e
    const/4 v4, 0x6

    goto :goto_0

    :sswitch_f
    const-string v2, "IHKR39"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_f

    goto :goto_0

    :cond_f
    const/4 v4, 0x5

    goto :goto_0

    :sswitch_10
    const-string v2, "IHKR38"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_10

    goto :goto_0

    :cond_10
    const/4 v4, 0x4

    goto :goto_0

    :sswitch_11
    const-string v2, "IHKA85"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_11

    goto :goto_0

    :cond_11
    const/4 v4, 0x3

    goto :goto_0

    :sswitch_12
    const-string v2, "IHKA46"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12

    goto :goto_0

    :cond_12
    const/4 v4, 0x2

    goto :goto_0

    :sswitch_13
    const-string v2, "IHKA39"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_13

    goto :goto_0

    :cond_13
    const/4 v4, 0x1

    goto :goto_0

    :sswitch_14
    const-string v2, "IHKA38"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_14

    goto :goto_0

    :cond_14
    const/4 v4, 0x0

    :goto_0
    packed-switch v4, :pswitch_data_0

    goto :goto_1

    .line 2
    :pswitch_0
    sget-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->h:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    goto :goto_1

    .line 3
    :pswitch_1
    sget-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->a:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    goto :goto_1

    .line 4
    :pswitch_2
    sget-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->q:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    goto :goto_1

    .line 5
    :pswitch_3
    sget-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->k:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    goto :goto_1

    .line 6
    :pswitch_4
    sget-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->g:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    goto :goto_1

    .line 7
    :pswitch_5
    sget-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->e:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    goto :goto_1

    .line 8
    :pswitch_6
    sget-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->d:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    goto :goto_1

    .line 9
    :pswitch_7
    sget-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->p:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    goto :goto_1

    .line 10
    :pswitch_8
    sget-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->m:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    goto :goto_1

    .line 11
    :pswitch_9
    sget-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->l:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    goto :goto_1

    .line 12
    :pswitch_a
    sget-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->i:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    goto :goto_1

    .line 13
    :pswitch_b
    sget-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->b:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    goto :goto_1

    .line 14
    :pswitch_c
    sget-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->o:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    goto :goto_1

    .line 15
    :pswitch_d
    sget-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->j:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    goto :goto_1

    .line 16
    :pswitch_e
    sget-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->f:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    goto :goto_1

    .line 17
    :pswitch_f
    sget-object v1, Lcom/e39/ak/e39ibus/app/r1/b/c;->c:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 18
    :goto_1
    array-length p0, v1

    :goto_2
    if-ge v0, p0, :cond_16

    aget-object v2, v1, v0

    .line 19
    iget v4, v2, Lcom/e39/ak/e39ibus/app/r1/b/i;->a:I

    if-ne v4, p1, :cond_15

    .line 20
    iget-object p0, v2, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0

    :cond_15
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 21
    :cond_16
    array-length p0, v1

    sub-int/2addr p0, v3

    aget-object p0, v1, p0

    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7f548c26 -> :sswitch_14
        -0x7f548c25 -> :sswitch_13
        -0x7f548c09 -> :sswitch_12
        -0x7f548b8e -> :sswitch_11
        -0x7f544c55 -> :sswitch_10
        -0x7f544c54 -> :sswitch_f
        -0x7f544c38 -> :sswitch_e
        -0x7f54485c -> :sswitch_d
        -0x6b3c8468 -> :sswitch_c
        -0x6b349529 -> :sswitch_b
        0x39de96c -> :sswitch_a
        0x39de96d -> :sswitch_9
        0x39ded2d -> :sswitch_8
        0x39ded2e -> :sswitch_7
        0x39ded2f -> :sswitch_6
        0x39ded30 -> :sswitch_5
        0x39e5649 -> :sswitch_4
        0x39e564a -> :sswitch_3
        0x3abf7ba -> :sswitch_2
        0x3bb28ec -> :sswitch_1
        0x426a8b9 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_c
        :pswitch_6
        :pswitch_5
        :pswitch_e
        :pswitch_e
        :pswitch_e
        :pswitch_4
        :pswitch_d
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static b(I)[Ljava/lang/String;
    .locals 9

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/r1/b/c;->r:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v1, v0

    const/4 v2, 0x0

    const-string v3, ""

    const/4 v4, 0x0

    :goto_0
    const-string v5, ";"

    if-ge v4, v1, :cond_1

    aget-object v6, v0, v4

    .line 2
    iget v7, v6, Lcom/e39/ak/e39ibus/app/r1/b/i;->a:I

    and-int v8, p0, v7

    if-ne v8, v7, :cond_0

    .line 3
    iget-object v7, v6, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    const-string v8, "--"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    .line 4
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v6, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 5
    :cond_1
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p0

    if-lez p0, :cond_2

    .line 6
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {v3, v2, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 7
    :cond_2
    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
