Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644F660A2628
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x5eszXVY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ic1Gwjdf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G0tv4s+f5eYJKjMNevbHrAIzNg3S+v37UMWe3sPntOg=; b=x5eszXVYU/weqL2gmDQVK5ehd3
	n5ofCPn6pTgwj6MI5AjssfmIlaxL61w1Z8X30IGkeFW9Rva1Ee3GExd0XUImLVkZPpVNWoVSciVtJ
	1n2qLmMx7bco7TQKq+0aleNYpWdCwhRcu0N1wXt5vR2YzP/XFF3MGpSCEA8/JBfGboKHL2V6TtGQk
	91s2sGau64aE67msHzd1KcSd6uBpF6fo0+Mco/8snTTEvBZKKVxa4I3NSouMkgO8BK9cO1yxXTOt6
	GjNhmI7CtBoe7mDbryY40vheqFXjX5mgtJ/jLhS39f6d4ucRR5pM26ReueU+y1iLbjfT9US2WpFpX
	Ceqx/K3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1G-000000049fo-4BIA;
	Sun, 13 Dec 2026 08:33:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf0y-000000049Ax-3wY8;
	Sun, 13 Dec 2026 08:33:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D8DE644D85;
	Sun, 13 Dec 2026 08:33:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150784;
	b=pVVdjexEwAVujovy520HVo0uP5qIJ8cUvw/Q4XiXCYAOzuBDGiyRIxUZ3ThjDlAmLoqz
	 n0LDLw94I2Xu5Ru+fX9Dpa83Iph+2D22uzufLQwYPsQqbkMx+amziPrwvOiiO9gyZtoRK
	 +dchP6OJ+FwBDvWzELD6CEwfCIOv3gp+95xM8t6hzBs7S7bpSZm3js++k8A2+q+4ero8s
	 yDtag1FjlJYL7cKmPCd1BTLxetJwduvUPn1UrbMb5kYtbqXLhSHzVq8kRLBXHBfHS7K2K
	 2QH1wrKoffGtHZfL1LeSrBEZ48UrM1atTvegOaaARBkEbUItPc1rvXpOEX8/s8x+N4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150784;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=G0tv4s+f5eYJKjMNevbHrAIzNg3S+v37UMWe3sPntOg=;
	b=gXj0AMXJ/lMGE8bAtfLGQuZJqWDKWEvAh2vq+Px3DdcwLjKhwHi9ZypGyPuZsfpHePOk
	 x9kJdMIJ5hpCOQ3YfWmDk40L+8pEx67GZ/7atNZojrwlDA0eWx7x0DVjDZN8gChwxWNGq
	 wSPd7GC5u7DXqlZ3U8X3eN4+uHe9fZ9Jk6mg6eQsGHQnnmtLRaG0+f0RuxJ2aghcTe7RS
	 l+n4vWouzRsbiupXEOAARtrMQEHzc230ucI9gWRZD4qvNIOV1w98U72F2mraCkg2Pkvgd
	 4JvXuqhMDbWVxgtKOVrSwFvGayZJjbflkEkKw+eci/Drk/iuNAydOGtBIGUxrZ+djqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 27E3A1F01571;
	Sun, 13 Dec 2026 08:33:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150784;
	bh=G0tv4s+f5eYJKjMNevbHrAIzNg3S+v37UMWe3sPntOg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ic1GwjdfHK/BWcW2RRklLmY5+FdAHC4m7QrwQ4VcmHH7RVbRcIB6yHtNt5TWvYShW
	 5y4eHkEp6CLKImp0hUCbP3SAfkluxh7O6pyVRW1NVorE7YaJ8QnpPj61UlPShwOu5S
	 y8oRtsOpqE0g+00MdTqgNZoud2mWWTme71ZEQFZc9NX8vGI+i3/0oiTkLo64J4WVmc
	 wHVtohPpaItrLgvkUM5mC3CnrUEl40GjTjOmlGre39rxn1PvqEoJ41YNhcR6OMTZ/7
	 nLzl/8DIgqLdf1ChWMkwLB623T2hYb71tlEZzdaBJSaPzwCryYEKTCQPSDXyeXOYo0
	 0fqO7LYdUWjrQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A7EC353298;
	Sun, 13 Dec 2026 08:33:03 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:05 +0530
