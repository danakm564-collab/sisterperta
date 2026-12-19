.class Lcom/unej/sisterforstudent/config/util/AutoPresensiReceiver$1;
.super Ljava/lang/Object;
.source "AutoPresensiReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/unej/sisterforstudent/config/util/AutoPresensiReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/unej/sisterforstudent/config/util/AutoPresensiReceiver;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$pr:Landroid/content/BroadcastReceiver$PendingResult;


# direct methods
.method constructor <init>(Lcom/unej/sisterforstudent/config/util/AutoPresensiReceiver;Landroid/content/Context;Landroid/content/BroadcastReceiver$PendingResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 19
    iput-object p1, p0, Lcom/unej/sisterforstudent/config/util/AutoPresensiReceiver$1;->this$0:Lcom/unej/sisterforstudent/config/util/AutoPresensiReceiver;

    iput-object p2, p0, Lcom/unej/sisterforstudent/config/util/AutoPresensiReceiver$1;->val$app:Landroid/content/Context;

    iput-object p3, p0, Lcom/unej/sisterforstudent/config/util/AutoPresensiReceiver$1;->val$pr:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 22
    :try_start_0
    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/AutoPresensiReceiver$1;->val$app:Landroid/content/Context;

    invoke-static {v0}, Lcom/unej/sisterforstudent/config/util/AutoPresensi;->onAlarm(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 26
    :try_start_1
    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/AutoPresensiReceiver$1;->val$pr:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-virtual {v0}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    .line 28
    :goto_0
    goto :goto_1

    .line 27
    :catchall_0
    move-exception v0

    .line 29
    goto :goto_1

    .line 23
    :catchall_1
    move-exception v0

    .line 26
    iget-object v0, p0, Lcom/unej/sisterforstudent/config/util/AutoPresensiReceiver$1;->val$pr:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-virtual {v0}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 30
    :goto_1
    return-void
.end method
