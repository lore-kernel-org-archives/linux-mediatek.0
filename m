Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BECAC606A31A
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 21:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WGywHXvW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omjnSrJX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V6leOKLFl5Yvhv6K5ffPudd9RJZebbUfxynE0Usxfts=; b=WGywHXvWV2fi0uO/prtXFdg9mb
	mFJERu2MXi2tqDYlGf/3FS0FaJGXJ+RN7bhdzyl1UmS65F20rcJhfmyKciI0ZiZGVdSTt0XX6o7bX
	2BMs4jfEY/57imdyPKzUzu6qicv8vgPf7fiuxx4YBa2eDZFMPn9131ZcE1jzAF7OMxN9m3G2SupC3
	3MW3apFIKAOEhgngvDJzeMpiFdnnPjZBDVwzDY3N7m/QgkgUEmn9vh+LLahybegHWtepNRizxU0ik
	TtlyDMETs39/4uQ+uM3QMbHdcokuOChykU1boqRoZo3GQcw1RmMeEAERgs9ww2u4gDCBDTiOm9vZf
	SX3t4m+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcUnu-00000003fk0-1I9p;
	Sat, 12 Dec 2026 21:38:54 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcUnT-00000003fMl-2pz4;
	Sat, 12 Dec 2026 21:38:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1CC58611BC;
	Sat, 12 Dec 2026 21:38:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797111506;
	b=wqY9jS3cPmZ9Tsiga68C5CYm31RA3qAbdUekg0mgBtdLW56tHBi7hA/YevpspPFL8pqb
	 x/WlYmTpqNSXt+fX2IG4iNZyQXvjIwIR06R9Xwa8Y0gB2Xe33C82ts3UT5w4DA1aiJKsk
	 2hyE78h26+4VY5OQrpnxLl1sRiembgEvVn+ID2/uZkQDY+PuBo/prRKjx/i7Jjxfn7+Xt
	 tc6yZt50ZJm4TtdpIUaRNkOv5SBX6hPqhvMr9dLmCQGbuy5b48rbNnSqNcNp7SaGVjEah
	 FqCBopADtyYCaEYvKLVoCqSCDx9XSJIOn2d5Q8vCAG3rl5noIPK+nlgZu0wFZj1HfEw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797111506;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V6leOKLFl5Yvhv6K5ffPudd9RJZebbUfxynE0Usxfts=;
	b=M8C9X35nNY22YVSaJSxqUaSNABnQ3v3f6irJ2k8IpZIEwek5oaEKBIo9OITSZMhaOeda
	 de9rhPK9H3n4Lwz5xhg9i0Qngc+8PrLg35Rur8la1/ue01VZYWCD2N+TVDpBdmOGTquZ/
	 COBOhDos7lRonW5SbHcvo1xD4W/Jp2PoEa8y7SOY4bISTSrI2WEhrAi64FNrTszyKaMUl
	 0nDxVaTNZIMnRWfqAbtUIGBYVO792ee0rUaRlZt9lQjZXgze6+MgdpeA0xKBeAtpv4aBO
	 FoA/hB5gvh0RmrH+Q2EP+tnf1d0XD5419iEQ2trmQ2ie28p8IWQD3HYp+OY2Q+ePE1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 037CC1F0156C;
	Sat, 12 Dec 2026 21:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797111506;
	bh=V6leOKLFl5Yvhv6K5ffPudd9RJZebbUfxynE0Usxfts=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=omjnSrJXWMxHza4eT9P5wCj9N6DYCnEFMTtjTwruMNN6R9oR4E1qxhoc+mcuffP0Z
	 20drUQVd438bnJC37XcsIgdrpb4/ucS+11IpoEstpOTgemjNT6LUYNJQEMysB9/7Hf
	 gkUUmlB+HBN6qsrByfmqkFDxmb8v8oUrAKISfRJomaOcN24a1sCKRfwq9jV0ZyScJj
	 ZFzSIDBgNEOTnFEreTnPGR/NUoA55Zsdhyt3M3yogJfZvAv0HGwXi5ImLShDebpqiH
	 ThFwAlt1idIAmSPFAYvOuBu8x4CUzD6HmWPjHD97iA8TPks+or+YkM1RT1E2XBxnHy
	 KPWIOoAD0M0Ig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 820CE530CE;
	Sat, 12 Dec 2026 21:38:24 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 21:38:20 +0000
Subject: [PATCH RFC net-next v4 3/8] net: ethernet: mtk_eth_soc: carry
 MT7620 DSA ports in DMA descriptors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-mt7620-dsa-rfc-draft-20261208-v4-3-a2e0513944e9@gmail.com>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
