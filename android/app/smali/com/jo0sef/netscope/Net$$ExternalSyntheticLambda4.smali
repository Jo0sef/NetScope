.class public final synthetic Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(JIILjava/util/List;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda4;->f$0:J

    iput p3, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda4;->f$1:I

    iput p4, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda4;->f$2:I

    iput-object p5, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda4;->f$3:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget-wide v0, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda4;->f$0:J

    iget v2, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda4;->f$1:I

    iget v3, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda4;->f$2:I

    iget-object v4, p0, Lcom/jo0sef/netscope/Net$$ExternalSyntheticLambda4;->f$3:Ljava/util/List;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/jo0sef/netscope/Net;->lambda$portScan$0(JIILjava/util/List;)V

    return-void
.end method
