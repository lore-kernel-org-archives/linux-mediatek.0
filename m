Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FDE606A32D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 15:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0EH48Pvu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keAVmCp1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Dh8HJJVBoBi2iUQOOD1nbtbNSBmQdQJaiYrn/pQkTNE=; b=0EH48PvuArOXd/nWhq2sAjZy7s
	5/JK9qnlI8oMf+Kd3+zw79Aiey9Zni4JnMxOadIXGHY/JZ884uW8pXKB8WLKhTqy0UGH7ueUndz4A
	e8CWMe/SNqY3sRVqjVALhynS44u/Evk6w+gSLJnSvrvYNOY220plPEYauyIXnv7Mo/wpJ1dDjuLyK
	trgU5OV5caV94bTcNkLkkb/qg6Lm8u9MPPmlmyA5BNGw243qIsBpjIWNZ2gmXjLKYdnYn0pXOzuQ1
	bJNbf6K4Y79TNBrtiSb1TBQ0i8dMx62RWNZAkIJvpHVuqErzbc4V67ykFtlKB7HQTsaPZ+upXFnhF
	69iwHQAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK07-0000000CX5j-0sQT;
	Wed, 09 Dec 2026 15:54:39 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK01-0000000CWxN-2Y0i;
	Wed, 09 Dec 2026 15:54:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0DF376263D;
	Wed,  9 Dec 2026 15:54:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796831672;
	b=Sbh4iWu7n/xctsg30x9LbBirwHvR172P181kruhb5o52cAuVxwd1fv9VJTnttBZQaxGC
	 zmHUK7KTGmER7UBDXtqDiMLNsVTnznqM7wFtmxWwr3SpyfNZtdlqrJMf4058xNvmFHYvs
	 jIdPUSk41lQFuxdXTxIzewt4YZyrbhNqufZyCt7ILiFghXp5FqUroUALMP+TkLyqM4heQ
	 h8INK6aS8PeHHniUH4CzSB1FUmEYSxWtSi6rhx6qgfjQdItlSGPN8ExhguHSI90FJ1ZHg
	 VZC7YLS3weFbCgO6qz3ZA/Cm3RofvPPaOQm7MkIDIy24GWs+/V+jnybVXlB6LH7Tx/w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796831672;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Dh8HJJVBoBi2iUQOOD1nbtbNSBmQdQJaiYrn/pQkTNE=;
	b=iBUWekzFB6IvJ+juT+RfSA0qDpDrEA2Fmg07YXXL6tB0LXcTznlLFkFeFXfVGN3s4chK
	 kZYfpcrwwoPoST7RbJpMWzKgGNmkvE7/1f9yntqhmfSdRLUF68xyy4kFnyxNlA4lgqnR8
	 2uY8MrF4sCvaK8AclO1ZXE+1BpIF28bNTMBQV7fC/ZM77/ZUn3cbcKHlKs+dtj+XVCK9C
	 iNO+4JT06+pc4SVaLTNnSXKS96ycL5RIljAhOEcI4wEhqWWTAIznWqFh6Yq0rZQIV+M7M
	 ssF32phGmywFlZlZIWxI8Ci3XFDnU6KbmTybpEB1M/Mt24Lre9+Cm3DJZT0i7ir09FA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 54C411F00A11;
	Wed,  9 Dec 2026 15:54:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831672;
	bh=Dh8HJJVBoBi2iUQOOD1nbtbNSBmQdQJaiYrn/pQkTNE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=keAVmCp1jf1c4Ard+Dc0F+vr+gw8Y76XCoA8vC5Mx02ZUrIfGcy5rQLVfEVVTBKUo
	 1oKJ5E65OdoSXGfMRbgoXyFHhY2jtZhPIlQ44x4VquZFDDp0HGqv7GJhO0XKtbUQtJ
	 +I1fwsPBtuDNr1er5/oAXqmP2iwrxHrFVRW2kbPmitwDX+G34dgSYnBZcxxuRwMaLU
	 /M5MWegx1nmAyvauZeSLEe5Q0RRnARlHsJXb1OeyX/9PPbspXwe3HyHzYeHagqv5Ma
	 2xqMp7qnghdx6WH6V8txM6nd1E9qRBt3+I0CJsTnxG4A+iVY0MwRsW1bb8N7s/9mzF
	 h5I1u9yyyeUKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D5CC351A1B;
	Wed,  9 Dec 2026 15:54:29 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 15:54:27 +0000
