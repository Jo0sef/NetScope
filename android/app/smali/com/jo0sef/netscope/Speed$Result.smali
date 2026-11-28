.class Lcom/jo0sef/netscope/Speed$Result;
.super Ljava/lang/Object;
.source "Speed.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jo0sef/netscope/Speed;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Result"
.end annotation


# instance fields
.field down:D

.field err:Ljava/lang/String;

.field jitter:D

.field ping:D

.field server:Ljava/lang/String;

.field ts:J

.field up:D


# direct methods
.method constructor <init>()V
    .locals 2

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    iput-wide v0, p0, Lcom/jo0sef/netscope/Speed$Result;->ping:D

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jo0sef/netscope/Speed$Result;->jitter:D

    iput-wide v0, p0, Lcom/jo0sef/netscope/Speed$Result;->down:D

    iput-wide v0, p0, Lcom/jo0sef/netscope/Speed$Result;->up:D

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/jo0sef/netscope/Speed$Result;->ts:J

    return-void
.end method
