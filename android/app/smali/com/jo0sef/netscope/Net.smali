.class public Lcom/jo0sef/netscope/Net;
.super Ljava/lang/Object;
.source "Net.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jo0sef/netscope/Net$Listener;,
        Lcom/jo0sef/netscope/Net$Bonjour;,
        Lcom/jo0sef/netscope/Net$Dev;
    }
.end annotation


# static fields
.field static final PORT_NAMES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final PROBE_PORTS:[I

.field static appCtx:Landroid/content/Context;

.field static oui:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 65

    const/16 v0, 0x10

    new-array v0, v0, [I

    .line 220
    fill-array-data v0, :array_0

    sput-object v0, Lcom/jo0sef/netscope/Net;->PROBE_PORTS:[I

    .line 221
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lcom/jo0sef/netscope/Net;->PORT_NAMES:Ljava/util/Map;

    const/16 v0, 0x15

    .line 223
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "FTP"

    const/16 v0, 0x16

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "SSH"

    const/16 v0, 0x17

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "Telnet"

    const/16 v0, 0x19

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "SMTP"

    const/16 v0, 0x35

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "DNS"

    const/16 v0, 0x50

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const-string v12, "HTTP"

    const/16 v0, 0x6e

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const-string v14, "POP3"

    const/16 v0, 0x87

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const-string v16, "MS-RPC"

    const/16 v0, 0x8b

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const-string v18, "NetBIOS"

    const/16 v0, 0x8f

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    const-string v20, "IMAP"

    const/16 v0, 0x1bb

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    const-string v22, "HTTPS"

    const/16 v0, 0x1bd

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    const-string v24, "SMB"

    const/16 v0, 0x203

    .line 224
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    const-string v26, "LPD"

    const/16 v0, 0x224

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    const-string v28, "AFP"

    const/16 v0, 0x22a

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    const-string v30, "RTSP"

    const/16 v0, 0x277

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v31

    const-string v32, "IPP"

    const/16 v0, 0x75b

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v33

    const-string v34, "MQTT"

    const/16 v0, 0x76c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v35

    const-string v36, "UPnP"

    const/16 v0, 0xbb8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v37

    const-string v38, "Dev"

    const/16 v0, 0xd3d

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v39

    const-string v40, "RDP"

    const/16 v0, 0x1388

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v41

    const-string v42, "UPnP/NAS"

    const/16 v0, 0x170c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v43

    const-string v44, "VNC"

    const/16 v0, 0x1b58

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v45

    const-string v46, "AirPlay"

    const/16 v0, 0x1f40

    .line 225
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v47

    const-string v48, "HTTP-alt"

    const/16 v0, 0x1f48

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v49

    const-string v50, "Cast"

    const/16 v0, 0x1f49

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v51

    const-string v52, "Cast"

    const/16 v0, 0x1f90

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v53

    const-string v54, "HTTP-alt"

    const/16 v0, 0x20fb

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v55

    const-string v56, "HTTPS-alt"

    const/16 v0, 0x22b8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v57

    const-string v58, "HTTP-alt"

    const/16 v0, 0x238c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v59

    const-string v60, "Printer"

    const/16 v0, 0x7e90

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v61

    const-string v62, "Plex"

    const v0, 0xf27e

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v63

    const-string v64, "iOS device"

    filled-new-array/range {v1 .. v64}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x40

    if-ge v1, v2, :cond_0

    .line 226
    sget-object v2, Lcom/jo0sef/netscope/Net;->PORT_NAMES:Ljava/util/Map;

    aget-object v3, v0, v1

    check-cast v3, Ljava/lang/Integer;

    add-int/lit8 v4, v1, 0x1

    aget-object v4, v0, v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_0
    return-void

    nop

    :array_0
    .array-data 4
        0x50
        0x1bb
        0xf27e
        0x16
        0x35
        0x1bd
        0x8b
        0x1b58
        0x1f48
        0x1f49
        0x1f90
        0x238c
        0x277
        0x22a
        0x224
        0x1388
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static dnsName([BII)Ljava/lang/String;
    .locals 5

    .line 242
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_0
    if-ge p2, p1, :cond_5

    add-int/lit8 v2, v1, 0x1

    const/16 v3, 0x14

    if-ge v1, v3, :cond_5

    .line 245
    aget-byte v1, p0, p2

    and-int/lit16 v1, v1, 0xff

    if-nez v1, :cond_0

    goto :goto_2

    :cond_0
    and-int/lit16 v3, v1, 0xc0

    const/16 v4, 0xc0

    if-ne v3, v4, :cond_2

    add-int/lit8 p2, p2, 0x1

    if-lt p2, p1, :cond_1

    goto :goto_2

    :cond_1
    and-int/lit8 v1, v1, 0x3f

    shl-int/lit8 v1, v1, 0x8

    .line 247
    aget-byte p2, p0, p2

    and-int/lit16 p2, p2, 0xff

    or-int/2addr p2, v1

    :goto_1
    move v1, v2

    goto :goto_0

    :cond_2
    add-int/lit8 v3, p2, 0x1

    add-int v4, v3, v1

    if-le v4, p1, :cond_3

    goto :goto_2

    .line 249
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_4

    const/16 v4, 0x2e

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 250
    :cond_4
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, p0, v3, v1}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    add-int/2addr p2, v1

    goto :goto_1

    .line 253
    :cond_5
    :goto_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static ipLong(Ljava/lang/String;)J
    .locals 7

    .line 82
    :try_start_0
    invoke-static {p0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p0

    invoke-virtual {p0}, Ljava/net/InetAddress;->getAddress()[B

    move-result-object p0

    const/4 v0, 0x0

    aget-byte v0, p0, v0

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    const/16 v4, 0x18

    shl-long/2addr v0, v4

    const/4 v4, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    const/4 v4, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    const/4 v4, 0x3

    aget-byte p0, p0, v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    int-to-long v4, p0

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    return-wide v0

    :catch_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method static ipString(J)Ljava/lang/String;
    .locals 7

    .line 80
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v1, 0x18

    shr-long v1, p0, v1

    const-wide/16 v3, 0xff

    and-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x10

    shr-long v5, p0, v2

    and-long/2addr v5, v3

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x8

    shr-long v5, p0, v2

    and-long/2addr v5, v3

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    and-long/2addr p0, v3

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$portScan$0(JIILjava/util/List;)V
    .locals 0

    .line 232
    invoke-static {p0, p1, p2, p3}, Lcom/jo0sef/netscope/Net;->tcp(JII)I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p4, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method static synthetic lambda$reverseDns$1(J)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 315
    invoke-static {p0, p1}, Lcom/jo0sef/netscope/Net;->ipString(J)Ljava/lang/String;

    move-result-object p0

    .line 316
    invoke-static {p0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p1

    invoke-virtual {p1}, Ljava/net/InetAddress;->getCanonicalHostName()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 317
    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, "\\."

    invoke-virtual {p1, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    aget-object p0, p0, p1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method static synthetic lambda$scan$2(JLjava/util/Map;Lcom/jo0sef/netscope/Net$Listener;Ljava/util/concurrent/atomic/AtomicInteger;J)V
    .locals 16

    move-wide/from16 v0, p0

    move-object/from16 v2, p3

    move-wide/from16 v3, p5

    const v5, 0x3f666666    # 0.9f

    .line 413
    :try_start_0
    invoke-static/range {p0 .. p1}, Lcom/jo0sef/netscope/Net;->ipString(J)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    invoke-static {v6, v7}, Lcom/jo0sef/netscope/Net;->ping(Ljava/lang/String;I)D

    move-result-wide v8

    const-wide/16 v10, 0x0

    cmpl-double v6, v8, v10

    const/4 v10, 0x0

    if-ltz v6, :cond_0

    move v6, v7

    goto :goto_0

    :cond_0
    move v6, v10

    .line 415
    :goto_0
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    if-eqz v6, :cond_1

    .line 416
    sget-object v12, Lcom/jo0sef/netscope/Net;->PROBE_PORTS:[I

    goto :goto_1

    :cond_1
    const/16 v12, 0x50

    const/16 v13, 0x1bb

    const v14, 0xf27e

    const/16 v15, 0x1bd

    filled-new-array {v12, v13, v14, v15}, [I

    move-result-object v12

    .line 417
    :goto_1
    array-length v13, v12

    :goto_2
    if-ge v10, v13, :cond_5

    aget v14, v12, v10

    if-eqz v6, :cond_2

    const/16 v15, 0xfa

    goto :goto_3

    :cond_2
    const/16 v15, 0xc8

    .line 418
    :goto_3
    invoke-static {v0, v1, v14, v15}, Lcom/jo0sef/netscope/Net;->tcp(JII)I

    move-result v15

    if-ltz v15, :cond_3

    move v6, v7

    :cond_3
    if-ne v15, v7, :cond_4

    .line 420
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v11, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :cond_5
    if-eqz v6, :cond_6

    .line 423
    new-instance v6, Lcom/jo0sef/netscope/Net$Dev;

    invoke-direct {v6}, Lcom/jo0sef/netscope/Net$Dev;-><init>()V

    iput-wide v0, v6, Lcom/jo0sef/netscope/Net$Dev;->ip:J

    iput-wide v8, v6, Lcom/jo0sef/netscope/Net$Dev;->ping:D

    iput-object v11, v6, Lcom/jo0sef/netscope/Net$Dev;->ports:Ljava/util/List;

    .line 424
    invoke-static/range {p0 .. p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    move-object/from16 v1, p2

    invoke-interface {v1, v0, v6}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_6

    invoke-interface {v2, v6}, Lcom/jo0sef/netscope/Net$Listener;->device(Lcom/jo0sef/netscope/Net$Dev;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 427
    :cond_6
    invoke-virtual/range {p4 .. p4}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    .line 428
    rem-int/lit8 v1, v0, 0x8

    if-nez v1, :cond_7

    int-to-float v0, v0

    mul-float/2addr v0, v5

    long-to-float v1, v3

    div-float/2addr v0, v1

    invoke-interface {v2, v0}, Lcom/jo0sef/netscope/Net$Listener;->progress(F)V

    :cond_7
    return-void

    :catchall_0
    move-exception v0

    .line 427
    invoke-virtual/range {p4 .. p4}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v1

    .line 428
    rem-int/lit8 v6, v1, 0x8

    if-nez v6, :cond_8

    int-to-float v1, v1

    mul-float/2addr v1, v5

    long-to-float v3, v3

    div-float/2addr v1, v3

    invoke-interface {v2, v1}, Lcom/jo0sef/netscope/Net$Listener;->progress(F)V

    .line 429
    :cond_8
    throw v0
.end method

.method static synthetic lambda$scan$3(Lcom/jo0sef/netscope/Net$Dev;Lcom/jo0sef/netscope/Net$Bonjour;Landroid/content/Context;)V
    .locals 7

    .line 448
    iget-wide v0, p0, Lcom/jo0sef/netscope/Net$Dev;->ip:J

    invoke-static {v0, v1}, Lcom/jo0sef/netscope/Net;->reverseDns(J)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 449
    iget-wide v0, p0, Lcom/jo0sef/netscope/Net$Dev;->ip:J

    invoke-static {v0, v1}, Lcom/jo0sef/netscope/Net;->mdnsName(J)Ljava/lang/String;

    move-result-object v0

    .line 450
    :cond_0
    iget-wide v1, p0, Lcom/jo0sef/netscope/Net$Dev;->ip:J

    invoke-static {v1, v2}, Lcom/jo0sef/netscope/Net;->nbnsInfo(J)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    if-eqz v1, :cond_1

    .line 451
    aget-object v0, v1, v2

    .line 452
    :cond_1
    iget-object v3, p0, Lcom/jo0sef/netscope/Net$Dev;->mac:Ljava/lang/String;

    const/4 v4, 0x1

    if-nez v3, :cond_2

    if-eqz v1, :cond_2

    aget-object v1, v1, v4

    if-eqz v1, :cond_2

    iput-object v1, p0, Lcom/jo0sef/netscope/Net$Dev;->mac:Ljava/lang/String;

    .line 453
    :cond_2
    iget-object v1, p0, Lcom/jo0sef/netscope/Net$Dev;->mac:Ljava/lang/String;

    if-nez v1, :cond_4

    if-nez p1, :cond_3

    const/4 p1, 0x0

    goto :goto_0

    :cond_3
    iget-object p1, p1, Lcom/jo0sef/netscope/Net$Bonjour;->macs:Ljava/util/Map;

    iget-wide v5, p0, Lcom/jo0sef/netscope/Net$Dev;->ip:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :goto_0
    if-eqz p1, :cond_4

    iput-object p1, p0, Lcom/jo0sef/netscope/Net$Dev;->mac:Ljava/lang/String;

    :cond_4
    if-eqz v0, :cond_5

    .line 454
    iput-object v0, p0, Lcom/jo0sef/netscope/Net$Dev;->host:Ljava/lang/String;

    .line 455
    :cond_5
    iget-object p1, p0, Lcom/jo0sef/netscope/Net$Dev;->mac:Ljava/lang/String;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/jo0sef/netscope/Net$Dev;->mac:Ljava/lang/String;

    invoke-static {p2, p1}, Lcom/jo0sef/netscope/Net;->vendor(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/jo0sef/netscope/Net$Dev;->vendor:Ljava/lang/String;

    :cond_6
    const-wide/high16 p1, -0x4010000000000000L    # -1.0

    :goto_1
    const/4 v0, 0x2

    if-ge v2, v0, :cond_9

    .line 457
    iget-wide v0, p0, Lcom/jo0sef/netscope/Net$Dev;->ip:J

    invoke-static {v0, v1}, Lcom/jo0sef/netscope/Net;->ipString(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v4}, Lcom/jo0sef/netscope/Net;->ping(Ljava/lang/String;I)D

    move-result-wide v0

    const-wide/16 v5, 0x0

    cmpl-double v3, v0, v5

    if-ltz v3, :cond_8

    cmpg-double v3, p1, v5

    if-ltz v3, :cond_7

    cmpg-double v3, v0, p1

    if-gez v3, :cond_8

    :cond_7
    move-wide p1, v0

    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 458
    :cond_9
    iput-wide p1, p0, Lcom/jo0sef/netscope/Net$Dev;->ping:D

    return-void
.end method

.method static synthetic lambda$scan$4(Lcom/jo0sef/netscope/Net$Dev;Lcom/jo0sef/netscope/Net$Dev;)I
    .locals 2

    .line 470
    iget-wide v0, p0, Lcom/jo0sef/netscope/Net$Dev;->ip:J

    iget-wide p0, p1, Lcom/jo0sef/netscope/Net$Dev;->ip:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$scan$5(Lcom/jo0sef/netscope/Net$Listener;Lcom/jo0sef/netscope/Net$Bonjour;Landroid/content/Context;)V
    .locals 24

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    .line 395
    invoke-static {}, Lcom/jo0sef/netscope/Net;->localNet()[J

    move-result-object v0

    if-nez v0, :cond_0

    .line 396
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v8, v0}, Lcom/jo0sef/netscope/Net$Listener;->done(Ljava/util/List;)V

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 397
    aget-wide v2, v0, v1

    long-to-int v2, v2

    const/16 v3, 0x16

    if-lt v2, v3, :cond_1

    const/16 v3, 0x1e

    if-le v2, v3, :cond_2

    :cond_1
    const/16 v2, 0x18

    :cond_2
    rsub-int/lit8 v2, v2, 0x20

    const-wide v3, 0xffffffffL

    shl-long v5, v3, v2

    and-long v10, v5, v3

    const/4 v2, 0x0

    .line 400
    aget-wide v12, v0, v2

    and-long v14, v12, v10

    not-long v5, v10

    and-long v16, v5, v3

    .line 403
    new-instance v6, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v6}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 404
    new-instance v18, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct/range {v18 .. v18}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    .line 405
    new-instance v0, Lcom/jo0sef/netscope/Net$Dev;

    invoke-direct {v0}, Lcom/jo0sef/netscope/Net$Dev;-><init>()V

    iput-wide v12, v0, Lcom/jo0sef/netscope/Net$Dev;->ip:J

    iput-boolean v1, v0, Lcom/jo0sef/netscope/Net$Dev;->me:Z

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lcom/jo0sef/netscope/Net$Dev;->ping:D

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v6, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 406
    invoke-interface {v8, v0}, Lcom/jo0sef/netscope/Net$Listener;->device(Lcom/jo0sef/netscope/Net$Dev;)V

    const/16 v0, 0x14

    .line 407
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v7

    const-wide/16 v19, 0x1

    move-wide/from16 v21, v19

    :goto_0
    cmp-long v0, v21, v16

    if-gez v0, :cond_4

    add-long v1, v14, v21

    cmp-long v0, v1, v12

    if-nez v0, :cond_3

    .line 410
    invoke-virtual/range {v18 .. v18}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-object/from16 v23, v6

    move-object v8, v7

    goto :goto_1

    .line 411
    :cond_3
    new-instance v5, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda0;

    move-object v0, v5

    move-object v3, v6

    move-object/from16 v4, p0

    move-object v9, v5

    move-object/from16 v5, v18

    move-object/from16 v23, v6

    move-object v8, v7

    move-wide/from16 v6, v16

    invoke-direct/range {v0 .. v7}, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda0;-><init>(JLjava/util/Map;Lcom/jo0sef/netscope/Net$Listener;Ljava/util/concurrent/atomic/AtomicInteger;J)V

    invoke-interface {v8, v9}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    :goto_1
    add-long v21, v21, v19

    move-object/from16 v9, p1

    move-object v7, v8

    move-object/from16 v6, v23

    move-object/from16 v8, p0

    goto :goto_0

    :cond_4
    move-object/from16 v23, v6

    move-object v8, v7

    .line 432
    invoke-interface {v8}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 433
    :try_start_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x3c

    invoke-interface {v8, v1, v2, v0}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 435
    :catch_0
    invoke-static {}, Lcom/jo0sef/netscope/Net;->readArp()Ljava/util/Map;

    move-result-object v0

    .line 436
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 437
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    and-long v4, v2, v10

    cmp-long v4, v4, v14

    if-nez v4, :cond_7

    cmp-long v4, v2, v12

    if-nez v4, :cond_5

    goto :goto_2

    .line 439
    :cond_5
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    move-object/from16 v5, v23

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/jo0sef/netscope/Net$Dev;

    if-nez v4, :cond_6

    .line 440
    new-instance v4, Lcom/jo0sef/netscope/Net$Dev;

    invoke-direct {v4}, Lcom/jo0sef/netscope/Net$Dev;-><init>()V

    iput-wide v2, v4, Lcom/jo0sef/netscope/Net$Dev;->ip:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v5, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v2, p0

    move-object v3, v5

    invoke-interface {v2, v4}, Lcom/jo0sef/netscope/Net$Listener;->device(Lcom/jo0sef/netscope/Net$Dev;)V

    goto :goto_3

    :cond_6
    move-object/from16 v2, p0

    move-object v3, v5

    .line 441
    :goto_3
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, v4, Lcom/jo0sef/netscope/Net$Dev;->mac:Ljava/lang/String;

    move-object/from16 v23, v3

    goto :goto_2

    :cond_7
    move-object/from16 v2, p0

    goto :goto_2

    :cond_8
    move-object/from16 v2, p0

    move-object/from16 v3, v23

    const/16 v0, 0x8

    .line 444
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    .line 445
    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/jo0sef/netscope/Net$Dev;

    .line 446
    iget-boolean v5, v4, Lcom/jo0sef/netscope/Net$Dev;->me:Z

    if-eqz v5, :cond_9

    goto :goto_4

    .line 447
    :cond_9
    new-instance v5, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda1;

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    invoke-direct {v5, v4, v6, v7}, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda1;-><init>(Lcom/jo0sef/netscope/Net$Dev;Lcom/jo0sef/netscope/Net$Bonjour;Landroid/content/Context;)V

    invoke-interface {v0, v5}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    goto :goto_4

    :cond_a
    move-object/from16 v6, p1

    .line 461
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 462
    :try_start_1
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x1e

    invoke-interface {v0, v4, v5, v1}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    if-eqz v6, :cond_d

    .line 464
    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jo0sef/netscope/Net$Dev;

    .line 465
    iget-object v4, v6, Lcom/jo0sef/netscope/Net$Bonjour;->names:Ljava/util/Map;

    iget-wide v7, v1, Lcom/jo0sef/netscope/Net$Dev;->ip:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_c

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_c

    iput-object v4, v1, Lcom/jo0sef/netscope/Net$Dev;->bonjour:Ljava/lang/String;

    .line 466
    :cond_c
    iget-object v4, v6, Lcom/jo0sef/netscope/Net$Bonjour;->types:Ljava/util/Map;

    iget-wide v7, v1, Lcom/jo0sef/netscope/Net$Dev;->ip:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Set;

    if-eqz v4, :cond_b

    iget-object v1, v1, Lcom/jo0sef/netscope/Net$Dev;->services:Ljava/util/Set;

    invoke-interface {v1, v4}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_5

    .line 469
    :cond_d
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 470
    new-instance v1, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 471
    invoke-interface {v2, v1}, Lcom/jo0sef/netscope/Net$Listener;->progress(F)V

    .line 472
    invoke-interface {v2, v0}, Lcom/jo0sef/netscope/Net$Listener;->done(Ljava/util/List;)V

    return-void
.end method

.method static localNet()[J
    .locals 1

    .line 88
    invoke-static {}, Lcom/jo0sef/netscope/Net;->netFromConnectivity()[J

    move-result-object v0

    if-nez v0, :cond_0

    .line 89
    invoke-static {}, Lcom/jo0sef/netscope/Net;->netFromWifiManager()[J

    move-result-object v0

    :cond_0
    if-nez v0, :cond_1

    .line 90
    invoke-static {}, Lcom/jo0sef/netscope/Net;->netFromInterfaces()[J

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method static mdnsName(J)Ljava/lang/String;
    .locals 11

    const-string v0, "\\."

    const-string v1, "."

    const/4 v2, 0x0

    .line 269
    :try_start_0
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v4, 0xc

    new-array v5, v4, [B

    .line 270
    fill-array-data v5, :array_0

    invoke-virtual {v3, v5}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 271
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v6, 0xff

    and-long v8, p0, v6

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v8, 0x8

    shr-long v9, p0, v8

    and-long/2addr v9, v6

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v9, 0x10

    shr-long v9, p0, v9

    and-long/2addr v9, v6

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x18

    shr-long v9, p0, v1

    and-long/2addr v6, v9

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ".in-addr.arpa"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 272
    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v5, v1

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    if-ge v7, v5, :cond_0

    aget-object v9, v1, v7

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    invoke-virtual {v3, v10}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v9}, Ljava/lang/String;->getBytes()[B

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/io/ByteArrayOutputStream;->write([B)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x5

    new-array v5, v1, [B

    .line 273
    fill-array-data v5, :array_1

    invoke-virtual {v3, v5}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 274
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    const/16 v5, 0x258

    const/16 v7, 0x14e9

    invoke-static {p0, p1, v7, v3, v5}, Lcom/jo0sef/netscope/Net;->udp(JI[BI)[B

    move-result-object p0

    if-eqz p0, :cond_9

    .line 275
    array-length p1, p0

    if-lt p1, v4, :cond_9

    const/4 p1, 0x6

    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    if-nez p1, :cond_1

    const/4 p1, 0x7

    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    if-nez p1, :cond_1

    goto/16 :goto_6

    :cond_1
    const/4 p1, 0x4

    .line 276
    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    shl-int/2addr p1, v8

    aget-byte v3, p0, v1

    and-int/lit16 v3, v3, 0xff

    or-int/2addr p1, v3

    move v5, v4

    move v3, v6

    :goto_1
    const/16 v7, 0xc0

    if-ge v3, p1, :cond_4

    .line 277
    :goto_2
    array-length v9, p0

    if-ge v5, v9, :cond_3

    aget-byte v9, p0, v5

    if-eqz v9, :cond_3

    and-int/lit16 v10, v9, 0xc0

    if-ne v10, v7, :cond_2

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_2
    and-int/lit16 v9, v9, 0xff

    add-int/lit8 v9, v9, 0x1

    add-int/2addr v5, v9

    goto :goto_2

    :cond_3
    :goto_3
    add-int/2addr v5, v1

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 278
    :cond_4
    :goto_4
    array-length p1, p0

    if-ge v5, p1, :cond_6

    aget-byte p1, p0, v5

    if-eqz p1, :cond_6

    and-int/lit16 v1, p1, 0xc0

    if-ne v1, v7, :cond_5

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_5
    and-int/lit16 p1, p1, 0xff

    add-int/lit8 p1, p1, 0x1

    add-int/2addr v5, p1

    goto :goto_4

    :cond_6
    :goto_5
    add-int/lit8 v5, v5, 0x1

    add-int/lit8 p1, v5, 0xa

    .line 280
    array-length v1, p0

    if-le p1, v1, :cond_7

    return-object v2

    .line 281
    :cond_7
    aget-byte v1, p0, v5

    and-int/lit16 v1, v1, 0xff

    shl-int/2addr v1, v8

    add-int/lit8 v5, v5, 0x1

    aget-byte v3, p0, v5

    and-int/lit16 v3, v3, 0xff

    or-int/2addr v1, v3

    if-eq v1, v4, :cond_8

    return-object v2

    .line 284
    :cond_8
    array-length v1, p0

    invoke-static {p0, v1, p1}, Lcom/jo0sef/netscope/Net;->dnsName([BII)Ljava/lang/String;

    move-result-object p0

    .line 285
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    aget-object p0, p0, v6

    .line 286
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-lez p1, :cond_9

    move-object v2, p0

    :catch_0
    :cond_9
    :goto_6
    return-object v2

    nop

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    :array_1
    .array-data 1
        0x0t
        0x0t
        0xct
        -0x80t
        0x1t
    .end array-data
.end method

.method static nbnsInfo(J)[Ljava/lang/String;
    .locals 10

    const/16 v0, 0x32

    const/4 v1, 0x0

    :try_start_0
    new-array v0, v0, [B

    const/16 v2, 0x4e

    const/4 v3, 0x0

    aput-byte v2, v0, v3

    const/16 v2, 0x42

    const/4 v4, 0x1

    aput-byte v2, v0, v4

    const/4 v2, 0x5

    aput-byte v4, v0, v2

    const/16 v2, 0x20

    const/16 v5, 0xc

    aput-byte v2, v0, v5

    const/16 v2, 0xd

    const/16 v6, 0x43

    aput-byte v6, v0, v2

    const/16 v2, 0x4b

    const/16 v6, 0xe

    aput-byte v2, v0, v6

    move v2, v3

    :goto_0
    const/16 v7, 0x1e

    if-ge v2, v7, :cond_0

    add-int/lit8 v7, v2, 0xf

    const/16 v8, 0x41

    .line 295
    aput-byte v8, v0, v7

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/16 v2, 0x2f

    const/16 v7, 0x21

    aput-byte v7, v0, v2

    const/16 v2, 0x31

    aput-byte v4, v0, v2

    const/16 v2, 0x89

    const/16 v7, 0x258

    .line 297
    invoke-static {p0, p1, v2, v0, v7}, Lcom/jo0sef/netscope/Net;->udp(JI[BI)[B

    move-result-object p0

    if-eqz p0, :cond_8

    .line 298
    array-length p1, p0

    const/16 v0, 0x46

    if-ge p1, v0, :cond_1

    goto/16 :goto_5

    .line 300
    :cond_1
    aget-byte p1, p0, v5

    and-int/lit16 p1, p1, 0xff

    const/16 v0, 0xc0

    if-ne p1, v0, :cond_2

    goto :goto_1

    :cond_2
    const/16 v6, 0x2e

    :goto_1
    add-int/lit8 v6, v6, 0xa

    .line 302
    aget-byte p1, p0, v6

    and-int/lit16 p1, p1, 0xff

    add-int/lit8 v0, v6, 0x10

    .line 303
    array-length v2, p0

    if-gt v0, v2, :cond_8

    if-ge p1, v4, :cond_3

    goto :goto_5

    .line 304
    :cond_3
    new-instance v0, Ljava/lang/String;

    add-int/2addr v6, v4

    const/16 v2, 0xf

    invoke-direct {v0, p0, v6, v2}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    mul-int/lit8 p1, p1, 0x12

    add-int/2addr v6, p1

    add-int/lit8 p1, v6, 0x6

    .line 307
    array-length v2, p0

    if-gt p1, v2, :cond_6

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    move v2, v3

    :goto_2
    const/4 v5, 0x6

    if-ge v2, v5, :cond_5

    if-lez v2, :cond_4

    const/16 v5, 0x3a

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_4
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v7, "%02X"

    new-array v8, v4, [Ljava/lang/Object;

    add-int v9, v6, v2

    aget-byte v9, p0, v9

    and-int/lit16 v9, v9, 0xff

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v8, v3

    invoke-static {v5, v7, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_5
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/jo0sef/netscope/Net;->validMac(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_6

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_3

    :cond_6
    move-object p0, v1

    :goto_3
    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/String;

    .line 308
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_7

    goto :goto_4

    :cond_7
    move-object v0, v1

    :goto_4
    aput-object v0, p1, v3

    aput-object p0, p1, v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    :cond_8
    :goto_5
    return-object v1
.end method

.method static nbnsName(J)Ljava/lang/String;
    .locals 0

    .line 289
    invoke-static {p0, p1}, Lcom/jo0sef/netscope/Net;->nbnsInfo(J)[Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    aget-object p0, p0, p1

    :goto_0
    return-object p0
.end method

.method static netFromConnectivity()[J
    .locals 16

    const/4 v0, 0x0

    .line 95
    :try_start_0
    sget-object v1, Lcom/jo0sef/netscope/Net;->appCtx:Landroid/content/Context;

    if-eqz v1, :cond_8

    .line 96
    sget-object v1, Lcom/jo0sef/netscope/Net;->appCtx:Landroid/content/Context;

    const-string v2, "connectivity"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    .line 98
    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    move-object v6, v0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_7

    aget-object v7, v2, v5

    .line 99
    invoke-virtual {v1, v7}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v8

    .line 100
    invoke-virtual {v1, v7}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v7

    if-eqz v8, :cond_6

    if-nez v7, :cond_0

    goto :goto_4

    :cond_0
    const/4 v9, 0x1

    .line 102
    invoke-virtual {v8, v9}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v10

    if-nez v10, :cond_2

    const/4 v10, 0x3

    invoke-virtual {v8, v10}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v10

    if-eqz v10, :cond_1

    goto :goto_1

    :cond_1
    move v10, v4

    goto :goto_2

    :cond_2
    :goto_1
    move v10, v9

    .line 103
    :goto_2
    invoke-virtual {v8, v4}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v11

    .line 104
    invoke-virtual {v7}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_3
    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_6

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/net/LinkAddress;

    .line 105
    invoke-virtual {v12}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v13

    instance-of v13, v13, Ljava/net/Inet4Address;

    if-eqz v13, :cond_3

    invoke-virtual {v12}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v13

    invoke-virtual {v13}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v13

    if-nez v13, :cond_4

    goto :goto_3

    :cond_4
    const/4 v13, 0x2

    new-array v13, v13, [J

    .line 106
    invoke-virtual {v12}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v14

    invoke-virtual {v14}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/jo0sef/netscope/Net;->ipLong(Ljava/lang/String;)J

    move-result-wide v14

    aput-wide v14, v13, v4

    invoke-virtual {v12}, Landroid/net/LinkAddress;->getPrefixLength()I

    move-result v12

    int-to-long v14, v12

    aput-wide v14, v13, v9

    if-eqz v10, :cond_5

    return-object v13

    :cond_5
    if-nez v11, :cond_3

    if-nez v6, :cond_3

    const/4 v12, 0x4

    .line 108
    invoke-virtual {v8, v12}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v12
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v12, :cond_3

    move-object v6, v13

    goto :goto_3

    :cond_6
    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_7
    return-object v6

    :catchall_0
    :cond_8
    return-object v0
.end method

.method static netFromInterfaces()[J
    .locals 10

    const/4 v0, 0x0

    .line 129
    :try_start_0
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Collections;->list(Ljava/util/Enumeration;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v2, v0

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/net/NetworkInterface;

    .line 130
    invoke-virtual {v3}, Ljava/net/NetworkInterface;->isUp()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v3}, Ljava/net/NetworkInterface;->isLoopback()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    .line 131
    :cond_1
    invoke-virtual {v3}, Ljava/net/NetworkInterface;->getName()Ljava/lang/String;

    move-result-object v4

    .line 132
    invoke-virtual {v3}, Ljava/net/NetworkInterface;->getInterfaceAddresses()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/net/InterfaceAddress;

    .line 133
    invoke-virtual {v5}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v6

    instance-of v6, v6, Ljava/net/Inet4Address;

    if-eqz v6, :cond_2

    invoke-virtual {v5}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v6

    invoke-virtual {v6}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v6

    if-nez v6, :cond_3

    goto :goto_1

    :cond_3
    const/4 v6, 0x2

    new-array v6, v6, [J

    .line 134
    invoke-virtual {v5}, Ljava/net/InterfaceAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v7

    invoke-virtual {v7}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/jo0sef/netscope/Net;->ipLong(Ljava/lang/String;)J

    move-result-wide v7

    const/4 v9, 0x0

    aput-wide v7, v6, v9

    invoke-virtual {v5}, Ljava/net/InterfaceAddress;->getNetworkPrefixLength()S

    move-result v5

    int-to-long v7, v5

    const/4 v5, 0x1

    aput-wide v7, v6, v5

    const-string v5, "wlan"

    .line 135
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_5

    const-string v5, "ap"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_5

    const-string v5, "eth"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_2

    :cond_4
    if-nez v2, :cond_2

    const-string v5, "rmnet"

    .line 136
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "ccmni"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v5, :cond_2

    move-object v2, v6

    goto :goto_1

    :cond_5
    :goto_2
    return-object v6

    :cond_6
    return-object v2

    :catch_0
    return-object v0
.end method

.method static netFromWifiManager()[J
    .locals 13

    const/4 v0, 0x0

    .line 116
    :try_start_0
    sget-object v1, Lcom/jo0sef/netscope/Net;->appCtx:Landroid/content/Context;

    if-nez v1, :cond_0

    return-object v0

    .line 117
    :cond_0
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "wifi"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    .line 118
    invoke-virtual {v1}, Landroid/net/wifi/WifiManager;->getDhcpInfo()Landroid/net/DhcpInfo;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 119
    iget v2, v1, Landroid/net/DhcpInfo;->ipAddress:I

    if-nez v2, :cond_1

    goto :goto_1

    .line 120
    :cond_1
    iget v2, v1, Landroid/net/DhcpInfo;->ipAddress:I

    int-to-long v2, v2

    const-wide/16 v4, 0xff

    and-long/2addr v2, v4

    const/16 v6, 0x18

    shl-long/2addr v2, v6

    iget v7, v1, Landroid/net/DhcpInfo;->ipAddress:I

    const/16 v8, 0x8

    shr-int/2addr v7, v8

    int-to-long v9, v7

    and-long/2addr v9, v4

    const/16 v7, 0x10

    shl-long/2addr v9, v7

    or-long/2addr v2, v9

    iget v9, v1, Landroid/net/DhcpInfo;->ipAddress:I

    shr-int/2addr v9, v7

    int-to-long v9, v9

    and-long/2addr v9, v4

    shl-long/2addr v9, v8

    or-long/2addr v2, v9

    iget v9, v1, Landroid/net/DhcpInfo;->ipAddress:I

    shr-int/2addr v9, v6

    int-to-long v9, v9

    and-long/2addr v9, v4

    or-long/2addr v2, v9

    .line 121
    iget v9, v1, Landroid/net/DhcpInfo;->netmask:I

    int-to-long v9, v9

    and-long/2addr v9, v4

    shl-long/2addr v9, v6

    iget v11, v1, Landroid/net/DhcpInfo;->netmask:I

    shr-int/2addr v11, v8

    int-to-long v11, v11

    and-long/2addr v11, v4

    shl-long/2addr v11, v7

    or-long/2addr v9, v11

    iget v11, v1, Landroid/net/DhcpInfo;->netmask:I

    shr-int/lit8 v7, v11, 0x10

    int-to-long v11, v7

    and-long/2addr v11, v4

    shl-long v7, v11, v8

    or-long/2addr v7, v9

    iget v1, v1, Landroid/net/DhcpInfo;->netmask:I

    shr-int/2addr v1, v6

    int-to-long v9, v1

    and-long/2addr v4, v9

    or-long/2addr v4, v7

    const-wide/16 v7, 0x0

    cmp-long v1, v4, v7

    if-nez v1, :cond_2

    goto :goto_0

    .line 122
    :cond_2
    invoke-static {v4, v5}, Ljava/lang/Long;->bitCount(J)I

    move-result v6

    :goto_0
    const/4 v1, 0x2

    new-array v1, v1, [J

    const/4 v4, 0x0

    aput-wide v2, v1, v4

    const/4 v2, 0x1

    int-to-long v3, v6

    aput-wide v3, v1, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    :cond_3
    :goto_1
    return-object v0
.end method

.method static ping(Ljava/lang/String;I)D
    .locals 8

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    .line 196
    :try_start_0
    new-instance v2, Ljava/lang/ProcessBuilder;

    const/4 v3, 0x6

    new-array v3, v3, [Ljava/lang/String;

    const-string v4, "ping"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "-c"

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const-string v4, "1"

    const/4 v7, 0x2

    aput-object v4, v3, v7

    const-string v4, "-W"

    const/4 v7, 0x3

    aput-object v4, v3, v7

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x4

    aput-object p1, v3, v4

    const/4 p1, 0x5

    aput-object p0, v3, p1

    invoke-direct {v2, v3}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p0

    .line 197
    new-instance p1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-wide v2, v0

    .line 199
    :catch_0
    :cond_0
    :goto_0
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    const-string v6, "time="

    .line 200
    invoke-virtual {v4, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-ltz v6, :cond_0

    add-int/lit8 v6, v6, 0x5

    .line 201
    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v6, " "

    invoke-virtual {v4, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    aget-object v4, v4, v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 203
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    return-wide v2

    :catch_1
    return-wide v0
.end method

.method static portScan(JLjava/util/Collection;I)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/Collection<",
            "Ljava/lang/Integer;",
            ">;I)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 230
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    const/16 v1, 0x18

    .line 231
    invoke-static {v1}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v7

    .line 232
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    new-instance v8, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda4;

    move-object v1, v8

    move-wide v2, p0

    move v5, p3

    move-object v6, v0

    invoke-direct/range {v1 .. v6}, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda4;-><init>(JIILjava/util/List;)V

    invoke-interface {v7, v8}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    goto :goto_0

    .line 233
    :cond_0
    invoke-interface {v7}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 234
    :try_start_0
    sget-object p0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 p1, 0xf

    invoke-interface {v7, p1, p2, p0}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 235
    :catch_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 236
    invoke-static {p0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    return-object p0
.end method

.method static readArp()Ljava/util/Map;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "\\s+"

    .line 162
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const/4 v2, 0x2

    const/4 v3, 0x0

    .line 164
    :try_start_0
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/FileReader;

    const-string v6, "/proc/net/arp"

    invoke-direct {v5, v6}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 165
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    .line 167
    :cond_0
    :goto_0
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 168
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 169
    array-length v6, v5

    const/4 v7, 0x4

    if-lt v6, v7, :cond_0

    const/4 v6, 0x3

    aget-object v7, v5, v6

    const-string v8, "00:00:00:00:00:00"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    aget-object v7, v5, v2

    const-string v8, "0x0"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    aget-object v7, v5, v3

    invoke-static {v7}, Lcom/jo0sef/netscope/Net;->ipLong(Ljava/lang/String;)J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    aget-object v5, v5, v6

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 171
    :cond_1
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const-string v4, "-4"

    const-string v5, "show"

    const-string v6, "ip"

    const-string v7, "neigh"

    .line 174
    filled-new-array {v6, v4, v7, v5}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "/system/bin/ip"

    filled-new-array {v5, v7}, [Ljava/lang/String;

    move-result-object v5

    filled-new-array {v4, v5}, [[Ljava/lang/String;

    move-result-object v4

    move v5, v3

    :goto_1
    if-ge v5, v2, :cond_5

    aget-object v6, v4, v5

    .line 176
    :try_start_1
    new-instance v7, Ljava/lang/ProcessBuilder;

    invoke-direct {v7, v6}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    const/4 v6, 0x1

    invoke-virtual {v7, v6}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v6

    .line 177
    new-instance v7, Ljava/io/BufferedReader;

    new-instance v8, Ljava/io/InputStreamReader;

    invoke-virtual {v6}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v7, v8}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 179
    :cond_2
    :goto_2
    invoke-virtual {v7}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_4

    const-string v9, "lladdr "

    .line 180
    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    if-gez v9, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit8 v9, v9, 0x7

    .line 182
    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    aget-object v9, v9, v3

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    .line 183
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    aget-object v8, v8, v3

    .line 184
    invoke-static {v9}, Lcom/jo0sef/netscope/Net;->validMac(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_2

    const/16 v10, 0x2e

    invoke-virtual {v8, v10}, Ljava/lang/String;->indexOf(I)I

    move-result v10

    if-lez v10, :cond_2

    invoke-static {v8}, Lcom/jo0sef/netscope/Net;->ipLong(Ljava/lang/String;)J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v1, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_2

    invoke-static {v8}, Lcom/jo0sef/netscope/Net;->ipLong(Ljava/lang/String;)J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v1, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 186
    :cond_4
    invoke-virtual {v6}, Ljava/lang/Process;->waitFor()I

    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_5
    return-object v1
.end method

.method static reverseDns(J)Ljava/lang/String;
    .locals 3

    .line 312
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    .line 314
    :try_start_0
    new-instance v1, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda5;-><init>(J)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p0

    .line 319
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x5dc

    invoke-interface {p0, v1, v2, p1}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 320
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-object p0

    :catchall_0
    move-exception p0

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    throw p0

    :catch_0
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    const/4 p0, 0x0

    return-object p0
.end method

.method static scan(Landroid/content/Context;Lcom/jo0sef/netscope/Net$Bonjour;Lcom/jo0sef/netscope/Net$Listener;)V
    .locals 2

    .line 394
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda3;

    invoke-direct {v1, p2, p1, p0}, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda3;-><init>(Lcom/jo0sef/netscope/Net$Listener;Lcom/jo0sef/netscope/Net$Bonjour;Landroid/content/Context;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 473
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method static tcp(JII)I
    .locals 3

    .line 210
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    const/4 v1, -0x1

    .line 212
    :try_start_0
    new-instance v2, Ljava/net/InetSocketAddress;

    invoke-static {p0, p1}, Lcom/jo0sef/netscope/Net;->ipString(J)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0, p2}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v2, p3}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V
    :try_end_0
    .catch Ljava/net/ConnectException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 217
    :try_start_1
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    goto :goto_0

    :catch_1
    :try_start_2
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    return v1

    :catch_3
    move-exception p0

    .line 215
    :try_start_3
    invoke-virtual {p0}, Ljava/net/ConnectException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "refused"

    .line 216
    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "ECONNREFUSED"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz p0, :cond_1

    :cond_0
    const/4 v1, 0x0

    .line 217
    :cond_1
    :try_start_4
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    return v1

    :goto_0
    :try_start_5
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    throw p0
.end method

.method static udp(JI[BI)[B
    .locals 3

    const/4 v0, 0x0

    .line 258
    :try_start_0
    new-instance v1, Ljava/net/DatagramSocket;

    invoke-direct {v1}, Ljava/net/DatagramSocket;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 259
    :try_start_1
    invoke-virtual {v1, p4}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    .line 260
    new-instance p4, Ljava/net/DatagramPacket;

    array-length v2, p3

    invoke-static {p0, p1}, Lcom/jo0sef/netscope/Net;->ipString(J)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p0

    invoke-direct {p4, p3, v2, p0, p2}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    invoke-virtual {v1, p4}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    const/16 p0, 0x400

    new-array p1, p0, [B

    .line 262
    new-instance p2, Ljava/net/DatagramPacket;

    invoke-direct {p2, p1, p0}, Ljava/net/DatagramPacket;-><init>([BI)V

    .line 263
    invoke-virtual {v1, p2}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    .line 264
    invoke-virtual {p2}, Ljava/net/DatagramPacket;->getLength()I

    move-result p0

    invoke-static {p1, p0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 265
    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    move-object v0, v1

    goto :goto_0

    :catchall_1
    move-exception p0

    :goto_0
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V

    :cond_0
    throw p0

    :catch_0
    move-object v1, v0

    :catch_1
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V

    :cond_1
    return-object v0
.end method

.method static validMac(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_0

    const-string v0, "([0-9A-F]{2}:){5}[0-9A-F]{2}"

    .line 191
    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "00:00:00:00:00:00"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "FF:FF:FF:FF:FF:FF"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "02:00:00:00:00:00"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static declared-synchronized vendor(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    const-class v0, Lcom/jo0sef/netscope/Net;

    monitor-enter v0

    const/4 v1, 0x0

    if-eqz p1, :cond_4

    .line 146
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v3, 0x8

    if-ge v2, v3, :cond_0

    goto :goto_1

    .line 148
    :cond_0
    :try_start_1
    sget-object v2, Lcom/jo0sef/netscope/Net;->oui:Ljava/util/HashMap;

    const/4 v3, 0x0

    const/4 v4, 0x6

    if-nez v2, :cond_3

    .line 149
    new-instance v2, Ljava/util/HashMap;

    const v5, 0xc350

    invoke-direct {v2, v5}, Ljava/util/HashMap;-><init>(I)V

    sput-object v2, Lcom/jo0sef/netscope/Net;->oui:Ljava/util/HashMap;

    .line 150
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v6, "oui.txt"

    invoke-virtual {p0, v6}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    const-string v6, "UTF-8"

    invoke-direct {v5, p0, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 152
    :cond_1
    :goto_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-le v5, v4, :cond_1

    sget-object v5, Lcom/jo0sef/netscope/Net;->oui:Ljava/util/HashMap;

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, v6, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 153
    :cond_2
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    :cond_3
    const-string p0, ":"

    const-string v2, ""

    .line 155
    invoke-virtual {p1, p0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 156
    sget-object p1, Lcom/jo0sef/netscope/Net;->oui:Ljava/util/HashMap;

    invoke-virtual {p1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object p0

    .line 157
    :catch_0
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 146
    :cond_4
    :goto_1
    monitor-exit v0

    return-object v1
.end method