In-Reply-To: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
 SkyLake Huang <SkyLake.Huang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, 
 "Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, 
 Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797111502; l=6797;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=MsMAfZ1+wdusZ1poh6yJcdDK2KotxAxjn/IttG/pcHE=;
 b=/vQ6SvGPCxZJ5pMlGqrs0RiB+LxXRyLOYYZadjClV/fiCJAClh2SBzNiJnjvxslpokHYwJo1M
 f+nZ6s79Mb6BxDeQko6RqwPUxS61vpATCjEaDtWwWwAsokv1iCj6WEV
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

Translate between the mtk-oob tagger's METADATA_HW_PORT_MUX metadata
and the MT7620 DMA descriptors: write the destination port map to TXD4
and attach the source port reported in RXD4 on receive.

Move the allocation of the per-port metadata destinations into a
helper and call it before the PHY is connected and DMA is started, so
that a failed allocation is unwound like any other open failure. The
condition for the existing NETSYS v1 hardware untagging path is
unchanged. MT7620 allocates them at probe time, before the conduit is
registered.

Keep the destination on transmitted skbs so the metadata survives
until the driver's transmit path.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 95 +++++++++++++++++++++++------
 1 file changed, 78 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 28873d398cbd..ca513af1df3d 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -33,6 +33,8 @@
 #include "mtk_eth_soc.h"
 #include "mtk_wed.h"
 
+static bool mtk_uses_mtk_oob(struct net_device *dev);
+
 static int mtk_msg_level = -1;
 module_param_named(msg_level, mtk_msg_level, int, 0);
 MODULE_PARM_DESC(msg_level, "Message level (-1=defaults,0=none,...,16=all)");
@@ -137,7 +139,10 @@ static const struct mtk_reg_map mt7620_reg_map = {
 #define MT7620_GDMA_STRPCRC	BIT(16)
 #define MT7620_GDMA_CSUM_EN	GENMASK(22, 20)
 #define MT7620_PDMA_BT_16DWORDS	(2 << 4)
+#define MT7620_TX_DMA_FP_BMAP	GENMASK(27, 20)
+#define MT7620_TX_DMA_LAST_PORT	5
 #define MT7620_RX_DMA_L4_VALID	BIT(23)
+#define MT7620_RX_DMA_SP		GENMASK(21, 19)
 
 static const struct mtk_reg_map mt7986_reg_map = {
 	.tx_irq_mask		= 0x461c,
@@ -1694,6 +1699,17 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 	int i, n_desc = 1;
 	int queue = skb_get_queue_mapping(skb);
 	int k = 0;
+	u32 pdma_txd4 = 0;
+
+	if (MTK_HAS_CAPS(soc->caps, MTK_SOC_MT7620) &&
+	    mtk_uses_mtk_oob(dev)) {
+		struct metadata_dst *md_dst = skb_metadata_dst(skb);
+
+		if (md_dst && md_dst->type == METADATA_HW_PORT_MUX &&
+		    md_dst->u.port_info.port_id <= MT7620_TX_DMA_LAST_PORT)
+			pdma_txd4 = FIELD_PREP(MT7620_TX_DMA_FP_BMAP,
+					       BIT(md_dst->u.port_info.port_id));
+	}
 
 	txq = netdev_get_tx_queue(dev, queue);
 	itxd = ring->next_free;
@@ -1710,6 +1726,8 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 		return -ENOMEM;
 
 	mtk_tx_set_dma_desc(dev, itxd, &txd_info);
+	if (MTK_HAS_CAPS(soc->caps, MTK_SOC_MT7620))
+		WRITE_ONCE(itxd_pdma->txd4, pdma_txd4);
 
 	itx_buf->flags |= MTK_TX_FLAGS_SINGLE0;
 	itx_buf->mac_id = mac->id;
@@ -1754,6 +1772,8 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 				goto err_dma;
 
 			mtk_tx_set_dma_desc(dev, txd, &txd_info);
+			if (MTK_HAS_CAPS(soc->caps, MTK_SOC_MT7620) && new_desc)
+				WRITE_ONCE(txd_pdma->txd4, pdma_txd4);
 
 			tx_buf = mtk_desc_to_tx_buf(ring, txd,
 						    soc->tx.desc_size);
@@ -2486,6 +2506,17 @@ static int mtk_poll_rx(struct napi_struct *napi, int budget,
 			dev_sw_netstats_rx_add(netdev, skb->len);
 		skb->protocol = eth_type_trans(skb, netdev);
 
+		if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620) &&
+		    mtk_uses_mtk_oob(netdev)) {
+			unsigned int port;
+
+			port = FIELD_GET(MT7620_RX_DMA_SP, trxd.rxd4);
+			if (port < ARRAY_SIZE(eth->dsa_meta) &&
+			    eth->dsa_meta[port])
+				skb_dst_set_noref(skb,
+						  &eth->dsa_meta[port]->dst);
+		}
+
 		/* When using VLAN untagging in combination with DSA, the
 		 * hardware treats the MTK special tag as a VLAN and untags it.
 		 */
@@ -3733,6 +3764,16 @@ static bool mtk_uses_dsa(struct net_device *dev)
 #endif
 }
 
