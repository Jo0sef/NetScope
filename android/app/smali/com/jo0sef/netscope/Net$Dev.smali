.class Lcom/jo0sef/netscope/Net$Dev;
.super Ljava/lang/Object;
.source "Net.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jo0sef/netscope/Net;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Dev"
.end annotation


# instance fields
.field bonjour:Ljava/lang/String;

.field host:Ljava/lang/String;

.field ip:J

.field isNew:Z

.field mac:Ljava/lang/String;

.field me:Z

.field ping:D

.field ports:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field services:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field vendor:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/jo0sef/netscope/Net$Dev;->services:Ljava/util/Set;

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jo0sef/netscope/Net$Dev;->ports:Ljava/util/List;

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    .line 19
    iput-wide v0, p0, Lcom/jo0sef/netscope/Net$Dev;->ping:D

    return-void
.end method


# virtual methods
.method hasPort(I)Z
    .locals 1

    .line 21
    iget-object v0, p0, Lcom/jo0sef/netscope/Net$Dev;->ports:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method hasSvc(Ljava/lang/String;)Z
    .locals 3

    .line 22
    iget-object v0, p0, Lcom/jo0sef/netscope/Net$Dev;->services:Ljava/util/Set;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/jo0sef/netscope/Net$Dev;->services:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    monitor-exit v0

    const/4 p1, 0x1

    return p1

    :cond_1
    monitor-exit v0

    const/4 p1, 0x0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method icon()Ljava/lang/String;
    .locals 3

    .line 53
    invoke-static/range {p0 .. p0}, Lcom/jo0sef/netscope/Ui2;->kindOf(Lcom/jo0sef/netscope/Net$Dev;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Router"

    .line 54
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "\ud83d\udce1"

    return-object v0

    :cond_0
    const-string v1, "iPad"

    .line 55
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "\ud83d\udcf1"

    if-eqz v1, :cond_1

    return-object v2

    :cond_1
    const-string v1, "phone"

    .line 56
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "iPhone"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_3

    :cond_2
    const-string v1, "Mac"

    .line 57
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    const-string v1, "Windows PC"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_2

    :cond_3
    const-string v1, "TV"

    .line 58
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b

    const-string v1, "Cast"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_1

    :cond_4
    const-string v1, "speaker"

    .line 59
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v0, "\ud83d\udd0a"

    return-object v0

    :cond_5
    const-string v1, "Printer"

    .line 60
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v0, "\ud83d\udda8"

    return-object v0

    :cond_6
    const-string v1, "camera"

    .line 61
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v0, "\ud83d\udcf7"

    return-object v0

    :cond_7
    const-string v1, "Server"

    .line 62
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_a

    const-string v1, "NAS"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_0

    :cond_8
    const-string v1, "Apple"

    .line 63
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, ""

    return-object v0

    :cond_9
    const-string v0, "\u2753"

    return-object v0

    :cond_a
    :goto_0
    const-string v0, "\ud83d\udda5"

    return-object v0

    :cond_b
    :goto_1
    const-string v0, "\ud83d\udcfa"

    return-object v0

    :cond_c
    :goto_2
    const-string v0, "\ud83d\udcbb"

    return-object v0

    :cond_d
    :goto_3
    return-object v2
.end method

.method ipStr()Ljava/lang/String;
    .locals 2

    .line 20
    iget-wide v0, p0, Lcom/jo0sef/netscope/Net$Dev;->ip:J

    invoke-static {v0, v1}, Lcom/jo0sef/netscope/Net;->ipString(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method kind()Ljava/lang/String;
    .locals 12

    .line 25
    iget-boolean v0, p0, Lcom/jo0sef/netscope/Net$Dev;->me:Z

    if-eqz v0, :cond_0

    const-string v0, "This phone"

    return-object v0

    .line 26
    :cond_0
    iget-object v0, p0, Lcom/jo0sef/netscope/Net$Dev;->bonjour:Ljava/lang/String;

    const-string v1, ""

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/jo0sef/netscope/Net$Dev;->host:Ljava/lang/String;

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    move-object v0, v1

    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 27
    iget-object v2, p0, Lcom/jo0sef/netscope/Net$Dev;->vendor:Ljava/lang/String;

    if-nez v2, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    :goto_1
    const-string v2, "googlecast"

    .line 28
    invoke-virtual {p0, v2}, Lcom/jo0sef/netscope/Net$Dev;->hasSvc(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "Smart TV"

    const-string v4, "tv"

    if-nez v2, :cond_28

    const/16 v2, 0x1f48

    invoke-virtual {p0, v2}, Lcom/jo0sef/netscope/Net$Dev;->hasPort(I)Z

    move-result v2

    if-nez v2, :cond_28

    const/16 v2, 0x1f49

    invoke-virtual {p0, v2}, Lcom/jo0sef/netscope/Net$Dev;->hasPort(I)Z

    move-result v2

    if-eqz v2, :cond_4

    goto/16 :goto_f

    :cond_4
    const-string v2, "iphone"

    .line 29
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v0, "iPhone"

    return-object v0

    :cond_5
    const-string v2, "ipad"

    .line 30
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v0, "iPad"

    return-object v0

    :cond_6
    const-string v2, "macbook"

    .line 31
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_27

    const-string v2, "imac"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_27

    const-string v2, "mac-"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_27

    const-string v2, "mac mini"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7

    goto/16 :goto_e

    :cond_7
    const-string v2, "android"

    .line 32
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v5, "Android phone"

    if-nez v2, :cond_26

    const-string v2, "galaxy"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_26

    const-string v2, "pixel"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_26

    const-string v2, "xiaomi"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_26

    const-string v6, "redmi"

    invoke-virtual {v0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_26

    const-string v6, "oppo"

    invoke-virtual {v0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_26

    const-string v7, "huawei"

    invoke-virtual {v0, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_26

    const-string v8, "realme"

    invoke-virtual {v0, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_26

    const-string v9, "poco"

    invoke-virtual {v0, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_8

    goto/16 :goto_d

    :cond_8
    const-string v9, "desktop"

    .line 33
    invoke-virtual {v0, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    const-string v10, "Windows PC"

    if-nez v9, :cond_25

    const-string v9, "laptop"

    invoke-virtual {v0, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_25

    const-string v9, "-pc"

    invoke-virtual {v0, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_9

    goto/16 :goto_c

    .line 34
    :cond_9
    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_24

    const-string v4, "roku"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_24

    const-string v4, "bravia"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_a

    goto/16 :goto_b

    :cond_a
    const-string v3, "echo"

    .line 35
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_23

    const-string v3, "alexa"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_23

    const-string v3, "homepod"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto/16 :goto_a

    :cond_b
    const-string v0, "printer"

    .line 36
    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasSvc(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_22

    const-string v0, "ipp"

    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasSvc(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_22

    const/16 v0, 0x238c

    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasPort(I)Z

    move-result v0

    if-nez v0, :cond_22

    const/16 v0, 0x277

    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasPort(I)Z

    move-result v0

    if-nez v0, :cond_22

    const/16 v0, 0x203

    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasPort(I)Z

    move-result v0

    if-eqz v0, :cond_c

    goto/16 :goto_9

    :cond_c
    const-string v0, "airplay"

    .line 37
    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasSvc(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_21

    const-string v0, "raop"

    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasSvc(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_21

    const/16 v0, 0x1b58

    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasPort(I)Z

    move-result v0

    if-eqz v0, :cond_d

    goto/16 :goto_8

    :cond_d
    const v0, 0xf27e

    .line 38
    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasPort(I)Z

    move-result v0

    if-eqz v0, :cond_e

    const-string v0, "iPhone / iPad"

    return-object v0

    :cond_e
    const/16 v0, 0x22a

    .line 39
    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasPort(I)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string v0, "IP camera"

    return-object v0

    :cond_f
    const/16 v0, 0xd3d

    .line 40
    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasPort(I)Z

    move-result v0

    if-nez v0, :cond_20

    const/16 v0, 0x87

    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasPort(I)Z

    move-result v0

    if-nez v0, :cond_20

    const/16 v0, 0x8b

    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasPort(I)Z

    move-result v0

    if-eqz v0, :cond_10

    goto/16 :goto_7

    :cond_10
    const/16 v0, 0x1bd

    .line 41
    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasPort(I)Z

    move-result v0

    if-nez v0, :cond_1f

    const/16 v0, 0x224

    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasPort(I)Z

    move-result v0

    if-nez v0, :cond_1f

    const-string v0, "smb"

    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasSvc(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto/16 :goto_6

    :cond_11
    const/16 v0, 0x16

    .line 42
    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasPort(I)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, "Server / Linux"

    return-object v0

    :cond_12
    const-string v0, "samsung"

    .line 43
    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1e

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1e

    invoke-virtual {v1, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1e

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1e

    const-string v0, "vivo"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1e

    const-string v0, "oneplus"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1e

    const-string v0, "motorola"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1e

    invoke-virtual {v1, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto/16 :goto_5

    :cond_13
    const-string v0, "apple"

    .line 44
    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v2, "Apple device"

    if-eqz v0, :cond_14

    return-object v2

    :cond_14
    const-string v0, "tp-link"

    .line 45
    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-wide/16 v3, 0xfe

    const-string v5, "Router"

    const-wide/16 v6, 0x1

    const-wide/16 v8, 0xff

    if-nez v0, :cond_15

    const-string v0, "tplink"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "huawei tech"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "zte"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "netgear"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "d-link"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "mikrotik"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_16

    :cond_15
    iget-wide v0, p0, Lcom/jo0sef/netscope/Net$Dev;->ip:J

    and-long v10, v0, v8

    cmp-long v10, v10, v6

    if-eqz v10, :cond_1e

    and-long/2addr v0, v8

    cmp-long v0, v0, v3

    if-nez v0, :cond_16

    goto :goto_5

    :cond_16
    const-string v0, "companion-link"

    .line 46
    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasSvc(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1d

    const-string v0, "device-info"

    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasSvc(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_4

    .line 47
    :cond_17
    iget-wide v0, p0, Lcom/jo0sef/netscope/Net$Dev;->ip:J

    and-long/2addr v0, v8

    cmp-long v2, v0, v6

    const/16 v6, 0x1bb

    const/16 v7, 0x50

    if-eqz v2, :cond_18

    cmp-long v0, v0, v3

    if-nez v0, :cond_19

    .line 48
    :cond_18
    invoke-virtual {p0, v7}, Lcom/jo0sef/netscope/Net$Dev;->hasPort(I)Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {p0, v6}, Lcom/jo0sef/netscope/Net$Dev;->hasPort(I)Z

    move-result v0

    if-nez v0, :cond_1c

    const/16 v0, 0x35

    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasPort(I)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_3

    .line 49
    :cond_19
    invoke-virtual {p0, v7}, Lcom/jo0sef/netscope/Net$Dev;->hasPort(I)Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-virtual {p0, v6}, Lcom/jo0sef/netscope/Net$Dev;->hasPort(I)Z

    move-result v0

    if-nez v0, :cond_1b

    const/16 v0, 0x1f90

    invoke-virtual {p0, v0}, Lcom/jo0sef/netscope/Net$Dev;->hasPort(I)Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_2

    :cond_1a
    const-string v0, "Unknown"

    return-object v0

    :cond_1b
    :goto_2
    const-string v0, "Web device"

    return-object v0

    :cond_1c
    :goto_3
    return-object v5

    :cond_1d
    :goto_4
    return-object v2

    :cond_1e
    :goto_5
    return-object v5

    :cond_1f
    :goto_6
    const-string v0, "Computer / NAS"

    return-object v0

    :cond_20
    :goto_7
    return-object v10

    :cond_21
    :goto_8
    const-string v0, "Apple TV / AirPlay"

    return-object v0

    :cond_22
    :goto_9
    const-string v0, "Printer"

    return-object v0

    :cond_23
    :goto_a
    const-string v0, "Smart speaker"

    return-object v0

    :cond_24
    :goto_b
    return-object v3

    :cond_25
    :goto_c
    return-object v10

    :cond_26
    :goto_d
    return-object v5

    :cond_27
    :goto_e
    const-string v0, "Mac"

    return-object v0

    .line 28
    :cond_28
    :goto_f
    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_29

    goto :goto_10

    :cond_29
    const-string v3, "Chromecast / Cast"

    :goto_10
    return-object v3
.end method

.method randomMac()Z
    .locals 4

    const/4 v0, 0x0

    .line 23
    :try_start_0
    iget-object v1, p0, Lcom/jo0sef/netscope/Net$Dev;->mac:Ljava/lang/String;

    if-eqz v1, :cond_0

    const/4 v2, 0x2

    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x10

    invoke-static {v1, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :catch_0
    :cond_0
    return v0
.end method

.method title(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    const-string v0, "p"

    const/4 v1, 0x0

    .line 67
    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "nick_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/jo0sef/netscope/Net$Dev;->ipStr()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 68
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    return-object p1

    .line 69
    :cond_0
    iget-boolean p1, p0, Lcom/jo0sef/netscope/Net$Dev;->me:Z

    if-eqz p1, :cond_1

    const-string p1, "This phone"

    invoke-static {p1}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 70
    :cond_1
    iget-object p1, p0, Lcom/jo0sef/netscope/Net$Dev;->bonjour:Ljava/lang/String;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_2

    iget-object p1, p0, Lcom/jo0sef/netscope/Net$Dev;->bonjour:Ljava/lang/String;

    return-object p1

    .line 71
    :cond_2
    iget-object p1, p0, Lcom/jo0sef/netscope/Net$Dev;->host:Ljava/lang/String;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_3

    iget-object p1, p0, Lcom/jo0sef/netscope/Net$Dev;->host:Ljava/lang/String;

    return-object p1

    .line 72
    :cond_3
    iget-object p1, p0, Lcom/jo0sef/netscope/Net$Dev;->vendor:Ljava/lang/String;

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lcom/jo0sef/netscope/Net$Dev;->randomMac()Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/jo0sef/netscope/Net$Dev;->vendor:Ljava/lang/String;

    return-object p1

    .line 73
    :cond_4
    invoke-static/range {p0 .. p0}, Lcom/jo0sef/netscope/Ui2;->kindOf(Lcom/jo0sef/netscope/Net$Dev;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/jo0sef/netscope/I18n;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
