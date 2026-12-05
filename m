Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1F0606A31F
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 17:22:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hP9AZpgQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oR4flgYL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tFIRuF+JkTiaKJcYHG6Xbp4EAFmuKBv3e0D6icsjXpU=; b=hP9AZpgQLDQKw1
	jN8ZB0DwJ6AD1v/ZYHzoMCFYNHHzggc7jlW28RVu6Dl887uIqgrZdwVReDwILZY7dHpucrkHR/eOT
	G5aWnHhTKdQdVBX5JHkyfSNN2yKmjlvQNOFUfhadyKavwGCiVqlUAyO/OMIEyEhIV+mSTMJNX86PW
	jyXRg+jD0w0QvH8AWQRSQVIOhha3Rx1qKcRlvak0n0gY6gwo5amAUD0ICEalBmdLGYTxkD1EXnqr1
	2k5TtA8xk1LeQSLCGB8ReTPw1gGrKeNH9hzLuSkkeXfLGmLEB7XRXcTFjeowy22cY7tbMB+Jub8OG
	1ogMUjW2he6ZifngLKLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtSz-00000002giY-0UlF;
	Sat, 05 Dec 2026 17:22:33 +0000
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtSu-00000002gex-1kH1
	for linux-mediatek@lists.infradead.org;
	Sat, 05 Dec 2026 17:22:31 +0000
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso1124799a91.3
        for <linux-mediatek@lists.infradead.org>; Sat, 05 Dec 2026 09:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491347; x=1797096147; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tFIRuF+JkTiaKJcYHG6Xbp4EAFmuKBv3e0D6icsjXpU=;
        b=oR4flgYLhDsRoMfEQGGBKDi4oRNjj/GFuTFcjDmIBPPHxmZ5KpEM4aZmJtC/8w9SvM
         9ObNw29f2f8c1tBMkSL9oz81pKtK+m6nKt+Mlrwvx0hD7DESaHC34esE+AcjhkP3pF2r
         kG5Ly+Jk+5/AyKJfs2drvoR683xzjYkCxOrv+ol3nWl7lxSYW16019mrPVDYUhWX8xaq
         vRQAdhbBlXbR1Wnnz25NKo9jZAprygjJypXhpIIQIW9aEWGHGlXDm0v1z33yRLPgFsi+
         dsJIVMhO6s7OM/a/XQPTtJs/X4vmjCnxG/kXrgt/xk670lkB1M25fehjwhI153nGik/4
         y0NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491347; x=1797096147;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tFIRuF+JkTiaKJcYHG6Xbp4EAFmuKBv3e0D6icsjXpU=;
        b=GG6EW6ChfiIdvX57SlfAWt7MKR38gDhUC42U6svgsUjUVgyioMRFovMlDGGHiDemYs
         zzO2IudW8L7bCymgnmVEMVcUP8zo9qmCQMro7N7WacdZn+d6Ec6Mz2tBetXr+R6PaET6
         gtR2ku8TBHwWeKoLaOJEzF8kDmyAouau4/9Pvqt4ld8b1Xps4fsWSLCdSvf6oCowb8fP
         cCOtSo1y1qJAcPZ78fo3HtpsC0LaOI7ToXP7cv37x0KqKv0sPtfXpB1iuBwbfqr9Rn6G
         fBOVRzSzMw/H+Y6PfVOOAFogxgwdipzVVpObeavpBodOiyfa+6em18Sa8rleTLrxG/ME
         mc2g==
X-Forwarded-Encrypted: i=1; AL+hErGhp3fXnt9LIsXy/htTKk+5cbtvrA0Iyhg8azfnwpN/ak4OEicsuP6x96TT+eujX6iH1k3hS2GS/9Mb+Q/z+Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uEewBOToQg+hCk73xor+7PwuqETWyh+Dw6he4kxtKnSAMbtaI2G
	0fD0sQCpp9ifPMulqd13pBc6RL1cexpglU7J/OKAwlMXR9ImenP7ZqHV
