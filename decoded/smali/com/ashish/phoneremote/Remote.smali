.class final Lcom/ashish/phoneremote/Remote;
.super Ljava/lang/Object;
.source "Remote.java"


# instance fields
.field private final adb:Lcom/ashish/phoneremote/AdbClient;

.field private final listener:Lcom/ashish/phoneremote/AdbClient$Listener;

.field private moveX:I

.field private moveY:I

.field private pan:I

.field private final queue:Ljava/lang/StringBuilder;

.field private volatile running:Z

.field private wheel:I


# direct methods
.method constructor <init>(Lcom/ashish/phoneremote/AdbClient$Listener;)V
    .locals 1

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/ashish/phoneremote/Remote;->queue:Ljava/lang/StringBuilder;

    .line 11
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ashish/phoneremote/Remote;->running:Z

    .line 15
    iput-object p1, p0, Lcom/ashish/phoneremote/Remote;->listener:Lcom/ashish/phoneremote/AdbClient$Listener;

    .line 16
    new-instance v0, Lcom/ashish/phoneremote/AdbClient;

    invoke-direct {v0, p1}, Lcom/ashish/phoneremote/AdbClient;-><init>(Lcom/ashish/phoneremote/AdbClient$Listener;)V

    iput-object v0, p0, Lcom/ashish/phoneremote/Remote;->adb:Lcom/ashish/phoneremote/AdbClient;

    .line 17
    return-void
.end method

.method static synthetic access$000(Lcom/ashish/phoneremote/Remote;)V
    .locals 0

    .prologue
    .line 7
    invoke-direct {p0}, Lcom/ashish/phoneremote/Remote;->sendLoop()V

    return-void
.end method

