Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3041606A686
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 00:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vpIm5n4N;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCj+uSDz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nbjJfu6aPQacMECgqvfIJP62EMuKl3pwjSSMdcqT+g8=; b=vpIm5n4NegD3Rl0Jokw8YB2V3I
	xdXIZre5z5VYv4v4m4r3ZKAJS9qPMjtOJxFJz9FzAhyxvEDSMmJALtELewBOfpqw0bn88FwVnwclC
	Ltmw6NLgEJDZ0FyZXg+079rvT+aHIcPfDhhywAp6Middjiw7blellN4WkkQQkr8uDmD8fjsMy6aHa
	x0XbtKmXwvZGpKgdndjSJazGjY3mEu4abrxUFHf6ciWeRWyngHHsp5zx3JXgnXvkiDKGCKyXkQh2+
	4dvoyqO5bBCYFMhjQ2lj14F1R0fRbPcbybMbsMxoJ4yoMzV/1CVRAQN2l2hZn92yY0ggi9G7GS+hl
	pInOQhAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXIF-00000003ljS-1v6f;
	Sun, 13 Dec 2026 00:18:23 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcXI2-00000003lbN-0Sfh;
	Sun, 13 Dec 2026 00:18:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1390D60A01;
	Sun, 13 Dec 2026 00:18:09 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797121088;
	b=Ae+pZlhyEt3mskr0i1aGZBQmTUM2zAti55syE/mfGujF7cetJXk8emS4qRwFg6EPjw4+
	 K1wgbMoAOXpvdyl7DaxjrQaTaRilWBLjca0ckAZSEN5CxitWz9fl2havETph/4gQUVrax
	 oab5EMSr1gu1uze9nqxDicNoUwMikrEKYIHYkgJL4GUmBz6h4YdFFFNIPI5InDtGO5VE1
	 fWtiziBOD3i0Emq8+yxeVV5kmAFJhL+UZkN1Q8KpxliQzhcuvygOE7Yyy937czumQ6xV+
	 RwWTvfM0U1td9ihy2tVvHtMf+R5gS9qAH93o82U2zQlnCY1TTHWclAKJezyB+QyRlGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797121088;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nbjJfu6aPQacMECgqvfIJP62EMuKl3pwjSSMdcqT+g8=;
	b=xsjVcFb2g3sfhxHLv0+WHrUlhWz2/Klj4K/hbIpeDf7Q+xuLUOxFPiZjU27lwtEcDsnK
	 2JJItvHG83zjHdsAp+3uRfRg0dIFTUGGHOMWw2qL3kZ1trKjnA9XwuV2Axh4loW5kkSVw
	 dL1f9TaKwkQxVsUGvaY2Fsf6Ja2j9FcQNtRjnJUDEY+BCvLR52Sz+xYFZDK9KEM7+GVWT
	 TwIF+BcClg8eN5PyMqjt+bcUhiVFXvayVeHCft8QUqDAjb1NwCPcBt5kfqtUYj3fekyPU
	 2/t0IMSLbQYWMDdip7f09qcJXaC/3QSlQZnLi9tc/hsSOpBkXkbS2Ps17C4MPSR+rmg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9045C1F01565;
	Sun, 13 Dec 2026 00:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797121088;
	bh=nbjJfu6aPQacMECgqvfIJP62EMuKl3pwjSSMdcqT+g8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mCj+uSDzlRfZx486unYp9n7FdcBIqt+Z6+KWOnzmlxTuFxkDAvOHaeFuAR7m25ikD
	 HjHJezNqBcijqeMQ/JspkHhGw0T9JjY2B8hs/vB6KF+JkVCsiTOxo8FzR14jxC7/F1
	 TrwA1ZFw+cKZHSR0C1qVJazxiqzprXJHFfOPFY3qi5P6RQrH+WfoJ0dGto8wAflC6L
	 c/s/uKmv/fqx4V2wWlHVwD4Kjz/yPh6OPT/rn6X9ho6bGu0jzqJPhWiVtsCMZsij2l
	 B2A61i6pNkOTwatsBLIApXutJqFVCVxJbs1QlMiRMQARVpuuhUh97jbWnyDMJhi6X/
	 v3TES7eqKkgBg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 18B6953147;
	Sun, 13 Dec 2026 00:18:07 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 00:17:58 +0000
