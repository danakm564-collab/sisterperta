.class Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1;
.super Ljava/lang/Object;
.source "OtaUpdateManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->checkForUpdate(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$actRef:Ljava/lang/ref/WeakReference;

.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$installedCode:J


# direct methods
.method constructor <init>(Landroid/content/Context;JLjava/lang/ref/WeakReference;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1;->val$appCtx:Landroid/content/Context;

    iput-wide p2, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1;->val$installedCode:J

    iput-object p4, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1;->val$actRef:Ljava/lang/ref/WeakReference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 159
    const-string v0, "SisterOTA"

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1;->val$appCtx:Landroid/content/Context;

    invoke-static {v2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$000(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 161
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_2

    .line 162
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_1

    .line 163
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v6, :cond_0

    goto :goto_1

    .line 165
    :cond_0
    :try_start_1
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    iget-wide v7, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1;->val$installedCode:J

    invoke-static {v6, v7, v8}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$100(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 166
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    const-string v7, "{"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v5, :cond_1

    goto :goto_2

    :catchall_0
    move-exception v6

    .line 170
    :try_start_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Check failed on "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ": "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_1
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    if-nez v3, :cond_4

    .line 200
    :cond_3
    :goto_3
    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$800()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    .line 178
    :cond_4
    :try_start_3
    invoke-static {v3}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$200(Ljava/lang/String;)Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 179
    iget-object v3, v2, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->apkUrl:Ljava/lang/String;

    if-eqz v3, :cond_3

    iget-object v3, v2, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->apkUrl:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_5

    goto :goto_3

    :cond_5
    const/4 v3, 0x1

    .line 183
    invoke-static {v3}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$302(Z)Z

    .line 185
    iget-wide v3, v2, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;->versionCode:J

    iget-wide v5, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1;->val$installedCode:J

    cmp-long v7, v3, v5

    if-lez v7, :cond_6

    .line 186
    invoke-static {v2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$402(Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;)Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    .line 187
    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$700()Landroid/os/Handler;

    move-result-object v3

    new-instance v4, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1$1;

    invoke-direct {v4, p0, v2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1$1;-><init>(Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$1;Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v2

    .line 198
    :try_start_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "OTA check error: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 200
    :cond_6
    :goto_4
    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$800()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    :catchall_2
    move-exception v0

    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$800()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 201
    goto :goto_6

    :goto_5
    throw v0

    :goto_6
    goto :goto_5
.end method