X-Gm-Gg: AZFdTZf8+A8gVv3qPjWyHIYPggQusglVveRIPzubk8uYX5XUnYlbSG9THGFghxObxMd
	K8JBqIc1w/+WBbmzJ2BJtLatow3oYDkeEg8O292967za6GvfxUmCF2DwgXMvGo+hpd0ukkoKHnj
	MTqGcX9ZElPmdMYElmCkk8B+0TYczx/bWzV/oYL75CCTVLTYlyny9igT9J2jyBjh95eKLBzFjKS
	IorZuwOdEfgiTfWBWH42AWVpPHgmXlJ7v6YAHuxV1G6wwP2PjdcW7D53ETiVteMoDg8YOZ6MnoF
	Dj/fx+6MorfO2jQ7Ug8YEbNtAhsm+EnzJyh3x9oa06altnzJiu2btv/MGe+f3F6FbUlyjY9wTW4
	RxUXx5CzOQWZjNcZanajUVNHRxR6mZn2nkCJdAm5v2ZJ8ff9GMlGZTrlukzkOC3/x2w7HWsvfOn
	nXeE4LlHXH12rgvdAl7sxlvG5HV0gajH1wTI6r5hdnyj5TykuiDeyM0Zn2lBRBf40D2dro41u9n
	IaZ3j+CfM+D6a/ohE0gKz3E5/BAY1bSVLRod499xxgIGt3/XXQtpOPy5483nSrbEpPm0AmN9L0g
	w0ejv7kED6zDDLEIqfQFxfX6MBOIBlYCvLuNLVRpC5ZB3EmG8jhLeLKW4p08A9k9T+hLpnWg+TK
	vLp3GaXkypx+9HzsLTV2sqo+Lx9+/AKR+UFGq4FiI+9WO
X-Received: by 2002:a17:90b:3a4d:b0:3b4:1bf1:9873 with SMTP id 98e67ed59e1d1-3b5e0693f13mr5037573a91.19.1796491347392;
        Sat, 05 Dec 2026 09:22:27 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:22:26 -0800 (PST)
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
Subject: [PATCH net-next 02/13] net: ethernet: mtk_eth_soc: move PDMA TX ring registers to the register map
Date: Sun,  6 Dec 2026 01:21:41 +0800
Message-ID: <20261205172152.3142989-3-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092228_469696_AD0A1077 
X-CRM114-Status: GOOD (  13.00  )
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

Prepare for RT3883, where the PDMA registers are at other offsets.

Add the TX ring registers to the pdma part of struct mtk_reg_map, next
to the RX ones, and use them instead. No functional change.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 18 +++++++++++-------
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  6 +++++-
 2 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index e4b703a79d..20f6566a84 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -98,6 +98,10 @@ static const struct mtk_reg_map mt7628_reg_map = {
 	.tx_irq_mask		= 0x0a28,
 	.tx_irq_status		= 0x0a20,
 	.pdma = {
+		.tx_ptr		= MT7628_TX_BASE_PTR0,
+		.tx_cnt_cfg	= MT7628_TX_MAX_CNT0,
+		.pctx_ptr	= MT7628_TX_CTX_IDX0,
+		.pdtx_ptr	= MT7628_TX_DTX_IDX0,
 		.rx_ptr		= 0x0900,
 		.rx_cnt_cfg	= 0x0904,
 		.pcrx_ptr	= 0x0908,
@@ -1709,7 +1713,7 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
 
 		next_idx = NEXT_DESP_IDX(txd_to_idx(ring, txd, soc->tx.desc_size),
 					 ring->dma_size);
-		mtk_w32(eth, next_idx, MT7628_TX_CTX_IDX0);
+		mtk_w32(eth, next_idx, soc->reg_map->pdma.pctx_ptr);
 	}
 
 	return 0;
@@ -2083,7 +2087,7 @@ static int mtk_xdp_submit_frame(struct mtk_eth *eth, struct xdp_frame *xdpf,
 
 		idx = txd_to_idx(ring, txd, soc->tx.desc_size);
 		mtk_w32(eth, NEXT_DESP_IDX(idx, ring->dma_size),
-			MT7628_TX_CTX_IDX0);
+			soc->reg_map->pdma.pctx_ptr);
 	}
 
 	spin_unlock(&eth->page_lock);
