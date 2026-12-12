.class public final Lcom/folha/reader/MusicPlayer;
.super Ljava/lang/Object;
.source "MusicPlayer.java"


# static fields
.field private static instance:Lcom/folha/reader/MusicPlayer;


# instance fields
.field private file:Ljava/lang/String;

.field private player:Landroid/media/MediaPlayer;

.field private playing:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static get()Lcom/folha/reader/MusicPlayer;
    .registers 1

    .line 13
    sget-object v0, Lcom/folha/reader/MusicPlayer;->instance:Lcom/folha/reader/MusicPlayer;

    if-nez v0, :cond_b

    new-instance v0, Lcom/folha/reader/MusicPlayer;

    invoke-direct {v0}, Lcom/folha/reader/MusicPlayer;-><init>()V

    sput-object v0, Lcom/folha/reader/MusicPlayer;->instance:Lcom/folha/reader/MusicPlayer;

    .line 14
    :cond_b
    sget-object v0, Lcom/folha/reader/MusicPlayer;->instance:Lcom/folha/reader/MusicPlayer;

    return-object v0
.end method


# virtual methods
.method public isPlaying()Z
    .registers 2

    .line 18
    iget-boolean v0, p0, Lcom/folha/reader/MusicPlayer;->playing:Z

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/folha/reader/MusicPlayer;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public pause()V
    .registers 2

    .line 51
    iget-object v0, p0, Lcom/folha/reader/MusicPlayer;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_b

    .line 53
    :try_start_4
    iget-object v0, p0, Lcom/folha/reader/MusicPlayer;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_9} :catch_a

    .line 55
    goto :goto_b

    .line 54
    :catch_a
    move-exception v0

    .line 57
    :cond_b
    :goto_b
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/folha/reader/MusicPlayer;->playing:Z

    .line 58
    return-void
.end method

.method public play(Landroid/content/Context;Ljava/lang/String;F)V
    .registers 12

    .line 23
    :try_start_0
    iget-object v0, p0, Lcom/folha/reader/MusicPlayer;->player:Landroid/media/MediaPlayer;

    const/4 v1, 0x1

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/folha/reader/MusicPlayer;->file:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_53

    .line 24
    :cond_d
    invoke-virtual {p0}, Lcom/folha/reader/MusicPlayer;->release()V

    .line 25
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Lcom/folha/reader/MusicPlayer;->player:Landroid/media/MediaPlayer;

    .line 26
    nop

    .line 27
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reader/music/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object p1

    .line 28
    iget-object v2, p0, Lcom/folha/reader/MusicPlayer;->player:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v4

    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v6

    invoke-virtual/range {v2 .. v7}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    .line 29
    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->close()V

    .line 30
    iget-object p1, p0, Lcom/folha/reader/MusicPlayer;->player:Landroid/media/MediaPlayer;

    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 31
    iget-object p1, p0, Lcom/folha/reader/MusicPlayer;->player:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepare()V

    .line 32
    iput-object p2, p0, Lcom/folha/reader/MusicPlayer;->file:Ljava/lang/String;

    .line 34
    :cond_53
    invoke-virtual {p0, p3}, Lcom/folha/reader/MusicPlayer;->setVolume(F)V

    .line 35
    iget-object p1, p0, Lcom/folha/reader/MusicPlayer;->player:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_63

    iget-object p1, p0, Lcom/folha/reader/MusicPlayer;->player:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 36
    :cond_63
    iput-boolean v1, p0, Lcom/folha/reader/MusicPlayer;->playing:Z
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_65} :catch_66

    .line 39
    goto :goto_6a

    .line 37
    :catch_66
    move-exception v0

    .line 38
    invoke-virtual {p0}, Lcom/folha/reader/MusicPlayer;->release()V

    .line 40
    :goto_6a
    return-void
.end method

.method public release()V
    .registers 2

    .line 61
    iget-object v0, p0, Lcom/folha/reader/MusicPlayer;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_b

    .line 63
    :try_start_4
    iget-object v0, p0, Lcom/folha/reader/MusicPlayer;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_9} :catch_a

    .line 65
    goto :goto_b

    .line 64
    :catch_a
    move-exception v0

    .line 67
    :cond_b
    :goto_b
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/folha/reader/MusicPlayer;->player:Landroid/media/MediaPlayer;

    .line 68
    iput-object v0, p0, Lcom/folha/reader/MusicPlayer;->file:Ljava/lang/String;

    .line 69
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/folha/reader/MusicPlayer;->playing:Z

    .line 70
    return-void
.end method

.method public setVolume(F)V
    .registers 3

    .line 43
    iget-object v0, p0, Lcom/folha/reader/MusicPlayer;->player:Landroid/media/MediaPlayer;

    if-nez v0, :cond_5

    return-void

    .line 45
    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/folha/reader/MusicPlayer;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_a} :catch_b

    .line 47
    goto :goto_c

    .line 46
    :catch_b
    move-exception p1

    .line 48
    :goto_c
    return-void
.end method
