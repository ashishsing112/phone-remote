.class Lcom/ashish/phoneremote/AdbClient$1;
.super Ljava/lang/Thread;
.source "AdbClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ashish/phoneremote/AdbClient;->open(Ljava/lang/String;ILcom/ashish/phoneremote/AdbKey;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ashish/phoneremote/AdbClient;


# direct methods
.method constructor <init>(Lcom/ashish/phoneremote/AdbClient;)V
    .locals 0

    .prologue
    .line 85
    iput-object p1, p0, Lcom/ashish/phoneremote/AdbClient$1;->this$0:Lcom/ashish/phoneremote/AdbClient;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 86
    iget-object v0, p0, Lcom/ashish/phoneremote/AdbClient$1;->this$0:Lcom/ashish/phoneremote/AdbClient;

    invoke-static {v0}, Lcom/ashish/phoneremote/AdbClient;->access$000(Lcom/ashish/phoneremote/AdbClient;)V

    return-void
.end method
