# classes2.dex

.class public Lcom/google/android/pixel/setupwizard/PixelSetupWizardApplication;
.super Lcmb;
.source "PG"


# instance fields
.field public a:Lcdy;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Lcmb;-><init>()V

    .line 4
    return-void
.end method


# virtual methods
.method public final onCreate()V
    .registers 8

    invoke-static/range {p0 .. p0}, Lcom/thunder/suw/ThunderHooks;->init(Landroid/app/Application;)V

    .line 1
    sget-object v0, Lmh;->b:Ljava/lang/Boolean;

    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x0

    .line 5
    if-nez v0, :cond_6e

    .line 7
    invoke-static {}, Landroid/os/Process;->isIsolated()Z

    .line 10
    move-result v0

    .line 11
    const/4 v3, 0x1

    .line 12
    if-eqz v0, :cond_e

    .line 14
    goto :goto_68

    .line 15
    :cond_e
    sget-object v0, Lmh;->a:Ljava/lang/String;

    .line 17
    if-nez v0, :cond_30

    .line 19
    invoke-static {}, Lmh;->M()Ljava/lang/String;

    .line 22
    move-result-object v0

    .line 23
    if-nez v0, :cond_1a

    .line 25
    move-object v0, v1

    .line 26
    goto :goto_30

    .line 27
    :cond_1a
    const/16 v4, 0x3a

    .line 29
    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    .line 32
    move-result v4

    .line 33
    const/4 v5, -0x1

    .line 34
    if-ne v4, v5, :cond_28

    .line 36
    const-string v0, ""

    .line 38
    sput-object v0, Lmh;->a:Ljava/lang/String;

    .line 40
    goto :goto_2e

    .line 41
    :cond_28
    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 44
    move-result-object v0

    .line 45
    sput-object v0, Lmh;->a:Ljava/lang/String;

    .line 47
    :goto_2e
    sget-object v0, Lmh;->a:Ljava/lang/String;

    .line 49
    :cond_30
    :goto_30
    if-nez v0, :cond_34

    .line 51
    :cond_32
    move v3, v2

    .line 52
    goto :goto_68

    .line 53
    :cond_34
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    .line 56
    move-result v4

    .line 57
    sparse-switch v4, :sswitch_data_be

    .line 60
    goto :goto_60

    .line 61
    :sswitch_3c
    const-string v4, ":leakcanary"

    .line 63
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 66
    move-result v4

    .line 67
    if-eqz v4, :cond_60

    .line 69
    goto :goto_68

    .line 70
    :sswitch_45
    const-string v4, ":train"

    .line 72
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 75
    move-result v4

    .line 76
    if-eqz v4, :cond_60

    .line 78
    goto :goto_68

    .line 79
    :sswitch_4e
    const-string v4, ":learning_bg"

    .line 81
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 84
    move-result v4

    .line 85
    if-eqz v4, :cond_60

    .line 87
    goto :goto_68

    .line 88
    :sswitch_57
    const-string v4, ":primes_lifeboat"

    .line 90
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 93
    move-result v4

    .line 94
    if-eqz v4, :cond_60

    .line 96
    goto :goto_68

    .line 97
    :cond_60
    :goto_60
    const-string v4, ":privileged_process"

    .line 99
    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 102
    move-result v0

    .line 103
    if-eqz v0, :cond_32

    .line 105
    :goto_68
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 108
    move-result-object v0

    .line 109
    sput-object v0, Lmh;->b:Ljava/lang/Boolean;

    .line 111
    :cond_6e
    sget-object v0, Lmh;->b:Ljava/lang/Boolean;

    .line 113
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 116
    move-result v0

    .line 117
    if-eqz v0, :cond_7a

    .line 119
    invoke-super {p0}, Lcmb;->onCreate()V

    .line 122
    return-void

    .line 123
    :cond_7a
    invoke-super {p0}, Lcmb;->onCreate()V

    .line 126
    iget-object v0, p0, Lcom/google/android/pixel/setupwizard/PixelSetupWizardApplication;->a:Lcdy;

    .line 128
    iget-boolean v3, v0, Lcdy;->a:Z

    .line 130
    if-eqz v3, :cond_86

    .line 132
    invoke-static {}, Lcei;->b()V

    .line 135
    :cond_86
    iget-object v3, v0, Lcdy;->b:Ljava/util/Map;

    .line 137
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 140
    invoke-static {}, Lcdw;->values()[Lcdw;

    .line 143
    move-result-object v3

    .line 144
    array-length v4, v3

    .line 145
    :goto_90
    if-ge v2, v4, :cond_a4

    .line 147
    aget-object v5, v3, v2

    .line 149
    iget-object v6, v0, Lcdy;->b:Ljava/util/Map;

    .line 151
    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    move-result-object v5

    .line 155
    check-cast v5, Lcdx;

    .line 157
    if-eqz v5, :cond_a1

    .line 159
    invoke-interface {v5}, Lcdx;->a()V

    .line 162
    :cond_a1
    add-int/lit8 v2, v2, 0x1

    .line 164
    goto :goto_90

    .line 165
    :cond_a4
    iput-object v1, v0, Lcdy;->b:Ljava/util/Map;

    .line 167
    sget-object v0, Lbct;->a:Ljava/lang/Object;

    .line 169
    monitor-enter v0

    .line 170
    :try_start_a9
    sget-object v1, Lbct;->d:Lbex;

    .line 172
    if-nez v1, :cond_b8

    .line 174
    new-instance v1, Lbex;

    .line 176
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 179
    move-result-object p0

    .line 180
    invoke-direct {v1, p0}, Lbex;-><init>(Ljava/lang/Object;)V

    .line 183
    sput-object v1, Lbct;->d:Lbex;

    .line 185
    :cond_b8
    monitor-exit v0

    .line 186
    return-void

    .line 187
    :catchall_ba
    move-exception p0

    .line 188
    monitor-exit v0
    :try_end_bc
    .catchall {:try_start_a9 .. :try_end_bc} :catchall_ba

    .line 189
    throw p0

    .line 190
    nop

    .line 191
    :sswitch_data_be
    .sparse-switch
        -0x2bf9cf33 -> :sswitch_57
        -0x2bbec774 -> :sswitch_4e
        0x6991060e -> :sswitch_45
        0x70d2f175 -> :sswitch_3c
    .end sparse-switch
.end method
