Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55413606A33B
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 12:06:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BS/dvdvj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/+3/FTr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:Reply-To:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:To:In-Reply-To:References:Message-Id:Content-Type:
	MIME-Version:Subject:Date:From:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zy1GGdoXi08VYSuEO+WGN82GvTpIql/wR9Sm9QCz7LE=; b=BS/dvdvjc09i2opOYl0jGg0eGL
	KbOMDYSUY3sdBpm7N0CAGxlUDkfny+jU45Q1mAriSbS1Zxf2B0lqTl2V82qWKykuEPmCtMxgfrSjA
	ezep+wihW9ouuJQhOLjMWGsC3vtxM4xSbAMB7iN27sTHHkN6lYy9/0/UC33NKEMnPI+lIs+m2d5O4
	uu8uy4vp6kvIWPsCECWKIbuokuz6gm57G/XdreKNfGEEvbyU9oLq+R6wroShJ7XmRLjHAbsHDFiey
	Vt++agjkS+40twZV6SslyC1i7+p/q4fl9eFETpI2RJiBn2yqYWeKVP6FkmwKS8VV25idfCv46TDBd
	VorFcuMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xetCV-00000004lvW-2dkq;
	Sat, 19 Dec 2026 12:06:11 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xetBh-00000004lTG-2eHl;
	Sat, 19 Dec 2026 12:05:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 46B1943AE9;
	Sat, 19 Dec 2026 12:05:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797681921;
	b=hK5bROs69jtXPAIL2qmeU97w6UV4GcPROgof383ikVTmf8zQ0a8VrSRnD9jm+99Etk/w
	 MdtbfQ9Ggd+qY89ccMfrbmDVHDCQXV9Qz+7xvf+npTQCz4gB159qz0W+EjwmxXthP21ee
	 OiJSGCTeGGnS9xVaVbptBVl1cn5rL6lOmS1KOvIafbAz2uj3+Uk79Cj/lDGCCIRLwAjkn
	 ZSmjHkaB8KZmUg7juWF1FF+NdjaPcfM9IhwlRvRpcpT+Qt6bpmySNoAa9iNnbyoocna8k
	 QqtKyF1vf73xD7es+I+vu2UNnhITePA4mGdisle8kh2y9s3I4nNUd6vKaJ+gHCiST7A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797681921;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zy1GGdoXi08VYSuEO+WGN82GvTpIql/wR9Sm9QCz7LE=;
	b=n+ANB0LqW1sw6N2vABpslIzADBjT6z9rc1oU8Z4CTSmOOslll1Tz8f/l10TBa3rljtRy
	 c023Dzh0CP6d5ggyiYhubT+zJ3Ik9w0/I7j9FVRnlNSXHnQGDP4XeRT+imzyafI8AFi4U
	 JDPbhPID6aWo7MdUb1LHFPKcQX/ss+Em4NeOHe48Q1Q57wFWwjyPDZzq5Epoz/1KGaUB/
	 AC6WLWoYTXZ3hmnFED4hlbDKLfGJt79HU3yQEykDv12dOa2VbRcqBfceqVRcjxfbaQVa7
	 PRxMOa2NFKUrqrOcTrIeTGQjFHrf+Yd2RlW/WN/bIrA7X3QmX9g/tmohh8r10I2XUYg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 036B51F000D9;
	Sat, 19 Dec 2026 12:05:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681921;
	bh=zy1GGdoXi08VYSuEO+WGN82GvTpIql/wR9Sm9QCz7LE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c/+3/FTrNbtK+BzbDqNt34RfnhqHTij1pt4wUzxzG8drdKGCbd7NmF7KS44SDUyo3
	 bNMsU7SKqWfC0ytM09XOFzYTqIHKmxzHExCJA5FfyJYSsHsP/KS0Wq8cegs3OshSCp
	 4vCjqUUS69hxp4NRkPKpLXCcNMYTTsZPucgRRZ0jLGIxz+2Kv2V1u7lzcstapYZye8
	 HgceAt0GS2tBnVNnOEJnN7UxgBgaSJ4zLVmccgQ4KqFmwdvJGfKQRz3j4cbIFHpaYO
	 fYpR/yVLvU+jpKHLX3fM4LHnPKaUF/OuKgwzB8owzwKgQ+T+qpXx8y9UhAD1RiQKXt
	 zmxtu4uJT1uaA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 36A1C55877;
	Sat, 19 Dec 2026 12:05:19 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 12:05:14 +0000
Subject: [PATCH net v2 5/8] net: ethernet: mtk_eth_soc: unregister MACs
 together on removal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-mtk-eth-resource-fixes-v2-5-0723d5df86db@gmail.com>
References: <20261219-mtk-eth-resource-fixes-v2-0-0723d5df86db@gmail.com>
In-Reply-To: <20261219-mtk-eth-resource-fixes-v2-0-0723d5df86db@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797681915; l=4008;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=H8QUoID4zHJPfVrVo01ZrvAhDa2rWnmCpcc/3TCKkiQ=;
 b=1TakdOSsfIJdqsNBXjFYueztu2xodAPKySGjhbcJohKCjiTPeYwe0sX/qBKWN13sRNJijr1yE
 L3oXUZa3PHoAjZhx6Wftp9D/NoaeqShrZj6BtAeho/LMTIe8fD+FG5b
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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
Keep notifier removal outside RTNL, since that API takes RTNL
itself. The check for registered devices is valid here because
the platform driver owns their registration until removal.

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
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 45 ++++++++++-------------------
 1 file changed, 15 insertions(+), 30 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 455235ce3c83..5c3b3f0d776a 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4538,8 +4538,10 @@ static void mtk_stop_reset_work(struct mtk_eth *eth)
 	disable_work_sync(&eth->pending_work);
 }
 
-static int mtk_unreg_dev(struct mtk_eth *eth)
+static void mtk_unreg_dev(struct mtk_eth *eth)
 {
+	unsigned long present = 0;
+	LIST_HEAD(unreg_list);
 	int i;
 
 	for (i = 0; i < MTK_MAX_DEVS; i++) {
@@ -4550,13 +4552,16 @@ static int mtk_unreg_dev(struct mtk_eth *eth)
 		if (MTK_HAS_CAPS(eth->soc->caps, MTK_QDMA))
 			unregister_netdevice_notifier(&mac->device_notifier);
 
-		if (eth->netdev[i]->reg_state != NETREG_REGISTERED)
-			continue;
-
-		unregister_netdev(eth->netdev[i]);
+		__set_bit(i, &present);
 	}
 
-	return 0;
+	/* All MACs must stop before ndo_uninit masks shared IRQs. */
+	rtnl_lock();
+	for_each_set_bit(i, &present, MTK_MAX_DEVS)
+		if (eth->netdev[i]->reg_state == NETREG_REGISTERED)
+			unregister_netdevice_queue(eth->netdev[i], &unreg_list);
+	unregister_netdevice_many(&unreg_list);
+	rtnl_unlock();
 }
 
 static void mtk_sgmii_destroy(struct mtk_eth *eth)
@@ -4567,15 +4572,6 @@ static void mtk_sgmii_destroy(struct mtk_eth *eth)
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
@@ -5439,28 +5435,17 @@ static int mtk_probe(struct platform_device *pdev)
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



