Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A87C606A696
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 17:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IaYtaTV4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zf61Ig2v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=snq0kWf5ms61tfTxNScy8+WfqdVNsX8cagFzzwWGkpQ=; b=IaYtaTV4uYsTeG
	BGZ7C6+9RNI0Lco1WbN1NbR3cwVpKTW27UevVMBUA1Tj0XcAMYV1NtrKVx9LC4fYf6+UH0/d4ogEk
	ZH75MeV/f09hh2nTxvRONcST/E0t3sEqkVq+XhWw2pVdaC1w+oE5YwuiTHEgGJRteq9DriesogLVg
	bnGRdVH7sujAFds8msfSxIPz3LLD8GGLjjGAdqGU9pleWoLG/M4jHUg+I40Tr8J2iNPzUMeLhcmhf
	uUCZm44i5ffbSVZ5Ng4Asr15ZBo/SrEQ/NYRzIF+azByOd9aJ2ItdqgB8UjMn3H1VRoJJwk3mJLhS
	+Rt9w8H4FqNb0IDyk3mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtT1-00000002gl4-0xQF;
	Sat, 05 Dec 2026 17:22:35 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtSz-00000002gib-1Nda
	for linux-mediatek@lists.infradead.org;
	Sat, 05 Dec 2026 17:22:34 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2efddf749e5so14442665ad.1
        for <linux-mediatek@lists.infradead.org>; Sat, 05 Dec 2026 09:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491353; x=1797096153; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=snq0kWf5ms61tfTxNScy8+WfqdVNsX8cagFzzwWGkpQ=;
        b=Zf61Ig2vxLljaouuu4kjUzFAXAFf4MKBx2xpxUtXM04wlZkeuUdS8a+IdXlFUTWcNm
         PoaOpJCsdCR1O0HWZAXzZGauimbJy2VnkoXplq6ZFL08Lywmy8mQc2Pgp6Br0P1DnEwn
         0bUtn94Vyg16VyT7XQh6NFkMsoaK3cmjIpvcdsBMmtemnqh+2i1jVbx4bzyx1FbcQURl
         M+Z3DUouVNeypSJh700qjfoR35Rt6NP02a+kY0vNrFwjzlEf7HH4f75EWPUnqTQKFDSW
         fnvynD/qANpoV2jfjAq8kdpj3k4ghTediZ15iE9xAF32CZY7q0H1UA/K6iQ3z9yX96KO
         0Jrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491353; x=1797096153;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=snq0kWf5ms61tfTxNScy8+WfqdVNsX8cagFzzwWGkpQ=;
        b=ufifPRgpUN5+Hvtw2MqNkQzfTaak16nHg2H8bzVsorfMB52WGUFA49za7vw7EkrpIT
         w0LZBr8YgptYIQU1VylR5gP4LPsLM/JZQVBv0aJO+kz6qV2z2FADAaVrLTiRtls3klcu
         R3h+d3WNeeusMCUL6WwrcUstTQxxPRBBXtv3/zCUE5XBj5MgLU8OGHLEyfD966xsSbSR
         8PhnmJfsrfuY6kTVPmAmyOX3KbwNUkaT4sSKTA3jiWBFsSn0cF34isIuBhF6cgNQOKKe
         TYSX1cJntimLTOm15d2bB6VXPUf2oW6wLFBMc0ksQHuovujBizuMuSofN1sfObLJ911B
         sbww==
X-Forwarded-Encrypted: i=1; AL+hErEU4myijmwsQGC5kmDZcL77JF/MM6sPdF5RSbRqS0HMt+dTH/1l78hWouC7CGDYBt5VBzPJbsUSDm7nBpcJdQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHFh0GNwiGU3TEcgtyhCfJp/R/x8jJ+uCqalYpV7PDMajT1QmK7
	++gILHJ9n/0r219TkXGvTIBO/Zge2YCf8aY9E8vs/CW8mcV5eKfzCq3B
