Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE13606A334
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 00:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LcbOGq2C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+V7SKm8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:Reply-To:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:To:In-Reply-To:References:Message-Id:Content-Type:
	MIME-Version:Subject:Date:From:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yRY3e+WeSbDBrlYdxowa9MWBecqlnb2gXYgDt+eQvv0=; b=LcbOGq2CtL2Hqx0hEnv9OpetCY
	vYUQJoJrEBvVTvb/BpVhVSJotJogWRIklOYYPC6DIxyMHcizOtOFwKy7mPQMQu4g6LtPjgDdATffn
	9KFz7OQcMCKeIQHOoqxK/zLaQfxIpxHoSo2va+XWefLOuDgZyvewgr5BdTxNAWbI3IMbvPXsz3i+m
	bEcdNMyG2FXRWhSvKk5NeuW04Ge3xAZYDwotP6xFT0p5WnQUHaHVYYZ0VRmJmIWd7PFOm+lCE94Oy
	JCsIq0atEJF+nGABOLOwcvUCGhVeN1xCL22fDAWM1NkjrYD8Hp0DHB3hzNQsea/yvtEqOAqyDgz3A
	cTPWMj1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgAJD-0000000Brkj-2l9K;
	Wed, 23 Dec 2026 00:34:23 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgAJA-0000000Brio-3G1C;
	Wed, 23 Dec 2026 00:34:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 25ED8451EB;
	Wed, 23 Dec 2026 00:34:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797986060;
	b=T1TvGm3JhME5EjfzTogItrRyScwYs9MnNQ/vnoR0XXC0RmumcACnWN6WZ7KhJS6E7DTb
	 OyI8BtOv+XBqHOJd7lvQQPgIl22jRz0ukX9HDxWuuZeeF3g2Yw3c2TDc5r+Vx0SCTHzxg
	 Y2KFvBRwHnvCsDip+KzT219l0nCZsTyFPRlPkZMET8fZ6MKHSCwJEeoyWDvRZZ8Veak/+
	 Mw/AcMZBd0Q3TE616djuWJQEHKDl2XOp6++rvbFCCCdcDAEqVHO3QOWIkKUxHjdLHyzy/
	 JM1i82leRRyoqMnx0IbdJCLxgQ1hrMXJhm3FF6CNkAZ1RrP7XDqeuMclD/+vB47j38A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797986060;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yRY3e+WeSbDBrlYdxowa9MWBecqlnb2gXYgDt+eQvv0=;
	b=AXlfEVFf9EM3bAr/xvH5SvKs9pSM+xZ+baK3rU5i+KVDAXqbk1ef99DlxffLhqN+5C+r
	 Fur47UJZl6eBl7zme3HadvI4iyEKMlfRR1ufn628DwnhEJ7rFuhULN+8MTO0O3FEWbD/A
	 y4W0weATBAkzL0IMII+Xg+vesewaPPeVqeR0bJcqQ44PA1JCtI2wUNv4xssF9Rs6Nzjr4
	 Fv5jbwa9We1zJphTRnSbck9JEiLTtqZLIsvHHMD9ES6qUQcgS3v8VOGP9Kp4fDSeq7ipu
	 EOyOiDzgfOiqWBH8kLXM7J0OjqQDvwtqYoUOk/A/bGayYQcv3+iDio325oG2hem8SCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 636D41F000DA;
	Wed, 23 Dec 2026 00:34:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986060;
	bh=yRY3e+WeSbDBrlYdxowa9MWBecqlnb2gXYgDt+eQvv0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=e+V7SKm85pltsuzoOQaQIJHl13oQ+dtBWTkgReXoaGN1V/YOgNMnClKnunWcG9SCS
	 lMMA/DlrodAfX3LiK0j1MqOkCUAglroF9GrEGrVhfem4c7K4o5dLKkfgqq3tmqYM7L
	 HEAOfrK+kJwFC2L3qM5n7lcr6kVORUYVDS7DNEUZgs2HXoL6Y5dGqTEAVjQaS+6S3E
	 m2imdpW9aUaP4glkrvP6hagKsv/H2MQ6VUV98WiaZVSEvgAj5wvZcF0ViJJ0GotjSo
	 apQWUXYHEsDBn+aiClKhPiat50tsThqc8YBWfs70sUuIi1FmMhRvkmcJp1ANzQpYWG
	 T2nzajz9TXr/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A75EB56C87;
	Wed, 23 Dec 2026 00:34:17 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 00:34:14 +0000
Subject: [PATCH net v3 5/8] net: ethernet: mtk_eth_soc: unregister MACs
 together on removal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-mtk-eth-resource-fixes-v3-5-1d01af3e6104@gmail.com>
