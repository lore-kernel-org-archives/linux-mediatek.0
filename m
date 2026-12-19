Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847BC607B0FA
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 12:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d1zUm+cU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O750GfVP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:Reply-To:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:To:In-Reply-To:References:Message-Id:Content-Type:
	MIME-Version:Subject:Date:From:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/3stTEqiSEtZRv6gUQncXidi23wJ1u89BlvgNvxPEb0=; b=d1zUm+cUFGpByty4rOeDDy8AdV
	lvbAtGtA/bxVRwJlzK2d++4IGQjmJtmMVa1+5iN+BiexuPdsaJ9/39CBAgdFu1uFMD7osfRufR2Vn
	paSvhk/95wNHkKPv/52IgRh+IL4l0fvi7X2yMte2H6EbxeketD4Z42aWOszlXnfcHhbgf2hcUkB1Y
	auz7sjYXuSaMp74zFuMEmLOf3/WaXcMjoujAOcAZXzDFEMaS3Gtaw7SkANIPa7QXNxmDTMDx6ydWl
	FcLXgQO7/7FODmPYReAufzrm6hghWugtG7rk9N6sD2/oo185PwGVyvG4gs9SagBIer7UDTB3jlnp2
	YAKHRMYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xetCF-00000004li0-17w5;
	Sat, 19 Dec 2026 12:05:56 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xetBh-00000004lT0-0ySP;
	Sat, 19 Dec 2026 12:05:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 441BF42E17;
	Sat, 19 Dec 2026 12:05:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797681920;
	b=RcJ2vkN5h4tyQUEvreegDGWJInev1Cm3xa42jqtPGjsT+mTrFuHr6Z/aXh5aYsTxwkQU
	 t86tG6hzaF+sJhSnwGW81wlv23dJ/IU6MZ77kDYlqV50fTyefxcubI7VkGPAQ7a2+QY1G
	 fZnhCxWl366p+4CnkJx/oQ59amT1qNqjZIFK/sHxu2IS5O7l0Qm1HNdJOxq0q794CpHKf
	 kw+AbPbDkgLzP7p/Nh6q0EzvsarkfB50oFtRYNSMPsO8AtQS5TQbPL9LLe8xTaqWS36XP
	 3LZqqIkJPjnAi517fHJ3kFX17N3FN6ii0nLosfxnxad9DEiw/917x0vbkxqFJcwgDXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797681920;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/3stTEqiSEtZRv6gUQncXidi23wJ1u89BlvgNvxPEb0=;
	b=Y12e/Bq4QugpJCSyAMpSspmtHLuu73Ryc+iBL7Ig3NDxTzDjh9RDdXhvwtnmArMwATJF
	 lVCji+rrFIReqWhb7E+xWs4PzGsmnW7WNRMFoMcmi2UIuv0dPGrAIpdUDzQLPiocWxFLC
	 UuR1ZTSPk9zwZr+SQXyfKxGkAICdufDw5I0+vvAHx0CyBgfVLI1cYEv4DTdmjZiTrm7yO
	 0u+J6d8dDUOpxwVscv8zlRvs37foDrzFqCZ+S2yS+P1puUE82XJpk8a8bxUZsZKHUMryD
	 nVSi65Ps/102VVILVWZLxeSVpKXK0SazUJRaAM69dgDQP2uK/Z0+cEJckAnK78DFurw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 716321F000DD;
	Sat, 19 Dec 2026 12:05:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681920;
	bh=/3stTEqiSEtZRv6gUQncXidi23wJ1u89BlvgNvxPEb0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O750GfVPWZ0et21vbeXtJNe97SqAuzkJaUFAaYCBR15vSozzI++rR5Z9xCAFIlf9b
	 R23Bd9vlonPLl0gzRux2N65RFcagVMbdZOW6AUblB11Q/r8VVJMSrgNnghblI08ry9
	 RNNwcujBqBG9ENQVvNW/RjCjhtC/w0uVB4iVJFk+oWYRe89l4+aKkfcLoIsxTSxDNW
	 8HWmkRu2SMlae0xLAMdhucE5vLUcb8QDFJh2tor2YhE7S8mFvfE6naTdLrvj5hpU/S
	 ahvOghR/s/hE4uO41xHD6UrosNd1ADILGeY/fuc0hNTnJU6gWj9IA49RhxzntyVOIA
	 2oTOSovZ642ow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF70555873;
	Sat, 19 Dec 2026 12:05:18 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 12:05:13 +0000
Subject: [PATCH net v2 4/8] net: ethernet: mtk_eth_soc: drain reset work
 before teardown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-mtk-eth-resource-fixes-v2-4-0723d5df86db@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797681915; l=2950;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=PoExLSUMz3vraPiq7dD5scnQdrZfa9AsUEZK8VJw86c=;
 b=XsFLOkGoFhZuzKo70BTeku3hIQ8NvPYEhXMKTF8lOyTpOCVtvV8rf5R23SjA5hmY1TESSReB4
 0sYh7fjOa9MB3NCN0axr6GjpQh69ZAaAAee+n/+dXISBthtkHyoBAoP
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
index 71d1e05d4bc5..455235ce3c83 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -4529,6 +4529,15 @@ static int mtk_free_dev(struct mtk_eth *eth)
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
@@ -4563,8 +4572,6 @@ static int mtk_cleanup(struct mtk_eth *eth)
 	mtk_sgmii_destroy(eth);
 	mtk_unreg_dev(eth);
 	mtk_free_dev(eth);
-	cancel_work_sync(&eth->pending_work);
-	cancel_delayed_work_sync(&eth->reset.monitor_work);
 
 	return 0;
 }
@@ -5407,13 +5414,9 @@ static int mtk_probe(struct platform_device *pdev)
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
@@ -5439,6 +5442,8 @@ static void mtk_remove(struct platform_device *pdev)
 	struct mtk_mac *mac;
 	int i;
 
+	mtk_stop_reset_work(eth);
+
 	/* stop all devices to make sure that dma is properly shut down */
 	for (i = 0; i < MTK_MAX_DEVS; i++) {
 		if (!eth->netdev[i])

-- 
2.53.0



