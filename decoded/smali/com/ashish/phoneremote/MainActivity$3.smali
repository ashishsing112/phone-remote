.class Lcom/ashish/phoneremote/MainActivity$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ashish/phoneremote/MainActivity;->post(Lcom/ashish/phoneremote/Remote;Ljava/lang/String;Ljava/lang/Boolean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ashish/phoneremote/MainActivity;

.field final synthetic val$from:Lcom/ashish/phoneremote/Remote;

.field final synthetic val$message:Ljava/lang/String;

.field final synthetic val$nowConnected:Ljava/lang/Boolean;


# direct methods
.method constructor <init>(Lcom/ashish/phoneremote/MainActivity;Lcom/ashish/phoneremote/Remote;Ljava/lang/Boolean;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 168
    iput-object p1, p0, Lcom/ashish/phoneremote/MainActivity$3;->this$0:Lcom/ashish/phoneremote/MainActivity;

    iput-object p2, p0, Lcom/ashish/phoneremote/MainActivity$3;->val$from:Lcom/ashish/phoneremote/Remote;

    iput-object p3, p0, Lcom/ashish/phoneremote/MainActivity$3;->val$nowConnected:Ljava/lang/Boolean;

    iput-object p4, p0, Lcom/ashish/phoneremote/MainActivity$3;->val$message:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 170
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity$3;->val$from:Lcom/ashish/phoneremote/Remote;

    iget-object v1, p0, Lcom/ashish/phoneremote/MainActivity$3;->this$0:Lcom/ashish/phoneremote/MainActivity;

    invoke-static {v1}, Lcom/ashish/phoneremote/MainActivity;->access$100(Lcom/ashish/phoneremote/MainActivity;)Lcom/ashish/phoneremote/Remote;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 177
    :goto_0
    return-void

    .line 171
    :cond_0
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity$3;->val$nowConnected:Ljava/lang/Boolean;

    if-eqz v0, :cond_1

    .line 172
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity$3;->this$0:Lcom/ashish/phoneremote/MainActivity;

    iget-object v1, p0, Lcom/ashish/phoneremote/MainActivity$3;->val$nowConnected:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/ashish/phoneremote/MainActivity;->access$202(Lcom/ashish/phoneremote/MainActivity;Z)Z

    .line 173
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity$3;->this$0:Lcom/ashish/phoneremote/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ashish/phoneremote/MainActivity;->access$302(Lcom/ashish/phoneremote/MainActivity;Z)Z

    .line 175
    :cond_1
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity$3;->this$0:Lcom/ashish/phoneremote/MainActivity;

    iget-object v1, p0, Lcom/ashish/phoneremote/MainActivity$3;->val$message:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ashish/phoneremote/MainActivity;->access$400(Lcom/ashish/phoneremote/MainActivity;Ljava/lang/String;)V

    .line 176
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity$3;->this$0:Lcom/ashish/phoneremote/MainActivity;

    invoke-static {v0}, Lcom/ashish/phoneremote/MainActivity;->access$500(Lcom/ashish/phoneremote/MainActivity;)V

    goto :goto_0
.end method
