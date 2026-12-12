.class public Lcom/folha/reader/Themes;
.super Ljava/lang/Object;
.source "Themes.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/folha/reader/Themes$Theme;
    }
.end annotation


# static fields
.field private static final CUSTOM:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/folha/reader/Themes$Theme;",
            ">;"
        }
    .end annotation
.end field

.field public static final LIST:[Lcom/folha/reader/Themes$Theme;


# direct methods
.method static constructor <clinit>()V
    .registers 14

    .line 34
    const/16 v0, 0xb

    new-array v0, v0, [Lcom/folha/reader/Themes$Theme;

    new-instance v1, Lcom/folha/reader/Themes$Theme;

    const v5, -0x5697d6

    const/4 v6, 0x0

    const-string v2, "Papel"

    const v3, -0x50914

    const v4, -0xd4dbe4

    invoke-direct/range {v1 .. v6}, Lcom/folha/reader/Themes$Theme;-><init>(Ljava/lang/String;IIIZ)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v3, Lcom/folha/reader/Themes$Theme;

    const v7, -0x5f95d5

    const/4 v8, 0x0

    const-string v4, "Papel m\u00e9dio"

    const v5, -0xc1320

    const v6, -0xd1d8e1

    invoke-direct/range {v3 .. v8}, Lcom/folha/reader/Themes$Theme;-><init>(Ljava/lang/String;IIIZ)V

    const/4 v1, 0x1

    aput-object v3, v0, v1

    new-instance v4, Lcom/folha/reader/Themes$Theme;

    const v8, -0x4f93d7

    const/4 v9, 0x0

    const-string v5, "Papel branco"

    const/4 v6, -0x1

    const v7, -0xe3e5e9

    invoke-direct/range {v4 .. v9}, Lcom/folha/reader/Themes$Theme;-><init>(Ljava/lang/String;IIIZ)V

    const/4 v1, 0x2

    aput-object v4, v0, v1

    new-instance v5, Lcom/folha/reader/Themes$Theme;

    const v9, -0x659dde

    const/4 v10, 0x0

    const-string v6, "Creme"

    const v7, -0xe1a32

    const v8, -0xc1ccda

    invoke-direct/range {v5 .. v10}, Lcom/folha/reader/Themes$Theme;-><init>(Ljava/lang/String;IIIZ)V

    const/4 v1, 0x3

    aput-object v5, v0, v1

    new-instance v6, Lcom/folha/reader/Themes$Theme;

    const v10, -0x74a6dd

    const/4 v11, 0x0

    const-string v7, "S\u00e9pia"

    const v8, -0x192c4d

    const v9, -0xb2c5db

    invoke-direct/range {v6 .. v11}, Lcom/folha/reader/Themes$Theme;-><init>(Ljava/lang/String;IIIZ)V

    const/4 v1, 0x4

    aput-object v6, v0, v1

    new-instance v7, Lcom/folha/reader/Themes$Theme;

    const v11, -0x5c95d4

    const/4 v12, 0x0

    const-string v8, "Areia"

    const v9, -0x101d35

    const v10, -0xccd6e1

    invoke-direct/range {v7 .. v12}, Lcom/folha/reader/Themes$Theme;-><init>(Ljava/lang/String;IIIZ)V

    const/4 v1, 0x5

    aput-object v7, v0, v1

    new-instance v8, Lcom/folha/reader/Themes$Theme;

    const v12, -0x83b1df

    const/4 v13, 0x0

    const-string v9, "Papel kraft"

    const v10, -0x27426c

    const v11, -0xc4d5e8

    invoke-direct/range {v8 .. v13}, Lcom/folha/reader/Themes$Theme;-><init>(Ljava/lang/String;IIIZ)V

    const/4 v1, 0x6

    aput-object v8, v0, v1

    new-instance v2, Lcom/folha/reader/Themes$Theme;

    const v6, -0x2760a7

    const/4 v7, 0x1

    const-string v3, "Noite"

    const v4, -0xebeef1

    const v5, -0x37414f

    invoke-direct/range {v2 .. v7}, Lcom/folha/reader/Themes$Theme;-><init>(Ljava/lang/String;IIIZ)V

    const/4 v1, 0x7

    aput-object v2, v0, v1

    new-instance v3, Lcom/folha/reader/Themes$Theme;

    const v7, -0x184e98

    const/4 v8, 0x1

    const-string v4, "Noite \u00e2mbar"

    const v5, -0xe2ecf7

    const v6, -0x295b98

    invoke-direct/range {v3 .. v8}, Lcom/folha/reader/Themes$Theme;-><init>(Ljava/lang/String;IIIZ)V

    const/16 v1, 0x8

    aput-object v3, v0, v1

    new-instance v4, Lcom/folha/reader/Themes$Theme;

    const v8, -0x235ca4

    const/4 v9, 0x1

    const-string v5, "\u00c2mbar opaco"

    const v6, -0xd5e5f4

    const v7, -0x3873b2

    invoke-direct/range {v4 .. v9}, Lcom/folha/reader/Themes$Theme;-><init>(Ljava/lang/String;IIIZ)V

    const/16 v1, 0x9

    aput-object v4, v0, v1

    new-instance v5, Lcom/folha/reader/Themes$Theme;

    const v9, -0x3665a6

    const/4 v10, 0x1

    const-string v6, "Preto OLED"

    const/high16 v7, -0x1000000

    const v8, -0x565d66

    invoke-direct/range {v5 .. v10}, Lcom/folha/reader/Themes$Theme;-><init>(Ljava/lang/String;IIIZ)V

    const/16 v1, 0xa

    aput-object v5, v0, v1

    sput-object v0, Lcom/folha/reader/Themes;->LIST:[Lcom/folha/reader/Themes$Theme;

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/folha/reader/Themes;->CUSTOM:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static all()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/folha/reader/Themes$Theme;",
            ">;"
        }
    .end annotation

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    sget-object v1, Lcom/folha/reader/Themes;->LIST:[Lcom/folha/reader/Themes$Theme;

    array-length v1, v1

    sget-object v2, Lcom/folha/reader/Themes;->CUSTOM:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 52
    sget-object v1, Lcom/folha/reader/Themes;->LIST:[Lcom/folha/reader/Themes$Theme;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_13
    if-ge v3, v2, :cond_1d

    aget-object v4, v1, v3

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    .line 53
    :cond_1d
    sget-object v1, Lcom/folha/reader/Themes;->CUSTOM:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 54
    return-object v0
.end method

.method public static custom()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/folha/reader/Themes$Theme;",
            ">;"
        }
    .end annotation

    .line 58
    sget-object v0, Lcom/folha/reader/Themes;->CUSTOM:Ljava/util/List;

    return-object v0
.end method

.method public static hex(I)Ljava/lang/String;
    .registers 2

    .line 117
    const v0, 0xffffff

    and-int/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "#%06X"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isDark(I)Z
    .registers 3

    .line 98
    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    .line 99
    mul-int/lit16 v0, v0, 0x12b

    mul-int/lit16 v1, v1, 0x24b

    add-int/2addr v0, v1

    mul-int/lit8 p0, p0, 0x72

    add-int/2addr v0, p0

    div-int/lit16 v0, v0, 0x3e8

    const/16 p0, 0x80

    if-ge v0, p0, :cond_1a

    const/4 p0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p0, 0x0

    :goto_1b
    return p0
.end method

.method public static loadCustom(Landroid/content/Context;)V
    .registers 13

    .line 62
    const-string v0, "Meu tema"

    sget-object v1, Lcom/folha/reader/Themes;->CUSTOM:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 63
    const-string v1, "folha"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "customThemes"

    const-string v3, ""

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 64
    if-eqz p0, :cond_7a

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1f

    goto :goto_7a

    .line 66
    :cond_1f
    :try_start_1f
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 67
    nop

    :goto_25
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result p0

    if-ge v2, p0, :cond_77

    .line 68
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    .line 69
    const-string v3, "name"

    invoke-virtual {p0, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 70
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3d

    move-object v6, v0

    goto :goto_3e

    :cond_3d
    move-object v6, v3

    .line 71
    :goto_3e
    sget-object v3, Lcom/folha/reader/Themes;->CUSTOM:Ljava/util/List;

    new-instance v5, Lcom/folha/reader/Themes$Theme;

    const-string v4, "bg"

    const-wide/32 v7, -0x50914

    invoke-virtual {p0, v4, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    long-to-int v7, v7

    const-string v4, "fg"

    .line 72
    const-wide/32 v8, -0xd4dbe4

    invoke-virtual {p0, v4, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    long-to-int v8, v8

    const-string v4, "accent"

    const-wide/32 v9, -0x5697d6

    invoke-virtual {p0, v4, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    long-to-int v9, v9

    const-string v4, "dark"

    .line 73
    const v10, -0x50914

    invoke-static {v10}, Lcom/folha/reader/Themes;->isDark(I)Z

    move-result v10

    invoke-virtual {p0, v4, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v10

    const/4 v11, 0x1

    invoke-direct/range {v5 .. v11}, Lcom/folha/reader/Themes$Theme;-><init>(Ljava/lang/String;IIIZZ)V

    .line 71
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_74
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_74} :catch_78

    .line 67
    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    .line 76
    :cond_77
    goto :goto_79

    .line 75
    :catch_78
    move-exception v0

    .line 77
    :goto_79
    return-void

    .line 64
    :cond_7a
    :goto_7a
    return-void
.end method

.method public static readColor(Ljava/lang/String;I)I
    .registers 6

    .line 103
    if-nez p0, :cond_3

    return p1

    .line 104
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 105
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    return p1

    .line 106
    :cond_e
    const-string v0, "#"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_27

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 108
    :cond_27
    const/4 v0, 0x1

    :try_start_28
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x10

    invoke-static {v0, v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v0

    .line 109
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x7

    if-ne v2, v3, :cond_41

    const-wide p0, 0xff000000L

    or-long/2addr p0, v0

    long-to-int p0, p0

    return p0

    .line 110
    :cond_41
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_45} :catch_4c

    const/16 v2, 0x9

    if-ne p0, v2, :cond_4b

    long-to-int p0, v0

    return p0

    .line 112
    :cond_4b
    goto :goto_4d

    .line 111
    :catch_4c
    move-exception p0

    .line 113
    :goto_4d
    return p1
.end method

.method public static saveCustom(Landroid/content/Context;)V
    .registers 7

    .line 80
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 82
    :try_start_5
    sget-object v1, Lcom/folha/reader/Themes;->CUSTOM:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_43

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/folha/reader/Themes$Theme;

    .line 83
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 84
    const-string v4, "name"

    iget-object v5, v2, Lcom/folha/reader/Themes$Theme;->name:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 85
    const-string v4, "bg"

    iget v5, v2, Lcom/folha/reader/Themes$Theme;->bg:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 86
    const-string v4, "fg"

    iget v5, v2, Lcom/folha/reader/Themes$Theme;->fg:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 87
    const-string v4, "accent"

    iget v5, v2, Lcom/folha/reader/Themes$Theme;->accent:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 88
    const-string v4, "dark"

    iget-boolean v2, v2, Lcom/folha/reader/Themes$Theme;->dark:Z

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 89
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_42} :catch_44

    .line 90
    goto :goto_b

    .line 92
    :cond_43
    goto :goto_45

    .line 91
    :catch_44
    move-exception v1

    .line 93
    :goto_45
    const-string v1, "folha"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 94
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "customThemes"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 95
    return-void
.end method