Subject: [PATCH 4/4] mailbox: mtk-vcp-mailbox: Enable the interrupt with
 the channel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-vcp-mbox-fixes-v1-4-1718fed60012@yahoo.com>
References: <20261213-aries-vcp-mbox-fixes-v1-0-1718fed60012@yahoo.com>
In-Reply-To: <20261213-aries-vcp-mbox-fixes-v1-0-1718fed60012@yahoo.com>
To: Jassi Brar <jassisinghbrar@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jjian Zhou <jjian.zhou@mediatek.com>, Chen-Yu Tsai <wenst@chromium.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150781; l=2384;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=QAECQpiqdXmNVtL2ucAnDfoMQoaSjOoYZn8eGPvOUhY=;
 b=btL0MYlovLC3lug4AA4MarrsT60firMQ8fc8SXaQLmXS4svZgi4TcbDVNCQNRb3EtYFAYLxFI
 E5gVDC/N9+2BY9XppvWg4cZEi/VkBUsEA1S+N/84T4qxoou8qhpzfRG
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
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
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The firmware may send a message before any client has requested the
channel, which the mailbox core then delivers to no one. Only enable the
interrupt while the channel is in use.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/mailbox/mtk-vcp-mailbox.c | 31 +++++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/drivers/mailbox/mtk-vcp-mailbox.c b/drivers/mailbox/mtk-vcp-mailbox.c
index 8c04b36aba98..10f815f62ba3 100644
--- a/drivers/mailbox/mtk-vcp-mailbox.c
+++ b/drivers/mailbox/mtk-vcp-mailbox.c
@@ -21,6 +21,7 @@ struct mtk_vcp_mbox {
 	const struct mtk_vcp_mbox_cfg *cfg;
 	struct mtk_ipi_info ipi_recv;
 	struct mbox_chan chans;
+	int irq;
 };
 
 struct mtk_vcp_mbox_cfg {
@@ -95,9 +96,26 @@ static bool mtk_vcp_mbox_last_tx_done(struct mbox_chan *chan)
 	return !(readl(priv->base + priv->cfg->set_in) & BIT(ipi_info->index));
 }
 
+static int mtk_vcp_mbox_startup(struct mbox_chan *chan)
+{
+	struct mtk_vcp_mbox *priv = chan->con_priv;
+
+	enable_irq(priv->irq);
+	return 0;
+}
+
+static void mtk_vcp_mbox_shutdown(struct mbox_chan *chan)
+{
+	struct mtk_vcp_mbox *priv = chan->con_priv;
+
+	disable_irq(priv->irq);
+}
+
 static const struct mbox_chan_ops mtk_vcp_mbox_chan_ops = {
 	.send_data	= mtk_vcp_mbox_send_data,
 	.last_tx_done	= mtk_vcp_mbox_last_tx_done,
+	.startup	= mtk_vcp_mbox_startup,
+	.shutdown	= mtk_vcp_mbox_shutdown,
 };
 
 static int mtk_vcp_mbox_probe(struct platform_device *pdev)
@@ -105,7 +123,7 @@ static int mtk_vcp_mbox_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct mtk_vcp_mbox *priv;
 	struct mbox_controller *mbox;
-	int ret, irq;
+	int ret;
 
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv)
@@ -138,12 +156,13 @@ static int mtk_vcp_mbox_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, priv);
 
-	irq = platform_get_irq(pdev, 0);
-	if (irq < 0)
-		return irq;
+	priv->irq = platform_get_irq(pdev, 0);
+	if (priv->irq < 0)
+		return priv->irq;
 
-	ret = devm_request_threaded_irq(dev, irq, NULL,
-					mtk_vcp_mbox_irq_thread, IRQF_ONESHOT,
+	ret = devm_request_threaded_irq(dev, priv->irq, NULL,
+					mtk_vcp_mbox_irq_thread,
+					IRQF_ONESHOT | IRQF_NO_AUTOEN,
 					dev_name(dev), priv);
 	if (ret < 0)
 		return ret;

-- 
2.56.1



