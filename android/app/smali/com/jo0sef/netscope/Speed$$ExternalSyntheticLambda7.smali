.class public final synthetic Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/jo0sef/netscope/Speed;

.field public final synthetic f$1:D


# direct methods
.method public synthetic constructor <init>(Lcom/jo0sef/netscope/Speed;D)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda7;->f$0:Lcom/jo0sef/netscope/Speed;

    iput-wide p2, p0, Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda7;->f$1:D

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda7;->f$0:Lcom/jo0sef/netscope/Speed;

    iget-wide v1, p0, Lcom/jo0sef/netscope/Speed$$ExternalSyntheticLambda7;->f$1:D

    invoke-virtual {v0, v1, v2}, Lcom/jo0sef/netscope/Speed;->lambda$measure$6$com-jo0sef-netscope-Speed(D)V

    return-void
.end method
