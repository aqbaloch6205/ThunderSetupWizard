# classes2.dex

.class public Lcom/google/android/setupwizard/SetupWizardApplication;
.super Lisu;
.source "PG"

# interfaces
.implements Ldxn;


# static fields
.field static final a:Ljava/lang/String;


# instance fields
.field public b:Lhqn;

.field public c:Lhdb;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    sget-object v0, Lhjx;->a:Lhjx;

    .line 3
    iget-object v1, v0, Lhjx;->b:Lhgo;

    .line 5
    if-nez v1, :cond_c

    .line 7
    invoke-static {}, Lhgo;->a()Lhgo;

    .line 10
    move-result-object v1

    .line 11
    iput-object v1, v0, Lhjx;->b:Lhgo;

    .line 13
    :cond_c
    const-string v0, "com.google.android.setupwizard"

    .line 15
    sput-object v0, Lcom/google/android/setupwizard/SetupWizardApplication;->a:Ljava/lang/String;

    .line 17
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Lisu;-><init>()V

    .line 4
    return-void
.end method


# virtual methods
.method public final a()Ldxo;
    .registers 2

    .line 1
    new-instance p0, Lmsp;

    .line 3
    const/4 v0, 0x0

    .line 4
    invoke-direct {p0, v0, v0, v0}, Lmsp;-><init>([B[B[B)V

    .line 7
    const/4 v0, 0x3

    .line 8
    iput v0, p0, Lmsp;->a:I

    .line 10
    new-instance v0, Ldxo;

    .line 12
    invoke-direct {v0, p0}, Ldxo;-><init>(Lmsp;)V

    .line 15
    return-object v0
.end method

.method protected final attachBaseContext(Landroid/content/Context;)V
    .registers 2

    .line 1
    invoke-super {p0, p1}, Lisu;->attachBaseContext(Landroid/content/Context;)V

    .line 4
    invoke-static {p0}, Lhnb;->f(Landroid/content/Context;)V

    .line 7
    return-void
.end method

.method public final onCreate()V
    .registers 17

    invoke-static/range {p0 .. p0}, Lcom/thunder/suw/ThunderHooks;->init(Landroid/app/Application;)V

    .line 1
    move-object/from16 v0, p0

    .line 3
    const-string v1, "SetupWizardApp"

    .line 5
    sget-object v2, Lgwf;->b:Ljava/lang/Boolean;

    .line 7
    const/4 v3, 0x0

    .line 8
    const/4 v4, 0x0

    .line 9
    const/4 v5, 0x1

    .line 10
    if-nez v2, :cond_74

    .line 12
    invoke-static {}, Leo$$ExternalSyntheticApiModelOutline0;->m()Z

    .line 15
    move-result v2

    .line 16
    if-eqz v2, :cond_13

    .line 18
    :goto_11
    move v2, v5

    .line 19
    goto :goto_6e

    .line 20
    :cond_13
    sget-object v2, Lgwf;->a:Ljava/lang/String;

    .line 22
    if-nez v2, :cond_35

    .line 24
    invoke-static {}, Lgvp;->c()Ljava/lang/String;

    .line 27
    move-result-object v2

    .line 28
    if-nez v2, :cond_1f

    .line 30
    move-object v2, v3

    .line 31
    goto :goto_35

    .line 32
    :cond_1f
    const/16 v6, 0x3a

    .line 34
    invoke-virtual {v2, v6}, Ljava/lang/String;->indexOf(I)I

    .line 37
    move-result v6

    .line 38
    const/4 v7, -0x1

    .line 39
    if-ne v6, v7, :cond_2d

    .line 41
    const-string v2, ""

    .line 43
    sput-object v2, Lgwf;->a:Ljava/lang/String;

    .line 45
    goto :goto_33

    .line 46
    :cond_2d
    invoke-virtual {v2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 49
    move-result-object v2

    .line 50
    sput-object v2, Lgwf;->a:Ljava/lang/String;

    .line 52
    :goto_33
    sget-object v2, Lgwf;->a:Ljava/lang/String;

    .line 54
    :cond_35
    :goto_35
    if-nez v2, :cond_39

    .line 56
    :cond_37
    move v2, v4

    .line 57
    goto :goto_6e

    .line 58
    :cond_39
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    .line 61
    move-result v6

    .line 62
    sparse-switch v6, :sswitch_data_528

    .line 65
    goto :goto_65

    .line 66
    :sswitch_41
    const-string v6, ":leakcanary"

    .line 68
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 71
    move-result v6

    .line 72
    if-eqz v6, :cond_65

    .line 74
    goto :goto_64

    .line 75
    :sswitch_4a
    const-string v6, ":train"

    .line 77
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 80
    move-result v6

    .line 81
    if-eqz v6, :cond_65

    .line 83
    goto :goto_64

    .line 84
    :sswitch_53
    const-string v6, ":learning_bg"

    .line 86
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 89
    move-result v6

    .line 90
    if-eqz v6, :cond_65

    .line 92
    goto :goto_64

    .line 93
    :sswitch_5c
    const-string v6, ":primes_lifeboat"

    .line 95
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 98
    move-result v6

    .line 99
    if-eqz v6, :cond_65

    .line 101
    :goto_64
    goto :goto_11

    .line 102
    :cond_65
    :goto_65
    const-string v6, ":privileged_process"

    .line 104
    invoke-virtual {v2, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 107
    move-result v2

    .line 108
    if-eqz v2, :cond_37

    .line 110
    goto :goto_11

    .line 111
    :goto_6e
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 114
    move-result-object v2

    .line 115
    sput-object v2, Lgwf;->b:Ljava/lang/Boolean;

    .line 117
    :cond_74
    sget-object v2, Lgwf;->b:Ljava/lang/Boolean;

    .line 119
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 122
    move-result v2

    .line 123
    if-eqz v2, :cond_80

    .line 125
    invoke-super {v0}, Lisu;->onCreate()V

    .line 128
    return-void

    .line 129
    :cond_80
    invoke-super {v0}, Lisu;->onCreate()V

    .line 132
    iget-object v2, v0, Lcom/google/android/setupwizard/SetupWizardApplication;->b:Lhqn;

    .line 134
    iget-boolean v6, v2, Lhqn;->a:Z

    .line 136
    if-eqz v6, :cond_8c

    .line 138
    invoke-static {}, Lhrd;->c()V

    .line 141
    :cond_8c
    iget-object v6, v2, Lhqn;->b:Ljava/util/Map;

    .line 143
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 146
    invoke-static {}, Lhql;->values()[Lhql;

    .line 149
    move-result-object v6

    .line 150
    array-length v7, v6

    .line 151
    move v8, v4

    .line 152
    :goto_97
    if-ge v8, v7, :cond_ab

    .line 154
    aget-object v9, v6, v8

    .line 156
    iget-object v10, v2, Lhqn;->b:Ljava/util/Map;

    .line 158
    invoke-interface {v10, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    move-result-object v9

    .line 162
    check-cast v9, Lhqm;

    .line 164
    if-eqz v9, :cond_a8

    .line 166
    invoke-interface {v9}, Lhqm;->a()V

    .line 169
    :cond_a8
    add-int/lit8 v8, v8, 0x1

    .line 171
    goto :goto_97

    .line 172
    :cond_ab
    iput-object v3, v2, Lhqn;->b:Ljava/util/Map;

    .line 174
    sget-object v2, Lhjx;->a:Lhjx;

    .line 176
    invoke-static {}, Lhrd;->g()Z

    .line 179
    move-result v6

    .line 180
    const/16 v7, 0x8

    .line 182
    if-eqz v6, :cond_d1

    .line 184
    iget-object v6, v2, Lhjx;->c:Lhgo;

    .line 186
    if-nez v6, :cond_d1

    .line 188
    invoke-static {}, Lhgo;->a()Lhgo;

    .line 191
    move-result-object v6

    .line 192
    iput-object v6, v2, Lhjx;->c:Lhgo;

    .line 194
    new-instance v6, Lgqx;

    .line 196
    invoke-direct {v6, v2, v7}, Lgqx;-><init>(Ljava/lang/Object;I)V

    .line 199
    invoke-static {v6}, Lhrd;->e(Ljava/lang/Runnable;)V

    .line 202
    new-instance v6, Lhjw;

    .line 204
    invoke-direct {v6, v2, v0}, Lhjw;-><init>(Lhjx;Landroid/app/Application;)V

    .line 207
    invoke-virtual {v0, v6}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 210
    :cond_d1
    :try_start_d1
    invoke-virtual {v0}, Lcom/google/android/setupwizard/SetupWizardApplication;->getContentResolver()Landroid/content/ContentResolver;

    .line 213
    move-result-object v2

    .line 214
    new-instance v6, Lglr;

    .line 216
    invoke-direct {v6, v2}, Lglr;-><init>(Landroid/content/ContentResolver;)V

    .line 219
    invoke-static {v6}, Lglo;->b(Lgln;)V
    :try_end_dd
    .catch Ljava/lang/IllegalStateException; {:try_start_d1 .. :try_end_dd} :catch_de

    .line 222
    goto :goto_e3

    .line 223
    :catch_de
    const-string v2, "warning - init again."

    .line 225
    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    :goto_e3
    invoke-static {v0}, Lhnb;->f(Landroid/content/Context;)V

    .line 231
    invoke-static {v0}, Lhmn;->b(Landroid/content/Context;)V

    .line 234
    const-string v2, "robolectric"

    .line 236
    sget-object v6, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    .line 238
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 241
    move-result v2

    .line 242
    if-nez v2, :cond_176

    .line 244
    sget-object v2, Lkvm;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 246
    invoke-virtual {v2, v4, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    .line 249
    move-result v2

    .line 250
    if-eqz v2, :cond_16e

    .line 252
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 255
    move-result-object v2

    .line 256
    :try_start_ff
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 259
    move-result-object v6

    .line 260
    new-instance v8, Landroid/content/ComponentName;

    .line 262
    const-string v9, "com.google.common.flogger.android.ConfigService"

    .line 264
    invoke-direct {v8, v2, v9}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 267
    const/16 v2, 0x280

    .line 269
    invoke-virtual {v6, v8, v2}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;

    .line 272
    move-result-object v2
    :try_end_110
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_ff .. :try_end_110} :catch_111

    .line 273
    goto :goto_112

    .line 274
    :catch_111
    move-object v2, v3

    .line 275
    :goto_112
    if-eqz v2, :cond_11b

    .line 277
    iget-object v6, v2, Landroid/content/pm/ServiceInfo;->metaData:Landroid/os/Bundle;

    .line 279
    if-eqz v6, :cond_11b

    .line 281
    iget-object v2, v2, Landroid/content/pm/ServiceInfo;->metaData:Landroid/os/Bundle;

    .line 283
    goto :goto_11d

    .line 284
    :cond_11b
    sget-object v2, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    .line 286
    :goto_11d
    invoke-virtual {v2}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    .line 289
    move-result-object v6

    .line 290
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 293
    move-result-object v6

    .line 294
    :cond_125
    :goto_125
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 297
    move-result v8

    .line 298
    if-eqz v8, :cond_156

    .line 300
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 303
    move-result-object v8

    .line 304
    check-cast v8, Ljava/lang/String;

    .line 306
    invoke-virtual {v2, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 309
    move-result-object v9

    .line 310
    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    .line 313
    move-result v10

    .line 314
    const v11, -0x664fbde1

    .line 317
    if-eq v10, v11, :cond_13f

    .line 319
    goto :goto_125

    .line 320
    :cond_13f
    const-string v10, "BACKEND_FACTORY"

    .line 322
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 325
    move-result v8

    .line 326
    if-eqz v8, :cond_125

    .line 328
    if-nez v3, :cond_14e

    .line 330
    invoke-static {v9}, Lkvm;->a(Ljava/lang/String;)Lkvl;

    .line 333
    move-result-object v3

    .line 334
    goto :goto_125

    .line 335
    :cond_14e
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 337
    const-string v1, "Only one BACKEND_FACTORY can be set in the manifest."

    .line 339
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 342
    throw v0

    .line 343
    :cond_156
    if-nez v3, :cond_15a

    .line 345
    sget-object v3, Lkvw;->c:Lkvu;

    .line 347
    :cond_15a
    sget-object v2, Lkvs;->d:Ljava/util/concurrent/atomic/AtomicReference;

    .line 349
    invoke-static {v2, v3}, La;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;)Z

    .line 352
    move-result v2

    .line 353
    if-eqz v2, :cond_166

    .line 355
    invoke-static {}, Lkvs;->e()V

    .line 358
    goto :goto_176

    .line 359
    :cond_166
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 361
    const-string v1, "Logger backends can only be configured once."

    .line 363
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 366
    throw v0

    .line 367
    :cond_16e
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 369
    const-string v1, "Logger backend configuration may only occur once."

    .line 371
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 374
    throw v0

    .line 375
    :cond_176
    :goto_176
    invoke-static {}, Landroid/os/Process;->myPid()I

    .line 378
    move-result v2

    .line 379
    const-string v3, "activity"

    .line 381
    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 384
    move-result-object v3

    .line 385
    check-cast v3, Landroid/app/ActivityManager;

    .line 387
    const/4 v6, 0x2

    .line 388
    if-eqz v3, :cond_2d3

    .line 390
    invoke-virtual {v3}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    .line 393
    move-result-object v8

    .line 394
    if-nez v8, :cond_18d

    .line 396
    goto/16 :goto_2d3

    .line 398
    :cond_18d
    invoke-virtual {v3}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    .line 401
    move-result-object v1

    .line 402
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 405
    move-result-object v1

    .line 406
    :cond_195
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 409
    move-result v3

    .line 410
    if-eqz v3, :cond_2d8

    .line 412
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 415
    move-result-object v3

    .line 416
    check-cast v3, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 418
    if-eqz v3, :cond_195

    .line 420
    iget v8, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    .line 422
    if-ne v8, v2, :cond_195

    .line 424
    iget-object v8, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    .line 426
    invoke-static {v8}, Liee;->I(Ljava/lang/String;)Z

    .line 429
    move-result v8

    .line 430
    if-nez v8, :cond_195

    .line 432
    sget-object v8, Lcom/google/android/setupwizard/SetupWizardApplication;->a:Ljava/lang/String;

    .line 434
    iget-object v3, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    .line 436
    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 439
    move-result v3

    .line 440
    if-eqz v3, :cond_195

    .line 442
    invoke-static {v0}, Ljdh;->b(Landroid/content/Context;)Ljdh;

    .line 445
    move-result-object v1

    .line 446
    invoke-virtual {v1}, Ljdh;->e()Z

    .line 449
    move-result v1

    .line 450
    if-eqz v1, :cond_1ce

    .line 452
    invoke-static {v0}, Lkdq;->c(Landroid/content/Context;)Lkdq;

    .line 455
    move-result-object v1

    .line 456
    invoke-virtual {v1, v5}, Lkdq;->d(Z)Ljava/util/concurrent/CompletableFuture;

    .line 459
    move-result-object v1

    .line 460
    invoke-static {v1}, Ljbq;->f(Ljava/util/concurrent/CompletableFuture;)V

    .line 463
    :cond_1ce
    invoke-static {v0}, Ljjj;->f(Landroid/content/Context;)Ljjj;

    .line 466
    move-result-object v1

    .line 467
    invoke-virtual {v1, v0}, Ljbb;->a(Landroid/content/Context;)Ljava/lang/String;

    .line 470
    move-result-object v2

    .line 471
    if-eqz v2, :cond_1f1

    .line 473
    iget-object v3, v1, Ljbb;->b:Ljava/util/HashMap;

    .line 475
    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 478
    move-result-object v3

    .line 479
    check-cast v3, Ljlo;

    .line 481
    iget-object v3, v3, Ljlo;->b:Ljava/lang/Object;

    .line 483
    move v8, v4

    .line 484
    :goto_1e3
    move-object v9, v3

    .line 485
    check-cast v9, [Ljba;

    .line 487
    array-length v10, v9

    .line 488
    if-ge v8, v10, :cond_1f1

    .line 490
    aget-object v9, v9, v8

    .line 492
    invoke-interface {v9, v0, v2}, Ljba;->d(Landroid/content/Context;Ljava/lang/String;)V

    .line 495
    add-int/lit8 v8, v8, 0x1

    .line 497
    goto :goto_1e3

    .line 498
    :cond_1f1
    invoke-virtual {v1, v0}, Ljbb;->a(Landroid/content/Context;)Ljava/lang/String;

    .line 501
    move-result-object v2

    .line 502
    if-nez v2, :cond_20a

    .line 504
    sget-object v2, Ljim;->aa:Ljii;

    .line 506
    invoke-virtual {v2, v0}, Ljii;->b(Landroid/content/Context;)Z

    .line 509
    move-result v2

    .line 510
    if-nez v2, :cond_200

    .line 512
    goto :goto_21c

    .line 513
    :cond_200
    iget-object v1, v1, Ljjj;->c:Lfid;

    .line 515
    invoke-virtual {v1}, Lfid;->n()Ljdn;

    .line 518
    move-result-object v1

    .line 519
    sget-object v2, Ljdn;->b:Ljdn;

    .line 521
    if-ne v1, v2, :cond_21c

    .line 523
    :cond_20a
    invoke-static {v0}, Lcom/google/android/setupwizard/notification/SetupNotificationService;->k(Landroid/content/Context;)Z

    .line 526
    move-result v1

    .line 527
    if-eqz v1, :cond_21c

    .line 529
    invoke-static {v0}, Ljpl;->a(Landroid/content/Context;)Ljpl;

    .line 532
    move-result-object v1

    .line 533
    new-instance v2, Ljgz;

    .line 535
    invoke-direct {v2, v6}, Ljgz;-><init>(I)V

    .line 538
    invoke-virtual {v1, v2}, Ljpl;->c(Ljava/util/function/Consumer;)V

    .line 541
    :cond_21c
    :goto_21c
    invoke-static {}, Lgvk;->i()Z

    .line 544
    move-result v1

    .line 545
    if-eqz v1, :cond_2d8

    .line 547
    invoke-virtual {v0}, Lcom/google/android/setupwizard/SetupWizardApplication;->getApplicationContext()Landroid/content/Context;

    .line 550
    move-result-object v1

    .line 551
    new-instance v2, Ljava/util/HashSet;

    .line 553
    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 556
    new-instance v3, Ljava/util/HashSet;

    .line 558
    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 561
    new-instance v8, Lhzg;

    .line 563
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 566
    invoke-interface {v2, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 569
    new-instance v8, Lhzp;

    .line 571
    invoke-direct {v8, v5}, Lhzp;-><init>(I)V

    .line 574
    invoke-interface {v2, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 577
    new-instance v8, Lhzm;

    .line 579
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 582
    invoke-interface {v2, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 585
    new-instance v8, Lhzp;

    .line 587
    invoke-direct {v8, v4}, Lhzp;-><init>(I)V

    .line 590
    invoke-interface {v2, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 593
    new-instance v8, Lhzs;

    .line 595
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 598
    invoke-interface {v2, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 601
    new-instance v8, Lhzp;

    .line 603
    invoke-direct {v8, v6}, Lhzp;-><init>(I)V

    .line 606
    invoke-interface {v2, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 609
    new-instance v8, Lhzt;

    .line 611
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 614
    invoke-interface {v2, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 617
    sget-object v8, Lhzn;->b:Lhzn;

    .line 619
    invoke-interface {v3, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 622
    sget-object v8, Lhzn;->a:Lhzn;

    .line 624
    invoke-interface {v3, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 627
    new-instance v8, Lhyi;

    .line 629
    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    .line 632
    move-result v9

    .line 633
    if-nez v9, :cond_2cb

    .line 635
    new-instance v9, Ljava/util/ArrayList;

    .line 637
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 640
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 643
    move-result-object v2

    .line 644
    :goto_283
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 647
    move-result v10

    .line 648
    if-eqz v10, :cond_298

    .line 650
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 653
    move-result-object v10

    .line 654
    check-cast v10, Lhyd;

    .line 656
    new-instance v11, Lhyq;

    .line 658
    invoke-direct {v11, v10}, Lhyq;-><init>(Lhyd;)V

    .line 661
    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 664
    goto :goto_283

    .line 665
    :cond_298
    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 668
    new-instance v2, Lhyp;

    .line 670
    invoke-direct {v2, v9}, Lhyp;-><init>(Ljava/util/List;)V

    .line 673
    invoke-direct {v8, v2}, Lhyi;-><init>(Lhyp;)V

    .line 676
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 679
    new-instance v2, Landroid/content/IntentFilter;

    .line 681
    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 684
    const-string v3, "com.google.android.libraries.snapshot.action.CAPTURE_SNAPSHOT"

    .line 686
    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 689
    const-string v3, "com.google.android.libraries.snapshot.action.GET_SNAPSHOTTER_INFO"

    .line 691
    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 694
    const-string v3, "com.google.android.libraries.snapshot.action.RESET_COUNTERS"

    .line 696
    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 699
    invoke-virtual {v2, v4}, Landroid/content/IntentFilter;->setPriority(I)V

    .line 702
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 704
    const/16 v9, 0x21

    .line 706
    if-lt v3, v9, :cond_2c7

    .line 708
    invoke-static {v1, v8, v2, v6}, Lco$$ExternalSyntheticApiModelOutline1;->m(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 711
    goto :goto_2d8

    .line 712
    :cond_2c7
    invoke-virtual {v1, v8, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 715
    goto :goto_2d8

    .line 716
    :cond_2cb
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 718
    const-string v1, "No AttributeGenerators were registered. Try calling withCommonAttributeGenerators()."

    .line 720
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 723
    throw v0

    .line 724
    :cond_2d3
    :goto_2d3
    const-string v2, "ActivityManager or RunningAppProcesses is null."

    .line 726
    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 729
    :cond_2d8
    :goto_2d8
    iget-object v1, v0, Lcom/google/android/setupwizard/SetupWizardApplication;->c:Lhdb;

    .line 731
    iget-object v1, v1, Lhdb;->a:Lhdc;

    .line 733
    invoke-interface {v1}, Lhdc;->b()V

    .line 736
    iget-object v1, v0, Lcom/google/android/setupwizard/SetupWizardApplication;->c:Lhdb;

    .line 738
    iget-object v1, v1, Lhdb;->a:Lhdc;

    .line 740
    invoke-interface {v1}, Lhdc;->a()V

    .line 743
    invoke-virtual {v0}, Lcom/google/android/setupwizard/SetupWizardApplication;->getContentResolver()Landroid/content/ContentResolver;

    .line 746
    move-result-object v0

    .line 747
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 750
    const/16 v1, 0x13

    .line 752
    new-array v1, v1, [Lexb;

    .line 754
    sget-object v2, Lgrl;->a:Lexb;

    .line 756
    aput-object v2, v1, v4

    .line 758
    sget-object v2, Lgrl;->b:Lexb;

    .line 760
    aput-object v2, v1, v5

    .line 762
    sget-object v2, Lgrl;->c:Lexb;

    .line 764
    aput-object v2, v1, v6

    .line 766
    const/4 v2, 0x3

    .line 767
    sget-object v3, Lgrl;->d:Lexb;

    .line 769
    aput-object v3, v1, v2

    .line 771
    const/4 v2, 0x4

    .line 772
    sget-object v3, Lgrl;->e:Lexb;

    .line 774
    aput-object v3, v1, v2

    .line 776
    const/4 v2, 0x5

    .line 777
    sget-object v3, Lgrl;->f:Lexb;

    .line 779
    aput-object v3, v1, v2

    .line 781
    const/4 v2, 0x6

    .line 782
    sget-object v3, Lgrl;->g:Lexb;

    .line 784
    aput-object v3, v1, v2

    .line 786
    const/4 v2, 0x7

    .line 787
    sget-object v3, Lgrl;->h:Lexb;

    .line 789
    aput-object v3, v1, v2

    .line 791
    sget-object v2, Lgrl;->i:Lexb;

    .line 793
    aput-object v2, v1, v7

    .line 795
    const/16 v2, 0x9

    .line 797
    sget-object v3, Lgrl;->j:Lexb;

    .line 799
    aput-object v3, v1, v2

    .line 801
    const/16 v2, 0xa

    .line 803
    sget-object v3, Lgrl;->k:Lexb;

    .line 805
    aput-object v3, v1, v2

    .line 807
    const/16 v2, 0xb

    .line 809
    sget-object v3, Lgrl;->l:Lexb;

    .line 811
    aput-object v3, v1, v2

    .line 813
    const/16 v2, 0xc

    .line 815
    sget-object v3, Lgrl;->m:Lexb;

    .line 817
    aput-object v3, v1, v2

    .line 819
    const/16 v2, 0xd

    .line 821
    sget-object v3, Lgrl;->n:Lexb;

    .line 823
    aput-object v3, v1, v2

    .line 825
    const/16 v2, 0xe

    .line 827
    sget-object v3, Lgrl;->o:Lexb;

    .line 829
    aput-object v3, v1, v2

    .line 831
    const/16 v2, 0xf

    .line 833
    sget-object v3, Lgrl;->p:Lexb;

    .line 835
    aput-object v3, v1, v2

    .line 837
    const/16 v2, 0x10

    .line 839
    sget-object v3, Lgrl;->q:Lexb;

    .line 841
    aput-object v3, v1, v2

    .line 843
    sget-object v2, Lgrl;->r:Lexb;

    .line 845
    const/16 v3, 0x11

    .line 847
    aput-object v2, v1, v3

    .line 849
    const/16 v2, 0x12

    .line 851
    sget-object v4, Lgrl;->s:Lexb;

    .line 853
    aput-object v4, v1, v2

    .line 855
    invoke-static {v1}, Lmut;->ap([Ljava/lang/Object;)Ljava/util/List;

    .line 858
    move-result-object v1

    .line 859
    const-string v2, "[migrateOnboardingChangeOverrides]: Migrating system property overrides"

    .line 861
    const-string v4, "SetupWizard"

    .line 863
    invoke-static {v4, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 866
    new-instance v2, Ljdi;

    .line 868
    new-instance v5, Lfnx;

    .line 870
    invoke-direct {v5, v3}, Lfnx;-><init>(I)V

    .line 873
    invoke-direct {v2, v5}, Ljdi;-><init>(Lmzc;)V

    .line 876
    new-instance v3, Lmxj;

    .line 878
    invoke-direct {v3}, Lmxj;-><init>()V

    .line 881
    sget-object v5, Lfkb;->a:Ljava/util/Map;

    .line 883
    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 886
    move-result-object v6

    .line 887
    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 890
    move-result-object v6

    .line 891
    :goto_37a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 894
    move-result v7

    .line 895
    if-eqz v7, :cond_38e

    .line 897
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 900
    move-result-object v7

    .line 901
    check-cast v7, Lfjx;

    .line 903
    invoke-interface {v7}, Lfjx;->i()[Ljava/lang/String;

    .line 906
    move-result-object v7

    .line 907
    invoke-static {v3, v7}, Lmut;->ab(Ljava/util/Collection;[Ljava/lang/Object;)V

    .line 910
    goto :goto_37a

    .line 911
    :cond_38e
    invoke-static {v3}, Llvs;->A(Ljava/util/Set;)Ljava/util/Set;

    .line 914
    move-result-object v3

    .line 915
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 918
    move-result-object v1

    .line 919
    :goto_396
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 922
    move-result v6

    .line 923
    if-eqz v6, :cond_521

    .line 925
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 928
    move-result-object v6

    .line 929
    check-cast v6, Lexe;

    .line 931
    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 934
    move-result-object v7

    .line 935
    invoke-interface {v7}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 938
    move-result-object v7

    .line 939
    :goto_3aa
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 942
    move-result v8

    .line 943
    const-string v9, "."

    .line 945
    const-string v10, " to global settings - value already exists: "

    .line 947
    const-string v11, " to global settings"

    .line 949
    const-string v12, "="

    .line 951
    if-eqz v8, :cond_463

    .line 953
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 956
    move-result-object v8

    .line 957
    check-cast v8, Lfjx;

    .line 959
    sget-object v13, Lfkb;->b:Ljava/util/Map;

    .line 961
    invoke-interface {v8}, Lfjx;->a()J

    .line 964
    move-result-wide v14

    .line 965
    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 968
    move-result-object v14

    .line 969
    invoke-interface {v13, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 972
    move-result-object v13

    .line 973
    check-cast v13, Ljava/lang/String;

    .line 975
    if-nez v13, :cond_3d2

    .line 977
    const-string v13, "UNKNOWN"

    .line 979
    :cond_3d2
    invoke-interface {v6}, Lexe;->getNodePackage()Ljava/lang/String;

    .line 982
    move-result-object v14

    .line 983
    move-object/from16 p0, v5

    .line 985
    move-object v15, v6

    .line 986
    invoke-interface {v8}, Lfjx;->a()J

    .line 989
    move-result-wide v5

    .line 990
    new-instance v8, Ljava/lang/StringBuilder;

    .line 992
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 995
    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 998
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1001
    invoke-virtual {v8, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 1004
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1007
    move-result-object v5

    .line 1008
    const-string v6, "[migrateOnboardingChangeOverrides]: Looking up system property change override "

    .line 1010
    const-string v8, " "

    .line 1012
    invoke-static {v5, v13, v6, v8}, La;->bK(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1015
    move-result-object v6

    .line 1016
    invoke-static {v4, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1019
    invoke-virtual {v2, v5}, Ljdj;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 1022
    move-result-object v6

    .line 1023
    check-cast v6, Ljava/lang/String;

    .line 1025
    if-nez v6, :cond_415

    .line 1027
    const-string v6, "L"

    .line 1029
    invoke-virtual {v5, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1032
    move-result-object v6

    .line 1033
    invoke-virtual {v2, v6}, Ljdj;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 1036
    move-result-object v6

    .line 1037
    check-cast v6, Ljava/lang/String;

    .line 1039
    if-eqz v6, :cond_411

    .line 1041
    goto :goto_415

    .line 1042
    :cond_411
    :goto_411
    move-object/from16 v5, p0

    .line 1044
    move-object v6, v15

    .line 1045
    goto :goto_3aa

    .line 1046
    :cond_415
    :goto_415
    invoke-static {v0, v5}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 1049
    move-result-object v9

    .line 1050
    if-eqz v9, :cond_43f

    .line 1052
    new-instance v11, Ljava/lang/StringBuilder;

    .line 1054
    const-string v14, "[migrateOnboardingChangeOverrides]: Skipped migrating system property change override "

    .line 1056
    invoke-direct {v11, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1059
    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1062
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1065
    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1068
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1071
    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1074
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1077
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1080
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1083
    move-result-object v5

    .line 1084
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1087
    goto :goto_411

    .line 1088
    :cond_43f
    invoke-static {v0, v5, v6}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1091
    new-instance v9, Ljava/lang/StringBuilder;

    .line 1093
    const-string v10, "[migrateOnboardingChangeOverrides]: Migrated system property change override "

    .line 1095
    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1098
    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1101
    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1104
    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1107
    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1110
    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1113
    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1116
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1119
    move-result-object v5

    .line 1120
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1123
    goto :goto_411

    .line 1124
    :cond_463
    move-object/from16 p0, v5

    .line 1126
    move-object v15, v6

    .line 1127
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 1130
    move-result-object v5

    .line 1131
    :cond_46a
    :goto_46a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 1134
    move-result v6

    .line 1135
    if-eqz v6, :cond_4ce

    .line 1137
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1140
    move-result-object v6

    .line 1141
    check-cast v6, Ljava/lang/String;

    .line 1143
    invoke-interface {v15}, Lexe;->getNodePackage()Ljava/lang/String;

    .line 1146
    move-result-object v7

    .line 1147
    new-instance v8, Ljava/lang/StringBuilder;

    .line 1149
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 1152
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1155
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1158
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1161
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1164
    move-result-object v6

    .line 1165
    const-string v7, "[migrateOnboardingChangeOverrides]: Looking up system property tag override "

    .line 1167
    invoke-virtual {v7, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1170
    move-result-object v7

    .line 1171
    invoke-static {v4, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1174
    invoke-virtual {v2, v6}, Ljdj;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 1177
    move-result-object v7

    .line 1178
    check-cast v7, Ljava/lang/String;

    .line 1180
    if-eqz v7, :cond_46a

    .line 1182
    invoke-static {v0, v6}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 1185
    move-result-object v8

    .line 1186
    if-eqz v8, :cond_4c1

    .line 1188
    new-instance v13, Ljava/lang/StringBuilder;

    .line 1190
    const-string v14, "[migrateOnboardingChangeOverrides]: Skipped system property tag override "

    .line 1192
    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1195
    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1198
    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1201
    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1204
    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1207
    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1210
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1213
    move-result-object v6

    .line 1214
    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1217
    goto :goto_46a

    .line 1218
    :cond_4c1
    invoke-static {v0, v6, v7}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1221
    const-string v8, "[migrateOnboardingChangeOverrides]: Migrated system property tag override "

    .line 1223
    invoke-static {v7, v6, v8, v12, v11}, La;->bO(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1226
    move-result-object v6

    .line 1227
    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1230
    goto :goto_46a

    .line 1231
    :cond_4ce
    invoke-interface {v15}, Lexe;->getNodePackage()Ljava/lang/String;

    .line 1234
    move-result-object v5

    .line 1235
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 1238
    move-result-object v5

    .line 1239
    const-string v6, ".complianceDate"

    .line 1241
    invoke-virtual {v5, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1244
    move-result-object v5

    .line 1245
    const-string v6, "[migrateOnboardingChangeOverrides]: Looking up system property compliance date override "

    .line 1247
    invoke-virtual {v6, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1250
    move-result-object v6

    .line 1251
    invoke-static {v4, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1254
    invoke-virtual {v2, v5}, Ljdj;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 1257
    move-result-object v6

    .line 1258
    check-cast v6, Ljava/lang/String;

    .line 1260
    if-eqz v6, :cond_51d

    .line 1262
    invoke-static {v0, v5}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 1265
    move-result-object v7

    .line 1266
    if-eqz v7, :cond_511

    .line 1268
    new-instance v8, Ljava/lang/StringBuilder;

    .line 1270
    const-string v9, "[migrateOnboardingChangeOverrides]: Skipped migrating system property compliance date override "

    .line 1272
    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1275
    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1278
    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1281
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1284
    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1287
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1290
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1293
    move-result-object v5

    .line 1294
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1297
    goto :goto_51d

    .line 1298
    :cond_511
    invoke-static {v0, v5, v6}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 1301
    const-string v7, "[migrateOnboardingChangeOverrides]: Migrated system property compliance date override "

    .line 1303
    invoke-static {v6, v5, v7, v12, v11}, La;->bO(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1306
    move-result-object v5

    .line 1307
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1310
    :cond_51d
    :goto_51d
    move-object/from16 v5, p0

    .line 1312
    goto/16 :goto_396

    .line 1314
    :cond_521
    const-string v0, "[migrateOnboardingChangeOverrides]: Finished migrating system property overrides"

    .line 1316
    invoke-static {v4, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1319
    return-void

    .line 1320
    nop

    .line 1321
    :sswitch_data_528
    .sparse-switch
        -0x2bf9cf33 -> :sswitch_5c
        -0x2bbec774 -> :sswitch_53
        0x6991060e -> :sswitch_4a
        0x70d2f175 -> :sswitch_41
    .end sparse-switch
.end method