.method private static array([B)Ljava/lang/String;
    .locals 3

    .prologue
    .line 132
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v0, "["

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 133
    const/4 v0, 0x0

    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 134
    if-lez v0, :cond_0

    const/16 v2, 0x2c

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 135
    :cond_0
    aget-byte v2, p0, v0

    and-int/lit16 v2, v2, 0xff

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 133
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 137
    :cond_1
    const/16 v0, 0x5d

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private delay(I)V
    .locals 2

    .prologue
    .line 128
    iget-object v0, p0, Lcom/ashish/phoneremote/Remote;->queue:Ljava/lang/StringBuilder;

    const-string v1, "{\"id\":1,\"command\":\"delay\",\"duration\":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    return-void
.end method

.method private flushMouse()V
    .locals 6

    .prologue
    .line 106
    :goto_0
    iget v0, p0, Lcom/ashish/phoneremote/Remote;->moveX:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/ashish/phoneremote/Remote;->moveY:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/ashish/phoneremote/Remote;->wheel:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/ashish/phoneremote/Remote;->pan:I

    if-eqz v0, :cond_1

    .line 107
    :cond_0
    iget v0, p0, Lcom/ashish/phoneremote/Remote;->moveX:I

    invoke-static {v0}, Lcom/ashish/phoneremote/Remote;->limit(I)I

    move-result v0

    iget v1, p0, Lcom/ashish/phoneremote/Remote;->moveY:I

    invoke-static {v1}, Lcom/ashish/phoneremote/Remote;->limit(I)I

    move-result v1

    iget v2, p0, Lcom/ashish/phoneremote/Remote;->wheel:I

    invoke-static {v2}, Lcom/ashish/phoneremote/Remote;->limit(I)I

    move-result v2

    iget v3, p0, Lcom/ashish/phoneremote/Remote;->pan:I

    invoke-static {v3}, Lcom/ashish/phoneremote/Remote;->limit(I)I

    move-result v3

    .line 108
    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static {v5, v0, v1, v2, v3}, Lcom/ashish/phoneremote/Hid;->mouse(IIIII)[B

    move-result-object v5

    invoke-direct {p0, v4, v5}, Lcom/ashish/phoneremote/Remote;->report(I[B)V

    .line 109
    iget v4, p0, Lcom/ashish/phoneremote/Remote;->moveX:I

    sub-int v0, v4, v0

    iput v0, p0, Lcom/ashish/phoneremote/Remote;->moveX:I

    .line 110
    iget v0, p0, Lcom/ashish/phoneremote/Remote;->moveY:I

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/ashish/phoneremote/Remote;->moveY:I

    .line 111
    iget v0, p0, Lcom/ashish/phoneremote/Remote;->wheel:I

    sub-int/2addr v0, v2

    iput v0, p0, Lcom/ashish/phoneremote/Remote;->wheel:I

    .line 112
    iget v0, p0, Lcom/ashish/phoneremote/Remote;->pan:I

    sub-int/2addr v0, v3

    iput v0, p0, Lcom/ashish/phoneremote/Remote;->pan:I

    goto :goto_0

    .line 114
    :cond_1
    return-void
.end method

.method private static limit(I)I
    .locals 2

    .prologue
    .line 117
    const/16 v0, -0x7f

    const/16 v1, 0x7f

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private report(I[B)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 121
    array-length v0, p2

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [B

    .line 122
    int-to-byte v1, p1

    aput-byte v1, v0, v3

    .line 123
    const/4 v1, 0x1

    array-length v2, p2

    invoke-static {p2, v3, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 124
    iget-object v1, p0, Lcom/ashish/phoneremote/Remote;->queue:Ljava/lang/StringBuilder;

    const-string v2, "{\"id\":1,\"command\":\"report\",\"report\":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/ashish/phoneremote/Remote;->array([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    return-void
.end method

.method private sendLoop()V
    .locals 4

    .prologue
    .line 86
    :cond_0
    :goto_0
    :try_start_0
    iget-boolean v0, p0, Lcom/ashish/phoneremote/Remote;->running:Z

    if-eqz v0, :cond_1

    .line 88
    iget-object v1, p0, Lcom/ashish/phoneremote/Remote;->queue:Ljava/lang/StringBuilder;

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 89
    :goto_1
    :try_start_1
    iget-boolean v0, p0, Lcom/ashish/phoneremote/Remote;->running:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/ashish/phoneremote/Remote;->queue:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_2

    iget v0, p0, Lcom/ashish/phoneremote/Remote;->moveX:I

    if-nez v0, :cond_2

    iget v0, p0, Lcom/ashish/phoneremote/Remote;->moveY:I

    if-nez v0, :cond_2

    iget v0, p0, Lcom/ashish/phoneremote/Remote;->wheel:I

    if-nez v0, :cond_2

    iget v0, p0, Lcom/ashish/phoneremote/Remote;->pan:I

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/ashish/phoneremote/Remote;->queue:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V

    goto :goto_1

    .line 93
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 96
    :catch_0
    move-exception v0

    .line 103
    :cond_1
    :goto_2
    return-void

    .line 90
    :cond_2
    :try_start_3
    invoke-direct {p0}, Lcom/ashish/phoneremote/Remote;->flushMouse()V

    .line 91
    iget-object v0, p0, Lcom/ashish/phoneremote/Remote;->queue:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 92
    iget-object v2, p0, Lcom/ashish/phoneremote/Remote;->queue:Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 93
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 94
    :try_start_4
    iget-boolean v1, p0, Lcom/ashish/phoneremote/Remote;->running:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/ashish/phoneremote/Remote;->adb:Lcom/ashish/phoneremote/AdbClient;

    const-string v2, "UTF-8"

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/ashish/phoneremote/AdbClient;->write([B)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_0

    .line 97
    :catch_1
    move-exception v0

    .line 98
    iget-boolean v1, p0, Lcom/ashish/phoneremote/Remote;->running:Z

    if-eqz v1, :cond_1

    .line 99
    invoke-virtual {p0}, Lcom/ashish/phoneremote/Remote;->close()V

    .line 100
    iget-object v1, p0, Lcom/ashish/phoneremote/Remote;->listener:Lcom/ashish/phoneremote/AdbClient$Listener;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lcom/ashish/phoneremote/AdbClient$Listener;->closed(Ljava/lang/String;)V

    goto :goto_2
.end method


# virtual methods
.method click()V
    .locals 7

    .prologue
    .line 64
    iget-object v1, p0, Lcom/ashish/phoneremote/Remote;->queue:Ljava/lang/StringBuilder;

    monitor-enter v1

    .line 65
    :try_start_0
    invoke-direct {p0}, Lcom/ashish/phoneremote/Remote;->flushMouse()V

    .line 66
    const/4 v0, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static {v2, v3, v4, v5, v6}, Lcom/ashish/phoneremote/Hid;->mouse(IIIII)[B

    move-result-object v2

    invoke-direct {p0, v0, v2}, Lcom/ashish/phoneremote/Remote;->report(I[B)V

    .line 67
    const/16 v0, 0x1e

    invoke-direct {p0, v0}, Lcom/ashish/phoneremote/Remote;->delay(I)V

    .line 68
    const/4 v0, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static {v2, v3, v4, v5, v6}, Lcom/ashish/phoneremote/Hid;->mouse(IIIII)[B

    move-result-object v2

    invoke-direct {p0, v0, v2}, Lcom/ashish/phoneremote/Remote;->report(I[B)V

    .line 69
    iget-object v0, p0, Lcom/ashish/phoneremote/Remote;->queue:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 70
    monitor-exit v1

    .line 71
    return-void

    .line 70
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method close()V
    .locals 2

    .prologue
    .line 34
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ashish/phoneremote/Remote;->running:Z

    .line 35
    iget-object v1, p0, Lcom/ashish/phoneremote/Remote;->queue:Ljava/lang/StringBuilder;

    monitor-enter v1

    .line 36
    :try_start_0
    iget-object v0, p0, Lcom/ashish/phoneremote/Remote;->queue:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 37
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    iget-object v0, p0, Lcom/ashish/phoneremote/Remote;->adb:Lcom/ashish/phoneremote/AdbClient;

    invoke-virtual {v0}, Lcom/ashish/phoneremote/AdbClient;->close()V

    .line 39
    return-void

    .line 37
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method connect(Ljava/lang/String;ILcom/ashish/phoneremote/AdbKey;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .prologue
    .line 20
    iget-object v0, p0, Lcom/ashish/phoneremote/Remote;->adb:Lcom/ashish/phoneremote/AdbClient;

    const-string v1, "exec:hid -"

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/ashish/phoneremote/AdbClient;->open(Ljava/lang/String;ILcom/ashish/phoneremote/AdbKey;Ljava/lang/String;)V

    .line 21
    iget-object v1, p0, Lcom/ashish/phoneremote/Remote;->queue:Ljava/lang/StringBuilder;

    monitor-enter v1

    .line 22
    :try_start_0
    iget-object v0, p0, Lcom/ashish/phoneremote/Remote;->queue:Ljava/lang/StringBuilder;

    const-string v2, "{\"id\":1,\"command\":\"register\",\"name\":\"Phone Remote\",\"vid\":6353,\"pid\":1,\"bus\":\"usb\",\"descriptor\":"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/ashish/phoneremote/Hid;->DESCRIPTOR:[B

    .line 23
    invoke-static {v2}, Lcom/ashish/phoneremote/Remote;->array([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "}\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    const/16 v0, 0x1f4

    invoke-direct {p0, v0}, Lcom/ashish/phoneremote/Remote;->delay(I)V

    .line 25
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    new-instance v0, Lcom/ashish/phoneremote/Remote$1;

    invoke-direct {v0, p0}, Lcom/ashish/phoneremote/Remote$1;-><init>(Lcom/ashish/phoneremote/Remote;)V

    .line 29
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 30
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 31
    return-void

    .line 25
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method consumer(I)V
    .locals 3

    .prologue
    .line 53
    iget-object v1, p0, Lcom/ashish/phoneremote/Remote;->queue:Ljava/lang/StringBuilder;

    monitor-enter v1

    .line 54
    :try_start_0
    invoke-direct {p0}, Lcom/ashish/phoneremote/Remote;->flushMouse()V

    .line 55
    const/4 v0, 0x3

    invoke-static {p1}, Lcom/ashish/phoneremote/Hid;->consumer(I)[B

    move-result-object v2

    invoke-direct {p0, v0, v2}, Lcom/ashish/phoneremote/Remote;->report(I[B)V

    .line 56
    const/16 v0, 0x1e

    invoke-direct {p0, v0}, Lcom/ashish/phoneremote/Remote;->delay(I)V

    .line 57
    const/4 v0, 0x3

    const/4 v2, 0x0

    invoke-static {v2}, Lcom/ashish/phoneremote/Hid;->consumer(I)[B

    move-result-object v2

    invoke-direct {p0, v0, v2}, Lcom/ashish/phoneremote/Remote;->report(I[B)V

    .line 58
    const/16 v0, 0xc

    invoke-direct {p0, v0}, Lcom/ashish/phoneremote/Remote;->delay(I)V

    .line 59
    iget-object v0, p0, Lcom/ashish/phoneremote/Remote;->queue:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 60
    monitor-exit v1

    .line 61
    return-void

    .line 60
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method key(II)V
    .locals 4

    .prologue
    .line 42
    iget-object v1, p0, Lcom/ashish/phoneremote/Remote;->queue:Ljava/lang/StringBuilder;

    monitor-enter v1

    .line 43
    :try_start_0
    invoke-direct {p0}, Lcom/ashish/phoneremote/Remote;->flushMouse()V

    .line 44
    const/4 v0, 0x1

    invoke-static {p1, p2}, Lcom/ashish/phoneremote/Hid;->keyboard(II)[B

    move-result-object v2

    invoke-direct {p0, v0, v2}, Lcom/ashish/phoneremote/Remote;->report(I[B)V

    .line 45
    const/16 v0, 0xc

    invoke-direct {p0, v0}, Lcom/ashish/phoneremote/Remote;->delay(I)V

    .line 46
    const/4 v0, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/ashish/phoneremote/Hid;->keyboard(II)[B

    move-result-object v2

    invoke-direct {p0, v0, v2}, Lcom/ashish/phoneremote/Remote;->report(I[B)V

    .line 47
    const/16 v0, 0xc

    invoke-direct {p0, v0}, Lcom/ashish/phoneremote/Remote;->delay(I)V

    .line 48
    iget-object v0, p0, Lcom/ashish/phoneremote/Remote;->queue:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 49
    monitor-exit v1

    .line 50
    return-void

    .line 49
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method move(IIII)V
    .locals 2

    .prologue
    .line 75
    iget-object v1, p0, Lcom/ashish/phoneremote/Remote;->queue:Ljava/lang/StringBuilder;

    monitor-enter v1

    .line 76
    :try_start_0
    iget v0, p0, Lcom/ashish/phoneremote/Remote;->moveX:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/ashish/phoneremote/Remote;->moveX:I

    .line 77
    iget v0, p0, Lcom/ashish/phoneremote/Remote;->moveY:I

    add-int/2addr v0, p2

    iput v0, p0, Lcom/ashish/phoneremote/Remote;->moveY:I

    .line 78
    iget v0, p0, Lcom/ashish/phoneremote/Remote;->wheel:I

    add-int/2addr v0, p3

    iput v0, p0, Lcom/ashish/phoneremote/Remote;->wheel:I

    .line 79
    iget v0, p0, Lcom/ashish/phoneremote/Remote;->pan:I

    add-int/2addr v0, p4

    iput v0, p0, Lcom/ashish/phoneremote/Remote;->pan:I

    .line 80
    iget-object v0, p0, Lcom/ashish/phoneremote/Remote;->queue:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 81
    monitor-exit v1

    .line 82
    return-void

    .line 81
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
