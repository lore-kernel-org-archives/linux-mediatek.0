Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2723606A31F
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 17:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t8R6AwM0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KykZrW7t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DTaWU23mT/0HFVdQY+E8j8+E8OVJoHi/rOjDtCwAyyU=; b=t8R6AwM0NTv4D4
	AXYAdkEfgV31WJhlnmEfh2aSCssMVH29B+DiYWLj6Y69EVpGDYUIz/dbSPOz4weDswRDn+0Y1e95n
	Uetzz32PqhD/MlXWWUiE2Cg/VsmP6KJO8k2WOcPAwwyY8VxwcSGDEtAQDqiUEsRRLtD2+KgI+4+5J
	BFkL7Z4cErGPUNJ11mp7A2unilVTedIYhcZRfWiSBwvoRxJmdEWixuWi3X/8Vw4AGDj416qC8RtBZ
	pNk9E6pBs5qUjRQRZGAna0/9WE33zqC7PnnllTPA57o28fzDevDbQdoXtbITXLtMdkuyzlreU1OYC
	ScPL9qESk7stfUUwh6Fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTx-00000002hlw-1SB5;
	Sat, 05 Dec 2026 17:23:33 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTq-00000002hdJ-1vMW
	for linux-mediatek@lists.infradead.org;
	Sat, 05 Dec 2026 17:23:31 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3b402824d07so1283779a91.1
        for <linux-mediatek@lists.infradead.org>; Sat, 05 Dec 2026 09:23:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491405; x=1797096205; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DTaWU23mT/0HFVdQY+E8j8+E8OVJoHi/rOjDtCwAyyU=;
        b=KykZrW7tXJsRSQT+kAK6RFHDVbUIBT+CcDoyILPdwndPERoZFnBNGZSUCOGukquf3P
         JZIO/HWLznrtxbJDAropt4ccGC8YQ9XSORWkzoOlxBRbKOgE4KNdFDt2NVjPOEgKCBBi
         5G9Y7tvzcdmiFdwstzfWvLuWjhJakZnbdoH7Q9WDVvQJOmhRRbwBzRnZO6VVgcLhHf1L
         GoTGpFYXI4Yev5Q2mI6f/kBZOyW5NCPe9tviaasm4AG/ojFRtgiVNEQ4hDO/suK0WPba
         M0RRT8cKzDW/Yc//PSkIuzRkYPxZGhQ5sJj2UfiQZcPdiIoK0CWhlcPqK0gn6hyWiZex
         vwJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491405; x=1797096205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DTaWU23mT/0HFVdQY+E8j8+E8OVJoHi/rOjDtCwAyyU=;
        b=QS8EK8t0Bl+zIXtcQFtTxQnK57BW1GAbVPNal3WWxE7cnIKs6deyNHwpPvZ4OChlP1
         dqZDKT5YTI1NzMbtL9X8szMYemDLEUE816TILegmJDmUs7aQbp7LVMUn1tIRsk/RrGH+
         K24/FrF5Q0XGzTZ7syQjlIMNRVT/PMVE8b8gogaK39x+yPNCuKbF3YZzKJgY0wdO25ha
         WcJMYYmWtmZ/pofDLkyccJd3k9ZXK3YiTQYbIeRtmqss5TmRzdj4/x2VNVdsjOIVZ4Y0
         oIGB9WVUGRP8jdJN1RfjMNwlv7t0LXeGFiMGHqd8mpaeYqvXVj0sDWKer5LnchPUrvuo
         TM9Q==
X-Forwarded-Encrypted: i=1; AL+hErFvJQ/CnIyS/CVsnWazu8XUtQTzK6YMrKkNKcSjZQlQ+GWCsjceBPVtJiNbfnDqJkjGsp8YIs+vz8xt+kzSVg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFZSU00BVroHIImUIwiuSzgm6JISHI4770MZgSWNj+CE1mCwP7V
	imcBpThRZWB0BNwgB71QIN4XFVsfwJjn67AuIi4TTTxYCMRX4bGBF2pz