Subject: [PATCH RFC net-next v2 3/3] net: ethernet: mtk_eth_soc: expose the
 MT7620 CPU GDM1 counters
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-mt7620-ethernet-rfc-20261208-v2-3-e714c1853dd7@gmail.com>
References: <20261209-mt7620-ethernet-rfc-20261208-v2-0-e714c1853dd7@gmail.com>
In-Reply-To: <20261209-mt7620-ethernet-rfc-20261208-v2-0-e714c1853dd7@gmail.com>
To: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Russell King <linux@armlinux.org.uk>
Cc: devicetree@vger.kernel.org, Ho Jie Feng <hjf3108@gmail.com>, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796831668; l=8487;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=Z6LAW3GTQ7PW1L0ruE9IyfZU9uF/phvbHM+3HDZwLPs=;
 b=HU1Y0C3ngBrqF1302ZTWuxBrRpX53QKXt8mPFEN7KjgML8mGsF5u3RinhIwZT0za62jaItyg8
 VbZZBYaOg3XCMmORrgWXFc8UHSbelesvrkuoJiCM+sOBnh7IFODZstG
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

The MT7620 conduit only reports software interface counters. Its CPU
GDM1 MIB uses different offsets from NETSYS, so the generic hardware
statistics path would read unrelated registers, and the switch port MIB
does not account for frames the frame engine drops for checksum or
length errors.

Add the twelve CPU GDM1 counters to ethtool: bytes, packets, TX skips
and collisions, RX overflow, FCS, length and checksum errors, and flow
control frames. The rtnetlink counters stay in software.

The registers are 32 bits wide and clear on read. Accumulate them in
the existing 64-bit statistics under the statistics lock, poll them
once per second while the conduit is open, and serialise ethtool reads
with that worker. Cancel the worker before DMA is shut down, drain the
counters on close and before a forced frame engine reset, and return
the cached totals while the interface is down or resetting.

Link: https://w.electrodragon.com/w/images/5/51/MT7620_ProgrammingGuide_20121101.pdf
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 99 +++++++++++++++++++++++++----
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  1 +
 2 files changed, 86 insertions(+), 14 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 742a63101b58..eb3119efa109 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -267,6 +267,28 @@ static const struct mtk_ethtool_stats {
 	MTK_ETHTOOL_XDP_STAT(tx_xdp_xmit_errors),
 };
 
