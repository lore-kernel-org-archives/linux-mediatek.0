Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 875AD606A6B3
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 00:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BfzOwOJn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LTV9UHGR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:Reply-To:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:To:In-Reply-To:References:Message-Id:Content-Type:
	MIME-Version:Subject:Date:From:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3BWPAdJ5KJ5F6NM026351wMRrmq22/2qk001uU+W7As=; b=BfzOwOJnYABR6i7nzSaZ0DJnaQ
	KaKNclDnOOk6rXLbcbcVqm2blnoKOWzwAYIVatG5NWC2lN/a0jyceO6WIPbPYrx4XDyDvk1y7jMTJ
	64hXgptI4MA66uqzJxf185LsfGQnAwAzecrUSwu4ofVHfq+emQjtlawGCCiZ1PvvWXWY2kaJ+9UUA
	srnK/JgIc+SF4RtaS2HE8tgtL/lL4E0AJd00QLLhsiNA+9dvv8i/NZYg+0h0yfcZQy6e+pT40xoKY
	Je+6nQSEMKXZdeCGauXR6MrM7FaWqDtYa2nIktQivCvepq0oAj/XLQWi8oN6zT765reCU2cKStACR
	C3IPvtPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgAJD-0000000BrkF-0bs8;
	Wed, 23 Dec 2026 00:34:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgAJ9-0000000BriK-3AeX;
	Wed, 23 Dec 2026 00:34:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C06C4450CE;
	Wed, 23 Dec 2026 00:34:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797986058;
	b=muPbWlhWRB0CHNiibS6M0r7D78jJhLFcCDNjq15L9t6P90+mcGxMSpNvGII25P4VgP2Q
	 FSdfOelrMd58vYN/Bd9Ay9092gQ6cxim3xACYvFKmQckhApeqerqu1OJ3ed/+pTghAUvY
	 FQ68X5yI9oJM1PWaQY/jUIwluCE6cQN/3okk45F8CPaEYtWuwt7bR6ZY+UYMRfyC5whKS
	 DNke2VycZ+O/e12eH/bG02JseMWtQME0yb1Cjycnnzct0foRcTkO7XAGoKypofoTHfsjB
	 yWgs+Ec7+ucfUlmO58U+P9LQeonnWHOIQeaF+3XGVwPKI2rv0pg2TZR30SHOE1wiERQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797986058;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3BWPAdJ5KJ5F6NM026351wMRrmq22/2qk001uU+W7As=;
	b=1o3rMWNX1XNX3fo50flR1A8txt2KP95kdEuelms1PZH9qTMkfHOA8QaleYFxRQpKOHs7
	 ceHG47lFb16Vx7tFlALMTza0uW5HLEcmmcLGUoN8h34+4qr5lmsI2x+GKsQA/5hZ1IkVY
	 rlCIjnuaKCtZnex0TtJlFRavTYzTi3c8kfd6fy60Q1NQOhVUrKL7FeBgreByMzIGIc+7U
	 rZqszvLiJMXVCnueMCUHVcQ0Tyfu/soRrDVprR4qI5Mni4Qcu6Ai+22z/iy+Os3MaNetB
	 HxaV+6PcGimrtBnZQT7tKLqJWV6z2A5uaLdvI9yGqXx0tb6LMf3ouBWGQ7E+7D1kOWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DD7F61F000D9;
	Wed, 23 Dec 2026 00:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797986058;
	bh=3BWPAdJ5KJ5F6NM026351wMRrmq22/2qk001uU+W7As=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LTV9UHGR2n+sSKf/rnIcn/eOe+C9qZzhEk41oTj8IRV+r1LhkAFWMRceexj2Jg0Mc
	 XZILCz3KQqRlSaEbayYplb/aIGYi5mOfVe2A6kAG+xlHp44VhbE2XZjIt+aF9FJNLJ
	 Aq8vZvJDCAPZ4yLfL2rLFNCcT0bINk1fC2B4qbboNWTnZhmlZs4T0I6yWO76otF41B
	 NRsPw9oL3El2d+hPZg1nLMA5BCptnky7qvW5y/KgqAti0Cq6ywaU3oJJfCBzpp+LGZ
	 f/U40MnTe2HPr7EC0d3GcZ10KdA2MkzTc01npplSXVMyxrAiLZlI/NVTEBPuzu5las
	 B6FSZUOkTgN7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6B23756C83;
	Wed, 23 Dec 2026 00:34:17 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 00:34:13 +0000
