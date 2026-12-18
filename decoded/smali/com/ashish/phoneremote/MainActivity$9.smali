.class Lcom/ashish/phoneremote/MainActivity$9;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ashish/phoneremote/MainActivity;->buildScreen()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ashish/phoneremote/MainActivity;


# direct methods
.method constructor <init>(Lcom/ashish/phoneremote/MainActivity;)V
    .locals 0

    .prologue
    .line 280
    iput-object p1, p0, Lcom/ashish/phoneremote/MainActivity$9;->this$0:Lcom/ashish/phoneremote/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 281
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity$9;->this$0:Lcom/ashish/phoneremote/MainActivity;

    const/4 v1, 0x0

    const/16 v2, 0x2a

    invoke-static {v0, v1, v2}, Lcom/ashish/phoneremote/MainActivity;->access$900(Lcom/ashish/phoneremote/MainActivity;II)V

    return-void
.end method
