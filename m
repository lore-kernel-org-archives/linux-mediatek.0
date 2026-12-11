Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED8A606A682
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 13:26:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I0YJ+ycD;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Jooz8ZR4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aXXqOhukkXIVkQhXL071VoA75A4Xhstn1XV1RsVway8=; b=I0YJ+ycDgcfbaHgDjG9vZ5zDpE
	45HbNAKX6Cgmj1/0gOeGHMQlqJZG4r4ICWaBlHnieD+9nlKdffEm6+YKI4WiTH+MJnHd6/2RQavxJ
	ReJeHafPb2ZiAr1W1aGBnFWqIbBN0OahLX7roAgV2/SRzN7Vwzb0I+lpHZHfV8Qhhvic11qDKOzst
	61iPVx7G7/evgZ+q8nk1DwUwOEHhZXtNcDT1CkVaOh+ADojn+U51C5nc0UJEtQxRgOMG3LHxmGC8y
	QF0Dmsk6zYCQt1WorIbJ5D/jUlj1zr8WlGK/HAzTFurtQd52lIhD2+7Z9xdvfy4ru/UH0vy2dnhee
	9M0SMJUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0dh-00000000nMN-0Sv8;
	Fri, 11 Dec 2026 13:26:21 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0dd-00000000nLW-020Y;
	Fri, 11 Dec 2026 13:26:20 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709cf938c;
	Fri, 11 Dec 2026 21:26:12 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Sean Wang <sean.wang@mediatek.com>,
	dmaengine@vger.kernel.org
Cc: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: mtk-cqdma: initialize channels before enabling interrupts
Date: Fri, 11 Dec 2026 21:26:07 +0800
Message-ID: <20261211132608.1373145-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2654863c203a1kunm23c4115ddedd4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSB9PVh0eGBkZTh0eGUtNTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	JKVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Jooz8ZR4f0P0wpSOHiF/Z/uMlJbOfFm3MccMew/D0Apc0dEy0JYEuLL3RagNDm1XtcFREqfVsxt3S4/69CpjGkepxuWE+XPMdIfKAP750lqsmVdZrd577PaFSCuDNEiLV+RH6AJXw4p3vL6DEwPU5O2Op6WTfGYXHtNoXUJSQ+c=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=aXXqOhukkXIVkQhXL071VoA75A4Xhstn1XV1RsVway8=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_052618_720890_A5AB91C1 
X-CRM114-Status: GOOD (  12.29  )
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

mtk_cqdma_probe() requests the IRQ of each PC inside the channel
allocation loop. When the first devm_request_irq() returns, the
remaining PCs have not been allocated yet and the tasklets are only
set up at the end of the probe. If the interrupt fires in that
window, mtk_cqdma_irq() dereferences a NULL cqdma->pc[i], or
schedules a tasklet whose function pointer is still NULL.

Allocate all the PCs and initialize their tasklets first, then request
the interrupts in a second loop.

The crash seen when the interrupt arrives during the window:

 BUG: KASAN: null-ptr-deref in range [0x60-0x67]
 Call Trace:
  <IRQ>
  __kasan_check_byte+0x14/0x50
  lock_acquire+0x106/0x2f0
  _raw_spin_lock+0x31/0x40
  mtk_cqdma_irq+0xb0/0x1d0 [mtk_cqdma]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0
  handle_simple_irq+0xdf/0x100

Fixes: b1f01e48df5a ("dmaengine: mediatek: Add MediaTek Command-Queue DMA controller for MT6765 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/dma/mediatek/mtk-cqdma.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

Tested on a v7.3 kernel (x86_64, KASAN + LOCKDEP) with the unmodified
driver bound to a stub platform device (hand-built OF node, virtual
IRQs, memmap register page). Injecting the interrupt right after the
first devm_request_irq() dereferences a NULL cqdma->pc[i] in
mtk_cqdma_irq() (3/3 runs); with this change applied the same
injection produces no warning and the driver registers. Both the
unmodified and the patched module build with W=1 without new warnings;
checkpatch --strict is clean.

diff --git a/drivers/dma/mediatek/mtk-cqdma.c b/drivers/dma/mediatek/mtk-cqdma.c
index a7000608ddea..1c96879c0f20 100644
--- a/drivers/dma/mediatek/mtk-cqdma.c
+++ b/drivers/dma/mediatek/mtk-cqdma.c
@@ -824,6 +824,10 @@ static int mtk_cqdma_probe(struct platform_device *pdev)
 			return err;
 		cqdma->pc[i]->irq = err;
 
+		tasklet_setup(&cqdma->pc[i]->tasklet, mtk_cqdma_tasklet_cb);
+	}
+
+	for (i = 0; i < cqdma->dma_channels; ++i) {
 		err = devm_request_irq(&pdev->dev, cqdma->pc[i]->irq,
 				       mtk_cqdma_irq, 0, dev_name(&pdev->dev),
 				       cqdma);
@@ -868,10 +872,6 @@ static int mtk_cqdma_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, cqdma);
 
-	/* initialize tasklet for each PC */
-	for (i = 0; i < cqdma->dma_channels; ++i)
-		tasklet_setup(&cqdma->pc[i]->tasklet, mtk_cqdma_tasklet_cb);
-
 	dev_info(&pdev->dev, "MediaTek CQDMA driver registered\n");
 
 	return 0;