Subject: [PATCH net v3 4/8] net: ethernet: mtk_eth_soc: drain reset work
 before teardown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-mtk-eth-resource-fixes-v3-4-1d01af3e6104@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797986055; l=2950;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=KdubC/bUsCvmoqhXUmB1jJN3Tlj8I/YSeO0UMc6//Os=;
 b=uNEluoHSlLfA94qfQU1cUZmmESBJyIXE4GK+e3474yhKB5ZGbQEPyixB7FVvLMbmeJkJVC3vj
 uXyW5EsOf1kB53/ZPUqG/rxgI3U04wQwnK50HNA5QR0URM/8zQtOYfu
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

The DMA monitor rearms itself and can queue pending_work. The TX
watchdog can also queue pending_work. mtk_cleanup() currently frees
the netdevs before draining either work item. A queued reset can
then reach freed netdevs or run after the clocks are disabled.

Disable and drain the monitor first, then the reset worker, before
unregistration in both remove and failed-probe paths. Drain outside
RTNL because the reset worker takes that lock.

An AI code review agent identified the teardown race. OpenAI
Codex (GPT-6) assisted with the fix and tests. A KUnit test with
real workqueues held both jobs running, then checked the drain
order and rejected new scheduling. The test used test-only work
callbacks, not Mediatek hardware. It passed 16 iterations in
QEMU with lockdep. Kernel selftests did not cover this path.
The fix was not tested on a NETSYS v2/v3 device.

Fixes: 7c78b4ad9bbd ("net: mediatek: move the pending_work struct to the device generic struct")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index cb237372aef1..a9926a29e062 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4554,6 +4554,15 @@ static int mtk_free_dev(struct mtk_eth *eth)
 	return 0;
 }
 
+static void mtk_stop_reset_work(struct mtk_eth *eth)
+{
+	/* The monitor rearms itself and the TX watchdog can still queue
+	 * a reset. Drain both before taking RTNL, which the reset needs.
+	 */
+	disable_delayed_work_sync(&eth->reset.monitor_work);
+	disable_work_sync(&eth->pending_work);
+}
+
 static int mtk_unreg_dev(struct mtk_eth *eth)
 {
 	int i;
@@ -4584,8 +4593,6 @@ static int mtk_cleanup(struct mtk_eth *eth)
 	mtk_sgmii_destroy(eth);
 	mtk_unreg_dev(eth);
 	mtk_free_dev(eth);
-	cancel_work_sync(&eth->pending_work);
-	cancel_delayed_work_sync(&eth->reset.monitor_work);
 
 	return 0;
 }
@@ -5430,13 +5437,9 @@ static int mtk_probe(struct platform_device *pdev)
 	return 0;
 
 err_unreg_netdev:
+	mtk_stop_reset_work(eth);
 	mtk_unreg_dev(eth);
 err_deinit_ppe:
-	/* A netdev opened while probe was still registering can have queued
-	 * the frame-engine reset worker, which takes rtnl and drives the
-	 * hardware; cancel it before anything below is torn down.
-	 */
-	cancel_work_sync(&eth->pending_work);
 	if (eth->dummy_dev) {
 		netif_napi_del(&eth->tx_napi);
 		netif_napi_del(&eth->rx_napi);
@@ -5461,6 +5464,8 @@ static void mtk_remove(struct platform_device *pdev)
 	struct mtk_mac *mac;
 	int i;
 
+	mtk_stop_reset_work(eth);
+
 	/* stop all devices to make sure that dma is properly shut down */
 	for (i = 0; i < MTK_MAX_DEVS; i++) {
 		if (!eth->netdev[i])

-- 
2.53.0



