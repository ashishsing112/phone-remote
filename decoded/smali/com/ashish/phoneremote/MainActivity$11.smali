.class Lcom/ashish/phoneremote/MainActivity$11;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ashish/phoneremote/MainActivity;->button(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ashish/phoneremote/IconButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ashish/phoneremote/MainActivity;

.field final synthetic val$action:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/ashish/phoneremote/MainActivity;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 335
    iput-object p1, p0, Lcom/ashish/phoneremote/MainActivity$11;->this$0:Lcom/ashish/phoneremote/MainActivity;

    iput-object p2, p0, Lcom/ashish/phoneremote/MainActivity$11;->val$action:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 337
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 338
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity$11;->val$action:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 339
    return-void
.end method
