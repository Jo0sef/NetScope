.class public final synthetic Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:Ljava/util/Map;

.field public final synthetic f$2:Lcom/jo0sef/netscope/Net$Listener;

.field public final synthetic f$3:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final synthetic f$4:J


# direct methods
.method public synthetic constructor <init>(JLjava/util/Map;Lcom/jo0sef/netscope/Net$Listener;Ljava/util/concurrent/atomic/AtomicInteger;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda0;->f$0:J

    iput-object p3, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda0;->f$1:Ljava/util/Map;

    iput-object p4, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda0;->f$2:Lcom/jo0sef/netscope/Net$Listener;

    iput-object p5, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda0;->f$3:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-wide p6, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda0;->f$4:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    iget-wide v0, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda0;->f$0:J

    iget-object v2, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda0;->f$1:Ljava/util/Map;

    iget-object v3, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda0;->f$2:Lcom/jo0sef/netscope/Net$Listener;

    iget-object v4, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda0;->f$3:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-wide v5, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda0;->f$4:J

    invoke-static/range {v0 .. v6}, Lcom/jo0sef/netscope/Net;->lambda$scan$2(JLjava/util/Map;Lcom/jo0sef/netscope/Net$Listener;Ljava/util/concurrent/atomic/AtomicInteger;J)V

    return-void
.end method
