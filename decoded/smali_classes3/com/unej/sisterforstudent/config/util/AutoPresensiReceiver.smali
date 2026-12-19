.class public Lcom/unej/sisterforstudent/config/util/AutoPresensiReceiver;
.super Landroid/content/BroadcastReceiver;
.source "AutoPresensiReceiver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 17
    invoke-virtual {p0}, Lcom/unej/sisterforstudent/config/util/AutoPresensiReceiver;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object p2

    .line 18
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 19
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/unej/sisterforstudent/config/util/AutoPresensiReceiver$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/unej/sisterforstudent/config/util/AutoPresensiReceiver$1;-><init>(Lcom/unej/sisterforstudent/config/util/AutoPresensiReceiver;Landroid/content/Context;Landroid/content/BroadcastReceiver$PendingResult;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 31
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 32
    return-void
.end method
