.class Lcom/jo0sef/netscope/Net$Bonjour;
.super Ljava/lang/Object;
.source "Net.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jo0sef/netscope/Net;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Bonjour"
.end annotation


# instance fields
.field final listeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/nsd/NsdManager$DiscoveryListener;",
            ">;"
        }
    .end annotation
.end field

.field lock:Landroid/net/wifi/WifiManager$MulticastLock;

.field final macs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final names:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field nsd:Landroid/net/nsd/NsdManager;

.field final queue:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Landroid/net/nsd/NsdServiceInfo;",
            ">;"
        }
    .end annotation
.end field

.field resolving:Z

.field stopped:Z

.field final types:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>()V
    .locals 1

    .line 324
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 326
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jo0sef/netscope/Net$Bonjour;->listeners:Ljava/util/List;

    .line 327
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/jo0sef/netscope/Net$Bonjour;->queue:Ljava/util/LinkedList;

    .line 329
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/jo0sef/netscope/Net$Bonjour;->names:Ljava/util/Map;

    .line 330
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/jo0sef/netscope/Net$Bonjour;->types:Ljava/util/Map;

    .line 331
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/jo0sef/netscope/Net$Bonjour;->macs:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method pump()V
    .locals 3

    .line 354
    iget-object v0, p0, Lcom/jo0sef/netscope/Net$Bonjour;->queue:Ljava/util/LinkedList;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lcom/jo0sef/netscope/Net$Bonjour;->resolving:Z

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/jo0sef/netscope/Net$Bonjour;->stopped:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/jo0sef/netscope/Net$Bonjour;->queue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lcom/jo0sef/netscope/Net$Bonjour;->queue:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/nsd/NsdServiceInfo;

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/jo0sef/netscope/Net$Bonjour;->resolving:Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 356
    :try_start_1
    iget-object v0, p0, Lcom/jo0sef/netscope/Net$Bonjour;->nsd:Landroid/net/nsd/NsdManager;

    new-instance v2, Lcom/jo0sef/netscope/Net$Bonjour$2;

    invoke-direct {v2, p0}, Lcom/jo0sef/netscope/Net$Bonjour$2;-><init>(Lcom/jo0sef/netscope/Net$Bonjour;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/nsd/NsdManager;->resolveService(Landroid/net/nsd/NsdServiceInfo;Landroid/net/nsd/NsdManager$ResolveListener;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 383
    :catch_0
    iget-object v1, p0, Lcom/jo0sef/netscope/Net$Bonjour;->queue:Ljava/util/LinkedList;

    monitor-enter v1

    const/4 v0, 0x0

    :try_start_2
    iput-boolean v0, p0, Lcom/jo0sef/netscope/Net$Bonjour;->resolving:Z

    monitor-exit v1

    :goto_0
    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    .line 354
    :cond_1
    :goto_1
    :try_start_3
    monitor-exit v0

    return-void

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1
.end method

.method start(Landroid/content/Context;)V
    .locals 6

    .line 334
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    const-string v1, "netscope"

    .line 335
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager;->createMulticastLock(Ljava/lang/String;)Landroid/net/wifi/WifiManager$MulticastLock;

    move-result-object v0

    iput-object v0, p0, Lcom/jo0sef/netscope/Net$Bonjour;->lock:Landroid/net/wifi/WifiManager$MulticastLock;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager$MulticastLock;->setReferenceCounted(Z)V

    iget-object v0, p0, Lcom/jo0sef/netscope/Net$Bonjour;->lock:Landroid/net/wifi/WifiManager$MulticastLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->acquire()V

    const-string v0, "servicediscovery"

    .line 336
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/nsd/NsdManager;

    iput-object p1, p0, Lcom/jo0sef/netscope/Net$Bonjour;->nsd:Landroid/net/nsd/NsdManager;

    const/16 p1, 0xf

    new-array v0, p1, [Ljava/lang/String;

    const-string v2, "_http._tcp"

    aput-object v2, v0, v1

    const-string v2, "_airplay._tcp"

    const/4 v3, 0x1

    aput-object v2, v0, v3

    const-string v2, "_raop._tcp"

    const/4 v4, 0x2

    aput-object v2, v0, v4

    const-string v2, "_googlecast._tcp"

    const/4 v4, 0x3

    aput-object v2, v0, v4

    const-string v2, "_ipp._tcp"

    const/4 v4, 0x4

    aput-object v2, v0, v4

    const-string v2, "_printer._tcp"

    const/4 v4, 0x5

    aput-object v2, v0, v4

    const-string v2, "_smb._tcp"

    const/4 v4, 0x6

    aput-object v2, v0, v4

    const-string v2, "_device-info._tcp"

    const/4 v4, 0x7

    aput-object v2, v0, v4

    const-string v2, "_companion-link._tcp"

    const/16 v4, 0x8

    aput-object v2, v0, v4

    const-string v2, "_workstation._tcp"

    const/16 v4, 0x9

    aput-object v2, v0, v4

    const-string v2, "_hap._tcp"

    const/16 v4, 0xa

    aput-object v2, v0, v4

    const-string v2, "_spotify-connect._tcp"

    const/16 v4, 0xb

    aput-object v2, v0, v4

    const-string v2, "_ssh._tcp"

    const/16 v4, 0xc

    aput-object v2, v0, v4

    const-string v2, "_androidtvremote2._tcp"

    const/16 v4, 0xd

    aput-object v2, v0, v4

    const-string v2, "_adb._tcp"

    const/16 v4, 0xe

    aput-object v2, v0, v4

    :goto_0
    if-ge v1, p1, :cond_0

    .line 338
    aget-object v2, v0, v1

    .line 339
    new-instance v4, Lcom/jo0sef/netscope/Net$Bonjour$1;

    invoke-direct {v4, p0}, Lcom/jo0sef/netscope/Net$Bonjour$1;-><init>(Lcom/jo0sef/netscope/Net$Bonjour;)V

    .line 347
    iget-object v5, p0, Lcom/jo0sef/netscope/Net$Bonjour;->listeners:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 348
    :try_start_1
    iget-object v5, p0, Lcom/jo0sef/netscope/Net$Bonjour;->nsd:Landroid/net/nsd/NsdManager;

    invoke-virtual {v5, v2, v3, v4}, Landroid/net/nsd/NsdManager;->discoverServices(Ljava/lang/String;ILandroid/net/nsd/NsdManager$DiscoveryListener;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_1
    :cond_0
    return-void
.end method

.method stop()V
    .locals 3

    const/4 v0, 0x1

    .line 386
    iput-boolean v0, p0, Lcom/jo0sef/netscope/Net$Bonjour;->stopped:Z

    .line 387
    iget-object v0, p0, Lcom/jo0sef/netscope/Net$Bonjour;->listeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/nsd/NsdManager$DiscoveryListener;

    :try_start_0
    iget-object v2, p0, Lcom/jo0sef/netscope/Net$Bonjour;->nsd:Landroid/net/nsd/NsdManager;

    invoke-virtual {v2, v1}, Landroid/net/nsd/NsdManager;->stopServiceDiscovery(Landroid/net/nsd/NsdManager$DiscoveryListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 388
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/jo0sef/netscope/Net$Bonjour;->lock:Landroid/net/wifi/WifiManager$MulticastLock;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/jo0sef/netscope/Net$Bonjour;->lock:Landroid/net/wifi/WifiManager$MulticastLock;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
    return-void
.end method
