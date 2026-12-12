.class public Lcom/folha/reader/Prefs;
.super Ljava/lang/Object;
.source "Prefs.java"


# static fields
.field public static final EFFECT_NAMES:[Ljava/lang/String;

.field public static final FONT_KEYS:[Ljava/lang/String;

.field public static final FONT_LABELS:[Ljava/lang/String;

.field public static final SHELF_NAMES:[Ljava/lang/String;

.field public static final TEXTURE_ASSETS:[Ljava/lang/String;

.field public static final TEXTURE_NAMES:[Ljava/lang/String;


# instance fields
.field public bright:I

.field public font:Ljava/lang/String;

.field public hyphen:Z

.field public indent:I

.field public justify:Z

.field public keepOn:Z

.field public letter:I

.field public libraryGrid:Z

.field public line:I

.field public margin:I

.field public musicOn:Z

.field public musicTrack:I

.field public musicVol:I

.field public pageEffect:I

.field public pageSpeed:I

.field public paper:Z

.field public para:I

.field public scrollMode:Z

.field public shelfStyle:I

.field public size:I

.field public texStrength:I

.field public textColor:I

.field public texture:I

.field public theme:I

.field public ttsEngine:Ljava/lang/String;

.field public ttsHighlight:Z

.field public ttsPitch:I

.field public ttsRate:I

.field public ttsVoice:Ljava/lang/String;

.field public ttsVolume:I

.field public twoPage:Z


# direct methods
.method static constructor <clinit>()V
    .registers 20

    .line 39
    const-string v18, "dejavusans"

    const-string v19, "notomono"

    const-string v1, "system"

    const-string v2, "literata"

    const-string v3, "lora"

    const-string v4, "sans"

    const-string v5, "atkinson"

    const-string v6, "condensed"

    const-string v7, "light"

    const-string v8, "mono"

    const-string v9, "c059"

    const-string v10, "palatino"

    const-string v11, "bookman"

    const-string v12, "times"

    const-string v13, "helvetica"

    const-string v14, "narrow"

    const-string v15, "courier"

    const-string v16, "gothic"

    const-string v17, "dejavuserif"

    filled-new-array/range {v1 .. v19}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/folha/reader/Prefs;->FONT_KEYS:[Ljava/lang/String;

    .line 41
    const-string v18, "DejaVu Sans"

    const-string v19, "Noto Mono"

    const-string v1, "Sistema"

    const-string v2, "Literata"

    const-string v3, "Lora"

    const-string v4, "Source Sans"

    const-string v5, "Atkinson"

    const-string v6, "Condensada"

    const-string v7, "Leve"

    const-string v8, "Mono"

    const-string v9, "C059"

    const-string v10, "Palatino"

    const-string v11, "Bookman"

    const-string v12, "Times"

    const-string v13, "Helvetica"

    const-string v14, "Estreita"

    const-string v15, "Courier"

    const-string v16, "Gothic"

    const-string v17, "DejaVu Serif"

    filled-new-array/range {v1 .. v19}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/folha/reader/Prefs;->FONT_LABELS:[Ljava/lang/String;

    .line 44
    const-string v0, "E-ink"

    const-string v1, "3D"

    const-string v2, "Desligado"

    const-string v3, "Fade"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/folha/reader/Prefs;->EFFECT_NAMES:[Ljava/lang/String;

    .line 46
    const-string v9, "Ondas"

    const-string v10, "Velho"

    const-string v1, "Sem textura"

    const-string v2, "Gr\u00e3o"

    const-string v3, "Linho"

    const-string v4, "Canvas"

    const-string v5, "Fibra"

    const-string v6, "Pergaminho"

    const-string v7, "Pontos"

    const-string v8, "Manchas"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/folha/reader/Prefs;->TEXTURE_NAMES:[Ljava/lang/String;

    .line 47
    const-string v9, "waves"

    const-string v10, "speckle"

    const-string v1, ""

    const-string v2, "grain"

    const-string v3, "linen"

    const-string v4, "canvas"

    const-string v5, "fiber"

    const-string v6, "parchment"

    const-string v7, "dots"

    const-string v8, "stains"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/folha/reader/Prefs;->TEXTURE_ASSETS:[Ljava/lang/String;

    .line 49
    const-string v0, "Sombra"

    const-string v1, "Musgo"

    const-string v2, "Cl\u00e1ssica"

    const-string v3, "Minimalista"

    const-string v4, "Madeira clara"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/folha/reader/Prefs;->SHELF_NAMES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 5

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    const/4 v0, 0x0

    iput v0, p0, Lcom/folha/reader/Prefs;->theme:I

    .line 8
    const-string v1, "literata"

    iput-object v1, p0, Lcom/folha/reader/Prefs;->font:Ljava/lang/String;

    .line 9
    const/16 v1, 0x13

    iput v1, p0, Lcom/folha/reader/Prefs;->size:I

    .line 10
    const/16 v1, 0xa5

    iput v1, p0, Lcom/folha/reader/Prefs;->line:I

    .line 11
    const/16 v1, 0x3c

    iput v1, p0, Lcom/folha/reader/Prefs;->para:I

    .line 12
    const/16 v1, 0x78

    iput v1, p0, Lcom/folha/reader/Prefs;->indent:I

    .line 13
    const/16 v1, 0x1a

    iput v1, p0, Lcom/folha/reader/Prefs;->margin:I

    .line 14
    iput v0, p0, Lcom/folha/reader/Prefs;->letter:I

    .line 15
    const/16 v1, 0x64

    iput v1, p0, Lcom/folha/reader/Prefs;->bright:I

    .line 16
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/folha/reader/Prefs;->justify:Z

    .line 17
    iput-boolean v2, p0, Lcom/folha/reader/Prefs;->hyphen:Z

    .line 18
    iput-boolean v2, p0, Lcom/folha/reader/Prefs;->paper:Z

    .line 19
    iput-boolean v0, p0, Lcom/folha/reader/Prefs;->keepOn:Z

    .line 20
    iput v2, p0, Lcom/folha/reader/Prefs;->texture:I

    .line 21
    const-string v3, ""

    iput-object v3, p0, Lcom/folha/reader/Prefs;->ttsEngine:Ljava/lang/String;

    .line 22
    iput v1, p0, Lcom/folha/reader/Prefs;->ttsRate:I

    .line 23
    iput v1, p0, Lcom/folha/reader/Prefs;->ttsVolume:I

    .line 24
    iput v1, p0, Lcom/folha/reader/Prefs;->ttsPitch:I

    .line 25
    iput-object v3, p0, Lcom/folha/reader/Prefs;->ttsVoice:Ljava/lang/String;

    .line 26
    iput-boolean v2, p0, Lcom/folha/reader/Prefs;->ttsHighlight:Z

    .line 27
    iput-boolean v0, p0, Lcom/folha/reader/Prefs;->libraryGrid:Z

    .line 28
    const/4 v2, 0x2

    iput v2, p0, Lcom/folha/reader/Prefs;->pageEffect:I

    .line 29
    const/16 v2, 0x104

    iput v2, p0, Lcom/folha/reader/Prefs;->pageSpeed:I

    .line 30
    iput v0, p0, Lcom/folha/reader/Prefs;->shelfStyle:I

    .line 31
    iput v0, p0, Lcom/folha/reader/Prefs;->textColor:I

    .line 32
    iput v1, p0, Lcom/folha/reader/Prefs;->texStrength:I

    .line 33
    iput-boolean v0, p0, Lcom/folha/reader/Prefs;->twoPage:Z

    .line 34
    iput-boolean v0, p0, Lcom/folha/reader/Prefs;->musicOn:Z

    .line 35
    iput-boolean v0, p0, Lcom/folha/reader/Prefs;->scrollMode:Z

    .line 36
    iput v0, p0, Lcom/folha/reader/Prefs;->musicTrack:I

    .line 37
    const/16 v0, 0x28

    iput v0, p0, Lcom/folha/reader/Prefs;->musicVol:I

    return-void
.end method

.method private static indexOfTheme(Ljava/lang/String;)I
    .registers 4

    .line 178
    invoke-static {}, Lcom/folha/reader/Themes;->all()Ljava/util/List;

    move-result-object v0

    .line 179
    const/4 v1, 0x0

    :goto_5
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1d

    .line 180
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/folha/reader/Themes$Theme;

    iget-object v2, v2, Lcom/folha/reader/Themes$Theme;->name:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a

    return v1

    .line 179
    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 182
    :cond_1d
    const/4 p0, -0x1

    return p0
.end method

.method public static load(Landroid/content/Context;)Lcom/folha/reader/Prefs;
    .registers 12

    .line 52
    const-string v0, "folha"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 53
    invoke-static {p0}, Lcom/folha/reader/Themes;->loadCustom(Landroid/content/Context;)V

    .line 54
    new-instance p0, Lcom/folha/reader/Prefs;

    invoke-direct {p0}, Lcom/folha/reader/Prefs;-><init>()V

    .line 55
    const-string v2, "theme"

    iget v3, p0, Lcom/folha/reader/Prefs;->theme:I

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/folha/reader/Prefs;->theme:I

    .line 56
    const-string v2, "themeName"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 57
    if-eqz v2, :cond_2b

    .line 58
    invoke-static {v2}, Lcom/folha/reader/Prefs;->indexOfTheme(Ljava/lang/String;)I

    move-result v2

    .line 59
    if-ltz v2, :cond_2a

    iput v2, p0, Lcom/folha/reader/Prefs;->theme:I

    .line 60
    :cond_2a
    goto :goto_55

    .line 61
    :cond_2b
    const-string v9, "\u00c2mbar opaco"

    const-string v10, "Preto OLED"

    const-string v3, "Papel"

    const-string v4, "Creme"

    const-string v5, "S\u00e9pia"

    const-string v6, "Areia"

    const-string v7, "Noite"

    const-string v8, "Noite \u00e2mbar"

    filled-new-array/range {v3 .. v10}, [Ljava/lang/String;

    move-result-object v2

    .line 62
    iget v3, p0, Lcom/folha/reader/Prefs;->theme:I

    if-ltz v3, :cond_55

    iget v3, p0, Lcom/folha/reader/Prefs;->theme:I

    const/16 v4, 0x8

    if-ge v3, v4, :cond_55

    .line 63
    iget v3, p0, Lcom/folha/reader/Prefs;->theme:I

    aget-object v2, v2, v3

    invoke-static {v2}, Lcom/folha/reader/Prefs;->indexOfTheme(Ljava/lang/String;)I

    move-result v2

    .line 64
    if-ltz v2, :cond_55

    iput v2, p0, Lcom/folha/reader/Prefs;->theme:I

    .line 67
    :cond_55
    :goto_55
    const-string v2, "font"

    iget-object v3, p0, Lcom/folha/reader/Prefs;->font:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/folha/reader/Prefs;->font:Ljava/lang/String;

    .line 68
    const-string v2, "size"

    iget v3, p0, Lcom/folha/reader/Prefs;->size:I

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/folha/reader/Prefs;->size:I

    .line 69
    const-string v2, "line"

    iget v3, p0, Lcom/folha/reader/Prefs;->line:I

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/folha/reader/Prefs;->line:I

    .line 70
    const-string v2, "para"

    iget v3, p0, Lcom/folha/reader/Prefs;->para:I

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/folha/reader/Prefs;->para:I

    .line 71
    const-string v2, "indent"

    iget v3, p0, Lcom/folha/reader/Prefs;->indent:I

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/folha/reader/Prefs;->indent:I

    .line 72
    const-string v2, "margin"

    iget v3, p0, Lcom/folha/reader/Prefs;->margin:I

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/folha/reader/Prefs;->margin:I

    .line 73
    const-string v2, "letter"

    iget v3, p0, Lcom/folha/reader/Prefs;->letter:I

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/folha/reader/Prefs;->letter:I

    .line 74
    const-string v2, "bright"

    iget v3, p0, Lcom/folha/reader/Prefs;->bright:I

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/folha/reader/Prefs;->bright:I

    .line 75
    const-string v2, "justify"

    iget-boolean v3, p0, Lcom/folha/reader/Prefs;->justify:Z

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/folha/reader/Prefs;->justify:Z

    .line 76
    const-string v2, "hyphen"

    iget-boolean v3, p0, Lcom/folha/reader/Prefs;->hyphen:Z

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/folha/reader/Prefs;->hyphen:Z

    .line 77
    iget-boolean v2, p0, Lcom/folha/reader/Prefs;->paper:Z

    const-string v3, "paper"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/folha/reader/Prefs;->paper:Z

    .line 78
    const-string v2, "keepOn"

    iget-boolean v4, p0, Lcom/folha/reader/Prefs;->keepOn:Z

    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/folha/reader/Prefs;->keepOn:Z

    .line 79
    const/4 v2, 0x1

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v4, "texture"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/folha/reader/Prefs;->texture:I

    .line 80
    iget v3, p0, Lcom/folha/reader/Prefs;->texture:I

    if-ltz v3, :cond_e5

    iget v3, p0, Lcom/folha/reader/Prefs;->texture:I

    sget-object v4, Lcom/folha/reader/Prefs;->TEXTURE_NAMES:[Ljava/lang/String;

    array-length v4, v4

    if-lt v3, v4, :cond_e7

    :cond_e5
    iput v2, p0, Lcom/folha/reader/Prefs;->texture:I

    .line 81
    :cond_e7
    iget v3, p0, Lcom/folha/reader/Prefs;->texture:I

    if-lez v3, :cond_ed

    move v3, v2

    goto :goto_ee

    :cond_ed
    move v3, v1

    :goto_ee
    iput-boolean v3, p0, Lcom/folha/reader/Prefs;->paper:Z

    .line 82
    const-string v3, "ttsEngine"

    const-string v4, ""

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/folha/reader/Prefs;->ttsEngine:Ljava/lang/String;

    .line 83
    const-string v3, "ttsRate"

    const/16 v5, 0x64

    invoke-interface {v0, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/folha/reader/Prefs;->ttsRate:I

    .line 84
    const-string v3, "ttsVolume"

    invoke-interface {v0, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/folha/reader/Prefs;->ttsVolume:I

    .line 85
    const-string v3, "ttsPitch"

    invoke-interface {v0, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/folha/reader/Prefs;->ttsPitch:I

    .line 86
    const-string v3, "ttsVoice"

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/folha/reader/Prefs;->ttsVoice:Ljava/lang/String;

    .line 87
    const-string v3, "ttsHighlight"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/folha/reader/Prefs;->ttsHighlight:Z

    .line 88
    const-string v2, "libraryGrid"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/folha/reader/Prefs;->libraryGrid:Z

    .line 89
    const-string v2, "pageEffect"

    const/4 v3, 0x2

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/folha/reader/Prefs;->pageEffect:I

    .line 90
    iget v2, p0, Lcom/folha/reader/Prefs;->pageEffect:I

    const/4 v4, 0x3

    if-ltz v2, :cond_13e

    iget v2, p0, Lcom/folha/reader/Prefs;->pageEffect:I

    if-le v2, v4, :cond_140

    :cond_13e
    iput v3, p0, Lcom/folha/reader/Prefs;->pageEffect:I

    .line 91
    :cond_140
    const-string v2, "pageSpeed"

    const/16 v3, 0x104

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/folha/reader/Prefs;->pageSpeed:I

    .line 92
    const-string v2, "shelfStyle"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/folha/reader/Prefs;->shelfStyle:I

    .line 93
    const-string v2, "textColor"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/folha/reader/Prefs;->textColor:I

    .line 94
    const-string v2, "texStrength"

    invoke-interface {v0, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/folha/reader/Prefs;->texStrength:I

    .line 95
    const-string v2, "twoPage"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/folha/reader/Prefs;->twoPage:Z

    .line 96
    const-string v2, "musicOn"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/folha/reader/Prefs;->musicOn:Z

    .line 97
    const-string v2, "scrollMode"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/folha/reader/Prefs;->scrollMode:Z

    .line 98
    const-string v2, "musicTrack"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/folha/reader/Prefs;->musicTrack:I

    .line 99
    const-string v2, "musicVol"

    const/16 v3, 0x28

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/folha/reader/Prefs;->musicVol:I

    .line 100
    iget v0, p0, Lcom/folha/reader/Prefs;->musicTrack:I

    if-ltz v0, :cond_194

    iget v0, p0, Lcom/folha/reader/Prefs;->musicTrack:I

    if-le v0, v4, :cond_196

    :cond_194
    iput v1, p0, Lcom/folha/reader/Prefs;->musicTrack:I

    .line 101
    :cond_196
    iget v0, p0, Lcom/folha/reader/Prefs;->musicVol:I

    if-ltz v0, :cond_19e

    iget v0, p0, Lcom/folha/reader/Prefs;->musicVol:I

    if-le v0, v5, :cond_1a0

    :cond_19e
    iput v3, p0, Lcom/folha/reader/Prefs;->musicVol:I

    .line 102
    :cond_1a0
    iget v0, p0, Lcom/folha/reader/Prefs;->texStrength:I

    if-ltz v0, :cond_1a8

    iget v0, p0, Lcom/folha/reader/Prefs;->texStrength:I

    if-le v0, v5, :cond_1aa

    :cond_1a8
    iput v5, p0, Lcom/folha/reader/Prefs;->texStrength:I

    .line 103
    :cond_1aa
    iget v0, p0, Lcom/folha/reader/Prefs;->shelfStyle:I

    if-ltz v0, :cond_1b5

    iget v0, p0, Lcom/folha/reader/Prefs;->shelfStyle:I

    sget-object v2, Lcom/folha/reader/Prefs;->SHELF_NAMES:[Ljava/lang/String;

    array-length v2, v2

    if-lt v0, v2, :cond_1b7

    :cond_1b5
    iput v1, p0, Lcom/folha/reader/Prefs;->shelfStyle:I

    .line 104
    :cond_1b7
    iget v0, p0, Lcom/folha/reader/Prefs;->theme:I

    if-ltz v0, :cond_1c7

    iget v0, p0, Lcom/folha/reader/Prefs;->theme:I

    invoke-static {}, Lcom/folha/reader/Themes;->all()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_1c9

    :cond_1c7
    iput v1, p0, Lcom/folha/reader/Prefs;->theme:I

    .line 105
    :cond_1c9
    return-object p0
.end method


# virtual methods
.method public currentTheme()Lcom/folha/reader/Themes$Theme;
    .registers 4

    .line 186
    invoke-static {}, Lcom/folha/reader/Themes;->all()Ljava/util/List;

    move-result-object v0

    .line 187
    iget v1, p0, Lcom/folha/reader/Prefs;->theme:I

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/folha/reader/Themes$Theme;

    return-object v0
.end method

.method public reset()V
    .registers 5

    .line 147
    const/4 v0, 0x0

    iput v0, p0, Lcom/folha/reader/Prefs;->theme:I

    .line 148
    const-string v1, "literata"

    iput-object v1, p0, Lcom/folha/reader/Prefs;->font:Ljava/lang/String;

    .line 149
    const/16 v1, 0x13

    iput v1, p0, Lcom/folha/reader/Prefs;->size:I

    .line 150
    const/16 v1, 0xa5

    iput v1, p0, Lcom/folha/reader/Prefs;->line:I

    .line 151
    const/16 v1, 0x3c

    iput v1, p0, Lcom/folha/reader/Prefs;->para:I

    .line 152
    const/16 v1, 0x78

    iput v1, p0, Lcom/folha/reader/Prefs;->indent:I

    .line 153
    const/16 v1, 0x1a

    iput v1, p0, Lcom/folha/reader/Prefs;->margin:I

    .line 154
    iput v0, p0, Lcom/folha/reader/Prefs;->letter:I

    .line 155
    const/16 v1, 0x64

    iput v1, p0, Lcom/folha/reader/Prefs;->bright:I

    .line 156
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/folha/reader/Prefs;->justify:Z

    .line 157
    iput-boolean v2, p0, Lcom/folha/reader/Prefs;->hyphen:Z

    .line 158
    iput-boolean v2, p0, Lcom/folha/reader/Prefs;->paper:Z

    .line 159
    iput-boolean v0, p0, Lcom/folha/reader/Prefs;->keepOn:Z

    .line 160
    iput v2, p0, Lcom/folha/reader/Prefs;->texture:I

    .line 161
    iput v1, p0, Lcom/folha/reader/Prefs;->ttsPitch:I

    .line 162
    const-string v3, ""

    iput-object v3, p0, Lcom/folha/reader/Prefs;->ttsVoice:Ljava/lang/String;

    .line 163
    iput-boolean v2, p0, Lcom/folha/reader/Prefs;->ttsHighlight:Z

    .line 164
    iput v1, p0, Lcom/folha/reader/Prefs;->ttsRate:I

    .line 165
    const/4 v2, 0x2

    iput v2, p0, Lcom/folha/reader/Prefs;->pageEffect:I

    .line 166
    const/16 v2, 0x104

    iput v2, p0, Lcom/folha/reader/Prefs;->pageSpeed:I

    .line 167
    iput v0, p0, Lcom/folha/reader/Prefs;->shelfStyle:I

    .line 168
    iput v0, p0, Lcom/folha/reader/Prefs;->textColor:I

    .line 169
    iput v1, p0, Lcom/folha/reader/Prefs;->texStrength:I

    .line 170
    iput-boolean v0, p0, Lcom/folha/reader/Prefs;->twoPage:Z

    .line 171
    iput-boolean v0, p0, Lcom/folha/reader/Prefs;->musicOn:Z

    .line 172
    iput-boolean v0, p0, Lcom/folha/reader/Prefs;->scrollMode:Z

    .line 173
    iput v0, p0, Lcom/folha/reader/Prefs;->musicTrack:I

    .line 174
    const/16 v0, 0x28

    iput v0, p0, Lcom/folha/reader/Prefs;->musicVol:I

    .line 175
    return-void
.end method

.method public save(Landroid/content/Context;)V
    .registers 7

    .line 109
    const-string v0, "folha"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 110
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/folha/reader/Prefs;->theme:I

    .line 111
    const-string v2, "theme"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 112
    invoke-static {}, Lcom/folha/reader/Themes;->all()Ljava/util/List;

    move-result-object v0

    iget v2, p0, Lcom/folha/reader/Prefs;->theme:I

    invoke-static {}, Lcom/folha/reader/Themes;->all()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/folha/reader/Themes$Theme;

    iget-object v0, v0, Lcom/folha/reader/Themes$Theme;->name:Ljava/lang/String;

    const-string v2, "themeName"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/folha/reader/Prefs;->font:Ljava/lang/String;

    .line 113
    const-string v2, "font"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/folha/reader/Prefs;->size:I

    .line 114
    const-string v2, "size"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/folha/reader/Prefs;->line:I

    .line 115
    const-string v2, "line"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/folha/reader/Prefs;->para:I

    .line 116
    const-string v2, "para"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/folha/reader/Prefs;->indent:I

    .line 117
    const-string v2, "indent"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/folha/reader/Prefs;->margin:I

    .line 118
    const-string v2, "margin"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/folha/reader/Prefs;->letter:I

    .line 119
    const-string v2, "letter"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/folha/reader/Prefs;->bright:I

    .line 120
    const-string v2, "bright"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-boolean v0, p0, Lcom/folha/reader/Prefs;->justify:Z

    .line 121
    const-string v2, "justify"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-boolean v0, p0, Lcom/folha/reader/Prefs;->hyphen:Z

    .line 122
    const-string v2, "hyphen"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/folha/reader/Prefs;->texture:I

    if-lez v0, :cond_8a

    move v1, v4

    .line 123
    :cond_8a
    const-string v0, "paper"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-boolean v0, p0, Lcom/folha/reader/Prefs;->keepOn:Z

    .line 124
    const-string v1, "keepOn"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/folha/reader/Prefs;->texture:I

    .line 125
    const-string v1, "texture"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/folha/reader/Prefs;->ttsEngine:Ljava/lang/String;

    .line 126
    const-string v1, "ttsEngine"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/folha/reader/Prefs;->ttsRate:I

    .line 127
    const-string v1, "ttsRate"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/folha/reader/Prefs;->ttsVolume:I

    .line 128
    const-string v1, "ttsVolume"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/folha/reader/Prefs;->ttsPitch:I

    .line 129
    const-string v1, "ttsPitch"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/folha/reader/Prefs;->ttsVoice:Ljava/lang/String;

    .line 130
    const-string v1, "ttsVoice"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-boolean v0, p0, Lcom/folha/reader/Prefs;->ttsHighlight:Z

    .line 131
    const-string v1, "ttsHighlight"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-boolean v0, p0, Lcom/folha/reader/Prefs;->libraryGrid:Z

    .line 132
    const-string v1, "libraryGrid"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/folha/reader/Prefs;->pageEffect:I

    .line 133
    const-string v1, "pageEffect"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/folha/reader/Prefs;->pageSpeed:I

    .line 134
    const-string v1, "pageSpeed"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/folha/reader/Prefs;->shelfStyle:I

    .line 135
    const-string v1, "shelfStyle"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/folha/reader/Prefs;->textColor:I

    .line 136
    const-string v1, "textColor"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/folha/reader/Prefs;->texStrength:I

    .line 137
    const-string v1, "texStrength"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-boolean v0, p0, Lcom/folha/reader/Prefs;->twoPage:Z

    .line 138
    const-string v1, "twoPage"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-boolean v0, p0, Lcom/folha/reader/Prefs;->musicOn:Z

    .line 139
    const-string v1, "musicOn"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-boolean v0, p0, Lcom/folha/reader/Prefs;->scrollMode:Z

    .line 140
    const-string v1, "scrollMode"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/folha/reader/Prefs;->musicTrack:I

    .line 141
    const-string v1, "musicTrack"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget v0, p0, Lcom/folha/reader/Prefs;->musicVol:I

    .line 142
    const-string v1, "musicVol"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 143
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 144
    return-void
.end method