X-Gm-Gg: AZFdTZd31IqJ5TZiZn2eOPznCqzf8xrvYQvLmRAdyaCNliBRm+X2UyqoJYpLvHm5rR/
	39YNviOUQvfwm2FD3BZsRmvabTa4Cr8dznX8dzZtJklQm+flXKMTG09mHNaCt+Qk9L/GBfA11IJ
	WSed4VeGv4jGecxOho1OtuJSL02F8XdW0RVEnhp+dG3nOqe7vBe79d004mnjmRZlLvAX56fdS47
	ElLZ2TynfT5OUrHOqaYVnPyhm+qkJQh9S//ky/ji2YF1xJBqSSjE3N4mWGSCYnJ8RjFnJ7MjaFB
	o45C0Zlu8IOnTpNAw1DJRzWkE7cUtOxeeOh1iRHiXjvPoNoU2agfZdzRjPBBdhEKNRq1Bo6eta4
	DkLWozVl9vAAqEOzFd96/FV4zrm4XtNmSASCUFkNZODRy8VpyFtTyX1szknThfYGmy0MOWlx8te
	p4BIDGbo67OiitpaCUyRQxxY+x4TZ5UiJuDL+whrilXznyy6Hm38vUivGTK82pbXzj/OPgNJm9R
	7ho9Xx42DbSBzcdyGo0zPU1pwVKEyOs1xwGqeoaM9daN+/dzqN3gqj6yxUFGm/BcxCN3UK9/PH0
	gJZH1eitG3ilp3bKRJF/AIpjN1WK5mi0Kw+WsvIfYMP2xq0rz5SOUTQ4KwPWC92U39n1qO1J75s
	EBck4YTh+E0ULAo0yzaKndEXVoCogWQImFHalF+eLc9FW
X-Received: by 2002:a17:90b:3806:b0:3b5:32db:11f with SMTP id 98e67ed59e1d1-3b5e0630aa1mr3630478a91.18.1796491352622;
        Sat, 05 Dec 2026 09:22:32 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:32 -0800 (PST)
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
Subject: [PATCH net-next 03/13] net: ethernet: mtk_eth_soc: add a per-SoC TX done interrupt mask
Date: Sun,  6 Dec 2026 01:21:42 +0800
Message-ID: <20261205172152.3142989-4-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092233_390148_4A5FA5C3 
X-CRM114-Status: GOOD (  15.10  )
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

Prepare for RT3883, where the TX done interrupt is on another bit.

Add tx.irq_done_mask to struct mtk_soc_data, set it to MTK_TX_DONE_INT
for all SoCs and use it instead. No functional change.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 35 ++++++++++++++-------
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  3 +-
 2 files changed, 25 insertions(+), 13 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 20f6566a84..a52f6a57ee 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2603,7 +2603,7 @@ static int mtk_napi_tx(struct napi_struct *napi, int budget)
 
 	if (MTK_HAS_CAPS(eth->soc->caps, MTK_QDMA))
 		mtk_handle_status_irq(eth);
-	mtk_w32(eth, MTK_TX_DONE_INT, reg_map->tx_irq_status);
+	mtk_w32(eth, eth->soc->tx.irq_done_mask, reg_map->tx_irq_status);
 	tx_done = mtk_poll_tx(eth, budget);
 
 	if (unlikely(netif_msg_intr(eth))) {
@@ -2616,11 +2616,11 @@ static int mtk_napi_tx(struct napi_struct *napi, int budget)
 	if (tx_done == budget)
 		return budget;
 
-	if (mtk_r32(eth, reg_map->tx_irq_status) & MTK_TX_DONE_INT)
+	if (mtk_r32(eth, reg_map->tx_irq_status) & eth->soc->tx.irq_done_mask)
 		return budget;
 
 	if (napi_complete_done(napi, tx_done))
-		mtk_tx_irq_enable(eth, MTK_TX_DONE_INT);
+		mtk_tx_irq_enable(eth, eth->soc->tx.irq_done_mask);
 
 	return tx_done;
 }
@@ -3438,7 +3438,7 @@ static irqreturn_t mtk_handle_irq_tx(int irq, void *_eth)
 
 	eth->tx_events++;
 	if (likely(napi_schedule_prep(&eth->tx_napi))) {
-		mtk_tx_irq_disable(eth, MTK_TX_DONE_INT);
+		mtk_tx_irq_disable(eth, eth->soc->tx.irq_done_mask);
 		__napi_schedule(&eth->tx_napi);
 	}
 
