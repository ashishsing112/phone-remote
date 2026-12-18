.class Lcom/ashish/phoneremote/MainActivity$2;
.super Ljava/lang/Thread;
.source "MainActivity.java"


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

.field final synthetic val$host:Ljava/lang/String;

.field final synthetic val$mine:[Lcom/ashish/phoneremote/Remote;


# direct methods
.method constructor <init>(Lcom/ashish/phoneremote/MainActivity;[Lcom/ashish/phoneremote/Remote;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 150
    iput-object p1, p0, Lcom/ashish/phoneremote/MainActivity$2;->this$0:Lcom/ashish/phoneremote/MainActivity;

    iput-object p2, p0, Lcom/ashish/phoneremote/MainActivity$2;->val$mine:[Lcom/ashish/phoneremote/Remote;

    iput-object p3, p0, Lcom/ashish/phoneremote/MainActivity$2;->val$host:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 153
    :try_start_0
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity$2;->val$mine:[Lcom/ashish/phoneremote/Remote;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget-object v1, p0, Lcom/ashish/phoneremote/MainActivity$2;->val$host:Ljava/lang/String;

    const/16 v2, 0x15b3

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lcom/ashish/phoneremote/MainActivity$2;->this$0:Lcom/ashish/phoneremote/MainActivity;

    invoke-virtual {v4}, Lcom/ashish/phoneremote/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "adbkey2"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3}, Lcom/ashish/phoneremote/AdbKey;->loadOrCreate(Ljava/io/File;)Lcom/ashish/phoneremote/AdbKey;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/ashish/phoneremote/Remote;->connect(Ljava/lang/String;ILcom/ashish/phoneremote/AdbKey;)V

    .line 154
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity$2;->this$0:Lcom/ashish/phoneremote/MainActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ashish/phoneremote/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "address"

    iget-object v2, p0, Lcom/ashish/phoneremote/MainActivity$2;->val$host:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 155
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity$2;->this$0:Lcom/ashish/phoneremote/MainActivity;

    iget-object v1, p0, Lcom/ashish/phoneremote/MainActivity$2;->val$mine:[Lcom/ashish/phoneremote/Remote;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Connected to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/ashish/phoneremote/MainActivity$2;->val$host:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lcom/ashish/phoneremote/MainActivity;->access$000(Lcom/ashish/phoneremote/MainActivity;Lcom/ashish/phoneremote/Remote;Ljava/lang/String;Ljava/lang/Boolean;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 162
    :goto_0
    return-void

    .line 156
    :catch_0
    move-exception v0

    move-object v1, v0

    .line 157
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity$2;->val$mine:[Lcom/ashish/phoneremote/Remote;

    aget-object v0, v0, v6

    invoke-virtual {v0}, Lcom/ashish/phoneremote/Remote;->close()V

    .line 158
    instance-of v0, v1, Ljava/io/IOException;

    if-eqz v0, :cond_0

    .line 159
    const-string v0, ". Check that the projector is on, on the same Wi-Fi, with network debugging on."

    .line 160
    :goto_1
    iget-object v2, p0, Lcom/ashish/phoneremote/MainActivity$2;->this$0:Lcom/ashish/phoneremote/MainActivity;

    iget-object v3, p0, Lcom/ashish/phoneremote/MainActivity$2;->val$mine:[Lcom/ashish/phoneremote/Remote;

    aget-object v3, v3, v6

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Could not connect: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v2, v3, v0, v1}, Lcom/ashish/phoneremote/MainActivity;->access$000(Lcom/ashish/phoneremote/MainActivity;Lcom/ashish/phoneremote/Remote;Ljava/lang/String;Ljava/lang/Boolean;)V

    goto :goto_0

    .line 159
    :cond_0
    const-string v0, "."

    goto :goto_1
.end method
