.class final Lcom/ashish/phoneremote/AdbClient;
.super Ljava/lang/Object;
.source "AdbClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ashish/phoneremote/AdbClient$Listener;,
        Lcom/ashish/phoneremote/AdbClient$Message;
    }
.end annotation


# static fields
.field private static final AUTH:I = 0x48545541

.field private static final CLSE:I = 0x45534c43

.field private static final CNXN:I = 0x4e584e43

.field private static final LOCAL_ID:I = 0x1

.field private static final OKAY:I = 0x59414b4f

.field private static final OPEN:I = 0x4e45504f

.field private static final STLS:I = 0x534c5453

.field private static final WRTE:I = 0x45545257


# instance fields
.field private volatile closed:Z

.field private in:Ljava/io/DataInputStream;

.field private final listener:Lcom/ashish/phoneremote/AdbClient$Listener;

.field private maxData:I

.field private final mayWrite:Ljava/util/concurrent/Semaphore;

.field private out:Ljava/io/OutputStream;

.field private remoteId:I

.field private final socket:Ljava/net/Socket;


# direct methods
.method constructor <init>(Lcom/ashish/phoneremote/AdbClient$Listener;)V
    .locals 2

    .prologue
    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    iput-object v0, p0, Lcom/ashish/phoneremote/AdbClient;->socket:Ljava/net/Socket;

    .line 32
    new-instance v0, Ljava/util/concurrent/Semaphore;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    iput-object v0, p0, Lcom/ashish/phoneremote/AdbClient;->mayWrite:Ljava/util/concurrent/Semaphore;

    .line 37
    const/16 v0, 0x1000

    iput v0, p0, Lcom/ashish/phoneremote/AdbClient;->maxData:I

    .line 41
    iput-object p1, p0, Lcom/ashish/phoneremote/AdbClient;->listener:Lcom/ashish/phoneremote/AdbClient$Listener;

    .line 42
    return-void
.end method

.method static synthetic access$000(Lcom/ashish/phoneremote/AdbClient;)V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Lcom/ashish/phoneremote/AdbClient;->readLoop()V

    return-void
.end method

