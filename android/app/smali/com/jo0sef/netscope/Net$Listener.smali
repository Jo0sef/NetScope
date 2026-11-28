.class interface abstract Lcom/jo0sef/netscope/Net$Listener;
.super Ljava/lang/Object;
.source "Net.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jo0sef/netscope/Net;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Listener"
.end annotation


# virtual methods
.method public abstract device(Lcom/jo0sef/netscope/Net$Dev;)V
.end method

.method public abstract done(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/jo0sef/netscope/Net$Dev;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract progress(F)V
.end method