+#define MT7620_MIB_STAT(x, reg) \
+	{ #x, offsetof(struct mtk_hw_stats, x) / sizeof(u64), reg }
+
+static const struct {
+	char str[ETH_GSTRING_LEN];
+	u16 offset;
+	u16 reg;
+} mt7620_mib[] = {
+	MT7620_MIB_STAT(tx_bytes, 0x00),
+	MT7620_MIB_STAT(tx_packets, 0x04),
+	MT7620_MIB_STAT(tx_skip, 0x08),
+	MT7620_MIB_STAT(tx_collisions, 0x0c),
+	MT7620_MIB_STAT(rx_bytes, 0x20),
+	MT7620_MIB_STAT(rx_packets, 0x24),
+	MT7620_MIB_STAT(rx_overflow, 0x28),
+	MT7620_MIB_STAT(rx_fcs_errors, 0x2c),
+	MT7620_MIB_STAT(rx_short_errors, 0x30),
+	MT7620_MIB_STAT(rx_long_errors, 0x34),
+	MT7620_MIB_STAT(rx_checksum_errors, 0x38),
+	MT7620_MIB_STAT(rx_flow_control_packets, 0x3c),
+};
+
 static const char * const mtk_clks_source_name[] = {
 	"ethif",
 	"sgmiitop",
@@ -1187,15 +1209,18 @@ void mtk_stats_update_mac(struct mtk_mac *mac)
 	struct mtk_hw_stats *hw_stats = mac->hw_stats;
 	struct mtk_eth *eth = mac->hw;
 
-	/* MT7620 uses a different MIB layout. The conduit keeps software
-	 * netdev counters.
-	 */
-	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
-		return;
-
 	u64_stats_update_begin(&hw_stats->syncp);
 
-	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7628)) {
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620)) {
+		u64 *data = (u64 *)hw_stats;
+		int i;
+
+		/* Read the CPU GDM1 clear-on-read counters. */
+		for (i = 0; i < ARRAY_SIZE(mt7620_mib); i++)
+			data[mt7620_mib[i].offset] +=
+				mtk_r32(eth, eth->soc->reg_map->gdm1_cnt +
+					mt7620_mib[i].reg);
+	} else if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7628)) {
 		hw_stats->tx_packets += mtk_r32(mac->hw, MT7628_SDM_TPCNT);
 		hw_stats->tx_bytes += mtk_r32(mac->hw, MT7628_SDM_TBCNT);
 		hw_stats->rx_packets += mtk_r32(mac->hw, MT7628_SDM_RPCNT);
@@ -1270,6 +1295,24 @@ static void mtk_stats_update(struct mtk_eth *eth)
 	}
 }
 
+static void mt7620_stats_read(struct mtk_eth *eth)
+{
+	struct mtk_hw_stats *stats = eth->mac[0]->hw_stats;
+
+	spin_lock_bh(&stats->stats_lock);
+	mtk_stats_update_mac(eth->mac[0]);
+	spin_unlock_bh(&stats->stats_lock);
+}
+
+static void mt7620_stats_poll(struct work_struct *work)
+{
+	struct mtk_eth *eth = container_of(work, struct mtk_eth,
+					 mt7620_stats_work.work);
+
+	mt7620_stats_read(eth);
+	schedule_delayed_work(&eth->mt7620_stats_work, HZ);
+}
+
 static void mtk_get_stats64(struct net_device *dev,
 			    struct rtnl_link_stats64 *storage)
 {
@@ -3812,8 +3855,12 @@ static int mtk_open(struct net_device *dev)
 	phylink_start(mac->phylink);
 	netif_tx_start_all_queues(dev);
 
-	if (mtk_is_netsys_v2_or_greater(eth) ||
-	    MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620)) {
+		schedule_delayed_work(&eth->mt7620_stats_work, HZ);
+		return 0;
+	}
+
+	if (mtk_is_netsys_v2_or_greater(eth))
 		return 0;
 
 	if (mtk_uses_dsa(dev) && !eth->prog) {
@@ -3868,6 +3915,7 @@ static void mtk_stop_dma(struct mtk_eth *eth, u32 glo_cfg)
 		break;
 	}
 	if (i == 10 && MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620)) {
+		mt7620_stats_read(eth);
 		reset_control_assert(eth->rst_fe);
 		usleep_range(60, 120);
 		reset_control_deassert(eth->rst_fe);
@@ -3892,6 +3940,9 @@ static int mtk_stop(struct net_device *dev)
 	if (!refcount_dec_and_test(&eth->dma_refcnt))
 		return 0;
 
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
+		cancel_delayed_work_sync(&eth->mt7620_stats_work);
+
 	for (i = 0; i < MTK_MAX_DEVS; i++)
 		mtk_gdm_config(eth, i, MTK_GDMA_DROP_ALL);
 
@@ -3907,6 +3958,9 @@ static int mtk_stop(struct net_device *dev)
 		mtk_stop_dma(eth, eth->soc->reg_map->qdma.glo_cfg);
 	mtk_stop_dma(eth, eth->soc->reg_map->pdma.glo_cfg);
 
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
+		mt7620_stats_read(eth);
+
 	mtk_dma_free(eth);
 
 	for (i = 0; i < ARRAY_SIZE(eth->ppe); i++)
@@ -4754,7 +4808,7 @@ static void mtk_get_drvinfo(struct net_device *dev,
 	strscpy(info->driver, mac->hw->dev->driver->name, sizeof(info->driver));
 	strscpy(info->bus_info, dev_name(mac->hw->dev), sizeof(info->bus_info));
 	info->n_stats = MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620) ?
-			0 : ARRAY_SIZE(mtk_ethtool_stats);
+			ARRAY_SIZE(mt7620_mib) : ARRAY_SIZE(mtk_ethtool_stats);
 }
 
 static u32 mtk_get_msglevel(struct net_device *dev)