.method private read()Lcom/ashish/phoneremote/AdbClient$Message;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    .line 144
    const/16 v0, 0x18

    new-array v0, v0, [B

    .line 146
    :try_start_0
    iget-object v1, p0, Lcom/ashish/phoneremote/AdbClient;->in:Ljava/io/DataInputStream;

    invoke-virtual {v1, v0}, Ljava/io/DataInputStream;->readFully([B)V
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_0

    .line 150
    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 151
    new-instance v1, Lcom/ashish/phoneremote/AdbClient$Message;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/ashish/phoneremote/AdbClient$Message;-><init>(Lcom/ashish/phoneremote/AdbClient$1;)V

    .line 152
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    iput v2, v1, Lcom/ashish/phoneremote/AdbClient$Message;->command:I

    .line 153
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    iput v2, v1, Lcom/ashish/phoneremote/AdbClient$Message;->arg0:I

    .line 154
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    iput v2, v1, Lcom/ashish/phoneremote/AdbClient$Message;->arg1:I

    .line 155
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    .line 156
    if-ltz v0, :cond_0

    const/high16 v2, 0x100000

    if-le v0, v2, :cond_1

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Bad message"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 147
    :catch_0
    move-exception v0

    .line 148
    new-instance v0, Ljava/io/IOException;

    const-string v1, "No answer from the projector"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 157
    :cond_1
    new-array v0, v0, [B

    iput-object v0, v1, Lcom/ashish/phoneremote/AdbClient$Message;->data:[B

    .line 158
    iget-object v0, p0, Lcom/ashish/phoneremote/AdbClient;->in:Ljava/io/DataInputStream;

    iget-object v2, v1, Lcom/ashish/phoneremote/AdbClient$Message;->data:[B

    invoke-virtual {v0, v2}, Ljava/io/DataInputStream;->readFully([B)V

    .line 159
    return-object v1
.end method

.method private readLoop()V
    .locals 6

    .prologue
    const v5, 0x59414b4f

    .line 113
    const-string v0, "Connection lost"

    .line 115
    :cond_0
    :goto_0
    :try_start_0
    iget-boolean v1, p0, Lcom/ashish/phoneremote/AdbClient;->closed:Z

    if-nez v1, :cond_1

    .line 116
    invoke-direct {p0}, Lcom/ashish/phoneremote/AdbClient;->read()Lcom/ashish/phoneremote/AdbClient$Message;

    move-result-object v1

    .line 117
    iget v2, v1, Lcom/ashish/phoneremote/AdbClient$Message;->command:I

    if-ne v2, v5, :cond_3

    .line 118
    iget-object v1, p0, Lcom/ashish/phoneremote/AdbClient;->mayWrite:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->release()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 126
    :catch_0
    move-exception v0

    .line 127
    const-string v0, "Connection lost"

    .line 129
    :cond_1
    :goto_1
    iget-boolean v1, p0, Lcom/ashish/phoneremote/AdbClient;->closed:Z

    .line 130
    invoke-virtual {p0}, Lcom/ashish/phoneremote/AdbClient;->close()V

    .line 131
    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/ashish/phoneremote/AdbClient;->listener:Lcom/ashish/phoneremote/AdbClient$Listener;

    invoke-interface {v1, v0}, Lcom/ashish/phoneremote/AdbClient$Listener;->closed(Ljava/lang/String;)V

    .line 132
    :cond_2
    return-void

    .line 119
    :cond_3
    :try_start_1
    iget v2, v1, Lcom/ashish/phoneremote/AdbClient$Message;->command:I

    const v3, 0x45545257

    if-ne v2, v3, :cond_4

    .line 120
    const v1, 0x59414b4f

    const/4 v2, 0x1

    iget v3, p0, Lcom/ashish/phoneremote/AdbClient;->remoteId:I

    const/4 v4, 0x0

    new-array v4, v4, [B

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/ashish/phoneremote/AdbClient;->send(III[B)V

    goto :goto_0

    .line 121
    :cond_4
    iget v1, v1, Lcom/ashish/phoneremote/AdbClient$Message;->command:I

    const v2, 0x45534c43

    if-ne v1, v2, :cond_0

    .line 122
    const-string v0, "The input tool on the projector stopped"
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1
.end method

.method private declared-synchronized send(III[B)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 135
    monitor-enter p0

    .line 136
    :try_start_0
    array-length v3, p4

    move v0, v1

    move v2, v1

    :goto_0
    if-ge v0, v3, :cond_0

    aget-byte v1, p4, v0

    and-int/lit16 v1, v1, 0xff

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    move v2, v1

    goto :goto_0

    .line 137
    :cond_0
    array-length v0, p4

    add-int/lit8 v0, v0, 0x18

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 138
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    array-length v3, p4

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    xor-int/lit8 v2, p1, -0x1

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 139
    iget-object v1, p0, Lcom/ashish/phoneremote/AdbClient;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 140
    iget-object v0, p0, Lcom/ashish/phoneremote/AdbClient;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 141
    monitor-exit p0

    return-void

    .line 135
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method close()V
    .locals 1

    .prologue
    .line 104
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ashish/phoneremote/AdbClient;->closed:Z

    .line 105
    iget-object v0, p0, Lcom/ashish/phoneremote/AdbClient;->mayWrite:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 107
    :try_start_0
    iget-object v0, p0, Lcom/ashish/phoneremote/AdbClient;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 110
    :goto_0
    return-void

    .line 108
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method open(Ljava/lang/String;ILcom/ashish/phoneremote/AdbKey;Ljava/lang/String;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    .prologue
    const/16 v9, 0x2710

    const/16 v8, 0x1000

    const v7, 0x48545541

    const/4 v1, 0x0

    const/4 v3, 0x1

    .line 46
    iget-object v0, p0, Lcom/ashish/phoneremote/AdbClient;->socket:Ljava/net/Socket;

    new-instance v2, Ljava/net/InetSocketAddress;

    invoke-direct {v2, p1, p2}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v4, 0x1388

    invoke-virtual {v0, v2, v4}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 47
    iget-object v0, p0, Lcom/ashish/phoneremote/AdbClient;->socket:Ljava/net/Socket;

    invoke-virtual {v0, v3}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    .line 48
    iget-object v0, p0, Lcom/ashish/phoneremote/AdbClient;->socket:Ljava/net/Socket;

    invoke-virtual {v0, v9}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 49
    new-instance v0, Ljava/io/DataInputStream;

    iget-object v2, p0, Lcom/ashish/phoneremote/AdbClient;->socket:Ljava/net/Socket;

    invoke-virtual {v2}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v0, p0, Lcom/ashish/phoneremote/AdbClient;->in:Ljava/io/DataInputStream;

    .line 50
    iget-object v0, p0, Lcom/ashish/phoneremote/AdbClient;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/ashish/phoneremote/AdbClient;->out:Ljava/io/OutputStream;

    .line 51
    const v0, 0x4e584e43    # 9.072519E8f

    const/high16 v2, 0x1000000

    const-string v4, "host::\u0000"

    const-string v5, "UTF-8"

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-direct {p0, v0, v2, v8, v4}, Lcom/ashish/phoneremote/AdbClient;->send(III[B)V

    move v0, v1

    move v2, v1

    .line 54
    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/ashish/phoneremote/AdbClient;->read()Lcom/ashish/phoneremote/AdbClient$Message;

    move-result-object v4

    .line 55
    iget v5, v4, Lcom/ashish/phoneremote/AdbClient$Message;->command:I

    const v6, 0x4e584e43    # 9.072519E8f

    if-ne v5, v6, :cond_2

    .line 56
    const/16 v0, 0x100

    iget v2, v4, Lcom/ashish/phoneremote/AdbClient$Message;->arg1:I

    invoke-static {v8, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/ashish/phoneremote/AdbClient;->maxData:I

    .line 73
    iget-object v0, p0, Lcom/ashish/phoneremote/AdbClient;->socket:Ljava/net/Socket;

    invoke-virtual {v0, v9}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 74
    const v0, 0x4e45504f    # 8.2759366E8f

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\u0000"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "UTF-8"

    invoke-virtual {v2, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-direct {p0, v0, v3, v1, v2}, Lcom/ashish/phoneremote/AdbClient;->send(III[B)V

    .line 76
    :cond_1
    invoke-direct {p0}, Lcom/ashish/phoneremote/AdbClient;->read()Lcom/ashish/phoneremote/AdbClient$Message;

    move-result-object v0

    .line 77
    iget v2, v0, Lcom/ashish/phoneremote/AdbClient$Message;->command:I

    const v4, 0x59414b4f

    if-ne v2, v4, :cond_6

    iget v2, v0, Lcom/ashish/phoneremote/AdbClient$Message;->arg1:I

    if-ne v2, v3, :cond_6

    .line 78
    iget v0, v0, Lcom/ashish/phoneremote/AdbClient$Message;->arg0:I

    iput v0, p0, Lcom/ashish/phoneremote/AdbClient;->remoteId:I

    .line 83
    iget-object v0, p0, Lcom/ashish/phoneremote/AdbClient;->mayWrite:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 84
    iget-object v0, p0, Lcom/ashish/phoneremote/AdbClient;->socket:Ljava/net/Socket;

    invoke-virtual {v0, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 85
    new-instance v0, Lcom/ashish/phoneremote/AdbClient$1;

    invoke-direct {v0, p0}, Lcom/ashish/phoneremote/AdbClient$1;-><init>(Lcom/ashish/phoneremote/AdbClient;)V

    .line 88
    invoke-virtual {v0, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 89
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 90
    return-void

    .line 59
    :cond_2
    iget v5, v4, Lcom/ashish/phoneremote/AdbClient$Message;->command:I

    const v6, 0x534c5453

    if-ne v5, v6, :cond_3

    new-instance v0, Ljava/io/IOException;

    const-string v1, "This device wants wireless-debugging pairing"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 60
    :cond_3
    iget v5, v4, Lcom/ashish/phoneremote/AdbClient$Message;->command:I

    if-ne v5, v7, :cond_0

    iget v5, v4, Lcom/ashish/phoneremote/AdbClient$Message;->arg0:I

    if-ne v5, v3, :cond_0

    .line 61
    if-nez v2, :cond_4

    .line 63
    const/4 v2, 0x2

    iget-object v4, v4, Lcom/ashish/phoneremote/AdbClient$Message;->data:[B

    invoke-virtual {p3, v4}, Lcom/ashish/phoneremote/AdbKey;->sign([B)[B

    move-result-object v4

    invoke-direct {p0, v7, v2, v1, v4}, Lcom/ashish/phoneremote/AdbClient;->send(III[B)V

    move v2, v3

    goto/16 :goto_0

    .line 64
    :cond_4
    if-nez v0, :cond_5

    .line 66
    iget-object v0, p0, Lcom/ashish/phoneremote/AdbClient;->socket:Ljava/net/Socket;

    const v4, 0xea60

    invoke-virtual {v0, v4}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 67
    const/4 v0, 0x3

    const-string v4, "phone-remote@android"

    invoke-virtual {p3, v4}, Lcom/ashish/phoneremote/AdbKey;->publicKey(Ljava/lang/String;)[B

    move-result-object v4

    invoke-direct {p0, v7, v0, v1, v4}, Lcom/ashish/phoneremote/AdbClient;->send(III[B)V

    .line 68
    iget-object v0, p0, Lcom/ashish/phoneremote/AdbClient;->listener:Lcom/ashish/phoneremote/AdbClient$Listener;

    invoke-interface {v0}, Lcom/ashish/phoneremote/AdbClient$Listener;->waitingForApproval()V

    move v0, v3

    goto/16 :goto_0

    .line 70
    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "The projector refused the sign-in"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 81
    :cond_6
    iget v0, v0, Lcom/ashish/phoneremote/AdbClient$Message;->command:I

    const v2, 0x45534c43

    if-ne v0, v2, :cond_1

    new-instance v0, Ljava/io/IOException;

    const-string v1, "The projector would not start the input tool"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method write([B)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .prologue
    const/4 v1, 0x0

    .line 94
    move v0, v1

    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_2

    .line 95
    iget-object v2, p0, Lcom/ashish/phoneremote/AdbClient;->mayWrite:Ljava/util/concurrent/Semaphore;

    const-wide/16 v4, 0x8

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, v4, v5, v3}, Ljava/util/concurrent/Semaphore;->tryAcquire(JLjava/util/concurrent/TimeUnit;)Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "The projector stopped answering"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 96
    :cond_0
    iget-boolean v2, p0, Lcom/ashish/phoneremote/AdbClient;->closed:Z

    if-eqz v2, :cond_1

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Connection closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 97
    :cond_1
    iget v2, p0, Lcom/ashish/phoneremote/AdbClient;->maxData:I

    array-length v3, p1

    sub-int/2addr v3, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    new-array v2, v2, [B

    .line 98
    array-length v3, v2

    invoke-static {p1, v0, v2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 99
    const v3, 0x45545257

    const/4 v4, 0x1

    iget v5, p0, Lcom/ashish/phoneremote/AdbClient;->remoteId:I

    invoke-direct {p0, v3, v4, v5, v2}, Lcom/ashish/phoneremote/AdbClient;->send(III[B)V

    .line 94
    iget v2, p0, Lcom/ashish/phoneremote/AdbClient;->maxData:I

    add-int/2addr v0, v2

    goto :goto_0

    .line 101
    :cond_2
    return-void
.end method
