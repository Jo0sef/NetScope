.class public final synthetic Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:J


# direct methods
.method public synthetic constructor <init>(J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda5;->f$0:J

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 2

    iget-wide v0, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda5;->f$0:J

    invoke-static {v0, v1}, Lcom/jo0sef/netscope/Net;->lambda$reverseDns$1(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