@@ -3456,8 +3456,10 @@ static irqreturn_t mtk_handle_irq(int irq, void *_eth)
 		    eth->soc->rx.irq_done_mask)
 			mtk_handle_irq_rx(irq, _eth);
 	}
-	if (mtk_r32(eth, reg_map->tx_irq_mask) & MTK_TX_DONE_INT) {
-		if (mtk_r32(eth, reg_map->tx_irq_status) & MTK_TX_DONE_INT)
+	if (mtk_r32(eth, reg_map->tx_irq_mask) &
+	    eth->soc->tx.irq_done_mask) {
+		if (mtk_r32(eth, reg_map->tx_irq_status) &
+		    eth->soc->tx.irq_done_mask)
 			mtk_handle_irq_tx(irq, _eth);
 	}
 
@@ -3470,10 +3472,10 @@ static void mtk_poll_controller(struct net_device *dev)
 	struct mtk_mac *mac = netdev_priv(dev);
 	struct mtk_eth *eth = mac->hw;
 
-	mtk_tx_irq_disable(eth, MTK_TX_DONE_INT);
+	mtk_tx_irq_disable(eth, eth->soc->tx.irq_done_mask);
 	mtk_rx_irq_disable(eth, eth->soc->rx.irq_done_mask);
 	mtk_handle_irq_rx(eth->irq[MTK_FE_IRQ_RX], eth);
-	mtk_tx_irq_enable(eth, MTK_TX_DONE_INT);
+	mtk_tx_irq_enable(eth, eth->soc->tx.irq_done_mask);
 	mtk_rx_irq_enable(eth, eth->soc->rx.irq_done_mask);
 }
 #endif
@@ -3662,7 +3664,7 @@ static int mtk_open(struct net_device *dev)
 
 		napi_enable(&eth->tx_napi);
 		napi_enable(&eth->rx_napi);
