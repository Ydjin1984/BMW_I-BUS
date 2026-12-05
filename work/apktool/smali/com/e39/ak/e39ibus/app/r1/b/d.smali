.class public Lcom/e39/ak/e39ibus/app/r1/b/d;
.super Ljava/lang/Object;
.source "CodesLCMLSZ.java"


# static fields
.field private static final a:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final b:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final c:[Lcom/e39/ak/e39ibus/app/r1/b/i;

.field private static final d:[Lcom/e39/ak/e39ibus/app/r1/b/i;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    const/16 v0, 0x5f

    new-array v0, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 1
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0xa

    const-string v3, "RAM-Fehler des Mikro-Prozessors"

    invoke-direct {v1, v2, v3}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v3, 0x0

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v4, 0xb

    const-string v5, "ROM-Fehler des Mikro-Prozessors"

    invoke-direct {v1, v4, v5}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v5, 0x1

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v6, 0xc

    const-string v7, "EEPROM-Fehler des Mikro-Prozessors"

    invoke-direct {v1, v6, v7}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v7, 0x2

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v8, 0xd

    const-string v9, "redundante Eingaenge melden Widerspruch"

    invoke-direct {v1, v8, v9}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v9, 0x3

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v10, 0xe

    const-string v11, "PowerMOS-Statusleitung 1 staendig aktiv"

    invoke-direct {v1, v10, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v11, 0x4

    aput-object v1, v0, v11

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v12, 0xf

    const-string v13, "PowerMOS-Statusleitung 2 staendig aktiv"

    invoke-direct {v1, v12, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v13, 0x5

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v14, 0x10

    const-string v15, "PowerMOS-Statusleitung 3 staendig aktiv"

    invoke-direct {v1, v14, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v15, 0x6

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v15, 0x11

    const-string v13, "Reserve Block 1"

    invoke-direct {v1, v15, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v13, 0x7

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x14

    const-string v11, "Bremslichtschalter, Leitung offen"

    invoke-direct {v1, v13, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v11, 0x8

    aput-object v1, v0, v11

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v11, 0x15

    const-string v9, "Bremslichtschalter, Kurzschluss gegen Masse"

    invoke-direct {v1, v11, v9}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x9

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x16

    const-string v11, "LWR-Potentiometer offen"

    invoke-direct {v1, v9, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x17

    const-string v11, "Dimmer-Potentiometer offen"

    invoke-direct {v1, v9, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x18

    const-string v11, "Verbindung zum AHM ist gestoert"

    invoke-direct {v1, v9, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x19

    const-string v11, "BLK-Schalter / Leitung, Kurzschluss gegen Masse"

    invoke-direct {v1, v9, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v8

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x1a

    const-string v11, "FL-/LH-Schalter, Kurzschluss gegen Masse"

    invoke-direct {v1, v9, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v10

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x1b

    const-string v11, "Reserve Block 2"

    invoke-direct {v1, v9, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x1c

    invoke-direct {v1, v9, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v14

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x1d

    invoke-direct {v1, v9, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v15

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x1e

    const-string v15, "Fehler am Treiberbaustein LWR"

    invoke-direct {v1, v9, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x12

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x1f

    const-string v15, "Ansteuerung Q21/Q22 LWR"

    invoke-direct {v1, v9, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x13

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x20

    const-string v15, "Ansteuerung Q11/Q12 LWR"

    invoke-direct {v1, v9, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v15, 0x21

    const-string v13, "Reserve Block 3"

    invoke-direct {v1, v15, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v13, 0x15

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x28

    const-string v15, "thermischer Oelsensor defekt"

    invoke-direct {v1, v13, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v13, 0x16

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x29

    const-string v15, "Reserve Block 4"

    invoke-direct {v1, v13, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v13, 0x17

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x2a

    invoke-direct {v1, v13, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v13, 0x18

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x32

    const-string v14, "eine Klemme 30 fehlt"

    invoke-direct {v1, v13, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v13, 0x19

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x33

    const-string v14, "Klemme R fehlt"

    invoke-direct {v1, v13, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v13, 0x1a

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x34

    const-string v14, "Klemme 15 fehlt"

    invoke-direct {v1, v13, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v13, 0x1b

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x35

    const-string v14, "Reserve Block 5"

    invoke-direct {v1, v13, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v13, 0x1c

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x36

    const-string v14, "Reserve Block 5"

    invoke-direct {v1, v13, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v13, 0x1d

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x3c

    const-string v14, "Fehler Kommunikation mit Regen/Licht - Sensor"

    invoke-direct {v1, v13, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v13, 0x1e

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x3d

    const-string v14, "Energiesparmode aktiv"

    invoke-direct {v1, v13, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v13, 0x1f

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x3e

    const-string v14, "Fehler ALC Steuerger\u00e4t"

    invoke-direct {v1, v13, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x3f

    const-string v14, "Reserve Block 6"

    invoke-direct {v1, v13, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v13, 0x21

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x40

    const-string v14, "Reserve Block 6"

    invoke-direct {v1, v13, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v13, 0x22

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x46

    const-string v14, "sporadischer Fehler beim Ansteuern des LWR-Treibers"

    invoke-direct {v1, v13, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v13, 0x23

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x47

    const-string v14, "Reserve Block 7"

    invoke-direct {v1, v13, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v13, 0x24

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x48

    invoke-direct {v1, v13, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v13, 0x25

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x49

    invoke-direct {v1, v13, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v13, 0x26

    aput-object v1, v0, v13

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v13, 0x50

    const-string v9, "EEPROM CCM"

    invoke-direct {v1, v13, v9}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x27

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x51

    const-string v13, "Panzertuer offen"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x28

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x52

    const-string v13, "Bremsfluessigkeit pruefen"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x29

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x53

    const-string v13, "Oeldruck Motor"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x2a

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x54

    const-string v13, "Kuehlwassertemperatur"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x2b

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x55

    const-string v13, "Katalysator zu heiss"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x2c

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x56

    const-string v13, "Einspritzanlage"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x2d

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x57

    const-string v13, "Niveauregulierung"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x2e

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x58

    const-string v13, "Motornotprogramm"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x2f

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x59

    const-string v13, "Getriebenotprogramm"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x30

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x5a

    const-string v13, "Bremsbelaege"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x31

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x5b

    const-string v13, "Waschwasserstand"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x32

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x5c

    const-string v13, "Luftanlage pruefen"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x33

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x5d

    const-string v13, "Feuerloeschanlage pruefen"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x34

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x5e

    const-string v13, "Funkschluessel-Batterie"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x35

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x5f

    const-string v13, "Kuehlwasser pruefen"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x36

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x60

    const-string v13, "Oelstand Motor, TOG"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x37

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x61

    const-string v13, "Reifen defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x38

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x62

    const-string v13, "SBE-MRS-Fehler"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x39

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x63

    const-string v13, "Getriebe ueberhitzt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x3a

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x64

    const-string v13, "Reserve Block 9"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x3b

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x65

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x3c

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x66

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x3d

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x67

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x3e

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x68

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x3f

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x69

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x40

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x6a

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x41

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x6b

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x42

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x6c

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x43

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x6d

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x44

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x6e

    const-string v13, "Reserve Block A"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x45

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x78

    const-string v13, "Abblendlicht links defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x46

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x79

    const-string v13, "Abblendlicht rechts defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x47

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x7a

    const-string v13, "Standlicht vorne links defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x48

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x7b

    const-string v13, "Standlicht vorne rechts defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x49

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x7c

    const-string v13, "Blinker vorne links defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x4a

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x7d

    const-string v13, "Blinker vorne rechts defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x4b

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x7e

    const-string v13, "Nebelscheinwerfer rechts defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x4c

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x7f

    const-string v13, "Nebelscheinwerfer links defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x4d

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x80

    const-string v13, "Fernlicht links defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x4e

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x81

    const-string v13, "Fernlicht rechts defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x4f

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x8c

    const-string v13, "Ruecklicht links defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x50

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x8d

    const-string v13, "Ruecklicht rechts defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x51

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x8e

    const-string v13, "Ruecklicht innen links defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x52

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x8f

    const-string v13, "Ruecklicht innen rechts defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x53

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x90

    const-string v13, "Blinker hinten links defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x54

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x91

    const-string v13, "Blinker hinten rechts defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x55

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x92

    const-string v13, "Bremslicht links defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x56

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x93

    const-string v13, "Bremslicht rechts defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x57

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x94

    const-string v13, "Nebelschlusslicht links defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x58

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x95

    const-string v13, "Nebelschlusslicht rechts defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x59

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x96

    const-string v13, "Rueckfahrscheinwerfer links defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x5a

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x97

    const-string v13, "Rueckfahrscheinwerfer rechts defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x5b

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x98

    const-string v13, "Bremslicht mitte defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x5c

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x99

    const-string v13, "Kennzeichenlicht defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x5d

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0xff

    const-string v13, "unbekannter Fehlerort"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x5e

    aput-object v1, v0, v9

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/d;->a:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v0, 0x41

    new-array v0, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 2
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v9, "RAM-Fehler des Mikro-Prozessors"

    invoke-direct {v1, v2, v9}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v9, "ROM-Fehler des Mikro-Prozessors"

    invoke-direct {v1, v4, v9}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v9, "EEPROM-Fehler des Mikro-Prozessors"

    invoke-direct {v1, v6, v9}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v9, "Diagnose-Leitung U12/2 defekt"

    invoke-direct {v1, v8, v9}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v9, 0x3

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v9, "Diagnose-Leitung U12/1 defekt"

    invoke-direct {v1, v10, v9}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v9, 0x4

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v9, "Diagnose-Leitung U11/2 defekt"

    invoke-direct {v1, v12, v9}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v9, 0x5

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v9, "Kl. 30 A fehlerhaft"

    const/16 v13, 0x10

    invoke-direct {v1, v13, v9}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v9, 0x6

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v9, "Kl. 30 B fehlerhaft"

    const/16 v13, 0x11

    invoke-direct {v1, v13, v9}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/4 v9, 0x7

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x12

    const-string v13, "Diagnose-Leitung U11/1 defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x8

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v9, 0x13

    const-string v13, "Diagnose-Leitung U10 defekt"

    invoke-direct {v1, v9, v13}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v9, 0x9

    aput-object v1, v0, v9

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v9, "Leitung Bremslichtschalter, Unterbrechung"

    const/16 v13, 0x14

    invoke-direct {v1, v13, v9}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x15

    const-string v9, "Leitung Bremslichtschalter, Kurzschluss gegen Masse"

    invoke-direct {v1, v2, v9}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x16

    const-string v4, "Leitung / Schalter Blinker, Kurzschluss gegen Masse"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v6

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x17

    const-string v4, "Leitung / Schalter Fernlicht/Lichthupe, Kurzschluss gegen Masse"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v8

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x18

    const-string v4, "Verbindung zum AHM ist gestoert"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v10

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x19

    const-string v4, "Abblendlichtschalter- Eingaenge widerspruechlich"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v12

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x1a

    invoke-direct {v1, v2, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x10

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x1b

    invoke-direct {v1, v2, v11}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x11

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x1e

    const-string v4, "Steuergeraetefehler im LWR-Teil"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x12

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x1f

    const-string v4, "Spulen Schrittmotoren defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x13

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Reserve Block 3"

    const/16 v4, 0x20

    invoke-direct {v1, v4, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x14

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x21

    const-string v4, "LWR, vorderer Beladungssensor Unterbrechung"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x15

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x22

    const-string v4, "LWR, vorderer Beladungssensor Kurzschluss nach Masse"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x16

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x23

    const-string v4, "LWR, hinterer Beladungssensor Unterbrechung"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x17

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x24

    const-string v4, "LWR, hinterer Beladungssensor Kurzschluss nach Masse"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x18

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x25

    const-string v4, "Reserve Block 3"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x19

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x28

    const-string v4, "Klemme R fehlt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x1a

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x29

    const-string v4, "Klemme 15 fehlt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x1b

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x2a

    const-string v4, "LWR-Poti defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x1c

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x2b

    const-string v4, "Dimmer-Poti defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x1d

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x2c

    invoke-direct {v1, v2, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x1e

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x2d

    invoke-direct {v1, v2, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x1f

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x2e

    invoke-direct {v1, v2, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x20

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x2f

    invoke-direct {v1, v2, v15}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x21

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x32

    const-string v4, "Bremslicht Mitte defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x22

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x33

    const-string v4, "Positionslicht rechts vorn defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x23

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x34

    const-string v4, "Bremslicht (E46/5 > 09/01: Schlusslicht) links defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x24

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x35

    const-string v4, "Bremslicht (E46/5 > 09/01: Schlusslicht) rechts defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x25

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x36

    const-string v4, "Blinker links vorn defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x26

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x37

    const-string v4, "Blinker rechts vorn defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x27

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x38

    const-string v4, "Positionslicht links vorn defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x28

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x39

    const-string v4, "Fernlicht  (E85 > 01/06: Positionslicht vorn) links defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x29

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x3a

    const-string v4, "Fernlicht  (E85 > 01/06: Positionslicht vorn) rechts defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x2a

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x3b

    const-string v4, "Schlusslicht (E46/5 > 09/01: Bremslicht) links defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x2b

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x3c

    const-string v4, "Kennzeichenlicht defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x2c

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x3d

    const-string v4, "Schlusslicht (E46/5 > 09/01: Bremslicht) rechts defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x2d

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x3e

    const-string v4, "Nebelschlusslicht (E46/4 > 09/01: Schlusslicht 2 links,  E85US > 01/06: zweistufiges Bremslicht links) defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x2e

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x3f

    const-string v4, "Blinker links hinten defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x2f

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x40

    const-string v4, "Blinker rechts hinten defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x30

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x41

    const-string v4, "Abblendlicht rechts defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x31

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x42

    const-string v4, "Abblendlicht links defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x32

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x43

    const-string v4, "Zusatzblinker links defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x33

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x44

    const-string v4, "Zusatzblinker rechts defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x34

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x45

    const-string v4, "Schlusslicht 2 (E85: Blinker vorn) rechts defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x35

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x46

    const-string v4, "Schlusslicht 3 (E85: Blinker vorn) links defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x36

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x47

    const-string v4, "Schlusslicht 3 (E85 > 01/06: zweistufiges Bremslicht) rechts defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x37

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x48

    const-string v4, "ein Scheinwerfer nicht aktiviert wegen Blendgefahr durch Kurvenlicht"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x38

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x49

    invoke-direct {v1, v2, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x39

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x4a

    const-string v4, "Anhaenger, Blinker links defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x3a

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x4b

    const-string v4, "Anhaenger, Blinker rechts defekt"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x3b

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x4c

    invoke-direct {v1, v2, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x3c

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x4d

    invoke-direct {v1, v2, v14}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x3d

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x50

    const-string v4, "sporadischer Fehler bei Ansteuerung LWR-Treiber"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x3e

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0x51

    const-string v4, "FWT-Mode"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x3f

    aput-object v1, v0, v2

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0xff

    const-string v4, "unbekannter Fehlerort"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x40

    aput-object v1, v0, v2

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/d;->b:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v0, 0x9

    new-array v0, v0, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 3
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Bremslichtschalter defekt"

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Leitung Dimmerpoti, Unterbrechung"

    invoke-direct {v1, v5, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Klemme 15"

    invoke-direct {v1, v7, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v7

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Klemme 30, A oder B fehlt"

    const/4 v4, 0x3

    invoke-direct {v1, v4, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Kommunikation Anhaengermodul unterbrochen"

    const/4 v4, 0x4

    invoke-direct {v1, v4, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "LM-interner Datenbus defekt"

    const/4 v4, 0x5

    invoke-direct {v1, v4, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "LM-interne Schalterabfrageschaltung defekt"

    const/4 v4, 0x6

    invoke-direct {v1, v4, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "LM-interne Versorgungsspannung fehlerhaft"

    const/4 v4, 0x7

    invoke-direct {v1, v4, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v4

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/16 v2, 0xff

    const-string v4, "unbekannte Fehlerart"

    invoke-direct {v1, v2, v4}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    const/16 v2, 0x8

    aput-object v1, v0, v2

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/d;->c:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    new-array v0, v7, [Lcom/e39/ak/e39ibus/app/r1/b/i;

    .line 4
    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Fehler momentan nicht vorhanden"

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v3

    new-instance v1, Lcom/e39/ak/e39ibus/app/r1/b/i;

    const-string v2, "Fehler momentan vorhanden"

    const/16 v3, 0x20

    invoke-direct {v1, v3, v2}, Lcom/e39/ak/e39ibus/app/r1/b/i;-><init>(ILjava/lang/String;)V

    aput-object v1, v0, v5

    sput-object v0, Lcom/e39/ak/e39ibus/app/r1/b/d;->d:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    return-void
.end method

.method public static a(I)Ljava/lang/String;
    .locals 5

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/r1/b/d;->a:[Lcom/e39/ak/e39ibus/app/r1/b/i;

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
    sget-object p0, Lcom/e39/ak/e39ibus/app/r1/b/d;->a:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    aget-object p0, p0, v0

    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0
.end method

.method public static b(I)Ljava/lang/String;
    .locals 3

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/r1/b/d;->d:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    const/4 v1, 0x1

    aget-object v2, v0, v1

    iget v2, v2, Lcom/e39/ak/e39ibus/app/r1/b/i;->a:I

    and-int/2addr p0, v2

    aget-object v2, v0, v1

    iget v2, v2, Lcom/e39/ak/e39ibus/app/r1/b/i;->a:I

    if-ne p0, v2, :cond_0

    .line 2
    aget-object p0, v0, v1

    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    .line 3
    aget-object p0, v0, p0

    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0
.end method

.method public static c(I)Ljava/lang/String;
    .locals 5

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/r1/b/d;->c:[Lcom/e39/ak/e39ibus/app/r1/b/i;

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
    sget-object p0, Lcom/e39/ak/e39ibus/app/r1/b/d;->c:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    aget-object p0, p0, v0

    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0
.end method

.method public static d(I)Ljava/lang/String;
    .locals 5

    .line 1
    sget-object v0, Lcom/e39/ak/e39ibus/app/r1/b/d;->b:[Lcom/e39/ak/e39ibus/app/r1/b/i;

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
    sget-object p0, Lcom/e39/ak/e39ibus/app/r1/b/d;->b:[Lcom/e39/ak/e39ibus/app/r1/b/i;

    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    aget-object p0, p0, v0

    iget-object p0, p0, Lcom/e39/ak/e39ibus/app/r1/b/i;->b:Ljava/lang/String;

    return-object p0
.end method
