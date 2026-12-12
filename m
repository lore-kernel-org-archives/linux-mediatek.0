Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE75606A339
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 09:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fJi09zha;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Km+L2lzX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4uIlsrmFZR+n6DDJ5OBn/cjSll2d6Maac5pmVtnw4lc=; b=fJi09zha35tINSdFxZVC3PqXKB
	er/uxjaO6uMuu+tf9sTrTLZIaiUbwViigcZzvfAOtqcUa1f0aFf2KjlTgFRXLETGRf4MDzMHacdiA
	A0HYjEdglhJCeMtTdAAHB6mfmphH53u8pmNJVJCxROavMMlvsnUO5dQQ9N5KCIR64s/GBeDeUpL1q
	IHRHCsBdGKtUanSWtk8Ru3MtSSntcaRktubFZaHpR37FXURyucWeDWgvEgUNr0iI1O0uS3zFDr9Sk
	wp+2s0Q8Zywu56MFuF12lXUAsU7pxQ0hONAVg+0DJs4LphhfVL01nn7IC7ZbP2wykiUrPF+gd5g0w
	UiA3MAMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJRe-00000002lt9-2cxV;
	Sat, 12 Dec 2026 09:31:10 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcJRc-00000002lsD-3B7Z;
	Sat, 12 Dec 2026 09:31:10 +0000
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad98612;
	Sat, 12 Dec 2026 17:31:05 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Tiffany Lin <tiffany.lin@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Yunfei Dong <yunfei.dong@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] media: mtk-vcodec-enc: unregister device before m2m_dev release
Date: Sat, 12 Dec 2026 17:31:04 +0800
Message-Id: <20261212093104.2754350-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa269977c9e03a1kunm40a1f92a1112f9
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSU5JVhgfTEsfH0kdSBlCGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Km+L2lzXTJ+nLWXYjbIhoBvxUHJ9rk0N59PATgHosANOdL390Tc2xeOhoLMj9ZbH/8MU8MDC0ertejzjhm3tl+C8S2yhY4OffI/Dqz2mtzc5Vlw0xg3kd7N8Y9d0rw+OWBlJUQmx+Pxdt3imGcdDG+FbK2ZsopaQJwcE9a4h8k4=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=4uIlsrmFZR+n6DDJ5OBn/cjSll2d6Maac5pmVtnw4lc=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_013109_065979_BD5671A3 
X-CRM114-Status: GOOD (  15.67  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_vcodec_enc_remove() calls v4l2_m2m_release() on dev->m2m_dev_enc
before video_unregister_device().  v4l2_m2m_release() frees the struct
v4l2_m2m_dev that v4l2_m2m_init() allocated in mtk_vcodec_probe(), while
the video device is still registered, so v4l2_open() still accepts opens
until the later call returns.  A userspace open() that lands in this
window reaches fops_vcodec_open(), which passes the already freed
dev->m2m_dev_enc to v4l2_m2m_ctx_init() and stores it in the new context.
The following close() calls fops_vcodec_release(), v4l2_m2m_ctx_release()
and then v4l2_m2m_cancel_job(), which takes &m2m_dev->job_spinlock on the
freed object.

A KASAN report from a debug kernel is included below.  The object is the
kmalloc-1k allocation from v4l2_m2m_init(), freed by
mtk_vcodec_enc_remove(), and read again from the release path.

Unregister the video device before releasing the m2m device, so that the
window no longer exposes an openable device.  Moving
video_unregister_device() to the top of mtk_vcodec_enc_remove() is safe:
at that point dev->vfd_enc, dev->m2m_dev_enc and dev->encode_workqueue
are all still valid, video_unregister_device() itself does not touch the
m2m device or the workqueue, and v4l2_m2m_release() is still called once
by mtk_vcodec_enc_remove().  The probe error path needs no change because
it only runs when video_register_device() failed and the node was never
published.  This change only closes the open-in-window path; it does not
extend the lifetime of m2m_dev past removal for descriptors that were
already open before the unbind, which are released after
mtk_vcodec_enc_remove() returns and are outside the scope of this patch.

Fixes: 4e855a6efa54 ("[media] vcodec: mediatek: Add Mediatek V4L2 Video Encoder Driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) with CONFIG_KASAN=y,
CONFIG_DEBUG_SHIRQ=y, CONFIG_LOCKDEP=y, CONFIG_DEBUG_OBJECTS=y and
CONFIG_PROVE_LOCKING=y, using a stub platform device that provides the
SCP/rproc, clock, MMIO and IRQ resources mtk_vcodec_probe() needs.
Without the patch, opening and closing the still registered video device
inside the remove window produces the KASAN report below 3/3 times; with
the patch, the same in-window open fails (24/24 attempts) and no report
appears 2/2 times.
A reproducer is available privately on request.

[   11.179225] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[   11.179246] Read of size 1 at addr ffff88800c1f4230 by task sh/105
[   11.179592]  v4l2_m2m_cancel_job+0x97/0x320 [v4l2_mem2mem]
[   11.179734]  v4l2_m2m_ctx_release+0xd/0x30 [v4l2_mem2mem]
[   11.179779]  fops_vcodec_release+0x75/0x160 [mtk_vcodec_enc]
[   11.179815]  v4l2_release+0x12b/0x1a0
[   11.179831]  __fput+0x1f1/0x4b0
[   11.180238]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[   11.180268]  mtk_vcodec_probe+0x469/0x710 [mtk_vcodec_enc]
[   11.180509]  kfree+0x31f/0x500
[   11.180518]  mtk_vcodec_enc_remove+0x50/0xc0 [mtk_vcodec_enc]
[   11.180603]  which belongs to the cache kmalloc-1k of size 1024
[   11.180610]  The buggy address is located 560 bytes inside of
[   11.180610]  freed 1024-byte region [ffff88800c1f4000, ffff88800c1f4400)

 drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc_drv.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
diff --git a/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc_drv.c b/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc_drv.c
--- a/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc_drv.c
+++ b/drivers/media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc_drv.c
@@ -468,12 +468,12 @@
 {
 	struct mtk_vcodec_enc_dev *dev = platform_get_drvdata(pdev);
 
+	if (dev->vfd_enc)
+		video_unregister_device(dev->vfd_enc);
+
 	destroy_workqueue(dev->encode_workqueue);
 	if (dev->m2m_dev_enc)
 		v4l2_m2m_release(dev->m2m_dev_enc);
-
-	if (dev->vfd_enc)
-		video_unregister_device(dev->vfd_enc);
 
 	mtk_vcodec_dbgfs_deinit(&dev->dbgfs);
 	v4l2_device_unregister(&dev->v4l2_dev);
-- 
2.43.0

