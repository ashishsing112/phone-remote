.class Lcom/ashish/phoneremote/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/ashish/phoneremote/AdbClient$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ashish/phoneremote/MainActivity;->connect()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ashish/phoneremote/MainActivity;

.field final synthetic val$mine:[Lcom/ashish/phoneremote/Remote;


# direct methods
.method constructor <init>(Lcom/ashish/phoneremote/MainActivity;[Lcom/ashish/phoneremote/Remote;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 141
    iput-object p1, p0, Lcom/ashish/phoneremote/MainActivity$1;->this$0:Lcom/ashish/phoneremote/MainActivity;

    iput-object p2, p0, Lcom/ashish/phoneremote/MainActivity$1;->val$mine:[Lcom/ashish/phoneremote/Remote;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public closed(Ljava/lang/String;)V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 146
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity$1;->this$0:Lcom/ashish/phoneremote/MainActivity;

    iget-object v1, p0, Lcom/ashish/phoneremote/MainActivity$1;->val$mine:[Lcom/ashish/phoneremote/Remote;

    aget-object v1, v1, v4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ". Tap Connect."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lcom/ashish/phoneremote/MainActivity;->access$000(Lcom/ashish/phoneremote/MainActivity;Lcom/ashish/phoneremote/Remote;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 147
    return-void
.end method

.method public waitingForApproval()V
    .locals 4

    .prologue
    .line 143
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity$1;->this$0:Lcom/ashish/phoneremote/MainActivity;

    iget-object v1, p0, Lcom/ashish/phoneremote/MainActivity$1;->val$mine:[Lcom/ashish/phoneremote/Remote;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    const-string v2, "On the projector, tick \'Always allow\' and accept the debugging prompt."

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/ashish/phoneremote/MainActivity;->access$000(Lcom/ashish/phoneremote/MainActivity;Lcom/ashish/phoneremote/Remote;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 144
    return-void
.end method