References: <20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104@gmail.com>
In-Reply-To: <20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Russell King <linux@armlinux.org.uk>, Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, Sean Wang <sean.wang@mediatek.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797986055; l=3609;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=IMOi5qmG7V7nkViNfPqHz3TuHDhHOMo9p0yQFcqIbmY=;
 b=3zanSq4mj/+OPdgYXRoLUazKiVvW9xsGd/e9VqIXHRL+tCOEk+KmaswKJn607qB9fylKH8Aec
 r9Y/Ba8FtfUBm/VX8ygAKH1pCcx5mb6JBJRdH5N3GWXUT62ExrTV7uv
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
Cc: Stefan Roese <sr@denx.de>, =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, Gleb Pesin <dormancygrace@gmail.com>, linux-mediatek@lists.infradead.org, John Crispin <john@phrozen.org>, bpf@vger.kernel.org, Michael Lee <igvtee@gmail.com>, Piotr Kubik <piotr@kubik.pl>, linux-arm-kernel@lists.infradead.org
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

mtk_remove() directly calls mtk_stop() and
phylink_disconnect_phy() without RTNL, then unregisters each MAC.
The first unregister runs ndo_uninit() while a sibling may still
be using shared DMA and IRQs. A concurrent reset or userspace
link change can also overlap the direct stop.

Drain reset work before teardown. Collect the registered MACs
and unregister them under RTNL in one batch. The netdev core
closes every MAC before running ndo_uninit() on the first one.

An AI code review agent found the race. OpenAI Codex (GPT-6)
assisted with the fix and tests. A KUnit test registered one
to three synthetic MACs with every combination of active ports
and checked that all were stopped under RTNL before the first
ndo_uninit. The test ran in QEMU and used mock MAC operations.
A ZBT WE826-T2 test exercised unbind and rebind with a RAM
kernel, but this board has only one frame-engine MAC. No
NETSYS v2/v3 board or active WED client was tested.

Fixes: 79e9a4143852 ("net: ethernet: mediatek: fix issue of driver removal with interface is up")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 46 ++++++++---------------------
 1 file changed, 13 insertions(+), 33 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index a9926a29e062..5fb4631b2a4d 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4563,21 +4563,21 @@ static void mtk_stop_reset_work(struct mtk_eth *eth)
 	disable_work_sync(&eth->pending_work);
 }
 
-static int mtk_unreg_dev(struct mtk_eth *eth)
+static void mtk_unreg_dev(struct mtk_eth *eth)
 {
+	LIST_HEAD(unreg_list);
 	int i;
 
+	/* All MACs must stop before ndo_uninit masks shared IRQs. */
+	rtnl_lock();
 	for (i = 0; i < MTK_MAX_DEVS; i++) {
-		if (!eth->netdev[i])
-			continue;
-
-		if (eth->netdev[i]->reg_state != NETREG_REGISTERED)
-			continue;
+		struct net_device *dev = eth->netdev[i];
 
-		unregister_netdev(eth->netdev[i]);
+		if (dev && dev->reg_state == NETREG_REGISTERED)
+			unregister_netdevice_queue(dev, &unreg_list);
 	}
-
-	return 0;
+	unregister_netdevice_many(&unreg_list);
+	rtnl_unlock();
 }
 
 static void mtk_sgmii_destroy(struct mtk_eth *eth)
@@ -4588,15 +4588,6 @@ static void mtk_sgmii_destroy(struct mtk_eth *eth)
 		mtk_pcs_lynxi_destroy(eth->sgmii_pcs[i]);
 }
 
-static int mtk_cleanup(struct mtk_eth *eth)
-{
-	mtk_sgmii_destroy(eth);
-	mtk_unreg_dev(eth);
-	mtk_free_dev(eth);
-
-	return 0;
-}
-
 static int mtk_get_link_ksettings(struct net_device *ndev,
 				  struct ethtool_link_ksettings *cmd)
 {
@@ -5461,28 +5452,17 @@ static int mtk_probe(struct platform_device *pdev)
 static void mtk_remove(struct platform_device *pdev)
 {
 	struct mtk_eth *eth = platform_get_drvdata(pdev);
-	struct mtk_mac *mac;
-	int i;
 
 	mtk_stop_reset_work(eth);
-
-	/* stop all devices to make sure that dma is properly shut down */
-	for (i = 0; i < MTK_MAX_DEVS; i++) {
-		if (!eth->netdev[i])
-			continue;
-		mtk_stop(eth->netdev[i]);
-		mac = netdev_priv(eth->netdev[i]);
-		phylink_disconnect_phy(mac->phylink);
-	}
-
+	mtk_unreg_dev(eth);
 	mtk_wed_exit();
-	mtk_hw_deinit(eth);
-
 	netif_napi_del(&eth->tx_napi);
 	netif_napi_del(&eth->rx_napi);
-	mtk_cleanup(eth);
+	mtk_free_dev(eth);
+	mtk_sgmii_destroy(eth);
 	free_netdev(eth->dummy_dev);
 	mtk_mdio_cleanup(eth);
+	mtk_hw_deinit(eth);
 }
 
 static const struct mtk_soc_data mt2701_data = {

-- 
2.53.0



