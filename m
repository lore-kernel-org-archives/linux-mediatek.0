Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7549E606A33B
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 17:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4PuNDLIV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YmfLTQq/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Sv2Oi0Xz3vp3KoAEXLcIx1HA9YBJR4LC6NpV+RP0sI0=; b=4PuNDLIVeeH9nVvCbjZK2SD7cm
	k7YS84YNJAC5CFiOGV41cNM9wVMyYH8lIeMJuQr9cARxFU1wLrswy37YWDhN7V26PBe8tFqkdPJjE
	eapSsF3wfrNRRT+N19D2er1vITbMMZ9Lo2cod5UKS3z6S920WXuotdod3GcEz8qDDPoI4zTyWNSBE
	jUYpowUp+kOd9ICr7KQkjkDIMgdAL8Zp+SjVcloMq24ixkL4Jd8uhz3jtHAQ5kWXxANnQlMT8diJ+
	zq/2GuoyQIittq9EczF+91J5NZnKbpGHER82joEEXUIq+Q89rqXtEACrPuy1oCsfmcRLNOxpFuE3Z
	mVZdS73Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsRw-0000000EYcP-0tOV;
	Wed, 16 Dec 2026 17:05:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsRv-0000000EYaw-0ARd;
	Wed, 16 Dec 2026 17:05:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AFFEA43F04;
	Wed, 16 Dec 2026 17:05:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797440754;
	b=XcCG9pLa0Pk2AeoNrJugQV16xmb1QfAfjZTPLok8ZaWh9GH0BIEWlNg8r4rXF9xSME+w
	 xtfO7JkCGRD8UwuJOPNx4QL3M3FVl1OHLz3uj8J0qIJpmTsvV2hJWx38aMVYiZaFcGt4l
	 yGwL3fqU4cwo8MiYr9Fw0ukI518fjKO8Z4R9JtMwu2DpIG7+JCNlnY7967pjXlKDkNzXt
	 G4ig5+vtsWA6EeqQxIonA9m1YVE6u8N09y9Pm8kKFh6EiK6Uf20VV2wPmbFQi5EBLBby4
	 qwBIRMgWoXrmNa9KWKDGETQmDLByT03uwAedKiovBi6mFKODtWd15YYCfB/VH3b+rdw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797440754;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Sv2Oi0Xz3vp3KoAEXLcIx1HA9YBJR4LC6NpV+RP0sI0=;
	b=oZJUApL1bLpO8MWa5f3246OTDaYZGf0taN1UX5eDK2qvNPbjs041aTU7usX41UMzmBSB
	 TjcmF3SK4wxRR/rZss47N9GnYMbu2O2V1mCG+/waRyqH33f0D+Lo2terFyS4EJQkEVfnq
	 nPYaJ5iIsyvarLbARQw2akH/LWOSFc8OcO3hqoibtBrlT0OE8ijo2R/JifrTDdMPBEk0B
	 3nN60KzPMnj56B3Ot3Z4QJjiEhfigRxFAiFpkRkjMdJ8tcnuzj2CFiUZCkuf82xWldJej
	 qWI2HeFb1dzPQg2wWFa3TvwJHqTd8MmZjiasZJpfzaTKGr5ZANdZkXllqwlI69nSJsg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EBA111F01565;
	Wed, 16 Dec 2026 17:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440754;
	bh=Sv2Oi0Xz3vp3KoAEXLcIx1HA9YBJR4LC6NpV+RP0sI0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YmfLTQq/MTdwerE0TC9fnVKCI7eCzqv0Oq6qpoVWQ7bvvQFODK9tnE//PSmrTtTxC
	 KdLCwxGMPot9iPcpVtWR8TvUZOKpbRLlRJslQxsX2P3Qbzhqmqb9smx+VXeEpieN/J
	 3eukGE9yXkYtajPNL7Yc4NWkntrWR52FHrphqfgHfQiu8ldVp2Xrad+tDp3ZTG8M4m
	 8GyingWUBxj+5hLxztgcxjCinLtBnpO2wnhcS10ENRl1cC7S8PyUvyPF36GHSgp6pi
	 Hz5Xlc4HyIBsUTL3yVVYsQMLz/RLZtu6ZWOQHNMw/4JDByMFOAWSmPwdjEW5Baf9RL
	 eZHusR6/SZ8rw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 77FFD54820;
	Wed, 16 Dec 2026 17:05:53 +0000 (UTC)
From: Brien Oberstein via B4 Relay <devnull+coderbri.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 12:05:53 -0500
Subject: [PATCH net-next v2 1/2] net: ethernet: mtk_eth_soc: enable the PPE
 MIB cache
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-mtk-ppe-mib-counting-v2-1-9c013ce46845@gmail.com>
References: <20261216-mtk-ppe-mib-counting-v2-0-9c013ce46845@gmail.com>
In-Reply-To: <20261216-mtk-ppe-mib-counting-v2-0-9c013ce46845@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Brien Oberstein <coderbri@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440752; l=4329;
 i=coderbri@gmail.com; h=from:subject:message-id;
 bh=pZRYQkmLFiwP5kQKhJD1dVx+YpT4dO+5yw2SnVTOYeY=;
 b=jYGdfxeURcUvUALPt97/hvUO7YYCLZJeVH+w8yBE4V9EeQKiR4h5lTdxmliAQT1WpCycWRzbx
 QngM7VCSOr0AFyj3+beoad1Bl3F2k8TnBnagxm5aSAYkOFE0DZE1oLW
