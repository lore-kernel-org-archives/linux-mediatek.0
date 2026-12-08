Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18F6606A334
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 12:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Luuu6A1P;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=cxW0bNFl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:Cc:Date:Message-Id:
	Subject:Mime-Version:Content-Transfer-Encoding:Content-Type:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4eB3or8b46SSDSVqpM6l5RptBzzQkNvXoTGq2UT47Mk=; b=Luuu6A1Pak6T9jelJAtXbFkflS
	AJO9zgMlrJ+ofLMqSPdt/Vq1Je9iZDe+TI03EOURoNDSiojxs3RmOyde80A0Y5DR8nZdPRlDc8yQI
	lUpDStcP31/lU2GaDsarjQmHyXmtOiaw7ccULhDle/zfwKz1URlBDX197W7PzIXb3RE87ndkYFo6M
	6eurtY9PJ/8HE091Xz20eYf1HK34OuqL2MDAwW0HTZFVkmPZ6CpRXQuKFKkJ/1t7v8GT07Mj3FEqh
	RJmqRcbYFkny5Jn8tqJM2jUY6eMPd2AupVueoFfQHUoBWKUSSnWqvuj9O07KMw6oBbdrTlZVCKmv8
	qCOhagtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauJw-00000008xMA-2dwA;
	Tue, 08 Dec 2026 12:29:24 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xauJp-00000008xIH-3WPu;
	Tue, 08 Dec 2026 12:29:23 +0000
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702a07a31;
	Tue, 8 Dec 2026 20:29:13 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] media: mediatek: jpeg: set drvdata before
 video_register_device()
Message-Id: <EDB16F7B-DEBB-4AD1-B960-F93E369B4388@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:29:03 +0800
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Bin Liu <bin.liu@mediatek.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 linux-media@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa255a1256003a1kunm75e8e7f7164c6c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZH01JVk0fSR9ISUhKTEpOQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=cxW0bNFlUVTKrHk9iUlPMcI5PzJPz7nYTBUOBZq2drc2zquDnUGGvDPO77W9701COoU8NxZAHGZ3WDUIzWE8qFfgUkabrh+sthrHIunsylfSKq46zpEszYv9m+koK5uBVG3w2tw7ovC+hc671JbmNBQ2gst1bWzj7Jrt3RWflnQ=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=4eB3or8b46SSDSVqpM6l5RptBzzQkNvXoTGq2UT47Mk=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_042918_159085_5062CFCB 
X-CRM114-Status: GOOD (  15.00  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_jpeg_probe() registers the video device before it stores the driver
data: video_register_device() is at
drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c:1374 and
video_set_drvdata() at :1380 (master 292ac9b693fa).

Once video_register_device() has returned, the new /dev/videoN node can
be opened and mtk_jpeg_open() runs with video_drvdata(file) still NULL
(:1149).  It allocates the per-open context (:1154) and then calls
mutex_lock_interruptible(&jpeg->lock) (:1158); struct mutex lock is the
first member of struct mtk_jpeg_dev
(drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.h:217), so with jpeg
NULL the mutex pointer itself is NULL and __mutex_lock() faults while
reading the mutex.

Trace from a v7.3 KASAN test kernel with an unmodified mtk_jpeg module
built from the same source.  The open() came from a second CPU while the
probe thread was held for 3 s right after __video_register_device() by a
kretprobe test module:

 BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
 Read of size 8 at addr 0000000000000058 by task cat/92
 CPU: 1 UID: 0 PID: 92 Comm: cat Tainted: G           O        7.3.0 #1 =
PREEMPT(lazy)
 Call Trace:
  <TASK>
  __mutex_lock+0x109/0x1500
  mtk_jpeg_open+0x78/0x5e0 [mtk_jpeg]
  v4l2_open+0x11a/0x250
  chrdev_open+0x159/0x370
  do_dentry_open+0x253/0x850
  vfs_open+0x5a/0x1b0
  path_openat+0x96d/0xe40
  do_file_open+0x17c/0x2a0
  do_sys_openat2+0xbe/0x160
  __x64_sys_openat+0xd0/0x140
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000058
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0x58 is where the lock->magic !=3D lock check in __mutex_lock() reads =
the
mutex (kernel/locking/mutex.c:625 of the test kernel).  Without the
mutex debug options that check compiles out and the same call faults on
the first read of the mutex, lock->owner at offset 0 in the trylock path
(:111); either way the opening task is killed by the Oops.

Store the driver data before the video device is registered, so that an
open() always finds a set up mtk_jpeg_dev.  video_set_drvdata() only
needs jpeg and jpeg->vdev, both set up earlier in the probe, so moving
it above video_register_device() changes nothing else.  If the
registration fails, the error path at
drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c:1390 releases the
vdev together with the driver data, so no additional teardown is needed.

Fixes: b2f0d2724ba4 ("[media] vcodec: mediatek: Add Mediatek JPEG =
Decoder Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/platform/mediate...g/mtk_jpeg_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
mtk_jpeg module built from an unmodified v7.3 source: an open() of
/dev/video0 from a second CPU while the probe thread was held for 3 s
right after __video_register_device() by a kretprobe test module
produced the report above in 3/3 runs.  With this patch applied the same
test gave no KASAN report or Oops in 1/1 run, and the device registered
normally once the probe continued.  checkpatch --strict is clean.  The
probe order is the same on master 292ac9b693fa, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c =
b/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
index d147ec483081..b37ade38e66a 100644
--- a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
+++ b/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
@@ -1371,13 +1371,14 @@ static int mtk_jpeg_probe(struct platform_device
 	jpeg->vdev->device_caps =3D V4L2_CAP_STREAMING |
 				  V4L2_CAP_VIDEO_M2M_MPLANE;
=20
+	video_set_drvdata(jpeg->vdev, jpeg);
+
 	ret =3D video_register_device(jpeg->vdev, VFL_TYPE_VIDEO, -1);
 	if (ret) {
 		v4l2_err(&jpeg->v4l2_dev, "Failed to register video =
device\n");
 		goto err_vfd_jpeg_register;
 	}
=20
-	video_set_drvdata(jpeg->vdev, jpeg);
 	v4l2_info(&jpeg->v4l2_dev,
 		  "%s device registered as /dev/video%d (%d,%d)\n",
 		  jpeg->variant->dev_name, jpeg->vdev->num,


