.class public Lcom/folha/reader/Library;
.super Ljava/lang/Object;
.source "Library.java"


# static fields
.field private static initialized:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 22
    const/4 v0, 0x0

    sput-boolean v0, Lcom/folha/reader/Library;->initialized:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 227
    const/16 v0, 0x4000

    new-array v0, v0, [B

    .line 229
    :goto_4
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_f

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_4

    .line 230
    :cond_f
    return-void
.end method

.method private static copyAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    :try_start_4
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_9
    .catchall {:try_start_4 .. :try_end_9} :catchall_1f

    .line 93
    :try_start_9
    invoke-static {p0, p1}, Lcom/folha/reader/Library;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_15

    .line 94
    :try_start_c
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_f
    .catchall {:try_start_c .. :try_end_f} :catchall_1f

    if-eqz p0, :cond_14

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 95
    :cond_14
    return-void

    .line 92
    :catchall_15
    move-exception p2

    :try_start_16
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_19
    .catchall {:try_start_16 .. :try_end_19} :catchall_1a

    goto :goto_1e

    :catchall_1a
    move-exception p1

    :try_start_1b
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1e
    throw p2
    :try_end_1f
    .catchall {:try_start_1b .. :try_end_1f} :catchall_1f

    :catchall_1f
    move-exception p1

    if-eqz p0, :cond_2a

    :try_start_22
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_25
    .catchall {:try_start_22 .. :try_end_25} :catchall_26

    goto :goto_2a

    :catchall_26
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2a
    :goto_2a
    throw p1
.end method

.method public static customFont(Landroid/content/Context;)Ljava/io/File;
    .registers 6

    .line 37
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    const-string v1, "custom.ttf"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 38
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_1c

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-lez p0, :cond_1c

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    :goto_1d
    return-object v0
.end method

.method public static delete(Lcom/folha/reader/Book;)V
    .registers 2

    .line 186
    if-eqz p0, :cond_b

    iget-object v0, p0, Lcom/folha/reader/Book;->dir:Ljava/io/File;

    if-eqz v0, :cond_b

    iget-object p0, p0, Lcom/folha/reader/Book;->dir:Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->deleteRecursive(Ljava/io/File;)V

    .line 187
    :cond_b
    return-void
.end method

.method private static deleteRecursive(Ljava/io/File;)V
    .registers 5

    .line 190
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 191
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 192
    if-eqz v0, :cond_18

    array-length v1, v0

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v1, :cond_18

    aget-object v3, v0, v2

    invoke-static {v3}, Lcom/folha/reader/Library;->deleteRecursive(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 194
    :cond_18
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 195
    return-void
.end method

.method private static fileName(Landroid/net/Uri;)Ljava/lang/String;
    .registers 4

    .line 206
    invoke-virtual {p0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p0

    .line 207
    const-string v0, "Sem t\u00edtulo"

    if-nez p0, :cond_9

    return-object v0

    .line 208
    :cond_9
    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    .line 209
    if-ltz v1, :cond_17

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 210
    :cond_17
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, ".epub"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x5

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 212
    :cond_2e
    :try_start_2e
    const-string v1, "UTF-8"

    invoke-static {p0, v1}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_34} :catch_35

    .line 214
    goto :goto_36

    .line 213
    :catch_35
    move-exception v1

    .line 215
    :goto_36
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3d

    goto :goto_3e

    :cond_3d
    move-object v0, p0

    :goto_3e
    return-object v0
.end method

.method public static fontsDir(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 31
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "fonts"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 32
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_14

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 33
    :cond_14
    return-object v0
.end method

.method public static get(Landroid/content/Context;Ljava/lang/String;)Lcom/folha/reader/Book;
    .registers 3

    .line 117
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->root(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 118
    invoke-static {v0}, Lcom/folha/reader/Book;->load(Ljava/io/File;)Lcom/folha/reader/Book;

    move-result-object p0

    return-object p0
.end method

.method public static importUri(Landroid/content/Context;Landroid/net/Uri;)Lcom/folha/reader/Book;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 122
    invoke-static {p0}, Lcom/folha/reader/Library;->init(Landroid/content/Context;)V

    .line 123
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 124
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/folha/reader/Library;->sha1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 125
    new-instance v2, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->root(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-direct {v2, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 126
    invoke-static {v2}, Lcom/folha/reader/Book;->load(Ljava/io/File;)Lcom/folha/reader/Book;

    move-result-object p0

    .line 127
    if-eqz p0, :cond_32

    invoke-virtual {p0}, Lcom/folha/reader/Book;->epubFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_32

    .line 128
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/folha/reader/Book;->lastOpened:J

    .line 129
    invoke-virtual {p0}, Lcom/folha/reader/Book;->save()V

    .line 130
    return-object p0

    .line 132
    :cond_32
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_3b

    invoke-static {v2}, Lcom/folha/reader/Library;->deleteRecursive(Ljava/io/File;)V

    .line 133
    :cond_3b
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 134
    new-instance p0, Ljava/io/File;

    const-string v3, "book.epub.tmp"

    invoke-direct {p0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 135
    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    .line 136
    if-eqz v0, :cond_166

    .line 137
    :try_start_4b
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_50
    .catchall {:try_start_4b .. :try_end_50} :catchall_15a

    .line 138
    :try_start_50
    invoke-static {v0, v3}, Lcom/folha/reader/Library;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_53
    .catchall {:try_start_50 .. :try_end_53} :catchall_150

    .line 139
    :try_start_53
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_56
    .catchall {:try_start_53 .. :try_end_56} :catchall_15a

    if-eqz v0, :cond_5b

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 140
    :cond_5b
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x64

    cmp-long v0, v3, v5

    if-ltz v0, :cond_145

    .line 144
    nop

    .line 146
    const/4 v0, 0x0

    :try_start_67
    new-instance v3, Lcom/folha/reader/Epub;

    invoke-direct {v3, p0}, Lcom/folha/reader/Epub;-><init>(Ljava/io/File;)V
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_67 .. :try_end_6c} :catch_13a
    .catchall {:try_start_67 .. :try_end_6c} :catchall_138

    .line 147
    :try_start_6c
    invoke-virtual {v3}, Lcom/folha/reader/Epub;->parse()V

    .line 148
    iget-object v0, v3, Lcom/folha/reader/Epub;->chapters:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12a

    .line 149
    new-instance v0, Ljava/io/File;

    const-string v4, "content"

    invoke-direct {v0, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Lcom/folha/reader/Epub;->extractTo(Ljava/io/File;)V

    .line 150
    new-instance v0, Ljava/io/File;

    const-string v4, "book.epub"

    invoke-direct {v0, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 151
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_91

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 152
    :cond_91
    invoke-virtual {p0, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_122

    .line 153
    iget-object p0, v3, Lcom/folha/reader/Epub;->cover:[B

    if-eqz p0, :cond_d4

    iget-object p0, v3, Lcom/folha/reader/Epub;->cover:[B

    array-length p0, p0

    if-lez p0, :cond_d4

    .line 154
    new-instance p0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 155
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 156
    iget-object v0, v3, Lcom/folha/reader/Epub;->cover:[B

    iget-object v4, v3, Lcom/folha/reader/Epub;->cover:[B

    array-length v4, v4

    const/4 v5, 0x0

    invoke-static {v0, v5, v4, p0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 157
    iget p0, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez p0, :cond_d4

    .line 158
    new-instance p0, Ljava/io/FileOutputStream;

    new-instance v0, Ljava/io/File;

    const-string v4, "cover.img"

    invoke-direct {v0, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_c1
    .catch Ljava/lang/Exception; {:try_start_6c .. :try_end_c1} :catch_135
    .catchall {:try_start_6c .. :try_end_c1} :catchall_132

    .line 159
    :try_start_c1
    iget-object v0, v3, Lcom/folha/reader/Epub;->cover:[B

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_c6
    .catchall {:try_start_c1 .. :try_end_c6} :catchall_ca

    .line 160
    :try_start_c6
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_c9
    .catch Ljava/lang/Exception; {:try_start_c6 .. :try_end_c9} :catch_135
    .catchall {:try_start_c6 .. :try_end_c9} :catchall_132

    goto :goto_d4

    .line 158
    :catchall_ca
    move-exception p1

    :try_start_cb
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_ce
    .catchall {:try_start_cb .. :try_end_ce} :catchall_cf

    goto :goto_d3

    :catchall_cf
    move-exception p0

    :try_start_d0
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_d3
    throw p1

    .line 163
    :cond_d4
    :goto_d4
    new-instance p0, Lcom/folha/reader/Book;

    invoke-direct {p0}, Lcom/folha/reader/Book;-><init>()V

    .line 164
    iput-object v2, p0, Lcom/folha/reader/Book;->dir:Ljava/io/File;

    .line 165
    iput-object v1, p0, Lcom/folha/reader/Book;->id:Ljava/lang/String;

    .line 166
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/folha/reader/Book;->sourceUri:Ljava/lang/String;

    .line 167
    iget-object v0, v3, Lcom/folha/reader/Epub;->title:Ljava/lang/String;

    iput-object v0, p0, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    .line 168
    iget-object v0, p0, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    if-eqz v0, :cond_f7

    iget-object v0, p0, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_fd

    :cond_f7
    invoke-static {p1}, Lcom/folha/reader/Library;->fileName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/folha/reader/Book;->title:Ljava/lang/String;

    .line 169
    :cond_fd
    iget-object p1, v3, Lcom/folha/reader/Epub;->author:Ljava/lang/String;

    iput-object p1, p0, Lcom/folha/reader/Book;->author:Ljava/lang/String;

    .line 170
    iget-object p1, v3, Lcom/folha/reader/Epub;->lang:Ljava/lang/String;

    iput-object p1, p0, Lcom/folha/reader/Book;->lang:Ljava/lang/String;

    .line 171
    iget-object p1, v3, Lcom/folha/reader/Epub;->description:Ljava/lang/String;

    iput-object p1, p0, Lcom/folha/reader/Book;->description:Ljava/lang/String;

    .line 172
    iget-object p1, p0, Lcom/folha/reader/Book;->chapters:Ljava/util/List;

    iget-object v0, v3, Lcom/folha/reader/Epub;->chapters:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 173
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/folha/reader/Book;->added:J

    .line 174
    iget-wide v0, p0, Lcom/folha/reader/Book;->added:J

    iput-wide v0, p0, Lcom/folha/reader/Book;->lastOpened:J

    .line 175
    invoke-virtual {p0}, Lcom/folha/reader/Book;->save()V
    :try_end_11d
    .catch Ljava/lang/Exception; {:try_start_d0 .. :try_end_11d} :catch_135
    .catchall {:try_start_d0 .. :try_end_11d} :catchall_132

    .line 176
    nop

    .line 181
    invoke-virtual {v3}, Lcom/folha/reader/Epub;->close()V

    .line 176
    return-object p0

    .line 152
    :cond_122
    :try_start_122
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Falha ao guardar o livro"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 148
    :cond_12a
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Nenhum cap\u00edtulo encontrado"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_132
    .catch Ljava/lang/Exception; {:try_start_122 .. :try_end_132} :catch_135
    .catchall {:try_start_122 .. :try_end_132} :catchall_132

    .line 181
    :catchall_132
    move-exception p0

    move-object v0, v3

    goto :goto_13f

    .line 177
    :catch_135
    move-exception p0

    move-object v0, v3

    goto :goto_13b

    .line 181
    :catchall_138
    move-exception p0

    goto :goto_13f

    .line 177
    :catch_13a
    move-exception p0

    .line 178
    :goto_13b
    :try_start_13b
    invoke-static {v2}, Lcom/folha/reader/Library;->deleteRecursive(Ljava/io/File;)V

    .line 179
    throw p0
    :try_end_13f
    .catchall {:try_start_13b .. :try_end_13f} :catchall_138

    .line 181
    :goto_13f
    if-eqz v0, :cond_144

    invoke-virtual {v0}, Lcom/folha/reader/Epub;->close()V

    .line 182
    :cond_144
    throw p0

    .line 141
    :cond_145
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 142
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Arquivo vazio ou inv\u00e1lido"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 137
    :catchall_150
    move-exception p0

    :try_start_151
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_154
    .catchall {:try_start_151 .. :try_end_154} :catchall_155

    goto :goto_159

    :catchall_155
    move-exception p1

    :try_start_156
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_159
    throw p0
    :try_end_15a
    .catchall {:try_start_156 .. :try_end_15a} :catchall_15a

    :catchall_15a
    move-exception p0

    if-eqz v0, :cond_165

    :try_start_15d
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_160
    .catchall {:try_start_15d .. :try_end_160} :catchall_161

    goto :goto_165

    :catchall_161
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_165
    :goto_165
    throw p0

    .line 136
    :cond_166
    new-instance p0, Ljava/io/IOException;

    const-string p1, "N\u00e3o foi poss\u00edvel abrir o arquivo"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static declared-synchronized init(Landroid/content/Context;)V
    .registers 12

    const-class v0, Lcom/folha/reader/Library;

    monitor-enter v0

    .line 60
    :try_start_3
    sget-boolean v1, Lcom/folha/reader/Library;->initialized:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_a3

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    .line 61
    :cond_9
    const/4 v1, 0x1

    :try_start_a
    sput-boolean v1, Lcom/folha/reader/Library;->initialized:Z
    :try_end_c
    .catchall {:try_start_a .. :try_end_c} :catchall_a3

    .line 63
    :try_start_c
    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 64
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    .line 65
    const-string v2, "reader/fonts"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_20
    if-ge v5, v3, :cond_4c

    aget-object v6, v2, v5

    .line 66
    new-instance v7, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->fontsDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v8

    invoke-direct {v7, v8, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 67
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v8

    if-nez v8, :cond_49

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "reader/fonts/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6, v7}, Lcom/folha/reader/Library;->copyAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;)V

    .line 65
    :cond_49
    add-int/lit8 v5, v5, 0x1

    goto :goto_20

    .line 69
    :cond_4c
    invoke-static {p0}, Lcom/folha/reader/Library;->paperFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    .line 70
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_54} :catch_a0
    .catchall {:try_start_c .. :try_end_54} :catchall_a3

    if-nez v3, :cond_60

    .line 72
    :try_start_56
    const-string v3, "reader/paper.png"

    invoke-static {v1, v3, v2}, Lcom/folha/reader/Library;->copyAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;)V
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_56 .. :try_end_5b} :catch_5c
    .catchall {:try_start_56 .. :try_end_5b} :catchall_a3

    .line 75
    goto :goto_60

    .line 73
    :catch_5c
    move-exception v3

    .line 74
    :try_start_5d
    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z

    .line 77
    :cond_60
    :goto_60
    invoke-static {p0}, Lcom/folha/reader/Library;->texturesDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 78
    const-string v2, "reader/textures"

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    :goto_6b
    if-ge v4, v3, :cond_9f

    aget-object v5, v2, v4

    .line 79
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, p0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 80
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_84

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v7
    :try_end_7e
    .catch Ljava/lang/Exception; {:try_start_5d .. :try_end_7e} :catch_a0
    .catchall {:try_start_5d .. :try_end_7e} :catchall_a3

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-nez v7, :cond_9c

    .line 82
    :cond_84
    :try_start_84
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "reader/textures/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5, v6}, Lcom/folha/reader/Library;->copyAsset(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/io/File;)V
    :try_end_9a
    .catch Ljava/lang/Exception; {:try_start_84 .. :try_end_9a} :catch_9b
    .catchall {:try_start_84 .. :try_end_9a} :catchall_a3

    .line 84
    goto :goto_9c

    .line 83
    :catch_9b
    move-exception v5

    .line 78
    :cond_9c
    :goto_9c
    add-int/lit8 v4, v4, 0x1

    goto :goto_6b

    .line 88
    :cond_9f
    goto :goto_a1

    .line 87
    :catch_a0
    move-exception p0

    .line 89
    :goto_a1
    monitor-exit v0

    return-void

    .line 59
    :catchall_a3
    move-exception p0

    :try_start_a4
    monitor-exit v0
    :try_end_a5
    .catchall {:try_start_a4 .. :try_end_a5} :catchall_a3

    throw p0
.end method

.method public static list(Landroid/content/Context;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/folha/reader/Book;",
            ">;"
        }
    .end annotation

    .line 98
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 99
    invoke-static {p0}, Lcom/folha/reader/Library;->root(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 100
    if-eqz p0, :cond_32

    .line 101
    array-length v1, p0

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v1, :cond_32

    aget-object v3, p0, v2

    .line 102
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_1c

    goto :goto_2f

    .line 103
    :cond_1c
    invoke-static {v3}, Lcom/folha/reader/Book;->load(Ljava/io/File;)Lcom/folha/reader/Book;

    move-result-object v3

    .line 104
    if-eqz v3, :cond_2f

    invoke-virtual {v3}, Lcom/folha/reader/Book;->epubFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_2f

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    :cond_2f
    :goto_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 107
    :cond_32
    new-instance p0, Lcom/folha/reader/Library$1;

    invoke-direct {p0}, Lcom/folha/reader/Library$1;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 113
    return-object v0
.end method

.method public static paperFile(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 42
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "paper.png"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static readFile(Ljava/io/File;)[B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 198
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 199
    :try_start_5
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 200
    invoke-static {v0, p0}, Lcom/folha/reader/Library;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 201
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_11
    .catchall {:try_start_5 .. :try_end_11} :catchall_15

    .line 202
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 201
    return-object p0

    .line 198
    :catchall_15
    move-exception p0

    :try_start_16
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_19
    .catchall {:try_start_16 .. :try_end_19} :catchall_1a

    goto :goto_1e

    :catchall_1a
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1e
    throw p0
.end method

.method public static root(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 25
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "books"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 26
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_14

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 27
    :cond_14
    return-object v0
.end method

.method private static sha1(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 219
    const-string v0, "SHA-1"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 220
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 222
    array-length v1, p0

    const/4 v2, 0x0

    :goto_17
    if-ge v2, v1, :cond_2f

    aget-byte v3, p0, v2

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%02x"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    .line 223
    :cond_2f
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static textureFile(Landroid/content/Context;I)Ljava/io/File;
    .registers 6

    .line 52
    const/4 v0, 0x0

    if-lez p1, :cond_45

    sget-object v1, Lcom/folha/reader/Prefs;->TEXTURE_ASSETS:[Ljava/lang/String;

    array-length v1, v1

    if-lt p1, v1, :cond_9

    goto :goto_45

    .line 53
    :cond_9
    sget-object v1, Lcom/folha/reader/Prefs;->TEXTURE_ASSETS:[Ljava/lang/String;

    aget-object p1, v1, p1

    .line 54
    if-eqz p1, :cond_44

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_16

    goto :goto_44

    .line 55
    :cond_16
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lcom/folha/reader/Library;->texturesDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ".png"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 56
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_43

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide p0

    const-wide/16 v2, 0x0

    cmp-long p0, p0, v2

    if-lez p0, :cond_43

    move-object v0, v1

    :cond_43
    return-object v0

    .line 54
    :cond_44
    :goto_44
    return-object v0

    .line 52
    :cond_45
    :goto_45
    return-object v0
.end method

.method public static texturesDir(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 46
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "textures"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 47
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 48
    return-object v0
.end method
