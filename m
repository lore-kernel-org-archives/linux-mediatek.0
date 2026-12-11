Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBC7606A684
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 08:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O1x8Ytfi;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=HbSDzxtb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2OzDzaUdlpG4LOl8c+hvZkhij/gsyVdkLoYVqJTJAko=; b=O1x8Ytfi2rTZR9CId7CSubFXZ7
	7loy9R2nB8Y76J77Hx1kVKCJchJq6DEPvwxL/YF6jw++eaHiPQe3REplFvUuoxuFACvz0g+Eo75nR
	9Q4tB6bDSgXKTJUkyVDVtsxK5OWrju1u/PjsgXOFjOwUOksyXI2Z0ZSJZnF4CQG1GeGA9LnACG+CM
	G2n6lBzHekjq0c0Qa6L+h0eD/+rChYv/w9D/C7snaQMiJOn0mVmof7uR5Q/sy28B+vHQH6SmuCvcu
	zg6BGSuqYRIhoioLPjuyOQoTAG20xPyLShHMTy1HbULg+/OEJSgg3h8QGFFfXc5Ze74h76W6tti22
	YDC2xRhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwSp-0000000085E-3Odx;
	Fri, 11 Dec 2026 08:58:51 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwSn-0000000084b-2zcd;
	Fri, 11 Dec 2026 08:58:50 +0000
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70955c13a;
	Fri, 11 Dec 2026 16:58:41 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Bin Liu <bin.liu@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] media: mtk-jpeg: free the IRQ before releasing m2m_dev
Date: Fri, 11 Dec 2026 16:57:46 +0800
Message-Id: <20261211085746.2066076-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa26453772d03a1kunm7b281484ce2e4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHxoaVh9LTU9LGkhKGk8fGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=HbSDzxtbUT/9+h+fxhKCTu8fq4Hw9nT1J/rC3tF4ybIeGhJ4YCtqzPeuRtEZBQEz2cC6V4x5SxVbn/M2nRzWKZVRdk8dsra5IoF8qoRnFP+fQjA8Hp+qNQ0hsGCHJuEDdjgmz4mnU50d7EF6yXay09BiSRSDRGQeuHKmq/zBcYs=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=2OzDzaUdlpG4LOl8c+hvZkhij/gsyVdkLoYVqJTJAko=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_005849_979369_43289F4F 
X-CRM114-Status: GOOD (  12.85  )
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

mtk_jpeg_remove() releases the m2m device with v4l2_m2m_release(), which
frees jpeg->m2m_dev, before the interrupt handler registered by
mtk_jpeg_single_core_init() is torn down.  That handler is registered with
devm_request_irq() and stays active until devres_release_all() runs after
mtk_jpeg_remove() returns.  An interrupt arriving in that window enters
mtk_jpeg_enc_irq() -> mtk_jpeg_enc_done() ->
v4l2_m2m_get_curr_priv(jpeg->m2m_dev), which takes job_spinlock inside the
already freed m2m device, causing a slab-use-after-free.

A KASAN report in v4l2_m2m_get_curr_priv() is included below.  The window
is short, so the fault needs an interrupt delivered between the two calls;
it was triggered on Linux 7.4-rc6 with CONFIG_KASAN and CONFIG_DEBUG_SHIRQ
enabled.

Free the IRQ with devm_free_irq() before v4l2_m2m_release().  free_irq()
removes the action and synchronizes with any handler in flight while
m2m_dev is still allocated, and it consumes the devres entry so that
devres_release_all() will not release the IRQ a second time.  Only free
the IRQ when it was registered on this device: the single-core init path
is the only place that requests it, so guard the call with
!jpeg->variant->multi_core, exactly mirroring the registration site.  The
multi-core (mt8195) variants register their interrupts on the component
devices and their core platform device has no interrupt resource at all.

Fixes: b2f0d2724ba4 ("[media] vcodec: mediatek: Add Mediatek JPEG Decoder Driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
CONFIG_LOCKDEP=y) with a fake MediaTek JPEG platform device.  Without the
patch the sequence below triggers the report; with the patch applied the
same injection produces no KASAN report and the device unbinds cleanly.
A reproducer is available privately on request.

[   11.437965] BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x3b/0x60
[   11.437985] Read of size 1 at addr ffff88800c14e230 by task mtk_jpeg_env_ki/82
[   11.438044] Call Trace:
[   11.438051]  <IRQ>
[   11.438345]  v4l2_m2m_get_curr_priv+0x1c/0x60 [v4l2_mem2mem]
[   11.438413]  mtk_jpeg_enc_irq+0x96/0x200 [mtk_jpeg]
[   11.438477]  __handle_irq_event_percpu+0x110/0x430
[   11.439060] Allocated by task 84:
[   11.439114]  v4l2_m2m_init+0x45/0x1c0 [v4l2_mem2mem]
[   11.439156]  mtk_jpeg_probe+0x2bc/0x790 [mtk_jpeg]
[   11.439365] Freed by task 96:
[   11.439416]  kfree+0x31f/0x500
[   11.439427]  mtk_jpeg_remove+0x5d/0x70 [mtk_jpeg]
[   11.439449]  device_release_driver_internal+0x21b/0x2e0
[   11.439462]  unbind_store+0xac/0xb0

 drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c b/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
index e01dd4d80..b6138eac6 100644
--- a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
+++ b/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
@@ -1405,6 +1405,8 @@ static void mtk_jpeg_remove(struct platform_device *pdev)
 
 	pm_runtime_disable(&pdev->dev);
 	video_unregister_device(jpeg->vdev);
+	if (!jpeg->variant->multi_core)
+		devm_free_irq(&pdev->dev, platform_get_irq(pdev, 0), jpeg);
 	v4l2_m2m_release(jpeg->m2m_dev);
 	v4l2_device_unregister(&jpeg->v4l2_dev);
 }
-- 
2.43.0

