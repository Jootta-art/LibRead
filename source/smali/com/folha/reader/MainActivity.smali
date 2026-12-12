.class public Lcom/folha/reader/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/folha/reader/MainActivity$BookAdapter;,
        Lcom/folha/reader/MainActivity$SpineView;,
        Lcom/folha/reader/MainActivity$ValueSink;
    }
.end annotation


# static fields
.field private static final HOME_MUSIC_FILES:[Ljava/lang/String;

.field private static final REQ_OPEN:I = 0xb

.field private static final VIEW_CAROUSEL:I = 0x2

.field private static final VIEW_GRID:I = 0x1

.field private static final VIEW_LIST:I = 0x0

.field private static final VIEW_SHELF:I = 0x3


# instance fields
.field private adapter:Lcom/folha/reader/MainActivity$BookAdapter;

.field private final books:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/folha/reader/Book;",
            ">;"
        }
    .end annotation
.end field

.field private carousel:Lcom/folha/reader/CarouselView;

.field private final descQueue:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private empty:Landroid/view/View;

.field private final exec:Ljava/util/concurrent/ExecutorService;

.field private grid:Landroid/widget/GridView;

.field private handledViewIntent:Z

.field private homeMusicPlaying:Z

.field private importDialog:Landroid/app/Dialog;

.field private importLabel:Landroid/widget/TextView;

.field private list:Landroid/widget/ListView;

.field private musicHome:Landroid/widget/TextView;

.field private prefs:Lcom/folha/reader/Prefs;

.field private shelfRow:Landroid/widget/LinearLayout;

.field private shelfWrap:Landroid/view/View;

.field private final spineColors:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final ui:Landroid/os/Handler;

.field private viewMode:I


# direct methods
.method public static synthetic $r8$lambda$l5e8d7SEQnxZ1F5ATYkj4nhbXBw(Lcom/folha/reader/MainActivity;Lcom/folha/reader/Book;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/folha/reader/MainActivity;->openBook(Lcom/folha/reader/Book;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 74
    const-string v0, "garden.wav"

    const-string v1, "rain.wav"

    const-string v2, "calm.wav"

    const-string v3, "night.wav"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/folha/reader/MainActivity;->HOME_MUSIC_FILES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 50
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 63
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/folha/reader/MainActivity;->spineColors:Ljava/util/HashMap;

    .line 64
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/folha/reader/MainActivity;->descQueue:Ljava/util/HashSet;

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/folha/reader/MainActivity;->books:Ljava/util/List;

    .line 66
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/folha/reader/MainActivity;->exec:Ljava/util/concurrent/ExecutorService;

    .line 67
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/folha/reader/MainActivity;->ui:Landroid/os/Handler;

    .line 70
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/folha/reader/MainActivity;->handledViewIntent:Z

    return-void
.end method

.method static synthetic access$100(Lcom/folha/reader/MainActivity;)V
    .registers 1

    .line 50
    invoke-direct {p0}, Lcom/folha/reader/MainActivity;->pickEpub()V

    return-void
.end method

.method static synthetic access$200(Lcom/folha/reader/MainActivity;)Ljava/util/List;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/folha/reader/MainActivity;->books:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$300(Lcom/folha/reader/MainActivity;I)I
    .registers 2

    .line 50
    invoke-direct {p0, p1}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result p0

    return p0
.end method

.method private buildShelf()V
    .registers 14

    .line 256
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->shelfRow:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 257
    :cond_5
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->shelfRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 258
    invoke-virtual {p0}, Lcom/folha/reader/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 259
    const/16 v1, 0x40

    invoke-direct {p0, v1}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v1

    .line 260
    const/16 v2, 0x18

    invoke-direct {p0, v2}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v2

    sub-int/2addr v0, v2

    div-int/2addr v0, v1

    const/4 v1, 0x3

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 261
    nop

    .line 262
    nop

    .line 263
    iget-object v2, p0, Lcom/folha/reader/MainActivity;->books:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v5, v3

    :goto_32
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/folha/reader/Book;

    .line 264
    if-eqz v4, :cond_42

    if-lt v5, v0, :cond_71

    .line 265
    :cond_42
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 266
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 267
    const/16 v5, 0x50

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 268
    const/16 v5, 0xc

    invoke-direct {p0, v5}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v7

    const/16 v8, 0x10

    invoke-direct {p0, v8}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v5}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v4, v7, v8, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 269
    iget-object v5, p0, Lcom/folha/reader/MainActivity;->shelfRow:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 271
    iget-object v5, p0, Lcom/folha/reader/MainActivity;->shelfRow:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/folha/reader/MainActivity;->shelfBoard()Landroid/view/View;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 272
    move v5, v3

    .line 274
    :cond_71
    new-instance v7, Lcom/folha/reader/MainActivity$SpineView;

    iget-object v9, v6, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    .line 275
    iget-object v8, v6, Lcom/folha/reader/Book;->author:Ljava/lang/String;

    if-nez v8, :cond_7c

    const-string v8, ""

    goto :goto_7e

    :cond_7c
    iget-object v8, v6, Lcom/folha/reader/Book;->author:Ljava/lang/String;

    :goto_7e
    move-object v10, v8

    invoke-direct {p0, v6}, Lcom/folha/reader/MainActivity;->spineColor(Lcom/folha/reader/Book;)I

    move-result v11

    const/16 v8, 0xa0

    invoke-direct {p0, v6, v8}, Lcom/folha/reader/MainActivity;->loadCover(Lcom/folha/reader/Book;I)Landroid/graphics/Bitmap;

    move-result-object v12

    move-object v8, p0

    invoke-direct/range {v7 .. v12}, Lcom/folha/reader/MainActivity$SpineView;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;)V

    .line 276
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x3a

    invoke-direct {p0, v10}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v10

    const/16 v11, 0xd4

    invoke-direct {p0, v11}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 277
    invoke-direct {p0, v1}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {p0, v1}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v11

    invoke-virtual {v9, v10, v3, v11, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 278
    invoke-virtual {v7, v9}, Lcom/folha/reader/MainActivity$SpineView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 279
    new-instance v9, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v9, p0, v6}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/folha/reader/MainActivity;Lcom/folha/reader/Book;)V

    invoke-virtual {v7, v9}, Lcom/folha/reader/MainActivity$SpineView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 280
    new-instance v9, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v9, p0, v6}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/folha/reader/MainActivity;Lcom/folha/reader/Book;)V

    invoke-virtual {v7, v9}, Lcom/folha/reader/MainActivity$SpineView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 284
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 285
    add-int/lit8 v5, v5, 0x1

    .line 286
    goto/16 :goto_32

    .line 287
    :cond_c3
    move-object v8, p0

    return-void
.end method

.method private confirmRemove(Lcom/folha/reader/Book;)V
    .registers 4

    .line 715
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p1, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    .line 716
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 717
    const-string v1, "Remover este livro da estante? O arquivo sai do aplicativo (o original no celular n\u00e3o \u00e9 afetado)."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/folha/reader/MainActivity;Lcom/folha/reader/Book;)V

    .line 718
    const-string p1, "Remover"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 722
    const-string v0, "Cancelar"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 723
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 724
    return-void
.end method

.method private dp(I)I
    .registers 3

    .line 727
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/folha/reader/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private fontIndex(Ljava/lang/String;)I
    .registers 5

    .line 990
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    sget-object v2, Lcom/folha/reader/Prefs;->FONT_KEYS:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_15

    .line 991
    sget-object v2, Lcom/folha/reader/Prefs;->FONT_KEYS:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    return v1

    .line 990
    :cond_12
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 993
    :cond_15
    return v0
.end method

.method private handleIntent(Landroid/content/Intent;)V
    .registers 4

    .line 138
    if-eqz p1, :cond_2c

    iget-boolean v0, p0, Lcom/folha/reader/MainActivity;->handledViewIntent:Z

    if-eqz v0, :cond_7

    goto :goto_2c

    .line 139
    :cond_7
    const-string v0, "android.intent.action.VIEW"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_2b

    .line 140
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/folha/reader/MainActivity;->handledViewIntent:Z

    .line 141
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 142
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 143
    invoke-direct {p0, v1, v0}, Lcom/folha/reader/MainActivity;->startImport(Ljava/util/List;Z)V

    .line 145
    :cond_2b
    return-void

    .line 138
    :cond_2c
    :goto_2c
    return-void
.end method

.method static synthetic lambda$showSettings$17(Lcom/folha/reader/Prefs;Landroid/widget/TextView;Landroid/view/View;)V
    .registers 4

    .line 924
    iget p2, p0, Lcom/folha/reader/Prefs;->theme:I

    add-int/lit8 p2, p2, 0x1

    invoke-static {}, Lcom/folha/reader/Themes;->all()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    rem-int/2addr p2, v0

    iput p2, p0, Lcom/folha/reader/Prefs;->theme:I

    .line 925
    invoke-virtual {p0}, Lcom/folha/reader/Prefs;->currentTheme()Lcom/folha/reader/Themes$Theme;

    move-result-object p0

    iget-object p0, p0, Lcom/folha/reader/Themes$Theme;->name:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 926
    return-void
.end method

.method static synthetic lambda$showSettings$19(Lcom/folha/reader/Prefs;I)V
    .registers 2

    .line 936
    iput p1, p0, Lcom/folha/reader/Prefs;->size:I

    return-void
.end method