X-Developer-Key: i=coderbri@gmail.com; a=ed25519;
 pk=21O24+mkya41Nqc3fL/I1otkl/+rxkd8PN7Bikxqfh0=
X-Endpoint-Received: by B4 Relay for coderbri@gmail.com/default with
 auth_id=1844
X-Original-From: Brien Oberstein <coderbri@gmail.com>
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
Reply-To: coderbri@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Brien Oberstein <coderbri@gmail.com>

mtk_ppe_start() means to enable the MIB counter cache, but it passes
MTK_PPE_MIB_CFG_RD_CLR, bit 1 of MIB_CFG, as the value to set in
MIB_CACHE_CTL under the mask of bit 0, its enable bit. The update clears
the enable bit, and bit 1 does not stay set, so the cache has been off
on every SoC with flow accounting since accounting was added.

With the cache off, each packet the PPE forwards takes about 150 ns
longer. On MT7986, a UDP flow routed through the PPE and timed with the
receiving NIC's hardware timestamps took a median 34.262 us with the
cache off and 34.109 us with it on, and every percentile from p10 to p99
moved by 125 to 300 ns. The forwarding rate (tested up to 0.7 Mpps) did
not change, and a flow's packet count stayed exact with the cache on.

Set MTK_PPE_MIB_CACHE_CTL_EN, as intended. MediaTek's own SDK driver
sets bit 0 of this register on every SoC where it counts flows, and
those include every SoC this driver sets up a PPE with accounting for:
MT7622, MT7981, MT7986 and MT7988.

With the cache running, mtk_ppe_stop() has to turn it off, as it does
the entry cache. Otherwise counts still held in the cache outlive the
stop, mtk_ppe_start() sets the enable bit again over a cache that is
still running, and on unbind the cache stays on over a counter table
that is then freed. Switched off at run time, MIB_CACHE_CTL reads 0x6,
bit 2 (MTK_PPE_MIB_CACHE_CTL_FLUSH) set by the hardware, and then 0:
the cache writes itself back as it turns off. The write-back finishes
only while the PPE is enabled: turned off after MTK_PPE_GLO_CFG_EN is
cleared, the cache stays at 0x6 and the wait times out. So once the
PPE is idle, and before it is disabled, clear the enable bit and wait
for bit 2 to clear, and the counts reach the table before anything
can free it. MediaTek's SDK driver never turns this cache off.

The bug was found by an AI coding assistant (Claude) comparing this
driver with MediaTek's SDK driver. It was confirmed by reading the
register back with a loadable module: MIB_CACHE_CTL read 0 on both of
MT7986's PPEs. The latency above was measured by setting and clearing
bit 0 at run time from the same module. With this patch applied,
MIB_CACHE_CTL reads 0x3 on both PPEs (bit 1 is set by the hardware while
the cache runs).

Tested on MT7986 with OpenWrt's 6.12 kernel, with other fixes to this
driver. The disable in mtk_ppe_stop() ran when every frame engine
interface was taken down and brought back up, which stops and starts
the PPEs with no reset between: MIB_CACHE_CTL read 0 on both PPEs while
down, with no timeout, and 0x3 again after. It read 0x3 again after an
FE reset too. Build-tested on net-next (arm64, W=1, no new
warnings). No kernel selftest covers this hardware. The patch and
this message were written with Claude.

Fixes: 3fbe4d8c0e53 ("net: ethernet: mtk_eth_soc: ppe: add support for flow accounting")
Signed-off-by: Brien Oberstein <coderbri@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_ppe.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
index 244522cb93d1..0601be5a8997 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
@@ -1098,7 +1098,7 @@ void mtk_ppe_start(struct mtk_ppe *ppe)
 		ppe_m32(ppe, MTK_PPE_MIB_CFG, MTK_PPE_MIB_CFG_RD_CLR,
 			MTK_PPE_MIB_CFG_RD_CLR);
 		ppe_m32(ppe, MTK_PPE_MIB_CACHE_CTL, MTK_PPE_MIB_CACHE_CTL_EN,
-			MTK_PPE_MIB_CFG_RD_CLR);
+			MTK_PPE_MIB_CACHE_CTL_EN);
 	}
 }
 
@@ -1131,6 +1131,17 @@ int mtk_ppe_stop(struct mtk_ppe *ppe)
 	if (mtk_ppe_wait_busy(ppe))
 		return -ETIMEDOUT;
 
+	if (ppe->accounting) {
+		/* the counter cache writes its counts back to the table as it
+		 * turns off, and finishes only while the PPE is enabled
+		 */
+		ppe_clear(ppe, MTK_PPE_MIB_CACHE_CTL, MTK_PPE_MIB_CACHE_CTL_EN);
+		if (readl_poll_timeout(ppe->base + MTK_PPE_MIB_CACHE_CTL, val,
+				       !(val & MTK_PPE_MIB_CACHE_CTL_FLUSH),
+				       20, MTK_PPE_WAIT_TIMEOUT_US))
+			dev_err(ppe->dev, "PPE MIB cache flush timed out");
+	}
+
 	/* disable offload engine */
 	ppe_clear(ppe, MTK_PPE_GLO_CFG, MTK_PPE_GLO_CFG_EN);
 	ppe_w32(ppe, MTK_PPE_FLOW_CFG, 0);

-- 
2.53.0



