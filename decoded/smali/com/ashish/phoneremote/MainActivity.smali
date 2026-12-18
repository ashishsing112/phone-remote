.class public Lcom/ashish/phoneremote/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"

# interfaces
.implements Lcom/ashish/phoneremote/TouchPad$Listener;


# static fields
.field private static final VOICE:I = 0x1


# instance fields
.field private address:Landroid/widget/EditText;

.field private addressRow:Landroid/widget/LinearLayout;

.field private connected:Z

.field private connecting:Z

.field private listening:Z

.field private remote:Lcom/ashish/phoneremote/Remote;

.field private spoken:Ljava/lang/String;

.field private status:Landroid/widget/TextView;

.field private typed:Ljava/lang/String;

.field private typing:Landroid/widget/EditText;

.field private final ui:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    .line 34
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 35
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->ui:Landroid/os/Handler;

    .line 41
    const-string v0, ""

    iput-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->typed:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/ashish/phoneremote/MainActivity;Lcom/ashish/phoneremote/Remote;Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 0

    .prologue
    .line 34
    invoke-direct {p0, p1, p2, p3}, Lcom/ashish/phoneremote/MainActivity;->post(Lcom/ashish/phoneremote/Remote;Ljava/lang/String;Ljava/lang/Boolean;)V

    return-void
.end method

.method static synthetic access$100(Lcom/ashish/phoneremote/MainActivity;)Lcom/ashish/phoneremote/Remote;
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->remote:Lcom/ashish/phoneremote/Remote;

    return-object v0
.end method

.method static synthetic access$1002(Lcom/ashish/phoneremote/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .prologue
    .line 34
    iput-object p1, p0, Lcom/ashish/phoneremote/MainActivity;->typed:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/ashish/phoneremote/MainActivity;)Landroid/widget/EditText;
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->typing:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/ashish/phoneremote/MainActivity;)V
    .locals 0

    .prologue
    .line 34
    invoke-direct {p0}, Lcom/ashish/phoneremote/MainActivity;->listen()V

    return-void
.end method

.method static synthetic access$1300(Lcom/ashish/phoneremote/MainActivity;I)V
    .locals 0

    .prologue
    .line 34
    invoke-direct {p0, p1}, Lcom/ashish/phoneremote/MainActivity;->pressConsumer(I)V

    return-void
.end method

.method static synthetic access$202(Lcom/ashish/phoneremote/MainActivity;Z)Z
    .locals 0

    .prologue
    .line 34
    iput-boolean p1, p0, Lcom/ashish/phoneremote/MainActivity;->connected:Z

    return p1
.end method

.method static synthetic access$302(Lcom/ashish/phoneremote/MainActivity;Z)Z
    .locals 0

    .prologue
    .line 34
    iput-boolean p1, p0, Lcom/ashish/phoneremote/MainActivity;->connecting:Z

    return p1
.end method