@@ -4789,8 +4843,12 @@ static void mtk_get_strings(struct net_device *dev, u32 stringset, u8 *data)
 	struct mtk_mac *mac = netdev_priv(dev);
 	int i;
 
-	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620))
+	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620)) {
+		if (stringset == ETH_SS_STATS)
+			for (i = 0; i < ARRAY_SIZE(mt7620_mib); i++)
+				ethtool_puts(&data, mt7620_mib[i].str);
 		return;
+	}
 
 	switch (stringset) {
 	case ETH_SS_STATS: {
@@ -4810,7 +4868,8 @@ static int mtk_get_sset_count(struct net_device *dev, int sset)
 	struct mtk_mac *mac = netdev_priv(dev);
 
 	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620))
-		return sset == ETH_SS_STATS ? 0 : -EOPNOTSUPP;
+		return sset == ETH_SS_STATS ? ARRAY_SIZE(mt7620_mib) :
+					     -EOPNOTSUPP;
 
 	switch (sset) {
 	case ETH_SS_STATS: {
@@ -4850,9 +4909,20 @@ static void mtk_get_ethtool_stats(struct net_device *dev,
 	unsigned int start;
 	int i;
 
-	/* MT7620 has no NETSYS MIB block; rtnetlink uses software counters. */
-	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620))
+	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_SOC_MT7620)) {
+		if (netif_running(dev) && netif_device_present(dev) &&
+		    !test_bit(MTK_RESETTING, &mac->hw->state))
+			mt7620_stats_read(mac->hw);
+
+		data_src = (u64 *)hwstats;
+		do {
+			start = u64_stats_fetch_begin(&hwstats->syncp);
+			for (i = 0; i < ARRAY_SIZE(mt7620_mib); i++)
+				data[i] = data_src[mt7620_mib[i].offset];
+		} while (u64_stats_fetch_retry(&hwstats->syncp, start));
+
 		return;
+	}
 
 	if (unlikely(test_bit(MTK_RESETTING, &mac->hw->state)))
 		return;
@@ -5371,6 +5441,7 @@ static int mtk_probe(struct platform_device *pdev)
 	eth->rx_dim.mode = DIM_CQ_PERIOD_MODE_START_FROM_EQE;
 	INIT_WORK(&eth->rx_dim.work, mtk_dim_rx);
 	INIT_DELAYED_WORK(&eth->reset.monitor_work, mtk_hw_reset_monitor_work);
+	INIT_DELAYED_WORK(&eth->mt7620_stats_work, mt7620_stats_poll);
 
 	eth->tx_dim.mode = DIM_CQ_PERIOD_MODE_START_FROM_EQE;
 	INIT_WORK(&eth->tx_dim.work, mtk_dim_tx);
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index 45f4b4ed877e..d33fd82cb704 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -1355,6 +1355,7 @@ struct mtk_eth {
 	struct rhashtable		flow_table;
 
 	struct bpf_prog			__rcu *prog;
+	struct delayed_work		mt7620_stats_work;
 
 	struct {
 		struct delayed_work monitor_work;

-- 
2.53.0