@@ -2527,7 +2531,7 @@ static int mtk_poll_tx_pdma(struct mtk_eth *eth, int budget,
 	u32 cpu, dma;
 
 	cpu = ring->cpu_idx;
-	dma = mtk_r32(eth, MT7628_TX_DTX_IDX0);
+	dma = mtk_r32(eth, eth->soc->reg_map->pdma.pdtx_ptr);
 	xdp_frame_bulk_init(&bq);
 
 	while ((cpu != dma) && budget) {
@@ -2750,10 +2754,10 @@ static int mtk_tx_alloc(struct mtk_eth *eth)
 			mtk_w32(eth, val, soc->reg_map->qdma.tx_sch_rate + 4);
 	} else {
 		ring->cpu_idx = 0;
-		mtk_w32(eth, ring->phys_pdma, MT7628_TX_BASE_PTR0);
-		mtk_w32(eth, ring_size, MT7628_TX_MAX_CNT0);
-		mtk_w32(eth, 0, MT7628_TX_CTX_IDX0);
-		mtk_w32(eth, MT7628_PST_DTX_IDX0, soc->reg_map->pdma.rst_idx);
+		mtk_w32(eth, ring->phys_pdma, soc->reg_map->pdma.tx_ptr);
+		mtk_w32(eth, ring_size, soc->reg_map->pdma.tx_cnt_cfg);
+		mtk_w32(eth, 0, soc->reg_map->pdma.pctx_ptr);
+		mtk_w32(eth, MTK_PST_DTX_IDX0, soc->reg_map->pdma.rst_idx);
 	}
 
 	return 0;
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index 88a9b3b23b..1291c324a8 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -203,6 +203,7 @@
 #define MTK_RX_CFG_SDL_OFFSET	16
 
 /* PDMA Reset Index Register */
+#define MTK_PST_DTX_IDX0	BIT(0)
 #define MTK_PST_DRX_IDX0	BIT(16)
 #define MTK_PST_DRX_IDX_CFG(x)	(MTK_PST_DRX_IDX0 << (x))
 
@@ -621,7 +622,6 @@
 #define MT7628_TX_MAX_CNT0	(MT7628_PDMA_OFFSET + 0x04)
 #define MT7628_TX_CTX_IDX0	(MT7628_PDMA_OFFSET + 0x08)
 #define MT7628_TX_DTX_IDX0	(MT7628_PDMA_OFFSET + 0x0c)
-#define MT7628_PST_DTX_IDX0	BIT(0)
 
 #define MT7628_SDM_MAC_ADRL	(MT7628_SDM_OFFSET + 0x0c)
 #define MT7628_SDM_MAC_ADRH	(MT7628_SDM_OFFSET + 0x10)
@@ -1145,6 +1145,10 @@ struct mtk_reg_map {
 	u32	tx_irq_mask;
 	u32	tx_irq_status;
 	struct {
+		u32	tx_ptr;		/* tx base pointer */
+		u32	tx_cnt_cfg;	/* tx max count configuration */
+		u32	pctx_ptr;	/* tx cpu pointer */
+		u32	pdtx_ptr;	/* tx dma pointer */
 		u32	rx_ptr;		/* rx base pointer */
 		u32	rx_cnt_cfg;	/* rx max count configuration */
 		u32	pcrx_ptr;	/* rx cpu pointer */
-- 
2.53.0