-		mtk_tx_irq_enable(eth, MTK_TX_DONE_INT);
+		mtk_tx_irq_enable(eth, soc->tx.irq_done_mask);
 		mtk_rx_irq_enable(eth, soc->rx.irq_done_mask);
 		refcount_set(&eth->dma_refcnt, 1);
 	} else {
@@ -3747,7 +3749,7 @@ static int mtk_stop(struct net_device *dev)
 	for (i = 0; i < MTK_MAX_DEVS; i++)
 		mtk_gdm_config(eth, i, MTK_GDMA_DROP_ALL);
 
-	mtk_tx_irq_disable(eth, MTK_TX_DONE_INT);
+	mtk_tx_irq_disable(eth, eth->soc->tx.irq_done_mask);
 	mtk_rx_irq_disable(eth, eth->soc->rx.irq_done_mask);
 	napi_disable(&eth->tx_napi);
 	napi_disable(&eth->rx_napi);
@@ -4236,9 +4238,9 @@ static int mtk_hw_init(struct mtk_eth *eth, bool reset)
 	mtk_rx_irq_disable(eth, ~0);
 
 	/* FE int grouping */
-	mtk_w32(eth, MTK_TX_DONE_INT, reg_map->pdma.int_grp);
+	mtk_w32(eth, eth->soc->tx.irq_done_mask, reg_map->pdma.int_grp);
 	mtk_w32(eth, eth->soc->rx.irq_done_mask, reg_map->pdma.int_grp + 4);
-	mtk_w32(eth, MTK_TX_DONE_INT, reg_map->qdma.int_grp);
+	mtk_w32(eth, eth->soc->tx.irq_done_mask, reg_map->qdma.int_grp);
 	mtk_w32(eth, eth->soc->rx.irq_done_mask, reg_map->qdma.int_grp + 4);
 	mtk_w32(eth, 0x21021000, MTK_FE_INT_GRP);
 
@@ -5440,6 +5442,7 @@ static const struct mtk_soc_data mt2701_data = {
 	.version = 1,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma),
+		.irq_done_mask = MTK_TX_DONE_INT,
 		.dma_max_len = MTK_TX_DMA_BUF_LEN,
 		.dma_len_offset = 16,
 		.dma_size = MTK_DMA_SIZE(2K),
@@ -5468,6 +5471,7 @@ static const struct mtk_soc_data mt7621_data = {
 	.foe_entry_size = MTK_FOE_ENTRY_V1_SIZE,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma),
+		.irq_done_mask = MTK_TX_DONE_INT,
 		.dma_max_len = MTK_TX_DMA_BUF_LEN,
 		.dma_len_offset = 16,
 		.dma_size = MTK_DMA_SIZE(2K),
@@ -5498,6 +5502,7 @@ static const struct mtk_soc_data mt7622_data = {
 	.foe_entry_size = MTK_FOE_ENTRY_V1_SIZE,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma),
+		.irq_done_mask = MTK_TX_DONE_INT,
 		.dma_max_len = MTK_TX_DMA_BUF_LEN,
 		.dma_len_offset = 16,
 		.dma_size = MTK_DMA_SIZE(2K),
@@ -5527,6 +5532,7 @@ static const struct mtk_soc_data mt7623_data = {
 	.disable_pll_modes = true,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma),
+		.irq_done_mask = MTK_TX_DONE_INT,
 		.dma_max_len = MTK_TX_DMA_BUF_LEN,
 		.dma_len_offset = 16,
 		.dma_size = MTK_DMA_SIZE(2K),
@@ -5553,6 +5559,7 @@ static const struct mtk_soc_data mt7629_data = {
 	.version = 1,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma),
+		.irq_done_mask = MTK_TX_DONE_INT,
 		.dma_max_len = MTK_TX_DMA_BUF_LEN,
 		.dma_len_offset = 16,
 		.dma_size = MTK_DMA_SIZE(2K),
@@ -5583,6 +5590,7 @@ static const struct mtk_soc_data mt7981_data = {
 	.foe_entry_size = MTK_FOE_ENTRY_V2_SIZE,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma_v2),
+		.irq_done_mask = MTK_TX_DONE_INT,
 		.dma_max_len = MTK_TX_DMA_BUF_LEN_V2,
 		.dma_len_offset = 8,
 		.dma_size = MTK_DMA_SIZE(2K),
@@ -5613,6 +5621,7 @@ static const struct mtk_soc_data mt7986_data = {
 	.foe_entry_size = MTK_FOE_ENTRY_V2_SIZE,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma_v2),
+		.irq_done_mask = MTK_TX_DONE_INT,
 		.dma_max_len = MTK_TX_DMA_BUF_LEN_V2,
 		.dma_len_offset = 8,
 		.dma_size = MTK_DMA_SIZE(2K),
@@ -5643,6 +5652,7 @@ static const struct mtk_soc_data mt7988_data = {
 	.foe_entry_size = MTK_FOE_ENTRY_V3_SIZE,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma_v2),
+		.irq_done_mask = MTK_TX_DONE_INT,
 		.dma_max_len = MTK_TX_DMA_BUF_LEN_V2,
 		.dma_len_offset = 8,
 		.dma_size = MTK_DMA_SIZE(2K),
@@ -5667,6 +5677,7 @@ static const struct mtk_soc_data rt5350_data = {
 	.version = 1,
 	.tx = {
 		.desc_size = sizeof(struct mtk_tx_dma),
+		.irq_done_mask = MTK_TX_DONE_INT,
 		.dma_max_len = MTK_TX_DMA_BUF_LEN,
 		.dma_len_offset = 16,
 		.dma_size = MTK_DMA_SIZE(2K),
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index 1291c324a8..9b20b39eae 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -1207,7 +1207,7 @@ struct mtk_reg_map {
  * @has_accounting		Bool indicating support for accounting of
  *				offloaded flows.
  * @desc_size			Tx/Rx DMA descriptor size.
- * @irq_done_mask		Rx irq done register mask.
+ * @irq_done_mask		Tx/Rx irq done register mask.
  * @dma_l4_valid		Rx DMA valid register mask.
  * @dma_max_len			Max DMA tx/rx buffer length.
  * @dma_len_offset		Tx/Rx DMA length field offset.
@@ -1228,6 +1228,7 @@ struct mtk_soc_data {
 	bool		disable_pll_modes;
 	struct {
 		u32	desc_size;
+		u32	irq_done_mask;
 		u32	dma_max_len;
 		u32	dma_len_offset;
 		u32	dma_size;
-- 
2.53.0


