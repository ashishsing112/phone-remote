.class Lcom/ashish/phoneremote/Remote$1;
.super Ljava/lang/Thread;
.source "Remote.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ashish/phoneremote/Remote;->connect(Ljava/lang/String;ILcom/ashish/phoneremote/AdbKey;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ashish/phoneremote/Remote;


# direct methods
.method constructor <init>(Lcom/ashish/phoneremote/Remote;)V
    .locals 0

    .prologue
    .line 26
    iput-object p1, p0, Lcom/ashish/phoneremote/Remote$1;->this$0:Lcom/ashish/phoneremote/Remote;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 27
    iget-object v0, p0, Lcom/ashish/phoneremote/Remote$1;->this$0:Lcom/ashish/phoneremote/Remote;

    invoke-static {v0}, Lcom/ashish/phoneremote/Remote;->access$000(Lcom/ashish/phoneremote/Remote;)V

    return-void
.end method