Subject: [PATCH RFC net-next v5 2/6] net: ethernet: mtk_wed: serialize
 hardware lookup with teardown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-mt7620-ethernet-rfc-20261208-v5-2-a301d5ab45d2@gmail.com>
References: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
In-Reply-To: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Russell King <linux@armlinux.org.uk>, Sean Wang <sean.wang@mediatek.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, 
 Nelson Chang <nelson.chang@mediatek.com>, Ho Jie Feng <hjf3108@gmail.com>, 
 Alex Guo <alexguo1023@gmail.com>, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797121085; l=5290;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=2EZ5Axc02hIH/F5SeFkkf0jTk8OZrOmJS9bJzQysH7w=;
 b=89/9p5rrbmHmwNa0bJGHoThvf8FWCxdwrVL7vEB5a6I6J5BzblGyy+h9wLKKfhnUWa9W7DH7i
 34Gmocw67pWCLTYTnDxIyQxqH7kMaXKiFNHH2PrZOrrvPD+Jm2HFhVl
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: dormancygrace@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

mtk_wed_attach() drops the RCU read lock before taking hw_lock.
Waiting for an RCU grace period in mtk_wed_exit() therefore does
not drain an attach walking the MACs in mtk_eth_set_dma_device().
The flow callbacks also fetch the hardware pointer before locking.

Remove the hardware under hw_lock and move the flow lookups under
the same lock. Do not publish WED until the last fallible step in
Ethernet probe has succeeded. Otherwise an attach can also see a
partially constructed MAC or race with probe rollback.

Sashiko identified the teardown race in the previous RFC. Inspection
with OpenAI Codex confirmed the RCU and mutex ordering above. This
covers lookup and attach, not the lifetime of an already attached
WLAN client. Compile-tested with WED enabled on arm64 and x86. No
runtime reproduction, WED hardware test or kernel selftest was done.

Fixes: 804775dfc288 ("net: ethernet: mtk_eth_soc: add support for Wireless Ethernet Dispatch (WED)")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 53 ++++++++++++++---------------
 drivers/net/ethernet/mediatek/mtk_wed.c     | 11 +++---
 2 files changed, 33 insertions(+), 31 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 37c68311a7f4..c68e64d2102c 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -5253,30 +5253,9 @@ static int mtk_probe(struct platform_device *pdev)
 		}
 	}
 
-	if (eth->soc->offload_version) {
-		for (i = 0;; i++) {
-			struct device_node *np;
-			phys_addr_t wdma_phy;
-			u32 wdma_base;
-
-			if (i >= ARRAY_SIZE(eth->soc->reg_map->wdma_base))
-				break;
-
-			np = of_parse_phandle(pdev->dev.of_node,
-					      "mediatek,wed", i);
-			if (!np)
-				break;
-
-			wdma_base = eth->soc->reg_map->wdma_base[i];
-			wdma_phy = res ? res->start + wdma_base : 0;
-			mtk_wed_add_hw(np, eth, eth->base + wdma_base,
-				       wdma_phy, i);
-		}
-	}
-
 	err = mtk_get_irqs(pdev, eth);
 	if (err)