.method static synthetic access$400(Lcom/ashish/phoneremote/MainActivity;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 34
    invoke-direct {p0, p1}, Lcom/ashish/phoneremote/MainActivity;->show(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lcom/ashish/phoneremote/MainActivity;)V
    .locals 0

    .prologue
    .line 34
    invoke-direct {p0}, Lcom/ashish/phoneremote/MainActivity;->sendSpoken()V

    return-void
.end method

.method static synthetic access$600(Lcom/ashish/phoneremote/MainActivity;)Landroid/widget/LinearLayout;
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->addressRow:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic access$700(Lcom/ashish/phoneremote/MainActivity;)V
    .locals 0

    .prologue
    .line 34
    invoke-direct {p0}, Lcom/ashish/phoneremote/MainActivity;->connect()V

    return-void
.end method

.method static synthetic access$800(Lcom/ashish/phoneremote/MainActivity;Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 34
    invoke-direct {p0, p1}, Lcom/ashish/phoneremote/MainActivity;->sendTyping(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lcom/ashish/phoneremote/MainActivity;II)V
    .locals 0

    .prologue
    .line 34
    invoke-direct {p0, p1, p2}, Lcom/ashish/phoneremote/MainActivity;->pressKey(II)V

    return-void
.end method

.method private buildScreen()V
    .locals 11

    .prologue
    const/16 v10, 0xc

    const/4 v9, 0x0

    const/16 v8, 0x2e

    const/16 v7, 0xa

    const/4 v6, 0x0

    .line 208
    invoke-virtual {p0}, Lcom/ashish/phoneremote/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, -0xf2efe9

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 209
    invoke-virtual {p0}, Lcom/ashish/phoneremote/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, -0xf2efe9

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 210
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 211
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 212
    const v1, -0xf2efe9

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 213
    const/16 v1, 0x10

    invoke-direct {p0, v1}, Lcom/ashish/phoneremote/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v7}, Lcom/ashish/phoneremote/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lcom/ashish/phoneremote/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xe

    invoke-direct {p0, v4}, Lcom/ashish/phoneremote/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 216
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 217
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 218
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 219
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 220
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 221
    const-string v4, "Phone Remote"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 222
    const/high16 v4, 0x41b00000    # 22.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 223
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 224
    const v4, -0x15110a

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 225
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 226
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/ashish/phoneremote/MainActivity;->status:Landroid/widget/TextView;

    .line 227
    iget-object v3, p0, Lcom/ashish/phoneremote/MainActivity;->status:Landroid/widget/TextView;

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 228
    iget-object v3, p0, Lcom/ashish/phoneremote/MainActivity;->status:Landroid/widget/TextView;

    const v4, -0x7a6f5a

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 229
    iget-object v3, p0, Lcom/ashish/phoneremote/MainActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 230
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v6, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v2, 0xa
    const-string v3, "Turn projector off"
    const/16 v4, 0x30
    invoke-direct {p0, v2, v9, v3, v4}, Lcom/ashish/phoneremote/MainActivity;->consumer(ILjava/lang/String;Ljava/lang/String;I)Lcom/ashish/phoneremote/IconButton;
    move-result-object v2
    const/16 v3, 0x2c
    const/16 v4, 0x2c
    const/16 v5, 0x8
    invoke-direct {p0, v3, v4, v5}, Lcom/ashish/phoneremote/MainActivity;->sized(III)Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v3
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 231
    const/16 v2, 0x8

    const-string v3, "Projector address"

    new-instance v4, Lcom/ashish/phoneremote/MainActivity$4;

    invoke-direct {v4, p0}, Lcom/ashish/phoneremote/MainActivity$4;-><init>(Lcom/ashish/phoneremote/MainActivity;)V

    invoke-direct {p0, v2, v9, v3, v4}, Lcom/ashish/phoneremote/MainActivity;->button(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ashish/phoneremote/IconButton;

    move-result-object v2

    const/16 v3, 0x2c

    const/16 v4, 0x2c

    const/16 v5, 0x8

    .line 235
    invoke-direct {p0, v3, v4, v5}, Lcom/ashish/phoneremote/MainActivity;->sized(III)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 231
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 238
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/ashish/phoneremote/MainActivity;->addressRow:Landroid/widget/LinearLayout;

    .line 239
    const-string v1, "Projector IP address"

    invoke-direct {p0, v1}, Lcom/ashish/phoneremote/MainActivity;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v1

    iput-object v1, p0, Lcom/ashish/phoneremote/MainActivity;->address:Landroid/widget/EditText;

    .line 240
    iget-object v1, p0, Lcom/ashish/phoneremote/MainActivity;->address:Landroid/widget/EditText;

    const v2, 0x80001

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 241
    iget-object v1, p0, Lcom/ashish/phoneremote/MainActivity;->address:Landroid/widget/EditText;

    invoke-virtual {p0, v6}, Lcom/ashish/phoneremote/MainActivity;->getPreferences(I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "address"

    const-string v4, "192.168.1.5"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 242
    iget-object v1, p0, Lcom/ashish/phoneremote/MainActivity;->addressRow:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/ashish/phoneremote/MainActivity;->address:Landroid/widget/EditText;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v8}, Lcom/ashish/phoneremote/MainActivity;->dp(I)I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v6, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 243
    iget-object v1, p0, Lcom/ashish/phoneremote/MainActivity;->addressRow:Landroid/widget/LinearLayout;

    const-string v2, "Connect"

    const-string v3, "Connect"

    new-instance v4, Lcom/ashish/phoneremote/MainActivity$5;

    invoke-direct {v4, p0}, Lcom/ashish/phoneremote/MainActivity$5;-><init>(Lcom/ashish/phoneremote/MainActivity;)V

    invoke-direct {p0, v6, v2, v3, v4}, Lcom/ashish/phoneremote/MainActivity;->button(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ashish/phoneremote/IconButton;

    move-result-object v2

    const/16 v3, 0x60

    .line 244
    invoke-direct {p0, v3, v8, v7}, Lcom/ashish/phoneremote/MainActivity;->sized(III)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 243
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 245
    iget-object v1, p0, Lcom/ashish/phoneremote/MainActivity;->addressRow:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 246
    iget-object v1, p0, Lcom/ashish/phoneremote/MainActivity;->addressRow:Landroid/widget/LinearLayout;

    const/4 v2, -0x2

    const/4 v3, 0x0

    invoke-direct {p0, v2, v3, v7}, Lcom/ashish/phoneremote/MainActivity;->gap(IFI)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 248
    const-string v1, "Type on the projector\u2026"

    invoke-direct {p0, v1}, Lcom/ashish/phoneremote/MainActivity;->field(Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v1

    iput-object v1, p0, Lcom/ashish/phoneremote/MainActivity;->typing:Landroid/widget/EditText;

    .line 249
    iget-object v1, p0, Lcom/ashish/phoneremote/MainActivity;->typing:Landroid/widget/EditText;

    const v2, 0x80091

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 251
    iget-object v1, p0, Lcom/ashish/phoneremote/MainActivity;->typing:Landroid/widget/EditText;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 252
    iget-object v1, p0, Lcom/ashish/phoneremote/MainActivity;->typing:Landroid/widget/EditText;

    const v2, 0x10000004

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 253
    iget-object v1, p0, Lcom/ashish/phoneremote/MainActivity;->typing:Landroid/widget/EditText;

    new-instance v2, Lcom/ashish/phoneremote/MainActivity$6;

    invoke-direct {v2, p0}, Lcom/ashish/phoneremote/MainActivity$6;-><init>(Lcom/ashish/phoneremote/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 258
    iget-object v1, p0, Lcom/ashish/phoneremote/MainActivity;->typing:Landroid/widget/EditText;

    new-instance v2, Lcom/ashish/phoneremote/MainActivity$7;

    invoke-direct {v2, p0}, Lcom/ashish/phoneremote/MainActivity$7;-><init>(Lcom/ashish/phoneremote/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 268
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 269
    iget-object v2, p0, Lcom/ashish/phoneremote/MainActivity;->typing:Landroid/widget/EditText;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v8}, Lcom/ashish/phoneremote/MainActivity;->dp(I)I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v6, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 270
    const/16 v2, 0x9

    const-string v3, "Voice search"

    new-instance v4, Lcom/ashish/phoneremote/MainActivity$8;

    invoke-direct {v4, p0}, Lcom/ashish/phoneremote/MainActivity$8;-><init>(Lcom/ashish/phoneremote/MainActivity;)V

    invoke-direct {p0, v2, v9, v3, v4}, Lcom/ashish/phoneremote/MainActivity;->button(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ashish/phoneremote/IconButton;

    move-result-object v2

    .line 272
    invoke-direct {p0, v8, v8, v7}, Lcom/ashish/phoneremote/MainActivity;->sized(III)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 270
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 273
    invoke-direct {p0, v8}, Lcom/ashish/phoneremote/MainActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {p0, v2, v3, v10}, Lcom/ashish/phoneremote/MainActivity;->gap(IFI)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    new-instance v1, Lcom/ashish/phoneremote/TouchPad;

    invoke-direct {v1, p0, p0}, Lcom/ashish/phoneremote/TouchPad;-><init>(Landroid/content/Context;Lcom/ashish/phoneremote/TouchPad$Listener;)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v6, v2, v10}, Lcom/ashish/phoneremote/MainActivity;->gap(IFI)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 277
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 278
    const/4 v2, 0x1

    const-string v3, "Back"

    const-string v4, "Back"

    const/16 v5, 0x224

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/ashish/phoneremote/MainActivity;->consumer(ILjava/lang/String;Ljava/lang/String;I)Lcom/ashish/phoneremote/IconButton;

    move-result-object v2

    invoke-direct {p0, v6}, Lcom/ashish/phoneremote/MainActivity;->share(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 279
    const/4 v2, 0x2

    const-string v3, "Home"

    const-string v4, "Home"

    const/16 v5, 0x223

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/ashish/phoneremote/MainActivity;->consumer(ILjava/lang/String;Ljava/lang/String;I)Lcom/ashish/phoneremote/IconButton;

    move-result-object v2

    invoke-direct {p0, v7}, Lcom/ashish/phoneremote/MainActivity;->share(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 280
    const/4 v2, 0x3

    const-string v3, "Delete"

    const-string v4, "Delete"

    new-instance v5, Lcom/ashish/phoneremote/MainActivity$9;

    invoke-direct {v5, p0}, Lcom/ashish/phoneremote/MainActivity$9;-><init>(Lcom/ashish/phoneremote/MainActivity;)V

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/ashish/phoneremote/MainActivity;->button(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ashish/phoneremote/IconButton;

    move-result-object v2

    .line 282
    invoke-direct {p0, v7}, Lcom/ashish/phoneremote/MainActivity;->share(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 280
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 283
    const/16 v2, 0x32

    invoke-direct {p0, v2}, Lcom/ashish/phoneremote/MainActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {p0, v2, v3, v10}, Lcom/ashish/phoneremote/MainActivity;->gap(IFI)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 286
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 287
    const/16 v2, 0x10

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 288
    const/4 v2, 0x4

    const-string v3, "Mute"

    const/16 v4, 0xe2

    invoke-direct {p0, v2, v9, v3, v4}, Lcom/ashish/phoneremote/MainActivity;->consumer(ILjava/lang/String;Ljava/lang/String;I)Lcom/ashish/phoneremote/IconButton;

    move-result-object v2

    const/4 v3, 0x5

    const-string v4, "Play or pause"

    const/16 v5, 0xcd

    .line 289
    invoke-direct {p0, v3, v9, v4, v5}, Lcom/ashish/phoneremote/MainActivity;->consumer(ILjava/lang/String;Ljava/lang/String;I)Lcom/ashish/phoneremote/IconButton;

    move-result-object v3

    .line 288
    invoke-direct {p0, v2, v3}, Lcom/ashish/phoneremote/MainActivity;->column(Landroid/view/View;Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 289
    invoke-direct {p0, v6}, Lcom/ashish/phoneremote/MainActivity;->share(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 288
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 290
    new-instance v2, Lcom/ashish/phoneremote/DPad;

    new-instance v3, Lcom/ashish/phoneremote/MainActivity$10;

    invoke-direct {v3, p0}, Lcom/ashish/phoneremote/MainActivity$10;-><init>(Lcom/ashish/phoneremote/MainActivity;)V

    invoke-direct {v2, p0, v3}, Lcom/ashish/phoneremote/DPad;-><init>(Landroid/content/Context;Lcom/ashish/phoneremote/DPad$Listener;)V

    const/16 v3, 0xb0

    const/16 v4, 0xb0

    .line 292
    invoke-direct {p0, v3, v4, v10}, Lcom/ashish/phoneremote/MainActivity;->sized(III)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 290
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 293
    const/4 v2, 0x6

    const-string v3, "Volume up"

    const/16 v4, 0xe9

    invoke-direct {p0, v2, v9, v3, v4}, Lcom/ashish/phoneremote/MainActivity;->consumer(ILjava/lang/String;Ljava/lang/String;I)Lcom/ashish/phoneremote/IconButton;

    move-result-object v2

    const/4 v3, 0x7

    const-string v4, "Volume down"

    const/16 v5, 0xea

    .line 294
    invoke-direct {p0, v3, v9, v4, v5}, Lcom/ashish/phoneremote/MainActivity;->consumer(ILjava/lang/String;Ljava/lang/String;I)Lcom/ashish/phoneremote/IconButton;

    move-result-object v3

    .line 293
    invoke-direct {p0, v2, v3}, Lcom/ashish/phoneremote/MainActivity;->column(Landroid/view/View;Landroid/view/View;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 294
    invoke-direct {p0, v10}, Lcom/ashish/phoneremote/MainActivity;->share(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 293
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 295
    const/16 v2, 0xb0

    invoke-direct {p0, v2}, Lcom/ashish/phoneremote/MainActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x0

    const/16 v4, 0xe

    invoke-direct {p0, v2, v3, v4}, Lcom/ashish/phoneremote/MainActivity;->gap(IFI)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 297
    invoke-virtual {p0, v0}, Lcom/ashish/phoneremote/MainActivity;->setContentView(Landroid/view/View;)V

    .line 298
    invoke-virtual {p0}, Lcom/ashish/phoneremote/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/ashish/phoneremote/MainActivity;->keepOwnColours(Landroid/view/View;)V

    .line 299
    invoke-direct {p0, v0}, Lcom/ashish/phoneremote/MainActivity;->keepOwnColours(Landroid/view/View;)V

    .line 300
    const-string v0, "Not connected."

    invoke-direct {p0, v0}, Lcom/ashish/phoneremote/MainActivity;->show(Ljava/lang/String;)V

    .line 301
    return-void
.end method

.method private button(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ashish/phoneremote/IconButton;
    .locals 2

    .prologue
    .line 334
    new-instance v0, Lcom/ashish/phoneremote/IconButton;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/ashish/phoneremote/IconButton;-><init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    .line 335
    new-instance v1, Lcom/ashish/phoneremote/MainActivity$11;

    invoke-direct {v1, p0, p4}, Lcom/ashish/phoneremote/MainActivity$11;-><init>(Lcom/ashish/phoneremote/MainActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Lcom/ashish/phoneremote/IconButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 341
    return-object v0
.end method

.method private column(Landroid/view/View;Landroid/view/View;)Landroid/widget/LinearLayout;
    .locals 5

    .prologue
    const/4 v4, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    .line 349
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 350
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 351
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 352
    const/16 v1, 0xa

    invoke-direct {p0, v4, v3, v1}, Lcom/ashish/phoneremote/MainActivity;->gap(IFI)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 353
    return-object v0
.end method

.method private connect()V
    .locals 5

    .prologue
    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 132
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->address:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 133
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    .line 134
    const-string v0, "Type the projector\'s IP address first."

    invoke-direct {p0, v0}, Lcom/ashish/phoneremote/MainActivity;->show(Ljava/lang/String;)V

    .line 164
    :goto_0
    return-void

    .line 137
    :cond_0
    invoke-direct {p0}, Lcom/ashish/phoneremote/MainActivity;->drop()V

    .line 138
    iput-boolean v3, p0, Lcom/ashish/phoneremote/MainActivity;->connecting:Z

    .line 139
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Connecting to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/ashish/phoneremote/MainActivity;->show(Ljava/lang/String;)V

    .line 140
    new-array v1, v3, [Lcom/ashish/phoneremote/Remote;

    .line 141
    new-instance v2, Lcom/ashish/phoneremote/Remote;

    new-instance v3, Lcom/ashish/phoneremote/MainActivity$1;

    invoke-direct {v3, p0, v1}, Lcom/ashish/phoneremote/MainActivity$1;-><init>(Lcom/ashish/phoneremote/MainActivity;[Lcom/ashish/phoneremote/Remote;)V

    invoke-direct {v2, v3}, Lcom/ashish/phoneremote/Remote;-><init>(Lcom/ashish/phoneremote/AdbClient$Listener;)V

    aput-object v2, v1, v4

    .line 149
    aget-object v2, v1, v4

    iput-object v2, p0, Lcom/ashish/phoneremote/MainActivity;->remote:Lcom/ashish/phoneremote/Remote;

    .line 150
    new-instance v2, Lcom/ashish/phoneremote/MainActivity$2;

    invoke-direct {v2, p0, v1, v0}, Lcom/ashish/phoneremote/MainActivity$2;-><init>(Lcom/ashish/phoneremote/MainActivity;[Lcom/ashish/phoneremote/Remote;Ljava/lang/String;)V

    .line 163
    invoke-virtual {v2}, Lcom/ashish/phoneremote/MainActivity$2;->start()V

    goto :goto_0
.end method

.method private consumer(ILjava/lang/String;Ljava/lang/String;I)Lcom/ashish/phoneremote/IconButton;
    .locals 1

    .prologue
    .line 345
    new-instance v0, Lcom/ashish/phoneremote/MainActivity$12;

    invoke-direct {v0, p0, p4}, Lcom/ashish/phoneremote/MainActivity$12;-><init>(Lcom/ashish/phoneremote/MainActivity;I)V

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/ashish/phoneremote/MainActivity;->button(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)Lcom/ashish/phoneremote/IconButton;

    move-result-object v0

    return-object v0
.end method

.method private dp(I)I
    .locals 2

    .prologue
    .line 391
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/ashish/phoneremote/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method private drop()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 114
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->remote:Lcom/ashish/phoneremote/Remote;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->remote:Lcom/ashish/phoneremote/Remote;

    invoke-virtual {v0}, Lcom/ashish/phoneremote/Remote;->close()V

    .line 115
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->remote:Lcom/ashish/phoneremote/Remote;

    .line 116
    iput-boolean v1, p0, Lcom/ashish/phoneremote/MainActivity;->connected:Z

    .line 117
    iput-boolean v1, p0, Lcom/ashish/phoneremote/MainActivity;->connecting:Z

    .line 118
    return-void
.end method

.method private field(Ljava/lang/String;)Landroid/widget/EditText;
    .locals 6

    .prologue
    const/16 v5, 0x14

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 317
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 318
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 319
    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 320
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setGravity(I)V

    .line 321
    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 322
    const v1, -0x15110a

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 323
    const v1, -0x7a6f5a

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 324
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 325
    const v2, -0xe5dfd5

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 326
    const/16 v2, 0x17

    invoke-direct {p0, v2}, Lcom/ashish/phoneremote/MainActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 327
    invoke-direct {p0, v3}, Lcom/ashish/phoneremote/MainActivity;->dp(I)I

    move-result v2

    const v3, -0xd7cebe

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 328
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 329
    invoke-direct {p0, v5}, Lcom/ashish/phoneremote/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v5}, Lcom/ashish/phoneremote/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v4, v2, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 330
    return-object v0
.end method

.method private gap(IFI)Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .prologue
    .line 358
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, p1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 359
    invoke-direct {p0, p3}, Lcom/ashish/phoneremote/MainActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 360
    return-object v0
.end method

.method private keepOwnColours(Landroid/view/View;)V
    .locals 5

    .prologue
    .line 308
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_0

    .line 314
    :goto_0
    return-void

    .line 310
    :cond_0
    :try_start_0
    const-class v0, Landroid/view/View;

    const-string v1, "setForceDarkAllowed"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Class;

    const/4 v3, 0x0

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 311
    :catch_0
    move-exception v0

    .line 312
    const-string v1, "PhoneRemote"

    const-string v2, "Could not switch off forced dark"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method

.method private listen()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 69
    iget-boolean v0, p0, Lcom/ashish/phoneremote/MainActivity;->connected:Z

    if-nez v0, :cond_0

    .line 70
    const-string v0, "Not connected. Tap Connect first."

    invoke-direct {p0, v0}, Lcom/ashish/phoneremote/MainActivity;->show(Ljava/lang/String;)V

    .line 71
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->addressRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 85
    :goto_0
    return-void

    .line 74
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 75
    const-string v1, "android.speech.extra.LANGUAGE_MODEL"

    const-string v2, "free_form"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 76
    const-string v1, "android.speech.extra.LANGUAGE"

    const-string v2, "en-IN"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 77
    const-string v1, "android.speech.extra.PROMPT"

    const-string v2, "Say what to search for"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 79
    const/4 v1, 0x1

    :try_start_0
    iput-boolean v1, p0, Lcom/ashish/phoneremote/MainActivity;->listening:Z

    .line 80
    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/ashish/phoneremote/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 81
    :catch_0
    move-exception v0

    .line 82
    iput-boolean v3, p0, Lcom/ashish/phoneremote/MainActivity;->listening:Z

    .line 83
    const-string v0, "This phone has no voice typing. Turn on the Google app and try again."

    invoke-direct {p0, v0}, Lcom/ashish/phoneremote/MainActivity;->show(Ljava/lang/String;)V

    goto :goto_0
.end method

.method private post(Lcom/ashish/phoneremote/Remote;Ljava/lang/String;Ljava/lang/Boolean;)V
    .locals 2

    .prologue
    .line 168
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/ashish/phoneremote/MainActivity$3;

    invoke-direct {v1, p0, p1, p3, p2}, Lcom/ashish/phoneremote/MainActivity$3;-><init>(Lcom/ashish/phoneremote/MainActivity;Lcom/ashish/phoneremote/Remote;Ljava/lang/Boolean;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 179
    return-void
.end method

.method private pressConsumer(I)V
    .locals 1

    .prologue
    .line 186
    iget-boolean v0, p0, Lcom/ashish/phoneremote/MainActivity;->connected:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->remote:Lcom/ashish/phoneremote/Remote;

    invoke-virtual {v0, p1}, Lcom/ashish/phoneremote/Remote;->consumer(I)V

    .line 187
    :cond_0
    return-void
.end method

.method private pressKey(II)V
    .locals 1

    .prologue
    .line 182
    iget-boolean v0, p0, Lcom/ashish/phoneremote/MainActivity;->connected:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->remote:Lcom/ashish/phoneremote/Remote;

    invoke-virtual {v0, p1, p2}, Lcom/ashish/phoneremote/Remote;->key(II)V

    .line 183
    :cond_0
    return-void
.end method

.method private sendSpoken()V
    .locals 5

    .prologue
    const/4 v1, 0x0

    .line 99
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->spoken:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/ashish/phoneremote/MainActivity;->connected:Z

    if-nez v0, :cond_1

    .line 111
    :cond_0
    :goto_0
    return-void

    :cond_1
    move v0, v1

    .line 100
    :goto_1
    iget-object v2, p0, Lcom/ashish/phoneremote/MainActivity;->spoken:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 101
    iget-object v2, p0, Lcom/ashish/phoneremote/MainActivity;->spoken:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lcom/ashish/phoneremote/Hid;->key(C)[I

    move-result-object v2

    .line 102
    aget v3, v2, v1

    const/4 v4, 0x1

    aget v2, v2, v4

    invoke-direct {p0, v3, v2}, Lcom/ashish/phoneremote/MainActivity;->pressKey(II)V

    .line 100
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 104
    :cond_2
    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->spoken:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3

    .line 105
    const/16 v0, 0x28

    invoke-direct {p0, v1, v0}, Lcom/ashish/phoneremote/MainActivity;->pressKey(II)V

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Sent: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/ashish/phoneremote/MainActivity;->spoken:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ashish/phoneremote/MainActivity;->show(Ljava/lang/String;)V

    .line 110
    :goto_2
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->spoken:Ljava/lang/String;

    goto :goto_0

    .line 108
    :cond_3
    const-string v0, "Could not type that. Please speak in English."

    invoke-direct {p0, v0}, Lcom/ashish/phoneremote/MainActivity;->show(Ljava/lang/String;)V

    goto :goto_2
.end method

.method private sendTyping(Ljava/lang/String;)V
    .locals 5

    .prologue
    const/4 v1, 0x0

    .line 378
    move v0, v1

    .line 379
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_0

    iget-object v2, p0, Lcom/ashish/phoneremote/MainActivity;->typed:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    iget-object v3, p0, Lcom/ashish/phoneremote/MainActivity;->typed:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v2, v3, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    move v2, v0

    .line 380
    :goto_1
    iget-object v3, p0, Lcom/ashish/phoneremote/MainActivity;->typed:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 381
    iget-object v3, p0, Lcom/ashish/phoneremote/MainActivity;->typed:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lcom/ashish/phoneremote/Hid;->key(C)[I

    move-result-object v3

    if-eqz v3, :cond_1

    const/16 v3, 0x2a

    invoke-direct {p0, v1, v3}, Lcom/ashish/phoneremote/MainActivity;->pressKey(II)V

    .line 380
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 383
    :cond_2
    :goto_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_4

    .line 384
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lcom/ashish/phoneremote/Hid;->key(C)[I

    move-result-object v2

    .line 385
    if-eqz v2, :cond_3

    aget v3, v2, v1

    const/4 v4, 0x1

    aget v2, v2, v4

    invoke-direct {p0, v3, v2}, Lcom/ashish/phoneremote/MainActivity;->pressKey(II)V

    .line 383
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 387
    :cond_4
    iput-object p1, p0, Lcom/ashish/phoneremote/MainActivity;->typed:Ljava/lang/String;

    .line 388
    return-void
.end method

.method private share(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 4

    .prologue
    .line 365
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 366
    invoke-direct {p0, p1}, Lcom/ashish/phoneremote/MainActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 367
    return-object v0
.end method

.method private show(Ljava/lang/String;)V
    .locals 7

    .prologue
    const/4 v6, 0x0

    const v1, -0x9486

    .line 122
    iget-boolean v0, p0, Lcom/ashish/phoneremote/MainActivity;->connected:Z

    if-eqz v0, :cond_1

    const v0, -0xc22369

    .line 124
    :goto_0
    new-instance v2, Landroid/text/SpannableString;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u25cf  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 125
    new-instance v3, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v3, v0}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/4 v4, 0x1

    const/16 v5, 0x21

    invoke-virtual {v2, v3, v6, v4, v5}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 126
    iget-object v3, p0, Lcom/ashish/phoneremote/MainActivity;->status:Landroid/widget/TextView;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 127
    if-ne v0, v1, :cond_4

    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->addressRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 129
    :cond_0
    :goto_1
    return-void

    .line 122
    :cond_1
    iget-boolean v0, p0, Lcom/ashish/phoneremote/MainActivity;->connecting:Z

    if-eqz v0, :cond_2

    const/16 v0, -0x47b3

    goto :goto_0

    .line 123
    :cond_2
    const-string v0, "Not connected"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const v0, -0x7a6f5a

    goto :goto_0

    :cond_3
    move v0, v1

    goto :goto_0

    .line 128
    :cond_4
    iget-boolean v0, p0, Lcom/ashish/phoneremote/MainActivity;->connected:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->addressRow:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_1
.end method

.method private sized(III)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .prologue
    .line 371
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, p1}, Lcom/ashish/phoneremote/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, p2}, Lcom/ashish/phoneremote/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 372
    invoke-direct {p0, p3}, Lcom/ashish/phoneremote/MainActivity;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 373
    return-object v0
.end method


# virtual methods
.method public click()V
    .locals 1

    .prologue
    .line 198
    iget-boolean v0, p0, Lcom/ashish/phoneremote/MainActivity;->connected:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->remote:Lcom/ashish/phoneremote/Remote;

    invoke-virtual {v0}, Lcom/ashish/phoneremote/Remote;->click()V

    .line 199
    :cond_0
    return-void
.end method

.method public move(II)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 190
    iget-boolean v0, p0, Lcom/ashish/phoneremote/MainActivity;->connected:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->remote:Lcom/ashish/phoneremote/Remote;

    invoke-virtual {v0, p1, p2, v1, v1}, Lcom/ashish/phoneremote/Remote;->move(IIII)V

    .line 191
    :cond_0
    return-void
.end method

.method public ok()V
    .locals 2

    .prologue
    .line 202
    const/4 v0, 0x0

    const/16 v1, 0x28

    invoke-direct {p0, v0, v1}, Lcom/ashish/phoneremote/MainActivity;->pressKey(II)V

    .line 203
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 88
    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    .line 95
    :cond_0
    :goto_0
    return-void

    .line 89
    :cond_1
    iput-boolean v2, p0, Lcom/ashish/phoneremote/MainActivity;->listening:Z

    .line 90
    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    if-eqz p3, :cond_0

    .line 91
    const-string v0, "android.speech.extra.RESULTS"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 92
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 93
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/ashish/phoneremote/Hid;->plain(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->spoken:Ljava/lang/String;

    .line 94
    invoke-direct {p0}, Lcom/ashish/phoneremote/MainActivity;->sendSpoken()V

    goto :goto_0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    .line 47
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 48
    invoke-virtual {p0}, Lcom/ashish/phoneremote/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 49
    invoke-direct {p0}, Lcom/ashish/phoneremote/MainActivity;->buildScreen()V

    .line 50
    return-void
.end method

.method protected onResume()V
    .locals 1

    .prologue
    .line 53
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 55
    iget-boolean v0, p0, Lcom/ashish/phoneremote/MainActivity;->connected:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/ashish/phoneremote/MainActivity;->connecting:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/ashish/phoneremote/MainActivity;->connect()V

    .line 56
    :cond_0
    return-void
.end method

.method protected onStop()V
    .locals 1

    .prologue
    .line 60
    iget-boolean v0, p0, Lcom/ashish/phoneremote/MainActivity;->listening:Z

    if-nez v0, :cond_0

    .line 61
    invoke-direct {p0}, Lcom/ashish/phoneremote/MainActivity;->drop()V

    .line 62
    const-string v0, "Not connected."

    invoke-direct {p0, v0}, Lcom/ashish/phoneremote/MainActivity;->show(Ljava/lang/String;)V

    .line 64
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 65
    return-void
.end method

.method public scroll(II)V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 194
    iget-boolean v0, p0, Lcom/ashish/phoneremote/MainActivity;->connected:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ashish/phoneremote/MainActivity;->remote:Lcom/ashish/phoneremote/Remote;

    invoke-virtual {v0, v1, v1, p1, p2}, Lcom/ashish/phoneremote/Remote;->move(IIII)V

    .line 195
    :cond_0
    return-void
.end method
