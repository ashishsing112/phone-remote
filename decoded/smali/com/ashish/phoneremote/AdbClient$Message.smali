.class final Lcom/ashish/phoneremote/AdbClient$Message;
.super Ljava/lang/Object;
.source "AdbClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ashish/phoneremote/AdbClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Message"
.end annotation


# instance fields
.field arg0:I

.field arg1:I

.field command:I

.field data:[B


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/ashish/phoneremote/AdbClient$1;)V
    .locals 0

    .prologue
    .line 26
    invoke-direct {p0}, Lcom/ashish/phoneremote/AdbClient$Message;-><init>()V

    return-void
.end method
