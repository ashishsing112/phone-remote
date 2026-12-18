.class Lcom/ashish/phoneremote/MainActivity$12;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ashish/phoneremote/MainActivity;->consumer(ILjava/lang/String;Ljava/lang/String;I)Lcom/ashish/phoneremote/IconButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ashish/phoneremote/MainActivity;

.field final synthetic val$usage:I


# direct methods
.method constructor <init>(Lcom/ashish/phoneremote/MainActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 345
    iput-object p1, p0, Lcom/ashish/phoneremote/MainActivity$12;->this$0:Lcom/ashish/phoneremote/MainActivity;

    iput p2, p0, Lcom/ashish/phoneremote/MainActivity$12;->val$usage:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 345
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity$12;->this$0:Lcom/ashish/phoneremote/MainActivity;

    iget v1, p0, Lcom/ashish/phoneremote/MainActivity$12;->val$usage:I

    invoke-static {v0, v1}, Lcom/ashish/phoneremote/MainActivity;->access$1300(Lcom/ashish/phoneremote/MainActivity;I)V

    return-void
.end method
