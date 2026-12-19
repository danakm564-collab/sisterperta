.class Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;
.super Ljava/lang/Object;
.source "OtaUpdateManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->startDownloadAndInstall(Landroid/app/Activity;Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$actRef:Ljava/lang/ref/WeakReference;

.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$dialog:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

.field final synthetic val$info:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

.field final synthetic val$installedCode:J


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;JLjava/lang/ref/WeakReference;)V
    .locals 0

    .line 306
    iput-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$appCtx:Landroid/content/Context;

    iput-object p2, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$info:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    iput-object p3, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$dialog:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

    iput-wide p4, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$installedCode:J

    iput-object p6, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$actRef:Ljava/lang/ref/WeakReference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 18

    move-object/from16 v1, p0

    const-string v0, "sister-update-v"

    const/4 v2, 0x0

    .line 310
    :try_start_0
    new-instance v3, Ljava/io/File;

    iget-object v4, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$appCtx:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "updates"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 311
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_0

    .line 312
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 315
    :cond_0
    invoke-static {v3}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1600(Ljava/io/File;)V

    .line 317
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$info:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    iget-wide v6, v6, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->versionCode:J

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, ".apk.tmp"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 318
    new-instance v13, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$info:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    iget-wide v6, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->versionCode:J

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ".apk"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v13, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 320
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 321
    iget-object v0, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$info:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    iget-object v0, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->apkUrl:Ljava/lang/String;

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 322
    iget-object v0, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$info:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    iget-object v0, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->fallbackApkUrls:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 323
    iget-object v0, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$info:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    iget-object v0, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->fallbackApkUrls:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 327
    :cond_1
    const-string v0, "Gagal mengunduh pembaruan."

    const/4 v5, 0x0

    move-object v14, v5

    const/4 v15, 0x0

    .line 329
    :goto_0
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v15, v5, :cond_7

    .line 330
    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1300()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 331
    invoke-static {v4}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1700(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 428
    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$2000()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    :goto_1
    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    .line 334
    :cond_2
    :try_start_1
    invoke-interface {v3, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    move-object v11, v5

    check-cast v11, Ljava/lang/String;

    if-eqz v11, :cond_5

    .line 335
    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    if-nez v5, :cond_3

    goto :goto_5

    .line 337
    :cond_3
    :try_start_2
    iget-object v5, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$appCtx:Landroid/content/Context;

    iget-object v6, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$dialog:Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$info:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    iget-wide v9, v8, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->apkSize:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object/from16 v16, v3

    :try_start_3
    iget-wide v2, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$installedCode:J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object v8, v4

    move-object/from16 v17, v14

    move-object v14, v11

    move-wide v11, v2

    :try_start_4
    invoke-static/range {v5 .. v12}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1800(Landroid/content/Context;Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;Ljava/lang/String;Ljava/io/File;JJ)Ljava/lang/String;

    move-result-object v14
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v14, :cond_6

    goto :goto_7

    :catchall_0
    move-exception v0

    goto :goto_3

    :catchall_1
    move-exception v0

    goto :goto_2

    :catchall_2
    move-exception v0

    move-object/from16 v16, v3

    :goto_2
    move-object/from16 v17, v14

    move-object v14, v11

    .line 342
    :goto_3
    :try_start_5
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_4
    const-string v0, "Koneksi terputus saat mengunduh."

    .line 343
    :goto_4
    const-string v2, "SisterOTA"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "APK download failed from "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ": "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 344
    invoke-static {v4}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1700(Ljava/io/File;)V

    goto :goto_6

    :cond_5
    :goto_5
    move-object/from16 v16, v3

    move-object/from16 v17, v14

    :goto_6
    move-object/from16 v14, v17

    :cond_6
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v3, v16

    const/4 v2, 0x0

    goto/16 :goto_0

    :cond_7
    move-object/from16 v17, v14

    .line 348
    :goto_7
    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1300()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 349
    invoke-static {v4}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1700(Ljava/io/File;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 428
    :goto_8
    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$2000()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v2, 0x0

    goto/16 :goto_1

    :cond_8
    if-eqz v14, :cond_d

    .line 353
    :try_start_6
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v5, 0x0

    cmp-long v7, v2, v5

    if-nez v7, :cond_9

    goto/16 :goto_9

    .line 365
    :cond_9
    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$700()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$2;

    invoke-direct {v2, v1}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$2;-><init>(Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 373
    iget-object v0, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$info:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    iget-object v0, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->sha256:Ljava/lang/String;

    if-eqz v0, :cond_a

    iget-object v0, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$info:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    iget-object v0, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->sha256:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x40

    if-ne v0, v2, :cond_a

    .line 374
    iget-object v0, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$info:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    iget-object v0, v0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->sha256:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 375
    invoke-static {v4}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1700(Ljava/io/File;)V

    .line 376
    iget-object v0, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$appCtx:Landroid/content/Context;

    invoke-static {v0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1400(Landroid/content/Context;)V

    .line 377
    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$700()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$3;

    invoke-direct {v2, v1}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$3;-><init>(Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_8

    .line 388
    :cond_a
    invoke-static {v13}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1700(Ljava/io/File;)V

    .line 389
    invoke-virtual {v4, v13}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 390
    invoke-static {v4}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1700(Ljava/io/File;)V

    .line 391
    iget-object v0, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$appCtx:Landroid/content/Context;

    invoke-static {v0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1400(Landroid/content/Context;)V

    .line 392
    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$700()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$4;

    invoke-direct {v2, v1}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$4;-><init>(Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_8

    .line 402
    :cond_b
    iget-object v0, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$appCtx:Landroid/content/Context;

    iget-object v2, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$info:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    iget-wide v3, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$installedCode:J

    invoke-static {v0, v13, v2, v3, v4}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1000(Landroid/content/Context;Ljava/io/File;Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;J)Z

    move-result v0

    if-nez v0, :cond_c

    .line 403
    invoke-static {v13}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1700(Ljava/io/File;)V

    .line 404
    iget-object v0, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$appCtx:Landroid/content/Context;

    invoke-static {v0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1400(Landroid/content/Context;)V

    .line 405
    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$700()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$5;

    invoke-direct {v2, v1}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$5;-><init>(Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_8

    .line 414
    :cond_c
    invoke-static {v13}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$902(Ljava/io/File;)Ljava/io/File;

    .line 415
    iget-object v0, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$appCtx:Landroid/content/Context;

    const-string v2, "Unduhan selesai. Siap memasang pembaruan."

    const/16 v3, 0x64

    const/4 v4, 0x0

    invoke-static {v0, v3, v4, v2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1900(Landroid/content/Context;IZLjava/lang/String;)V

    .line 418
    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$700()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$6;

    invoke-direct {v2, v1, v13}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$6;-><init>(Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;Ljava/io/File;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 428
    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$2000()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    .line 355
    :cond_d
    :goto_9
    :try_start_7
    iget-object v2, v1, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;->val$appCtx:Landroid/content/Context;

    invoke-static {v2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1400(Landroid/content/Context;)V

    .line 356
    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$700()Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$1;

    invoke-direct {v3, v1, v0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3$1;-><init>(Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$3;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto/16 :goto_8

    :catchall_3
    move-exception v0

    .line 428
    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$2000()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 429
    goto :goto_b

    :goto_a
    throw v0

    :goto_b
    goto :goto_a
.end method
