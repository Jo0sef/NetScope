.class Lcom/jo0sef/netscope/Speed$Run;
.super Ljava/lang/Object;
.source "Speed.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jo0sef/netscope/Speed;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Run"
.end annotation


# instance fields
.field final bytes:Ljava/util/concurrent/atomic/AtomicLong;

.field volatile cancelled:Z


# direct methods
.method constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lcom/jo0sef/netscope/Speed$Run;->bytes:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method
