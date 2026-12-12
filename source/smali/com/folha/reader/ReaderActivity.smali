.class public Lcom/folha/reader/ReaderActivity;
.super Landroid/app/Activity;
.source "ReaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/folha/reader/ReaderActivity$Bridge;,
        Lcom/folha/reader/ReaderActivity$IntSetter;,
        Lcom/folha/reader/ReaderActivity$GradientPicker;
    }
.end annotation


# static fields
.field private static final LANG_CODES_3:[Ljava/lang/String;

.field private static final MUSIC_FILES:[Ljava/lang/String;

.field private static final MUSIC_NAMES:[Ljava/lang/String;

.field private static final REQ_FONT:I = 0x15

.field private static final TAG:Ljava/lang/String; = "Folha"

.field private static final TEXT_COLORS:[I

.field private static final TEXT_COLOR_NAMES:[Ljava/lang/String;

.field private static final TTS_CHUNK_MAX:I = 0xf0


# instance fields
.field private activeTab:I

.field private applyRunnable:Ljava/lang/Runnable;

.field private barTitle:Landroid/widget/TextView;

.field private barsVisible:Z

.field private batteryLevel:I

.field private batteryRx:Landroid/content/BroadcastReceiver;

.field private book:Lcom/folha/reader/Book;

.field private bottombar:Landroid/widget/LinearLayout;

.field private chapter:I

.field private chapterLabel:Landroid/widget/TextView;

.field private chapterLeftText:Ljava/lang/String;

.field private chapterOpenedAt:J

.field private css:Ljava/lang/String;

.field private currentFile:Ljava/io/File;

.field private dragStartY:F

.field private draggingPanel:Z

.field private final effectButtons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private effectVal:Landroid/widget/TextView;

.field private effectsRow:Landroid/widget/LinearLayout;

.field private estimateTick:Ljava/lang/Runnable;

.field private floatMusic:Landroid/widget/TextView;

.field private floatTts:Landroid/widget/TextView;

.field private final fontButtons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private fontVal:Landroid/widget/TextView;

.field private fontsRow:Landroid/widget/LinearLayout;

.field private gestureHint:Landroid/widget/TextView;

.field private hintHide:Ljava/lang/Runnable;

.field private hud:Landroid/widget/TextView;

.field private interacted:Z

.field private js:Ljava/lang/String;

.field private lastMenuAt:J

.field private lastTtsLen:I

.field private lastTtsText:Ljava/lang/String;

.field private musicPlaying:Z

.field private page:I

.field private pageLabel:Landroid/widget/TextView;

.field private pages:I

.field private panel:Landroid/widget/LinearLayout;

.field private panelContent:Landroid/widget/LinearLayout;

.field private panelOpen:Z

.field private pendingRatio:F

.field private percentLabel:Landroid/widget/TextView;

.field private prefs:Lcom/folha/reader/Prefs;

.field private ratio:F

.field private sBright:Landroid/widget/SeekBar;

.field private sIndent:Landroid/widget/SeekBar;

.field private sLetter:Landroid/widget/SeekBar;

.field private sLine:Landroid/widget/SeekBar;

.field private sMargin:Landroid/widget/SeekBar;

.field private sMusicVol:Landroid/widget/SeekBar;

.field private sPara:Landroid/widget/SeekBar;

.field private sSize:Landroid/widget/SeekBar;

.field private sTex:Landroid/widget/SeekBar;

.field private sTtsRate:Landroid/widget/SeekBar;

.field private sTurn:Landroid/widget/SeekBar;

.field private scrim:Landroid/view/View;

.field private seek:Landroid/widget/SeekBar;

.field private seeking:Z

.field private tAlign:Landroid/widget/TextView;

.field private tHyphen:Landroid/widget/TextView;

.field private tKeep:Landroid/widget/TextView;

.field private tMusicName:Landroid/widget/TextView;

.field private tMusicPlay:Landroid/widget/TextView;

.field private tScroll:Landroid/widget/TextView;

.field private tTwo:Landroid/widget/TextView;

.field private final tabChips:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private tabStarts:[I

.field private final textColorButtons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private textColorVal:Landroid/widget/TextView;

.field private textColorsRow:Landroid/widget/LinearLayout;

.field private final textureButtons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private textureVal:Landroid/widget/TextView;

.field private texturesRow:Landroid/widget/LinearLayout;

.field private final themeButtons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private themeVal:Landroid/widget/TextView;

.field private themesRow:Landroid/widget/LinearLayout;

.field private topbar:Landroid/widget/LinearLayout;

.field private touchMoved:Z

.field private touchT:J

.field private touchX:F

.field private touchY:F

.field private tts:Landroid/speech/tts/TextToSpeech;

.field private ttsActive:Z

.field private ttsAdvanceTries:I

.field private ttsAdvancingChapter:Z

.field private ttsAttempts:I

.field private ttsAwaiting:Z

.field private final ttsChunkBase:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final ttsChunkOffsets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final ttsChunks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private ttsCurrentId:Ljava/lang/String;

.field private ttsDoneCount:I

.field private ttsEngineVal:Landroid/widget/TextView;

.field private ttsLastChunkId:Ljava/lang/String;

.field private ttsPrevPage:I

.field private ttsRangeSeen:Z

.field private ttsReady:Z

.field private ttsRow:Landroid/widget/TextView;

.field private ttsSeek:I

.field private ttsSpeakEpoch:I

.field private ttsSpeakScheduled:Z

.field private ttsToken:I

.field private ttsUtter:I

.field private ttsVoiceVal:Landroid/widget/TextView;

.field private ttsWake:Landroid/os/PowerManager$WakeLock;

.field private ttsWantSpeak:Z

.field private ttsWordIdx:I

.field private ttsWordTask:Ljava/lang/Runnable;

.field private ttsWords:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation
.end field

.field private final ui:Landroid/os/Handler;

.field private vBright:Landroid/widget/TextView;

.field private vIndent:Landroid/widget/TextView;

.field private vLetter:Landroid/widget/TextView;

.field private vLine:Landroid/widget/TextView;

.field private vMargin:Landroid/widget/TextView;

.field private vMusicVol:Landroid/widget/TextView;

.field private vPara:Landroid/widget/TextView;

.field private vSize:Landroid/widget/TextView;

.field private vTex:Landroid/widget/TextView;

.field private vTtsRate:Landroid/widget/TextView;

.field private vTurn:Landroid/widget/TextView;

.field private web:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .registers 41

    .line 93
    const-string v0, "Jardim"

    const-string v1, "Chuva"

    const-string v2, "Serena"

    const-string v3, "Noturno"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/folha/reader/ReaderActivity;->MUSIC_NAMES:[Ljava/lang/String;

    .line 94
    const-string v0, "garden.wav"

    const-string v1, "rain.wav"

    const-string v2, "calm.wav"

    const-string v3, "night.wav"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/folha/reader/ReaderActivity;->MUSIC_FILES:[Ljava/lang/String;

    .line 97
    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_92

    sput-object v0, Lcom/folha/reader/ReaderActivity;->TEXT_COLORS:[I

    .line 101
    const-string v7, "Ocre"

    const-string v8, "Roxo"

    const-string v1, "Padr\u00e3o"

    const-string v2, "Preto"

    const-string v3, "Branco"

    const-string v4, "Vinho"

    const-string v5, "Azul"

    const-string v6, "Verde"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/folha/reader/ReaderActivity;->TEXT_COLOR_NAMES:[Ljava/lang/String;

    .line 2071
    const-string v39, "swe"

    const-string v40, "sv"

    const-string v1, "por"

    const-string v2, "pt"

    const-string v3, "eng"

    const-string v4, "en"

    const-string v5, "spa"

    const-string v6, "es"

    const-string v7, "fra"

    const-string v8, "fr"

    const-string v9, "fre"

    const-string v10, "fr"

    const-string v11, "deu"

    const-string v12, "de"

    const-string v13, "ger"

    const-string v14, "de"

    const-string v15, "ita"

    const-string v16, "it"

    const-string v17, "nld"

    const-string v18, "nl"

    const-string v19, "dut"

    const-string v20, "nl"

    const-string v21, "jpn"

    const-string v22, "ja"

    const-string v23, "zho"

    const-string v24, "zh"

    const-string v25, "chi"

    const-string v26, "zh"

    const-string v27, "rus"

    const-string v28, "ru"

    const-string v29, "kor"

    const-string v30, "ko"

    const-string v31, "ara"

    const-string v32, "ar"

    const-string v33, "hin"

    const-string v34, "hi"

    const-string v35, "tur"

    const-string v36, "tr"

    const-string v37, "pol"

    const-string v38, "pl"

    filled-new-array/range {v1 .. v40}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/folha/reader/ReaderActivity;->LANG_CODES_3:[Ljava/lang/String;

    return-void

    :array_92
    .array-data 4
        0x0
        -0xe5e8ec
        -0xa101c
        -0x85e0e1
        -0xe0c5a1
        -0xd9afc6
        -0x75a600
        -0x94d2a2
    .end array-data
.end method

.method public constructor <init>()V
    .registers 4

    .line 64
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->tabChips:Ljava/util/List;

    .line 88
    const/4 v0, -0x1

    iput v0, p0, Lcom/folha/reader/ReaderActivity;->batteryLevel:I

    .line 89
    const-string v0, ""

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->chapterLeftText:Ljava/lang/String;

    .line 90
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/folha/reader/ReaderActivity;->chapterOpenedAt:J

    .line 95
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/folha/reader/ReaderActivity;->themeButtons:Ljava/util/List;

    .line 96
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/folha/reader/ReaderActivity;->textColorButtons:Ljava/util/List;

    .line 104
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/folha/reader/ReaderActivity;->fontButtons:Ljava/util/List;

    .line 105
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/folha/reader/ReaderActivity;->textureButtons:Ljava/util/List;

    .line 106
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/folha/reader/ReaderActivity;->effectButtons:Ljava/util/List;

    .line 109
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->ttsReady:Z

    iput-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    iput-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->ttsAwaiting:Z

    .line 110
    iput-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->ttsWantSpeak:Z

    iput-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->ttsAdvancingChapter:Z

    iput-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->ttsSpeakScheduled:Z

    .line 111
    iput v1, p0, Lcom/folha/reader/ReaderActivity;->ttsAttempts:I

    iput v1, p0, Lcom/folha/reader/ReaderActivity;->ttsUtter:I

    .line 117
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/folha/reader/ReaderActivity;->ttsWords:Ljava/util/List;

    .line 118
    iput v1, p0, Lcom/folha/reader/ReaderActivity;->ttsWordIdx:I

    .line 119
    iput-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->ttsRangeSeen:Z

    .line 121
    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsCurrentId:Ljava/lang/String;

    .line 122
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/folha/reader/ReaderActivity;->ttsChunks:Ljava/util/List;

    .line 123
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/folha/reader/ReaderActivity;->ttsChunkOffsets:Ljava/util/List;

    .line 124
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/folha/reader/ReaderActivity;->ttsChunkBase:Ljava/util/Map;

    .line 125
    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsLastChunkId:Ljava/lang/String;

    .line 126
    iput v1, p0, Lcom/folha/reader/ReaderActivity;->ttsAdvanceTries:I

    .line 127
    iput v1, p0, Lcom/folha/reader/ReaderActivity;->ttsSeek:I

    .line 128
    iput v1, p0, Lcom/folha/reader/ReaderActivity;->lastTtsLen:I

    .line 129
    iput v1, p0, Lcom/folha/reader/ReaderActivity;->ttsToken:I

    .line 130
    iput v1, p0, Lcom/folha/reader/ReaderActivity;->ttsSpeakEpoch:I

    .line 131
    iput v1, p0, Lcom/folha/reader/ReaderActivity;->ttsDoneCount:I

    .line 133
    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->css:Ljava/lang/String;

    .line 135
    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->lastTtsText:Ljava/lang/String;

    .line 136
    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->js:Ljava/lang/String;

    .line 137
    iput v1, p0, Lcom/folha/reader/ReaderActivity;->chapter:I

    .line 138
    const/4 v0, 0x0

    iput v0, p0, Lcom/folha/reader/ReaderActivity;->pendingRatio:F

    .line 139
    const/4 v2, 0x1

    iput v2, p0, Lcom/folha/reader/ReaderActivity;->page:I

    iput v2, p0, Lcom/folha/reader/ReaderActivity;->pages:I

    .line 140
    iput v0, p0, Lcom/folha/reader/ReaderActivity;->ratio:F

    .line 141
    iput-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->barsVisible:Z

    .line 142
    iput-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->panelOpen:Z

    .line 143
    iput-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->interacted:Z

    .line 144
    iput-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->seeking:Z

    .line 146
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$100(Lcom/folha/reader/ReaderActivity;)Landroid/os/Handler;
    .registers 1

    .line 64
    iget-object p0, p0, Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/folha/reader/ReaderActivity;I)I
    .registers 2

    .line 64
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$1100(Lcom/folha/reader/ReaderActivity;)[I
    .registers 1

    .line 64
    iget-object p0, p0, Lcom/folha/reader/ReaderActivity;->tabStarts:[I

    return-object p0
.end method

.method static synthetic access$1200(Lcom/folha/reader/ReaderActivity;)I
    .registers 1

    .line 64
    iget p0, p0, Lcom/folha/reader/ReaderActivity;->activeTab:I

    return p0
.end method

.method static synthetic access$1300(Lcom/folha/reader/ReaderActivity;I)V
    .registers 2

    .line 64
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->selectTab(I)V

    return-void
.end method

.method static synthetic access$1400(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V
    .registers 2

    .line 64
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->onTtsError(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1500(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V
    .registers 2

    .line 64
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->onTtsDone(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;II)V
    .registers 4

    .line 64
    invoke-direct {p0, p1, p2, p3}, Lcom/folha/reader/ReaderActivity;->onTtsRange(Ljava/lang/String;II)V

    return-void
.end method

.method static synthetic access$1700(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V
    .registers 2

    .line 64
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->onTtsStart(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1800(Lcom/folha/reader/ReaderActivity;Landroid/content/Intent;)V
    .registers 2

    .line 64
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->updateBattery(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$1900(Lcom/folha/reader/ReaderActivity;)V
    .registers 1

    .line 64
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->updateChapterEstimate()V

    return-void
.end method

.method static synthetic access$200(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)Z
    .registers 2

    .line 64
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->handleUrl(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2002(Lcom/folha/reader/ReaderActivity;J)J
    .registers 3

    .line 64
    iput-wide p1, p0, Lcom/folha/reader/ReaderActivity;->lastMenuAt:J

    return-wide p1
.end method

.method static synthetic access$2102(Lcom/folha/reader/ReaderActivity;Z)Z
    .registers 2

    .line 64
    iput-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->interacted:Z

    return p1
.end method

.method static synthetic access$2200(Lcom/folha/reader/ReaderActivity;)Z
    .registers 1

    .line 64
    iget-boolean p0, p0, Lcom/folha/reader/ReaderActivity;->panelOpen:Z

    return p0
.end method

.method static synthetic access$2300(Lcom/folha/reader/ReaderActivity;)V
    .registers 1

    .line 64
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->closePanel()V

    return-void
.end method

.method static synthetic access$2400(Lcom/folha/reader/ReaderActivity;)V
    .registers 1

    .line 64
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->openPanel()V

    return-void
.end method

.method static synthetic access$2500(Lcom/folha/reader/ReaderActivity;)V
    .registers 1

    .line 64
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->showToc()V

    return-void
.end method

.method static synthetic access$2600(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;Z)V
    .registers 3

    .line 64
    invoke-direct {p0, p1, p2}, Lcom/folha/reader/ReaderActivity;->handleTtsScrub(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$2700(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V
    .registers 2

    .line 64
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->handleSelection(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2800(Lcom/folha/reader/ReaderActivity;)V
    .registers 1

    .line 64
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->hideGestureHintDelayed()V

    return-void
.end method

.method static synthetic access$2900(Lcom/folha/reader/ReaderActivity;)Landroid/widget/SeekBar;
    .registers 1

    .line 64
    iget-object p0, p0, Lcom/folha/reader/ReaderActivity;->sSize:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$300(Lcom/folha/reader/ReaderActivity;)V
    .registers 1

    .line 64
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->inject()V

    return-void
.end method

.method static synthetic access$3000(Lcom/folha/reader/ReaderActivity;)Landroid/widget/TextView;
    .registers 1

    .line 64
    iget-object p0, p0, Lcom/folha/reader/ReaderActivity;->vSize:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$3100(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V
    .registers 2

    .line 64
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->showGestureHint(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3200(Lcom/folha/reader/ReaderActivity;)Landroid/widget/SeekBar;
    .registers 1

    .line 64
    iget-object p0, p0, Lcom/folha/reader/ReaderActivity;->sLine:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$3300(Lcom/folha/reader/ReaderActivity;)Landroid/widget/TextView;
    .registers 1

    .line 64
    iget-object p0, p0, Lcom/folha/reader/ReaderActivity;->vLine:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$3400(Lcom/folha/reader/ReaderActivity;)Landroid/widget/SeekBar;
    .registers 1

    .line 64
    iget-object p0, p0, Lcom/folha/reader/ReaderActivity;->sMargin:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$3500(Lcom/folha/reader/ReaderActivity;)Landroid/widget/TextView;
    .registers 1

    .line 64
    iget-object p0, p0, Lcom/folha/reader/ReaderActivity;->vMargin:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$3600(Lcom/folha/reader/ReaderActivity;)Landroid/widget/SeekBar;
    .registers 1

    .line 64
    iget-object p0, p0, Lcom/folha/reader/ReaderActivity;->sBright:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$3700(Lcom/folha/reader/ReaderActivity;)Landroid/widget/TextView;
    .registers 1

    .line 64
    iget-object p0, p0, Lcom/folha/reader/ReaderActivity;->vBright:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$3800(Lcom/folha/reader/ReaderActivity;)V
    .registers 1

    .line 64
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyBrightness()V

    return-void
.end method

.method static synthetic access$3900(Lcom/folha/reader/ReaderActivity;)I
    .registers 1

    .line 64
    iget p0, p0, Lcom/folha/reader/ReaderActivity;->chapter:I

    return p0
.end method

.method static synthetic access$400(Lcom/folha/reader/ReaderActivity;)Landroid/webkit/WebView;
    .registers 1

    .line 64
    iget-object p0, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$4000(Lcom/folha/reader/ReaderActivity;IF)V
    .registers 3

    .line 64
    invoke-direct {p0, p1, p2}, Lcom/folha/reader/ReaderActivity;->loadChapter(IF)V

    return-void
.end method

.method static synthetic access$4100(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Book;
    .registers 1

    .line 64
    iget-object p0, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    return-object p0
.end method

.method static synthetic access$4200(Lcom/folha/reader/ReaderActivity;)Z
    .registers 1

    .line 64
    iget-boolean p0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    return p0
.end method

.method static synthetic access$4302(Lcom/folha/reader/ReaderActivity;Z)Z
    .registers 2

    .line 64
    iput-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->ttsAdvancingChapter:Z

    return p1
.end method

.method static synthetic access$4400(Lcom/folha/reader/ReaderActivity;)V
    .registers 1

    .line 64
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->stopTts()V

    return-void
.end method

.method static synthetic access$4500(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V
    .registers 2

    .line 64
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->onReaderState(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$502(Lcom/folha/reader/ReaderActivity;Z)Z
    .registers 2

    .line 64
    iput-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->seeking:Z

    return p1
.end method

.method static synthetic access$600(Lcom/folha/reader/ReaderActivity;ILjava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 64
    invoke-direct {p0, p1, p2}, Lcom/folha/reader/ReaderActivity;->fmt(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lcom/folha/reader/ReaderActivity;)Lcom/folha/reader/Prefs;
    .registers 1

    .line 64
    iget-object p0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    return-object p0
.end method

.method static synthetic access$800(Lcom/folha/reader/ReaderActivity;)V
    .registers 1

    .line 64
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->scheduleApply()V

    return-void
.end method

.method static synthetic access$900(Lcom/folha/reader/ReaderActivity;)V
    .registers 1

    .line 64
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyMusicVolume()V

    return-void
.end method

.method static synthetic access$9100(Lcom/folha/reader/ReaderActivity;I)V
    .registers 3

    packed-switch p1, :pswitch_data_1c

    return-void

    :pswitch_4
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsRow:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->performClick()Z

    return-void

    :pswitch_a
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tMusicPlay:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->performClick()Z

    return-void

    :pswitch_10
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->panelOpen:Z

    if-nez v0, :cond_17

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->openPanel()V

    :cond_17
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/folha/reader/ReaderActivity;->selectTab(I)V

    return-void

    :pswitch_data_1c
    .packed-switch 0x0
        :pswitch_4
        :pswitch_a
        :pswitch_10
    .end packed-switch
.end method

.method private acquireTtsWake()V
    .registers 4

    .line 2443
    :try_start_0
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsWake:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :cond_1b

    .line 2444
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 2445
    const-string v1, "folha:tts"

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsWake:Landroid/os/PowerManager$WakeLock;

    .line 2446
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsWake:Landroid/os/PowerManager$WakeLock;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 2448
    :cond_1b
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsWake:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v1, 0xa4cb80

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager$WakeLock;->acquire(J)V
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_23} :catch_24

    .line 2450
    goto :goto_25

    .line 2449
    :catch_24
    move-exception v0

    .line 2451
    :goto_25
    return-void
.end method

.method private addAnnotation(Ljava/lang/String;Ljava/lang/String;III)V
    .registers 9

    .line 1717
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->annotations()Lorg/json/JSONArray;

    move-result-object v0

    .line 1719
    :try_start_4
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1720
    const-string v2, "t"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1721
    const-string p1, "n"

    invoke-virtual {v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1722
    const-string p1, "c"

    invoke-virtual {v1, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1723
    const-string p1, "p"

    invoke-virtual {v1, p1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1724
    const-string p1, "pg"

    invoke-virtual {v1, p1, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1725
    const-string p1, "ch"

    iget p2, p0, Lcom/folha/reader/ReaderActivity;->chapter:I

    invoke-virtual {v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1726
    const-string p1, "ts"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p4

    invoke-virtual {v1, p1, p4, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1727
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_35} :catch_36

    .line 1729
    goto :goto_37

    .line 1728
    :catch_36
    move-exception p1

    .line 1730
    :goto_37
    invoke-direct {p0, v0}, Lcom/folha/reader/ReaderActivity;->saveAnnotations(Lorg/json/JSONArray;)V

    .line 1731
    if-nez p3, :cond_3f

    const-string p1, "Trecho marcado"

    goto :goto_47

    :cond_3f
    const/4 p1, 0x2

    if-ne p3, p1, :cond_45

    const-string p1, "Cita\u00e7\u00e3o salva como Markdown"

    goto :goto_47

    :cond_45
    const-string p1, "Nota salva"

    :goto_47
    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 1732
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1733
    return-void
.end method

.method private advanceTtsPage()V
    .registers 6

    .line 2751
    iget v0, p0, Lcom/folha/reader/ReaderActivity;->page:I

    .line 2752
    iget v1, p0, Lcom/folha/reader/ReaderActivity;->ttsSpeakEpoch:I

    .line 2753
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    if-nez v2, :cond_e

    .line 2754
    const-wide/16 v0, 0x12c

    invoke-direct {p0, v0, v1}, Lcom/folha/reader/ReaderActivity;->speakSoon(J)V

    .line 2755
    return-void

    .line 2757
    :cond_e
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    const-string v3, "(function(){try{return RC.ttsAdvance();}catch(e){return 0;}})()"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 2758
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;

    new-instance v3, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda84;

    invoke-direct {v3, p0, v0, v1}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda84;-><init>(Lcom/folha/reader/ReaderActivity;II)V

    const-wide/16 v0, 0x280

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2773
    return-void
.end method

.method private annotations()Lorg/json/JSONArray;
    .registers 5

    .line 1604
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notes_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    const-string v2, ""

    if-eqz v1, :cond_16

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget-object v1, v1, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    goto :goto_17

    :cond_16
    move-object v1, v2

    :goto_17
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1605
    const-string v1, "folha"

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3}, Lcom/folha/reader/ReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1607
    :try_start_2a
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_36

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    goto :goto_3c

    :cond_36
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_3b} :catch_3d

    move-object v0, v1

    :goto_3c
    return-object v0

    .line 1608
    :catch_3d
    move-exception v0

    .line 1609
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    return-object v0
.end method

.method private applyBrightness()V
    .registers 4

    .line 2000
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 2001
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->bright:I

    const/16 v2, 0x64

    if-lt v1, v2, :cond_15

    const/high16 v1, -0x40800000    # -1.0f

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    goto :goto_26

    .line 2002
    :cond_15
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->bright:I

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    const v2, 0x3d4ccccd    # 0.05f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 2003
    :goto_26
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 2004
    return-void
.end method

.method private applyImmersive()V
    .registers 1

    .line 2839
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->enterFullscreen()V

    .line 2840
    return-void
.end method

.method private applyKeepOn()V
    .registers 3

    .line 2007
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v0, v0, Lcom/folha/reader/Prefs;->keepOn:Z

    const/16 v1, 0x80

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    goto :goto_17

    .line 2008
    :cond_10
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 2009
    :goto_17
    return-void
.end method

.method private applyLive()V
    .registers 3

    .line 1288
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->applyRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1289
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->applyRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1290
    return-void
.end method

.method private applyMusicVolume()V
    .registers 4

    .line 2993
    invoke-static {}, Lcom/folha/reader/MusicPlayer;->get()Lcom/folha/reader/MusicPlayer;

    move-result-object v0

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->musicVol:I

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/folha/reader/MusicPlayer;->setVolume(F)V

    .line 2994
    return-void
.end method

.method private applyThemeChrome()V
    .registers 4

    .line 643
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->hud:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->updateHud()V

    .line 644
    :cond_7
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {v0}, Lcom/folha/reader/Prefs;->currentTheme()Lcom/folha/reader/Themes$Theme;

    move-result-object v0

    iget v0, v0, Lcom/folha/reader/Themes$Theme;->bg:I

    .line 645
    const v1, 0x7f030026

    invoke-virtual {p0, v1}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 646
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 647
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 648
    return-void
.end method

.method private applyTtsLanguage()V
    .registers 8

    .line 2211
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    if-nez v0, :cond_5

    return-void

    .line 2212
    :cond_5
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->ttsLocale()Ljava/util/Locale;

    move-result-object v0

    .line 2213
    nop

    .line 2215
    const/4 v1, -0x2

    :try_start_b
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v2, v0}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    move-result v2
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_11} :catch_12

    .line 2217
    goto :goto_14

    .line 2216
    :catch_12
    move-exception v2

    move v2, v1

    .line 2218
    :goto_14
    const/4 v3, -0x1

    if-eq v2, v3, :cond_19

    if-ne v2, v1, :cond_2a

    .line 2219
    :cond_19
    :try_start_19
    iget-object v4, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    new-instance v5, Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I

    move-result v2
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_28} :catch_29

    goto :goto_2a

    :catch_29
    move-exception v4

    .line 2221
    :cond_2a
    :goto_2a
    if-eq v2, v3, :cond_2e

    if-ne v2, v1, :cond_39

    .line 2222
    :cond_2e
    :try_start_2e
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_37} :catch_38

    goto :goto_39

    :catch_38
    move-exception v1

    .line 2225
    :cond_39
    :goto_39
    const/high16 v1, 0x42c80000    # 100.0f

    const/high16 v2, 0x40000000    # 2.0f

    const/high16 v3, 0x3f000000    # 0.5f

    :try_start_3f
    iget-object v4, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    iget-object v5, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v5, v5, Lcom/folha/reader/Prefs;->ttsRate:I

    int-to-float v5, v5

    div-float/2addr v5, v1

    invoke-static {v2, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/speech/tts/TextToSpeech;->setSpeechRate(F)I
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_52} :catch_53

    .line 2227
    goto :goto_54

    .line 2226
    :catch_53
    move-exception v4

    .line 2229
    :goto_54
    :try_start_54
    iget-object v4, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    iget-object v5, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v5, v5, Lcom/folha/reader/Prefs;->ttsPitch:I

    int-to-float v5, v5

    div-float/2addr v5, v1

    invoke-static {v2, v5}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v4, v1}, Landroid/speech/tts/TextToSpeech;->setPitch(F)I
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_54 .. :try_end_67} :catch_68

    .line 2231
    goto :goto_69

    .line 2230
    :catch_68
    move-exception v1

    .line 2232
    :goto_69
    invoke-direct {p0, v0}, Lcom/folha/reader/ReaderActivity;->bestVoiceFor(Ljava/util/Locale;)Landroid/speech/tts/Voice;

    move-result-object v0

    .line 2233
    if-eqz v0, :cond_76

    .line 2234
    :try_start_6f
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v1, v0}, Landroid/speech/tts/TextToSpeech;->setVoice(Landroid/speech/tts/Voice;)I
    :try_end_74
    .catch Ljava/lang/Exception; {:try_start_6f .. :try_end_74} :catch_75

    goto :goto_76

    :catch_75
    move-exception v0

    .line 2236
    :cond_76
    :goto_76
    return-void
.end method

.method private autoEnginePackage()Ljava/lang/String;
    .registers 8

    .line 2875
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v1, "samsung"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_16

    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 2876
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_16

    :cond_14
    const/4 v0, 0x0

    goto :goto_17

    :cond_16
    :goto_16
    move v0, v2

    .line 2877
    :goto_17
    const-string v3, ""

    if-nez v0, :cond_1c

    return-object v3

    .line 2878
    :cond_1c
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->ttsEngineList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_24
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 2879
    aget-object v5, v4, v2

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 2880
    invoke-virtual {v5, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_48

    const-string v6, ".smt"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_47

    goto :goto_48

    .line 2881
    :cond_47
    goto :goto_24

    .line 2880
    :cond_48
    :goto_48
    aget-object v0, v4, v2

    return-object v0

    .line 2882
    :cond_4b
    return-object v3
.end method

.method private bestVoiceFor(Ljava/util/Locale;)Landroid/speech/tts/Voice;
    .registers 8

    .line 2239
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 2240
    :cond_6
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2242
    :try_start_b
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v2}, Landroid/speech/tts/TextToSpeech;->getVoices()Ljava/util/Set;

    move-result-object v2

    .line 2243
    if-eqz v2, :cond_16

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_16} :catch_17

    .line 2245
    :cond_16
    goto :goto_18

    .line 2244
    :catch_17
    move-exception v2

    .line 2246
    :goto_18
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1f

    return-object v1

    .line 2247
    :cond_1f
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object v2, v2, Lcom/folha/reader/Prefs;->ttsVoice:Ljava/lang/String;

    if-eqz v2, :cond_69

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object v2, v2, Lcom/folha/reader/Prefs;->ttsVoice:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_69

    .line 2248
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_33
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_69

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/speech/tts/Voice;

    .line 2249
    if-eqz v3, :cond_68

    iget-object v4, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object v4, v4, Lcom/folha/reader/Prefs;->ttsVoice:Ljava/lang/String;

    invoke-virtual {v3}, Landroid/speech/tts/Voice;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_68

    invoke-virtual {v3}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v4

    if-eqz v4, :cond_68

    .line 2250
    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_68

    return-object v3

    .line 2251
    :cond_68
    goto :goto_33

    .line 2253
    :cond_69
    nop

    .line 2254
    nop

    .line 2255
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/high16 v2, -0x80000000

    :cond_71
    :goto_71
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/speech/tts/Voice;

    .line 2256
    if-eqz v3, :cond_71

    invoke-virtual {v3}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v4

    if-nez v4, :cond_86

    goto :goto_71

    .line 2257
    :cond_86
    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_99

    goto :goto_71

    .line 2258
    :cond_99
    invoke-direct {p0, v3, p1}, Lcom/folha/reader/ReaderActivity;->voiceScore(Landroid/speech/tts/Voice;Ljava/util/Locale;)I

    move-result v4

    .line 2259
    if-le v4, v2, :cond_a2

    .line 2260
    nop

    .line 2261
    move-object v1, v3

    move v2, v4

    .line 2263
    :cond_a2
    goto :goto_71

    .line 2264
    :cond_a3
    return-object v1
.end method

.method private bindSlider(Landroid/widget/SeekBar;Landroid/widget/TextView;IIILjava/lang/String;ILcom/folha/reader/ReaderActivity$IntSetter;)V
    .registers 16

    .line 947
    sub-int/2addr p4, p3

    div-int/2addr p4, p5

    invoke-virtual {p1, p4}, Landroid/widget/SeekBar;->setMax(I)V

    .line 948
    sub-int p4, p7, p3

    div-int/2addr p4, p5

    invoke-virtual {p1, p4}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 949
    invoke-direct {p0, p7, p6}, Lcom/folha/reader/ReaderActivity;->fmt(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 950
    new-instance v0, Lcom/folha/reader/ReaderActivity$4;

    move-object v1, p0

    move-object v4, p2

    move v2, p3

    move v3, p5

    move-object v5, p6

    move-object v6, p8

    invoke-direct/range {v0 .. v6}, Lcom/folha/reader/ReaderActivity$4;-><init>(Lcom/folha/reader/ReaderActivity;IILandroid/widget/TextView;Ljava/lang/String;Lcom/folha/reader/ReaderActivity$IntSetter;)V

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 969
    return-void
.end method

.method private bindSliders()V
    .registers 10

    .line 986
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->sSize:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->vSize:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v7, v3, Lcom/folha/reader/Prefs;->size:I

    new-instance v8, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda40;

    invoke-direct {v8, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda40;-><init>(Lcom/folha/reader/ReaderActivity;)V

    const/16 v3, 0xc

    const/16 v4, 0x24

    const/4 v5, 0x1

    const-string v6, " px"

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/folha/reader/ReaderActivity;->bindSlider(Landroid/widget/SeekBar;Landroid/widget/TextView;IIILjava/lang/String;ILcom/folha/reader/ReaderActivity$IntSetter;)V

    .line 987
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->sLine:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->vLine:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v7, v3, Lcom/folha/reader/Prefs;->line:I

    new-instance v8, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda42;

    invoke-direct {v8, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda42;-><init>(Lcom/folha/reader/ReaderActivity;)V

    const/16 v3, 0x64

    const/16 v4, 0xf0

    const/4 v5, 0x5

    const-string v6, "x"

    invoke-direct/range {v0 .. v8}, Lcom/folha/reader/ReaderActivity;->bindSlider(Landroid/widget/SeekBar;Landroid/widget/TextView;IIILjava/lang/String;ILcom/folha/reader/ReaderActivity$IntSetter;)V

    .line 988
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->sPara:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->vPara:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v7, v3, Lcom/folha/reader/Prefs;->para:I

    new-instance v8, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda43;

    invoke-direct {v8, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda43;-><init>(Lcom/folha/reader/ReaderActivity;)V

    const/4 v3, 0x0

    const/16 v4, 0xc8

    const/16 v5, 0xa

    const-string v6, "em"

    invoke-direct/range {v0 .. v8}, Lcom/folha/reader/ReaderActivity;->bindSlider(Landroid/widget/SeekBar;Landroid/widget/TextView;IIILjava/lang/String;ILcom/folha/reader/ReaderActivity$IntSetter;)V

    .line 989
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->sIndent:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->vIndent:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v7, v3, Lcom/folha/reader/Prefs;->indent:I

    new-instance v8, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda44;

    invoke-direct {v8, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda44;-><init>(Lcom/folha/reader/ReaderActivity;)V

    const/4 v3, 0x0

    const/16 v4, 0x12c

    const-string v6, "em"

    invoke-direct/range {v0 .. v8}, Lcom/folha/reader/ReaderActivity;->bindSlider(Landroid/widget/SeekBar;Landroid/widget/TextView;IIILjava/lang/String;ILcom/folha/reader/ReaderActivity$IntSetter;)V

    .line 990
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->sMargin:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->vMargin:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v7, v3, Lcom/folha/reader/Prefs;->margin:I

    new-instance v8, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda45;

    invoke-direct {v8, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda45;-><init>(Lcom/folha/reader/ReaderActivity;)V

    const/16 v3, 0x8

    const/16 v4, 0x50

    const/4 v5, 0x2

    const-string v6, " dp"

    invoke-direct/range {v0 .. v8}, Lcom/folha/reader/ReaderActivity;->bindSlider(Landroid/widget/SeekBar;Landroid/widget/TextView;IIILjava/lang/String;ILcom/folha/reader/ReaderActivity$IntSetter;)V

    .line 991
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->sLetter:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->vLetter:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v7, v3, Lcom/folha/reader/Prefs;->letter:I

    new-instance v8, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda46;

    invoke-direct {v8, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda46;-><init>(Lcom/folha/reader/ReaderActivity;)V

    const/4 v3, -0x2

    const/16 v4, 0x8

    const/4 v5, 0x1

    const-string v6, "es"

    invoke-direct/range {v0 .. v8}, Lcom/folha/reader/ReaderActivity;->bindSlider(Landroid/widget/SeekBar;Landroid/widget/TextView;IIILjava/lang/String;ILcom/folha/reader/ReaderActivity$IntSetter;)V

    .line 992
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->sBright:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->vBright:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v7, v3, Lcom/folha/reader/Prefs;->bright:I

    new-instance v8, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda47;

    invoke-direct {v8, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda47;-><init>(Lcom/folha/reader/ReaderActivity;)V

    const/4 v3, 0x5

    const/16 v4, 0x64

    const/4 v5, 0x5

    const-string v6, "%"

    invoke-direct/range {v0 .. v8}, Lcom/folha/reader/ReaderActivity;->bindSlider(Landroid/widget/SeekBar;Landroid/widget/TextView;IIILjava/lang/String;ILcom/folha/reader/ReaderActivity$IntSetter;)V

    .line 996
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->sTurn:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->vTurn:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v7, v3, Lcom/folha/reader/Prefs;->pageSpeed:I

    new-instance v8, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda48;

    invoke-direct {v8, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda48;-><init>(Lcom/folha/reader/ReaderActivity;)V

    const/16 v3, 0x78

    const/16 v4, 0x4b0

    const/16 v5, 0x14

    const-string v6, " ms"

    invoke-direct/range {v0 .. v8}, Lcom/folha/reader/ReaderActivity;->bindSlider(Landroid/widget/SeekBar;Landroid/widget/TextView;IIILjava/lang/String;ILcom/folha/reader/ReaderActivity$IntSetter;)V

    .line 997
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->sTex:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->vTex:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v7, v3, Lcom/folha/reader/Prefs;->texStrength:I

    new-instance v8, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda49;

    invoke-direct {v8, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda49;-><init>(Lcom/folha/reader/ReaderActivity;)V

    const/4 v3, 0x0

    const/16 v4, 0x64

    const/4 v5, 0x5

    const-string v6, "%"

    invoke-direct/range {v0 .. v8}, Lcom/folha/reader/ReaderActivity;->bindSlider(Landroid/widget/SeekBar;Landroid/widget/TextView;IIILjava/lang/String;ILcom/folha/reader/ReaderActivity$IntSetter;)V

    .line 998
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->sMusicVol:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->vMusicVol:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v7, v3, Lcom/folha/reader/Prefs;->musicVol:I

    new-instance v8, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda50;

    invoke-direct {v8, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda50;-><init>(Lcom/folha/reader/ReaderActivity;)V

    const/4 v3, 0x0

    const-string v6, "%"

    invoke-direct/range {v0 .. v8}, Lcom/folha/reader/ReaderActivity;->bindSlider(Landroid/widget/SeekBar;Landroid/widget/TextView;IIILjava/lang/String;ILcom/folha/reader/ReaderActivity$IntSetter;)V

    .line 1002
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->sTtsRate:Landroid/widget/SeekBar;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->vTtsRate:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v7, v3, Lcom/folha/reader/Prefs;->ttsRate:I

    new-instance v8, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda41;

    invoke-direct {v8, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda41;-><init>(Lcom/folha/reader/ReaderActivity;)V

    const/16 v3, 0x32

    const/16 v4, 0xc8

    const-string v6, "%"

    invoke-direct/range {v0 .. v8}, Lcom/folha/reader/ReaderActivity;->bindSlider(Landroid/widget/SeekBar;Landroid/widget/TextView;IIILjava/lang/String;ILcom/folha/reader/ReaderActivity$IntSetter;)V

    .line 1011
    return-void
.end method

.method private bindViews()V
    .registers 4

    .line 276
    const v0, 0x7f030047

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->topbar:Landroid/widget/LinearLayout;

    .line 277
    const v0, 0x7f030002

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->bottombar:Landroid/widget/LinearLayout;

    .line 278
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->topbar:Landroid/widget/LinearLayout;

    const/16 v1, 0xa

    invoke-direct {p0, v1}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 279
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->bottombar:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 280
    const v0, 0x7f030032

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->scrim:Landroid/view/View;

    .line 281
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->scrim:Landroid/view/View;

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda60;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda60;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 282
    const v0, 0x7f03001f

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->panel:Landroid/widget/LinearLayout;

    .line 283
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->setupPanelTabs()V

    .line 284
    const v0, 0x7f030001

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->barTitle:Landroid/widget/TextView;

    .line 285
    const v0, 0x7f03000f

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->chapterLabel:Landroid/widget/TextView;

    .line 286
    const v0, 0x7f03001e

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->pageLabel:Landroid/widget/TextView;

    .line 287
    const v0, 0x7f030023

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->percentLabel:Landroid/widget/TextView;

    .line 288
    const v0, 0x7f030025

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->hud:Landroid/widget/TextView;

    .line 289
    const v0, 0x7f030015

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->floatTts:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 290
    const v0, 0x7f030014

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->floatMusic:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 291
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->floatTts:Landroid/widget/TextView;

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda71;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda71;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 295
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->floatMusic:Landroid/widget/TextView;

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda75;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda75;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 296
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->floatTts:Landroid/widget/TextView;

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda76;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda76;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 300
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->floatMusic:Landroid/widget/TextView;

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda77;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda77;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 304
    const v0, 0x7f030038

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->seek:Landroid/widget/SeekBar;

    .line 306
    const v0, 0x7f030018

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->gestureHint:Landroid/widget/TextView;

    .line 307
    const v0, 0x7f03000c

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsRow:Landroid/widget/TextView;

    .line 308
    const v0, 0x7f030005

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda78;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda78;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 309
    const v0, 0x7f03000b

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda79;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda79;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 310
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsRow:Landroid/widget/TextView;

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda80;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda80;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 314
    const v0, 0x7f030054

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsVoiceVal:Landroid/widget/TextView;

    .line 315
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsVoiceVal:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->currentVoiceLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 316
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsVoiceVal:Landroid/widget/TextView;

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda81;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda81;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 317
    const v0, 0x7f03004a

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsEngineVal:Landroid/widget/TextView;

    .line 318
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsEngineVal:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->engineLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 319
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsEngineVal:Landroid/widget/TextView;

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda82;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda82;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 320
    const v0, 0x7f03001c

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->tMusicName:Landroid/widget/TextView;

    .line 321
    const v0, 0x7f030008

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->tMusicPlay:Landroid/widget/TextView;

    .line 322
    const v0, 0x7f030009

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda61;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda61;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 323
    const v0, 0x7f030007

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda62;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda62;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 324
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tMusicPlay:Landroid/widget/TextView;

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda63;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda63;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 325
    const v0, 0x7f03002c

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->sMusicVol:Landroid/widget/SeekBar;

    .line 326
    const v0, 0x7f03005a

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->vMusicVol:Landroid/widget/TextView;

    .line 327
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->updateMusicUi()V

    .line 328
    const v0, 0x7f030006

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda64;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda64;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 330
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->seek:Landroid/widget/SeekBar;

    new-instance v1, Lcom/folha/reader/ReaderActivity$2;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$2;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 349
    const v0, 0x7f030045

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->themesRow:Landroid/widget/LinearLayout;

    .line 350
    const v0, 0x7f030041

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->textColorsRow:Landroid/widget/LinearLayout;

    .line 351
    const v0, 0x7f030040

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->textColorVal:Landroid/widget/TextView;

    .line 352
    const v0, 0x7f030017

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->fontsRow:Landroid/widget/LinearLayout;

    .line 353
    const v0, 0x7f030043

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->texturesRow:Landroid/widget/LinearLayout;

    .line 354
    const v0, 0x7f030012

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->effectsRow:Landroid/widget/LinearLayout;

    .line 355
    const v0, 0x7f030044

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->themeVal:Landroid/widget/TextView;

    .line 356
    const v0, 0x7f030016

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->fontVal:Landroid/widget/TextView;

    .line 357
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->fontVal:Landroid/widget/TextView;

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda65;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda65;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 358
    const v0, 0x7f030042

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->textureVal:Landroid/widget/TextView;

    .line 359
    const v0, 0x7f030011

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->effectVal:Landroid/widget/TextView;

    .line 361
    const v0, 0x7f03002e

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->sSize:Landroid/widget/SeekBar;

    .line 362
    const v0, 0x7f03002a

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->sLine:Landroid/widget/SeekBar;

    .line 363
    const v0, 0x7f03002d

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->sPara:Landroid/widget/SeekBar;

    .line 364
    const v0, 0x7f030028

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->sIndent:Landroid/widget/SeekBar;

    .line 365
    const v0, 0x7f03002b

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->sMargin:Landroid/widget/SeekBar;

    .line 366
    const v0, 0x7f030029

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->sLetter:Landroid/widget/SeekBar;

    .line 367
    const v0, 0x7f030027

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->sBright:Landroid/widget/SeekBar;

    .line 368
    const v0, 0x7f030031

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->sTurn:Landroid/widget/SeekBar;

    .line 369
    const v0, 0x7f03002f

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->sTex:Landroid/widget/SeekBar;

    .line 370
    const v0, 0x7f03005d

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->vTex:Landroid/widget/TextView;

    .line 371
    const v0, 0x7f030030

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->sTtsRate:Landroid/widget/SeekBar;

    .line 372
    const v0, 0x7f03005e

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->vTtsRate:Landroid/widget/TextView;

    .line 373
    const v0, 0x7f03005c

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->vSize:Landroid/widget/TextView;

    .line 374
    const v0, 0x7f030058

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->vLine:Landroid/widget/TextView;

    .line 375
    const v0, 0x7f03005b

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->vPara:Landroid/widget/TextView;

    .line 376
    const v0, 0x7f030056

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->vIndent:Landroid/widget/TextView;

    .line 377
    const v0, 0x7f030059

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->vMargin:Landroid/widget/TextView;

    .line 378
    const v0, 0x7f030057

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->vLetter:Landroid/widget/TextView;

    .line 379
    const v0, 0x7f030055

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->vBright:Landroid/widget/TextView;

    .line 380
    const v0, 0x7f03005f

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->vTurn:Landroid/widget/TextView;

    .line 381
    const v0, 0x7f03003b

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->tAlign:Landroid/widget/TextView;

    .line 382
    const v0, 0x7f03003c

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->tHyphen:Landroid/widget/TextView;

    .line 383
    const v0, 0x7f03003d

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->tKeep:Landroid/widget/TextView;

    .line 384
    const v0, 0x7f03003f

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->tTwo:Landroid/widget/TextView;

    .line 385
    const v0, 0x7f03003e

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->tScroll:Landroid/widget/TextView;

    .line 387
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tAlign:Landroid/widget/TextView;

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda66;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda66;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 393
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tHyphen:Landroid/widget/TextView;

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda67;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda67;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 399
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tTwo:Landroid/widget/TextView;

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda68;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda68;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 406
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tScroll:Landroid/widget/TextView;

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda69;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda69;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 413
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tKeep:Landroid/widget/TextView;

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda70;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda70;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 420
    const v0, 0x7f03000a

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda72;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda72;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 429
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda73;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda73;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 446
    new-instance v0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda74;

    invoke-direct {v0, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda74;-><init>(Lcom/folha/reader/ReaderActivity;)V

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->applyRunnable:Ljava/lang/Runnable;

    .line 447
    return-void
.end method

.method private buildEffects()V
    .registers 8

    .line 842
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->effectsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 843
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->effectButtons:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 844
    const/4 v0, 0x0

    move v1, v0

    :goto_c
    sget-object v2, Lcom/folha/reader/Prefs;->EFFECT_NAMES:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_7c

    .line 845
    nop

    .line 846
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 847
    sget-object v3, Lcom/folha/reader/Prefs;->EFFECT_NAMES:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 848
    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 849
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 850
    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xa

    invoke-direct {p0, v5}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v5

    invoke-virtual {v2, v4, v6, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 851
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 852
    const/16 v4, 0x2c

    invoke-direct {p0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    const/4 v5, -0x2

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 853
    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    invoke-virtual {v3, v0, v0, v4, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 854
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 855
    const v3, 0x7f02000c

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 856
    const v3, 0x7f01000a

    invoke-virtual {p0, v3}, Lcom/folha/reader/ReaderActivity;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 857
    new-instance v3, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, v1}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda2;-><init>(Lcom/folha/reader/ReaderActivity;I)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 863
    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->effectsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 864
    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->effectButtons:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 844
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 866
    :cond_7c
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->refreshEffectButtons()V

    .line 867
    return-void
.end method

.method private buildFonts()V
    .registers 18

    .line 693
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/folha/reader/ReaderActivity;->fontsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 694
    iget-object v1, v0, Lcom/folha/reader/ReaderActivity;->fontButtons:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 695
    const/4 v1, 0x0

    move v2, v1

    :goto_e
    sget-object v3, Lcom/folha/reader/Prefs;->FONT_KEYS:[Ljava/lang/String;

    array-length v3, v3

    const/16 v4, 0x8

    const/high16 v5, 0x41700000    # 15.0f

    const v6, 0x7f01000a

    const v7, 0x7f02000c

    const/16 v8, 0x2c

    const/4 v9, -0x2

    const/16 v10, 0x11

    const/16 v11, 0xa

    const/16 v12, 0x10

    if-ge v2, v3, :cond_94

    .line 696
    sget-object v3, Lcom/folha/reader/Prefs;->FONT_KEYS:[Ljava/lang/String;

    aget-object v3, v3, v2

    .line 697
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 698
    sget-object v14, Lcom/folha/reader/Prefs;->FONT_LABELS:[Ljava/lang/String;

    aget-object v14, v14, v2

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 699
    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 700
    invoke-virtual {v13, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 701
    invoke-direct {v0, v3}, Lcom/folha/reader/ReaderActivity;->typefaceFor(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 702
    invoke-direct {v0, v12}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v11}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v12}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v11}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v11

    invoke-virtual {v13, v5, v10, v12, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 703
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 704
    invoke-direct {v0, v8}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v8

    invoke-direct {v5, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 705
    invoke-direct {v0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    invoke-virtual {v5, v1, v1, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 706
    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 707
    invoke-virtual {v13, v7}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 708
    invoke-virtual {v0, v6}, Lcom/folha/reader/ReaderActivity;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v13, v4}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 709
    iget-object v4, v0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object v4, v4, Lcom/folha/reader/Prefs;->font:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v13, v4}, Landroid/widget/TextView;->setSelected(Z)V

    .line 710
    new-instance v4, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda51;

    invoke-direct {v4, v0, v3}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda51;-><init>(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V

    invoke-virtual {v13, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 720
    iget-object v3, v0, Lcom/folha/reader/ReaderActivity;->fontsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 721
    iget-object v3, v0, Lcom/folha/reader/ReaderActivity;->fontButtons:Ljava/util/List;

    invoke-interface {v3, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 695
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_e

    .line 723
    :cond_94
    invoke-static {v0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    new-instance v3, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda52;

    invoke-direct {v3}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda52;-><init>()V

    invoke-virtual {v2, v3}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v2

    .line 724
    if-eqz v2, :cond_158

    .line 725
    new-instance v3, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda53;

    invoke-direct {v3}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda53;-><init>()V

    invoke-static {v2, v3}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 726
    array-length v3, v2

    move v13, v1

    :goto_ad
    if-ge v13, v3, :cond_158

    aget-object v14, v2, v13

    .line 727
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "user:"

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 728
    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->length()I

    move-result v16

    add-int/lit8 v7, v16, -0x4

    const/4 v1, 0x5

    invoke-virtual {v15, v1, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 729
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 730
    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 731
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 732
    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 733
    invoke-direct {v0, v6}, Lcom/folha/reader/ReaderActivity;->typefaceFor(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v7, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 734
    invoke-direct {v0, v12}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v11}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v12}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v11}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v12

    invoke-virtual {v7, v15, v5, v10, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 735
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 736
    invoke-direct {v0, v8}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v10

    invoke-direct {v5, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 737
    invoke-direct {v0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v10

    const/4 v12, 0x0

    invoke-virtual {v5, v12, v12, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 738
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 739
    const v5, 0x7f02000c

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 740
    const v5, 0x7f01000a

    invoke-virtual {v0, v5}, Lcom/folha/reader/ReaderActivity;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v10

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 741
    iget-object v5, v0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object v5, v5, Lcom/folha/reader/Prefs;->font:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setSelected(Z)V

    .line 742
    new-instance v5, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda54;

    invoke-direct {v5, v0, v6}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda54;-><init>(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 748
    new-instance v5, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda55;

    invoke-direct {v5, v0, v1, v6, v14}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda55;-><init>(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 765
    iget-object v1, v0, Lcom/folha/reader/ReaderActivity;->fontsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 726
    add-int/lit8 v13, v13, 0x1

    move v1, v12

    const/high16 v5, 0x41700000    # 15.0f

    const v6, 0x7f01000a

    const v7, 0x7f02000c

    const/16 v10, 0x11

    const/16 v12, 0x10

    goto/16 :goto_ad

    .line 768
    :cond_158
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 769
    const-string v2, "+ Fonte"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 770
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 771
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 772
    const/16 v2, 0x10

    invoke-direct {v0, v2}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v11}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v2}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v11}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 773
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 774
    invoke-direct {v0, v8}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v3

    invoke-direct {v2, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 775
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 776
    const v5, 0x7f02000c

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 777
    const v5, 0x7f01000a

    invoke-virtual {v0, v5}, Lcom/folha/reader/ReaderActivity;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 778
    new-instance v2, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda56;

    invoke-direct {v2, v0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda56;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 779
    iget-object v2, v0, Lcom/folha/reader/ReaderActivity;->fontsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 780
    invoke-direct {v0}, Lcom/folha/reader/ReaderActivity;->refreshFontButtons()V

    .line 781
    return-void
.end method

.method private buildTextColors()V
    .registers 9

    .line 1040
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->textColorsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1041
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->textColorButtons:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1042
    const/4 v0, 0x0

    move v1, v0

    :goto_c
    sget-object v2, Lcom/folha/reader/ReaderActivity;->TEXT_COLORS:[I

    array-length v2, v2

    const/16 v3, 0x11

    const/16 v4, 0x8

    const/4 v5, 0x4

    const/16 v6, 0x28

    if-ge v1, v2, :cond_57

    .line 1043
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1044
    invoke-direct {p0, v6}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v6

    .line 1045
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1046
    invoke-direct {p0, v5}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    invoke-virtual {v7, v5, v0, v4, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1047
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1048
    const-string v4, "Aa"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1049
    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1050
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 1051
    nop

    .line 1052
    new-instance v3, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda38;

    invoke-direct {v3, p0, v1}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda38;-><init>(Lcom/folha/reader/ReaderActivity;I)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1058
    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->textColorsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1059
    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->textColorButtons:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1042
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 1061
    :cond_57
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1062
    invoke-direct {p0, v6}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v2

    .line 1063
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1064
    invoke-direct {p0, v5}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    invoke-virtual {v6, v2, v0, v4, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1065
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1066
    const-string v2, "+"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1067
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1068
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 1069
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1070
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1071
    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1072
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v0

    const v3, 0x66ffffff

    invoke-virtual {v2, v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1073
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1074
    const v0, -0x33000001    # -1.3421772E8f

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1075
    new-instance v0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda39;

    invoke-direct {v0, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda39;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1076
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->textColorsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1077
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->refreshTextColorButtons()V

    .line 1078
    return-void
.end method

.method private buildTextures()V
    .registers 8

    .line 803
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->texturesRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 804
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->textureButtons:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 805
    const/4 v0, 0x0

    move v1, v0

    :goto_c
    sget-object v2, Lcom/folha/reader/Prefs;->TEXTURE_NAMES:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_7c

    .line 806
    nop

    .line 807
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 808
    sget-object v3, Lcom/folha/reader/Prefs;->TEXTURE_NAMES:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 809
    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 810
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 811
    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xa

    invoke-direct {p0, v5}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v5

    invoke-virtual {v2, v4, v6, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 812
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 813
    const/16 v4, 0x2c

    invoke-direct {p0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    const/4 v5, -0x2

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 814
    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    invoke-virtual {v3, v0, v0, v4, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 815
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 816
    const v3, 0x7f02000c

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 817
    const v3, 0x7f01000a

    invoke-virtual {p0, v3}, Lcom/folha/reader/ReaderActivity;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 818
    new-instance v3, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda59;

    invoke-direct {v3, p0, v1}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda59;-><init>(Lcom/folha/reader/ReaderActivity;I)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 825
    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->texturesRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 826
    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->textureButtons:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 805
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 828
    :cond_7c
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->refreshTextureButtons()V

    .line 829
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->refreshEffectButtons()V

    .line 830
    return-void
.end method

.method private buildThemes()V
    .registers 13

    .line 458
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->themesRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 459
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->themeButtons:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 460
    invoke-static {}, Lcom/folha/reader/Themes;->all()Ljava/util/List;

    move-result-object v0

    .line 461
    const/4 v1, 0x0

    move v2, v1

    :goto_10
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x2

    const/16 v5, 0x11

    const/16 v6, 0x8

    const/4 v7, 0x4

    const/16 v8, 0x2e

    const/4 v9, 0x1

    if-ge v2, v3, :cond_8f

    .line 462
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/folha/reader/Themes$Theme;

    .line 463
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 464
    invoke-direct {p0, v8}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v8

    .line 465
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 466
    invoke-direct {p0, v7}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v6}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v6

    invoke-virtual {v11, v7, v1, v6, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 467
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 468
    const-string v6, "Aa"

    invoke-virtual {v10, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 469
    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v10, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 470
    invoke-virtual {v10, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 471
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 472
    invoke-virtual {v5, v9}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 473
    iget v6, v3, Lcom/folha/reader/Themes$Theme;->bg:I

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 474
    invoke-direct {p0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    const v6, 0x33ffffff

    invoke-virtual {v5, v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 475
    invoke-virtual {v10, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 476
    iget v4, v3, Lcom/folha/reader/Themes$Theme;->fg:I

    invoke-virtual {v10, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 477
    nop

    .line 478
    new-instance v4, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda14;

    invoke-direct {v4, p0, v2}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda14;-><init>(Lcom/folha/reader/ReaderActivity;I)V

    invoke-virtual {v10, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 485
    iget-boolean v4, v3, Lcom/folha/reader/Themes$Theme;->custom:Z

    if-eqz v4, :cond_82

    .line 486
    new-instance v4, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda15;

    invoke-direct {v4, p0, v3, v2}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda15;-><init>(Lcom/folha/reader/ReaderActivity;Lcom/folha/reader/Themes$Theme;I)V

    invoke-virtual {v10, v4}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 496
    :cond_82
    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->themesRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 497
    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->themeButtons:Ljava/util/List;

    invoke-interface {v3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 461
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 499
    :cond_8f
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 500
    invoke-direct {p0, v8}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v2

    .line 501
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 502
    invoke-direct {p0, v7}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v6}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v6

    invoke-virtual {v3, v2, v1, v6, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 503
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 504
    const-string v2, "+"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 505
    const/high16 v2, 0x41b00000    # 22.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 506
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 507
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 508
    invoke-virtual {v2, v9}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 509
    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 510
    invoke-direct {p0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v1

    const v3, 0x66ffffff

    invoke-virtual {v2, v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 511
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 512
    const v1, -0x33000001    # -1.3421772E8f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 513
    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda16;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 514
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->themesRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 515
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->refreshThemeButtons()V

    .line 516
    return-void
.end method

.method private cancelWordTask()V
    .registers 3

    .line 2690
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsWordTask:Ljava/lang/Runnable;

    if-eqz v0, :cond_e

    .line 2691
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->ttsWordTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2692
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsWordTask:Ljava/lang/Runnable;

    .line 2694
    :cond_e
    return-void
.end method

.method private changeTrack(I)V
    .registers 4

    .line 2974
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->musicTrack:I

    add-int/2addr v1, p1

    sget-object p1, Lcom/folha/reader/ReaderActivity;->MUSIC_NAMES:[Ljava/lang/String;

    array-length p1, p1

    add-int/2addr v1, p1

    sget-object p1, Lcom/folha/reader/ReaderActivity;->MUSIC_NAMES:[Ljava/lang/String;

    array-length p1, p1

    rem-int/2addr v1, p1

    iput v1, v0, Lcom/folha/reader/Prefs;->musicTrack:I

    .line 2975
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 2976
    iget-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->musicPlaying:Z

    .line 2977
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/folha/reader/ReaderActivity;->stopMusic(Z)V

    .line 2978
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->musicPlaying:Z

    .line 2979
    if-eqz p1, :cond_26

    .line 2980
    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->musicPlaying:Z

    .line 2981
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->startMusic()V

    .line 2983
    :cond_26
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->updateMusicUi()V

    .line 2984
    return-void
.end method

.method private chapterFile(I)Ljava/io/File;
    .registers 5

    .line 1305
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget-object v0, v0, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/folha/reader/Epub$Chapter;

    .line 1306
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    invoke-virtual {v1}, Lcom/folha/reader/Book;->contentDir()Ljava/io/File;

    move-result-object v1

    iget-object v2, p1, Lcom/folha/reader/Epub$Chapter;->href:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1307
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1e

    return-object v0

    .line 1308
    :cond_1e
    iget-object v1, p1, Lcom/folha/reader/Epub$Chapter;->href:Ljava/lang/String;

    iget-object p1, p1, Lcom/folha/reader/Epub$Chapter;->href:Ljava/lang/String;

    const/16 v2, 0x2f

    invoke-virtual {p1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->findByName(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 1309
    if-eqz p1, :cond_35

    move-object v0, p1

    :cond_35
    return-object v0
.end method

.method private clearTtsHighlight()V
    .registers 4

    .line 2697
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->cancelWordTask()V

    .line 2698
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsRangeSeen:Z

    .line 2699
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    const-string v1, "RC.clearHighlight()"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 2700
    :cond_12
    return-void
.end method

.method private closePanel()V
    .registers 5

    .line 1991
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->panelOpen:Z

    if-nez v0, :cond_5

    return-void

    .line 1992
    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->panelOpen:Z

    .line 1993
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/16 v2, 0x1a

    invoke-direct {p0, v2}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0xc8

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda57;

    invoke-direct {v2, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda57;-><init>(Lcom/folha/reader/ReaderActivity;)V

    .line 1994
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1995
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->scrim:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1996
    invoke-direct {p0, v0}, Lcom/folha/reader/ReaderActivity;->setBars(Z)V

    .line 1997
    return-void
.end method

.method private colorField(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    .registers 7

    .line 626
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 627
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 628
    const p2, -0x152032

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 629
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 630
    const/16 v1, 0xa

    invoke-direct {p0, v1}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 631
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 632
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 633
    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 634
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 635
    const p2, 0x66ffffff

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 636
    const-string p2, "#RRGGBB"

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 637
    const p2, 0x80001

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setInputType(I)V

    .line 638
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 639
    return-object v0
.end method

.method private countToken(Ljava/lang/String;Ljava/lang/String;)I
    .registers 9

    .line 2154
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 2155
    :goto_3
    invoke-virtual {p1, p2, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    if-ltz v1, :cond_3b

    .line 2156
    add-int/lit8 v3, v1, -0x1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v1, v4

    .line 2157
    const/4 v4, 0x1

    if-ltz v3, :cond_20

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isLetter(C)Z

    move-result v3

    if-nez v3, :cond_1e

    goto :goto_20

    :cond_1e
    move v3, v0

    goto :goto_21

    :cond_20
    :goto_20
    move v3, v4

    .line 2158
    :goto_21
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v1, v5, :cond_33

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->isLetter(C)Z

    move-result v5

    if-nez v5, :cond_32

    goto :goto_33

    :cond_32
    move v4, v0

    .line 2159
    :cond_33
    :goto_33
    if-eqz v3, :cond_39

    if-eqz v4, :cond_39

    add-int/lit8 v2, v2, 0x1

    .line 2160
    :cond_39
    nop

    .line 2161
    goto :goto_3

    .line 2162
    :cond_3b
    return v2
.end method

.method private currentVoiceLabel()Ljava/lang/String;
    .registers 2

    .line 2315
    :try_start_0
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_11

    .line 2316
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->getVoice()Landroid/speech/tts/Voice;

    move-result-object v0

    .line 2317
    if-eqz v0, :cond_11

    invoke-direct {p0, v0}, Lcom/folha/reader/ReaderActivity;->voiceLabel(Landroid/speech/tts/Voice;)Ljava/lang/String;

    move-result-object v0
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10} :catch_12

    return-object v0

    .line 2320
    :cond_11
    goto :goto_13

    .line 2319
    :catch_12
    move-exception v0

    .line 2321
    :goto_13
    const-string v0, "Autom\u00e1tica"

    return-object v0
.end method

.method private defaultCountry(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 2185
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_ee

    :cond_7
    goto/16 :goto_b7

    :sswitch_9
    const-string v0, "zh"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    const/16 p1, 0x8

    goto/16 :goto_b8

    :sswitch_15
    const-string v0, "tr"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    const/16 p1, 0xd

    goto/16 :goto_b8

    :sswitch_21
    const-string v0, "sv"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    const/16 p1, 0xf

    goto/16 :goto_b8

    :sswitch_2d
    const-string v0, "ru"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    const/16 p1, 0x9

    goto/16 :goto_b8

    :sswitch_39
    const-string v0, "pt"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    const/4 p1, 0x0

    goto/16 :goto_b8

    :sswitch_44
    const-string v0, "pl"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    const/16 p1, 0xe

    goto/16 :goto_b8

    :sswitch_50
    const-string v0, "nl"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    const/4 p1, 0x6

    goto :goto_b8

    :sswitch_5a
    const-string v0, "ko"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    const/16 p1, 0xa

    goto :goto_b8

    :sswitch_65
    const-string v0, "ja"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    const/4 p1, 0x7

    goto :goto_b8

    :sswitch_6f
    const-string v0, "it"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    const/4 p1, 0x5

    goto :goto_b8

    :sswitch_79
    const-string v0, "hi"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    const/16 p1, 0xc

    goto :goto_b8

    :sswitch_84
    const-string v0, "fr"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    const/4 p1, 0x3

    goto :goto_b8

    :sswitch_8e
    const-string v0, "es"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    const/4 p1, 0x2

    goto :goto_b8

    :sswitch_98
    const-string v0, "en"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    const/4 p1, 0x1

    goto :goto_b8

    :sswitch_a2
    const-string v0, "de"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    const/4 p1, 0x4

    goto :goto_b8

    :sswitch_ac
    const-string v0, "ar"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    const/16 p1, 0xb

    goto :goto_b8

    :goto_b7
    const/4 p1, -0x1

    :goto_b8
    packed-switch p1, :pswitch_data_130

    .line 2202
    const/4 p1, 0x0

    return-object p1

    .line 2201
    :pswitch_bd
    const-string p1, "SE"

    return-object p1

    .line 2200
    :pswitch_c0
    const-string p1, "PL"

    return-object p1

    .line 2199
    :pswitch_c3
    const-string p1, "TR"

    return-object p1

    .line 2198
    :pswitch_c6
    const-string p1, "IN"

    return-object p1

    .line 2197
    :pswitch_c9
    const-string p1, "SA"

    return-object p1

    .line 2196
    :pswitch_cc
    const-string p1, "KR"

    return-object p1

    .line 2195
    :pswitch_cf
    const-string p1, "RU"

    return-object p1

    .line 2194
    :pswitch_d2
    const-string p1, "CN"

    return-object p1

    .line 2193
    :pswitch_d5
    const-string p1, "JP"

    return-object p1

    .line 2192
    :pswitch_d8
    const-string p1, "NL"

    return-object p1

    .line 2191
    :pswitch_db
    const-string p1, "IT"

    return-object p1

    .line 2190
    :pswitch_de
    const-string p1, "DE"

    return-object p1

    .line 2189
    :pswitch_e1
    const-string p1, "FR"

    return-object p1

    .line 2188
    :pswitch_e4
    const-string p1, "ES"

    return-object p1

    .line 2187
    :pswitch_e7
    const-string p1, "US"

    return-object p1

    .line 2186
    :pswitch_ea
    const-string p1, "BR"

    return-object p1

    nop

    :sswitch_data_ee
    .sparse-switch
        0xc31 -> :sswitch_ac
        0xc81 -> :sswitch_a2
        0xca9 -> :sswitch_98
        0xcae -> :sswitch_8e
        0xccc -> :sswitch_84
        0xd01 -> :sswitch_79
        0xd2b -> :sswitch_6f
        0xd37 -> :sswitch_65
        0xd64 -> :sswitch_5a
        0xdbe -> :sswitch_50
        0xdfc -> :sswitch_44
        0xe04 -> :sswitch_39
        0xe43 -> :sswitch_2d
        0xe63 -> :sswitch_21
        0xe7e -> :sswitch_15
        0xf2e -> :sswitch_9
    .end sparse-switch

    :pswitch_data_130
    .packed-switch 0x0
        :pswitch_ea
        :pswitch_e7
        :pswitch_e4
        :pswitch_e1
        :pswitch_de
        :pswitch_db
        :pswitch_d8
        :pswitch_d5
        :pswitch_d2
        :pswitch_cf
        :pswitch_cc
        :pswitch_c9
        :pswitch_c6
        :pswitch_c3
        :pswitch_c0
        :pswitch_bd
    .end packed-switch
.end method

.method private deleteCustomTheme(I)V
    .registers 4

    .line 533
    sget-object v0, Lcom/folha/reader/Themes;->LIST:[Lcom/folha/reader/Themes$Theme;

    array-length v0, v0

    sub-int v0, p1, v0

    .line 534
    if-ltz v0, :cond_45

    invoke-static {}, Lcom/folha/reader/Themes;->custom()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_12

    goto :goto_45

    .line 535
    :cond_12
    invoke-static {}, Lcom/folha/reader/Themes;->custom()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 536
    invoke-static {p0}, Lcom/folha/reader/Themes;->saveCustom(Landroid/content/Context;)V

    .line 537
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v0, v0, Lcom/folha/reader/Prefs;->theme:I

    if-ne v0, p1, :cond_28

    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    const/4 v0, 0x0

    iput v0, p1, Lcom/folha/reader/Prefs;->theme:I

    goto :goto_36

    .line 538
    :cond_28
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v0, v0, Lcom/folha/reader/Prefs;->theme:I

    if-le v0, p1, :cond_36

    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v0, p1, Lcom/folha/reader/Prefs;->theme:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p1, Lcom/folha/reader/Prefs;->theme:I

    .line 539
    :cond_36
    :goto_36
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 540
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->buildThemes()V

    .line 541
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyThemeChrome()V

    .line 542
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyLive()V

    .line 543
    return-void

    .line 534
    :cond_45
    :goto_45
    return-void
.end method

.method private detectLanguageFromText()Ljava/lang/String;
    .registers 16

    .line 2104
    const-string v0, " "

    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_4
    invoke-direct {p0, v2}, Lcom/folha/reader/ReaderActivity;->chapterFile(I)Ljava/io/File;

    move-result-object v3

    .line 2105
    if-eqz v3, :cond_11a

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_12

    goto/16 :goto_11a

    .line 2106
    :cond_12
    new-instance v4, Ljava/lang/String;

    invoke-static {v3}, Lcom/folha/reader/Library;->readFile(Ljava/io/File;)[B

    move-result-object v3

    const-string v5, "UTF-8"

    invoke-direct {v4, v3, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 2107
    const-string v3, "<[^>]+>"

    invoke-virtual {v4, v3, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 2108
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x5dc0

    if-le v4, v5, :cond_35

    invoke-virtual {v3, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 2109
    :cond_35
    nop

    .line 2110
    move v4, v2

    move v5, v4

    move v6, v5

    move v7, v6

    move v8, v7

    move v9, v8

    move v10, v9

    move v11, v10

    move v12, v11

    :goto_3f
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v13

    if-ge v4, v13, :cond_8c

    .line 2111
    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v13

    invoke-static {v13}, Ljava/lang/Character$UnicodeBlock;->of(C)Ljava/lang/Character$UnicodeBlock;

    move-result-object v13

    .line 2112
    sget-object v14, Ljava/lang/Character$UnicodeBlock;->HIRAGANA:Ljava/lang/Character$UnicodeBlock;

    if-eq v13, v14, :cond_87

    sget-object v14, Ljava/lang/Character$UnicodeBlock;->KATAKANA:Ljava/lang/Character$UnicodeBlock;

    if-ne v13, v14, :cond_56

    goto :goto_87

    .line 2113
    :cond_56
    sget-object v14, Ljava/lang/Character$UnicodeBlock;->HANGUL_SYLLABLES:Ljava/lang/Character$UnicodeBlock;

    if-ne v13, v14, :cond_5d

    add-int/lit8 v6, v6, 0x1

    goto :goto_89

    .line 2114
    :cond_5d
    sget-object v14, Ljava/lang/Character$UnicodeBlock;->CJK_UNIFIED_IDEOGRAPHS:Ljava/lang/Character$UnicodeBlock;

    if-ne v13, v14, :cond_64

    add-int/lit8 v7, v7, 0x1

    goto :goto_89

    .line 2115
    :cond_64
    sget-object v14, Ljava/lang/Character$UnicodeBlock;->CYRILLIC:Ljava/lang/Character$UnicodeBlock;

    if-ne v13, v14, :cond_6b

    add-int/lit8 v8, v8, 0x1

    goto :goto_89

    .line 2116
    :cond_6b
    sget-object v14, Ljava/lang/Character$UnicodeBlock;->ARABIC:Ljava/lang/Character$UnicodeBlock;

    if-ne v13, v14, :cond_72

    add-int/lit8 v9, v9, 0x1

    goto :goto_89

    .line 2117
    :cond_72
    sget-object v14, Ljava/lang/Character$UnicodeBlock;->DEVANAGARI:Ljava/lang/Character$UnicodeBlock;

    if-ne v13, v14, :cond_79

    add-int/lit8 v10, v10, 0x1

    goto :goto_89

    .line 2118
    :cond_79
    sget-object v14, Ljava/lang/Character$UnicodeBlock;->GREEK:Ljava/lang/Character$UnicodeBlock;

    if-ne v13, v14, :cond_80

    add-int/lit8 v11, v11, 0x1

    goto :goto_89

    .line 2119
    :cond_80
    sget-object v14, Ljava/lang/Character$UnicodeBlock;->HEBREW:Ljava/lang/Character$UnicodeBlock;

    if-ne v13, v14, :cond_89

    add-int/lit8 v12, v12, 0x1

    goto :goto_89

    .line 2112
    :cond_87
    :goto_87
    add-int/lit8 v5, v5, 0x1

    .line 2110
    :cond_89
    :goto_89
    add-int/lit8 v4, v4, 0x1

    goto :goto_3f

    .line 2121
    :cond_8c
    const/16 v4, 0x14

    if-le v5, v4, :cond_93

    const-string v0, "ja"

    return-object v0

    .line 2122
    :cond_93
    if-le v6, v4, :cond_98

    const-string v0, "ko"

    return-object v0

    .line 2123
    :cond_98
    if-le v7, v4, :cond_9d

    const-string v0, "zh"

    return-object v0

    .line 2124
    :cond_9d
    if-le v8, v4, :cond_a2

    const-string v0, "ru"

    return-object v0

    .line 2125
    :cond_a2
    if-le v9, v4, :cond_a7

    const-string v0, "ar"

    return-object v0

    .line 2126
    :cond_a7
    if-le v10, v4, :cond_ac

    const-string v0, "hi"

    return-object v0

    .line 2127
    :cond_ac
    if-le v11, v4, :cond_b1

    const-string v0, "el"

    return-object v0

    .line 2128
    :cond_b1
    if-le v12, v4, :cond_b6

    const-string v0, "he"

    return-object v0

    .line 2129
    :cond_b6
    const-string v4, "pt"

    const-string v5, "de que n\u00e3o para com uma os as um se \u00e9 do da na por isso"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v6

    const-string v4, "en"

    const-string v5, "the of and to in that is it was for with as on this be"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v7

    const-string v4, "es"

    const-string v5, "el la de que y los las una por con para del se no"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v8

    const-string v4, "fr"

    const-string v5, "le la les de des et est une que pour dans du pas"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v9

    const-string v4, "de"

    const-string v5, "der die das und ist nicht ein eine mit von zu den"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v10

    const-string v4, "it"

    const-string v5, "il la che di e un una per con non del si"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v11

    filled-new-array/range {v6 .. v11}, [[Ljava/lang/String;

    move-result-object v4

    .line 2137
    nop

    .line 2138
    nop

    .line 2139
    move-object v7, v1

    move v5, v2

    move v6, v5

    :goto_ef
    const/4 v8, 0x6

    if-ge v5, v8, :cond_114

    aget-object v8, v4, v5

    .line 2140
    nop

    .line 2141
    const/4 v9, 0x1

    aget-object v9, v8, v9

    invoke-virtual {v9, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v9

    array-length v10, v9

    move v11, v2

    move v12, v11

    :goto_ff
    if-ge v11, v10, :cond_10b

    aget-object v13, v9, v11

    invoke-direct {p0, v3, v13}, Lcom/folha/reader/ReaderActivity;->countToken(Ljava/lang/String;Ljava/lang/String;)I

    move-result v13

    add-int/2addr v12, v13

    add-int/lit8 v11, v11, 0x1

    goto :goto_ff

    .line 2142
    :cond_10b
    if-le v12, v6, :cond_111

    .line 2143
    nop

    .line 2144
    aget-object v7, v8, v2
    :try_end_110
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_110} :catch_11b

    move v6, v12

    .line 2139
    :cond_111
    add-int/lit8 v5, v5, 0x1

    goto :goto_ef

    .line 2147
    :cond_114
    const/16 v0, 0x8

    if-lt v6, v0, :cond_119

    move-object v1, v7

    :cond_119
    return-object v1

    .line 2105
    :cond_11a
    :goto_11a
    return-object v1

    .line 2148
    :catch_11b
    move-exception v0

    .line 2149
    return-object v1
.end method

.method private dp(I)I
    .registers 3

    .line 3149
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private effectiveEngine()Ljava/lang/String;
    .registers 3

    .line 2886
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object v0, v0, Lcom/folha/reader/Prefs;->ttsEngine:Ljava/lang/String;

    if-nez v0, :cond_9

    const-string v0, ""

    goto :goto_d

    :cond_9
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object v0, v0, Lcom/folha/reader/Prefs;->ttsEngine:Ljava/lang/String;

    .line 2887
    :goto_d
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1a

    invoke-direct {p0, v0}, Lcom/folha/reader/ReaderActivity;->engineInstalled(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1a

    return-object v0

    .line 2888
    :cond_1a
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->autoEnginePackage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private effectiveLanguage()Ljava/lang/String;
    .registers 3

    .line 2095
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget-object v0, v0, Lcom/folha/reader/Book;->lang:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/folha/reader/ReaderActivity;->normalizeLanguage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_f

    :cond_d
    const-string v0, ""

    .line 2096
    :goto_f
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_16

    return-object v0

    .line 2097
    :cond_16
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->detectLanguageFromText()Ljava/lang/String;

    move-result-object v0

    .line 2098
    if-eqz v0, :cond_1d

    return-object v0

    .line 2099
    :cond_1d
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private engineInstalled(Ljava/lang/String;)Z
    .registers 5

    .line 2868
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->ttsEngineList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 2869
    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    return v2

    .line 2870
    :cond_1e
    goto :goto_8

    .line 2871
    :cond_1f
    const/4 p1, 0x0

    return p1
.end method

.method private engineLabel()Ljava/lang/String;
    .registers 8

    .line 2892
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->effectiveEngine()Ljava/lang/String;

    move-result-object v0

    .line 2893
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    const-string v0, "Padr\u00e3o do sistema"

    return-object v0

    .line 2894
    :cond_d
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object v1, v1, Lcom/folha/reader/Prefs;->ttsEngine:Ljava/lang/String;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_21

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object v1, v1, Lcom/folha/reader/Prefs;->ttsEngine:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21

    move v1, v2

    goto :goto_22

    :cond_21
    move v1, v3

    .line 2895
    :goto_22
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->ttsEngineList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    .line 2896
    aget-object v6, v5, v2

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_59

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v2, v5, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v1, :cond_4e

    const-string v1, ""

    goto :goto_50

    :cond_4e
    const-string v1, " (auto)"

    :goto_50
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2897
    :cond_59
    goto :goto_2a

    .line 2898
    :cond_5a
    return-object v0
.end method

.method private engineLocales()Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/Locale;",
            ">;"
        }
    .end annotation

    .line 2902
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2903
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v1, :cond_79

    .line 2905
    :try_start_9
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v1}, Landroid/speech/tts/TextToSpeech;->getVoices()Ljava/util/Set;

    move-result-object v1

    .line 2906
    if-eqz v1, :cond_77

    .line 2907
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_15
    :goto_15
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_77

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/speech/tts/Voice;

    .line 2908
    if-eqz v2, :cond_15

    invoke-virtual {v2}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v3

    if-nez v3, :cond_2a

    goto :goto_15

    .line 2909
    :cond_2a
    invoke-virtual {v2}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v2

    .line 2910
    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_15

    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3f

    goto :goto_15

    .line 2911
    :cond_3f
    nop

    .line 2912
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_44
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_70

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Locale;

    .line 2913
    invoke-virtual {v4}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6f

    .line 2914
    invoke-virtual {v4}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6f

    .line 2915
    nop

    .line 2916
    const/4 v3, 0x1

    goto :goto_71

    .line 2918
    :cond_6f
    goto :goto_44

    .line 2912
    :cond_70
    const/4 v3, 0x0

    .line 2919
    :goto_71
    if-nez v3, :cond_76

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_76} :catch_78

    .line 2920
    :cond_76
    goto :goto_15

    .line 2923
    :cond_77
    goto :goto_79

    .line 2922
    :catch_78
    move-exception v1

    .line 2925
    :cond_79
    :goto_79
    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda87;

    invoke-direct {v1}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda87;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 2927
    return-object v0
.end method

.method private enterFullscreen()V
    .registers 4

    .line 3012
    :try_start_0
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, -0x80000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 3013
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, -0x50914

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 3014
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 3015
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_32

    .line 3016
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 3017
    const/4 v1, 0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 3019
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 3021
    :cond_32
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_5b

    .line 3022
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 3023
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    .line 3024
    if-eqz v0, :cond_5a

    .line 3025
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v2

    or-int/2addr v1, v2

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    .line 3026
    const/4 v1, 0x2

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    .line 3028
    :cond_5a
    goto :goto_68

    .line 3029
    :cond_5b
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_68
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_68} :catch_69

    .line 3035
    :goto_68
    goto :goto_6a

    .line 3034
    :catch_69
    move-exception v0

    .line 3036
    :goto_6a
    return-void
.end method

.method private findByName(Ljava/lang/String;)Ljava/io/File;
    .registers 4

    .line 1313
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    invoke-virtual {v0}, Lcom/folha/reader/Book;->contentDir()Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, p1, v1}, Lcom/folha/reader/ReaderActivity;->findIn(Ljava/io/File;Ljava/lang/String;I)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method private findIn(Ljava/io/File;Ljava/lang/String;I)Ljava/io/File;
    .registers 10

    .line 1317
    const/4 v0, 0x4

    const/4 v1, 0x0

    if-le p3, v0, :cond_5

    return-object v1

    .line 1318
    :cond_5
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 1319
    if-nez p1, :cond_c

    return-object v1

    .line 1320
    :cond_c
    array-length v0, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_f
    if-ge v3, v0, :cond_27

    aget-object v4, p1, v3

    .line 1321
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_24

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_24

    return-object v4

    .line 1320
    :cond_24
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    .line 1323
    :cond_27
    array-length v0, p1

    :goto_28
    if-ge v2, v0, :cond_3e

    aget-object v3, p1, v2

    .line 1324
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_3b

    .line 1325
    add-int/lit8 v4, p3, 0x1

    invoke-direct {p0, v3, p2, v4}, Lcom/folha/reader/ReaderActivity;->findIn(Ljava/io/File;Ljava/lang/String;I)Ljava/io/File;

    move-result-object v3

    .line 1326
    if-eqz v3, :cond_3b

    return-object v3

    .line 1323
    :cond_3b
    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    .line 1329
    :cond_3e
    return-object v1
.end method

.method private fmt(ILjava/lang/String;)Ljava/lang/String;
    .registers 12

    .line 972
    const-string v0, "x"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "%.2f"

    const/16 v2, 0x2c

    const/16 v3, 0x2e

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    if-eqz v0, :cond_27

    .line 973
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p2

    int-to-double v6, p1

    div-double/2addr v6, v4

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p2, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 975
    :cond_27
    const-string v0, "em"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v6, " em"

    if-eqz v0, :cond_5b

    .line 976
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    int-to-double v7, p1

    div-double/2addr v7, v4

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "%.1f"

    invoke-static {v0, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 978
    :cond_5b
    const-string v0, "es"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8b

    .line 979
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    int-to-double v7, p1

    div-double/2addr v7, v4

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 981
    :cond_8b
    const-string v0, "%"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a5

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 982
    :cond_a5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private fontFileFor(Ljava/lang/String;)Ljava/io/File;
    .registers 6

    .line 666
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x5

    sparse-switch v0, :sswitch_data_196

    :cond_8
    goto/16 :goto_b8

    :sswitch_a
    const-string v0, "dejavuserif"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v0, 0xc

    goto/16 :goto_b9

    :sswitch_16
    const-string v0, "notomono"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v0, 0xe

    goto/16 :goto_b9

    :sswitch_22
    const-string v0, "helvetica"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v0, 0x8

    goto/16 :goto_b9

    :sswitch_2e
    const-string v0, "literata"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    goto/16 :goto_b9

    :sswitch_39
    const-string v0, "palatino"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    move v0, v1

    goto/16 :goto_b9

    :sswitch_44
    const-string v0, "courier"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v0, 0xa

    goto/16 :goto_b9

    :sswitch_50
    const-string v0, "atkinson"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x3

    goto :goto_b9

    :sswitch_5a
    const-string v0, "times"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x7

    goto :goto_b9

    :sswitch_64
    const-string v0, "bookman"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x6

    goto :goto_b9

    :sswitch_6e
    const-string v0, "sans"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x2

    goto :goto_b9

    :sswitch_78
    const-string v0, "lora"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_b9

    :sswitch_82
    const-string v0, "c059"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x4

    goto :goto_b9

    :sswitch_8c
    const-string v0, "dejavusans"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v0, 0xd

    goto :goto_b9

    :sswitch_97
    const-string v0, "narrow"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v0, 0x9

    goto :goto_b9

    :sswitch_a2
    const-string v0, "gothic"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v0, 0xb

    goto :goto_b9

    :sswitch_ad
    const-string v0, "custom"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v0, 0xf

    goto :goto_b9

    :goto_b8
    const/4 v0, -0x1

    :goto_b9
    packed-switch v0, :pswitch_data_1d8

    .line 684
    const-string v0, "user:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_195

    .line 685
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v3, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 686
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_194

    move-object v2, v0

    goto/16 :goto_194

    .line 682
    :pswitch_db
    invoke-static {p0}, Lcom/folha/reader/Library;->customFont(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    return-object p1

    .line 681
    :pswitch_e0
    new-instance p1, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const-string v1, "NotoSansMono-Regular.ttf"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    .line 680
    :pswitch_ec
    new-instance p1, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const-string v1, "DejaVuSans.ttf"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    .line 679
    :pswitch_f8
    new-instance p1, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const-string v1, "DejaVuSerif.ttf"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    .line 678
    :pswitch_104
    new-instance p1, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const-string v1, "URWGothic-Book.otf"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    .line 677
    :pswitch_110
    new-instance p1, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const-string v1, "NimbusMonoPS-Regular.otf"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    .line 676
    :pswitch_11c
    new-instance p1, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const-string v1, "NimbusSansNarrow-Regular.otf"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    .line 675
    :pswitch_128
    new-instance p1, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const-string v1, "NimbusSans-Regular.otf"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    .line 674
    :pswitch_134
    new-instance p1, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const-string v1, "NimbusRoman-Regular.otf"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    .line 673
    :pswitch_140
    new-instance p1, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const-string v1, "URWBookman-Light.otf"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    .line 672
    :pswitch_14c
    new-instance p1, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const-string v1, "P052-Roman.otf"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    .line 671
    :pswitch_158
    new-instance p1, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const-string v1, "C059-Roman.otf"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    .line 670
    :pswitch_164
    new-instance p1, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const-string v1, "Atkinson.ttf"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    .line 669
    :pswitch_170
    new-instance p1, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const-string v1, "SourceSans3.ttf"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    .line 668
    :pswitch_17c
    new-instance p1, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const-string v1, "Lora.ttf"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    .line 667
    :pswitch_188
    new-instance p1, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const-string v1, "Literata.ttf"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    .line 686
    :cond_194
    :goto_194
    return-object v2

    .line 688
    :cond_195
    return-object v2

    :sswitch_data_196
    .sparse-switch
        -0x5069748f -> :sswitch_ad
        -0x49ea588a -> :sswitch_a2
        -0x3ebe77a5 -> :sswitch_97
        -0x35d4a4b6 -> :sswitch_8c
        0x2dbb91 -> :sswitch_82
        0x32c6f2 -> :sswitch_78
        0x35c093 -> :sswitch_6e
        0x3db15d1 -> :sswitch_64
        0x6940746 -> :sswitch_5a
        0x1136c6b5 -> :sswitch_50
        0x3918fe2d -> :sswitch_44
        0x3b98b31c -> :sswitch_39
        0x5123f68a -> :sswitch_2e
        0x57e63c91 -> :sswitch_22
        0x5ed68cdf -> :sswitch_16
        0x7b41eda6 -> :sswitch_a
    .end sparse-switch

    :pswitch_data_1d8
    .packed-switch 0x0
        :pswitch_188
        :pswitch_17c
        :pswitch_170
        :pswitch_164
        :pswitch_158
        :pswitch_14c
        :pswitch_140
        :pswitch_134
        :pswitch_128
        :pswitch_11c
        :pswitch_110
        :pswitch_104
        :pswitch_f8
        :pswitch_ec
        :pswitch_e0
        :pswitch_db
    .end packed-switch
.end method

.method private fontLabel(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 792
    const/4 v0, 0x0

    if-eqz p1, :cond_23

    const-string v1, "user:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_23

    .line 793
    const/4 v1, 0x5

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 794
    const-string v1, ".ttf"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x4

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_22
    return-object p1

    .line 796
    :cond_23
    nop

    :goto_24
    sget-object v1, Lcom/folha/reader/Prefs;->FONT_KEYS:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_3b

    .line 797
    sget-object v1, Lcom/folha/reader/Prefs;->FONT_KEYS:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_38

    sget-object p1, Lcom/folha/reader/Prefs;->FONT_LABELS:[Ljava/lang/String;

    aget-object p1, p1, v0

    return-object p1

    .line 796
    :cond_38
    add-int/lit8 v0, v0, 0x1

    goto :goto_24

    .line 799
    :cond_3b
    const-string p1, "Sistema"

    return-object p1
.end method

.method private handleSelection(Ljava/lang/String;)V
    .registers 10

    .line 1620
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1621
    const-string p1, "action"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1622
    const-string v1, "text"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 1623
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1c

    return-void

    .line 1624
    :cond_1c
    const-string v1, "page"

    iget v2, p0, Lcom/folha/reader/ReaderActivity;->page:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 1625
    const-string v1, "pages"

    iget v2, p0, Lcom/folha/reader/ReaderActivity;->pages:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 1626
    const-string v0, "mark"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    const-string v4, ""

    const/4 v5, 0x0

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/folha/reader/ReaderActivity;->addAnnotation(Ljava/lang/String;Ljava/lang/String;III)V

    move-object v2, p0

    goto :goto_5e

    .line 1627
    :cond_42
    const-string v0, "quote"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    const-string v4, ""
    :try_end_4c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4c} :catch_61

    const/4 v5, 0x2

    move-object v2, p0

    :try_start_4e
    invoke-direct/range {v2 .. v7}, Lcom/folha/reader/ReaderActivity;->addAnnotation(Ljava/lang/String;Ljava/lang/String;III)V

    goto :goto_5e

    .line 1628
    :cond_52
    move-object v2, p0

    const-string v0, "note"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5e

    invoke-direct {p0, v3, v6, v7}, Lcom/folha/reader/ReaderActivity;->showNoteDialog(Ljava/lang/String;II)V
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_4e .. :try_end_5e} :catch_5f

    .line 1630
    :cond_5e
    :goto_5e
    goto :goto_63

    .line 1629
    :catch_5f
    move-exception v0

    goto :goto_63

    :catch_61
    move-exception v0

    move-object v2, p0

    .line 1631
    :goto_63
    return-void
.end method

.method private handleTtsScrub(Ljava/lang/String;Z)V
    .registers 8

    .line 2711
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-nez v0, :cond_5

    return-void

    .line 2714
    :cond_5
    :try_start_5
    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_9} :catch_75

    .line 2717
    nop

    .line 2718
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 2719
    iget v0, p0, Lcom/folha/reader/ReaderActivity;->lastTtsLen:I

    int-to-float v0, v0

    mul-float/2addr p1, v0

    float-to-int p1, p1

    .line 2720
    const/4 v0, 0x1

    if-nez p2, :cond_5b

    .line 2721
    iget-object p2, p0, Lcom/folha/reader/ReaderActivity;->ttsWords:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_5a

    .line 2722
    nop

    .line 2723
    const/4 p2, 0x0

    move v1, p2

    move v2, v1

    :goto_29
    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->ttsWords:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_43

    .line 2724
    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->ttsWords:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    aget v3, v3, p2

    if-gt v3, p1, :cond_43

    .line 2723
    add-int/lit8 v2, v1, 0x1

    move v4, v2

    move v2, v1

    move v1, v4

    goto :goto_29

    .line 2727
    :cond_43
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->ttsWords:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    aget p1, p1, p2

    iget-object p2, p0, Lcom/folha/reader/ReaderActivity;->ttsWords:Ljava/util/List;

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [I

    aget p2, p2, v0

    invoke-direct {p0, p1, p2}, Lcom/folha/reader/ReaderActivity;->highlightRange(II)V

    .line 2729
    :cond_5a
    return-void

    .line 2731
    :cond_5b
    iput p1, p0, Lcom/folha/reader/ReaderActivity;->ttsSeek:I

    .line 2732
    const-string p1, ""

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity;->lastTtsText:Ljava/lang/String;

    .line 2733
    iget p1, p0, Lcom/folha/reader/ReaderActivity;->ttsToken:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/folha/reader/ReaderActivity;->ttsToken:I

    .line 2735
    :try_start_66
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz p1, :cond_6f

    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {p1}, Landroid/speech/tts/TextToSpeech;->stop()I
    :try_end_6f
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_6f} :catch_70

    .line 2737
    :cond_6f
    goto :goto_71

    .line 2736
    :catch_70
    move-exception p1

    .line 2738
    :goto_71
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->speakCurrentPage()V

    .line 2739
    return-void

    .line 2715
    :catch_75
    move-exception p1

    .line 2716
    return-void
.end method

.method private handleUrl(Ljava/lang/String;)Z
    .registers 7

    .line 250
    const/4 v0, 0x1

    :try_start_1
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 251
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_9} :catch_9e

    const-string v2, ""

    if-nez v1, :cond_f

    move-object v1, v2

    goto :goto_13

    :cond_f
    :try_start_f
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    .line 252
    :goto_13
    const-string v3, "file"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_69

    .line 253
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_24

    goto :goto_28

    :cond_24
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    :goto_28
    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 254
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->currentFile:Ljava/io/File;

    const/4 v2, 0x0

    if-eqz p1, :cond_41

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->currentFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_41

    return v2

    .line 255
    :cond_41
    move p1, v2

    :goto_42
    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget-object v3, v3, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge p1, v3, :cond_68

    .line 256
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->chapterFile(I)Ljava/io/File;

    move-result-object v3

    .line 257
    if-eqz v3, :cond_65

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_65

    .line 258
    const/4 v1, 0x0

    invoke-direct {p0, p1, v1}, Lcom/folha/reader/ReaderActivity;->loadChapter(IF)V

    .line 259
    return v0

    .line 255
    :cond_65
    add-int/lit8 p1, p1, 0x1

    goto :goto_42

    .line 262
    :cond_68
    return v2

    .line 264
    :cond_69
    const-string v2, "http"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_93

    const-string v2, "https"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_93

    const-string v2, "mailto"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_93

    const-string v2, "tel"

    .line 265
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_93

    const-string v2, "geo"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_92

    goto :goto_93

    .line 269
    :cond_92
    return v0

    .line 266
    :cond_93
    :goto_93
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v1}, Lcom/folha/reader/ReaderActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_9d
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_9d} :catch_9e

    .line 267
    return v0

    .line 270
    :catch_9e
    move-exception p1

    .line 271
    return v0
.end method

.method private hex(I)Ljava/lang/String;
    .registers 4

    .line 1419
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const v1, 0xffffff

    and-int/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "#%06X"

    invoke-static {v0, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private hideGestureHintDelayed()V
    .registers 5

    .line 2829
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->gestureHint:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 2830
    :cond_5
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->hintHide:Ljava/lang/Runnable;

    if-nez v0, :cond_10

    .line 2831
    new-instance v0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda58;

    invoke-direct {v0, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda58;-><init>(Lcom/folha/reader/ReaderActivity;)V

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->hintHide:Ljava/lang/Runnable;

    .line 2834
    :cond_10
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->hintHide:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2835
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->hintHide:Ljava/lang/Runnable;

    const-wide/16 v2, 0x384

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2836
    return-void
.end method

.method private highlightRange(II)V
    .registers 6

    .line 2685
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_5

    return-void

    .line 2686
    :cond_5
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RC.highlightRange("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ","

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 2687
    return-void
.end method

.method private inject()V
    .registers 4

    .line 1356
    :try_start_0
    iget v0, p0, Lcom/folha/reader/ReaderActivity;->pendingRatio:F

    invoke-direct {p0, v0}, Lcom/folha/reader/ReaderActivity;->settingsJson(F)Ljava/lang/String;

    move-result-object v0

    .line 1357
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "try{"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->js:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\nRC.boot("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->css:Ljava/lang/String;

    invoke-static {v2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ");}catch(e){try{Folha.error(String(e&&e.stack||e));}catch(_){}}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1358
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_45} :catch_46

    .line 1361
    goto :goto_4e

    .line 1359
    :catch_46
    move-exception v0

    .line 1360
    const-string v1, "Folha"

    const-string v2, "inject"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1362
    :goto_4e
    return-void
.end method

.method private jsonUnquote(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 2808
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 2810
    :cond_4
    :try_start_4
    new-instance v1, Lorg/json/JSONTokener;

    invoke-direct {v1, p1}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object v1

    .line 2811
    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_14

    check-cast v1, Ljava/lang/String;

    return-object v1

    .line 2812
    :cond_14
    sget-object v2, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    if-ne v1, v2, :cond_19

    return-object v0

    .line 2813
    :cond_19
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_1d} :catch_1e

    return-object p1

    .line 2814
    :catch_1e
    move-exception v0

    .line 2815
    return-object p1
.end method

.method static synthetic lambda$buildFonts$30(Ljava/io/File;Ljava/lang/String;)Z
    .registers 2

    .line 723
    const-string p0, "user-"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_12

    const-string p0, ".ttf"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method static synthetic lambda$buildFonts$31(Ljava/io/File;Ljava/io/File;)I
    .registers 2

    .line 725
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$engineLocales$88(Ljava/util/Locale;Ljava/util/Locale;)I
    .registers 3

    .line 2925
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/Locale;->getDisplayName(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 2926
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/Locale;->getDisplayName(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    .line 2925
    return p0
.end method

.method static synthetic lambda$setupPanelTabs$71(Landroid/view/GestureDetector;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 3

    .line 1903
    invoke-virtual {p0, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 1904
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$showNoteDialog$65(Landroid/app/Dialog;Landroid/view/View;)V
    .registers 2

    .line 1684
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method private loadChapter(IF)V
    .registers 5

    .line 1333
    if-ltz p1, :cond_b6

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget-object v0, v0, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_e

    goto/16 :goto_b6

    .line 1334
    :cond_e
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz v0, :cond_19

    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsAdvancingChapter:Z

    if-nez v0, :cond_19

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->stopTts()V

    .line 1335
    :cond_19
    iput p1, p0, Lcom/folha/reader/ReaderActivity;->chapter:I

    .line 1336
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iput p2, p0, Lcom/folha/reader/ReaderActivity;->pendingRatio:F

    .line 1337
    const/4 p2, 0x1

    iput p2, p0, Lcom/folha/reader/ReaderActivity;->page:I

    .line 1338
    iput p2, p0, Lcom/folha/reader/ReaderActivity;->pages:I

    .line 1339
    iget p2, p0, Lcom/folha/reader/ReaderActivity;->pendingRatio:F

    iput p2, p0, Lcom/folha/reader/ReaderActivity;->ratio:F

    .line 1340
    iget-object p2, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget-object p2, p2, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/folha/reader/Epub$Chapter;

    .line 1341
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->barTitle:Landroid/widget/TextView;

    iget-object p2, p2, Lcom/folha/reader/Epub$Chapter;->title:Ljava/lang/String;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1342
    iget-object p2, p0, Lcom/folha/reader/ReaderActivity;->chapterLabel:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cap\u00edtulo "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v1, p1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " de "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget-object v1, v1, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1343
    iget-object p2, p0, Lcom/folha/reader/ReaderActivity;->pageLabel:Landroid/widget/TextView;

    const-string v0, ""

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1344
    iget-object p2, p0, Lcom/folha/reader/ReaderActivity;->percentLabel:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->overallPercent()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1345
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->chapterFile(I)Ljava/io/File;

    move-result-object p1

    .line 1346
    iput-object p1, p0, Lcom/folha/reader/ReaderActivity;->currentFile:Ljava/io/File;

    .line 1347
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-nez p2, :cond_a8

    .line 1348
    const-string p1, "Cap\u00edtulo n\u00e3o encontrado no arquivo"

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1349
    return-void

    .line 1351
    :cond_a8
    iget-object p2, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 1352
    return-void

    .line 1333
    :cond_b6
    :goto_b6
    return-void
.end method

.method private markdownNotes()Ljava/lang/String;
    .registers 10

    .line 1736
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1737
    const-string v1, "# Notas \u2014 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    if-eqz v2, :cond_14

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget-object v2, v2, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    goto :goto_16

    :cond_14
    const-string v2, ""

    :goto_16
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1738
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->annotations()Lorg/json/JSONArray;

    move-result-object v1

    .line 1739
    const/4 v3, 0x0

    :goto_24
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_77

    .line 1740
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 1741
    if-nez v4, :cond_31

    goto :goto_74

    .line 1742
    :cond_31
    const-string v5, "> "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "t"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "\n"

    const-string v8, "\n> "

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1743
    const-string v5, "n"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1744
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_5f

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1745
    :cond_5f
    const-string v5, "_p\u00e1gina "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "p"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "_\n\n---\n\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1739
    :goto_74
    add-int/lit8 v3, v3, 0x1

    goto :goto_24

    .line 1747
    :cond_77
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private normalizeLanguage(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 2079
    const-string v0, ""

    if-nez p1, :cond_5

    return-object v0

    .line 2080
    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x5f

    const/16 v2, 0x2d

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    .line 2081
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1e

    return-object v0

    .line 2082
    :cond_1e
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 2083
    const/4 v2, 0x0

    if-lez v1, :cond_2a

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_2b

    :cond_2a
    move-object v3, p1

    .line 2084
    :goto_2b
    if-lez v1, :cond_31

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 2085
    :cond_31
    nop

    :goto_32
    add-int/lit8 p1, v2, 0x1

    sget-object v1, Lcom/folha/reader/ReaderActivity;->LANG_CODES_3:[Ljava/lang/String;

    array-length v1, v1

    if-ge p1, v1, :cond_4b

    .line 2086
    sget-object v1, Lcom/folha/reader/ReaderActivity;->LANG_CODES_3:[Ljava/lang/String;

    aget-object v1, v1, v2

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_48

    .line 2087
    sget-object v1, Lcom/folha/reader/ReaderActivity;->LANG_CODES_3:[Ljava/lang/String;

    aget-object v3, v1, p1

    .line 2088
    goto :goto_4b

    .line 2085
    :cond_48
    add-int/lit8 v2, v2, 0x2

    goto :goto_32

    .line 2091
    :cond_4b
    :goto_4b
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private onPageSpoken()V
    .registers 3

    .line 2742
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->clearTtsHighlight()V

    .line 2743
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsAwaiting:Z

    .line 2744
    iput v0, p0, Lcom/folha/reader/ReaderActivity;->ttsAttempts:I

    .line 2745
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->ttsWantSpeak:Z

    .line 2746
    iput v0, p0, Lcom/folha/reader/ReaderActivity;->ttsAdvanceTries:I

    .line 2747
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->advanceTtsPage()V

    .line 2748
    return-void
.end method

.method private onReaderState(Ljava/lang/String;)V
    .registers 7

    .line 1430
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1431
    const-string p1, "page"

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iget v3, p0, Lcom/folha/reader/ReaderActivity;->page:I

    iput v3, p0, Lcom/folha/reader/ReaderActivity;->ttsPrevPage:I

    iput p1, p0, Lcom/folha/reader/ReaderActivity;->page:I

    .line 1432
    const-string p1, "pages"

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/folha/reader/ReaderActivity;->pages:I

    .line 1433
    const-string p1, "ratio"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, p1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    double-to-float p1, v2

    iput p1, p0, Lcom/folha/reader/ReaderActivity;->ratio:F

    .line 1434
    iget-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->seeking:Z

    const/4 v2, 0x0

    if-nez p1, :cond_4d

    .line 1435
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->seek:Landroid/widget/SeekBar;

    iget v3, p0, Lcom/folha/reader/ReaderActivity;->pages:I

    sub-int/2addr v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/widget/SeekBar;->setMax(I)V

    .line 1436
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->seek:Landroid/widget/SeekBar;

    iget v3, p0, Lcom/folha/reader/ReaderActivity;->pages:I

    sub-int/2addr v3, v1

    iget v4, p0, Lcom/folha/reader/ReaderActivity;->page:I

    sub-int/2addr v4, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1438
    :cond_4d
    const-string p1, "scroll"

    invoke-virtual {v0, p1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_77

    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->pageLabel:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, p0, Lcom/folha/reader/ReaderActivity;->ratio:F

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "% do cap\u00edtulo"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_9d

    .line 1439
    :cond_77
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->pageLabel:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "P\u00e1gina "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/folha/reader/ReaderActivity;->page:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " de "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/folha/reader/ReaderActivity;->pages:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1440
    :goto_9d
    iget p1, p0, Lcom/folha/reader/ReaderActivity;->page:I

    if-gt p1, v1, :cond_a7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/folha/reader/ReaderActivity;->chapterOpenedAt:J

    .line 1441
    :cond_a7
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->updateChapterEstimate()V

    .line 1442
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->overallPercent()I

    move-result p1

    .line 1443
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->percentLabel:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "%"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1444
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iput p1, v0, Lcom/folha/reader/Book;->percent:I

    .line 1445
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget v0, p0, Lcom/folha/reader/ReaderActivity;->chapter:I

    iput v0, p1, Lcom/folha/reader/Book;->lastChapter:I

    .line 1446
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget v0, p0, Lcom/folha/reader/ReaderActivity;->ratio:F

    iput v0, p1, Lcom/folha/reader/Book;->lastRatio:F

    .line 1447
    iget-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz p1, :cond_eb

    iget-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->ttsWantSpeak:Z

    if-nez p1, :cond_e4

    iget p1, p0, Lcom/folha/reader/ReaderActivity;->page:I

    iget v3, p0, Lcom/folha/reader/ReaderActivity;->ttsPrevPage:I

    if-eq p1, v3, :cond_eb

    :cond_e4
    iput-boolean v2, p0, Lcom/folha/reader/ReaderActivity;->ttsWantSpeak:Z

    .line 1449
    const-wide/16 v0, 0x17c

    invoke-direct {p0, v0, v1}, Lcom/folha/reader/ReaderActivity;->speakSoon(J)V
    :try_end_eb
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_eb} :catch_ec

    .line 1452
    :cond_eb
    goto :goto_ed

    .line 1451
    :catch_ec
    move-exception p1

    .line 1453
    :goto_ed
    return-void
.end method

.method private onTtsDone(Ljava/lang/String;)V
    .registers 4

    .line 2703
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-nez v0, :cond_5

    return-void

    .line 2704
    :cond_5
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->ttsIdToken(Ljava/lang/String;)I

    move-result p1

    .line 2705
    if-ltz p1, :cond_10

    iget v0, p0, Lcom/folha/reader/ReaderActivity;->ttsToken:I

    if-eq p1, v0, :cond_10

    return-void

    .line 2706
    :cond_10
    iget p1, p0, Lcom/folha/reader/ReaderActivity;->ttsDoneCount:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lcom/folha/reader/ReaderActivity;->ttsDoneCount:I

    .line 2707
    iget p1, p0, Lcom/folha/reader/ReaderActivity;->ttsDoneCount:I

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->ttsChunks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    if-lt p1, v0, :cond_27

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->onPageSpoken()V

    .line 2708
    :cond_27
    return-void
.end method

.method private onTtsError(Ljava/lang/String;)V
    .registers 5

    .line 2788
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-nez v0, :cond_5

    return-void

    .line 2789
    :cond_5
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->ttsIdToken(Ljava/lang/String;)I

    move-result p1

    .line 2790
    if-ltz p1, :cond_10

    iget v0, p0, Lcom/folha/reader/ReaderActivity;->ttsToken:I

    if-eq p1, v0, :cond_10

    return-void

    .line 2791
    :cond_10
    iget p1, p0, Lcom/folha/reader/ReaderActivity;->ttsDoneCount:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iput p1, p0, Lcom/folha/reader/ReaderActivity;->ttsDoneCount:I

    .line 2792
    iget p1, p0, Lcom/folha/reader/ReaderActivity;->ttsDoneCount:I

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->ttsChunks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-ge p1, v1, :cond_25

    return-void

    .line 2793
    :cond_25
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->clearTtsHighlight()V

    .line 2794
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->ttsAwaiting:Z

    .line 2795
    iget v1, p0, Lcom/folha/reader/ReaderActivity;->ttsAttempts:I

    if-ge v1, v0, :cond_41

    .line 2796
    iget p1, p0, Lcom/folha/reader/ReaderActivity;->ttsAttempts:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/folha/reader/ReaderActivity;->ttsAttempts:I

    .line 2797
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda35;

    invoke-direct {v0, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda35;-><init>(Lcom/folha/reader/ReaderActivity;)V

    const-wide/16 v1, 0x12c

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_4f

    .line 2801
    :cond_41
    iput p1, p0, Lcom/folha/reader/ReaderActivity;->ttsAttempts:I

    .line 2802
    const-string v0, "N\u00e3o foi poss\u00edvel reproduzir a voz"

    invoke-static {p0, v0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2803
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->stopTts()V

    .line 2805
    :goto_4f
    return-void
.end method

.method private onTtsInit(I)V
    .registers 3

    .line 2057
    const/4 v0, 0x0

    if-nez p1, :cond_9

    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz p1, :cond_9

    const/4 p1, 0x1

    goto :goto_a

    :cond_9
    move p1, v0

    :goto_a
    iput-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->ttsReady:Z

    .line 2058
    iget-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->ttsReady:Z

    if-nez p1, :cond_23

    .line 2059
    iget-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz p1, :cond_22

    .line 2060
    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    .line 2061
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->updateTtsButton()V

    .line 2062
    const-string p1, "Voz indispon\u00edvel neste aparelho"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2064
    :cond_22
    return-void

    .line 2066
    :cond_23
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyTtsLanguage()V

    .line 2067
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->ttsVoiceVal:Landroid/widget/TextView;

    if-eqz p1, :cond_33

    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->ttsVoiceVal:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->currentVoiceLabel()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2068
    :cond_33
    iget-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz p1, :cond_3a

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->speakCurrentPage()V

    .line 2069
    :cond_3a
    return-void
.end method

.method private onTtsRange(Ljava/lang/String;II)V
    .registers 5

    .line 2665
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsChunkBase:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 2666
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz v0, :cond_29

    if-nez p1, :cond_f

    goto :goto_29

    .line 2667
    :cond_f
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsRangeSeen:Z

    .line 2668
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->cancelWordTask()V

    .line 2669
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v0, v0, Lcom/folha/reader/Prefs;->ttsHighlight:Z

    if-eqz v0, :cond_28

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/2addr v0, p2

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    add-int/2addr p1, p3

    invoke-direct {p0, v0, p1}, Lcom/folha/reader/ReaderActivity;->highlightRange(II)V

    .line 2670
    :cond_28
    return-void

    .line 2666
    :cond_29
    :goto_29
    return-void
.end method

.method private onTtsStart(Ljava/lang/String;)V
    .registers 6

    .line 2653
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsChunkBase:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 2654
    iget-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz v1, :cond_5b

    if-nez v0, :cond_f

    goto :goto_5b

    .line 2655
    :cond_f
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->ttsRangeSeen:Z

    .line 2656
    iput v1, p0, Lcom/folha/reader/ReaderActivity;->ttsWordIdx:I

    .line 2657
    :goto_14
    iget v2, p0, Lcom/folha/reader/ReaderActivity;->ttsWordIdx:I

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->ttsWords:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_37

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->ttsWords:Ljava/util/List;

    iget v3, p0, Lcom/folha/reader/ReaderActivity;->ttsWordIdx:I

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    aget v2, v2, v1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ge v2, v3, :cond_37

    iget v2, p0, Lcom/folha/reader/ReaderActivity;->ttsWordIdx:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/folha/reader/ReaderActivity;->ttsWordIdx:I

    goto :goto_14

    .line 2658
    :cond_37
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v0, v0, Lcom/folha/reader/Prefs;->ttsHighlight:Z

    if-eqz v0, :cond_5a

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsWords:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_46

    goto :goto_5a

    .line 2659
    :cond_46
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->cancelWordTask()V

    .line 2660
    new-instance v0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda85;

    invoke-direct {v0, p0, p1}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda85;-><init>(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsWordTask:Ljava/lang/Runnable;

    .line 2661
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsWordTask:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2662
    return-void

    .line 2658
    :cond_5a
    :goto_5a
    return-void

    .line 2654
    :cond_5b
    :goto_5b
    return-void
.end method

.method private openPanel()V
    .registers 3

    .line 1977
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->panelOpen:Z

    if-eqz v0, :cond_5

    return-void

    .line 1978
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->interacted:Z

    .line 1979
    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->panelOpen:Z

    .line 1980
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/folha/reader/ReaderActivity;->setBars(Z)V

    .line 1981
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->scrim:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1982
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1983
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->panel:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda37;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda37;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 1988
    return-void
.end method

.method private overallPercent()I
    .registers 7

    .line 1423
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget-object v0, v0, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1424
    iget v1, p0, Lcom/folha/reader/ReaderActivity;->chapter:I

    int-to-float v1, v1

    iget v2, p0, Lcom/folha/reader/ReaderActivity;->ratio:F

    add-float/2addr v1, v2

    int-to-float v0, v0

    div-float/2addr v1, v0

    float-to-double v0, v1

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double/2addr v0, v2

    .line 1425
    const-wide/16 v4, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method private pickFont()V
    .registers 7

    .line 879
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 880
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 881
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 882
    const-string v1, "application/x-font-opentype"

    const-string v2, "application/octet-stream"

    const-string v3, "font/ttf"

    const-string v4, "font/otf"

    const-string v5, "application/x-font-ttf"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.MIME_TYPES"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 887
    const/16 v1, 0x15

    :try_start_26
    invoke-virtual {p0, v0, v1}, Lcom/folha/reader/ReaderActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_29} :catch_2a

    .line 890
    goto :goto_35

    .line 888
    :catch_2a
    move-exception v0

    .line 889
    const-string v0, "Nenhum gerenciador de arquivos"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 891
    :goto_35
    return-void
.end method

.method private pillButton(Ljava/lang/String;)Landroid/widget/TextView;
    .registers 6

    .line 1502
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1503
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1504
    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1505
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1506
    const p1, 0x7f02000c

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 1507
    const p1, 0x7f01000a

    invoke-virtual {p0, p1}, Lcom/folha/reader/ReaderActivity;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 1508
    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setElevation(F)V

    .line 1509
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x2e

    invoke-direct {p0, v1}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {p1, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1510
    const/4 v1, 0x5

    invoke-direct {p0, v1}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v1

    invoke-virtual {p1, v2, v3, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1511
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1512
    return-object v0
.end method

.method private preferredLocale()Ljava/util/Locale;
    .registers 5

    .line 2166
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->effectiveLanguage()Ljava/lang/String;

    move-result-object v0

    .line 2169
    const/16 v1, 0x5f

    const/16 v2, 0x2d

    :try_start_8
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v0
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_10} :catch_11

    .line 2172
    goto :goto_16

    .line 2170
    :catch_11
    move-exception v0

    .line 2171
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    .line 2173
    :goto_16
    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_26

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2a

    :cond_26
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    .line 2174
    :cond_2a
    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_35

    return-object v0

    .line 2175
    :cond_35
    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/folha/reader/ReaderActivity;->defaultCountry(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2176
    if-nez v1, :cond_40

    return-object v0

    .line 2178
    :cond_40
    :try_start_40
    new-instance v2, Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_40 .. :try_end_49} :catch_4a

    return-object v2

    .line 2179
    :catch_4a
    move-exception v1

    .line 2180
    return-object v0
.end method

.method private readAsset(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 1293
    :try_start_0
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_34

    .line 1294
    :try_start_8
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1295
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 1297
    :goto_11
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_1c

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_11

    .line 1298
    :cond_1c
    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_22
    .catchall {:try_start_8 .. :try_end_22} :catchall_28

    .line 1299
    if-eqz p1, :cond_27

    :try_start_24
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_27} :catch_34

    .line 1298
    :cond_27
    return-object v0

    .line 1293
    :catchall_28
    move-exception v0

    if-eqz p1, :cond_33

    :try_start_2b
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2e
    .catchall {:try_start_2b .. :try_end_2e} :catchall_2f

    goto :goto_33

    :catchall_2f
    move-exception p1

    :try_start_30
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_33
    :goto_33
    throw v0
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_34} :catch_34

    .line 1299
    :catch_34
    move-exception p1

    .line 1300
    const-string p1, ""

    return-object p1
.end method

.method private refreshControls()V
    .registers 5

    .line 1014
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->sSize:Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->size:I

    add-int/lit8 v1, v1, -0xc

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1015
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->vSize:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->size:I

    const-string v2, " px"

    invoke-direct {p0, v1, v2}, Lcom/folha/reader/ReaderActivity;->fmt(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1016
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->sLine:Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->line:I

    add-int/lit8 v1, v1, -0x64

    div-int/lit8 v1, v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1017
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->vLine:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->line:I

    const-string v2, "x"

    invoke-direct {p0, v1, v2}, Lcom/folha/reader/ReaderActivity;->fmt(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1018
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->sPara:Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->para:I

    div-int/lit8 v1, v1, 0xa

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1019
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->vPara:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->para:I

    const-string v2, "em"

    invoke-direct {p0, v1, v2}, Lcom/folha/reader/ReaderActivity;->fmt(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1020
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->sIndent:Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->indent:I

    div-int/lit8 v1, v1, 0xa

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1021
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->vIndent:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->indent:I

    invoke-direct {p0, v1, v2}, Lcom/folha/reader/ReaderActivity;->fmt(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1022
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->sMargin:Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->margin:I

    add-int/lit8 v1, v1, -0x8

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1023
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->vMargin:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->margin:I

    const-string v2, " dp"

    invoke-direct {p0, v1, v2}, Lcom/folha/reader/ReaderActivity;->fmt(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1024
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->sLetter:Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->letter:I

    add-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1025
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->vLetter:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->letter:I

    const-string v2, "es"

    invoke-direct {p0, v1, v2}, Lcom/folha/reader/ReaderActivity;->fmt(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1026
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->sBright:Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->bright:I

    add-int/lit8 v1, v1, -0x5

    div-int/lit8 v1, v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1027
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->vBright:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->bright:I

    const-string v2, "%"

    invoke-direct {p0, v1, v2}, Lcom/folha/reader/ReaderActivity;->fmt(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1028
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->sTurn:Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->pageSpeed:I

    add-int/lit8 v1, v1, -0x78

    div-int/lit8 v1, v1, 0x14

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1029
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->vTurn:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->pageSpeed:I

    const-string v3, " ms"

    invoke-direct {p0, v1, v3}, Lcom/folha/reader/ReaderActivity;->fmt(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1030
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->sTex:Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->texStrength:I

    div-int/lit8 v1, v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1031
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->vTex:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->texStrength:I

    invoke-direct {p0, v1, v2}, Lcom/folha/reader/ReaderActivity;->fmt(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1032
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->updateToggles()V

    .line 1033
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->refreshTextColorButtons()V

    .line 1034
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->refreshThemeButtons()V

    .line 1035
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->refreshFontButtons()V

    .line 1036
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->refreshTextureButtons()V

    .line 1037
    return-void
.end method

.method private refreshEffectButtons()V
    .registers 5

    .line 870
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->effectButtons:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_21

    .line 871
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->effectButtons:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v3, v3, Lcom/folha/reader/Prefs;->pageEffect:I

    if-ne v1, v3, :cond_1a

    const/4 v3, 0x1

    goto :goto_1b

    :cond_1a
    move v3, v0

    :goto_1b
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setSelected(Z)V

    .line 870
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 873
    :cond_21
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->pageEffect:I

    .line 874
    if-ltz v1, :cond_2e

    sget-object v2, Lcom/folha/reader/Prefs;->EFFECT_NAMES:[Ljava/lang/String;

    array-length v2, v2

    if-lt v1, v2, :cond_2d

    goto :goto_2e

    :cond_2d
    move v0, v1

    .line 875
    :cond_2e
    :goto_2e
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->effectVal:Landroid/widget/TextView;

    sget-object v2, Lcom/folha/reader/Prefs;->EFFECT_NAMES:[Ljava/lang/String;

    aget-object v0, v2, v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 876
    return-void
.end method

.method private refreshFontButtons()V
    .registers 5

    .line 784
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->fontButtons:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_28

    sget-object v1, Lcom/folha/reader/Prefs;->FONT_KEYS:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_28

    .line 785
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->fontButtons:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    sget-object v2, Lcom/folha/reader/Prefs;->FONT_KEYS:[Ljava/lang/String;

    aget-object v2, v2, v0

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object v3, v3, Lcom/folha/reader/Prefs;->font:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSelected(Z)V

    .line 784
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 787
    :cond_28
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object v0, v0, Lcom/folha/reader/Prefs;->font:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/folha/reader/ReaderActivity;->fontLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 788
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->fontVal:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 789
    return-void
.end method

.method private refreshTextColorButtons()V
    .registers 10

    .line 1186
    invoke-static {}, Lcom/folha/reader/Themes;->all()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->theme:I

    invoke-static {}, Lcom/folha/reader/Themes;->all()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/folha/reader/Themes$Theme;

    iget v0, v0, Lcom/folha/reader/Themes$Theme;->fg:I

    .line 1187
    move v1, v2

    :goto_24
    iget-object v4, p0, Lcom/folha/reader/ReaderActivity;->textColorButtons:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_8c

    .line 1188
    iget-object v4, p0, Lcom/folha/reader/ReaderActivity;->textColorButtons:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 1189
    sget-object v5, Lcom/folha/reader/ReaderActivity;->TEXT_COLORS:[I

    aget v5, v5, v1

    if-nez v5, :cond_3c

    move v5, v0

    goto :goto_40

    :cond_3c
    sget-object v5, Lcom/folha/reader/ReaderActivity;->TEXT_COLORS:[I

    aget v5, v5, v1

    .line 1190
    :goto_40
    iget-object v6, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v6, v6, Lcom/folha/reader/Prefs;->textColor:I

    sget-object v7, Lcom/folha/reader/ReaderActivity;->TEXT_COLORS:[I

    aget v7, v7, v1

    if-eq v6, v7, :cond_55

    if-nez v1, :cond_53

    iget-object v6, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v6, v6, Lcom/folha/reader/Prefs;->textColor:I

    if-nez v6, :cond_53

    goto :goto_55

    :cond_53
    move v6, v2

    goto :goto_56

    :cond_55
    :goto_55
    move v6, v3

    .line 1191
    :goto_56
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1192
    invoke-virtual {v7, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1193
    invoke-virtual {v7, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1194
    if-eqz v6, :cond_65

    const/4 v8, 0x3

    goto :goto_66

    :cond_65
    move v8, v3

    :goto_66
    invoke-direct {p0, v8}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v8

    if-eqz v6, :cond_70

    const v6, -0x1d57a4

    goto :goto_73

    :cond_70
    const v6, 0x40ffffff    # 7.9999995f

    :goto_73
    invoke-virtual {v7, v8, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1195
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1196
    invoke-static {v5}, Lcom/folha/reader/Themes;->isDark(I)Z

    move-result v5

    if-eqz v5, :cond_83

    const v5, -0xd131e

    goto :goto_86

    :cond_83
    const v5, -0xdbe3ec

    :goto_86
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1187
    add-int/lit8 v1, v1, 0x1

    goto :goto_24

    .line 1198
    :cond_8c
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->textColorVal:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->textColor:I

    invoke-direct {p0, v1}, Lcom/folha/reader/ReaderActivity;->textColorName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1199
    return-void
.end method

.method private refreshTextureButtons()V
    .registers 5

    .line 833
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->textureButtons:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_21

    .line 834
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->textureButtons:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v3, v3, Lcom/folha/reader/Prefs;->texture:I

    if-ne v1, v3, :cond_1a

    const/4 v3, 0x1

    goto :goto_1b

    :cond_1a
    move v3, v0

    :goto_1b
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setSelected(Z)V

    .line 833
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 836
    :cond_21
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->texture:I

    .line 837
    if-ltz v1, :cond_2e

    sget-object v2, Lcom/folha/reader/Prefs;->TEXTURE_NAMES:[Ljava/lang/String;

    array-length v2, v2

    if-lt v1, v2, :cond_2d

    goto :goto_2e

    :cond_2d
    move v0, v1

    .line 838
    :cond_2e
    :goto_2e
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->textureVal:Landroid/widget/TextView;

    sget-object v2, Lcom/folha/reader/Prefs;->TEXTURE_NAMES:[Ljava/lang/String;

    aget-object v0, v2, v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 839
    return-void
.end method

.method private refreshThemeButtons()V
    .registers 7

    .line 519
    invoke-static {}, Lcom/folha/reader/Themes;->all()Ljava/util/List;

    move-result-object v0

    .line 520
    const/4 v1, 0x0

    :goto_5
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->themeButtons:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4a

    .line 521
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->themeButtons:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 522
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/folha/reader/Themes$Theme;

    .line 523
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 524
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 525
    iget v3, v3, Lcom/folha/reader/Themes$Theme;->bg:I

    invoke-virtual {v4, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 526
    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v3, v3, Lcom/folha/reader/Prefs;->theme:I

    if-ne v1, v3, :cond_30

    const/4 v5, 0x3

    :cond_30
    invoke-direct {p0, v5}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v3

    iget-object v5, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v5, v5, Lcom/folha/reader/Prefs;->theme:I

    if-ne v1, v5, :cond_3e

    const v5, -0x1d57a4

    goto :goto_41

    :cond_3e
    const v5, 0x40ffffff    # 7.9999995f

    :goto_41
    invoke-virtual {v4, v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 527
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 520
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 529
    :cond_4a
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->themeVal:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {v1}, Lcom/folha/reader/Prefs;->currentTheme()Lcom/folha/reader/Themes$Theme;

    move-result-object v1

    iget-object v1, v1, Lcom/folha/reader/Themes$Theme;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 530
    return-void
.end method

.method private releaseTtsWake()V
    .registers 2

    .line 2455
    :try_start_0
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsWake:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsWake:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsWake:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_11} :catch_12

    .line 2457
    :cond_11
    goto :goto_13

    .line 2456
    :catch_12
    move-exception v0

    .line 2458
    :goto_13
    return-void
.end method

.method private renderNotesList()V
    .registers 17

    .line 1751
    move-object/from16 v0, p0

    const v1, 0x7f03001d

    invoke-virtual {v0, v1}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    .line 1752
    if-nez v1, :cond_e

    return-void

    .line 1753
    :cond_e
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1754
    invoke-direct {v0}, Lcom/folha/reader/ReaderActivity;->annotations()Lorg/json/JSONArray;

    move-result-object v2

    .line 1756
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1757
    const-string v4, "Exportar Markdown"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1758
    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1759
    const v4, 0x7f02000c

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 1760
    const v4, 0x7f01000a

    invoke-virtual {v0, v4}, Lcom/folha/reader/ReaderActivity;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 1761
    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1762
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 1763
    const/16 v6, 0x2e

    invoke-direct {v0, v6}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v6

    const/4 v7, -0x1

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1764
    const/16 v6, 0x8

    invoke-direct {v0, v6}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v6

    const/16 v8, 0xa

    invoke-direct {v0, v8}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v9

    const/4 v10, 0x0

    invoke-virtual {v5, v10, v6, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1765
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1766
    new-instance v5, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda31;

    invoke-direct {v5, v0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda31;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1773
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1775
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/high16 v5, 0x41500000    # 13.0f

    const v6, -0x637488

    if-nez v3, :cond_89

    .line 1776
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1777
    const-string v3, "Nenhuma anota\u00e7\u00e3o ainda. Selecione um trecho durante a leitura para marcar ou anotar."

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1778
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1779
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1780
    invoke-direct {v0, v8}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v10, v3, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1781
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1782
    return-void

    .line 1785
    :cond_89
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v9, 0x1

    sub-int/2addr v3, v9

    :goto_8f
    if-ltz v3, :cond_1e0

    .line 1786
    nop

    .line 1787
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    .line 1788
    if-nez v11, :cond_9b

    move v6, v9

    goto/16 :goto_1d2

    .line 1789
    :cond_9b
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1790
    invoke-virtual {v12, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1791
    invoke-direct {v0, v8}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v8}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v14

    invoke-virtual {v12, v10, v13, v10, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1793
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1794
    const-string v14, "t"

    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1795
    invoke-virtual {v13, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1796
    const v14, -0xc1423

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1797
    const/4 v14, 0x3

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1798
    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1799
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1801
    const-string v13, "n"

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 1802
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    const v15, -0x1d57a4

    const/4 v4, 0x4

    if-nez v14, :cond_f9

    .line 1803
    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1804
    invoke-virtual {v14, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1805
    invoke-virtual {v14, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1806
    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1807
    invoke-direct {v0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v13

    invoke-virtual {v14, v10, v13, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1808
    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1811
    :cond_f9
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1812
    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1813
    const/4 v14, 0x6

    invoke-direct {v0, v14}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v14

    invoke-virtual {v13, v10, v14, v10, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1814
    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1815
    const-string v5, "c"

    invoke-virtual {v11, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    .line 1816
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v5, :cond_11e

    const-string v5, "Marca\u00e7\u00e3o"

    goto :goto_126

    :cond_11e
    const/4 v7, 0x2

    if-ne v5, v7, :cond_124

    const-string v5, "Cita\u00e7\u00e3o"

    goto :goto_126

    :cond_124
    const-string v5, "Nota"

    :goto_126
    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " \u00b7 p\u00e1gina "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "p"

    invoke-virtual {v11, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v14, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1817
    invoke-virtual {v14, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1818
    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v14, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1819
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v7, v10, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1820
    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1822
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1823
    const-string v7, "Ir"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1824
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1825
    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1826
    const/16 v7, 0xc

    invoke-direct {v0, v7}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v14

    invoke-direct {v0, v7}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v9

    invoke-virtual {v6, v8, v14, v15, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1827
    new-instance v8, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda32;

    invoke-direct {v8, v0, v11}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda32;-><init>(Lcom/folha/reader/ReaderActivity;Lorg/json/JSONObject;)V

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1833
    invoke-virtual {v13, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1835
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1836
    const-string v8, "Apagar"

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1837
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1838
    const v5, -0x3da4b2

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1839
    invoke-direct {v0, v7}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    invoke-virtual {v6, v5, v7, v10, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1840
    new-instance v4, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda33;

    invoke-direct {v4, v0, v3}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda33;-><init>(Lcom/folha/reader/ReaderActivity;I)V

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1846
    invoke-virtual {v13, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1847
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1849
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1850
    const v5, -0xd1dbe5

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1851
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x1

    const/4 v7, -0x1

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1853
    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1854
    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1785
    :goto_1d2
    add-int/lit8 v3, v3, -0x1

    move v9, v6

    const/high16 v4, 0x41600000    # 14.0f

    const/high16 v5, 0x41500000    # 13.0f

    const v6, -0x637488

    const/16 v8, 0xa

    goto/16 :goto_8f

    .line 1856
    :cond_1e0
    return-void
.end method

.method private saveAnnotations(Lorg/json/JSONArray;)V
    .registers 5

    .line 1614
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notes_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    if-eqz v1, :cond_14

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget-object v1, v1, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    goto :goto_16

    :cond_14
    const-string v1, ""

    :goto_16
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1615
    const-string v1, "folha"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcom/folha/reader/ReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1616
    return-void
.end method

.method private scheduleApply()V
    .registers 5

    .line 1283
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->applyRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1284
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->applyRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x78

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1285
    return-void
.end method

.method private scheduleNextWord(Ljava/lang/String;)V
    .registers 8

    .line 2673
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz v0, :cond_79

    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsRangeSeen:Z

    if-nez v0, :cond_79

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v0, v0, Lcom/folha/reader/Prefs;->ttsHighlight:Z

    if-eqz v0, :cond_79

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsChunkBase:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    goto :goto_79

    .line 2674
    :cond_17
    iget v0, p0, Lcom/folha/reader/ReaderActivity;->ttsWordIdx:I

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->ttsWords:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_22

    return-void

    .line 2675
    :cond_22
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsWords:Ljava/util/List;

    iget v1, p0, Lcom/folha/reader/ReaderActivity;->ttsWordIdx:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/folha/reader/ReaderActivity;->ttsWordIdx:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 2676
    const/4 v1, 0x0

    aget v2, v0, v1

    const/4 v3, 0x1

    aget v4, v0, v3

    invoke-direct {p0, v2, v4}, Lcom/folha/reader/ReaderActivity;->highlightRange(II)V

    .line 2677
    aget v2, v0, v3

    aget v0, v0, v1

    sub-int/2addr v2, v0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 2678
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->ttsRate:I

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 2679
    const-wide/16 v2, 0x2a

    int-to-long v4, v0

    mul-long/2addr v4, v2

    const-wide/16 v2, 0xbe

    add-long/2addr v4, v2

    long-to-float v0, v4

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-long v0, v0

    const-wide/16 v2, 0x5a

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 2680
    new-instance v2, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0, p1}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda13;-><init>(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/folha/reader/ReaderActivity;->ttsWordTask:Ljava/lang/Runnable;

    .line 2681
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->ttsWordTask:Ljava/lang/Runnable;

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2682
    return-void

    .line 2673
    :cond_79
    :goto_79
    return-void
.end method

.method private selectTab(I)V
    .registers 8

    .line 1944
    iput p1, p0, Lcom/folha/reader/ReaderActivity;->activeTab:I

    .line 1945
    const/4 v0, 0x0

    move v1, v0

    :goto_4
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->panelContent:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_4d

    .line 1947
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->tabStarts:[I

    aget v2, v2, v0

    if-lt v1, v2, :cond_3a

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->panelContent:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getId()I

    move-result v2

    const v4, 0x7f03000a

    if-ne v2, v4, :cond_23

    goto :goto_3a

    .line 1950
    :cond_23
    nop

    .line 1951
    move v2, v0

    move v4, v2

    :goto_26
    iget-object v5, p0, Lcom/folha/reader/ReaderActivity;->tabStarts:[I

    array-length v5, v5

    if-ge v2, v5, :cond_35

    .line 1952
    iget-object v5, p0, Lcom/folha/reader/ReaderActivity;->tabStarts:[I

    aget v5, v5, v2

    if-lt v1, v5, :cond_32

    move v4, v2

    .line 1951
    :cond_32
    add-int/lit8 v2, v2, 0x1

    goto :goto_26

    .line 1954
    :cond_35
    if-ne v4, p1, :cond_38

    goto :goto_3b

    :cond_38
    move v3, v0

    goto :goto_3b

    .line 1948
    :cond_3a
    :goto_3a
    nop

    .line 1956
    :goto_3b
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->panelContent:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-eqz v3, :cond_45

    move v3, v0

    goto :goto_47

    :cond_45
    const/16 v3, 0x8

    :goto_47
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1945
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 1958
    :cond_4d
    move v1, v0

    :goto_4e
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->tabChips:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_73

    .line 1959
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->tabChips:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1960
    if-ne v1, p1, :cond_62

    move v4, v3

    goto :goto_63

    :cond_62
    move v4, v0

    :goto_63
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setSelected(Z)V

    .line 1961
    const v4, 0x7f01000a

    invoke-virtual {p0, v4}, Lcom/folha/reader/ReaderActivity;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 1958
    add-int/lit8 v1, v1, 0x1

    goto :goto_4e

    .line 1963
    :cond_73
    const/4 v1, 0x4

    if-ne p1, v1, :cond_79

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->renderNotesList()V

    .line 1964
    :cond_79
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->panelContent:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 1965
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->panelContent:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x96

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1966
    move v1, v0

    :goto_95
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->tabChips:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_c7

    .line 1967
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->tabChips:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1968
    if-ne v1, p1, :cond_c4

    .line 1969
    nop

    .line 1970
    invoke-virtual {v2}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/widget/HorizontalScrollView;

    .line 1971
    invoke-virtual {v2}, Landroid/widget/TextView;->getLeft()I

    move-result v2

    const/16 v4, 0x14

    invoke-direct {p0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    sub-int/2addr v2, v4

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v3, v2, v0}, Landroid/widget/HorizontalScrollView;->smoothScrollTo(II)V

    .line 1966
    :cond_c4
    add-int/lit8 v1, v1, 0x1

    goto :goto_95

    .line 1974
    :cond_c7
    return-void
.end method

.method private setBars(Z)V
    .registers 10

    .line 1473
    iput-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->barsVisible:Z

    .line 1474
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->topbar:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->bottombar:Landroid/widget/LinearLayout;

    filled-new-array {v0, v1}, [Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_c
    const/4 v3, 0x2

    if-ge v2, v3, :cond_68

    aget-object v3, v0, v2

    .line 1475
    iget-object v4, p0, Lcom/folha/reader/ReaderActivity;->topbar:Landroid/widget/LinearLayout;

    const/16 v5, 0xa

    if-ne v3, v4, :cond_1d

    invoke-direct {p0, v5}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    neg-int v4, v4

    goto :goto_21

    :cond_1d
    invoke-direct {p0, v5}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    :goto_21
    int-to-float v4, v4

    .line 1476
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1477
    const/4 v5, 0x0

    if-eqz p1, :cond_35

    .line 1478
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1479
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 1480
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 1482
    :cond_35
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    .line 1483
    if-eqz p1, :cond_3e

    const/high16 v7, 0x3f800000    # 1.0f

    goto :goto_3f

    :cond_3e
    move v7, v5

    :goto_3f
    invoke-virtual {v6, v7}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    .line 1484
    if-eqz p1, :cond_46

    move v4, v5

    :cond_46
    invoke-virtual {v6, v4}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 1485
    const-wide/16 v5, 0xc8

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    new-instance v5, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v5}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 1486
    invoke-virtual {v4, v5}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    new-instance v5, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda83;

    invoke-direct {v5, p0, v3}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda83;-><init>(Lcom/folha/reader/ReaderActivity;Landroid/widget/LinearLayout;)V

    .line 1487
    invoke-virtual {v4, v5}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 1490
    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1474
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 1492
    :cond_68
    return-void
.end method

.method private settingsJson(F)Ljava/lang/String;
    .registers 10

    .line 1365
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1367
    :try_start_5
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {v1}, Lcom/folha/reader/Prefs;->currentTheme()Lcom/folha/reader/Themes$Theme;

    move-result-object v1

    .line 1368
    const-string v2, "bg"

    iget v3, v1, Lcom/folha/reader/Themes$Theme;->bg:I

    invoke-direct {p0, v3}, Lcom/folha/reader/ReaderActivity;->hex(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1369
    const-string v2, "fg"

    iget v3, v1, Lcom/folha/reader/Themes$Theme;->fg:I

    invoke-direct {p0, v3}, Lcom/folha/reader/ReaderActivity;->hex(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1370
    const-string v2, "accent"

    iget v3, v1, Lcom/folha/reader/Themes$Theme;->accent:I

    invoke-direct {p0, v3}, Lcom/folha/reader/ReaderActivity;->hex(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1371
    const-string v2, "dark"

    iget-boolean v1, v1, Lcom/folha/reader/Themes$Theme;->dark:Z

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1373
    nop

    .line 1374
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object v1, v1, Lcom/folha/reader/Prefs;->font:Ljava/lang/String;

    .line 1375
    invoke-direct {p0, v1}, Lcom/folha/reader/ReaderActivity;->fontFileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 1376
    const-string v3, "system"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_42} :catch_196

    const-string v4, ""

    if-eqz v3, :cond_4a

    .line 1377
    :try_start_46
    const-string v1, "Georgia, \'Noto Serif\', \'Times New Roman\', serif"

    move-object v2, v4

    goto :goto_9c

    .line 1378
    :cond_4a
    const-string v3, "condensed"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_56

    .line 1379
    const-string v1, "\'Roboto Condensed\', \'sans-serif-condensed\', \'Noto Sans\', sans-serif"

    move-object v2, v4

    goto :goto_9c

    .line 1380
    :cond_56
    const-string v3, "light"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_62

    .line 1381
    const-string v1, "\'Roboto Light\', \'sans-serif-light\', \'Noto Sans\', sans-serif"

    move-object v2, v4

    goto :goto_9c

    .line 1382
    :cond_62
    const-string v3, "mono"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6e

    .line 1383
    const-string v1, "\'Droid Sans Mono\', \'Roboto Mono\', monospace"

    move-object v2, v4

    goto :goto_9c

    .line 1384
    :cond_6e
    if-eqz v2, :cond_99

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_99

    .line 1385
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "@font-face{font-family:\'FolhaFace\';src:url(\'"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\');font-weight:100 900;font-style:normal;}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1386
    const-string v2, "\'FolhaFace\', Georgia, serif"

    move-object v7, v2

    move-object v2, v1

    move-object v1, v7

    goto :goto_9c

    .line 1388
    :cond_99
    const-string v1, "Georgia, \'Noto Serif\', serif"

    move-object v2, v4

    .line 1390
    :goto_9c
    const-string v3, "fontFamily"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1391
    const-string v1, "fontCss"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1392
    const-string v1, "size"

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->size:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1393
    const-string v1, "line"

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->line:I

    int-to-double v2, v2

    const-wide/high16 v5, 0x4059000000000000L    # 100.0

    div-double/2addr v2, v5

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1394
    const-string v1, "para"

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->para:I

    int-to-double v2, v2

    div-double/2addr v2, v5

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1395
    const-string v1, "indent"

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->indent:I

    int-to-double v2, v2

    div-double/2addr v2, v5

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1396
    const-string v1, "margin"

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->margin:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1397
    const-string v1, "letter"

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->letter:I

    int-to-double v2, v2

    div-double/2addr v2, v5

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1398
    const-string v1, "textColor"

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->textColor:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1399
    const-string v1, "grainOp"

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->texStrength:I

    int-to-double v2, v2

    div-double/2addr v2, v5

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 1400
    const-string v1, "twoPage"

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v2, v2, Lcom/folha/reader/Prefs;->twoPage:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1401
    const-string v1, "scrollMode"

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v2, v2, Lcom/folha/reader/Prefs;->scrollMode:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1402
    const-string v1, "align"

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v2, v2, Lcom/folha/reader/Prefs;->justify:Z

    if-eqz v2, :cond_117

    const-string v2, "justify"

    goto :goto_119

    :cond_117
    const-string v2, "left"

    :goto_119
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1403
    const-string v1, "hyphens"

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v2, v2, Lcom/folha/reader/Prefs;->hyphen:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1404
    const-string v1, "paper"

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->texture:I

    if-lez v2, :cond_12f

    const/4 v2, 0x1

    goto :goto_130

    :cond_12f
    const/4 v2, 0x0

    :goto_130
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1405
    const-string v1, "texture"

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->texture:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1406
    const-string v1, "bright"

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->bright:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1407
    const-string v1, "effect"

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->pageEffect:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1408
    const-string v1, "effectSpeed"

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->pageSpeed:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1409
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v1, v1, Lcom/folha/reader/Prefs;->texture:I

    invoke-static {p0, v1}, Lcom/folha/reader/Library;->textureFile(Landroid/content/Context;I)Ljava/io/File;

    move-result-object v1

    .line 1410
    const-string v2, "paperUrl"

    if-eqz v1, :cond_16b

    invoke-static {v1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_16b
    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1411
    const-string v1, "lang"

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget-object v2, v2, Lcom/folha/reader/Book;->lang:Ljava/lang/String;

    if-eqz v2, :cond_18a

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget-object v2, v2, Lcom/folha/reader/Book;->lang:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_185

    goto :goto_18a

    :cond_185
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget-object v2, v2, Lcom/folha/reader/Book;->lang:Ljava/lang/String;

    goto :goto_18c

    :cond_18a
    :goto_18a
    const-string v2, "pt-BR"

    :goto_18c
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1412
    const-string v1, "startRatio"

    float-to-double v2, p1

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    :try_end_195
    .catch Ljava/lang/Exception; {:try_start_46 .. :try_end_195} :catch_196

    .line 1414
    goto :goto_197

    .line 1413
    :catch_196
    move-exception p1

    .line 1415
    :goto_197
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private setupPanelTabs()V
    .registers 11

    .line 1859
    const v0, 0x7f030022

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 1860
    const v1, 0x7f030020

    invoke-virtual {p0, v1}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/folha/reader/ReaderActivity;->panelContent:Landroid/widget/LinearLayout;

    .line 1861
    const-string v1, "\u00c1udio"

    const-string v2, "Notas"

    const-string v3, "Apar\u00eancia"

    const-string v4, "Tipografia"

    const-string v5, "P\u00e1gina"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 1862
    const v2, 0x7f030034

    const v3, 0x7f030035

    const v4, 0x7f030033

    const v5, 0x7f030037

    const v6, 0x7f030036

    filled-new-array {v4, v5, v6, v2, v3}, [I

    move-result-object v2

    .line 1863
    const/4 v3, 0x5

    new-array v4, v3, [I

    iput-object v4, p0, Lcom/folha/reader/ReaderActivity;->tabStarts:[I

    .line 1864
    const/4 v4, 0x0

    move v5, v4

    :goto_3c
    if-ge v5, v3, :cond_ba

    .line 1865
    iget-object v6, p0, Lcom/folha/reader/ReaderActivity;->tabStarts:[I

    iget-object v7, p0, Lcom/folha/reader/ReaderActivity;->panelContent:Landroid/widget/LinearLayout;

    invoke-virtual {v7}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v7

    aput v7, v6, v5

    .line 1866
    move v6, v4

    :goto_49
    iget-object v7, p0, Lcom/folha/reader/ReaderActivity;->panelContent:Landroid/widget/LinearLayout;

    invoke-virtual {v7}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v7

    if-ge v6, v7, :cond_67

    .line 1867
    iget-object v7, p0, Lcom/folha/reader/ReaderActivity;->panelContent:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/View;->getId()I

    move-result v7

    aget v8, v2, v5

    if-ne v7, v8, :cond_64

    .line 1868
    iget-object v7, p0, Lcom/folha/reader/ReaderActivity;->tabStarts:[I

    aput v6, v7, v5

    .line 1869
    goto :goto_67

    .line 1866
    :cond_64
    add-int/lit8 v6, v6, 0x1

    goto :goto_49

    .line 1872
    :cond_67
    :goto_67
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1873
    aget-object v7, v1, v5

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1874
    const/high16 v7, 0x41500000    # 13.0f

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1875
    const/16 v7, 0x11

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 1876
    const/16 v7, 0x12

    invoke-direct {p0, v7}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v7}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v7

    invoke-virtual {v6, v8, v4, v7, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1877
    const v7, 0x7f02000c

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 1878
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    .line 1879
    const/16 v8, 0x26

    invoke-direct {p0, v8}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v8

    const/4 v9, -0x2

    invoke-direct {v7, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1880
    const/16 v8, 0x8

    invoke-direct {p0, v8}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v8

    invoke-virtual {v7, v4, v4, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1881
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1882
    nop

    .line 1883
    new-instance v7, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda22;

    invoke-direct {v7, p0, v5}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda22;-><init>(Lcom/folha/reader/ReaderActivity;I)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1884
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1885
    iget-object v7, p0, Lcom/folha/reader/ReaderActivity;->tabChips:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1864
    add-int/lit8 v5, v5, 0x1

    goto :goto_3c

    .line 1887
    :cond_ba
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/folha/reader/ReaderActivity$7;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$7;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-direct {v0, p0, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    .line 1902
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->panel:Landroid/widget/LinearLayout;

    new-instance v2, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda23;

    invoke-direct {v2, v0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda23;-><init>(Landroid/view/GestureDetector;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1906
    const v1, 0x7f030021

    invoke-virtual {p0, v1}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 1907
    if-eqz v1, :cond_df

    .line 1908
    new-instance v2, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda24;

    invoke-direct {v2, p0, v0, v1}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda24;-><init>(Lcom/folha/reader/ReaderActivity;Landroid/view/GestureDetector;Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1940
    :cond_df
    invoke-direct {p0, v4}, Lcom/folha/reader/ReaderActivity;->selectTab(I)V

    .line 1941
    return-void
.end method

.method private setupTts()V
    .registers 4

    .line 2014
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->shutdownTts()V

    .line 2015
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->effectiveEngine()Ljava/lang/String;

    move-result-object v0

    .line 2016
    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda86;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda86;-><init>(Lcom/folha/reader/ReaderActivity;)V

    .line 2018
    :try_start_c
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1a

    new-instance v0, Landroid/speech/tts/TextToSpeech;

    invoke-direct {v0, p0, v1}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    goto :goto_21

    .line 2019
    :cond_1a
    new-instance v2, Landroid/speech/tts/TextToSpeech;

    invoke-direct {v2, p0, v1, v0}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_21} :catch_2d

    .line 2023
    :goto_21
    nop

    .line 2024
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    new-instance v1, Lcom/folha/reader/ReaderActivity$8;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$8;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/speech/tts/TextToSpeech;->setOnUtteranceProgressListener(Landroid/speech/tts/UtteranceProgressListener;)I

    .line 2045
    return-void

    .line 2020
    :catch_2d
    move-exception v0

    .line 2021
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    .line 2022
    return-void
.end method

.method private setupWeb()V
    .registers 5

    .line 202
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 203
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 204
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 205
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 206
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowFileAccessFromFileURLs(Z)V

    .line 207
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowUniversalAccessFromFileURLs(Z)V

    .line 208
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 209
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 210
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    .line 211
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 212
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 213
    const/16 v3, 0x64

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 214
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 215
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {v1}, Lcom/folha/reader/Prefs;->currentTheme()Lcom/folha/reader/Themes$Theme;

    move-result-object v1

    iget v1, v1, Lcom/folha/reader/Themes$Theme;->bg:I

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 216
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setOverScrollMode(I)V

    .line 217
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setVerticalScrollBarEnabled(Z)V

    .line 218
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setHorizontalScrollBarEnabled(Z)V

    .line 219
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lcom/folha/reader/ReaderActivity$Bridge;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/folha/reader/ReaderActivity$Bridge;-><init>(Lcom/folha/reader/ReaderActivity;Lcom/folha/reader/ReaderActivity$1;)V

    const-string v2, "Folha"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 220
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lcom/folha/reader/ReaderActivity$1;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$1;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 246
    return-void
.end method

.method private showCustomThemeDialog()V
    .registers 13

    .line 546
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 547
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 548
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 549
    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 550
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 552
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 553
    const-string v3, "Aa"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 554
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 555
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 556
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x38

    invoke-direct {p0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 557
    const/16 v4, 0xa

    invoke-direct {p0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v5, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 558
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 560
    new-instance v8, Landroid/widget/EditText;

    invoke-direct {v8, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 561
    const-string v3, "Nome do tema"

    invoke-virtual {v8, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 562
    const v3, -0x152032

    invoke-virtual {v8, v3}, Landroid/widget/EditText;->setTextColor(I)V

    .line 563
    const v3, 0x66ffffff

    invoke-virtual {v8, v3}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 564
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 566
    const v3, -0x50914

    invoke-static {v3}, Lcom/folha/reader/Themes;->hex(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Fundo"

    invoke-direct {p0, v1, v4, v3}, Lcom/folha/reader/ReaderActivity;->colorField(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v9

    .line 567
    const v3, -0xd4dbe4

    invoke-static {v3}, Lcom/folha/reader/Themes;->hex(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Texto"

    invoke-direct {p0, v1, v4, v3}, Lcom/folha/reader/ReaderActivity;->colorField(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v10

    .line 568
    const v3, -0x5697d6

    invoke-static {v3}, Lcom/folha/reader/Themes;->hex(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Destaque"

    invoke-direct {p0, v1, v4, v3}, Lcom/folha/reader/ReaderActivity;->colorField(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v11

    .line 570
    new-instance v3, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda88;

    invoke-direct {v3, p0, v9, v2, v10}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda88;-><init>(Lcom/folha/reader/ReaderActivity;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/EditText;)V

    .line 579
    new-instance v4, Lcom/folha/reader/ReaderActivity$3;

    invoke-direct {v4, p0, v3}, Lcom/folha/reader/ReaderActivity$3;-><init>(Lcom/folha/reader/ReaderActivity;Ljava/lang/Runnable;)V

    .line 590
    invoke-virtual {v9, v4}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 591
    invoke-virtual {v10, v4}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 592
    invoke-virtual {v1, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 593
    invoke-interface {v3}, Ljava/lang/Runnable;->run()V

    .line 595
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 596
    const-string v2, "Novo tema"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 597
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v6, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda89;

    move-object v7, p0

    invoke-direct/range {v6 .. v11}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda89;-><init>(Lcom/folha/reader/ReaderActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    .line 598
    const-string v1, "Criar"

    invoke-virtual {v0, v1, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 614
    const-string v1, "Cancelar"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 615
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 616
    return-void
.end method

.method private showEngineDialog()V
    .registers 10

    .line 2931
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->ttsEngineList()Ljava/util/List;

    move-result-object v0

    .line 2932
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    new-array v1, v1, [Ljava/lang/CharSequence;

    .line 2933
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->autoEnginePackage()Ljava/lang/String;

    move-result-object v3

    .line 2934
    nop

    .line 2935
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const-string v5, ""

    :cond_17
    :goto_17
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_2f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    aget-object v8, v6, v2

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_17

    aget-object v5, v6, v7

    goto :goto_17

    .line 2936
    :cond_2f
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_38

    const-string v2, "Padr\u00e3o do sistema"

    goto :goto_51

    :cond_38
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Padr\u00e3o do sistema ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_51
    aput-object v2, v1, v7

    .line 2937
    move v2, v7

    :goto_54
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_68

    .line 2938
    add-int/lit8 v3, v2, 0x1

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    aget-object v2, v2, v7

    aput-object v2, v1, v3

    .line 2937
    move v2, v3

    goto :goto_54

    .line 2940
    :cond_68
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2941
    const-string v3, "Mecanismo de voz"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda21;

    invoke-direct {v3, p0, v0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda21;-><init>(Lcom/folha/reader/ReaderActivity;Ljava/util/List;)V

    .line 2942
    invoke-virtual {v2, v1, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2955
    const-string v1, "Cancelar"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2956
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 2957
    return-void
.end method

.method private showFloatControls(Z)V
    .registers 12

    .line 1516
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1517
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1518
    const/16 v1, 0x16

    invoke-direct {p0, v1}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xe

    invoke-direct {p0, v3}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1520
    const/4 v1, 0x0

    if-eqz p1, :cond_2a

    const-string v2, ""

    invoke-direct {p0, v2}, Lcom/folha/reader/ReaderActivity;->pillButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    goto :goto_2b

    :cond_2a
    move-object v2, v1

    .line 1521
    :goto_2b
    if-eqz p1, :cond_33

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    goto :goto_34

    :cond_33
    move-object v3, v1

    .line 1522
    :goto_34
    const/high16 v4, 0x41600000    # 14.0f

    const/4 v5, 0x0

    if-eqz p1, :cond_9c

    .line 1523
    sget-object v6, Lcom/folha/reader/ReaderActivity;->MUSIC_NAMES:[Ljava/lang/String;

    iget-object v7, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v7, v7, Lcom/folha/reader/Prefs;->musicTrack:I

    aget-object v6, v6, v7

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1524
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1525
    const/16 v6, 0x11

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 1526
    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v6

    invoke-virtual {v3, v5, v5, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1527
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1528
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1529
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1530
    const-string v7, "\u23ee"

    invoke-direct {p0, v7}, Lcom/folha/reader/ReaderActivity;->pillButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    .line 1531
    iget-boolean v8, p0, Lcom/folha/reader/ReaderActivity;->musicPlaying:Z

    if-eqz v8, :cond_6d

    const-string v8, "\u2016"

    goto :goto_6f

    :cond_6d
    const-string v8, "\u25b6"

    :goto_6f
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1532
    const-string v8, "\u23ed"

    invoke-direct {p0, v8}, Lcom/folha/reader/ReaderActivity;->pillButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    .line 1533
    new-instance v9, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda28;

    invoke-direct {v9, p0, v3, v2}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda28;-><init>(Lcom/folha/reader/ReaderActivity;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1538
    new-instance v9, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda29;

    invoke-direct {v9, p0, v3, v2}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda29;-><init>(Lcom/folha/reader/ReaderActivity;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1543
    new-instance v3, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda30;

    invoke-direct {v3, p0, v2}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda30;-><init>(Lcom/folha/reader/ReaderActivity;Landroid/widget/TextView;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1547
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1548
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1549
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1550
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1553
    :cond_9c
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1554
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1555
    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v3

    const/4 v6, 0x4

    invoke-direct {p0, v6}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v6

    invoke-virtual {v2, v5, v3, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1556
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1557
    if-eqz p1, :cond_bc

    const-string v6, "Volume da m\u00fasica"

    goto :goto_be

    :cond_bc
    const-string v6, "Volume da voz"

    :goto_be
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1558
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1559
    const v4, -0xc1423

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1560
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1561
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1562
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    if-eqz p1, :cond_e6

    iget v6, v6, Lcom/folha/reader/Prefs;->musicVol:I

    goto :goto_e8

    :cond_e6
    iget v6, v6, Lcom/folha/reader/Prefs;->ttsVolume:I

    :goto_e8
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "%"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1563
    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1564
    const v5, -0x1d57a4

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1565
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1566
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1567
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1569
    new-instance v2, Landroid/widget/SeekBar;

    invoke-direct {v2, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 1570
    const/16 v3, 0x64

    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setMax(I)V

    .line 1571
    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    if-eqz p1, :cond_11e

    iget v3, v3, Lcom/folha/reader/Prefs;->musicVol:I

    goto :goto_120

    :cond_11e
    iget v3, v3, Lcom/folha/reader/Prefs;->ttsVolume:I

    :goto_120
    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1572
    new-instance v3, Lcom/folha/reader/ReaderActivity$6;

    invoke-direct {v3, p0, v4, p1}, Lcom/folha/reader/ReaderActivity$6;-><init>(Lcom/folha/reader/ReaderActivity;Landroid/widget/TextView;Z)V

    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 1594
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1596
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1597
    if-eqz p1, :cond_138

    const-string p1, "M\u00fasica de fundo"

    goto :goto_13a

    :cond_138
    const-string p1, "Voz"

    :goto_13a
    invoke-virtual {v2, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1598
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1599
    const-string v0, "Fechar"

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1600
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1601
    return-void
.end method

.method private showFontSelector()V
    .registers 5

    .line 1081
    nop

    .line 1082
    const/4 v0, 0x0

    move v1, v0

    :goto_3
    sget-object v2, Lcom/folha/reader/Prefs;->FONT_KEYS:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_1a

    .line 1083
    sget-object v2, Lcom/folha/reader/Prefs;->FONT_KEYS:[Ljava/lang/String;

    aget-object v2, v2, v0

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object v3, v3, Lcom/folha/reader/Prefs;->font:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    move v1, v0

    .line 1082
    :cond_17
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 1085
    :cond_1a
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1086
    const-string v2, "Fonte"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget-object v2, Lcom/folha/reader/Prefs;->FONT_LABELS:[Ljava/lang/String;

    new-instance v3, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda10;

    invoke-direct {v3, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda10;-><init>(Lcom/folha/reader/ReaderActivity;)V

    .line 1087
    invoke-virtual {v0, v2, v1, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1099
    const-string v1, "Cancelar"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1100
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1101
    return-void
.end method

.method private showGestureHint(Ljava/lang/String;)V
    .registers 3

    .line 2820
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->gestureHint:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 2821
    :cond_5
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->gestureHint:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2822
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->gestureHint:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2823
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->gestureHint:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2824
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->gestureHint:Landroid/widget/TextView;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 2825
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->hintHide:Ljava/lang/Runnable;

    if-eqz p1, :cond_2b

    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->hintHide:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2826
    :cond_2b
    return-void
.end method

.method private showIntro()V
    .registers 5

    .line 1495
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/folha/reader/ReaderActivity;->setBars(Z)V

    .line 1496
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda4;-><init>(Lcom/folha/reader/ReaderActivity;)V

    const-wide/16 v2, 0xc80

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1499
    return-void
.end method

.method private showLanguageDialog(Landroid/widget/TextView;Landroid/widget/TextView;)V
    .registers 37

    .line 2384
    move-object/from16 v1, p0

    const-string v32, "th-TH"

    const-string v33, "vi-VN"

    const-string v2, "pt-BR"

    const-string v3, "pt-PT"

    const-string v4, "en-US"

    const-string v5, "en-GB"

    const-string v6, "es-ES"

    const-string v7, "es-MX"

    const-string v8, "fr-FR"

    const-string v9, "de-DE"

    const-string v10, "it-IT"

    const-string v11, "nl-NL"

    const-string v12, "pl-PL"

    const-string v13, "ru-RU"

    const-string v14, "uk-UA"

    const-string v15, "tr-TR"

    const-string v16, "ar-SA"

    const-string v17, "hi-IN"

    const-string v18, "ja-JP"

    const-string v19, "ko-KR"

    const-string v20, "zh-CN"

    const-string v21, "zh-TW"

    const-string v22, "sv-SE"

    const-string v23, "da-DK"

    const-string v24, "no-NO"

    const-string v25, "fi-FI"

    const-string v26, "cs-CZ"

    const-string v27, "el-GR"

    const-string v28, "he-IL"

    const-string v29, "hu-HU"

    const-string v30, "id-ID"

    const-string v31, "ro-RO"

    filled-new-array/range {v2 .. v33}, [Ljava/lang/String;

    move-result-object v2

    .line 2388
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v1}, Lcom/folha/reader/ReaderActivity;->engineLocales()Ljava/util/List;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2389
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v4, 0x0

    if-eqz v0, :cond_69

    .line 2390
    move v5, v4

    :goto_57
    const/16 v0, 0x20

    if-ge v5, v0, :cond_69

    aget-object v0, v2, v5

    .line 2391
    :try_start_5d
    invoke-static {v0}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_64
    .catch Ljava/lang/Exception; {:try_start_5d .. :try_end_64} :catch_65

    goto :goto_66

    :catch_65
    move-exception v0

    .line 2390
    :goto_66
    add-int/lit8 v5, v5, 0x1

    goto :goto_57

    .line 2394
    :cond_69
    invoke-direct {v1}, Lcom/folha/reader/ReaderActivity;->preferredLocale()Ljava/util/Locale;

    move-result-object v0

    .line 2395
    nop

    .line 2396
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_72
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Locale;

    .line 2397
    invoke-virtual {v5}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9c

    .line 2398
    invoke-virtual {v5}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_9c

    const/4 v2, 0x1

    goto :goto_9e

    .line 2399
    :cond_9c
    goto :goto_72

    .line 2396
    :cond_9d
    move v2, v4

    .line 2400
    :goto_9e
    if-nez v2, :cond_a3

    invoke-interface {v3, v4, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 2401
    :cond_a3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2402
    const-string v2, "Autom\u00e1tico (detectar do texto)"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2403
    invoke-direct {v1}, Lcom/folha/reader/ReaderActivity;->preferredLocale()Ljava/util/Locale;

    move-result-object v2

    .line 2404
    nop

    .line 2405
    move v5, v4

    move v6, v5

    :goto_b4
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    if-ge v5, v7, :cond_ec

    .line 2406
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Locale;

    .line 2407
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/Locale;->getDisplayName(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2408
    invoke-virtual {v7}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_e9

    .line 2409
    invoke-virtual {v7}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_e9

    add-int/lit8 v6, v5, 0x1

    .line 2405
    :cond_e9
    add-int/lit8 v5, v5, 0x1

    goto :goto_b4

    .line 2411
    :cond_ec
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2412
    const-string v5, "Idioma do livro"

    invoke-virtual {v2, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-array v4, v4, [Ljava/lang/CharSequence;

    .line 2413
    invoke-interface {v0, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/CharSequence;

    new-instance v4, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda12;

    move-object/from16 v5, p1

    move-object/from16 v7, p2

    invoke-direct {v4, v1, v3, v5, v7}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda12;-><init>(Lcom/folha/reader/ReaderActivity;Ljava/util/List;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v2, v0, v6, v4}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2437
    const-string v2, "Cancelar"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2438
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 2439
    return-void
.end method

.method private showNoteDialog(Ljava/lang/String;II)V
    .registers 20

    .line 1634
    move-object/from16 v1, p0

    new-instance v6, Landroid/app/Dialog;

    invoke-direct {v6, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 1635
    const/4 v0, 0x1

    invoke-virtual {v6, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 1637
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1638
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1639
    const/16 v2, 0x16

    invoke-direct {v1, v2}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v3

    const/16 v8, 0x14

    invoke-direct {v1, v8}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    invoke-direct {v1, v2}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v2

    const/16 v5, 0x10

    invoke-direct {v1, v5}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v5

    invoke-virtual {v7, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1640
    const v2, 0x7f020004

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 1642
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1643
    const-string v3, "Nova nota"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1644
    const v3, -0xc1423

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1645
    const/high16 v3, 0x41900000    # 18.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1646
    const-string v3, "serif"

    invoke-static {v3, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1647
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1649
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1650
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v9, 0x0

    const/16 v4, 0xb4

    if-le v3, v4, :cond_7b

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v5, p1

    invoke-virtual {v5, v9, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\u2026"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_7e

    :cond_7b
    move-object/from16 v5, p1

    move-object v3, v5

    .line 1651
    :goto_7e
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u201c"

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\u201d"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1652
    const v3, -0x485769

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1653
    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1654
    const/4 v10, 0x2

    invoke-direct {v1, v10}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1655
    const/4 v3, 0x6

    invoke-direct {v1, v3}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v3

    const/16 v11, 0xc

    invoke-direct {v1, v11}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v12

    invoke-virtual {v2, v9, v3, v9, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1656
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1658
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1659
    const-string v2, "Escreva sua nota\u2026"

    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1660
    const v2, -0x152032

    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1661
    const v2, -0x77000001

    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1662
    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setTextSize(F)V

    .line 1663
    const v2, 0x800033

    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setGravity(I)V

    .line 1664
    const/4 v2, 0x3

    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setMinLines(I)V

    .line 1665
    const v2, 0x7f020007

    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setBackgroundResource(I)V

    .line 1666
    invoke-direct {v1, v11}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v2

    const/16 v12, 0xa

    invoke-direct {v1, v12}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v13

    invoke-direct {v1, v11}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v11

    invoke-direct {v1, v12}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v14

    invoke-virtual {v3, v2, v13, v11, v14}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1667
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 1668
    const/16 v11, 0x64

    invoke-direct {v1, v11}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v11

    const/4 v13, -0x1

    invoke-direct {v2, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1667
    invoke-virtual {v3, v2}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1669
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1671
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1672
    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1673
    const/16 v2, 0xe

    invoke-direct {v1, v2}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v2

    invoke-virtual {v11, v9, v2, v9, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1675
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1676
    const-string v13, "Cancelar"

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1677
    const/16 v13, 0x11

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 1678
    const v14, 0x7f02000c

    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 1679
    const v15, -0x364458

    invoke-virtual {v2, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1680
    const/high16 v15, 0x41680000    # 14.5f

    invoke-virtual {v2, v15}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1681
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x2e

    invoke-direct {v1, v10}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v15

    invoke-direct {v8, v9, v15, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1682
    invoke-direct {v1, v12}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v12

    invoke-virtual {v8, v9, v9, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1683
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1684
    new-instance v8, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda0;

    invoke-direct {v8, v6}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda0;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1685
    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1687
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1688
    const-string v2, "Salvar"

    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1689
    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 1690
    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 1691
    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setSelected(Z)V

    .line 1692
    const v0, -0xe5edf5

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1693
    const/high16 v0, 0x41680000    # 14.5f

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1694
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v10}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v9, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1695
    new-instance v0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda1;

    move/from16 v4, p2

    move-object v2, v5

    move/from16 v5, p3

    invoke-direct/range {v0 .. v6}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda1;-><init>(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;Landroid/widget/EditText;IILandroid/app/Dialog;)V

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1699
    invoke-virtual {v11, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1700
    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1702
    invoke-virtual {v6, v7}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1703
    invoke-virtual {v6}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 1704
    if-eqz v0, :cond_1d5

    .line 1705
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v9}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1706
    invoke-virtual/range {p0 .. p0}, Lcom/folha/reader/ReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 1707
    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    .line 1708
    const v1, 0x3f0ccccd    # 0.55f

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V

    .line 1709
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 1710
    const/16 v1, 0x14

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 1713
    :cond_1d5
    invoke-virtual {v6}, Landroid/app/Dialog;->show()V

    .line 1714
    return-void
.end method

.method private showTextColorDialog()V
    .registers 13

    .line 1104
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1105
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1106
    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1108
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1109
    const-string v2, "Aa"

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1110
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1111
    const/16 v2, 0x11

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1112
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x38

    invoke-direct {p0, v3}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1113
    const/16 v3, 0xa

    invoke-direct {p0, v3}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v5, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1114
    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1115
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1117
    new-instance v11, Lcom/folha/reader/ReaderActivity$GradientPicker;

    invoke-direct {v11, p0}, Lcom/folha/reader/ReaderActivity$GradientPicker;-><init>(Landroid/content/Context;)V

    .line 1118
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 1119
    const/16 v4, 0x96

    invoke-direct {p0, v4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v4

    const/4 v6, -0x1

    invoke-direct {v2, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1120
    invoke-direct {p0, v3}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v5, v5, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1121
    invoke-virtual {v11, v2}, Lcom/folha/reader/ReaderActivity$GradientPicker;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1122
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->textColor:I

    if-nez v2, :cond_7d

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {v2}, Lcom/folha/reader/Prefs;->currentTheme()Lcom/folha/reader/Themes$Theme;

    move-result-object v2

    iget v2, v2, Lcom/folha/reader/Themes$Theme;->fg:I

    goto :goto_81

    :cond_7d
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->textColor:I

    :goto_81
    invoke-virtual {v11, v2}, Lcom/folha/reader/ReaderActivity$GradientPicker;->setColor(I)V

    .line 1123
    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1125
    new-instance v8, Landroid/widget/EditText;

    invoke-direct {v8, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1126
    const-string v2, "#RRGGBB"

    invoke-virtual {v8, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1127
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->textColor:I

    if-nez v2, :cond_a0

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {v2}, Lcom/folha/reader/Prefs;->currentTheme()Lcom/folha/reader/Themes$Theme;

    move-result-object v2

    iget v2, v2, Lcom/folha/reader/Themes$Theme;->fg:I

    goto :goto_a4

    :cond_a0
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->textColor:I

    :goto_a4
    invoke-static {v2}, Lcom/folha/reader/Themes;->hex(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1128
    const v2, -0x152032

    invoke-virtual {v8, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1129
    const v2, 0x66ffffff

    invoke-virtual {v8, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1130
    const v2, 0x80001

    invoke-virtual {v8, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 1131
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1133
    new-array v10, v1, [Z

    aput-boolean v5, v10, v5

    .line 1134
    new-instance v6, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda6;

    move-object v7, p0

    invoke-direct/range {v6 .. v11}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda6;-><init>(Lcom/folha/reader/ReaderActivity;Landroid/widget/EditText;Landroid/widget/TextView;[ZLcom/folha/reader/ReaderActivity$GradientPicker;)V

    .line 1148
    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, v10, v8, v9}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda7;-><init>(Lcom/folha/reader/ReaderActivity;[ZLandroid/widget/EditText;Landroid/widget/TextView;)V

    invoke-virtual {v11, v1}, Lcom/folha/reader/ReaderActivity$GradientPicker;->setListener(Lcom/folha/reader/ReaderActivity$GradientPicker$Listener;)V

    .line 1159
    new-instance v1, Lcom/folha/reader/ReaderActivity$5;

    invoke-direct {v1, p0, v6}, Lcom/folha/reader/ReaderActivity$5;-><init>(Lcom/folha/reader/ReaderActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v8, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1170
    invoke-interface {v6}, Ljava/lang/Runnable;->run()V

    .line 1172
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1173
    const-string v2, "Cor do texto"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1174
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, v8}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda8;-><init>(Lcom/folha/reader/ReaderActivity;Landroid/widget/EditText;)V

    .line 1175
    const-string v2, "Aplicar"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1181
    const-string v1, "Cancelar"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1182
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 1183
    return-void
.end method

.method private showToc()V
    .registers 5

    .line 1456
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->interacted:Z

    .line 1457
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->barsVisible:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    invoke-direct {p0, v1}, Lcom/folha/reader/ReaderActivity;->setBars(Z)V

    .line 1458
    :cond_b
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget-object v0, v0, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v2, v0, [Ljava/lang/String;

    .line 1459
    nop

    :goto_16
    if-ge v1, v0, :cond_29

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget-object v3, v3, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/folha/reader/Epub$Chapter;

    iget-object v3, v3, Lcom/folha/reader/Epub$Chapter;->title:Ljava/lang/String;

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    .line 1460
    :cond_29
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1461
    const-string v1, "Sum\u00e1rio"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda19;-><init>(Lcom/folha/reader/ReaderActivity;)V

    .line 1462
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1463
    const-string v1, "Fechar"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1464
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 1465
    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0, v0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda20;-><init>(Lcom/folha/reader/ReaderActivity;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 1469
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 1470
    return-void
.end method

.method private showVoiceDialog(Landroid/widget/TextView;)V
    .registers 10

    .line 2325
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    const/4 v1, 0x0

    if-eqz v0, :cond_ec

    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsReady:Z

    if-nez v0, :cond_b

    goto/16 :goto_ec

    .line 2329
    :cond_b
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->preferredLocale()Ljava/util/Locale;

    move-result-object v0

    .line 2330
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2332
    :try_start_14
    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v3}, Landroid/speech/tts/TextToSpeech;->getVoices()Ljava/util/Set;

    move-result-object v3

    .line 2333
    if-eqz v3, :cond_1f

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_1f} :catch_20

    .line 2335
    :cond_1f
    goto :goto_21

    .line 2334
    :catch_20
    move-exception v3

    .line 2336
    :goto_21
    invoke-direct {p0, v2, v0}, Lcom/folha/reader/ReaderActivity;->voicesForBook(Ljava/util/List;Ljava/util/Locale;)Ljava/util/List;

    move-result-object v3

    .line 2337
    nop

    .line 2338
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_53

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/speech/tts/Voice;

    .line 2339
    invoke-virtual {v5}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v7

    if-eqz v7, :cond_52

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_52

    .line 2340
    nop

    .line 2341
    move v4, v6

    goto :goto_54

    .line 2343
    :cond_52
    goto :goto_2a

    .line 2338
    :cond_53
    move v4, v1

    .line 2344
    :goto_54
    if-nez v4, :cond_84

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_84

    .line 2345
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Nenhuma voz para "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/Locale;->getDisplayName(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "; mostrando todas"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    .line 2346
    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 2348
    :cond_84
    new-instance v2, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0, v0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda17;-><init>(Lcom/folha/reader/ReaderActivity;Ljava/util/Locale;)V

    invoke-static {v3, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 2357
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v2, v6

    new-array v2, v2, [Ljava/lang/CharSequence;

    .line 2358
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Autom\u00e1tica ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/Locale;->getDisplayName(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ")"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v1

    .line 2359
    nop

    :goto_b7
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_cd

    .line 2360
    add-int/lit8 v0, v1, 0x1

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/speech/tts/Voice;

    invoke-direct {p0, v1}, Lcom/folha/reader/ReaderActivity;->voiceLabel(Landroid/speech/tts/Voice;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v0

    .line 2359
    move v1, v0

    goto :goto_b7

    .line 2362
    :cond_cd
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2363
    const-string v1, "Escolher voz"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0, v3, p1}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda18;-><init>(Lcom/folha/reader/ReaderActivity;Ljava/util/List;Landroid/widget/TextView;)V

    .line 2364
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 2379
    const-string v0, "Fechar"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 2380
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 2381
    return-void

    .line 2326
    :cond_ec
    :goto_ec
    const-string p1, "Aguarde a voz carregar"

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2327
    return-void
.end method

.method private shutdownTts()V
    .registers 2

    .line 2048
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_15

    .line 2049
    :try_start_4
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->stop()I
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_9} :catch_a

    goto :goto_b

    :catch_a
    move-exception v0

    .line 2050
    :goto_b
    :try_start_b
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->shutdown()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_10} :catch_11

    goto :goto_12

    :catch_11
    move-exception v0

    .line 2051
    :goto_12
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    .line 2053
    :cond_15
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsReady:Z

    .line 2054
    return-void
.end method

.method private speak(Ljava/lang/String;)V
    .registers 11

    .line 2574
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz v0, :cond_173

    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsReady:Z

    if-eqz v0, :cond_173

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    if-nez v0, :cond_e

    goto/16 :goto_173

    .line 2575
    :cond_e
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->cancelWordTask()V

    .line 2576
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsRangeSeen:Z

    .line 2577
    iput v0, p0, Lcom/folha/reader/ReaderActivity;->ttsWordIdx:I

    .line 2578
    iget v1, p0, Lcom/folha/reader/ReaderActivity;->ttsToken:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Lcom/folha/reader/ReaderActivity;->ttsToken:I

    .line 2579
    iput v0, p0, Lcom/folha/reader/ReaderActivity;->ttsDoneCount:I

    .line 2580
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->ttsChunks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2581
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->ttsChunkOffsets:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2582
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->ttsChunkBase:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 2583
    const-string v1, ""

    iput-object v1, p0, Lcom/folha/reader/ReaderActivity;->ttsLastChunkId:Ljava/lang/String;

    .line 2584
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 2585
    move v3, v0

    .line 2586
    :goto_36
    if-ge v3, v1, :cond_ae

    .line 2587
    add-int/lit16 v4, v3, 0xf0

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 2588
    if-ge v4, v1, :cond_82

    .line 2589
    nop

    .line 2590
    move v5, v4

    :goto_42
    add-int/lit8 v6, v3, 0x3c

    if-le v5, v6, :cond_68

    .line 2591
    add-int/lit8 v6, v5, -0x1

    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    .line 2592
    const/16 v7, 0x2e

    if-eq v6, v7, :cond_69

    const/16 v7, 0x21

    if-eq v6, v7, :cond_69

    const/16 v7, 0x3f

    if-eq v6, v7, :cond_69

    const/16 v7, 0x3b

    if-eq v6, v7, :cond_69

    const/16 v7, 0x3a

    if-eq v6, v7, :cond_69

    const/16 v7, 0xa

    if-ne v6, v7, :cond_65

    goto :goto_69

    .line 2590
    :cond_65
    add-int/lit8 v5, v5, -0x1

    goto :goto_42

    :cond_68
    const/4 v5, -0x1

    .line 2594
    :cond_69
    :goto_69
    if-gez v5, :cond_7f

    .line 2595
    move v6, v4

    :goto_6c
    add-int/lit8 v7, v3, 0x28

    if-le v6, v7, :cond_7f

    .line 2596
    add-int/lit8 v7, v6, -0x1

    invoke-virtual {p1, v7}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x20

    if-ne v7, v8, :cond_7c

    move v5, v6

    goto :goto_7f

    .line 2595
    :cond_7c
    add-int/lit8 v6, v6, -0x1

    goto :goto_6c

    .line 2599
    :cond_7f
    :goto_7f
    if-le v5, v3, :cond_82

    move v4, v5

    .line 2601
    :cond_82
    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 2602
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 2603
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_ab

    .line 2604
    invoke-virtual {v6, v0}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 2605
    iget-object v7, p0, Lcom/folha/reader/ReaderActivity;->ttsChunks:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2606
    iget-object v6, p0, Lcom/folha/reader/ReaderActivity;->ttsChunkOffsets:Ljava/util/List;

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2608
    :cond_ab
    nop

    .line 2609
    move v3, v4

    goto :goto_36

    .line 2610
    :cond_ae
    iget p1, p0, Lcom/folha/reader/ReaderActivity;->ttsSeek:I

    if-lez p1, :cond_e2

    .line 2611
    :goto_b2
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->ttsChunks:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_e2

    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->ttsChunkOffsets:Ljava/util/List;

    .line 2612
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->ttsChunks:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr p1, v1

    iget v1, p0, Lcom/folha/reader/ReaderActivity;->ttsSeek:I

    if-gt p1, v1, :cond_e2

    .line 2613
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->ttsChunks:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 2614
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->ttsChunkOffsets:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_b2

    .line 2617
    :cond_e2
    iput v0, p0, Lcom/folha/reader/ReaderActivity;->ttsSeek:I

    .line 2618
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->ttsChunks:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_f0

    .line 2619
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->onPageSpoken()V

    .line 2620
    return-void

    .line 2622
    :cond_f0
    move p1, v0

    :goto_f1
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->ttsChunks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_169

    .line 2623
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "p"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lcom/folha/reader/ReaderActivity;->ttsToken:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "c"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lcom/folha/reader/ReaderActivity;->ttsUtter:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/folha/reader/ReaderActivity;->ttsUtter:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2624
    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->ttsChunkBase:Ljava/util/Map;

    iget-object v4, p0, Lcom/folha/reader/ReaderActivity;->ttsChunkOffsets:Ljava/util/List;

    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-interface {v3, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2625
    iput-object v1, p0, Lcom/folha/reader/ReaderActivity;->ttsLastChunkId:Ljava/lang/String;

    .line 2626
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 2627
    const-string v4, "utteranceId"

    invoke-virtual {v3, v4, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2628
    iget-object v4, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v4, v4, Lcom/folha/reader/Prefs;->ttsVolume:I

    int-to-float v4, v4

    const/high16 v5, 0x42c80000    # 100.0f

    div-float/2addr v4, v5

    .line 2629
    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/4 v5, 0x0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 2628
    const-string v5, "volume"

    invoke-virtual {v3, v5, v4}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 2631
    :try_start_14e
    iget-object v4, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    iget-object v5, p0, Lcom/folha/reader/ReaderActivity;->ttsChunks:Ljava/util/List;

    invoke-interface {v5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    if-nez p1, :cond_15c

    move v6, v0

    goto :goto_15d

    :cond_15c
    move v6, v2

    :goto_15d
    invoke-virtual {v4, v5, v6, v3, v1}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/CharSequence;ILandroid/os/Bundle;Ljava/lang/String;)I
    :try_end_160
    .catch Ljava/lang/Exception; {:try_start_14e .. :try_end_160} :catch_164

    .line 2635
    nop

    .line 2622
    add-int/lit8 p1, p1, 0x1

    goto :goto_f1

    .line 2632
    :catch_164
    move-exception p1

    .line 2633
    invoke-direct {p0, v1}, Lcom/folha/reader/ReaderActivity;->onTtsError(Ljava/lang/String;)V

    .line 2634
    return-void

    .line 2637
    :cond_169
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->ttsLastChunkId:Ljava/lang/String;

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity;->ttsCurrentId:Ljava/lang/String;

    .line 2638
    iget p1, p0, Lcom/folha/reader/ReaderActivity;->ttsSpeakEpoch:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/folha/reader/ReaderActivity;->ttsSpeakEpoch:I

    .line 2639
    return-void

    .line 2574
    :cond_173
    :goto_173
    return-void
.end method

.method private speakCurrentPage()V
    .registers 4

    .line 2505
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-nez v0, :cond_5

    return-void

    .line 2506
    :cond_5
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    const/4 v1, 0x1

    if-nez v0, :cond_10

    .line 2507
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->setupTts()V

    .line 2508
    iput-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->ttsAwaiting:Z

    .line 2509
    return-void

    .line 2511
    :cond_10
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsReady:Z

    if-nez v0, :cond_17

    .line 2512
    iput-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->ttsAwaiting:Z

    .line 2513
    return-void

    .line 2515
    :cond_17
    iput-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->ttsAwaiting:Z

    .line 2516
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda11;-><init>(Lcom/folha/reader/ReaderActivity;)V

    const-string v2, "(function(){try{return RC.ttsPayload();}catch(e){return \'\';}})()"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 2569
    return-void
.end method

.method private speakSoon(J)V
    .registers 6

    .line 2776
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz v0, :cond_19

    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsSpeakScheduled:Z

    if-eqz v0, :cond_9

    goto :goto_19

    .line 2777
    :cond_9
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsSpeakScheduled:Z

    .line 2778
    iget v0, p0, Lcom/folha/reader/ReaderActivity;->ttsSpeakEpoch:I

    .line 2779
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, v0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda9;-><init>(Lcom/folha/reader/ReaderActivity;I)V

    invoke-virtual {v1, v2, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2785
    return-void

    .line 2776
    :cond_19
    :goto_19
    return-void
.end method

.method private startMusic()V
    .registers 5

    .line 2997
    invoke-static {}, Lcom/folha/reader/MusicPlayer;->get()Lcom/folha/reader/MusicPlayer;

    move-result-object v0

    sget-object v1, Lcom/folha/reader/ReaderActivity;->MUSIC_FILES:[Ljava/lang/String;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->musicTrack:I

    aget-object v1, v1, v2

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->musicVol:I

    int-to-float v2, v2

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v2, v3

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v2, v3

    invoke-virtual {v0, p0, v1, v2}, Lcom/folha/reader/MusicPlayer;->play(Landroid/content/Context;Ljava/lang/String;F)V

    .line 2998
    invoke-static {}, Lcom/folha/reader/MusicPlayer;->get()Lcom/folha/reader/MusicPlayer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/folha/reader/MusicPlayer;->isPlaying()Z

    move-result v0

    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->musicPlaying:Z

    .line 2999
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->musicPlaying:Z

    if-nez v0, :cond_33

    .line 3000
    const-string v0, "N\u00e3o foi poss\u00edvel tocar a m\u00fasica"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3002
    :cond_33
    return-void
.end method

.method private startTts()V
    .registers 3

    .line 2461
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz v0, :cond_5

    return-void

    .line 2462
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->interacted:Z

    .line 2463
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    if-nez v1, :cond_f

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->setupTts()V

    .line 2464
    :cond_f
    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    .line 2465
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsWantSpeak:Z

    .line 2466
    iput v0, p0, Lcom/folha/reader/ReaderActivity;->ttsAttempts:I

    .line 2467
    const-string v1, ""

    iput-object v1, p0, Lcom/folha/reader/ReaderActivity;->lastTtsText:Ljava/lang/String;

    .line 2468
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->acquireTtsWake()V

    .line 2469
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->updateTtsButton()V

    .line 2470
    invoke-direct {p0, v0}, Lcom/folha/reader/ReaderActivity;->setBars(Z)V

    .line 2471
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->speakCurrentPage()V

    .line 2472
    return-void
.end method

.method private stopMusic(Z)V
    .registers 2

    .line 3005
    if-eqz p1, :cond_a

    invoke-static {}, Lcom/folha/reader/MusicPlayer;->get()Lcom/folha/reader/MusicPlayer;

    move-result-object p1

    invoke-virtual {p1}, Lcom/folha/reader/MusicPlayer;->release()V

    goto :goto_11

    .line 3006
    :cond_a
    invoke-static {}, Lcom/folha/reader/MusicPlayer;->get()Lcom/folha/reader/MusicPlayer;

    move-result-object p1

    invoke-virtual {p1}, Lcom/folha/reader/MusicPlayer;->pause()V

    .line 3007
    :goto_11
    invoke-static {}, Lcom/folha/reader/MusicPlayer;->get()Lcom/folha/reader/MusicPlayer;

    move-result-object p1

    invoke-virtual {p1}, Lcom/folha/reader/MusicPlayer;->isPlaying()Z

    move-result p1

    iput-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->musicPlaying:Z

    .line 3008
    return-void
.end method

.method private stopTts()V
    .registers 3

    .line 2475
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    .line 2476
    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsAwaiting:Z

    .line 2477
    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsWantSpeak:Z

    .line 2478
    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsSpeakScheduled:Z

    .line 2479
    iput v0, p0, Lcom/folha/reader/ReaderActivity;->ttsAttempts:I

    .line 2480
    const-string v1, ""

    iput-object v1, p0, Lcom/folha/reader/ReaderActivity;->ttsCurrentId:Ljava/lang/String;

    .line 2481
    iput-object v1, p0, Lcom/folha/reader/ReaderActivity;->ttsLastChunkId:Ljava/lang/String;

    .line 2482
    iput v0, p0, Lcom/folha/reader/ReaderActivity;->ttsAdvanceTries:I

    .line 2483
    iput v0, p0, Lcom/folha/reader/ReaderActivity;->ttsDoneCount:I

    .line 2484
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsChunks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 2485
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsChunkOffsets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 2486
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsChunkBase:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 2487
    iput-object v1, p0, Lcom/folha/reader/ReaderActivity;->lastTtsText:Ljava/lang/String;

    .line 2488
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->clearTtsHighlight()V

    .line 2489
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->releaseTtsWake()V

    .line 2490
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_37

    .line 2491
    :try_start_30
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->stop()I
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_35} :catch_36

    goto :goto_37

    :catch_36
    move-exception v0

    .line 2493
    :cond_37
    :goto_37
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->updateTtsButton()V

    .line 2494
    return-void
.end method

.method private textColorName(I)Ljava/lang/String;
    .registers 4

    .line 1276
    const/4 v0, 0x0

    :goto_1
    sget-object v1, Lcom/folha/reader/ReaderActivity;->TEXT_COLORS:[I

    array-length v1, v1

    if-ge v0, v1, :cond_14

    .line 1277
    sget-object v1, Lcom/folha/reader/ReaderActivity;->TEXT_COLORS:[I

    aget v1, v1, v0

    if-ne v1, p1, :cond_11

    sget-object p1, Lcom/folha/reader/ReaderActivity;->TEXT_COLOR_NAMES:[Ljava/lang/String;

    aget-object p1, p1, v0

    return-object p1

    .line 1276
    :cond_11
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1279
    :cond_14
    invoke-static {p1}, Lcom/folha/reader/Themes;->hex(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private themeNameExists(Ljava/lang/String;)Z
    .registers 4

    .line 619
    invoke-static {}, Lcom/folha/reader/Themes;->all()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/folha/reader/Themes$Theme;

    .line 620
    iget-object v1, v1, Lcom/folha/reader/Themes$Theme;->name:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    const/4 p1, 0x1

    return p1

    .line 621
    :cond_1e
    goto :goto_8

    .line 622
    :cond_1f
    const/4 p1, 0x0

    return p1
.end method

.method private toggleMusic()V
    .registers 3

    .line 2960
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->musicPlaying:Z

    if-eqz v0, :cond_f

    .line 2961
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->musicPlaying:Z

    .line 2962
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput-boolean v0, v1, Lcom/folha/reader/Prefs;->musicOn:Z

    .line 2963
    invoke-direct {p0, v0}, Lcom/folha/reader/ReaderActivity;->stopMusic(Z)V

    goto :goto_19

    .line 2965
    :cond_f
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->musicPlaying:Z

    .line 2966
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput-boolean v0, v1, Lcom/folha/reader/Prefs;->musicOn:Z

    .line 2967
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->startMusic()V

    .line 2969
    :goto_19
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {v0, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 2970
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->updateMusicUi()V

    .line 2971
    return-void
.end method

.method private ttsEngineList()Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2849
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2851
    :try_start_5
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.TTS_SERVICE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2852
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    .line 2853
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_19
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    .line 2854
    iget-object v4, v2, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    if-nez v4, :cond_2a

    goto :goto_19

    .line 2855
    :cond_2a
    iget-object v4, v2, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v4, v4, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    .line 2856
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v2

    .line 2857
    if-eqz v2, :cond_44

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-nez v5, :cond_3f

    goto :goto_44

    :cond_3f
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_45

    :cond_44
    :goto_44
    move-object v2, v4

    .line 2858
    :goto_45
    nop

    .line 2859
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v6, v3

    :cond_4b
    :goto_4b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_62

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Ljava/lang/String;

    const/4 v8, 0x1

    aget-object v7, v7, v8

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4b

    move v6, v8

    goto :goto_4b

    .line 2860
    :cond_62
    if-nez v6, :cond_6b

    filled-new-array {v2, v4}, [Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_6b
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_6b} :catch_6d

    .line 2861
    :cond_6b
    goto :goto_19

    .line 2863
    :cond_6c
    goto :goto_6e

    .line 2862
    :catch_6d
    move-exception v1

    .line 2864
    :goto_6e
    return-object v0
.end method

.method private ttsIdToken(Ljava/lang/String;)I
    .registers 7

    .line 2642
    const/4 v0, -0x1

    if-nez p1, :cond_4

    return v0

    .line 2643
    :cond_4
    const/16 v1, 0x63

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 2644
    const/4 v2, 0x1

    if-le v1, v2, :cond_22

    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x70

    if-eq v3, v4, :cond_17

    goto :goto_22

    .line 2646
    :cond_17
    :try_start_17
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_1f} :catch_20

    return p1

    .line 2647
    :catch_20
    move-exception p1

    .line 2648
    return v0

    .line 2644
    :cond_22
    :goto_22
    return v0
.end method

.method private ttsLocale()Ljava/util/Locale;
    .registers 2

    .line 2207
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->preferredLocale()Ljava/util/Locale;

    move-result-object v0

    return-object v0
.end method

.method private typefaceFor(Ljava/lang/String;)Landroid/graphics/Typeface;
    .registers 4

    .line 651
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->fontFileFor(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 652
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 654
    :try_start_c
    invoke-static {v0}, Landroid/graphics/Typeface;->createFromFile(Ljava/io/File;)Landroid/graphics/Typeface;

    move-result-object p1
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_10} :catch_11

    return-object p1

    .line 655
    :catch_11
    move-exception v0

    .line 658
    :cond_12
    const-string v0, "sans"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    sget-object p1, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    return-object p1

    .line 659
    :cond_1d
    const-string v0, "condensed"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    const-string p1, "sans-serif-condensed"

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    return-object p1

    .line 660
    :cond_2d
    const-string v0, "light"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    const-string p1, "sans-serif-light"

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    return-object p1

    .line 661
    :cond_3c
    const-string v0, "mono"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_47

    sget-object p1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    return-object p1

    .line 662
    :cond_47
    sget-object p1, Landroid/graphics/Typeface;->SERIF:Landroid/graphics/Typeface;

    return-object p1
.end method

.method private updateBattery(Landroid/content/Intent;)V
    .registers 5

    .line 3039
    if-eqz p1, :cond_2a

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->hud:Landroid/widget/TextView;

    if-nez v0, :cond_7

    goto :goto_2a

    .line 3040
    :cond_7
    const-string v0, "level"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 3041
    const-string v2, "scale"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 3042
    if-ltz v0, :cond_29

    if-gtz p1, :cond_19

    goto :goto_29

    .line 3043
    :cond_19
    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    int-to-float p1, p1

    div-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Lcom/folha/reader/ReaderActivity;->batteryLevel:I

    .line 3044
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->updateHud()V

    .line 3045
    return-void

    .line 3042
    :cond_29
    :goto_29
    return-void

    .line 3039
    :cond_2a
    :goto_2a
    return-void
.end method

.method private updateChapterEstimate()V
    .registers 9

    .line 3048
    iget v0, p0, Lcom/folha/reader/ReaderActivity;->ratio:F

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 3049
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 3050
    iget-wide v4, p0, Lcom/folha/reader/ReaderActivity;->chapterOpenedAt:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-nez v4, :cond_1b

    iput-wide v2, p0, Lcom/folha/reader/ReaderActivity;->chapterOpenedAt:J

    .line 3051
    :cond_1b
    iget-wide v4, p0, Lcom/folha/reader/ReaderActivity;->chapterOpenedAt:J

    sub-long/2addr v2, v4

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    .line 3053
    const v4, 0x3d23d70a    # 0.04f

    cmpl-float v4, v0, v4

    if-lez v4, :cond_38

    const-wide/16 v4, 0x3a98

    cmp-long v4, v2, v4

    if-lez v4, :cond_38

    .line 3054
    long-to-float v1, v2

    div-float/2addr v1, v0

    float-to-long v0, v1

    sub-long/2addr v0, v2

    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_42

    .line 3056
    :cond_38
    sub-float/2addr v1, v0

    iget v0, p0, Lcom/folha/reader/ReaderActivity;->pages:I

    int-to-float v0, v0

    mul-float/2addr v1, v0

    const v0, 0x471c4000    # 40000.0f

    mul-float/2addr v1, v0

    float-to-long v0, v1

    .line 3058
    :goto_42
    long-to-double v0, v0

    const-wide v2, 0x40ed4c0000000000L    # 60000.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 3059
    const-wide/16 v2, 0x3c

    cmp-long v4, v0, v2

    const-string v5, "~"

    if-gez v4, :cond_6f

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " min"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    goto :goto_97

    :cond_6f
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    div-long v5, v0, v2

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " h "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    rem-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%02d"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    :goto_97
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->chapterLeftText:Ljava/lang/String;

    .line 3060
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->updateHud()V

    .line 3061
    return-void
.end method

.method private updateHud()V
    .registers 8

    .line 3064
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->hud:Landroid/widget/TextView;

    if-nez v0, :cond_5

    return-void

    .line 3065
    :cond_5
    iget v0, p0, Lcom/folha/reader/ReaderActivity;->batteryLevel:I

    const-string v1, "%"

    if-ltz v0, :cond_1f

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/folha/reader/ReaderActivity;->batteryLevel:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_21

    :cond_1f
    const-string v0, "--"

    .line 3066
    :goto_21
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->hud:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "  \u00b7  "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/high16 v4, 0x3f800000    # 1.0f

    iget v5, p0, Lcom/folha/reader/ReaderActivity;->ratio:F

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/4 v5, 0x0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/high16 v6, 0x42c80000    # 100.0f

    mul-float/2addr v4, v6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3067
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->chapterLeftText:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_59

    const-string v1, ""

    goto :goto_6c

    :cond_59
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->chapterLeftText:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_6c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3066
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3068
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {v0}, Lcom/folha/reader/Prefs;->currentTheme()Lcom/folha/reader/Themes$Theme;

    move-result-object v0

    iget v0, v0, Lcom/folha/reader/Themes$Theme;->bg:I

    invoke-static {v0}, Lcom/folha/reader/Themes;->isDark(I)Z

    move-result v0

    .line 3070
    iget v1, p0, Lcom/folha/reader/ReaderActivity;->batteryLevel:I

    if-ltz v1, :cond_97

    iget v1, p0, Lcom/folha/reader/ReaderActivity;->batteryLevel:I

    const/16 v2, 0x14

    if-gt v1, v2, :cond_97

    .line 3071
    if-eqz v0, :cond_93

    const v1, -0x177586

    goto :goto_a0

    :cond_93
    const v1, -0x57cdda

    goto :goto_a0

    .line 3073
    :cond_97
    if-eqz v0, :cond_9d

    const v1, -0xc1423

    goto :goto_a0

    :cond_9d
    const v1, -0xd4dbe4

    .line 3075
    :goto_a0
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->hud:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3076
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->hud:Landroid/widget/TextView;

    const/4 v2, 0x3

    invoke-direct {p0, v2}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x1

    invoke-direct {p0, v3}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    if-eqz v0, :cond_b8

    const/high16 v0, -0x34000000    # -3.3554432E7f

    goto :goto_bb

    :cond_b8
    const v0, -0x55000001

    :goto_bb
    invoke-virtual {v1, v2, v5, v3, v0}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 3077
    return-void
.end method

.method private updateMusicUi()V
    .registers 4

    .line 2987
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tMusicName:Landroid/widget/TextView;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tMusicName:Landroid/widget/TextView;

    sget-object v1, Lcom/folha/reader/ReaderActivity;->MUSIC_NAMES:[Ljava/lang/String;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v2, v2, Lcom/folha/reader/Prefs;->musicTrack:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2988
    :cond_11
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tMusicPlay:Landroid/widget/TextView;

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tMusicPlay:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->musicPlaying:Z

    if-eqz v1, :cond_1e

    const-string v1, "\u275a\u275a"

    goto :goto_20

    :cond_1e
    const-string v1, "\u25b6"

    :goto_20
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2989
    :cond_23
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->floatMusic:Landroid/widget/TextView;

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->floatMusic:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->musicPlaying:Z

    if-eqz v1, :cond_30

    const-string v1, "M\u00fasica \u2016"

    goto :goto_32

    :cond_30
    const-string v1, "M\u00fasica \u25b6"

    :goto_32
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2990
    :cond_35
    return-void
.end method

.method private updateToggles()V
    .registers 3

    .line 450
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tAlign:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v1, v1, Lcom/folha/reader/Prefs;->justify:Z

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 451
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tHyphen:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v1, v1, Lcom/folha/reader/Prefs;->hyphen:Z

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 452
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tKeep:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v1, v1, Lcom/folha/reader/Prefs;->keepOn:Z

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 453
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tTwo:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v1, v1, Lcom/folha/reader/Prefs;->twoPage:Z

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 454
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tScroll:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v1, v1, Lcom/folha/reader/Prefs;->scrollMode:Z

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 455
    return-void
.end method

.method private updateTtsButton()V
    .registers 3

    .line 2497
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsRow:Landroid/widget/TextView;

    if-eqz v0, :cond_19

    .line 2498
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsRow:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz v1, :cond_d

    const-string v1, "Parar leitura"

    goto :goto_f

    :cond_d
    const-string v1, "Ouvir em voz alta"

    :goto_f
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2499
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsRow:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSelected(Z)V

    .line 2501
    :cond_19
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->floatTts:Landroid/widget/TextView;

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->floatTts:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz v1, :cond_26

    const-string v1, "Voz \u2016"

    goto :goto_28

    :cond_26
    const-string v1, "Voz \u25b6"

    :goto_28
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2502
    :cond_2b
    return-void
.end method

.method private voiceLabel(Landroid/speech/tts/Voice;)Ljava/lang/String;
    .registers 7

    .line 2294
    const-string v0, ""

    if-nez p1, :cond_5

    return-object v0

    .line 2295
    :cond_5
    nop

    .line 2297
    :try_start_6
    invoke-virtual {p1}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v1

    if-eqz v1, :cond_19

    invoke-virtual {p1}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/Locale;->getDisplayName(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_18} :catch_1b

    goto :goto_1a

    :cond_19
    move-object v1, v0

    .line 2299
    :goto_1a
    goto :goto_1d

    .line 2298
    :catch_1b
    move-exception v1

    move-object v1, v0

    .line 2300
    :goto_1d
    invoke-virtual {p1}, Landroid/speech/tts/Voice;->getName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_24

    goto :goto_28

    :cond_24
    invoke-virtual {p1}, Landroid/speech/tts/Voice;->getName()Ljava/lang/String;

    move-result-object v0

    .line 2301
    :goto_28
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x20

    if-le v2, v3, :cond_4a

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    const/16 v4, 0x1e

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u2026"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2302
    :cond_4a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 2303
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_58

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2304
    :cond_58
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6c

    .line 2305
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_69

    const-string v1, " \u2014 "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2306
    :cond_69
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2308
    :cond_6c
    invoke-virtual {p1}, Landroid/speech/tts/Voice;->getQuality()I

    move-result v0

    const/16 v1, 0x190

    if-lt v0, v1, :cond_79

    const-string v0, " \u2022 alta"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2309
    :cond_79
    invoke-virtual {p1}, Landroid/speech/tts/Voice;->isNetworkConnectionRequired()Z

    move-result p1

    if-eqz p1, :cond_84

    const-string p1, " \u2022 rede"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2310
    :cond_84
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-nez p1, :cond_8f

    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object p1, p1, Lcom/folha/reader/Prefs;->ttsVoice:Ljava/lang/String;

    goto :goto_93

    :cond_8f
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_93
    return-object p1
.end method

.method private voiceScore(Landroid/speech/tts/Voice;Ljava/util/Locale;)I
    .registers 5

    .line 2268
    nop

    .line 2269
    invoke-virtual {p1}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v0

    if-eqz v0, :cond_2d

    .line 2270
    invoke-virtual {p1}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1c

    const/16 p2, 0x64

    goto :goto_2e

    .line 2271
    :cond_1c
    invoke-virtual {p1}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_2d

    const/16 p2, 0x1e

    goto :goto_2e

    .line 2273
    :cond_2d
    const/4 p2, 0x0

    :goto_2e
    invoke-virtual {p1}, Landroid/speech/tts/Voice;->getQuality()I

    move-result v0

    div-int/lit8 v0, v0, 0xa

    const/16 v1, 0x32

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    add-int/2addr p2, v0

    .line 2274
    invoke-virtual {p1}, Landroid/speech/tts/Voice;->isNetworkConnectionRequired()Z

    move-result p1

    if-nez p1, :cond_43

    add-int/lit8 p2, p2, 0x14

    .line 2275
    :cond_43
    return p2
.end method

.method private voicesForBook(Ljava/util/List;Ljava/util/Locale;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/speech/tts/Voice;",
            ">;",
            "Ljava/util/Locale;",
            ")",
            "Ljava/util/List<",
            "Landroid/speech/tts/Voice;",
            ">;"
        }
    .end annotation

    .line 2279
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2280
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_33

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/speech/tts/Voice;

    .line 2281
    if-eqz v2, :cond_32

    invoke-virtual {v2}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v3

    if-eqz v3, :cond_32

    .line 2282
    invoke-virtual {p2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_32

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2283
    :cond_32
    goto :goto_9

    .line 2284
    :cond_33
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3a

    return-object p1

    .line 2285
    :cond_3a
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 2286
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_43
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/speech/tts/Voice;

    .line 2287
    invoke-virtual {v2}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v3

    .line 2288
    if-eqz v3, :cond_69

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_69

    invoke-virtual {p2}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6c

    :cond_69
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2289
    :cond_6c
    goto :goto_43

    .line 2290
    :cond_6d
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_74

    goto :goto_75

    :cond_74
    move-object v0, p1

    :goto_75
    return-object v0
.end method


# virtual methods
.method synthetic lambda$advanceTtsPage$82$com-folha-reader-ReaderActivity(I)V
    .registers 4

    .line 2765
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz v0, :cond_f

    iget v0, p0, Lcom/folha/reader/ReaderActivity;->ttsSpeakEpoch:I

    if-eq v0, p1, :cond_9

    goto :goto_f

    .line 2766
    :cond_9
    const-wide/16 v0, 0x1f4

    invoke-direct {p0, v0, v1}, Lcom/folha/reader/ReaderActivity;->speakSoon(J)V

    .line 2767
    return-void

    .line 2765
    :cond_f
    :goto_f
    return-void
.end method

.method synthetic lambda$advanceTtsPage$83$com-folha-reader-ReaderActivity(II)V
    .registers 6

    .line 2759
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-nez v0, :cond_5

    return-void

    .line 2760
    :cond_5
    iget v0, p0, Lcom/folha/reader/ReaderActivity;->page:I

    if-ne v0, p1, :cond_29

    .line 2761
    iget p1, p0, Lcom/folha/reader/ReaderActivity;->ttsAdvanceTries:I

    const/4 v0, 0x2

    if-ge p1, v0, :cond_32

    .line 2762
    iget p1, p0, Lcom/folha/reader/ReaderActivity;->ttsAdvanceTries:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/folha/reader/ReaderActivity;->ttsAdvanceTries:I

    .line 2763
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    const-string v0, "(function(){try{return RC.ttsForceNext();}catch(e){return 0;}})()"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 2764
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda36;

    invoke-direct {v0, p0, p2}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda36;-><init>(Lcom/folha/reader/ReaderActivity;I)V

    const-wide/16 v1, 0x2bc

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_32

    .line 2769
    :cond_29
    iget p1, p0, Lcom/folha/reader/ReaderActivity;->ttsSpeakEpoch:I

    if-ne p1, p2, :cond_32

    .line 2770
    const-wide/16 p1, 0x140

    invoke-direct {p0, p1, p2}, Lcom/folha/reader/ReaderActivity;->speakSoon(J)V

    .line 2772
    :cond_32
    :goto_32
    return-void
.end method

.method synthetic lambda$bindSliders$41$com-folha-reader-ReaderActivity(I)V
    .registers 3

    .line 986
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput p1, v0, Lcom/folha/reader/Prefs;->size:I

    return-void
.end method

.method synthetic lambda$bindSliders$42$com-folha-reader-ReaderActivity(I)V
    .registers 3

    .line 987
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput p1, v0, Lcom/folha/reader/Prefs;->line:I

    return-void
.end method

.method synthetic lambda$bindSliders$43$com-folha-reader-ReaderActivity(I)V
    .registers 3

    .line 988
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput p1, v0, Lcom/folha/reader/Prefs;->para:I

    return-void
.end method

.method synthetic lambda$bindSliders$44$com-folha-reader-ReaderActivity(I)V
    .registers 3

    .line 989
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput p1, v0, Lcom/folha/reader/Prefs;->indent:I

    return-void
.end method

.method synthetic lambda$bindSliders$45$com-folha-reader-ReaderActivity(I)V
    .registers 3

    .line 990
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput p1, v0, Lcom/folha/reader/Prefs;->margin:I

    return-void
.end method

.method synthetic lambda$bindSliders$46$com-folha-reader-ReaderActivity(I)V
    .registers 3

    .line 991
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput p1, v0, Lcom/folha/reader/Prefs;->letter:I

    return-void
.end method

.method synthetic lambda$bindSliders$47$com-folha-reader-ReaderActivity(I)V
    .registers 3

    .line 993
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput p1, v0, Lcom/folha/reader/Prefs;->bright:I

    .line 994
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyBrightness()V

    .line 995
    return-void
.end method

.method synthetic lambda$bindSliders$48$com-folha-reader-ReaderActivity(I)V
    .registers 3

    .line 996
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput p1, v0, Lcom/folha/reader/Prefs;->pageSpeed:I

    return-void
.end method

.method synthetic lambda$bindSliders$49$com-folha-reader-ReaderActivity(I)V
    .registers 3

    .line 997
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput p1, v0, Lcom/folha/reader/Prefs;->texStrength:I

    return-void
.end method

.method synthetic lambda$bindSliders$50$com-folha-reader-ReaderActivity(I)V
    .registers 3

    .line 999
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput p1, v0, Lcom/folha/reader/Prefs;->musicVol:I

    .line 1000
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyMusicVolume()V

    .line 1001
    return-void
.end method

.method synthetic lambda$bindSliders$51$com-folha-reader-ReaderActivity(I)V
    .registers 4

    .line 1003
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput p1, v0, Lcom/folha/reader/Prefs;->ttsRate:I

    .line 1004
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_1f

    .line 1006
    :try_start_8
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    int-to-float p1, p1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p1, v1

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/speech/tts/TextToSpeech;->setSpeechRate(F)I
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_1d} :catch_1e

    .line 1008
    goto :goto_1f

    .line 1007
    :catch_1e
    move-exception p1

    .line 1010
    :cond_1f
    :goto_1f
    return-void
.end method

.method synthetic lambda$bindViews$0$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 2

    .line 281
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->closePanel()V

    return-void
.end method

.method synthetic lambda$bindViews$1$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 2

    .line 292
    iget-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz p1, :cond_8

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->stopTts()V

    goto :goto_b

    .line 293
    :cond_8
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->startTts()V

    .line 294
    :goto_b
    return-void
.end method

.method synthetic lambda$bindViews$10$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 2

    .line 322
    const/4 p1, -0x1

    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->changeTrack(I)V

    return-void
.end method

.method synthetic lambda$bindViews$11$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 2

    .line 323
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->changeTrack(I)V

    return-void
.end method

.method synthetic lambda$bindViews$12$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 2

    .line 324
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->toggleMusic()V

    return-void
.end method

.method synthetic lambda$bindViews$13$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 2

    .line 328
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->closePanel()V

    return-void
.end method

.method synthetic lambda$bindViews$14$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 2

    .line 357
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->showFontSelector()V

    return-void
.end method

.method synthetic lambda$bindViews$15$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 3

    .line 388
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v0, v0, Lcom/folha/reader/Prefs;->justify:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p1, Lcom/folha/reader/Prefs;->justify:Z

    .line 389
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 390
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->updateToggles()V

    .line 391
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyLive()V

    .line 392
    return-void
.end method

.method synthetic lambda$bindViews$16$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 3

    .line 394
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v0, v0, Lcom/folha/reader/Prefs;->hyphen:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p1, Lcom/folha/reader/Prefs;->hyphen:Z

    .line 395
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 396
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->updateToggles()V

    .line 397
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyLive()V

    .line 398
    return-void
.end method

.method synthetic lambda$bindViews$17$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 3

    .line 400
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v0, v0, Lcom/folha/reader/Prefs;->twoPage:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p1, Lcom/folha/reader/Prefs;->twoPage:Z

    .line 401
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->tTwo:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v0, v0, Lcom/folha/reader/Prefs;->twoPage:Z

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setSelected(Z)V

    .line 402
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 403
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyLive()V

    .line 404
    return-void
.end method

.method synthetic lambda$bindViews$18$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 3

    .line 407
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v0, v0, Lcom/folha/reader/Prefs;->scrollMode:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p1, Lcom/folha/reader/Prefs;->scrollMode:Z

    .line 408
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->tScroll:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v0, v0, Lcom/folha/reader/Prefs;->scrollMode:Z

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setSelected(Z)V

    .line 409
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 410
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyLive()V

    .line 411
    return-void
.end method

.method synthetic lambda$bindViews$19$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 3

    .line 414
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v0, v0, Lcom/folha/reader/Prefs;->keepOn:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p1, Lcom/folha/reader/Prefs;->keepOn:Z

    .line 415
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 416
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->updateToggles()V

    .line 417
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyKeepOn()V

    .line 418
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyLive()V

    .line 419
    return-void
.end method

.method synthetic lambda$bindViews$2$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 2

    .line 295
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->toggleMusic()V

    return-void
.end method

.method synthetic lambda$bindViews$20$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 2

    .line 421
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1}, Lcom/folha/reader/Prefs;->reset()V

    .line 422
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 423
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->refreshControls()V

    .line 424
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyBrightness()V

    .line 425
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyKeepOn()V

    .line 426
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyLive()V

    .line 427
    return-void
.end method

.method synthetic lambda$bindViews$21$com-folha-reader-ReaderActivity(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5

    .line 430
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_44

    :pswitch_8
    goto :goto_42

    .line 438
    :pswitch_9
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v1, p0, Lcom/folha/reader/ReaderActivity;->touchX:F

    sub-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v1, 0x41b00000    # 22.0f

    cmpl-float p1, p1, v1

    if-gtz p1, :cond_29

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget p2, p0, Lcom/folha/reader/ReaderActivity;->touchY:F

    sub-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v1

    if-lez p1, :cond_42

    :cond_29
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->touchMoved:Z

    goto :goto_42

    .line 432
    :pswitch_2d
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/folha/reader/ReaderActivity;->touchX:F

    .line 433
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/folha/reader/ReaderActivity;->touchY:F

    .line 434
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/folha/reader/ReaderActivity;->touchT:J

    .line 435
    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->touchMoved:Z

    .line 436
    nop

    .line 443
    :cond_42
    :goto_42
    return v0

    nop

    :pswitch_data_44
    .packed-switch 0x0
        :pswitch_2d
        :pswitch_8
        :pswitch_9
    .end packed-switch
.end method

.method synthetic lambda$bindViews$22$com-folha-reader-ReaderActivity()V
    .registers 4

    .line 446
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RC.apply("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/folha/reader/ReaderActivity;->ratio:F

    invoke-direct {p0, v2}, Lcom/folha/reader/ReaderActivity;->settingsJson(F)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method synthetic lambda$bindViews$3$com-folha-reader-ReaderActivity(Landroid/view/View;)Z
    .registers 2

    .line 297
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->showFloatControls(Z)V

    .line 298
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$bindViews$4$com-folha-reader-ReaderActivity(Landroid/view/View;)Z
    .registers 2

    .line 301
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->showFloatControls(Z)V

    .line 302
    return p1
.end method

.method synthetic lambda$bindViews$5$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 2

    .line 308
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->finish()V

    return-void
.end method

.method synthetic lambda$bindViews$6$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 2

    .line 309
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->showToc()V

    return-void
.end method

.method synthetic lambda$bindViews$7$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 2

    .line 311
    iget-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz p1, :cond_8

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->stopTts()V

    goto :goto_b

    .line 312
    :cond_8
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->startTts()V

    .line 313
    :goto_b
    return-void
.end method

.method synthetic lambda$bindViews$8$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 2

    .line 316
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->ttsVoiceVal:Landroid/widget/TextView;

    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->showVoiceDialog(Landroid/widget/TextView;)V

    return-void
.end method

.method synthetic lambda$bindViews$9$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 2

    .line 319
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->showEngineDialog()V

    return-void
.end method

.method synthetic lambda$buildEffects$37$com-folha-reader-ReaderActivity(ILandroid/view/View;)V
    .registers 3

    .line 858
    iget-object p2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput p1, p2, Lcom/folha/reader/Prefs;->pageEffect:I

    .line 859
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 860
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->refreshEffectButtons()V

    .line 861
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyLive()V

    .line 862
    return-void
.end method

.method synthetic lambda$buildFonts$29$com-folha-reader-ReaderActivity(Ljava/lang/String;Landroid/view/View;)V
    .registers 3

    .line 711
    const-string p2, "custom"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_12

    invoke-static {p0}, Lcom/folha/reader/Library;->customFont(Landroid/content/Context;)Ljava/io/File;

    move-result-object p2

    if-nez p2, :cond_12

    .line 712
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->pickFont()V

    .line 713
    return-void

    .line 715
    :cond_12
    iget-object p2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput-object p1, p2, Lcom/folha/reader/Prefs;->font:Ljava/lang/String;

    .line 716
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 717
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->refreshFontButtons()V

    .line 718
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyLive()V

    .line 719
    return-void
.end method

.method synthetic lambda$buildFonts$32$com-folha-reader-ReaderActivity(Ljava/lang/String;Landroid/view/View;)V
    .registers 3

    .line 743
    iget-object p2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput-object p1, p2, Lcom/folha/reader/Prefs;->font:Ljava/lang/String;

    .line 744
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 745
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->refreshFontButtons()V

    .line 746
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyLive()V

    .line 747
    return-void
.end method

.method synthetic lambda$buildFonts$33$com-folha-reader-ReaderActivity(Ljava/lang/String;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 753
    iget-object p3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object p3, p3, Lcom/folha/reader/Prefs;->font:Ljava/lang/String;

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 754
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    const-string p3, "literata"

    iput-object p3, p1, Lcom/folha/reader/Prefs;->font:Ljava/lang/String;

    .line 755
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 757
    :cond_15
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 758
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->buildFonts()V

    .line 759
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyLive()V

    .line 760
    return-void
.end method

.method synthetic lambda$buildFonts$34$com-folha-reader-ReaderActivity(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Landroid/view/View;)Z
    .registers 5

    .line 749
    new-instance p4, Landroid/app/AlertDialog$Builder;

    invoke-direct {p4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 750
    invoke-virtual {p4, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 751
    const-string p4, "Remover esta fonte?"

    invoke-virtual {p1, p4}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p4, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda34;

    invoke-direct {p4, p0, p2, p3}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda34;-><init>(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;Ljava/io/File;)V

    .line 752
    const-string p2, "Remover"

    invoke-virtual {p1, p2, p4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 761
    const-string p2, "Cancelar"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 762
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 763
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$buildFonts$35$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 2

    .line 778
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->pickFont()V

    return-void
.end method

.method synthetic lambda$buildTextColors$52$com-folha-reader-ReaderActivity(ILandroid/view/View;)V
    .registers 4

    .line 1053
    iget-object p2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    sget-object v0, Lcom/folha/reader/ReaderActivity;->TEXT_COLORS:[I

    aget p1, v0, p1

    iput p1, p2, Lcom/folha/reader/Prefs;->textColor:I

    .line 1054
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 1055
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->refreshTextColorButtons()V

    .line 1056
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyLive()V

    .line 1057
    return-void
.end method

.method synthetic lambda$buildTextColors$53$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 2

    .line 1075
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->showTextColorDialog()V

    return-void
.end method

.method synthetic lambda$buildTextures$36$com-folha-reader-ReaderActivity(ILandroid/view/View;)V
    .registers 3

    .line 819
    iget-object p2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput p1, p2, Lcom/folha/reader/Prefs;->texture:I

    .line 820
    iget-object p2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    if-lez p1, :cond_a

    const/4 p1, 0x1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    iput-boolean p1, p2, Lcom/folha/reader/Prefs;->paper:Z

    .line 821
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 822
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->refreshTextureButtons()V

    .line 823
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyLive()V

    .line 824
    return-void
.end method

.method synthetic lambda$buildThemes$23$com-folha-reader-ReaderActivity(ILandroid/view/View;)V
    .registers 3

    .line 479
    iget-object p2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput p1, p2, Lcom/folha/reader/Prefs;->theme:I

    .line 480
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 481
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->refreshThemeButtons()V

    .line 482
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyThemeChrome()V

    .line 483
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyLive()V

    .line 484
    return-void
.end method

.method synthetic lambda$buildThemes$24$com-folha-reader-ReaderActivity(ILandroid/content/DialogInterface;I)V
    .registers 4

    .line 490
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->deleteCustomTheme(I)V

    return-void
.end method

.method synthetic lambda$buildThemes$25$com-folha-reader-ReaderActivity(Lcom/folha/reader/Themes$Theme;ILandroid/view/View;)Z
    .registers 4

    .line 487
    new-instance p3, Landroid/app/AlertDialog$Builder;

    invoke-direct {p3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object p1, p1, Lcom/folha/reader/Themes$Theme;->name:Ljava/lang/String;

    .line 488
    invoke-virtual {p3, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 489
    const-string p3, "Excluir este tema?"

    invoke-virtual {p1, p3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p3, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda5;

    invoke-direct {p3, p0, p2}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda5;-><init>(Lcom/folha/reader/ReaderActivity;I)V

    .line 490
    const-string p2, "Excluir"

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 491
    const-string p2, "Cancelar"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 492
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 493
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$buildThemes$26$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 2

    .line 513
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->showCustomThemeDialog()V

    return-void
.end method

.method synthetic lambda$closePanel$74$com-folha-reader-ReaderActivity()V
    .registers 3

    .line 1994
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->panel:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$hideGestureHintDelayed$86$com-folha-reader-ReaderActivity()V
    .registers 3

    .line 2832
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->gestureHint:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$hideGestureHintDelayed$87$com-folha-reader-ReaderActivity()V
    .registers 4

    .line 2831
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->gestureHint:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda27;-><init>(Lcom/folha/reader/ReaderActivity;)V

    .line 2832
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2831
    return-void
.end method

.method synthetic lambda$onActivityResult$38$com-folha-reader-ReaderActivity(Ljava/lang/String;)V
    .registers 5

    .line 928
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "user:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/folha/reader/Prefs;->font:Ljava/lang/String;

    .line 929
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 930
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->buildFonts()V

    .line 931
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyLive()V

    .line 932
    const-string p1, "Fonte adicionada"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 933
    return-void
.end method

.method synthetic lambda$onActivityResult$39$com-folha-reader-ReaderActivity()V
    .registers 3

    .line 935
    const-string v0, "N\u00e3o foi poss\u00edvel carregar a fonte"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$onActivityResult$40$com-folha-reader-ReaderActivity(Landroid/net/Uri;)V
    .registers 11

    .line 899
    const-string v1, "-"

    const-string v2, "minha-fonte"

    .line 901
    :try_start_4
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_8} :catch_42

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v4, p1

    :try_start_d
    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    .line 902
    if-eqz p1, :cond_3f

    .line 903
    const-string v0, "_display_name"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 904
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_3c

    if-ltz v0, :cond_3c

    .line 905
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 906
    if-eqz v0, :cond_3c

    .line 907
    const-string v3, "\\.[TtAaRr][Tt][FfFf]$"

    const-string v5, ""

    invoke-virtual {v0, v3, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "[^A-Za-z0-9._-]"

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 908
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3c

    move-object v2, v0

    .line 911
    :cond_3c
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_3f} :catch_40

    .line 914
    :cond_3f
    goto :goto_44

    .line 913
    :catch_40
    move-exception v0

    goto :goto_44

    :catch_42
    move-exception v0

    move-object v4, p1

    .line 915
    :goto_44
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "user-"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, ".ttf"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 916
    const/4 v5, 0x2

    .line 917
    :goto_5e
    new-instance v6, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v7

    invoke-direct {v6, v7, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_8e

    .line 918
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    add-int/lit8 v6, v5, 0x1

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    move v5, v6

    goto :goto_5e

    .line 920
    :cond_8e
    nop

    .line 921
    :try_start_8f
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_97
    .catch Ljava/lang/Exception; {:try_start_8f .. :try_end_97} :catch_e8

    .line 922
    :try_start_97
    new-instance v2, Ljava/io/FileOutputStream;

    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v3

    invoke-direct {v0, v3, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_a5
    .catchall {:try_start_97 .. :try_end_a5} :catchall_db

    .line 923
    if-eqz v1, :cond_ca

    .line 924
    const/16 v0, 0x4000

    :try_start_a9
    new-array v0, v0, [B

    .line 926
    :goto_ab
    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_b6

    const/4 v4, 0x0

    invoke-virtual {v2, v0, v4, v3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_ab

    .line 927
    :cond_b6
    new-instance v0, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda25;

    invoke-direct {v0, p0, p1}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda25;-><init>(Lcom/folha/reader/ReaderActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_be
    .catchall {:try_start_a9 .. :try_end_be} :catchall_c7

    .line 934
    :try_start_be
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_c1
    .catchall {:try_start_be .. :try_end_c1} :catchall_db

    if-eqz v1, :cond_c6

    :try_start_c3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_c6
    .catch Ljava/lang/Exception; {:try_start_c3 .. :try_end_c6} :catch_e8

    .line 936
    :cond_c6
    goto :goto_f1

    .line 921
    :catchall_c7
    move-exception v0

    move-object p1, v0

    goto :goto_d2

    .line 923
    :cond_ca
    :try_start_ca
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "Fonte inv\u00e1lida"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_d2
    .catchall {:try_start_ca .. :try_end_d2} :catchall_c7

    .line 921
    :goto_d2
    :try_start_d2
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_d5
    .catchall {:try_start_d2 .. :try_end_d5} :catchall_d6

    goto :goto_da

    :catchall_d6
    move-exception v0

    :try_start_d7
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_da
    throw p1
    :try_end_db
    .catchall {:try_start_d7 .. :try_end_db} :catchall_db

    :catchall_db
    move-exception v0

    move-object p1, v0

    if-eqz v1, :cond_e7

    :try_start_df
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_e2
    .catchall {:try_start_df .. :try_end_e2} :catchall_e3

    goto :goto_e7

    :catchall_e3
    move-exception v0

    :try_start_e4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e7
    :goto_e7
    throw p1
    :try_end_e8
    .catch Ljava/lang/Exception; {:try_start_e4 .. :try_end_e8} :catch_e8

    .line 934
    :catch_e8
    move-exception v0

    .line 935
    new-instance p1, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda26;

    invoke-direct {p1, p0}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda26;-><init>(Lcom/folha/reader/ReaderActivity;)V

    invoke-virtual {p0, p1}, Lcom/folha/reader/ReaderActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 937
    :goto_f1
    return-void
.end method

.method synthetic lambda$onTtsError$85$com-folha-reader-ReaderActivity()V
    .registers 2

    .line 2798
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz v0, :cond_b

    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsAwaiting:Z

    if-nez v0, :cond_b

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->speakCurrentPage()V

    .line 2799
    :cond_b
    return-void
.end method

.method synthetic lambda$onTtsStart$80$com-folha-reader-ReaderActivity(Ljava/lang/String;)V
    .registers 2

    .line 2660
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->scheduleNextWord(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$openPanel$73$com-folha-reader-ReaderActivity()V
    .registers 4

    .line 1984
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->panel:Landroid/widget/LinearLayout;

    const/16 v1, 0x1a

    invoke-direct {p0, v1}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 1985
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->panel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 1986
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xe6

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1987
    return-void
.end method

.method synthetic lambda$renderNotesList$67$com-folha-reader-ReaderActivity(Landroid/view/View;)V
    .registers 4

    .line 1767
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.SEND"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1768
    const-string v0, "text/plain"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1769
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Notas \u2014 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    if-eqz v1, :cond_20

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget-object v1, v1, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    goto :goto_22

    :cond_20
    const-string v1, ""

    :goto_22
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.extra.SUBJECT"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1770
    const-string v0, "android.intent.extra.TEXT"

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->markdownNotes()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1771
    const-string v0, "Compartilhar notas"

    invoke-static {p1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/folha/reader/ReaderActivity;->startActivity(Landroid/content/Intent;)V

    .line 1772
    return-void
.end method

.method synthetic lambda$renderNotesList$68$com-folha-reader-ReaderActivity(Lorg/json/JSONObject;Landroid/view/View;)V
    .registers 7

    .line 1828
    const-string p2, "p"

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 1829
    const-string v1, "pg"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1830
    const-string v2, "ch"

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    if-le v1, v0, :cond_26

    int-to-float p2, p2

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p2, v0

    int-to-float v1, v1

    sub-float/2addr v1, v0

    div-float/2addr p2, v1

    goto :goto_27

    :cond_26
    const/4 p2, 0x0

    :goto_27
    invoke-direct {p0, p1, p2}, Lcom/folha/reader/ReaderActivity;->loadChapter(IF)V

    .line 1831
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->closePanel()V

    .line 1832
    return-void
.end method

.method synthetic lambda$renderNotesList$69$com-folha-reader-ReaderActivity(ILandroid/view/View;)V
    .registers 3

    .line 1841
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->annotations()Lorg/json/JSONArray;

    move-result-object p2

    .line 1842
    invoke-virtual {p2, p1}, Lorg/json/JSONArray;->remove(I)Ljava/lang/Object;

    .line 1843
    invoke-direct {p0, p2}, Lcom/folha/reader/ReaderActivity;->saveAnnotations(Lorg/json/JSONArray;)V

    .line 1844
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->renderNotesList()V

    .line 1845
    return-void
.end method

.method synthetic lambda$scheduleNextWord$81$com-folha-reader-ReaderActivity(Ljava/lang/String;)V
    .registers 2

    .line 2680
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->scheduleNextWord(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$setBars$60$com-folha-reader-ReaderActivity(Landroid/widget/LinearLayout;)V
    .registers 3

    .line 1488
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->barsVisible:Z

    if-nez v0, :cond_9

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1489
    :cond_9
    return-void
.end method

.method synthetic lambda$setupPanelTabs$70$com-folha-reader-ReaderActivity(ILandroid/view/View;)V
    .registers 3

    .line 1883
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->selectTab(I)V

    return-void
.end method

.method synthetic lambda$setupPanelTabs$72$com-folha-reader-ReaderActivity(Landroid/view/GestureDetector;Landroid/view/View;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 7

    .line 1909
    invoke-virtual {p1, p4}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 1910
    invoke-virtual {p4}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/high16 p3, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_8e

    goto/16 :goto_8c

    .line 1916
    :pswitch_10
    iget-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->draggingPanel:Z

    if-eqz p1, :cond_8c

    .line 1917
    invoke-virtual {p4}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget p2, p0, Lcom/folha/reader/ReaderActivity;->dragStartY:F

    sub-float/2addr p1, p2

    .line 1918
    cmpl-float p2, p1, v1

    if-lez p2, :cond_3d

    .line 1919
    iget-object p2, p0, Lcom/folha/reader/ReaderActivity;->panel:Landroid/widget/LinearLayout;

    const p4, 0x3f333333    # 0.7f

    mul-float/2addr p4, p1

    invoke-virtual {p2, p4}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 1920
    iget-object p2, p0, Lcom/folha/reader/ReaderActivity;->panel:Landroid/widget/LinearLayout;

    const/16 p4, 0x2bc

    invoke-direct {p0, p4}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result p4

    int-to-float p4, p4

    div-float/2addr p1, p4

    sub-float/2addr p3, p1

    const p1, 0x3eb33333    # 0.35f

    invoke-static {p1, p3}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 1922
    :cond_3d
    goto :goto_8c

    .line 1926
    :pswitch_3e
    iget-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->draggingPanel:Z

    if-eqz p1, :cond_8c

    .line 1927
    invoke-virtual {p4}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget p2, p0, Lcom/folha/reader/ReaderActivity;->dragStartY:F

    sub-float/2addr p1, p2

    .line 1928
    const/16 p2, 0x82

    invoke-direct {p0, p2}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result p2

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_58

    .line 1929
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->closePanel()V

    goto :goto_79

    .line 1930
    :cond_58
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getTranslationY()F

    move-result p1

    cmpl-float p1, p1, v1

    if-eqz p1, :cond_79

    .line 1931
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 p2, 0x96

    invoke-virtual {p1, p2, p3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1933
    :cond_79
    :goto_79
    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->draggingPanel:Z

    goto :goto_8c

    .line 1912
    :pswitch_7c
    invoke-virtual {p4}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/folha/reader/ReaderActivity;->dragStartY:F

    .line 1913
    const/4 p1, -0x1

    invoke-virtual {p2, p1}, Landroid/view/View;->canScrollVertically(I)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->draggingPanel:Z

    .line 1914
    nop

    .line 1937
    :cond_8c
    :goto_8c
    return v0

    nop

    :pswitch_data_8e
    .packed-switch 0x0
        :pswitch_7c
        :pswitch_3e
        :pswitch_10
        :pswitch_3e
    .end packed-switch
.end method

.method synthetic lambda$setupTts$75$com-folha-reader-ReaderActivity(I)V
    .registers 2

    .line 2016
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->onTtsInit(I)V

    return-void
.end method

.method synthetic lambda$showCustomThemeDialog$27$com-folha-reader-ReaderActivity(Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/EditText;)V
    .registers 6

    .line 571
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const v0, -0x50914

    invoke-static {p1, v0}, Lcom/folha/reader/Themes;->readColor(Ljava/lang/String;I)I

    move-result p1

    .line 572
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 573
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 574
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 575
    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result p1

    const v1, 0x33ffffff

    invoke-virtual {v0, p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 576
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 577
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const p3, -0xd4dbe4

    invoke-static {p1, p3}, Lcom/folha/reader/Themes;->readColor(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 578
    return-void
.end method

.method synthetic lambda$showCustomThemeDialog$28$com-folha-reader-ReaderActivity(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .registers 14

    .line 599
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 600
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-eqz p5, :cond_14

    const-string p1, "Meu tema"

    .line 601
    :cond_14
    nop

    .line 602
    const/4 p5, 0x2

    move-object v1, p1

    :goto_17
    invoke-direct {p0, v1}, Lcom/folha/reader/ReaderActivity;->themeNameExists(Ljava/lang/String;)Z

    move-result p6

    if-eqz p6, :cond_37

    new-instance p6, Ljava/lang/StringBuilder;

    invoke-direct {p6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    const-string v0, " "

    invoke-virtual {p6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    add-int/lit8 p5, p5, 0x1

    goto :goto_17

    .line 603
    :cond_37
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const p2, -0x50914

    invoke-static {p1, p2}, Lcom/folha/reader/Themes;->readColor(Ljava/lang/String;I)I

    move-result v2

    .line 604
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const p2, -0xd4dbe4

    invoke-static {p1, p2}, Lcom/folha/reader/Themes;->readColor(Ljava/lang/String;I)I

    move-result v3

    .line 605
    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const p2, -0x5697d6

    invoke-static {p1, p2}, Lcom/folha/reader/Themes;->readColor(Ljava/lang/String;I)I

    move-result v4

    .line 606
    invoke-static {}, Lcom/folha/reader/Themes;->custom()Ljava/util/List;

    move-result-object p1

    new-instance v0, Lcom/folha/reader/Themes$Theme;

    invoke-static {v2}, Lcom/folha/reader/Themes;->isDark(I)Z

    move-result v5

    const/4 v6, 0x1

    invoke-direct/range {v0 .. v6}, Lcom/folha/reader/Themes$Theme;-><init>(Ljava/lang/String;IIIZZ)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 607
    invoke-static {p0}, Lcom/folha/reader/Themes;->saveCustom(Landroid/content/Context;)V

    .line 608
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-static {}, Lcom/folha/reader/Themes;->all()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    iput p2, p1, Lcom/folha/reader/Prefs;->theme:I

    .line 609
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 610
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->buildThemes()V

    .line 611
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyThemeChrome()V

    .line 612
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyLive()V

    .line 613
    return-void
.end method

.method synthetic lambda$showEngineDialog$89$com-folha-reader-ReaderActivity(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 2943
    const-string p2, ""

    if-nez p3, :cond_6

    move-object p1, p2

    goto :goto_10

    :cond_6
    const/4 v0, 0x1

    sub-int/2addr p3, v0

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    aget-object p1, p1, v0

    .line 2944
    :goto_10
    iget-object p3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object p3, p3, Lcom/folha/reader/Prefs;->ttsEngine:Ljava/lang/String;

    if-nez p3, :cond_18

    move-object p3, p2

    goto :goto_1c

    :cond_18
    iget-object p3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-object p3, p3, Lcom/folha/reader/Prefs;->ttsEngine:Ljava/lang/String;

    :goto_1c
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_23

    return-void

    .line 2945
    :cond_23
    iget-boolean p3, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz p3, :cond_2a

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->stopTts()V

    .line 2946
    :cond_2a
    iget-object p3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput-object p1, p3, Lcom/folha/reader/Prefs;->ttsEngine:Ljava/lang/String;

    .line 2947
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput-object p2, p1, Lcom/folha/reader/Prefs;->ttsVoice:Ljava/lang/String;

    .line 2948
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 2949
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->shutdownTts()V

    .line 2950
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->ttsReady:Z

    .line 2951
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->ttsEngineVal:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->engineLabel()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2952
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->ttsVoiceVal:Landroid/widget/TextView;

    if-eqz p1, :cond_51

    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->ttsVoiceVal:Landroid/widget/TextView;

    const-string p2, "\u2026"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2953
    :cond_51
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->setupTts()V

    .line 2954
    return-void
.end method

.method synthetic lambda$showFloatControls$62$com-folha-reader-ReaderActivity(Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;)V
    .registers 5

    .line 1534
    const/4 p3, -0x1

    invoke-direct {p0, p3}, Lcom/folha/reader/ReaderActivity;->changeTrack(I)V

    .line 1535
    sget-object p3, Lcom/folha/reader/ReaderActivity;->MUSIC_NAMES:[Ljava/lang/String;

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v0, v0, Lcom/folha/reader/Prefs;->musicTrack:I

    aget-object p3, p3, v0

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1536
    iget-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->musicPlaying:Z

    if-eqz p1, :cond_16

    const-string p1, "\u2016"

    goto :goto_18

    :cond_16
    const-string p1, "\u25b6"

    :goto_18
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1537
    return-void
.end method

.method synthetic lambda$showFloatControls$63$com-folha-reader-ReaderActivity(Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;)V
    .registers 5

    .line 1539
    const/4 p3, 0x1

    invoke-direct {p0, p3}, Lcom/folha/reader/ReaderActivity;->changeTrack(I)V

    .line 1540
    sget-object p3, Lcom/folha/reader/ReaderActivity;->MUSIC_NAMES:[Ljava/lang/String;

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget v0, v0, Lcom/folha/reader/Prefs;->musicTrack:I

    aget-object p3, p3, v0

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1541
    iget-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->musicPlaying:Z

    if-eqz p1, :cond_16

    const-string p1, "\u2016"

    goto :goto_18

    :cond_16
    const-string p1, "\u25b6"

    :goto_18
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1542
    return-void
.end method

.method synthetic lambda$showFloatControls$64$com-folha-reader-ReaderActivity(Landroid/widget/TextView;Landroid/view/View;)V
    .registers 3

    .line 1544
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->toggleMusic()V

    .line 1545
    iget-boolean p2, p0, Lcom/folha/reader/ReaderActivity;->musicPlaying:Z

    if-eqz p2, :cond_a

    const-string p2, "\u2016"

    goto :goto_c

    :cond_a
    const-string p2, "\u25b6"

    :goto_c
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1546
    return-void
.end method

.method synthetic lambda$showFontSelector$54$com-folha-reader-ReaderActivity(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 1088
    sget-object v0, Lcom/folha/reader/Prefs;->FONT_KEYS:[Ljava/lang/String;

    aget-object p2, v0, p2

    .line 1089
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1090
    const-string p1, "custom"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_19

    invoke-static {p0}, Lcom/folha/reader/Library;->customFont(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_19

    .line 1091
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->pickFont()V

    .line 1092
    return-void

    .line 1094
    :cond_19
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput-object p2, p1, Lcom/folha/reader/Prefs;->font:Ljava/lang/String;

    .line 1095
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 1096
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->refreshFontButtons()V

    .line 1097
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyLive()V

    .line 1098
    return-void
.end method

.method synthetic lambda$showIntro$61$com-folha-reader-ReaderActivity()V
    .registers 2

    .line 1497
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->interacted:Z

    if-nez v0, :cond_c

    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->panelOpen:Z

    if-nez v0, :cond_c

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/folha/reader/ReaderActivity;->setBars(Z)V

    .line 1498
    :cond_c
    return-void
.end method

.method synthetic lambda$showLanguageDialog$78$com-folha-reader-ReaderActivity(Ljava/util/List;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/content/DialogInterface;I)V
    .registers 9

    .line 2414
    const-string v0, ""

    const/4 v1, 0x1

    if-nez p5, :cond_14

    .line 2415
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iput-object v0, p1, Lcom/folha/reader/Book;->lang:Ljava/lang/String;

    .line 2416
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->detectLanguageFromText()Ljava/lang/String;

    move-result-object p1

    .line 2417
    if-eqz p1, :cond_13

    iget-object p5, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iput-object p1, p5, Lcom/folha/reader/Book;->lang:Ljava/lang/String;

    .line 2418
    :cond_13
    goto :goto_23

    .line 2419
    :cond_14
    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    sub-int/2addr p5, v1

    invoke-interface {p1, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Locale;

    invoke-virtual {p1}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/folha/reader/Book;->lang:Ljava/lang/String;

    .line 2421
    :goto_23
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    invoke-virtual {p1}, Lcom/folha/reader/Book;->save()V

    .line 2422
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iput-object v0, p1, Lcom/folha/reader/Prefs;->ttsVoice:Ljava/lang/String;

    .line 2423
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 2424
    iget-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    .line 2425
    if-eqz p1, :cond_38

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->stopTts()V

    .line 2426
    :cond_38
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyTtsLanguage()V

    .line 2427
    if-eqz p1, :cond_45

    .line 2428
    iput-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    .line 2429
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->updateTtsButton()V

    .line 2430
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->speakCurrentPage()V

    .line 2432
    :cond_45
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "Idioma do livro: "

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 2433
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->preferredLocale()Ljava/util/Locale;

    move-result-object p5

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p5, v0}, Ljava/util/Locale;->getDisplayName(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p5, "  \u203a"

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2432
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2434
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->currentVoiceLabel()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2435
    invoke-interface {p4}, Landroid/content/DialogInterface;->dismiss()V

    .line 2436
    return-void
.end method

.method synthetic lambda$showNoteDialog$66$com-folha-reader-ReaderActivity(Ljava/lang/String;Landroid/widget/EditText;IILandroid/app/Dialog;Landroid/view/View;)V
    .registers 13

    .line 1696
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    move-object v0, p0

    move-object v1, p1

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/folha/reader/ReaderActivity;->addAnnotation(Ljava/lang/String;Ljava/lang/String;III)V

    .line 1697
    invoke-virtual {p5}, Landroid/app/Dialog;->dismiss()V

    .line 1698
    return-void
.end method

.method synthetic lambda$showTextColorDialog$55$com-folha-reader-ReaderActivity(Landroid/widget/EditText;Landroid/widget/TextView;[ZLcom/folha/reader/ReaderActivity$GradientPicker;)V
    .registers 9

    .line 1135
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {v0}, Lcom/folha/reader/Prefs;->currentTheme()Lcom/folha/reader/Themes$Theme;

    move-result-object v0

    iget v0, v0, Lcom/folha/reader/Themes$Theme;->fg:I

    invoke-static {p1, v0}, Lcom/folha/reader/Themes;->readColor(Ljava/lang/String;I)I

    move-result p1

    .line 1136
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1137
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1138
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1139
    const/4 v2, 0x2

    invoke-direct {p0, v2}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result v2

    const v3, 0x33ffffff

    invoke-virtual {v0, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1140
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1141
    invoke-static {p1}, Lcom/folha/reader/Themes;->isDark(I)Z

    move-result v0

    if-eqz v0, :cond_38

    const v0, -0xd131e

    goto :goto_3b

    :cond_38
    const v0, -0xdbe3ec

    :goto_3b
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1142
    const/4 p2, 0x0

    aget-boolean v0, p3, p2

    if-nez v0, :cond_4a

    .line 1143
    aput-boolean v1, p3, p2

    .line 1144
    invoke-virtual {p4, p1}, Lcom/folha/reader/ReaderActivity$GradientPicker;->setColor(I)V

    .line 1145
    aput-boolean p2, p3, p2

    .line 1147
    :cond_4a
    return-void
.end method

.method synthetic lambda$showTextColorDialog$56$com-folha-reader-ReaderActivity([ZLandroid/widget/EditText;Landroid/widget/TextView;I)V
    .registers 8

    .line 1149
    const/4 v0, 0x0

    const/4 v1, 0x1

    aput-boolean v1, p1, v0

    .line 1150
    invoke-static {p4}, Lcom/folha/reader/Themes;->hex(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1151
    aput-boolean v0, p1, v0

    .line 1152
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1153
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1154
    invoke-virtual {p1, p4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1155
    const/4 p2, 0x2

    invoke-direct {p0, p2}, Lcom/folha/reader/ReaderActivity;->dp(I)I

    move-result p2

    const v0, 0x33ffffff

    invoke-virtual {p1, p2, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1156
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1157
    invoke-static {p4}, Lcom/folha/reader/Themes;->isDark(I)Z

    move-result p1

    if-eqz p1, :cond_30

    const p1, -0xd131e

    goto :goto_33

    :cond_30
    const p1, -0xdbe3ec

    :goto_33
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1158
    return-void
.end method

.method synthetic lambda$showTextColorDialog$57$com-folha-reader-ReaderActivity(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 1176
    iget-object p2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    invoke-static {p1, p3}, Lcom/folha/reader/Themes;->readColor(Ljava/lang/String;I)I

    move-result p1

    iput p1, p2, Lcom/folha/reader/Prefs;->textColor:I

    .line 1177
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 1178
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->refreshTextColorButtons()V

    .line 1179
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyLive()V

    .line 1180
    return-void
.end method

.method synthetic lambda$showToc$58$com-folha-reader-ReaderActivity(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 1462
    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lcom/folha/reader/ReaderActivity;->loadChapter(IF)V

    return-void
.end method

.method synthetic lambda$showToc$59$com-folha-reader-ReaderActivity(Landroid/app/AlertDialog;Landroid/content/DialogInterface;)V
    .registers 4

    .line 1466
    invoke-virtual {p1}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object p1

    .line 1467
    if-eqz p1, :cond_12

    iget p2, p0, Lcom/folha/reader/ReaderActivity;->chapter:I

    add-int/lit8 p2, p2, -0x2

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/ListView;->setSelection(I)V

    .line 1468
    :cond_12
    return-void
.end method

.method synthetic lambda$showVoiceDialog$76$com-folha-reader-ReaderActivity(Ljava/util/Locale;Landroid/speech/tts/Voice;Landroid/speech/tts/Voice;)I
    .registers 6

    .line 2349
    invoke-direct {p0, p2, p1}, Lcom/folha/reader/ReaderActivity;->voiceScore(Landroid/speech/tts/Voice;Ljava/util/Locale;)I

    move-result v0

    invoke-direct {p0, p3, p1}, Lcom/folha/reader/ReaderActivity;->voiceScore(Landroid/speech/tts/Voice;Ljava/util/Locale;)I

    move-result p1

    .line 2350
    if-eq v0, p1, :cond_c

    sub-int/2addr p1, v0

    return p1

    .line 2351
    :cond_c
    invoke-virtual {p2}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object p1

    const-string v0, ""

    if-nez p1, :cond_16

    move-object p1, v0

    goto :goto_1e

    :cond_16
    invoke-virtual {p2}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2352
    :goto_1e
    invoke-virtual {p3}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v1

    if-nez v1, :cond_25

    goto :goto_2d

    :cond_25
    invoke-virtual {p3}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2353
    :goto_2d
    invoke-virtual {p1, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    .line 2354
    if-eqz p1, :cond_34

    return p1

    .line 2355
    :cond_34
    invoke-virtual {p2}, Landroid/speech/tts/Voice;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3}, Landroid/speech/tts/Voice;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method synthetic lambda$showVoiceDialog$77$com-folha-reader-ReaderActivity(Ljava/util/List;Landroid/widget/TextView;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 2365
    if-nez p4, :cond_10

    .line 2366
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    const-string p3, ""

    iput-object p3, p1, Lcom/folha/reader/Prefs;->ttsVoice:Ljava/lang/String;

    .line 2367
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz p1, :cond_2b

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyTtsLanguage()V

    goto :goto_2b

    .line 2369
    :cond_10
    add-int/lit8 p4, p4, -0x1

    invoke-interface {p1, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/speech/tts/Voice;

    .line 2370
    iget-object p3, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1}, Landroid/speech/tts/Voice;->getName()Ljava/lang/String;

    move-result-object p4

    iput-object p4, p3, Lcom/folha/reader/Prefs;->ttsVoice:Ljava/lang/String;

    .line 2371
    iget-object p3, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    if-eqz p3, :cond_2b

    .line 2372
    :try_start_24
    iget-object p3, p0, Lcom/folha/reader/ReaderActivity;->tts:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {p3, p1}, Landroid/speech/tts/TextToSpeech;->setVoice(Landroid/speech/tts/Voice;)I
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_29} :catch_2a

    goto :goto_2b

    :catch_2a
    move-exception p1

    .line 2375
    :cond_2b
    :goto_2b
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {p1, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 2376
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->currentVoiceLabel()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2377
    iget-boolean p1, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz p1, :cond_3e

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->speakCurrentPage()V

    .line 2378
    :cond_3e
    return-void
.end method

.method synthetic lambda$speakCurrentPage$79$com-folha-reader-ReaderActivity(Ljava/lang/String;)V
    .registers 10

    .line 2517
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 2518
    iput-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->ttsAwaiting:Z

    .line 2519
    return-void

    .line 2521
    :cond_8
    iput-boolean v1, p0, Lcom/folha/reader/ReaderActivity;->ttsAwaiting:Z

    .line 2522
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->jsonUnquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2523
    nop

    .line 2524
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2526
    const/4 v2, 0x2

    const-string v3, ""

    const/4 v4, 0x1

    if-eqz p1, :cond_64

    :try_start_1a
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const-string v6, "{"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_64

    .line 2527
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2528
    const-string p1, "text"

    invoke-virtual {v5, p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_31} :catch_62

    .line 2529
    :try_start_31
    const-string v3, "words"

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 2530
    if-eqz v3, :cond_5e

    .line 2531
    move v5, v1

    :goto_3a
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_5e

    .line 2532
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v6

    .line 2533
    if-eqz v6, :cond_5b

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-lt v7, v2, :cond_5b

    invoke-virtual {v6, v1}, Lorg/json/JSONArray;->optInt(I)I

    move-result v7

    invoke-virtual {v6, v4}, Lorg/json/JSONArray;->optInt(I)I

    move-result v6

    filled-new-array {v7, v6}, [I

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_5b} :catch_5f

    .line 2531
    :cond_5b
    add-int/lit8 v5, v5, 0x1

    goto :goto_3a

    .line 2536
    :cond_5e
    goto :goto_68

    .line 2539
    :catch_5f
    move-exception v3

    move-object v3, p1

    goto :goto_69

    :catch_62
    move-exception p1

    goto :goto_69

    .line 2536
    :cond_64
    if-eqz p1, :cond_67

    .line 2537
    goto :goto_68

    .line 2536
    :cond_67
    move-object p1, v3

    .line 2540
    :goto_68
    move-object v3, p1

    .line 2541
    :goto_69
    const-string p1, "\\s+"

    const-string v5, " "

    invoke-virtual {v3, p1, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 2542
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const/4 v5, 0x0

    const-string v6, "(function(){try{return RC.ttsForceNext();}catch(e){return 0;}})()"

    if-eqz v3, :cond_ab

    .line 2543
    iget p1, p0, Lcom/folha/reader/ReaderActivity;->ttsAttempts:I

    add-int/2addr p1, v4

    iput p1, p0, Lcom/folha/reader/ReaderActivity;->ttsAttempts:I

    .line 2544
    iget p1, p0, Lcom/folha/reader/ReaderActivity;->ttsAttempts:I

    if-ne p1, v4, :cond_8f

    .line 2545
    iput-boolean v4, p0, Lcom/folha/reader/ReaderActivity;->ttsWantSpeak:Z

    .line 2546
    const-wide/16 v0, 0x1c2

    invoke-direct {p0, v0, v1}, Lcom/folha/reader/ReaderActivity;->speakSoon(J)V

    goto :goto_aa

    .line 2547
    :cond_8f
    iget p1, p0, Lcom/folha/reader/ReaderActivity;->ttsAttempts:I

    const/4 v0, 0x4

    if-ge p1, v0, :cond_9c

    .line 2548
    iput-boolean v4, p0, Lcom/folha/reader/ReaderActivity;->ttsWantSpeak:Z

    .line 2549
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1, v6, v5}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    goto :goto_aa

    .line 2551
    :cond_9c
    iput v1, p0, Lcom/folha/reader/ReaderActivity;->ttsAttempts:I

    .line 2552
    const-string p1, "Nada para ler nesta p\u00e1gina"

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2553
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->stopTts()V

    .line 2555
    :goto_aa
    return-void

    .line 2557
    :cond_ab
    iget-object v3, p0, Lcom/folha/reader/ReaderActivity;->lastTtsText:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c4

    iget v3, p0, Lcom/folha/reader/ReaderActivity;->ttsAttempts:I

    if-ge v3, v2, :cond_c4

    .line 2558
    iget p1, p0, Lcom/folha/reader/ReaderActivity;->ttsAttempts:I

    add-int/2addr p1, v4

    iput p1, p0, Lcom/folha/reader/ReaderActivity;->ttsAttempts:I

    .line 2559
    iput-boolean v4, p0, Lcom/folha/reader/ReaderActivity;->ttsWantSpeak:Z

    .line 2560
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1, v6, v5}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 2561
    return-void

    .line 2563
    :cond_c4
    iput v1, p0, Lcom/folha/reader/ReaderActivity;->ttsAttempts:I

    .line 2564
    iput-object p1, p0, Lcom/folha/reader/ReaderActivity;->lastTtsText:Ljava/lang/String;

    .line 2565
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    iput v1, p0, Lcom/folha/reader/ReaderActivity;->lastTtsLen:I

    .line 2566
    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->ttsWords:Ljava/util/List;

    .line 2567
    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->speak(Ljava/lang/String;)V

    .line 2568
    return-void
.end method

.method synthetic lambda$speakSoon$84$com-folha-reader-ReaderActivity(I)V
    .registers 3

    .line 2780
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsSpeakScheduled:Z

    .line 2781
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz v0, :cond_15

    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsAwaiting:Z

    if-eqz v0, :cond_c

    goto :goto_15

    .line 2782
    :cond_c
    iget v0, p0, Lcom/folha/reader/ReaderActivity;->ttsSpeakEpoch:I

    if-eq v0, p1, :cond_11

    return-void

    .line 2783
    :cond_11
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->speakCurrentPage()V

    .line 2784
    return-void

    .line 2781
    :cond_15
    :goto_15
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    .line 895
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 896
    const/16 v0, 0x15

    if-ne p1, v0, :cond_23

    const/4 p1, -0x1

    if-ne p2, p1, :cond_23

    if-eqz p3, :cond_23

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_23

    .line 897
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 898
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda3;

    invoke-direct {p3, p0, p1}, Lcom/folha/reader/ReaderActivity$$ExternalSyntheticLambda3;-><init>(Lcom/folha/reader/ReaderActivity;Landroid/net/Uri;)V

    invoke-direct {p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 937
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 939
    :cond_23
    return-void
.end method

.method public onBackPressed()V
    .registers 2

    .line 3137
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->panelOpen:Z

    if-eqz v0, :cond_8

    .line 3138
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->closePanel()V

    .line 3139
    return-void

    .line 3141
    :cond_8
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->barsVisible:Z

    if-eqz v0, :cond_11

    .line 3142
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/folha/reader/ReaderActivity;->setBars(Z)V

    .line 3143
    return-void

    .line 3145
    :cond_11
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 3146
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 151
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 152
    invoke-static {p0}, Lcom/folha/reader/Library;->init(Landroid/content/Context;)V

    .line 153
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "id"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 154
    invoke-static {p0, p1}, Lcom/folha/reader/Library;->get(Landroid/content/Context;Ljava/lang/String;)Lcom/folha/reader/Book;

    move-result-object p1

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    .line 155
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    const/4 v0, 0x0

    if-eqz p1, :cond_e3

    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget-object p1, p1, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_27

    goto/16 :goto_e3

    .line 160
    :cond_27
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget-object p1, p1, Lcom/folha/reader/Book;->lang:Ljava/lang/String;

    if-eqz p1, :cond_3b

    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget-object p1, p1, Lcom/folha/reader/Book;->lang:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4a

    .line 161
    :cond_3b
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->detectLanguageFromText()Ljava/lang/String;

    move-result-object p1

    .line 162
    if-eqz p1, :cond_4a

    .line 163
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iput-object p1, v1, Lcom/folha/reader/Book;->lang:Ljava/lang/String;

    .line 164
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    invoke-virtual {p1}, Lcom/folha/reader/Book;->save()V

    .line 168
    :cond_4a
    invoke-static {p0}, Lcom/folha/reader/Prefs;->load(Landroid/content/Context;)Lcom/folha/reader/Prefs;

    move-result-object p1

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    .line 169
    const-string p1, "reader/reader.css"

    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->readAsset(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity;->css:Ljava/lang/String;

    .line 170
    const-string p1, "reader/reader.js"

    invoke-direct {p0, p1}, Lcom/folha/reader/ReaderActivity;->readAsset(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity;->js:Ljava/lang/String;

    .line 172
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    iget-object v2, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {v2}, Lcom/folha/reader/Prefs;->currentTheme()Lcom/folha/reader/Themes$Theme;

    move-result-object v2

    iget v2, v2, Lcom/folha/reader/Themes$Theme;->bg:I

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 173
    const p1, 0x7f040001

    invoke-virtual {p0, p1}, Lcom/folha/reader/ReaderActivity;->setContentView(I)V

    .line 174
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->enterFullscreen()V

    .line 175
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyImmersive()V

    .line 177
    const p1, 0x7f030060

    invoke-virtual {p0, p1}, Lcom/folha/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/webkit/WebView;

    iput-object p1, p0, Lcom/folha/reader/ReaderActivity;->web:Landroid/webkit/WebView;

    .line 178
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->setupWeb()V

    .line 179
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyThemeChrome()V

    .line 181
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->bindViews()V

    .line 182
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->buildThemes()V

    .line 183
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->buildTextColors()V

    .line 184
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->buildFonts()V

    .line 185
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->buildTextures()V

    .line 186
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->buildEffects()V

    .line 187
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->bindSliders()V

    .line 188
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->updateToggles()V

    .line 190
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget p1, p1, Lcom/folha/reader/Book;->lastChapter:I

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget-object v1, v1, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/folha/reader/ReaderActivity;->chapter:I

    .line 191
    iget-object p1, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget p1, p1, Lcom/folha/reader/Book;->lastRatio:F

    .line 192
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-ltz v1, :cond_d0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v1

    if-lez v1, :cond_d1

    :cond_d0
    move p1, v0

    .line 193
    :cond_d1
    iget v0, p0, Lcom/folha/reader/ReaderActivity;->chapter:I

    invoke-direct {p0, v0, p1}, Lcom/folha/reader/ReaderActivity;->loadChapter(IF)V

    .line 194
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->showIntro()V

    .line 196
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyBrightness()V

    .line 197
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyKeepOn()V

    .line 198
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->setupTts()V

    .line 199
    return-void

    .line 156
    :cond_e3
    :goto_e3
    const-string p1, "Livro n\u00e3o encontrado"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 157
    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->finish()V

    .line 158
    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 3127
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->stopTts()V

    .line 3128
    :cond_7
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->hintHide:Ljava/lang/Runnable;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->hintHide:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3129
    :cond_12
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->shutdownTts()V

    .line 3130
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->releaseTtsWake()V

    .line 3131
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/folha/reader/ReaderActivity;->stopMusic(Z)V

    .line 3132
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 3133
    return-void
.end method

.method protected onPause()V
    .registers 4

    .line 3111
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 3112
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    if-nez v0, :cond_8

    return-void

    .line 3113
    :cond_8
    iget-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->ttsActive:Z

    if-eqz v0, :cond_15

    invoke-virtual {p0}, Lcom/folha/reader/ReaderActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->stopTts()V

    .line 3114
    :cond_15
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/folha/reader/ReaderActivity;->stopMusic(Z)V

    .line 3115
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->estimateTick:Ljava/lang/Runnable;

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->estimateTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3116
    :cond_24
    :try_start_24
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->batteryRx:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->batteryRx:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/folha/reader/ReaderActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_2d} :catch_2e

    goto :goto_2f

    :catch_2e
    move-exception v0

    .line 3117
    :cond_2f
    :goto_2f
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    invoke-virtual {v0, p0}, Lcom/folha/reader/Prefs;->save(Landroid/content/Context;)V

    .line 3118
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/folha/reader/Book;->lastOpened:J

    .line 3119
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget v1, p0, Lcom/folha/reader/ReaderActivity;->chapter:I

    iput v1, v0, Lcom/folha/reader/Book;->lastChapter:I

    .line 3120
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    iget v1, p0, Lcom/folha/reader/ReaderActivity;->ratio:F

    iput v1, v0, Lcom/folha/reader/Book;->lastRatio:F

    .line 3121
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->overallPercent()I

    move-result v1

    iput v1, v0, Lcom/folha/reader/Book;->percent:I

    .line 3122
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->book:Lcom/folha/reader/Book;

    invoke-virtual {v0}, Lcom/folha/reader/Book;->save()V

    .line 3123
    return-void
.end method

.method protected onResume()V
    .registers 5

    .line 3081
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 3082
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->batteryRx:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_e

    .line 3083
    new-instance v0, Lcom/folha/reader/ReaderActivity$9;

    invoke-direct {v0, p0}, Lcom/folha/reader/ReaderActivity$9;-><init>(Lcom/folha/reader/ReaderActivity;)V

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->batteryRx:Landroid/content/BroadcastReceiver;

    .line 3090
    :cond_e
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 3091
    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->batteryRx:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/folha/reader/ReaderActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/folha/reader/ReaderActivity;->updateBattery(Landroid/content/Intent;)V

    .line 3092
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->estimateTick:Ljava/lang/Runnable;

    if-nez v0, :cond_29

    .line 3093
    new-instance v0, Lcom/folha/reader/ReaderActivity$10;

    invoke-direct {v0, p0}, Lcom/folha/reader/ReaderActivity$10;-><init>(Lcom/folha/reader/ReaderActivity;)V

    iput-object v0, p0, Lcom/folha/reader/ReaderActivity;->estimateTick:Ljava/lang/Runnable;

    .line 3101
    :cond_29
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/folha/reader/ReaderActivity;->estimateTick:Ljava/lang/Runnable;

    const-wide/16 v2, 0x4e20

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3102
    iget-object v0, p0, Lcom/folha/reader/ReaderActivity;->prefs:Lcom/folha/reader/Prefs;

    iget-boolean v0, v0, Lcom/folha/reader/Prefs;->musicOn:Z

    if-eqz v0, :cond_41

    .line 3103
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/folha/reader/ReaderActivity;->musicPlaying:Z

    .line 3104
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->startMusic()V

    .line 3105
    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->updateMusicUi()V

    .line 3107
    :cond_41
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .registers 2

    .line 2844
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    .line 2845
    if-eqz p1, :cond_8

    invoke-direct {p0}, Lcom/folha/reader/ReaderActivity;->applyImmersive()V

    .line 2846
    :cond_8
    return-void
.end method