.method static synthetic lambda$showSettings$20(Lcom/folha/reader/Prefs;Landroid/widget/TextView;Landroid/view/View;)V
    .registers 5

    .line 940
    iget p2, p0, Lcom/folha/reader/Prefs;->texture:I

    const/4 v0, 0x1

    add-int/2addr p2, v0

    sget-object v1, Lcom/folha/reader/Prefs;->TEXTURE_NAMES:[Ljava/lang/String;

    array-length v1, v1

    rem-int/2addr p2, v1

    iput p2, p0, Lcom/folha/reader/Prefs;->texture:I

    .line 941
    iget p2, p0, Lcom/folha/reader/Prefs;->texture:I

    if-lez p2, :cond_f

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    iput-boolean v0, p0, Lcom/folha/reader/Prefs;->paper:Z

    .line 942
    sget-object p2, Lcom/folha/reader/Prefs;->TEXTURE_NAMES:[Ljava/lang/String;

    iget p0, p0, Lcom/folha/reader/Prefs;->texture:I

    aget-object p0, p2, p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 943
    return-void
.end method

.method static synthetic lambda$showSettings$21(Lcom/folha/reader/Prefs;Landroid/widget/TextView;Landroid/view/View;)V
    .registers 4

    .line 948
    iget p2, p0, Lcom/folha/reader/Prefs;->pageEffect:I

    add-int/lit8 p2, p2, 0x1

    sget-object v0, Lcom/folha/reader/Prefs;->EFFECT_NAMES:[Ljava/lang/String;

    array-length v0, v0

    rem-int/2addr p2, v0

    iput p2, p0, Lcom/folha/reader/Prefs;->pageEffect:I

    .line 949
    sget-object p2, Lcom/folha/reader/Prefs;->EFFECT_NAMES:[Ljava/lang/String;

    iget p0, p0, Lcom/folha/reader/Prefs;->pageEffect:I

    aget-object p0, p2, p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 950
    return-void
.end method

.method static synthetic lambda$showSettings$22(Lcom/folha/reader/Prefs;I)V
    .registers 2

    .line 951
    iput p1, p0, Lcom/folha/reader/Prefs;->pageSpeed:I

    return-void
.end method

.method static synthetic lambda$showSettings$23(Lcom/folha/reader/Prefs;I)V
    .registers 2

    .line 954
    iput p1, p0, Lcom/folha/reader/Prefs;->ttsRate:I

    return-void
.end method

.method static synthetic lambda$showSettings$24(Lcom/folha/reader/Prefs;I)V
    .registers 2

    .line 955
    iput p1, p0, Lcom/folha/reader/Prefs;->ttsPitch:I

    return-void
.end method

.method static synthetic lambda$showSettings$25(Lcom/folha/reader/Prefs;Landroid/widget/TextView;Landroid/view/View;)V
    .registers 3

    .line 961
    iget-boolean p2, p0, Lcom/folha/reader/Prefs;->keepOn:Z

    xor-int/lit8 p2, p2, 0x1

    iput-boolean p2, p0, Lcom/folha/reader/Prefs;->keepOn:Z

    .line 962
    iget-boolean p2, p0, Lcom/folha/reader/Prefs;->keepOn:Z

    if-eqz p2, :cond_d

    const-string p2, "Ligado"

    goto :goto_f

    :cond_d
    const-string p2, "Desligado"

    :goto_f
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 963
    iget-boolean p0, p0, Lcom/folha/reader/Prefs;->keepOn:Z

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setSelected(Z)V

    .line 964
    return-void
.end method

.method static synthetic lambda$showSettings$26(Lcom/folha/reader/Prefs;Landroid/widget/TextView;Landroid/view/View;)V
    .registers 4

    .line 967
    iget p2, p0, Lcom/folha/reader/Prefs;->shelfStyle:I

    add-int/lit8 p2, p2, 0x1

    sget-object v0, Lcom/folha/reader/Prefs;->SHELF_NAMES:[Ljava/lang/String;

    array-length v0, v0

    rem-int/2addr p2, v0

    iput p2, p0, Lcom/folha/reader/Prefs;->shelfStyle:I

    .line 968
    sget-object p2, Lcom/folha/reader/Prefs;->SHELF_NAMES:[Ljava/lang/String;

    iget p0, p0, Lcom/folha/reader/Prefs;->shelfStyle:I

    aget-object p0, p2, p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 969
    return-void
.end method

.method static synthetic lambda$showSettings$27(Lcom/folha/reader/Prefs;Landroid/widget/TextView;Landroid/view/View;)V
    .registers 3

    .line 973
    iget-boolean p2, p0, Lcom/folha/reader/Prefs;->ttsHighlight:Z

    xor-int/lit8 p2, p2, 0x1

    iput-boolean p2, p0, Lcom/folha/reader/Prefs;->ttsHighlight:Z

    .line 974
    iget-boolean p2, p0, Lcom/folha/reader/Prefs;->ttsHighlight:Z

    if-eqz p2, :cond_d

    const-string p2, "Ligado"

    goto :goto_f

    :cond_d
    const-string p2, "Desligado"

    :goto_f
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 975
    iget-boolean p0, p0, Lcom/folha/reader/Prefs;->ttsHighlight:Z

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setSelected(Z)V

    .line 976
    return-void
.end method

.method private loadCover(Lcom/folha/reader/Book;I)Landroid/graphics/Bitmap;
    .registers 8

    .line 496
    invoke-virtual {p1}, Lcom/folha/reader/Book;->coverFile()Ljava/io/File;

    move-result-object p1

    .line 497
    const/4 v0, 0x0

    if-nez p1, :cond_8

    return-object v0

    .line 499
    :cond_8
    :try_start_8
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 500
    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 501
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 502
    nop

    .line 503
    :goto_18
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    mul-int/lit8 v4, v2, 0x2

    div-int/2addr v3, v4

    if-lt v3, p2, :cond_21

    move v2, v4

    goto :goto_18

    .line 504
    :cond_21
    new-instance p2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 505
    iput v2, p2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 506
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_30} :catch_31

    return-object p1

    .line 507
    :catch_31
    move-exception p1

    .line 508
    return-object v0
.end method

.method private loadMissingSynopses()V
    .registers 5

    .line 222
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->books:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/folha/reader/Book;

    .line 223
    iget-object v2, v1, Lcom/folha/reader/Book;->description:Ljava/lang/String;

    if-nez v2, :cond_6

    iget-object v2, p0, Lcom/folha/reader/MainActivity;->descQueue:Ljava/util/HashSet;

    iget-object v3, v1, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    invoke-virtual {v1}, Lcom/folha/reader/Book;->epubFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_2b

    goto :goto_6

    .line 224
    :cond_2b
    iget-object v2, p0, Lcom/folha/reader/MainActivity;->descQueue:Ljava/util/HashSet;

    iget-object v3, v1, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 225
    iget-object v2, p0, Lcom/folha/reader/MainActivity;->exec:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0, v1}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/folha/reader/MainActivity;Lcom/folha/reader/Book;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 238
    goto :goto_6

    .line 239
    :cond_3d
    return-void
.end method

.method private openBook(Lcom/folha/reader/Book;)V
    .registers 4

    .line 709
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/folha/reader/ReaderActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 710
    const-string v1, "id"

    iget-object p1, p1, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 711
    invoke-virtual {p0, v0}, Lcom/folha/reader/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 712
    return-void
.end method

.method private openBookAnimated(Lcom/folha/reader/Book;Landroid/view/View;)V
    .registers 10

    .line 366
    if-eqz p2, :cond_bf

    :try_start_2
    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_bf

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v0

    if-gtz v0, :cond_10

    goto/16 :goto_bf

    .line 370
    :cond_10
    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 371
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p2, v1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    .line 372
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 373
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 374
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 375
    const v0, 0x1020002

    invoke-virtual {p0, v0}, Lcom/folha/reader/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 376
    const/4 v2, 0x2

    new-array v3, v2, [I

    new-array v2, v2, [I

    .line 377
    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getLocationInWindow([I)V

    .line 378
    invoke-virtual {p2, v2}, Landroid/view/View;->getLocationInWindow([I)V

    .line 379
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v5

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 380
    const/4 v5, 0x0

    aget v6, v2, v5

    aget v5, v3, v5

    sub-int/2addr v6, v5

    iput v6, v4, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 381
    const/4 v5, 0x1

    aget v2, v2, v5

    aget v3, v3, v5

    sub-int/2addr v2, v3

    iput v2, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 382
    invoke-virtual {v0, v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 383
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setPivotX(F)V

    .line 384
    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    int-to-float p2, p2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p2, v2

    invoke-virtual {v1, p2}, Landroid/widget/ImageView;->setPivotY(F)V

    .line 385
    invoke-virtual {p0}, Lcom/folha/reader/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    const v2, 0x460ca000    # 9000.0f

    mul-float/2addr p2, v2

    invoke-virtual {v1, p2}, Landroid/widget/ImageView;->setCameraDistance(F)V

    .line 386
    invoke-virtual {v1}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    .line 387
    const/high16 v2, -0x3d2e0000    # -105.0f

    invoke-virtual {p2, v2}, Landroid/view/ViewPropertyAnimator;->rotationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    .line 388
    const v2, 0x3f83d70a    # 1.03f

    invoke-virtual {p2, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    .line 389
    invoke-virtual {p2, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    .line 390
    const v2, 0x3e19999a    # 0.15f

    invoke-virtual {p2, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    .line 391
    const-wide/16 v2, 0x17c

    invoke-virtual {p2, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    new-instance v2, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    .line 392
    invoke-virtual {p2, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    new-instance v2, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0, v1, p1}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/folha/reader/MainActivity;Landroid/view/ViewGroup;Landroid/widget/ImageView;Lcom/folha/reader/Book;)V

    .line 393
    invoke-virtual {p2, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    .line 397
    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 400
    goto :goto_c7

    .line 367
    :cond_bf
    :goto_bf
    invoke-direct {p0, p1}, Lcom/folha/reader/MainActivity;->openBook(Lcom/folha/reader/Book;)V
    :try_end_c2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_c2} :catch_c3

    .line 368
    return-void

    .line 398
    :catch_c3
    move-exception p2

    .line 399
    invoke-direct {p0, p1}, Lcom/folha/reader/MainActivity;->openBook(Lcom/folha/reader/Book;)V

    .line 401
    :goto_c7
    return-void
.end method

.method private pickEpub()V
    .registers 6

    .line 404
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 405
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 406
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 407
    const-string v1, "application/zip"

    const-string v2, "application/octet-stream"

    const-string v3, "application/epub+zip"

    const-string v4, "application/epub"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.MIME_TYPES"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 410
    const-string v1, "android.intent.extra.ALLOW_MULTIPLE"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 412
    const/16 v1, 0xb

    :try_start_2a
    invoke-virtual {p0, v0, v1}, Lcom/folha/reader/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2d} :catch_2e

    .line 415
    goto :goto_39

    .line 413
    :catch_2e
    move-exception v0

    .line 414
    const-string v0, "Nenhum gerenciador de arquivos encontrado"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 416
    :goto_39
    return-void
.end method

.method private reload()V
    .registers 3

    .line 212
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->books:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 213
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->books:Ljava/util/List;

    invoke-static {p0}, Lcom/folha/reader/Library;->list(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 214
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->adapter:Lcom/folha/reader/MainActivity$BookAdapter;

    invoke-virtual {v0}, Lcom/folha/reader/MainActivity$BookAdapter;->notifyDataSetChanged()V

    .line 215
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->carousel:Lcom/folha/reader/CarouselView;

    iget-object v1, p0, Lcom/folha/reader/MainActivity;->books:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/folha/reader/CarouselView;->setBooks(Ljava/util/List;)V

    .line 216
    invoke-direct {p0}, Lcom/folha/reader/MainActivity;->loadMissingSynopses()V

    .line 217
    iget v0, p0, Lcom/folha/reader/MainActivity;->viewMode:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_25

    invoke-direct {p0}, Lcom/folha/reader/MainActivity;->buildShelf()V

    .line 218
    :cond_25
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->empty:Landroid/view/View;

    iget-object v1, p0, Lcom/folha/reader/MainActivity;->books:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_31

    const/4 v1, 0x0

    goto :goto_33

    :cond_31
    const/16 v1, 0x8

    :goto_33
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 219
    return-void
.end method

.method private sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 6

    .line 997
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 998
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 999
    const p1, -0x1d57a4

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1000
    const/high16 p1, 0x41300000    # 11.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1001
    const p1, 0x3df5c28f    # 0.12f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1002
    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result p1

    const/16 v1, 0x10

    invoke-direct {p0, v1}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v1

    const/4 v2, 0x4

    invoke-direct {p0, v2}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, p1, v1, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1003
    return-object v0
.end method

.method private settingRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 9

    .line 1007
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1008
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1009
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1010
    const/4 v2, 0x5

    invoke-direct {p0, v2}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1011
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1012
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1013
    const p2, -0x152032

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1014
    const/high16 p2, 0x41700000    # 15.0f

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1015
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p2, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1016
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1017
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1018
    const/high16 p3, 0x41500000    # 13.0f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1019
    const p3, 0x7f01000a

    invoke-virtual {p0, p3}, Lcom/folha/reader/MainActivity;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 1020
    const p3, 0x7f02000c

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 1021
    const/16 p3, 0xe

    invoke-direct {p0, p3}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v1

    const/4 v2, 0x7

    invoke-direct {p0, v2}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, p3}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result p3

    invoke-direct {p0, v2}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {p2, v1, v3, p3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1022
    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 1023
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1024
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1025
    return-object p2
.end method

.method private shelfBoard()Landroid/view/View;
    .registers 8

    .line 290
    invoke-static {p0}, Lcom/folha/reader/Prefs;->load(Landroid/content/Context;)Lcom/folha/reader/Prefs;

    move-result-object v0

    iget v0, v0, Lcom/folha/reader/Prefs;->shelfStyle:I

    .line 291
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 292
    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v2

    .line 293
    nop

    .line 294
    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x3

    if-ne v0, v3, :cond_2d

    .line 295
    invoke-direct {p0, v5}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v2

    .line 296
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v5, 0x55ffffff    # 3.518437E13f

    const v6, 0x18ffffff

    filled-new-array {v5, v6}, [I

    move-result-object v5

    invoke-direct {v0, v3, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    goto :goto_5f

    .line 298
    :cond_2d
    const/4 v3, 0x2

    if-ne v0, v3, :cond_48

    .line 299
    const/16 v0, 0xd

    invoke-direct {p0, v0}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v2

    .line 300
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v5, -0x75a4cd

    const v6, -0xb1d0ea

    filled-new-array {v5, v6}, [I

    move-result-object v5

    invoke-direct {v0, v3, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    goto :goto_5f

    .line 302
    :cond_48
    if-ne v0, v5, :cond_5e

    .line 303
    const/16 v0, 0x12

    invoke-direct {p0, v0}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v2

    .line 304
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v5, 0x66000000

    filled-new-array {v5, v4}, [I

    move-result-object v5

    invoke-direct {v0, v3, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    goto :goto_5f

    .line 302
    :cond_5e
    const/4 v0, 0x0

    .line 307
    :goto_5f
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v3, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 309
    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v2

    const/16 v6, 0xa

    invoke-direct {p0, v6}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v3, v5, v4, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 310
    invoke-virtual {v1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 311
    if-eqz v0, :cond_81

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_87

    .line 312
    :cond_81
    const v0, 0x7f02000f

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundResource(I)V

    .line 313
    :goto_87
    return-object v1
.end method

.method private showBookInfo(Lcom/folha/reader/Book;)V
    .registers 18

    .line 594
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Landroid/app/Dialog;

    invoke-direct {v2, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 595
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 597
    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 598
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 599
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 600
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 601
    const/16 v7, 0x16

    invoke-direct {v0, v7}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v7}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v7}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v7

    const/16 v10, 0x12

    invoke-direct {v0, v10}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v11

    invoke-virtual {v6, v8, v9, v7, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 602
    const v7, 0x7f020004

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 603
    invoke-virtual {v4, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 605
    new-instance v7, Landroid/widget/ImageView;

    invoke-direct {v7, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 606
    const v8, 0x7f020005

    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 607
    const/4 v8, 0x7

    invoke-direct {v0, v8}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v8}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v8}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v8}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v7, v9, v11, v12, v8}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 608
    sget-object v8, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 609
    const/16 v8, 0x208

    invoke-direct {v0, v1, v8}, Lcom/folha/reader/MainActivity;->loadCover(Lcom/folha/reader/Book;I)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 610
    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 611
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 612
    const/16 v9, 0x136

    invoke-direct {v0, v9}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v9

    const/4 v11, -0x1

    invoke-direct {v8, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 613
    const/4 v9, 0x4

    invoke-direct {v0, v9}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v12

    const/4 v13, 0x2

    invoke-direct {v0, v13}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v14

    invoke-direct {v0, v9}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v9

    const/16 v15, 0x10

    invoke-direct {v0, v15}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v13

    invoke-virtual {v8, v12, v14, v9, v13}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 614
    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 615
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 617
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 618
    iget-object v8, v1, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 619
    const v8, -0xc1423

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 620
    const/high16 v8, 0x41b00000    # 22.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 621
    const-string v8, "serif"

    invoke-static {v8, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 622
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 624
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 625
    iget-object v8, v1, Lcom/folha/reader/Book;->author:Ljava/lang/String;

    if-eqz v8, :cond_ce

    iget-object v8, v1, Lcom/folha/reader/Book;->author:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_cb

    goto :goto_ce

    :cond_cb
    iget-object v8, v1, Lcom/folha/reader/Book;->author:Ljava/lang/String;

    goto :goto_d0

    :cond_ce
    :goto_ce
    const-string v8, "Autor desconhecido"

    :goto_d0
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 626
    const v8, -0x305b96

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 627
    const/high16 v8, 0x41600000    # 14.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 628
    const/4 v9, 0x3

    invoke-direct {v0, v9}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v12

    invoke-virtual {v7, v5, v12, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 629
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 631
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 632
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 633
    iget-object v13, v1, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v13

    if-lez v13, :cond_115

    iget-object v13, v1, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    .line 634
    iget-object v14, v1, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v14

    if-ne v14, v3, :cond_110

    const-string v14, " cap\u00edtulo"

    goto :goto_112

    :cond_110
    const-string v14, " cap\u00edtulos"

    :goto_112
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 635
    :cond_115
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->length()I

    move-result v13

    if-lez v13, :cond_11e

    const-string v13, "  \u00b7  "

    goto :goto_120

    :cond_11e
    const-string v13, ""

    :goto_120
    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    iget v14, v1, Lcom/folha/reader/Book;->percent:I

    if-lez v14, :cond_13e

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    iget v15, v1, Lcom/folha/reader/Book;->percent:I

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "% lido"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    goto :goto_140

    :cond_13e
    const-string v14, "Ainda n\u00e3o iniciado"

    :goto_140
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 636
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 637
    const v12, -0x637488

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 638
    const/high16 v12, 0x41480000    # 12.5f

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 639
    const/16 v12, 0xa

    invoke-direct {v0, v12}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v13

    invoke-virtual {v7, v5, v13, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 640
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 642
    iget-object v7, v1, Lcom/folha/reader/Book;->description:Ljava/lang/String;

    const/high16 v13, 0x3f800000    # 1.0f

    if-eqz v7, :cond_1a8

    iget-object v7, v1, Lcom/folha/reader/Book;->description:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1a8

    .line 643
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 644
    iget-object v14, v1, Lcom/folha/reader/Book;->description:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v7, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 645
    const v14, -0x364458

    invoke-virtual {v7, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 646
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 647
    invoke-direct {v0, v9}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v7, v8, v13}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 648
    const/16 v8, 0x9

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 649
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 650
    const/16 v8, 0xe

    invoke-direct {v0, v8}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v7, v5, v8, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 651
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 654
    :cond_1a8
    new-instance v7, Landroid/view/View;

    invoke-direct {v7, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 655
    const v8, -0xcad6e3

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackgroundColor(I)V

    .line 656
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v11, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 658
    invoke-direct {v0, v10}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v9

    const/16 v10, 0x10

    invoke-direct {v0, v10}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v11

    invoke-virtual {v8, v5, v9, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 659
    invoke-virtual {v7, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 660
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 662
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 663
    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 664
    const/16 v10, 0x10

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 666
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 667
    const-string v9, "Ler"

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 668
    const/16 v9, 0x11

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 669
    const v10, 0x7f02000c

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 670
    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setSelected(Z)V

    .line 671
    const v3, -0xe5edf5

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 672
    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 673
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v14, 0x2e

    invoke-direct {v0, v14}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v15

    invoke-direct {v11, v5, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 674
    invoke-direct {v0, v12}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v12

    invoke-virtual {v11, v5, v5, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 675
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 676
    new-instance v11, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v11, v0, v2, v1}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/folha/reader/MainActivity;Landroid/app/Dialog;Lcom/folha/reader/Book;)V

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 680
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 682
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 683
    const-string v11, "Remover"

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 684
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 685
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 686
    const v9, -0x3da4b2

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 687
    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 688
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v14}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v3, v5, v9, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 689
    new-instance v3, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v3, v0, v2, v1}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/folha/reader/MainActivity;Landroid/app/Dialog;Lcom/folha/reader/Book;)V

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 693
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 694
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 696
    invoke-virtual {v2, v4}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 697
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 698
    if-eqz v1, :cond_27d

    .line 699
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, v5}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 700
    invoke-virtual {v0}, Lcom/folha/reader/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v3, v3

    const v4, 0x3f666666    # 0.9f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    .line 701
    const/4 v4, -0x2

    invoke-virtual {v1, v3, v4}, Landroid/view/Window;->setLayout(II)V

    .line 702
    const v3, 0x3f0ccccd    # 0.55f

    invoke-virtual {v1, v3}, Landroid/view/Window;->setDimAmount(F)V

    .line 703
    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Landroid/view/Window;->addFlags(I)V

    .line 705
    :cond_27d
    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    .line 706
    return-void
.end method

.method private showBookPopup(Lcom/folha/reader/Book;)V
    .registers 13

    .line 513
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 514
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 516
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 517
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 518
    const/16 v3, 0x14

    invoke-direct {p0, v3}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v3

    const/16 v6, 0x10

    invoke-direct {p0, v6}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v2, v4, v5, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 519
    const v3, 0x7f020004

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 521
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 522
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 524
    new-instance v5, Landroid/widget/ImageView;

    invoke-direct {v5, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 525
    const v7, 0x7f020005

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 526
    const/4 v7, 0x5

    invoke-direct {p0, v7}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v7}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v7}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {p0, v7}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v5, v8, v9, v10, v7}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 527
    sget-object v7, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 528
    const/16 v7, 0x104

    invoke-direct {p0, p1, v7}, Lcom/folha/reader/MainActivity;->loadCover(Lcom/folha/reader/Book;I)Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 529
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v8, 0x5c

    invoke-direct {p0, v8}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v8

    const/16 v9, 0x84

    invoke-direct {p0, v9}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 530
    invoke-direct {p0, v6}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v7, v4, v4, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 531
    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 532
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 534
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 535
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 536
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 537
    iget-object v8, p1, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 538
    const v8, -0xc1423

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 539
    const/high16 v8, 0x41880000    # 17.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 540
    const-string v8, "serif"

    invoke-static {v8, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 541
    const/4 v1, 0x3

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 542
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 543
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 545
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 546
    iget-object v8, p1, Lcom/folha/reader/Book;->author:Ljava/lang/String;

    if-eqz v8, :cond_cd

    iget-object v8, p1, Lcom/folha/reader/Book;->author:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_ca

    goto :goto_cd

    :cond_ca
    iget-object v8, p1, Lcom/folha/reader/Book;->author:Ljava/lang/String;

    goto :goto_cf

    :cond_cd
    :goto_cd
    const-string v8, "Autor desconhecido"

    :goto_cf
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 547
    const v8, -0x305b96

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 548
    const/high16 v8, 0x41480000    # 12.5f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 549
    invoke-direct {p0, v1}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v1

    const/16 v8, 0x8

    invoke-direct {p0, v8}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v7, v4, v1, v4, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 550
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 552
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 553
    iget-object v7, p1, Lcom/folha/reader/Book;->description:Ljava/lang/String;

    if-nez v7, :cond_f9

    const-string v7, ""

    goto :goto_ff

    :cond_f9
    iget-object v7, p1, Lcom/folha/reader/Book;->description:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 554
    :goto_ff
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_107

    const-string v7, "Sem sinopse dispon\u00edvel para este livro."

    .line 555
    :cond_107
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 556
    const v7, -0x364458

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 557
    const/high16 v7, 0x41500000    # 13.0f

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 558
    const/4 v7, 0x2

    invoke-direct {p0, v7}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v8

    int-to-float v8, v8

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-virtual {v1, v8, v9}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 559
    const/4 v8, 0x7

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 560
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 561
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 562
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 563
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 565
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 566
    const-string v3, "Remover livro"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 567
    const/16 v3, 0x11

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 568
    const v3, 0x7f02000c

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 569
    const v3, -0x3da4b2

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 570
    const/high16 v3, 0x41680000    # 14.5f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 571
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 572
    const/16 v5, 0x2e

    invoke-direct {p0, v5}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v5

    const/4 v8, -0x1

    invoke-direct {v3, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 573
    invoke-direct {p0, v6}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v3, v4, v5, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 574
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 575
    new-instance v3, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0, v0, p1}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/folha/reader/MainActivity;Landroid/app/Dialog;Lcom/folha/reader/Book;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 579
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 581
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 582
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    .line 583
    if-eqz p1, :cond_1a1

    .line 584
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 585
    invoke-virtual {p0}, Lcom/folha/reader/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    const v2, 0x3f6147ae    # 0.88f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 586
    const/4 v2, -0x2

    invoke-virtual {p1, v1, v2}, Landroid/view/Window;->setLayout(II)V

    .line 587
    const v1, 0x3f0ccccd    # 0.55f

    invoke-virtual {p1, v1}, Landroid/view/Window;->setDimAmount(F)V

    .line 588
    invoke-virtual {p1, v7}, Landroid/view/Window;->addFlags(I)V

    .line 590
    :cond_1a1
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 591
    return-void
.end method

.method private showSettings()V
    .registers 10

    .line 914
    invoke-static {p0}, Lcom/folha/reader/Prefs;->load(Landroid/content/Context;)Lcom/folha/reader/Prefs;

    move-result-object v0

    .line 915
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 916
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 917
    const/4 v2, 0x1

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 918
    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x4

    invoke-direct {p0, v5}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v2

    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v3, v4, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 919
    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 921
    const-string v2, "LEITURA"

    invoke-direct {p0, v2}, Lcom/folha/reader/MainActivity;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 922
    invoke-virtual {v0}, Lcom/folha/reader/Prefs;->currentTheme()Lcom/folha/reader/Themes$Theme;

    move-result-object v2

    iget-object v2, v2, Lcom/folha/reader/Themes$Theme;->name:Ljava/lang/String;

    const-string v4, "Tema"

    invoke-direct {p0, v3, v4, v2}, Lcom/folha/reader/MainActivity;->settingRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 923
    new-instance v4, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v4, v0, v2}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/folha/reader/Prefs;Landroid/widget/TextView;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 928
    sget-object v2, Lcom/folha/reader/Prefs;->FONT_LABELS:[Ljava/lang/String;

    iget-object v4, v0, Lcom/folha/reader/Prefs;->font:Ljava/lang/String;

    invoke-direct {p0, v4}, Lcom/folha/reader/MainActivity;->fontIndex(Ljava/lang/String;)I

    move-result v4

    aget-object v2, v2, v4

    const-string v4, "Fonte"

    invoke-direct {p0, v3, v4, v2}, Lcom/folha/reader/MainActivity;->settingRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 929
    new-instance v4, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda12;

    invoke-direct {v4, p0, v0, v2}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda12;-><init>(Lcom/folha/reader/MainActivity;Lcom/folha/reader/Prefs;Landroid/widget/TextView;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 936
    iget v7, v0, Lcom/folha/reader/Prefs;->size:I

    new-instance v8, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v8, v0}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda13;-><init>(Lcom/folha/reader/Prefs;)V

    const-string v4, "Tamanho do texto"

    const/16 v5, 0xe

    const/16 v6, 0x1e

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/folha/reader/MainActivity;->sliderRow(Landroid/widget/LinearLayout;Ljava/lang/String;IIILcom/folha/reader/MainActivity$ValueSink;)V

    .line 938
    sget-object v4, Lcom/folha/reader/Prefs;->TEXTURE_NAMES:[Ljava/lang/String;

    iget v5, v0, Lcom/folha/reader/Prefs;->texture:I

    aget-object v4, v4, v5

    const-string v5, "Textura do papel"

    invoke-direct {p0, v3, v5, v4}, Lcom/folha/reader/MainActivity;->settingRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    .line 939
    new-instance v5, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {v5, v0, v4}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda14;-><init>(Lcom/folha/reader/Prefs;Landroid/widget/TextView;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 945
    const-string v4, "P\u00c1GINA"

    invoke-direct {p0, v4}, Lcom/folha/reader/MainActivity;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 946
    sget-object v4, Lcom/folha/reader/Prefs;->EFFECT_NAMES:[Ljava/lang/String;

    iget v5, v0, Lcom/folha/reader/Prefs;->pageEffect:I

    aget-object v4, v4, v5

    const-string v5, "Efeito de virada"

    invoke-direct {p0, v3, v5, v4}, Lcom/folha/reader/MainActivity;->settingRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    .line 947
    new-instance v5, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v5, v0, v4}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda15;-><init>(Lcom/folha/reader/Prefs;Landroid/widget/TextView;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 951
    iget v7, v0, Lcom/folha/reader/Prefs;->pageSpeed:I

    new-instance v8, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda16;

    invoke-direct {v8, v0}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda16;-><init>(Lcom/folha/reader/Prefs;)V

    const-string v4, "Velocidade da virada (ms)"

    const/16 v5, 0x50

    const/16 v6, 0x4b0

    invoke-direct/range {v2 .. v8}, Lcom/folha/reader/MainActivity;->sliderRow(Landroid/widget/LinearLayout;Ljava/lang/String;IIILcom/folha/reader/MainActivity$ValueSink;)V

    .line 953
    const-string v4, "VOZ"

    invoke-direct {p0, v4}, Lcom/folha/reader/MainActivity;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 954
    iget v7, v0, Lcom/folha/reader/Prefs;->ttsRate:I

    new-instance v8, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda17;

    invoke-direct {v8, v0}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda17;-><init>(Lcom/folha/reader/Prefs;)V

    const-string v4, "Velocidade da voz"

    const/16 v5, 0x32

    const/16 v6, 0xc8

    invoke-direct/range {v2 .. v8}, Lcom/folha/reader/MainActivity;->sliderRow(Landroid/widget/LinearLayout;Ljava/lang/String;IIILcom/folha/reader/MainActivity$ValueSink;)V

    .line 955
    iget v7, v0, Lcom/folha/reader/Prefs;->ttsPitch:I

    new-instance v8, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda18;

    invoke-direct {v8, v0}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda18;-><init>(Lcom/folha/reader/Prefs;)V

    const-string v4, "Entona\u00e7\u00e3o da voz"

    invoke-direct/range {v2 .. v8}, Lcom/folha/reader/MainActivity;->sliderRow(Landroid/widget/LinearLayout;Ljava/lang/String;IIILcom/folha/reader/MainActivity$ValueSink;)V

    .line 957
    const-string v4, "TELA E BIBLIOTECA"

    invoke-direct {p0, v4}, Lcom/folha/reader/MainActivity;->sectionLabel(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 958
    iget-boolean v4, v0, Lcom/folha/reader/Prefs;->keepOn:Z

    const-string v5, "Ligado"

    const-string v6, "Desligado"

    if-eqz v4, :cond_ec

    move-object v4, v5

    goto :goto_ed

    :cond_ec
    move-object v4, v6

    :goto_ed
    const-string v7, "Manter tela acesa"

    invoke-direct {p0, v3, v7, v4}, Lcom/folha/reader/MainActivity;->settingRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    .line 959
    iget-boolean v7, v0, Lcom/folha/reader/Prefs;->keepOn:Z

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setSelected(Z)V

    .line 960
    new-instance v7, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda19;

    invoke-direct {v7, v0, v4}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda19;-><init>(Lcom/folha/reader/Prefs;Landroid/widget/TextView;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 965
    sget-object v4, Lcom/folha/reader/Prefs;->SHELF_NAMES:[Ljava/lang/String;

    iget v7, v0, Lcom/folha/reader/Prefs;->shelfStyle:I

    aget-object v4, v4, v7

    const-string v7, "Modelo de estante"

    invoke-direct {p0, v3, v7, v4}, Lcom/folha/reader/MainActivity;->settingRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    .line 966
    new-instance v7, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda20;

    invoke-direct {v7, v0, v4}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda20;-><init>(Lcom/folha/reader/Prefs;Landroid/widget/TextView;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 970
    iget-boolean v4, v0, Lcom/folha/reader/Prefs;->ttsHighlight:Z

    if-eqz v4, :cond_119

    goto :goto_11a

    :cond_119
    move-object v5, v6

    :goto_11a
    const-string v4, "Destacar palavra falada"

    invoke-direct {p0, v3, v4, v5}, Lcom/folha/reader/MainActivity;->settingRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 971
    iget-boolean v4, v0, Lcom/folha/reader/Prefs;->ttsHighlight:Z

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setSelected(Z)V

    .line 972
    new-instance v4, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v4, v0, v3}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda10;-><init>(Lcom/folha/reader/Prefs;Landroid/widget/TextView;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 978
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 979
    const-string v4, "Configura\u00e7\u00f5es"

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 980
    invoke-virtual {v3, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda11;

    invoke-direct {v3, p0, v0}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda11;-><init>(Lcom/folha/reader/MainActivity;Lcom/folha/reader/Prefs;)V

    .line 981
    const-string v0, "Salvar"

    invoke-virtual {v1, v0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 985
    const-string v1, "Cancelar"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 986
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 987
    return-void
.end method

.method private sliderRow(Landroid/widget/LinearLayout;Ljava/lang/String;IIILcom/folha/reader/MainActivity$ValueSink;)V
    .registers 14

    .line 1029
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1030
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1031
    const v0, -0x152032

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1032
    const/high16 v0, 0x41700000    # 15.0f

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1033
    const/16 v0, 0x8

    invoke-direct {p0, v0}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {v3, v1, v0, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1034
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1035
    new-instance v6, Landroid/widget/SeekBar;

    invoke-direct {v6, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 1036
    sub-int/2addr p4, p3

    invoke-virtual {v6, p4}, Landroid/widget/SeekBar;->setMax(I)V

    .line 1037
    sub-int/2addr p5, p3

    invoke-static {p4, p5}, Ljava/lang/Math;->min(II)I

    move-result p4

    invoke-static {v1, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    invoke-virtual {v6, p4}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1038
    new-instance v0, Lcom/folha/reader/MainActivity$2;

    move-object v1, p0

    move-object v4, p2

    move v2, p3

    move-object v5, p6

    invoke-direct/range {v0 .. v5}, Lcom/folha/reader/MainActivity$2;-><init>(Lcom/folha/reader/MainActivity;ILandroid/widget/TextView;Ljava/lang/String;Lcom/folha/reader/MainActivity$ValueSink;)V

    invoke-virtual {v6, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 1054
    invoke-virtual {p1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1055
    return-void
.end method

.method private spineColor(Lcom/folha/reader/Book;)I
    .registers 21

    .line 317
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v0, v1, Lcom/folha/reader/MainActivity;->spineColors:Ljava/util/HashMap;

    iget-object v3, v2, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 318
    if-eqz v0, :cond_15

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    .line 319
    :cond_15
    nop

    .line 321
    const/4 v4, 0x1

    :try_start_17
    invoke-virtual {v2}, Lcom/folha/reader/Book;->coverFile()Ljava/io/File;

    move-result-object v0

    .line 322
    if-eqz v0, :cond_b4

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_b4

    .line 323
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 324
    iput-boolean v4, v5, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 325
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v5}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 326
    move v6, v4

    .line 327
    :goto_32
    iget v7, v5, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    mul-int/lit8 v8, v6, 0x2

    div-int/2addr v7, v8

    const/16 v9, 0x30

    if-lt v7, v9, :cond_3d

    move v6, v8

    goto :goto_32

    .line 328
    :cond_3d
    new-instance v5, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v5}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 329
    iput v6, v5, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 330
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v5}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 331
    if-eqz v0, :cond_b0

    .line 332
    nop

    .line 333
    nop

    .line 334
    const-wide/16 v5, 0x0

    move-wide v7, v5

    move-wide v9, v7

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_56
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    if-ge v11, v13, :cond_9a

    .line 335
    const/4 v13, 0x0

    :goto_5d
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    if-ge v13, v14, :cond_92

    .line 336
    invoke-virtual {v0, v13, v11}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v14

    .line 337
    invoke-static {v14}, Landroid/graphics/Color;->alpha(I)I

    move-result v15
    :try_end_6b
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_6b} :catch_ba

    const/16 v16, 0x0

    const/16 v3, 0x28

    if-ge v15, v3, :cond_73

    move v15, v4

    goto :goto_8b

    .line 338
    :cond_73
    :try_start_73
    invoke-static {v14}, Landroid/graphics/Color;->red(I)I

    move-result v3
    :try_end_77
    .catch Ljava/lang/Exception; {:try_start_73 .. :try_end_77} :catch_8f

    move v15, v4

    move-wide/from16 v17, v5

    int-to-long v4, v3

    add-long v5, v17, v4

    .line 339
    :try_start_7d
    invoke-static {v14}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v7, v3

    .line 340
    invoke-static {v14}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v9, v3

    .line 341
    add-int/lit8 v12, v12, 0x1

    .line 335
    :goto_8b
    add-int/lit8 v13, v13, 0x2

    move v4, v15

    goto :goto_5d

    .line 348
    :catch_8f
    move-exception v0

    move v15, v4

    goto :goto_be

    .line 334
    :cond_92
    move v15, v4

    move-wide/from16 v17, v5

    const/16 v16, 0x0

    add-int/lit8 v11, v11, 0x2

    goto :goto_56

    .line 344
    :cond_9a
    move v15, v4

    const/16 v16, 0x0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 345
    if-lez v12, :cond_b7

    int-to-long v3, v12

    div-long/2addr v5, v3

    long-to-int v0, v5

    div-long/2addr v7, v3

    long-to-int v5, v7

    div-long/2addr v9, v3

    long-to-int v3, v9

    invoke-static {v0, v5, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v0
    :try_end_ad
    .catch Ljava/lang/Exception; {:try_start_7d .. :try_end_ad} :catch_ae

    goto :goto_b9

    .line 348
    :catch_ae
    move-exception v0

    goto :goto_be

    .line 331
    :cond_b0
    move v15, v4

    const/16 v16, 0x0

    goto :goto_b7

    .line 322
    :cond_b4
    move v15, v4

    const/16 v16, 0x0

    .line 349
    :cond_b7
    :goto_b7
    move/from16 v0, v16

    :goto_b9
    goto :goto_c0

    .line 348
    :catch_ba
    move-exception v0

    move v15, v4

    const/16 v16, 0x0

    :goto_be
    move/from16 v0, v16

    .line 350
    :goto_c0
    const/4 v3, 0x3

    const/4 v4, 0x2

    if-nez v0, :cond_e4

    .line 351
    iget-object v0, v2, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    rem-int/lit16 v0, v0, 0x168

    int-to-float v0, v0

    .line 352
    new-array v3, v3, [F

    aput v0, v3, v16

    const v0, 0x3ec28f5c    # 0.38f

    aput v0, v3, v15

    const v0, 0x3ed70a3d    # 0.42f

    aput v0, v3, v4

    invoke-static {v3}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    .line 353
    goto :goto_110

    .line 354
    :cond_e4
    new-array v3, v3, [F

    .line 355
    invoke-static {v0, v3}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 356
    const v0, 0x3f1eb852    # 0.62f

    aget v5, v3, v15

    invoke-static {v0, v5}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v5, 0x3e8f5c29    # 0.28f

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    aput v0, v3, v15

    .line 357
    const/high16 v0, 0x3f000000    # 0.5f

    aget v5, v3, v4

    invoke-static {v0, v5}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v5, 0x3e851eb8    # 0.26f

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    aput v0, v3, v4

    .line 358
    invoke-static {v3}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    .line 360
    :goto_110
    iget-object v3, v1, Lcom/folha/reader/MainActivity;->spineColors:Ljava/util/HashMap;

    iget-object v2, v2, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 361
    return v0
.end method

.method private startHomeMusic()V
    .registers 5

    .line 192
    sget-object v0, Lcom/folha/reader/MainActivity;->HOME_MUSIC_FILES:[Ljava/lang/String;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    iget-object v1, p0, Lcom/folha/reader/MainActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->musicTrack:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 193
    invoke-static {}, Lcom/folha/reader/MusicPlayer;->get()Lcom/folha/reader/MusicPlayer;

    move-result-object v1

    sget-object v2, Lcom/folha/reader/MainActivity;->HOME_MUSIC_FILES:[Ljava/lang/String;

    aget-object v0, v2, v0

    iget-object v2, p0, Lcom/folha/reader/MainActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->musicVol:I

    int-to-float v2, v2

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v2, v3

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v2, v3

    invoke-virtual {v1, p0, v0, v2}, Lcom/folha/reader/MusicPlayer;->play(Landroid/content/Context;Ljava/lang/String;F)V

    .line 194
    invoke-static {}, Lcom/folha/reader/MusicPlayer;->get()Lcom/folha/reader/MusicPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/folha/reader/MusicPlayer;->isPlaying()Z

    move-result v0

    iput-boolean v0, p0, Lcom/folha/reader/MainActivity;->homeMusicPlaying:Z

    .line 195
    invoke-direct {p0}, Lcom/folha/reader/MainActivity;->updateMusicHome()V

    .line 196
    return-void
.end method

.method private startImport(Ljava/util/List;Z)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;Z)V"
        }
    .end annotation

    .line 435
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->importDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/folha/reader/MainActivity;->importDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 437
    :cond_d
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 438
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 439
    const/16 v2, 0x18

    invoke-direct {p0, v2}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x16

    invoke-direct {p0, v4}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v2

    const/16 v5, 0x12

    invoke-direct {p0, v5}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 440
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 441
    const-string v3, "Importando\u2026"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 442
    const/high16 v3, 0x41880000    # 17.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 443
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 444
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/folha/reader/MainActivity;->importLabel:Landroid/widget/TextView;

    .line 445
    iget-object v2, p0, Lcom/folha/reader/MainActivity;->importLabel:Landroid/widget/TextView;

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 446
    iget-object v2, p0, Lcom/folha/reader/MainActivity;->importLabel:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xe

    invoke-direct {p0, v4}, Lcom/folha/reader/MainActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v3, v5, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 447
    iget-object v2, p0, Lcom/folha/reader/MainActivity;->importLabel:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 448
    new-instance v2, Landroid/widget/ProgressBar;

    const/4 v3, 0x0

    const v4, 0x1010078

    invoke-direct {v2, p0, v3, v4}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 449
    invoke-virtual {v2, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 450
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 451
    iget-object v1, p0, Lcom/folha/reader/MainActivity;->importLabel:Landroid/widget/TextView;

    const-string v2, "Preparando o arquivo\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 453
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 454
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 455
    invoke-virtual {v0, v5}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 456
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/folha/reader/MainActivity;->importDialog:Landroid/app/Dialog;

    .line 457
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->importDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 459
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->exec:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0, p1, p2}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda21;-><init>(Lcom/folha/reader/MainActivity;Ljava/util/List;Z)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 493
    return-void
.end method

.method private stopHomeMusic(Z)V
    .registers 2

    .line 199
    if-eqz p1, :cond_a

    invoke-static {}, Lcom/folha/reader/MusicPlayer;->get()Lcom/folha/reader/MusicPlayer;

    move-result-object p1

    invoke-virtual {p1}, Lcom/folha/reader/MusicPlayer;->release()V

    goto :goto_11

    .line 200
    :cond_a
    invoke-static {}, Lcom/folha/reader/MusicPlayer;->get()Lcom/folha/reader/MusicPlayer;

    move-result-object p1

    invoke-virtual {p1}, Lcom/folha/reader/MusicPlayer;->pause()V

    .line 201
    :goto_11
    invoke-static {}, Lcom/folha/reader/MusicPlayer;->get()Lcom/folha/reader/MusicPlayer;

    move-result-object p1

    invoke-virtual {p1}, Lcom/folha/reader/MusicPlayer;->isPlaying()Z

    move-result p1

    iput-boolean p1, p0, Lcom/folha/reader/MainActivity;->homeMusicPlaying:Z

    .line 202
    invoke-direct {p0}, Lcom/folha/reader/MainActivity;->updateMusicHome()V

    .line 203
    return-void
.end method

.method private syncHomeMusic()V
    .registers 4

    .line 168
    const-string v0, "folha"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/folha/reader/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "musicOn"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 169
    iget-object v2, p0, Lcom/folha/reader/MainActivity;->prefs:Lcom/folha/reader/Prefs;

    iput-boolean v0, v2, Lcom/folha/reader/Prefs;->musicOn:Z

    .line 170
    if-eqz v0, :cond_17

    invoke-direct {p0}, Lcom/folha/reader/MainActivity;->startHomeMusic()V

    goto :goto_1c

    .line 172
    :cond_17
    iput-boolean v1, p0, Lcom/folha/reader/MainActivity;->homeMusicPlaying:Z

    .line 173
    invoke-direct {p0, v1}, Lcom/folha/reader/MainActivity;->stopHomeMusic(Z)V

    .line 175
    :goto_1c
    invoke-direct {p0}, Lcom/folha/reader/MainActivity;->updateMusicHome()V

    .line 176
    return-void
.end method

.method private toggleHomeMusic()V
    .registers 3

    .line 179
    iget-boolean v0, p0, Lcom/folha/reader/MainActivity;->homeMusicPlaying:Z

    if-eqz v0, :cond_f

    .line 180
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/folha/reader/MainActivity;->homeMusicPlaying:Z

    .line 181
    iget-object v1, p0, Lcom/folha/reader/MainActivity;->prefs:Lcom/folha/reader/Prefs;

    iput-boolean v0, v1, Lcom/folha/reader/Prefs;->musicOn:Z

    .line 182
    invoke-direct {p0, v0}, Lcom/folha/reader/MainActivity;->stopHomeMusic(Z)V

    goto :goto_17

    .line 184
    :cond_f
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->prefs:Lcom/folha/reader/Prefs;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/folha/reader/Prefs;->musicOn:Z

    .line 185
    invoke-direct {p0}, Lcom/folha/reader/MainActivity;->startHomeMusic()V

    .line 187
    :goto_17
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {v0, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 188
    invoke-direct {p0}, Lcom/folha/reader/MainActivity;->updateMusicHome()V

    .line 189
    return-void
.end method

.method private updateMusicHome()V
    .registers 3

    .line 206
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->musicHome:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 207
    :cond_5
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->musicHome:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/folha/reader/MainActivity;->homeMusicPlaying:Z

    if-eqz v1, :cond_e

    const-string v1, "\u2016"

    goto :goto_10

    :cond_e
    const-string v1, "\u25b6"

    :goto_10
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 208
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->musicHome:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/folha/reader/MainActivity;->homeMusicPlaying:Z

    if-eqz v1, :cond_1d

    const v1, -0x660c1423

    goto :goto_20

    :cond_1d
    const v1, -0x661d57a4

    :goto_20
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 209
    return-void
.end method

.method private updateViewMode()V
    .registers 7

    .line 242
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->list:Landroid/widget/ListView;

    iget v1, p0, Lcom/folha/reader/MainActivity;->viewMode:I

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-nez v1, :cond_b

    move v1, v3

    goto :goto_c

    :cond_b
    move v1, v2

    :goto_c
    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setVisibility(I)V

    .line 243
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->grid:Landroid/widget/GridView;

    iget v1, p0, Lcom/folha/reader/MainActivity;->viewMode:I

    const/4 v4, 0x1

    if-ne v1, v4, :cond_18

    move v1, v3

    goto :goto_19

    :cond_18
    move v1, v2

    :goto_19
    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setVisibility(I)V

    .line 244
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->carousel:Lcom/folha/reader/CarouselView;

    iget v1, p0, Lcom/folha/reader/MainActivity;->viewMode:I

    const/4 v5, 0x2

    if-ne v1, v5, :cond_25

    move v1, v3

    goto :goto_26

    :cond_25
    move v1, v2

    :goto_26
    invoke-virtual {v0, v1}, Lcom/folha/reader/CarouselView;->setVisibility(I)V

    .line 245
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->musicHome:Landroid/widget/TextView;

    if-eqz v0, :cond_39

    iget-object v0, p0, Lcom/folha/reader/MainActivity;->musicHome:Landroid/widget/TextView;

    iget v1, p0, Lcom/folha/reader/MainActivity;->viewMode:I

    if-ne v1, v5, :cond_35

    move v1, v3

    goto :goto_36

    :cond_35
    move v1, v2

    :goto_36
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 246
    :cond_39
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->shelfWrap:Landroid/view/View;

    iget v1, p0, Lcom/folha/reader/MainActivity;->viewMode:I

    const/4 v5, 0x3

    if-ne v1, v5, :cond_42

    move v1, v3

    goto :goto_43

    :cond_42
    move v1, v2

    :goto_43
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 247
    const v0, 0x7f03000d

    invoke-virtual {p0, v0}, Lcom/folha/reader/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 248
    iget v1, p0, Lcom/folha/reader/MainActivity;->viewMode:I

    if-ne v1, v4, :cond_56

    const-string v1, "Grade"

    goto :goto_58

    :cond_56
    const-string v1, "Carrossel"

    :goto_58
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 249
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->adapter:Lcom/folha/reader/MainActivity$BookAdapter;

    iget v1, p0, Lcom/folha/reader/MainActivity;->viewMode:I

    if-ne v1, v4, :cond_62

    goto :goto_63

    :cond_62
    move v4, v3

    :goto_63
    invoke-virtual {v0, v4}, Lcom/folha/reader/MainActivity$BookAdapter;->setMode(I)V

    .line 250
    iget v0, p0, Lcom/folha/reader/MainActivity;->viewMode:I

    if-ne v0, v5, :cond_6d

    invoke-direct {p0}, Lcom/folha/reader/MainActivity;->buildShelf()V

    .line 251
    :cond_6d
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->carousel:Lcom/folha/reader/CarouselView;

    invoke-static {p0}, Lcom/folha/reader/Prefs;->load(Landroid/content/Context;)Lcom/folha/reader/Prefs;

    move-result-object v1

    iget v1, v1, Lcom/folha/reader/Prefs;->shelfStyle:I

    invoke-virtual {v0, v1}, Lcom/folha/reader/CarouselView;->setShelfStyle(I)V

    .line 252
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->empty:Landroid/view/View;

    iget-object v1, p0, Lcom/folha/reader/MainActivity;->books:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_83

    move v2, v3

    :cond_83
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 253
    return-void
.end method


# virtual methods
.method synthetic lambda$buildShelf$7$com-folha-reader-MainActivity(Lcom/folha/reader/Book;Landroid/view/View;)V
    .registers 3

    .line 279
    invoke-direct {p0, p1, p2}, Lcom/folha/reader/MainActivity;->openBookAnimated(Lcom/folha/reader/Book;Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$buildShelf$8$com-folha-reader-MainActivity(Lcom/folha/reader/Book;Landroid/view/View;)Z
    .registers 3

    .line 281
    invoke-direct {p0, p1}, Lcom/folha/reader/MainActivity;->confirmRemove(Lcom/folha/reader/Book;)V

    .line 282
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$confirmRemove$16$com-folha-reader-MainActivity(Lcom/folha/reader/Book;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 719
    invoke-static {p1}, Lcom/folha/reader/Library;->delete(Lcom/folha/reader/Book;)V

    .line 720
    invoke-direct {p0}, Lcom/folha/reader/MainActivity;->reload()V

    .line 721
    return-void
.end method

.method synthetic lambda$loadMissingSynopses$6$com-folha-reader-MainActivity(Lcom/folha/reader/Book;)V
    .registers 5

    .line 226
    const-string v0, ""

    .line 228
    :try_start_2
    new-instance v1, Lcom/folha/reader/Epub;

    invoke-virtual {p1}, Lcom/folha/reader/Book;->epubFile()Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/folha/reader/Epub;-><init>(Ljava/io/File;)V

    .line 229
    invoke-virtual {v1}, Lcom/folha/reader/Epub;->parse()V

    .line 230
    iget-object v2, v1, Lcom/folha/reader/Epub;->description:Ljava/lang/String;

    if-eqz v2, :cond_14

    iget-object v0, v1, Lcom/folha/reader/Epub;->description:Ljava/lang/String;
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_14} :catch_15

    .line 232
    :cond_14
    goto :goto_16

    .line 231
    :catch_15
    move-exception v1

    .line 233
    :goto_16
    iput-object v0, p1, Lcom/folha/reader/Book;->description:Ljava/lang/String;

    .line 234
    invoke-virtual {p1}, Lcom/folha/reader/Book;->save()V

    .line 235
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->descQueue:Ljava/util/HashSet;

    iget-object p1, p1, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 236
    iget-object p1, p0, Lcom/folha/reader/MainActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/folha/reader/MainActivity;->carousel:Lcom/folha/reader/CarouselView;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/folha/reader/CarouselView;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 237
    return-void
.end method

.method synthetic lambda$onCreate$0$com-folha-reader-MainActivity(Landroid/view/View;)V
    .registers 2

    .line 83
    invoke-direct {p0}, Lcom/folha/reader/MainActivity;->toggleHomeMusic()V

    return-void
.end method

.method synthetic lambda$onCreate$1$com-folha-reader-MainActivity(Landroid/view/View;)V
    .registers 4

    .line 110
    iget p1, p0, Lcom/folha/reader/MainActivity;->viewMode:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_6

    const/4 v0, 0x1

    :cond_6
    iput v0, p0, Lcom/folha/reader/MainActivity;->viewMode:I

    .line 111
    const-string p1, "folha"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/folha/reader/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "libraryView"

    iget v1, p0, Lcom/folha/reader/MainActivity;->viewMode:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 112
    invoke-direct {p0}, Lcom/folha/reader/MainActivity;->updateViewMode()V

    .line 113
    return-void
.end method

.method synthetic lambda$onCreate$2$com-folha-reader-MainActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6

    .line 115
    iget-object p1, p0, Lcom/folha/reader/MainActivity;->books:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/folha/reader/Book;

    const p3, 0x7f030010

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/folha/reader/MainActivity;->openBookAnimated(Lcom/folha/reader/Book;Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$onCreate$3$com-folha-reader-MainActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .registers 6

    .line 117
    iget-object p1, p0, Lcom/folha/reader/MainActivity;->books:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/folha/reader/Book;

    invoke-direct {p0, p1}, Lcom/folha/reader/MainActivity;->confirmRemove(Lcom/folha/reader/Book;)V

    .line 118
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$onCreate$4$com-folha-reader-MainActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6

    .line 120
    iget-object p1, p0, Lcom/folha/reader/MainActivity;->books:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/folha/reader/Book;

    invoke-direct {p0, p1}, Lcom/folha/reader/MainActivity;->showBookInfo(Lcom/folha/reader/Book;)V

    return-void
.end method

.method synthetic lambda$onCreate$5$com-folha-reader-MainActivity(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .registers 6

    .line 122
    iget-object p1, p0, Lcom/folha/reader/MainActivity;->books:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/folha/reader/Book;

    invoke-direct {p0, p1}, Lcom/folha/reader/MainActivity;->showBookPopup(Lcom/folha/reader/Book;)V

    .line 123
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$openBookAnimated$9$com-folha-reader-MainActivity(Landroid/view/ViewGroup;Landroid/widget/ImageView;Lcom/folha/reader/Book;)V
    .registers 4

    .line 394
    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 395
    invoke-direct {p0, p3}, Lcom/folha/reader/MainActivity;->openBook(Lcom/folha/reader/Book;)V

    .line 396
    return-void
.end method

.method synthetic lambda$showBookInfo$14$com-folha-reader-MainActivity(Landroid/app/Dialog;Lcom/folha/reader/Book;Landroid/view/View;)V
    .registers 4

    .line 677
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 678
    invoke-direct {p0, p2}, Lcom/folha/reader/MainActivity;->openBook(Lcom/folha/reader/Book;)V

    .line 679
    return-void
.end method

.method synthetic lambda$showBookInfo$15$com-folha-reader-MainActivity(Landroid/app/Dialog;Lcom/folha/reader/Book;Landroid/view/View;)V
    .registers 4

    .line 690
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 691
    invoke-direct {p0, p2}, Lcom/folha/reader/MainActivity;->confirmRemove(Lcom/folha/reader/Book;)V

    .line 692
    return-void
.end method

.method synthetic lambda$showBookPopup$13$com-folha-reader-MainActivity(Landroid/app/Dialog;Lcom/folha/reader/Book;Landroid/view/View;)V
    .registers 4

    .line 576
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 577
    invoke-direct {p0, p2}, Lcom/folha/reader/MainActivity;->confirmRemove(Lcom/folha/reader/Book;)V

    .line 578
    return-void
.end method

.method synthetic lambda$showSettings$18$com-folha-reader-MainActivity(Lcom/folha/reader/Prefs;Landroid/widget/TextView;Landroid/view/View;)V
    .registers 5

    .line 930
    iget-object p3, p1, Lcom/folha/reader/Prefs;->font:Ljava/lang/String;

    invoke-direct {p0, p3}, Lcom/folha/reader/MainActivity;->fontIndex(Ljava/lang/String;)I

    move-result p3

    .line 931
    const/16 v0, 0x8

    if-lt p3, v0, :cond_c

    const/4 p3, 0x0

    goto :goto_f

    :cond_c
    add-int/lit8 p3, p3, 0x1

    rem-int/2addr p3, v0

    .line 932
    :goto_f
    sget-object v0, Lcom/folha/reader/Prefs;->FONT_KEYS:[Ljava/lang/String;

    aget-object v0, v0, p3

    iput-object v0, p1, Lcom/folha/reader/Prefs;->font:Ljava/lang/String;

    .line 933
    sget-object p1, Lcom/folha/reader/Prefs;->FONT_LABELS:[Ljava/lang/String;

    aget-object p1, p1, p3

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 934
    return-void
.end method

.method synthetic lambda$showSettings$28$com-folha-reader-MainActivity(Lcom/folha/reader/Prefs;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 982
    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 983
    invoke-direct {p0}, Lcom/folha/reader/MainActivity;->updateViewMode()V

    .line 984
    return-void
.end method

.method synthetic lambda$startImport$10$com-folha-reader-MainActivity(ILjava/util/List;)V
    .registers 6

    .line 467
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->importLabel:Landroid/widget/TextView;

    if-eqz v0, :cond_3b

    .line 468
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->importLabel:Landroid/widget/TextView;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_36

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Abrindo "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " de "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u2026"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_38

    :cond_36
    const-string p1, "Finalizando\u2026"

    :goto_38
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 470
    :cond_3b
    return-void
.end method

.method synthetic lambda$startImport$11$com-folha-reader-MainActivity(ILjava/util/List;ZLcom/folha/reader/Book;)V
    .registers 7

    .line 482
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->importDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/folha/reader/MainActivity;->importDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/folha/reader/MainActivity;->importDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 483
    :cond_11
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/folha/reader/MainActivity;->importDialog:Landroid/app/Dialog;

    .line 484
    invoke-direct {p0}, Lcom/folha/reader/MainActivity;->reload()V

    .line 485
    const/4 v0, 0x1

    if-nez p1, :cond_32

    .line 486
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_23

    const-string p1, "N\u00e3o foi poss\u00edvel importar"

    goto :goto_2a

    :cond_23
    const/4 p1, 0x0

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    :goto_2a
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_60

    .line 487
    :cond_32
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_60

    .line 488
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " livro(s) importado(s), "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " falhou"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 490
    :cond_60
    :goto_60
    if-eqz p3, :cond_67

    if-eqz p4, :cond_67

    invoke-direct {p0, p4}, Lcom/folha/reader/MainActivity;->openBook(Lcom/folha/reader/Book;)V

    .line 491
    :cond_67
    return-void
.end method

.method synthetic lambda$startImport$12$com-folha-reader-MainActivity(Ljava/util/List;Z)V
    .registers 10

    .line 460
    nop

    .line 461
    nop

    .line 462
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 463
    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v5, v0

    move v2, v1

    :goto_b
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_40

    .line 464
    nop

    .line 465
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 466
    iget-object v4, p0, Lcom/folha/reader/MainActivity;->ui:Landroid/os/Handler;

    new-instance v6, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda29;

    invoke-direct {v6, p0, v1, p1}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda29;-><init>(Lcom/folha/reader/MainActivity;ILjava/util/List;)V

    invoke-virtual {v4, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 472
    :try_start_22
    invoke-static {p0, v0}, Lcom/folha/reader/Library;->importUri(Landroid/content/Context;Landroid/net/Uri;)Lcom/folha/reader/Book;

    move-result-object v0
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_26} :catch_2c

    .line 473
    if-nez v5, :cond_29

    move-object v5, v0

    .line 474
    :cond_29
    add-int/lit8 v2, v2, 0x1

    .line 477
    goto :goto_3d

    .line 475
    :catch_2c
    move-exception v0

    .line 476
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_36

    const-string v0, "arquivo inv\u00e1lido"

    goto :goto_3a

    :cond_36
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_3a
    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 463
    :goto_3d
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 479
    :cond_40
    nop

    .line 480
    nop

    .line 481
    iget-object p1, p0, Lcom/folha/reader/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda30;

    move-object v1, p0

    move v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda30;-><init>(Lcom/folha/reader/MainActivity;ILjava/util/List;ZLcom/folha/reader/Book;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 492
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 6

    .line 420
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 421
    const/16 v0, 0xb

    if-ne p1, v0, :cond_53

    const/4 p1, -0x1

    if-ne p2, p1, :cond_53

    if-eqz p3, :cond_53

    .line 422
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 423
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object p2

    const/4 v0, 0x0

    if-eqz p2, :cond_35

    .line 424
    move p2, v0

    :goto_19
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ClipData;->getItemCount()I

    move-result v1

    if-ge p2, v1, :cond_42

    .line 425
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 424
    add-int/lit8 p2, p2, 0x1

    goto :goto_19

    .line 427
    :cond_35
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_42

    .line 428
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 430
    :cond_42
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_53

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    const/4 p3, 0x1

    if-ne p2, p3, :cond_50

    move v0, p3

    :cond_50
    invoke-direct {p0, p1, v0}, Lcom/folha/reader/MainActivity;->startImport(Ljava/util/List;Z)V

    .line 432
    :cond_53
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 78
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 79
    const/high16 p1, 0x7f040000

    invoke-virtual {p0, p1}, Lcom/folha/reader/MainActivity;->setContentView(I)V

    .line 80
    invoke-static {p0}, Lcom/folha/reader/Library;->init(Landroid/content/Context;)V

    .line 81
    invoke-static {p0}, Lcom/folha/reader/Prefs;->load(Landroid/content/Context;)Lcom/folha/reader/Prefs;

    move-result-object p1

    iput-object p1, p0, Lcom/folha/reader/MainActivity;->prefs:Lcom/folha/reader/Prefs;

    .line 82
    const p1, 0x7f03001b

    invoke-virtual {p0, p1}, Lcom/folha/reader/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/folha/reader/MainActivity;->musicHome:Landroid/widget/TextView;

    .line 83
    iget-object p1, p0, Lcom/folha/reader/MainActivity;->musicHome:Landroid/widget/TextView;

    if-eqz p1, :cond_2a

    iget-object p1, p0, Lcom/folha/reader/MainActivity;->musicHome:Landroid/widget/TextView;

    new-instance v0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda22;-><init>(Lcom/folha/reader/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 85
    :cond_2a
    const-string p1, "folha"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/folha/reader/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "libraryView"

    const/4 v2, 0x2

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/folha/reader/MainActivity;->viewMode:I

    .line 86
    iget p1, p0, Lcom/folha/reader/MainActivity;->viewMode:I

    const/4 v1, 0x1

    if-eq p1, v1, :cond_45

    iget p1, p0, Lcom/folha/reader/MainActivity;->viewMode:I

    if-eq p1, v2, :cond_45

    iput v2, p0, Lcom/folha/reader/MainActivity;->viewMode:I

    .line 87
    :cond_45
    const p1, 0x7f03001a

    invoke-virtual {p0, p1}, Lcom/folha/reader/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/folha/reader/MainActivity;->list:Landroid/widget/ListView;

    .line 88
    const p1, 0x7f030019

    invoke-virtual {p0, p1}, Lcom/folha/reader/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/GridView;

    iput-object p1, p0, Lcom/folha/reader/MainActivity;->grid:Landroid/widget/GridView;

    .line 89
    const p1, 0x7f03000e

    invoke-virtual {p0, p1}, Lcom/folha/reader/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/folha/reader/CarouselView;

    iput-object p1, p0, Lcom/folha/reader/MainActivity;->carousel:Lcom/folha/reader/CarouselView;

    .line 90
    iget-object p1, p0, Lcom/folha/reader/MainActivity;->carousel:Lcom/folha/reader/CarouselView;

    new-instance v1, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda23;-><init>(Lcom/folha/reader/MainActivity;)V

    invoke-virtual {p1, v1}, Lcom/folha/reader/CarouselView;->setListener(Lcom/folha/reader/CarouselView$Listener;)V

    .line 91
    const p1, 0x7f03003a

    invoke-virtual {p0, p1}, Lcom/folha/reader/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/folha/reader/MainActivity;->shelfWrap:Landroid/view/View;

    .line 92
    const p1, 0x7f030039

    invoke-virtual {p0, p1}, Lcom/folha/reader/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/folha/reader/MainActivity;->shelfRow:Landroid/widget/LinearLayout;

    .line 93
    const p1, 0x7f030013

    invoke-virtual {p0, p1}, Lcom/folha/reader/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/folha/reader/MainActivity;->empty:Landroid/view/View;

    .line 94
    new-instance p1, Lcom/folha/reader/MainActivity$BookAdapter;

    const/4 v1, 0x0

    invoke-direct {p1, p0, v1}, Lcom/folha/reader/MainActivity$BookAdapter;-><init>(Lcom/folha/reader/MainActivity;Lcom/folha/reader/MainActivity$1;)V

    iput-object p1, p0, Lcom/folha/reader/MainActivity;->adapter:Lcom/folha/reader/MainActivity$BookAdapter;

    .line 95
    iget-object p1, p0, Lcom/folha/reader/MainActivity;->list:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/folha/reader/MainActivity;->adapter:Lcom/folha/reader/MainActivity$BookAdapter;

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 96
    iget-object p1, p0, Lcom/folha/reader/MainActivity;->grid:Landroid/widget/GridView;

    iget-object v1, p0, Lcom/folha/reader/MainActivity;->adapter:Lcom/folha/reader/MainActivity$BookAdapter;

    invoke-virtual {p1, v1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 97
    iget-object p1, p0, Lcom/folha/reader/MainActivity;->grid:Landroid/widget/GridView;

    invoke-virtual {p1, v0}, Landroid/widget/GridView;->setClipChildren(Z)V

    .line 98
    invoke-direct {p0}, Lcom/folha/reader/MainActivity;->updateViewMode()V

    .line 100
    new-instance p1, Lcom/folha/reader/MainActivity$1;

    invoke-direct {p1, p0}, Lcom/folha/reader/MainActivity$1;-><init>(Lcom/folha/reader/MainActivity;)V

    .line 106
    const v0, 0x7f030003

    invoke-virtual {p0, v0}, Lcom/folha/reader/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 107
    const v0, 0x7f030004

    invoke-virtual {p0, v0}, Lcom/folha/reader/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 109
    const p1, 0x7f03000d

    invoke-virtual {p0, p1}, Lcom/folha/reader/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda24;

    invoke-direct {v0, p0}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda24;-><init>(Lcom/folha/reader/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    iget-object p1, p0, Lcom/folha/reader/MainActivity;->list:Landroid/widget/ListView;

    new-instance v0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda25;

    invoke-direct {v0, p0}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda25;-><init>(Lcom/folha/reader/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 116
    iget-object p1, p0, Lcom/folha/reader/MainActivity;->list:Landroid/widget/ListView;

    new-instance v0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda26;

    invoke-direct {v0, p0}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda26;-><init>(Lcom/folha/reader/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 120
    iget-object p1, p0, Lcom/folha/reader/MainActivity;->grid:Landroid/widget/GridView;

    new-instance v0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda27;

    invoke-direct {v0, p0}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda27;-><init>(Lcom/folha/reader/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 121
    iget-object p1, p0, Lcom/folha/reader/MainActivity;->grid:Landroid/widget/GridView;

    new-instance v0, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda28;

    invoke-direct {v0, p0}, Lcom/folha/reader/MainActivity$$ExternalSyntheticLambda28;-><init>(Lcom/folha/reader/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/GridView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 126
    invoke-virtual {p0}, Lcom/folha/reader/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/folha/reader/MainActivity;->handleIntent(Landroid/content/Intent;)V

    .line 127
    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 162
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 163
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/folha/reader/MainActivity;->stopHomeMusic(Z)V

    .line 164
    iget-object v0, p0, Lcom/folha/reader/MainActivity;->exec:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 165
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 3

    .line 131
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 132
    invoke-virtual {p0, p1}, Lcom/folha/reader/MainActivity;->setIntent(Landroid/content/Intent;)V

    .line 133
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/folha/reader/MainActivity;->handledViewIntent:Z

    .line 134
    invoke-direct {p0, p1}, Lcom/folha/reader/MainActivity;->handleIntent(Landroid/content/Intent;)V

    .line 135
    return-void
.end method

.method protected onPause()V
    .registers 2

    .line 156
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 157
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/folha/reader/MainActivity;->stopHomeMusic(Z)V

    .line 158
    return-void
.end method

.method protected onResume()V
    .registers 1

    .line 149
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 150
    invoke-direct {p0}, Lcom/folha/reader/MainActivity;->reload()V

    .line 151
    invoke-direct {p0}, Lcom/folha/reader/MainActivity;->syncHomeMusic()V

    .line 152
    return-void
.end method
