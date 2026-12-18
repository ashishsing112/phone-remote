.class Lcom/ashish/phoneremote/MainActivity$7;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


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
    .line 258
    iput-object p1, p0, Lcom/ashish/phoneremote/MainActivity$7;->this$0:Lcom/ashish/phoneremote/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 3

    .prologue
    .line 260
    if-eqz p3, :cond_0

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_1

    .line 261
    :cond_0
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity$7;->this$0:Lcom/ashish/phoneremote/MainActivity;

    const/4 v1, 0x0

    const/16 v2, 0x28

    invoke-static {v0, v1, v2}, Lcom/ashish/phoneremote/MainActivity;->access$900(Lcom/ashish/phoneremote/MainActivity;II)V

    .line 262
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity$7;->this$0:Lcom/ashish/phoneremote/MainActivity;

    const-string v1, ""

    invoke-static {v0, v1}, Lcom/ashish/phoneremote/MainActivity;->access$1002(Lcom/ashish/phoneremote/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 263
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity$7;->this$0:Lcom/ashish/phoneremote/MainActivity;

    invoke-static {v0}, Lcom/ashish/phoneremote/MainActivity;->access$1100(Lcom/ashish/phoneremote/MainActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->clear()V

    .line 265
    :cond_1
    const/4 v0, 0x1

    return v0
.end method
