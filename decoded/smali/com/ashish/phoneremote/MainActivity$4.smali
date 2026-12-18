.class Lcom/ashish/phoneremote/MainActivity$4;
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
    .line 231
    iput-object p1, p0, Lcom/ashish/phoneremote/MainActivity$4;->this$0:Lcom/ashish/phoneremote/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 233
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity$4;->this$0:Lcom/ashish/phoneremote/MainActivity;

    invoke-static {v0}, Lcom/ashish/phoneremote/MainActivity;->access$600(Lcom/ashish/phoneremote/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity$4;->this$0:Lcom/ashish/phoneremote/MainActivity;

    invoke-static {v0}, Lcom/ashish/phoneremote/MainActivity;->access$600(Lcom/ashish/phoneremote/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x8

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 234
    return-void

    .line 233
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
