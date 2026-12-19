.class Lcom/unej/sisterforstudent/config/util/AutoPresensi$2;
.super Ljava/lang/Object;
.source "AutoPresensi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/unej/sisterforstudent/config/util/AutoPresensi;->startForegroundLoop(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 225
    iput-object p1, p0, Lcom/unej/sisterforstudent/config/util/AutoPresensi$2;->val$app:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 229
    :try_start_0
    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/AutoPresensi$2;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lcom/unej/sisterforstudent/config/util/AutoPresensi;->runCheckAsync(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 232
    goto :goto_0

    .line 230
    :catchall_0
    move-exception v0

    .line 231
    const-string v1, "AutoPresensi"

    const-string v2, "tick"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 233
    :goto_0
    invoke-static {}, Lcom/unej/sisterforstudent/config/util/AutoPresensi;->access$200()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/unej/sisterforstudent/config/util/AutoPresensi;->access$200()Landroid/os/Handler;

    move-result-object v0

    const-wide/32 v1, 0xea60

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 234
    :cond_0
    return-void
.end method
