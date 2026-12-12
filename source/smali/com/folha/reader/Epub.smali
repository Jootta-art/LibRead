.class public Lcom/folha/reader/Epub;
.super Ljava/lang/Object;
.source "Epub.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/folha/reader/Epub$Item;,
        Lcom/folha/reader/Epub$Chapter;
    }
.end annotation


# instance fields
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

.field public cover:[B

.field public description:Ljava/lang/String;

.field private final entryIndex:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public file:Ljava/io/File;

.field public lang:Ljava/lang/String;

.field private opfBase:Ljava/lang/String;

.field private opfPath:Ljava/lang/String;

.field public title:Ljava/lang/String;

.field private zip:Ljava/util/zip/ZipFile;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .registers 4

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    const-string v0, ""

    iput-object v0, p0, Lcom/folha/reader/Epub;->title:Ljava/lang/String;

    .line 50
    iput-object v0, p0, Lcom/folha/reader/Epub;->author:Ljava/lang/String;

    .line 51
    iput-object v0, p0, Lcom/folha/reader/Epub;->lang:Ljava/lang/String;

    .line 52
    iput-object v0, p0, Lcom/folha/reader/Epub;->description:Ljava/lang/String;

    .line 53
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/folha/reader/Epub;->cover:[B

    .line 54
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/folha/reader/Epub;->chapters:Ljava/util/List;

    .line 57
    iput-object v0, p0, Lcom/folha/reader/Epub;->opfPath:Ljava/lang/String;

    .line 58
    iput-object v0, p0, Lcom/folha/reader/Epub;->opfBase:Ljava/lang/String;

    .line 59
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/folha/reader/Epub;->entryIndex:Ljava/util/Map;

    .line 62
    iput-object p1, p0, Lcom/folha/reader/Epub;->file:Ljava/io/File;

    .line 63
    return-void
.end method

.method static clean(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 345
    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    .line 346
    :cond_5
    const-string v0, "<[^>]*>"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 347
    const-string v0, "&nbsp;"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&amp;"

    const-string v2, "&"

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&lt;"

    const-string v2, "<"

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 348
    const-string v0, "&gt;"

    const-string v2, ">"

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&quot;"

    const-string v2, "\""

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&#39;"

    const-string v2, "\'"

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 349
    const-string v0, "&apos;"

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 350
    const-string v0, "&[a-zA-Z#0-9]+;"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 351
    const-string v0, "\\s+"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 414
    const/16 v0, 0x4000

    new-array v0, v0, [B

    .line 416
    :goto_4
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_f

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_4

    .line 417
    :cond_f
    return-void
.end method

.method static dirOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 321
    const/16 v0, 0x2f

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 322
    if-gez v0, :cond_b

    const-string p0, ""

    goto :goto_10

    :cond_b
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :goto_10
    return-object p0
.end method

.method private first(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 374
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 375
    :cond_4
    const/16 v1, 0x22

    invoke-static {p2, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 376
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p2

    if-eqz p2, :cond_19

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    :cond_19
    return-object v0
.end method

.method private static localName(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 369
    const/16 v0, 0x3a

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 370
    if-ltz v0, :cond_e

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_e
    return-object p0
.end method

.method private lookupTitle(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 280
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 281
    if-eqz v0, :cond_9

    return-object v0

    .line 282
    :cond_9
    const/16 v0, 0x2f

    invoke-virtual {p2, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 283
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_47

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 284
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 285
    invoke-virtual {v2, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_46

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    .line 286
    :cond_46
    goto :goto_1d

    .line 287
    :cond_47
    const/4 p1, 0x0

    return-object p1
.end method

.method static norm(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 303
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 304
    const/16 v1, 0x5c

    const/16 v2, 0x2f

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const-string v1, "/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v3, 0x0

    :goto_15
    if-ge v3, v1, :cond_40

    aget-object v4, p0, v3

    .line 305
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3d

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_28

    goto :goto_3d

    .line 306
    :cond_28
    const-string v5, ".."

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3a

    .line 307
    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3d

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    goto :goto_3d

    .line 309
    :cond_3a
    invoke-virtual {v0, v4}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 304
    :cond_3d
    :goto_3d
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    .line 312
    :cond_40
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 313
    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_49
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_62

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 314
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_5e

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 315
    :cond_5e
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 316
    goto :goto_49

    .line 317
    :cond_62
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private parseNav(Ljava/lang/String;Ljava/util/Map;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 240
    invoke-direct {p0, p1}, Lcom/folha/reader/Epub;->readEntryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 241
    if-nez v0, :cond_7

    return-void

    .line 242
    :cond_7
    nop

    .line 243
    const-string v1, "<nav[^>]*(?:epub:type|role|type)\\s*=\\s*[\"\'][^\"\']*(?:toc|doc-toc)[^\"\']*[\"\'][^>]*>(.*?)</nav>"

    const/16 v2, 0x22

    invoke-static {v1, v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 244
    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 245
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1f

    invoke-virtual {v1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    .line 246
    :cond_1f
    const-string v1, "<a\\s+[^>]*href\\s*=\\s*[\"\']([^\"\']+)[\"\'][^>]*>(.*?)</a>"

    invoke-static {v1, v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 247
    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 248
    invoke-static {p1}, Lcom/folha/reader/Epub;->dirOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 249
    :goto_2d
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_55

    .line 250
    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    .line 251
    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/folha/reader/Epub;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 252
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_47

    goto :goto_2d

    .line 253
    :cond_47
    invoke-static {p1, v1}, Lcom/folha/reader/Epub;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 254
    invoke-interface {p2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_54

    invoke-interface {p2, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    :cond_54
    goto :goto_2d

    .line 256
    :cond_55
    return-void
.end method

.method private parseNcx(Ljava/lang/String;Ljava/util/Map;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 259
    invoke-direct {p0, p1}, Lcom/folha/reader/Epub;->readEntryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 260
    if-nez v0, :cond_7

    return-void

    .line 261
    :cond_7
    const-string v1, "<navLabel[^>]*>\\s*<text[^>]*>(.*?)</text>\\s*</navLabel>\\s*<content[^>]*src\\s*=\\s*[\"\']([^\"\']+)[\"\']"

    const/16 v2, 0x22

    invoke-static {v1, v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 262
    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 263
    invoke-static {p1}, Lcom/folha/reader/Epub;->dirOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 264
    :goto_17
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3f

    .line 265
    invoke-virtual {v1, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/folha/reader/Epub;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 266
    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/folha/reader/Epub;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 267
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3e

    invoke-interface {p2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3e

    invoke-interface {p2, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    :cond_3e
    goto :goto_17

    .line 269
    :cond_3f
    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_69

    .line 270
    const-string v1, "<content[^>]*src\\s*=\\s*[\"\']([^\"\']+)[\"\'][^>]*>"

    invoke-static {v1, v3}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v1

    .line 271
    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 272
    :goto_4f
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_69

    .line 273
    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/folha/reader/Epub;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 274
    invoke-interface {p2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_68

    const-string v2, ""

    invoke-interface {p2, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 275
    :cond_68
    goto :goto_4f

    .line 277
    :cond_69
    return-void
.end method

.method static percentDecode(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 326
    const/16 v0, 0x25

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_9

    return-object p0

    .line 327
    :cond_9
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 328
    const/4 v2, 0x0

    move v3, v2

    :goto_10
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_4a

    .line 329
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 330
    if-ne v4, v0, :cond_39

    add-int/lit8 v5, v3, 0x2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v5, v6, :cond_39

    .line 332
    add-int/lit8 v6, v3, 0x1

    add-int/lit8 v7, v3, 0x3

    :try_start_28
    invoke-virtual {p0, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x10

    invoke-static {v6, v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v1, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_35} :catch_38

    .line 333
    nop

    .line 334
    move v3, v5

    goto :goto_47

    .line 335
    :catch_38
    move-exception v5

    .line 338
    :cond_39
    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    .line 339
    array-length v5, v4

    invoke-virtual {v1, v4, v2, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 328
    :goto_47
    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    .line 341
    :cond_4a
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p0
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 408
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 409
    invoke-static {p0, v0}, Lcom/folha/reader/Epub;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 410
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private readEntry(Ljava/lang/String;)[B
    .registers 6

    .line 391
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/folha/reader/Epub;->entryIndex:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 392
    if-nez v1, :cond_17

    iget-object v1, p0, Lcom/folha/reader/Epub;->entryIndex:Ljava/util/Map;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 393
    :cond_17
    if-nez v1, :cond_2a

    .line 394
    iget-object v1, p0, Lcom/folha/reader/Epub;->entryIndex:Ljava/util/Map;

    const/16 v2, 0x20

    const/16 v3, 0x5f

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Ljava/lang/String;

    .line 396
    :cond_2a
    if-nez v1, :cond_2d

    return-object v0

    .line 397
    :cond_2d
    iget-object p1, p0, Lcom/folha/reader/Epub;->zip:Ljava/util/zip/ZipFile;

    invoke-virtual {p1, v1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p1

    .line 398
    if-nez p1, :cond_36

    return-object v0

    .line 399
    :cond_36
    iget-object v1, p0, Lcom/folha/reader/Epub;->zip:Ljava/util/zip/ZipFile;

    invoke-virtual {v1, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_3c} :catch_52

    .line 400
    :try_start_3c
    invoke-static {p1}, Lcom/folha/reader/Epub;->readAll(Ljava/io/InputStream;)[B

    move-result-object v1
    :try_end_40
    .catchall {:try_start_3c .. :try_end_40} :catchall_46

    .line 401
    if-eqz p1, :cond_45

    :try_start_42
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_45} :catch_52

    .line 400
    :cond_45
    return-object v1

    .line 399
    :catchall_46
    move-exception v1

    if-eqz p1, :cond_51

    :try_start_49
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4c
    .catchall {:try_start_49 .. :try_end_4c} :catchall_4d

    goto :goto_51

    :catchall_4d
    move-exception p1

    :try_start_4e
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_51
    :goto_51
    throw v1
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_4e .. :try_end_52} :catch_52

    .line 402
    :catch_52
    move-exception p1

    .line 403
    return-object v0
.end method

.method private readEntryText(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 380
    invoke-direct {p0, p1}, Lcom/folha/reader/Epub;->readEntry(Ljava/lang/String;)[B

    move-result-object p1

    .line 381
    if-nez p1, :cond_8

    const/4 p1, 0x0

    return-object p1

    .line 382
    :cond_8
    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 383
    const v1, 0xfffd

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_1f

    .line 384
    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 386
    :cond_1f
    return-object v0
.end method

.method private static readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 355
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 356
    const/4 v1, 0x1

    move v2, v1

    .line 357
    :goto_7
    if-lez v2, :cond_29

    .line 358
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v3

    .line 359
    const/4 v4, 0x2

    if-ne v3, v4, :cond_13

    add-int/lit8 v2, v2, 0x1

    goto :goto_28

    .line 360
    :cond_13
    const/4 v4, 0x3

    if-ne v3, v4, :cond_19

    add-int/lit8 v2, v2, -0x1

    goto :goto_28

    .line 361
    :cond_19
    const/4 v4, 0x4

    if-eq v3, v4, :cond_1f

    const/4 v4, 0x5

    if-ne v3, v4, :cond_28

    :cond_1f
    if-ne v2, v1, :cond_28

    .line 362
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 364
    :cond_28
    :goto_28
    goto :goto_7

    .line 365
    :cond_29
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 291
    if-nez p1, :cond_5

    const-string p0, ""

    return-object p0

    .line 292
    :cond_5
    const/16 v0, 0x23

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 293
    const/4 v1, 0x0

    if-ltz v0, :cond_12

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 294
    :cond_12
    const/16 v0, 0x3f

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 295
    if-ltz v0, :cond_1e

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 296
    :cond_1e
    invoke-static {p1}, Lcom/folha/reader/Epub;->percentDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 297
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2f

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 298
    :cond_2f
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_36

    goto :goto_4b

    :cond_36
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 299
    :goto_4b
    invoke-static {p1}, Lcom/folha/reader/Epub;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 234
    :try_start_0
    iget-object v0, p0, Lcom/folha/reader/Epub;->zip:Ljava/util/zip/ZipFile;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/folha/reader/Epub;->zip:Ljava/util/zip/ZipFile;

    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_9} :catch_a

    .line 236
    :cond_9
    goto :goto_b

    .line 235
    :catch_a
    move-exception v0

    .line 237
    :goto_b
    return-void
.end method

.method public extractTo(Ljava/io/File;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 214
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 215
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 216
    iget-object v1, p0, Lcom/folha/reader/Epub;->zip:Ljava/util/zip/ZipFile;

    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v1

    :goto_20
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_88

    .line 217
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/zip/ZipEntry;

    .line 218
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    .line 219
    const-string v4, "META-INF/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_39

    goto :goto_20

    .line 220
    :cond_39
    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_42

    goto :goto_20

    .line 221
    :cond_42
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 222
    invoke-virtual {v4}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_52

    goto :goto_20

    .line 223
    :cond_52
    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    .line 224
    if-eqz v3, :cond_5b

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 225
    :cond_5b
    iget-object v3, p0, Lcom/folha/reader/Epub;->zip:Ljava/util/zip/ZipFile;

    invoke-virtual {v3, v2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v2

    .line 226
    :try_start_61
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_66
    .catchall {:try_start_61 .. :try_end_66} :catchall_7c

    .line 227
    :try_start_66
    invoke-static {v2, v3}, Lcom/folha/reader/Epub;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_72

    .line 228
    :try_start_69
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_6c
    .catchall {:try_start_69 .. :try_end_6c} :catchall_7c

    if-eqz v2, :cond_71

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 229
    :cond_71
    goto :goto_20

    .line 225
    :catchall_72
    move-exception p1

    :try_start_73
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_76
    .catchall {:try_start_73 .. :try_end_76} :catchall_77

    goto :goto_7b

    :catchall_77
    move-exception v0

    :try_start_78
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7b
    throw p1
    :try_end_7c
    .catchall {:try_start_78 .. :try_end_7c} :catchall_7c

    :catchall_7c
    move-exception p1

    if-eqz v2, :cond_87

    :try_start_7f
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_82
    .catchall {:try_start_7f .. :try_end_82} :catchall_83

    goto :goto_87

    :catchall_83
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_87
    :goto_87
    throw p1

    .line 230
    :cond_88
    return-void
.end method

.method public parse()V
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 66
    move-object/from16 v1, p0

    const-string v0, " "

    new-instance v2, Ljava/util/zip/ZipFile;

    iget-object v3, v1, Lcom/folha/reader/Epub;->file:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    iput-object v2, v1, Lcom/folha/reader/Epub;->zip:Ljava/util/zip/ZipFile;

    .line 67
    iget-object v2, v1, Lcom/folha/reader/Epub;->zip:Ljava/util/zip/ZipFile;

    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v2

    :goto_13
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_32

    .line 68
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/zip/ZipEntry;

    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    .line 69
    iget-object v4, v1, Lcom/folha/reader/Epub;->entryIndex:Ljava/util/Map;

    invoke-interface {v4, v3, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    iget-object v4, v1, Lcom/folha/reader/Epub;->entryIndex:Ljava/util/Map;

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    goto :goto_13

    .line 72
    :cond_32
    const-string v2, "META-INF/container.xml"

    invoke-direct {v1, v2}, Lcom/folha/reader/Epub;->readEntryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 73
    const-string v3, "full-path\\s*=\\s*[\"\']([^\"\']+)[\"\']"

    invoke-direct {v1, v2, v3}, Lcom/folha/reader/Epub;->first(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/folha/reader/Epub;->opfPath:Ljava/lang/String;

    .line 74
    iget-object v2, v1, Lcom/folha/reader/Epub;->opfPath:Ljava/lang/String;

    if-eqz v2, :cond_439

    .line 75
    iget-object v2, v1, Lcom/folha/reader/Epub;->opfPath:Ljava/lang/String;

    invoke-static {v2}, Lcom/folha/reader/Epub;->dirOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/folha/reader/Epub;->opfBase:Ljava/lang/String;

    .line 76
    iget-object v2, v1, Lcom/folha/reader/Epub;->opfPath:Ljava/lang/String;

    invoke-direct {v1, v2}, Lcom/folha/reader/Epub;->readEntryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 77
    if-eqz v2, :cond_431

    .line 79
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 80
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 81
    nop

    .line 82
    nop

    .line 83
    nop

    .line 85
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v5

    .line 86
    const-string v6, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    const/4 v7, 0x0

    invoke-interface {v5, v6, v7}, Lorg/xmlpull/v1/XmlPullParser;->setFeature(Ljava/lang/String;Z)V

    .line 87
    new-instance v6, Ljava/io/StringReader;

    invoke-direct {v6, v2}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-interface {v5, v6}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 89
    move v11, v7

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 90
    :goto_7a
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v14

    const-string v15, "cover"

    const/4 v7, 0x1

    if-eq v14, v7, :cond_1e0

    .line 91
    const/4 v7, 0x2

    const-string v2, "metadata"

    if-ne v14, v7, :cond_1b6

    .line 92
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/folha/reader/Epub;->localName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 93
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9b

    .line 94
    move-object/from16 v20, v4

    const/4 v11, 0x1

    goto/16 :goto_1b1

    .line 95
    :cond_9b
    const-string v2, "item"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d5

    .line 96
    const-string v2, "id"

    const/4 v7, 0x0

    invoke-interface {v5, v7, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 97
    const-string v14, "href"

    invoke-interface {v5, v7, v14}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 98
    if-eqz v2, :cond_cd

    if-eqz v14, :cond_cd

    .line 99
    new-instance v15, Lcom/folha/reader/Epub$Item;

    .line 100
    move-object/from16 v18, v6

    const-string v6, "media-type"

    invoke-interface {v5, v7, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 101
    move-object/from16 v19, v8

    const-string v8, "properties"

    invoke-interface {v5, v7, v8}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v15, v14, v6, v8}, Lcom/folha/reader/Epub$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    invoke-interface {v3, v2, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d1

    .line 98
    :cond_cd
    move-object/from16 v18, v6

    move-object/from16 v19, v8

    .line 103
    :goto_d1
    move-object/from16 v20, v4

    goto/16 :goto_1ad

    :cond_d5
    move-object/from16 v18, v6

    move-object/from16 v19, v8

    const-string v2, "itemref"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f1

    .line 104
    const-string v2, "idref"

    const/4 v7, 0x0

    invoke-interface {v5, v7, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 105
    if-eqz v2, :cond_ed

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 106
    :cond_ed
    move-object/from16 v20, v4

    goto/16 :goto_1ad

    :cond_f1
    const-string v2, "spine"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_109

    .line 107
    const-string v2, "toc"

    const/4 v6, 0x0

    invoke-interface {v5, v6, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v12, v2

    move-object/from16 v20, v4

    move-object/from16 v6, v18

    move-object/from16 v8, v19

    goto/16 :goto_1b1

    .line 108
    :cond_109
    const/4 v6, 0x0

    const-string v2, "meta"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12c

    const-string v2, "name"

    invoke-interface {v5, v6, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12c

    .line 109
    const-string v2, "content"

    invoke-interface {v5, v6, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v20, v4

    move-object/from16 v6, v18

    move-object/from16 v8, v19

    goto/16 :goto_1b1

    .line 110
    :cond_12c
    if-eqz v11, :cond_1ab

    const-string v2, "title"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const-string v14, "description"

    const-string v15, "language"

    const-string v6, "creator"

    if-nez v8, :cond_153

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_153

    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_153

    invoke-virtual {v7, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_14f

    goto :goto_153

    :cond_14f
    move-object/from16 v20, v4

    goto/16 :goto_1ad

    .line 111
    :cond_153
    :goto_153
    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getPrefix()Ljava/lang/String;

    move-result-object v8

    .line 112
    if-eqz v8, :cond_16d

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v20

    if-nez v20, :cond_16d

    move-object/from16 v20, v4

    const-string v4, "dc"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_16a

    goto :goto_16f

    :cond_16a
    const/16 v16, 0x0

    goto :goto_171

    :cond_16d
    move-object/from16 v20, v4

    :goto_16f
    const/16 v16, 0x1

    .line 113
    :goto_171
    if-eqz v16, :cond_1ad

    .line 114
    invoke-static {v5}, Lcom/folha/reader/Epub;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v4

    .line 115
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_183

    if-nez v18, :cond_183

    move-object v6, v4

    move-object/from16 v8, v19

    goto :goto_1b1

    .line 116
    :cond_183
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18f

    if-nez v19, :cond_18f

    move-object v8, v4

    move-object/from16 v6, v18

    goto :goto_1b1

    .line 117
    :cond_18f
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19d

    if-nez v9, :cond_19d

    move-object v9, v4

    move-object/from16 v6, v18

    move-object/from16 v8, v19

    goto :goto_1b1

    .line 118
    :cond_19d
    invoke-virtual {v7, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1ad

    if-nez v10, :cond_1ad

    move-object v10, v4

    move-object/from16 v6, v18

    move-object/from16 v8, v19

    goto :goto_1b1

    .line 110
    :cond_1ab
    move-object/from16 v20, v4

    .line 121
    :cond_1ad
    :goto_1ad
    move-object/from16 v6, v18

    move-object/from16 v8, v19

    :goto_1b1
    move-object/from16 v4, v20

    const/4 v7, 0x0

    goto/16 :goto_7a

    :cond_1b6
    move-object/from16 v20, v4

    move-object/from16 v18, v6

    move-object/from16 v19, v8

    const/4 v4, 0x3

    if-ne v14, v4, :cond_1d7

    invoke-interface {v5}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/folha/reader/Epub;->localName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1d7

    .line 122
    move-object/from16 v6, v18

    move-object/from16 v8, v19

    move-object/from16 v4, v20

    const/4 v7, 0x0

    const/4 v11, 0x0

    goto/16 :goto_7a

    .line 90
    :cond_1d7
    move-object/from16 v6, v18

    move-object/from16 v8, v19

    move-object/from16 v4, v20

    const/4 v7, 0x0

    goto/16 :goto_7a

    .line 126
    :cond_1e0
    move-object/from16 v20, v4

    move-object/from16 v18, v6

    move-object/from16 v19, v8

    const-string v2, ""

    if-eqz v18, :cond_1ef

    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    goto :goto_1f0

    :cond_1ef
    move-object v4, v2

    :goto_1f0
    iput-object v4, v1, Lcom/folha/reader/Epub;->title:Ljava/lang/String;

    .line 127
    if-eqz v19, :cond_1f9

    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    goto :goto_1fa

    :cond_1f9
    move-object v4, v2

    :goto_1fa
    iput-object v4, v1, Lcom/folha/reader/Epub;->author:Ljava/lang/String;

    .line 128
    if-eqz v9, :cond_203

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    goto :goto_204

    :cond_203
    move-object v4, v2

    :goto_204
    iput-object v4, v1, Lcom/folha/reader/Epub;->lang:Ljava/lang/String;

    .line 129
    if-eqz v10, :cond_20d

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    goto :goto_20e

    :cond_20d
    move-object v4, v2

    :goto_20e
    iput-object v4, v1, Lcom/folha/reader/Epub;->description:Ljava/lang/String;

    .line 131
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 132
    nop

    .line 133
    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_21e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_242

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/folha/reader/Epub$Item;

    .line 134
    iget-object v7, v6, Lcom/folha/reader/Epub$Item;->props:Ljava/lang/String;

    if-eqz v7, :cond_241

    iget-object v7, v6, Lcom/folha/reader/Epub$Item;->props:Ljava/lang/String;

    const-string v8, "nav"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_241

    .line 135
    iget-object v5, v1, Lcom/folha/reader/Epub;->opfBase:Ljava/lang/String;

    iget-object v6, v6, Lcom/folha/reader/Epub$Item;->href:Ljava/lang/String;

    invoke-static {v5, v6}, Lcom/folha/reader/Epub;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 136
    goto :goto_243

    .line 138
    :cond_241
    goto :goto_21e

    .line 133
    :cond_242
    const/4 v7, 0x0

    .line 139
    :goto_243
    if-eqz v7, :cond_248

    invoke-direct {v1, v7, v4}, Lcom/folha/reader/Epub;->parseNav(Ljava/lang/String;Ljava/util/Map;)V

    .line 140
    :cond_248
    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_299

    .line 141
    nop

    .line 142
    if-eqz v12, :cond_262

    invoke-interface {v3, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_262

    invoke-interface {v3, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/folha/reader/Epub$Item;

    iget-object v5, v5, Lcom/folha/reader/Epub$Item;->href:Ljava/lang/String;

    move-object/from16 v17, v5

    goto :goto_264

    .line 143
    :cond_262
    const/16 v17, 0x0

    :goto_264
    if-nez v17, :cond_28c

    .line 144
    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_26e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_28c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/folha/reader/Epub$Item;

    .line 145
    iget-object v7, v6, Lcom/folha/reader/Epub$Item;->type:Ljava/lang/String;

    if-eqz v7, :cond_28b

    iget-object v7, v6, Lcom/folha/reader/Epub$Item;->type:Ljava/lang/String;

    const-string v8, "dtbncx"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_28b

    .line 146
    iget-object v5, v6, Lcom/folha/reader/Epub$Item;->href:Ljava/lang/String;

    .line 147
    goto :goto_28e

    .line 149
    :cond_28b
    goto :goto_26e

    .line 151
    :cond_28c
    move-object/from16 v5, v17

    :goto_28e
    if-eqz v5, :cond_299

    iget-object v6, v1, Lcom/folha/reader/Epub;->opfBase:Ljava/lang/String;

    invoke-static {v6, v5}, Lcom/folha/reader/Epub;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5, v4}, Lcom/folha/reader/Epub;->parseNcx(Ljava/lang/String;Ljava/util/Map;)V

    .line 154
    :cond_299
    nop

    .line 155
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 156
    invoke-interface/range {v20 .. v20}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v7, 0x0

    :goto_2a4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2eb

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 157
    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/folha/reader/Epub$Item;

    .line 158
    if-nez v8, :cond_2b9

    goto :goto_2a4

    .line 159
    :cond_2b9
    iget-object v9, v1, Lcom/folha/reader/Epub;->opfBase:Ljava/lang/String;

    iget-object v8, v8, Lcom/folha/reader/Epub$Item;->href:Ljava/lang/String;

    invoke-static {v9, v8}, Lcom/folha/reader/Epub;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 160
    invoke-direct {v1, v4, v8}, Lcom/folha/reader/Epub;->lookupTitle(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 161
    add-int/lit8 v7, v7, 0x1

    .line 162
    if-eqz v9, :cond_2cf

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_2e2

    :cond_2cf
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Cap\u00edtulo "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 163
    :cond_2e2
    new-instance v10, Lcom/folha/reader/Epub$Chapter;

    invoke-direct {v10, v9, v8}, Lcom/folha/reader/Epub$Chapter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 164
    goto :goto_2a4

    .line 165
    :cond_2eb
    iget-object v4, v1, Lcom/folha/reader/Epub;->chapters:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 166
    iget-object v4, v1, Lcom/folha/reader/Epub;->chapters:Ljava/util/List;

    invoke-interface {v4, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 168
    iget-object v4, v1, Lcom/folha/reader/Epub;->description:Ljava/lang/String;

    if-eqz v4, :cond_305

    iget-object v4, v1, Lcom/folha/reader/Epub;->description:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_380

    :cond_305
    iget-object v4, v1, Lcom/folha/reader/Epub;->chapters:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_380

    .line 170
    const/4 v4, 0x0

    :goto_30e
    :try_start_30e
    iget-object v5, v1, Lcom/folha/reader/Epub;->chapters:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_37e

    const/4 v5, 0x5

    if-ge v4, v5, :cond_37e

    .line 171
    iget-object v5, v1, Lcom/folha/reader/Epub;->chapters:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/folha/reader/Epub$Chapter;

    iget-object v5, v5, Lcom/folha/reader/Epub$Chapter;->href:Ljava/lang/String;

    invoke-direct {v1, v5}, Lcom/folha/reader/Epub;->readEntryText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 172
    if-nez v5, :cond_32a

    goto :goto_348

    .line 173
    :cond_32a
    const-string v6, "(?is)<head.*?</head>"

    invoke-virtual {v5, v6, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "(?is)<style.*?</style>"

    .line 174
    invoke-virtual {v5, v6, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "(?is)<script.*?</script>"

    .line 175
    invoke-virtual {v5, v6, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 176
    invoke-static {v5}, Lcom/folha/reader/Epub;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 177
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x50

    if-ge v6, v7, :cond_34b

    .line 170
    :goto_348
    add-int/lit8 v4, v4, 0x1

    goto :goto_30e

    .line 178
    :cond_34b
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v4, 0x140

    if-le v0, v4, :cond_37b

    .line 179
    const/16 v0, 0x20

    invoke-virtual {v5, v0, v4}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v0

    .line 180
    const/16 v6, 0xc8

    if-ge v0, v6, :cond_35e

    goto :goto_35f

    :cond_35e
    move v4, v0

    .line 181
    :goto_35f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x0

    invoke-virtual {v5, v6, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\u2026"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 183
    :cond_37b
    iput-object v5, v1, Lcom/folha/reader/Epub;->description:Ljava/lang/String;
    :try_end_37d
    .catch Ljava/lang/Exception; {:try_start_30e .. :try_end_37d} :catch_37f

    .line 184
    nop

    .line 187
    :cond_37e
    goto :goto_380

    .line 186
    :catch_37f
    move-exception v0

    .line 190
    :cond_380
    :goto_380
    if-eqz v13, :cond_39c

    invoke-interface {v3, v13}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_39c

    .line 191
    iget-object v0, v1, Lcom/folha/reader/Epub;->opfBase:Ljava/lang/String;

    invoke-interface {v3, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/folha/reader/Epub$Item;

    iget-object v4, v4, Lcom/folha/reader/Epub$Item;->href:Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/folha/reader/Epub;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/folha/reader/Epub;->readEntry(Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, v1, Lcom/folha/reader/Epub;->cover:[B

    .line 193
    :cond_39c
    iget-object v0, v1, Lcom/folha/reader/Epub;->cover:[B

    if-nez v0, :cond_3d2

    .line 194
    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3a8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3d2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/folha/reader/Epub$Item;

    .line 195
    iget-object v5, v4, Lcom/folha/reader/Epub$Item;->props:Ljava/lang/String;

    if-eqz v5, :cond_3d1

    iget-object v5, v4, Lcom/folha/reader/Epub$Item;->props:Ljava/lang/String;

    const-string v6, "cover-image"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3d1

    .line 196
    iget-object v0, v1, Lcom/folha/reader/Epub;->opfBase:Ljava/lang/String;

    iget-object v4, v4, Lcom/folha/reader/Epub$Item;->href:Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/folha/reader/Epub;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/folha/reader/Epub;->readEntry(Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, v1, Lcom/folha/reader/Epub;->cover:[B

    .line 197
    goto :goto_3d2

    .line 199
    :cond_3d1
    goto :goto_3a8

    .line 201
    :cond_3d2
    :goto_3d2
    iget-object v0, v1, Lcom/folha/reader/Epub;->cover:[B

    if-nez v0, :cond_430

    .line 202
    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3de
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_430

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/folha/reader/Epub$Item;

    .line 203
    iget-object v4, v3, Lcom/folha/reader/Epub$Item;->href:Ljava/lang/String;

    if-nez v4, :cond_3f0

    move-object v4, v2

    goto :goto_3f6

    :cond_3f0
    iget-object v4, v3, Lcom/folha/reader/Epub$Item;->href:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 204
    :goto_3f6
    invoke-virtual {v4, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_42f

    const-string v5, ".jpg"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_41c

    const-string v5, ".jpeg"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_41c

    .line 205
    const-string v5, ".png"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_41c

    const-string v5, ".webp"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_42f

    .line 206
    :cond_41c
    iget-object v4, v1, Lcom/folha/reader/Epub;->opfBase:Ljava/lang/String;

    iget-object v3, v3, Lcom/folha/reader/Epub$Item;->href:Ljava/lang/String;

    invoke-static {v4, v3}, Lcom/folha/reader/Epub;->resolve(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/folha/reader/Epub;->readEntry(Ljava/lang/String;)[B

    move-result-object v3

    iput-object v3, v1, Lcom/folha/reader/Epub;->cover:[B

    .line 207
    iget-object v3, v1, Lcom/folha/reader/Epub;->cover:[B

    if-eqz v3, :cond_42f

    goto :goto_430

    .line 209
    :cond_42f
    goto :goto_3de

    .line 211
    :cond_430
    :goto_430
    return-void

    .line 77
    :cond_431
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Arquivo EPUB inv\u00e1lido (OPF)"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 74
    :cond_439
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Arquivo EPUB inv\u00e1lido (container.xml)"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
