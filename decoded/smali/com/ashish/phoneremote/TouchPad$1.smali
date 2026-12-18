.class Lcom/ashish/phoneremote/TouchPad$1;
.super Ljava/lang/Object;
.source "TouchPad.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ashish/phoneremote/TouchPad;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ashish/phoneremote/TouchPad;


# direct methods
.method constructor <init>(Lcom/ashish/phoneremote/TouchPad;)V
    .locals 0

    .prologue
    .line 32
    iput-object p1, p0, Lcom/ashish/phoneremote/TouchPad$1;->this$0:Lcom/ashish/phoneremote/TouchPad;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 34
    iget-object v0, p0, Lcom/ashish/phoneremote/TouchPad$1;->this$0:Lcom/ashish/phoneremote/TouchPad;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/ashish/phoneremote/TouchPad;->access$002(Lcom/ashish/phoneremote/TouchPad;Z)Z

    .line 35
    iget-object v0, p0, Lcom/ashish/phoneremote/TouchPad$1;->this$0:Lcom/ashish/phoneremote/TouchPad;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ashish/phoneremote/TouchPad;->performHapticFeedback(I)Z

    .line 36
    iget-object v0, p0, Lcom/ashish/phoneremote/TouchPad$1;->this$0:Lcom/ashish/phoneremote/TouchPad;

    invoke-static {v0}, Lcom/ashish/phoneremote/TouchPad;->access$100(Lcom/ashish/phoneremote/TouchPad;)Lcom/ashish/phoneremote/TouchPad$Listener;

    move-result-object v0

    invoke-interface {v0}, Lcom/ashish/phoneremote/TouchPad$Listener;->ok()V

    .line 37
    return-void
.end method