+static bool mtk_uses_mtk_oob(struct net_device *dev)
+{
+#if IS_ENABLED(CONFIG_NET_DSA)
+	return netdev_uses_dsa(dev) &&
+	       dev->dsa_ptr->tag_ops->proto == DSA_TAG_PROTO_MTK_OOB;
+#else
+	return false;
+#endif
+}
+
 static int mtk_device_event(struct notifier_block *n, unsigned long event, void *ptr)
 {
 	struct mtk_mac *mac = container_of(n, struct mtk_mac, device_notifier);
@@ -3786,15 +3827,44 @@ static int mtk_max_gmac_mtu(struct mtk_eth *eth)
 	return max_mtu;
 }
 
+static int mtk_dsa_metadata_init(struct mtk_eth *eth)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(eth->dsa_meta); i++) {
+		struct metadata_dst *md_dst = eth->dsa_meta[i];
+
+		if (md_dst)
+			continue;
+
+		md_dst = metadata_dst_alloc(0, METADATA_HW_PORT_MUX,
+					    GFP_KERNEL);
+		if (!md_dst)
+			return -ENOMEM;
+
+		md_dst->u.port_info.port_id = i;
+		eth->dsa_meta[i] = md_dst;
+	}
+
+	return 0;
+}
+
 static int mtk_open(struct net_device *dev)
 {
 	struct mtk_mac *mac = netdev_priv(dev);
 	struct mtk_eth *eth = mac->hw;
 	struct mtk_mac *target_mac;
-	int i, err, ppe_num, mtu;
+	int err, ppe_num, mtu;
 
 	ppe_num = eth->soc->ppe_num;
 
+	if (!mtk_is_netsys_v2_or_greater(eth) &&
+	    (mtk_uses_dsa(dev) || mtk_uses_mtk_oob(dev)) && !eth->prog) {
+		err = mtk_dsa_metadata_init(eth);
+		if (err)
+			return err;
+	}
+
 	err = phylink_of_phy_connect(mac->phylink, mac->of_node, 0);
 	if (err) {
 		netdev_err(dev, "%s: could not attach PHY: %d\n", __func__,
@@ -3862,22 +3932,7 @@ static int mtk_open(struct net_device *dev)
 	if (mtk_is_netsys_v2_or_greater(eth))
 		return 0;
 
-	if (mtk_uses_dsa(dev) && !eth->prog) {
-		for (i = 0; i < ARRAY_SIZE(eth->dsa_meta); i++) {
-			struct metadata_dst *md_dst = eth->dsa_meta[i];
-
-			if (md_dst)
-				continue;
-
-			md_dst = metadata_dst_alloc(0, METADATA_HW_PORT_MUX,
-						    GFP_KERNEL);
-			if (!md_dst)
-				return -ENOMEM;
-
-			md_dst->u.port_info.port_id = i;
-			eth->dsa_meta[i] = md_dst;
-		}
-	} else {
+	if (!mtk_uses_dsa(dev) || eth->prog) {
 		/* Hardware DSA untagging and VLAN RX offloading need to be
 		 * disabled if at least one MAC does not use DSA.
 		 */
@@ -5295,6 +5350,9 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 	eth->netdev[id]->netdev_ops = &mtk_netdev_ops;
 	eth->netdev[id]->base_addr = (unsigned long)eth->base;
 
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7620))
+		netif_keep_dst(eth->netdev[id]);
+
 	eth->netdev[id]->hw_features = eth->soc->hw_features;
 	if (eth->hwlro)
 		eth->netdev[id]->hw_features |= NETIF_F_LRO;
@@ -5673,6 +5731,9 @@ static int mtk_probe(struct platform_device *pdev)
 			err = -EINVAL;
 			goto err_unreg_netdev;
 		}
+		err = mtk_dsa_metadata_init(eth);
+		if (err)
+			goto err_unreg_netdev;
 	}
 
 	for (i = 0; i < MTK_MAX_DEVS; i++) {

-- 
2.53.0



