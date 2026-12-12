.class public Lcom/folha/reader/Book;
.super Ljava/lang/Object;
.source "Book.java"


# instance fields
.field public added:J

.field public author:Ljava/lang/String;

.field public final chapters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/folha/reader/Epub$Chapter;",
            ">;"
        }
    .end annotation
.end field

.field public description:Ljava/lang/String;

.field public dir:Ljava/io/File;

.field public id:Ljava/lang/String;

.field public lang:Ljava/lang/String;

.field public lastChapter:I

.field public lastOpened:J

.field public lastRatio:F

.field public percent:I

.field public sourceUri:Ljava/lang/String;

.field public title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    const-string v0, ""

    iput-object v0, p0, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    .line 15
    const-string v1, "Sem t\u00edtulo"

    iput-object v1, p0, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    .line 16
    iput-object v0, p0, Lcom/folha/reader/Book;->author:Ljava/lang/String;

    .line 17
    iput-object v0, p0, Lcom/folha/reader/Book;->lang:Ljava/lang/String;

    .line 19
    iput-object v0, p0, Lcom/folha/reader/Book;->sourceUri:Ljava/lang/String;

    .line 20
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/folha/reader/Book;->added:J

    .line 21
    iput-wide v0, p0, Lcom/folha/reader/Book;->lastOpened:J

    .line 22
    const/4 v0, 0x0

    iput v0, p0, Lcom/folha/reader/Book;->percent:I

    .line 23
    iput v0, p0, Lcom/folha/reader/Book;->lastChapter:I

    .line 24
    const/4 v0, 0x0

    iput v0, p0, Lcom/folha/reader/Book;->lastRatio:F

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    return-void
.end method

