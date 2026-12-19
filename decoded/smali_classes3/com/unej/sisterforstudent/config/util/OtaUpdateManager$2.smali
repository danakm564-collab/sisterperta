.class Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$2;
.super Ljava/lang/Object;
.source "OtaUpdateManager.java"

# interfaces
.implements Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->showUpdateDialogIfPossible(Landroid/app/Activity;JLcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$info:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

.field final synthetic val$installedCode:J


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;J)V
    .locals 0

    .line 263
    iput-object p1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$2;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$2;->val$info:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    iput-wide p3, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$2;->val$installedCode:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLaterOrCancelClicked(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;Z)V
    .locals 1

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    .line 278
    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1300()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 279
    iget-object p2, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$2;->val$activity:Landroid/app/Activity;

    invoke-static {p2}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1400(Landroid/content/Context;)V

    .line 280
    invoke-virtual {p1}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dismiss()V

    .line 281
    invoke-static {v0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1502(Z)Z

    goto :goto_0

    .line 283
    :cond_0
    invoke-static {v0}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1502(Z)Z

    .line 284
    invoke-virtual {p1}, Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;->dismiss()V

    :goto_0
    return-void
.end method

.method public onUpdateClicked(Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;)V
    .locals 5

    .line 267
    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$900()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$900()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$2;->val$activity:Landroid/app/Activity;

    .line 268
    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$900()Ljava/io/File;

    move-result-object v1

    iget-object v2, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$2;->val$info:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    iget-wide v3, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$2;->val$installedCode:J

    invoke-static {v0, v1, v2, v3, v4}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1000(Landroid/content/Context;Ljava/io/File;Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;J)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 269
    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$2;->val$activity:Landroid/app/Activity;

    invoke-static {}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$900()Ljava/io/File;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1100(Landroid/app/Activity;Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;Ljava/io/File;)V

    return-void

    .line 272
    :cond_0
    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$2;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$2;->val$info:Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;

    iget-wide v2, p0, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$2;->val$installedCode:J

    invoke-static {v0, p1, v1, v2, v3}, Lcom/unej/sisterforstudent/config/util/OtaUpdateManager;->access$1200(Landroid/app/Activity;Lcom/unej/sisterforstudent/config/util/OtaUpdateDialog;Lcom/unej/sisterforstudent/config/util/OtaUpdateManager$ReleaseInfo;J)V

    return-void
.end method