X-Gm-Gg: AZFdTZe82fpXWdzKqEvKSxyw+k77JqYvyizOfvp6k67feYrz2LNByxPcLhfIA3GwmFE
	J89LXdnPEp0ejt/gKG1rprRFd4y9yKcvvraY1P4X24ARhpHCHGU7EVCiRy9XNQoT1S+w9HoJmxU
	xNSI+HG1OZBxiwa8wzk2YEzBP97w8dvfyXRiiWhI8C5SF2RbqN65S4riyuMSOXrvrDHn8OTSI+E
	6gt6bc3BWqXBieJE0FpdHubocvTGjp6tjXNghMF5uLjpiWPrOZdVz/owIIx2IQTwBkq0p5n4aUv
	KZGKdVQWIwd+BPmpnFf/uGASbNUReNyRhjsWxNyBMI8actcz2o1bRth0itZ5v4iQk2ON9ELu528
	iHyvsye0P7GXNmIsi1oDkzbUppnvI5WVpiqdfVrQHXCyMT6Li/yMVJut8y3ABevELqxt6TzRKlA
	lVc5n2Sx+P2+7gaPZNVWwh737WtZqNl/fZ7wqN+2s3y+IRVZGLYK48YbHk9PmilAGoXsTngJJ05
	nUZujkQLZs51PzS2+fRN/CbU33VN/9u5aYaRf4BePSHwAVKZBFdj1MShk/+BMcSB7rI0s+/RLJR
	hDZlsQwpvbjtCV2PSqp4CSKa0BcDRYIXMl3DoppuN7Ew2wmNxJqi9qZHgp7aBHReK0W62yu9GVu
	lmnGKF3qd0hh906afHsgs6/8wAd2l9NogTpnzjoggQ6uf
X-Received: by 2002:a17:90b:4fc1:b0:3b5:32db:124 with SMTP id 98e67ed59e1d1-3b5e0549415mr5599828a91.9.1796491405488;
        Sat, 05 Dec 2026 09:23:25 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.23.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:25 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 13/13] net: ethernet: mtk_eth_soc: add RT305x support
Date: Sun,  6 Dec 2026 01:21:52 +0800
Message-ID: <20261205172152.3142989-14-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092326_519970_1D43B521 
X-CRM114-Status: GOOD (  17.68  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RT3050, RT3052, RT3350 and RT3352 have the RT3883 frame engine with a
single GMAC, which is wired to port 6 of the embedded switch. It has no
MDIO_CFG to force the link with, so use the MAC operations of MT7628.

Add support for the RT305x SoCs.

Build tested only, as no RT305x hardware was available.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 45 +++++++++++++++++----
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  8 +++-
 2 files changed, 45 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index d442c33ee8..e71607feed 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -997,7 +997,7 @@ static void rt5350_mac_link_up(struct phylink_config *config,
 {
 }
 
-/* MT76x8 (rt5350-eth) does not expose any MAC control registers */
+/* RT305x and MT76x8 (rt5350-eth) do not expose any MAC control registers */
 static const struct phylink_mac_ops rt5350_phylink_ops = {
 	.mac_config = rt5350_mac_config,
 	.mac_link_down = rt5350_mac_link_down,
@@ -1050,7 +1050,7 @@ static void rt2880_mac_link_up(struct phylink_config *config,
 		RT_MDIO_RX_SKEW | RT_MDIO_TX_SKEW, val, RT_MDIO_CFG(mac->id));
 }
 
-/* RT2880 family GMACs force the link through MDIO_CFG */
+/* RT2880 family RGMII GMACs force the link through MDIO_CFG */
 static const struct phylink_mac_ops rt2880_phylink_ops = {
 	.mac_config = rt5350_mac_config,
 	.mac_link_down = rt2880_mac_link_down,
@@ -3673,7 +3673,7 @@ static void mtk_gdm_config(struct mtk_eth *eth, u32 id, u32 config)
 	val &= ~0xffff;
 
 	/* take frames up to 2 KB, the RX buffer size */
-	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_RT2880)) {
+	if (eth->soc->rt_jumbo) {
 		val &= ~RT_GDMA_JMB_LEN;
 		val |= RT_GDMA_JMB_EN | FIELD_PREP(RT_GDMA_JMB_LEN, 2);
 	}
@@ -4293,7 +4293,8 @@ static void rt2880_hw_init(struct mtk_eth *eth)
 		FIELD_PREP(RT_US_CYC_CNT, clk_get_rate(clk) / HZ_PER_MHZ),
 		RT_FE_GLO_CFG);
 
-	mtk_w32(eth, eth->soc->pse_fq_cfg, RT_PSE_FQ_CFG);
+	if (eth->soc->pse_fq_cfg)
+		mtk_w32(eth, eth->soc->pse_fq_cfg, RT_PSE_FQ_CFG);
 
 	if (eth->soc->hw_features & NETIF_F_IP_CSUM)
 		mtk_m32(eth, 0, RT_CSG_ICS_GEN_EN | RT_CSG_UCS_GEN_EN |
@@ -5140,10 +5141,10 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 			  mac->phylink_config.supported_interfaces);
 	}
 
-	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7628))
-		mac_ops = &rt5350_phylink_ops;
-	else if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_RT2880))
+	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_RT2880 | MTK_RGMII))
 		mac_ops = &rt2880_phylink_ops;
+	else if (mtk_is_ralink(eth))
+		mac_ops = &rt5350_phylink_ops;
 
 	if (MTK_HAS_CAPS(mac->hw->soc->caps, MTK_2P5GPHY) &&
 	    id == MTK_GMAC2_ID)