.method public static load(Ljava/io/File;)Lcom/folha/reader/Book;
    .registers 9

    .line 78
    const-string v0, "desc"

    const-string v1, ""

    const/4 v2, 0x0

    :try_start_5
    new-instance v3, Ljava/io/File;

    const-string v4, "meta.json"

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 79
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_13

    return-object v2

    .line 80
    :cond_13
    invoke-static {v3}, Lcom/folha/reader/Library;->readFile(Ljava/io/File;)[B

    move-result-object v3

    .line 81
    new-instance v4, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v3, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v4, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 82
    new-instance v3, Lcom/folha/reader/Book;

    invoke-direct {v3}, Lcom/folha/reader/Book;-><init>()V

    .line 83
    iput-object p0, v3, Lcom/folha/reader/Book;->dir:Ljava/io/File;

    .line 84
    const-string v5, "id"

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, v5, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v3, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    .line 85
    const-string p0, "title"

    const-string v5, "Sem t\u00edtulo"

    invoke-virtual {v4, p0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v3, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    .line 86
    const-string p0, "author"

    invoke-virtual {v4, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v3, Lcom/folha/reader/Book;->author:Ljava/lang/String;

    .line 87
    const-string p0, "lang"

    invoke-virtual {v4, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v3, Lcom/folha/reader/Book;->lang:Ljava/lang/String;

    .line 88
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_5b

    invoke-virtual {v4, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_5c

    :cond_5b
    move-object p0, v2

    :goto_5c
    iput-object p0, v3, Lcom/folha/reader/Book;->description:Ljava/lang/String;

    .line 89
    const-string p0, "sourceUri"

    invoke-virtual {v4, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v3, Lcom/folha/reader/Book;->sourceUri:Ljava/lang/String;

    .line 90
    const-string p0, "added"

    const-wide/16 v0, 0x0

    invoke-virtual {v4, p0, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    iput-wide v5, v3, Lcom/folha/reader/Book;->added:J

    .line 91
    const-string p0, "lastOpened"

    invoke-virtual {v4, p0, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, v3, Lcom/folha/reader/Book;->lastOpened:J

    .line 92
    const-string p0, "percent"

    const/4 v0, 0x0

    invoke-virtual {v4, p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v3, Lcom/folha/reader/Book;->percent:I

    .line 93
    const-string p0, "lastChapter"

    invoke-virtual {v4, p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    iput p0, v3, Lcom/folha/reader/Book;->lastChapter:I

    .line 94
    const-string p0, "lastRatio"

    const-wide/16 v5, 0x0

    invoke-virtual {v4, p0, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float p0, v5

    iput p0, v3, Lcom/folha/reader/Book;->lastRatio:F

    .line 95
    const-string p0, "chapters"

    invoke-virtual {v4, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 96
    if-eqz p0, :cond_c0

    .line 97
    nop

    :goto_9d
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_c0

    .line 98
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 99
    iget-object v4, v3, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    new-instance v5, Lcom/folha/reader/Epub$Chapter;

    const-string v6, "t"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "h"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v5, v6, v1}, Lcom/folha/reader/Epub$Chapter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_bd
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_bd} :catch_c1

    .line 97
    add-int/lit8 v0, v0, 0x1

    goto :goto_9d

    .line 102
    :cond_c0
    return-object v3

    .line 103
    :catch_c1
    move-exception p0

    .line 104
    return-object v2
.end method


# virtual methods
.method public contentDir()Ljava/io/File;
    .registers 4

    .line 33
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/folha/reader/Book;->dir:Ljava/io/File;

    const-string v2, "content"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public coverFile()Ljava/io/File;
    .registers 6

    .line 37
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/folha/reader/Book;->dir:Ljava/io/File;

    const-string v2, "cover.img"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 38
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    return-object v0
.end method

.method public epubFile()Ljava/io/File;
    .registers 4

    .line 29
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/folha/reader/Book;->dir:Ljava/io/File;

    const-string v2, "book.epub"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public save()V
    .registers 8

    .line 43
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 44
    const-string v1, "id"

    iget-object v2, p0, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 45
    const-string v1, "title"

    iget-object v2, p0, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 46
    const-string v1, "author"

    iget-object v2, p0, Lcom/folha/reader/Book;->author:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 47
    const-string v1, "lang"

    iget-object v2, p0, Lcom/folha/reader/Book;->lang:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 48
    iget-object v1, p0, Lcom/folha/reader/Book;->description:Ljava/lang/String;

    if-eqz v1, :cond_2c

    const-string v1, "desc"

    iget-object v2, p0, Lcom/folha/reader/Book;->description:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 49
    :cond_2c
    const-string v1, "sourceUri"

    iget-object v2, p0, Lcom/folha/reader/Book;->sourceUri:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 50
    const-string v1, "added"

    iget-wide v2, p0, Lcom/folha/reader/Book;->added:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 51
    const-string v1, "lastOpened"

    iget-wide v2, p0, Lcom/folha/reader/Book;->lastOpened:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 52
    const-string v1, "percent"

    iget v2, p0, Lcom/folha/reader/Book;->percent:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 53
    const-string v1, "lastChapter"

    iget v2, p0, Lcom/folha/reader/Book;->lastChapter:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 54
    const-string v1, "lastRatio"

    iget v2, p0, Lcom/folha/reader/Book;->lastRatio:F

    float-to-double v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 55
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 56
    iget-object v2, p0, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_62
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_85

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/folha/reader/Epub$Chapter;

    .line 57
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 58
    const-string v5, "t"

    iget-object v6, v3, Lcom/folha/reader/Epub$Chapter;->title:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 59
    const-string v5, "h"

    iget-object v3, v3, Lcom/folha/reader/Epub$Chapter;->href:Ljava/lang/String;

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 60
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 61
    goto :goto_62

    .line 62
    :cond_85
    const-string v2, "chapters"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 63
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/folha/reader/Book;->dir:Ljava/io/File;

    const-string v3, "meta.json.tmp"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 64
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 65
    new-instance v3, Ljava/io/OutputStreamWriter;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v2, v4}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    .line 66
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 67
    invoke-virtual {v3}, Ljava/io/OutputStreamWriter;->close()V

    .line 68
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 69
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lcom/folha/reader/Book;->dir:Ljava/io/File;

    const-string v3, "meta.json"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 70
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_be

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 71
    :cond_be
    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_c1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c1} :catch_c2

    .line 73
    goto :goto_c3

    .line 72
    :catch_c2
    move-exception v0

    .line 74
    :goto_c3
    return-void
.end method