-		goto err_wed_exit;
+		goto err_destroy_sgmii;
 
 	for (i = 0; i < ARRAY_SIZE(eth->clks); i++) {
 		eth->clks[i] = devm_clk_get(eth->dev,
@@ -5284,13 +5263,13 @@ static int mtk_probe(struct platform_device *pdev)
 		if (IS_ERR(eth->clks[i])) {
 			if (PTR_ERR(eth->clks[i]) == -EPROBE_DEFER) {
 				err = -EPROBE_DEFER;
-				goto err_wed_exit;
+				goto err_destroy_sgmii;
 			}
 			if (eth->soc->required_clks & BIT_ULL(i)) {
 				dev_err(&pdev->dev, "clock %s not found\n",
 					mtk_clks_source_name[i]);
 				err = -EINVAL;
-				goto err_wed_exit;
+				goto err_destroy_sgmii;
 			}
 			eth->clks[i] = NULL;
 		}
@@ -5301,7 +5280,7 @@ static int mtk_probe(struct platform_device *pdev)
 
 	err = mtk_hw_init(eth, false);
 	if (err)
-		goto err_wed_exit;
+		goto err_destroy_sgmii;
 
 	eth->hwlro = MTK_HAS_CAPS(eth->soc->caps, MTK_HWLRO);
 
@@ -5396,6 +5375,28 @@ static int mtk_probe(struct platform_device *pdev)
 				   eth->netdev[i]->base_addr, eth->irq[MTK_FE_IRQ_SHARED]);
 	}
 
+	/* WED attach can walk the MACs via mtk_eth_set_dma_device(). */
+	if (eth->soc->offload_version) {
+		for (i = 0;; i++) {
+			struct device_node *np;
+			phys_addr_t wdma_phy;
+			u32 wdma_base;
+
+			if (i >= ARRAY_SIZE(eth->soc->reg_map->wdma_base))
+				break;
+
+			np = of_parse_phandle(pdev->dev.of_node,
+					      "mediatek,wed", i);
+			if (!np)
+				break;
+
+			wdma_base = eth->soc->reg_map->wdma_base[i];
+			wdma_phy = res ? res->start + wdma_base : 0;
+			mtk_wed_add_hw(np, eth, eth->base + wdma_base,
+				       wdma_phy, i);
+		}
+	}
+
 	platform_set_drvdata(pdev, eth);
 	schedule_delayed_work(&eth->reset.monitor_work,
 			      MTK_DMA_MONITOR_TIMEOUT);
@@ -5420,8 +5421,6 @@ static int mtk_probe(struct platform_device *pdev)
 err_free_dev:
 	mtk_free_dev(eth);
 	mtk_hw_deinit(eth);
-err_wed_exit:
-	mtk_wed_exit();
 err_destroy_sgmii:
 	mtk_sgmii_destroy(eth);
 
diff --git a/drivers/net/ethernet/mediatek/mtk_wed.c b/drivers/net/ethernet/mediatek/mtk_wed.c
index 0f215dd3d2d4..880d57608b5d 100644
--- a/drivers/net/ethernet/mediatek/mtk_wed.c
+++ b/drivers/net/ethernet/mediatek/mtk_wed.c
@@ -2650,11 +2650,11 @@ mtk_wed_irq_set_mask(struct mtk_wed_device *dev, u32 mask)
 
 int mtk_wed_flow_add(int index)
 {
-	struct mtk_wed_hw *hw = hw_list[index];
+	struct mtk_wed_hw *hw;
 	int ret = 0;
 
 	mutex_lock(&hw_lock);
-
+	hw = hw_list[index];
 	if (!hw || !hw->wed_dev) {
 		ret = -ENODEV;
 		goto out;
@@ -2681,10 +2681,10 @@ int mtk_wed_flow_add(int index)
 
 void mtk_wed_flow_remove(int index)
 {
-	struct mtk_wed_hw *hw = hw_list[index];
+	struct mtk_wed_hw *hw;
 
 	mutex_lock(&hw_lock);
-
+	hw = hw_list[index];
 	if (!hw || !hw->wed_dev)
 		goto out;
 
@@ -2913,6 +2913,8 @@ void mtk_wed_exit(void)
 
 	synchronize_rcu();
 
+	/* attach drops its RCU read lock before looking up the hardware. */
+	mutex_lock(&hw_lock);
 	for (i = 0; i < ARRAY_SIZE(hw_list); i++) {
 		struct mtk_wed_hw *hw;
 
@@ -2926,4 +2928,5 @@ void mtk_wed_exit(void)
 		of_node_put(hw->node);
 		kfree(hw);
 	}
+	mutex_unlock(&hw_lock);
 }

-- 
2.53.0