@@ -5191,6 +5192,9 @@ static int mtk_add_mac(struct mtk_eth *eth, struct device_node *np)
 
 	if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_MT7628))
 		eth->netdev[id]->max_mtu = MTK_MAX_RX_LENGTH - MTK_RX_ETH_HLEN;
+	else if (MTK_HAS_CAPS(eth->soc->caps, MTK_SOC_RT2880) &&
+		 !eth->soc->rt_jumbo)
+		eth->netdev[id]->max_mtu = ETH_DATA_LEN;
 	else
 		eth->netdev[id]->max_mtu = MTK_MAX_RX_LENGTH_2K - MTK_RX_ETH_HLEN;
 
@@ -5851,6 +5855,7 @@ static const struct mtk_soc_data rt2880_data = {
 	.required_clks = RT3883_CLKS_BITMAP,
 	.required_pctl = false,
 	.pse_fq_cfg = RT2880_PSE_FQ_128Q,
+	.rt_jumbo = true,
 	.version = 1,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma),
@@ -5869,6 +5874,30 @@ static const struct mtk_soc_data rt2880_data = {
 	},
 };
 
+static const struct mtk_soc_data rt3050_data = {
+	.reg_map = &rt2880_reg_map,
+	.caps = RT305X_CAPS,
+	.hw_features = MTK_HW_FEATURES_RT3883,
+	.required_clks = RT3883_CLKS_BITMAP,
+	.required_pctl = false,
+	.version = 1,
+	.tx = {
+		.desc_size = sizeof(struct mtk_tx_dma),
+		.irq_done_mask = RT_INT_TX_DLY,
+		.dma_max_len = MTK_TX_DMA_BUF_LEN,
+		.dma_len_offset = 16,
+		.dma_size = MTK_DMA_SIZE(2K),
+	},
+	.rx = {
+		.desc_size = sizeof(struct mtk_rx_dma),
+		.irq_done_mask = RT_INT_RX_DLY,
+		.dma_l4_valid = RX_DMA_L4_VALID_PDMA,
+		.dma_max_len = MTK_TX_DMA_BUF_LEN,
+		.dma_len_offset = 16,
+		.dma_size = MTK_DMA_SIZE(2K),
+	},
+};
+
 static const struct mtk_soc_data rt3883_data = {
 	.reg_map = &rt2880_reg_map,
 	.caps = RT3883_CAPS,
@@ -5876,6 +5905,7 @@ static const struct mtk_soc_data rt3883_data = {
 	.required_clks = RT3883_CLKS_BITMAP,
 	.required_pctl = false,
 	.pse_fq_cfg = RT3883_PSE_FQ_256Q,
+	.rt_jumbo = true,
 	.version = 1,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma),
@@ -5928,6 +5958,7 @@ const struct of_device_id of_mtk_match[] = {
 	{ .compatible = "mediatek,mt7986-eth", .data = &mt7986_data },
 	{ .compatible = "mediatek,mt7988-eth", .data = &mt7988_data },
 	{ .compatible = "ralink,rt2880-eth", .data = &rt2880_data },
+	{ .compatible = "ralink,rt3050-eth", .data = &rt3050_data },
 	{ .compatible = "ralink,rt3883-eth", .data = &rt3883_data },
 	{ .compatible = "ralink,rt5350-eth", .data = &rt5350_data },
 	{},
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index fbcdcbd849..716dac1536 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -1180,6 +1180,8 @@ enum mkt_eth_capabilities {
 
 #define RT3883_CAPS  (MTK_RGMII | MTK_SHARED_INT | MTK_SOC_RT2880)
 
+#define RT305X_CAPS  (MTK_SHARED_INT | MTK_SOC_RT2880)
+
 struct mtk_tx_dma_desc_info {
 	dma_addr_t	addr;
 	u32		size;
@@ -1257,7 +1259,10 @@ struct mtk_reg_map {
  * @foe_entry_size		Foe table entry size.
  * @has_accounting		Bool indicating support for accounting of
  *				offloaded flows.
- * @pse_fq_cfg			PSE free queue config of the RT2880 family.
+ * @pse_fq_cfg			PSE free queue config of the RT2880 family,
+ *				0 keeps the reset value.
+ * @rt_jumbo			Bool indicating that the RT2880 family GDMA
+ *				has a jumbo frame limit.
  * @desc_size			Tx/Rx DMA descriptor size.
  * @irq_done_mask		Tx/Rx irq done register mask.
  * @dma_l4_valid		Rx DMA valid register mask.
@@ -1279,6 +1284,7 @@ struct mtk_soc_data {
 	bool		has_accounting;
 	bool		disable_pll_modes;
 	u32		pse_fq_cfg;
+	bool		rt_jumbo;
 	struct {
 		u32	desc_size;
 		u32	irq_done_mask;
-- 
2.53.0


