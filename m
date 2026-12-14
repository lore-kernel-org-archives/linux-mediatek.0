Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D9560A262E
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 08:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Eo2sF05d;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=aZbUt63C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=P95ZewKB62xb6tmGwXZNHAhB3SK5OAAdz+KiNqLp3is=; b=Eo2sF05dB/EGzDLeVLngTcQIml
	iL0PiYgoV5AjaFJescAwgZPwKC0O0gWDjlYgwPZw/HN/nHy+qDZRbt8te94YMZDgCBJ8y5eps7gaZ
	leCtx6wP2CiZkyvfu/W680rmXFvjs7s34yzhFNCC53hH86i1Wo77ujtQWzWnBfhFS9JXS/oaPLGQB
	IECINJCE3NWP2wR4gl3eC1ekDQFN0/6IOKtrHE0iRa6K/3hm3lQayO8kvr77hABk0lQaVXUxQS9SN
	BREwGOq8K5M/3Mlrzhq7hFFei2QMcpEEEM4j4xXpBQa+5r43saHmvOOx8ZWWhQSDFRrHOuz2xkKZj
	oZeEn6rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1RO-00000006h1i-2u6D;
	Mon, 14 Dec 2026 08:29:50 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1RJ-00000006gwW-1j7o
	for linux-mediatek@lists.infradead.org;
	Mon, 14 Dec 2026 08:29:48 +0000
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d38a021;
	Mon, 14 Dec 2026 16:29:42 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	netdev@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: ethernet: mtk_wed: init queues before requesting IRQ
Date: Mon, 14 Dec 2026 16:29:42 +0800
Message-ID: <20261214082942.2497652-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa273ac046503a1kunm1c2e0c851902fd
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSUhOVkNJHR0dGR8aSE0fTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=aZbUt63Cc8SKsD1H6IkWiAjwfT8FQQxrpzH9gLLa0iJovgoLS2QeHlsGbojqqzOvDKB2Syxha5G7cavH/VSWmSaYSK0JdiuGHQoueQuiJGGlk0f/RdXu21t8d2kwSmN6BB1gK9AceFyCiiAA+NcwwKF0xAedsPqnlkusxXLVq5I=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=P95ZewKB62xb6tmGwXZNHAhB3SK5OAAdz+KiNqLp3is=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_002945_653030_04ED6F5C 
X-CRM114-Status: UNSURE (   8.48  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_wed_wo_hardware_init() requests the level-triggered CCIF interrupt
before mtk_wed_wo_queue_alloc() fills in wo->q_rx.n_desc and the queue
buffers.  If an RX-channel interrupt is already pending when
devm_request_irq() returns, the tasklet runs mtk_wed_wo_dequeue(), which
computes (q->tail + 1) % q->n_desc with n_desc == 0 and dies with a
divide error.  Allocate the TX/RX queues before requesting the
interrupt.

Found by static analysis; compile-tested only (no runtime test on
hardware).

Fixes: 799684448e3e ("net: ethernet: mtk_wed: introduce wed wo support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Compile-tested on v7.3 (c03c1a14507d) with the default and W=1
configurations: no new warnings.  The patch applies cleanly to
v7.4-rc6 (292ac9b693fa).  Not runtime-tested: the driver needs an
MT7988 device tree and the WED/WLAN attach path, which this test
environment cannot provide.

 drivers/net/ethernet/mediatek/mtk_wed_wo.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_wed_wo.c b/drivers/net/ethernet/mediatek/mtk_wed_wo.c
index 7063c78bd35f..30deca3ca999 100644
--- a/drivers/net/ethernet/mediatek/mtk_wed_wo.c
+++ b/drivers/net/ethernet/mediatek/mtk_wed_wo.c
@@ -397,12 +397,6 @@ mtk_wed_wo_hardware_init(struct mtk_wed_wo *wo)
 	spin_lock_init(&wo->mmio.lock);
 	tasklet_setup(&wo->mmio.irq_tasklet, mtk_wed_wo_irq_tasklet);
 
-	ret = devm_request_irq(wo->hw->dev, wo->mmio.irq,
-			       mtk_wed_wo_irq_handler, IRQF_TRIGGER_HIGH,
-			       KBUILD_MODNAME, wo);
-	if (ret)
-		goto error;
-
 	regs.desc_base = MTK_WED_WO_CCIF_DUMMY1;
 	regs.ring_size = MTK_WED_WO_CCIF_DUMMY2;
 	regs.dma_idx = MTK_WED_WO_CCIF_SHADOW4;
@@ -412,7 +406,7 @@ mtk_wed_wo_hardware_init(struct mtk_wed_wo *wo)
 				     MTK_WED_WO_CMD_LEN, MTK_WED_WO_TXCH_NUM,
 				     &regs);
 	if (ret)
-		goto error;
+		goto error_put;
 
 	mtk_wed_wo_queue_refill(wo, &wo->q_tx, false);
 	mtk_wed_wo_queue_reset(wo, &wo->q_tx);
@@ -426,18 +420,22 @@ mtk_wed_wo_hardware_init(struct mtk_wed_wo *wo)
 				     MTK_WED_WO_CMD_LEN, MTK_WED_WO_RXCH_NUM,
 				     &regs);
 	if (ret)
-		goto error;
+		goto error_put;
 
 	mtk_wed_wo_queue_refill(wo, &wo->q_rx, true);
 	mtk_wed_wo_queue_reset(wo, &wo->q_rx);
 
+	ret = devm_request_irq(wo->hw->dev, wo->mmio.irq,
+			       mtk_wed_wo_irq_handler, IRQF_TRIGGER_HIGH,
+			       KBUILD_MODNAME, wo);
+	if (ret)
+		goto error_put;
+
 	/* rx queue irqmask */
 	mtk_wed_wo_set_isr(wo, wo->mmio.irq_mask);
 
 	return 0;
 
-error:
-	devm_free_irq(wo->hw->dev, wo->mmio.irq, wo);
 error_put:
 	of_node_put(np);
 	return ret;
-- 
2.43.0


