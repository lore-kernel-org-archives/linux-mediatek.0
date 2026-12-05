Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4491B606A330
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 17:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K+Xeolsn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HgD7J8hH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QmERKC9f0+i9wU5JwZYUP0dx/2oTWp6klwZW+uhjZIk=; b=K+XeolsndGTl2X
	7RxeSXaNYqlfGZ/7vCsE8Idh4vkJ8x0BuY9tYTq322grX1fgiaJ/UdbMc8XjBlGLt7KX8f60Gvlai
	c3MD4B9xrqCO1UKBspAZKnn+hy7a+ig0ucCkkLupVSQjriMuq15psP+L2K0AdRJkxU5TZbH2Sjko2
	eTfQ5UbDfFzpO6gU9eMyknN7XZAZhiSi3pAkBDXUbksrH6RT6/9g4ZXqFZ5Hn2zvBtnjaHCpanh+O
	r5Vrv+LMhUiNm+NtYoqCF3ufRBXoqfdd/Em4mEZh068aKMh2mE37LwTnLth9HVMtKc/v/q5GxBiJj
	tV+JTI90zmCqIfSotOrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTm-00000002haq-1vhV;
	Sat, 05 Dec 2026 17:23:24 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTg-00000002hSt-0Adf
	for linux-mediatek@lists.infradead.org;
	Sat, 05 Dec 2026 17:23:20 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f048476ab9so16475385ad.0
        for <linux-mediatek@lists.infradead.org>; Sat, 05 Dec 2026 09:23:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491395; x=1797096195; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QmERKC9f0+i9wU5JwZYUP0dx/2oTWp6klwZW+uhjZIk=;
        b=HgD7J8hHGuAh0+iyB/6uuOsb1YGtv/GQppF6UXYltzvJUc/7fVYnBoCLd/+fVdnXfO
         TM0XLny/vEZ+k0eo+RPJ7VkuUchQRgw1Tx0e7I0eJQY5R7OKgD6qOMYWlqy/k1HJk6j8
         Mfrllr4w1PO7GYnqLC3I3UY15x1QSYcdcZ4IhqQqm6moJd48aEvv0+QBhlQj32Vm/m10
         5rlZt/wh/CXnKQkZiVb7boLET41HBhEQ1zeCQ8OpaqvTdyAKrOtBqHp/bmRAQkRC3CP5
         7CipOAKx4l5bOqlAb9Xuz+hD9cg4v03VOLOawCa7QzwpLCmYihxRDeba4PQFiAYws5cJ
         avbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491395; x=1797096195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QmERKC9f0+i9wU5JwZYUP0dx/2oTWp6klwZW+uhjZIk=;
        b=jRSu3QKHZ63ez2MMHw+czV7h7vcDNSrMtpdhz4dNzPgc4mfxpIKdA+QXQDBouuyVIo
         3Ir7y3EH6Ud2PC9/ghvpFQXD0qa5CkGzNkcZK82md/yR90qAgOYu3oNPkrneBIOl6id7
         qAT244VM7JectmoiDMbrznCa7qncPf0QBBE85effalCSHjJfpBhZ3sWgtZ2geUw54lu3
         UsfNjUIdb1JmqQ92Uo09Ofp2bOjyKy0IKJGOKGwiaxpyrBSiLzYPEieKqzACJoHP6tJp
         T/2fTNHmhaIEHijhIdAk8nEjOe7+eLQ45RVfwQlPpzFn7sCiFCWD5tHUM5kas5YHw/3J
         1jxQ==
X-Forwarded-Encrypted: i=1; AL+hErF9Ltzy1MGE8dFweQwS4QcS70lvq4lL24vKx/DPR18IT5yj08HUZYKXNe6eJ3Hk1XfdNlvzyqKXzEam7mMYkA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEuatiMIaqFaRgJibkgnjwhghAjCyXBQNnyLVoKWYWsPHJofFv5
	mL9GVYqeKlvJ3cPjlYo5gTb3I0eB9SlVDFdahuow4M/v1fhAIM4bYMv7
X-Gm-Gg: AZFdTZeVVZ/zCNKvh6F2BxmGAXn6Rhv45H5SWTASGZt/dXltl18t0yTMvaTOHWBsS39
	qjErYQ49fZ/4DopBH9g0zv8YzFIJg61H514K3vsG4g+HKInMoEuh9BMoNX1TPlbD1/iyCi2Hjm1
	QrPwvwRvuSi1AIepONsDUtfWB9UeW0m9CdYykpFAVtwtPkuBvXyMBAANCy2Ht6AfLIW0oLFvJLi
	Is7MeOz18l3b2Hk+joKRnH/BDjm6CEw24RuXtfuxntpt6Ocb8tyvGmpJKYTldDWfl6Q/v6aK9xP
	Zt6bIrjhhic1bpgLwgWnwYfpMSsJOYkAyg8nNbcQ6MbbMiCLfCKX4xyMBvWu8EmnN58wjJ87jez
	TAg9NMEnxbhlB6MJC7gHTPocUHTYP74b0Y3rFVH6UWM/VIogmfWVsuoXlZyduFQqTVGg/2UcKcb
	OiZ6tOuu4G6XYExYpN4Q/MDXOz654KkH+RtCbmVvGAarkYdjR90JVBX0/BS5CBBIp2IMx37+0HX
	4Ebx/JGBDjxNQ0EN6kdtBthRDbz8mQzb1bktH3SFNsAv0MifkiAmttUDlOCtPmGGJyXUBcBZUIi
	o7RUi9KoCtWQcG9jIZqhQNcoZqId1sJNfuwXpFcGbygjiTqpNu5l0YJ5VZpavxPTajol9u2pqtt
	WNUR7nKDFAqKQEkafEmlGtAswGCK5hp0ykqh5HZ/bD3E/
X-Received: by 2002:a17:90b:54c3:b0:3b0:ae41:2706 with SMTP id 98e67ed59e1d1-3b5e0553c02mr5062086a91.4.1796491395070;
        Sat, 05 Dec 2026 09:23:15 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.23.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:14 -0800 (PST)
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
Subject: [PATCH net-next 11/13] net: ethernet: mtk_eth_soc: add RT2880 support
Date: Sun,  6 Dec 2026 01:21:50 +0800
Message-ID: <20261205172152.3142989-12-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092316_131943_3EABE83D 
X-CRM114-Status: GOOD (  16.51  )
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

The RT2880 frame engine is the one RT3883 has, with a single RGMII
GMAC. Its checksum offload should work according to the datasheet, but
the OpenWrt driver found that it doesn't, so leave it off.

Add support for RT2880.

Build tested only, as no RT2880 hardware was available.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/Kconfig       |  2 +-
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 38 ++++++++++++++++++---
 drivers/net/ethernet/mediatek/mtk_eth_soc.h |  3 ++
 3 files changed, 38 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/Kconfig b/drivers/net/ethernet/mediatek/Kconfig
index 15a6468c57..48e9f72dc3 100644
--- a/drivers/net/ethernet/mediatek/Kconfig
+++ b/drivers/net/ethernet/mediatek/Kconfig
@@ -2,7 +2,7 @@
 config NET_VENDOR_MEDIATEK
 	bool "MediaTek devices"
 	depends on ARCH_MEDIATEK || ARCH_AIROHA || SOC_MT7621 || SOC_MT7620 || \
-		   SOC_RT3883 || SOC_RT305X || COMPILE_TEST
+		   SOC_RT3883 || SOC_RT305X || SOC_RT288X || COMPILE_TEST
 	help
 	  If you have a Mediatek SoC with ethernet, say Y.
 
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 33750f6b54..d442c33ee8 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -3678,8 +3678,11 @@ static void mtk_gdm_config(struct mtk_eth *eth, u32 id, u32 config)
 		val |= RT_GDMA_JMB_EN | FIELD_PREP(RT_GDMA_JMB_LEN, 2);
 	}
 
-	/* Enable RX checksum */
-	val |= MTK_GDMA_ICS_EN | MTK_GDMA_TCS_EN | MTK_GDMA_UCS_EN;
+	/* Enable RX checksum, else clear the checks that are on by default */
+	if (eth->soc->hw_features & NETIF_F_RXCSUM)
+		val |= MTK_GDMA_ICS_EN | MTK_GDMA_TCS_EN | MTK_GDMA_UCS_EN;
+	else
+		val &= ~(MTK_GDMA_ICS_EN | MTK_GDMA_TCS_EN | MTK_GDMA_UCS_EN);
 
 	val |= config;
 
@@ -4292,8 +4295,9 @@ static void rt2880_hw_init(struct mtk_eth *eth)
 
 	mtk_w32(eth, eth->soc->pse_fq_cfg, RT_PSE_FQ_CFG);
 
-	mtk_m32(eth, 0, RT_CSG_ICS_GEN_EN | RT_CSG_UCS_GEN_EN |
-		RT_CSG_TCS_GEN_EN, RT_CDMA_CSG_CFG);
+	if (eth->soc->hw_features & NETIF_F_IP_CSUM)
+		mtk_m32(eth, 0, RT_CSG_ICS_GEN_EN | RT_CSG_UCS_GEN_EN |
+			RT_CSG_TCS_GEN_EN, RT_CDMA_CSG_CFG);
 
 	mtk_w32(eth, RT_PSE_RESET, RT_FE_RST_GL);
 	mtk_w32(eth, 0, RT_FE_RST_GL);
@@ -5840,6 +5844,31 @@ static const struct mtk_soc_data mt7988_data = {
 	},
 };
 
+static const struct mtk_soc_data rt2880_data = {
+	.reg_map = &rt2880_reg_map,
+	.caps = RT3883_CAPS,
+	.hw_features = MTK_HW_FEATURES_RT2880,
+	.required_clks = RT3883_CLKS_BITMAP,
+	.required_pctl = false,
+	.pse_fq_cfg = RT2880_PSE_FQ_128Q,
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
+		/* no .dma_l4_valid, the GDMA doesn't check the checksums */
+		.dma_max_len = MTK_TX_DMA_BUF_LEN,
+		.dma_len_offset = 16,
+		.dma_size = MTK_DMA_SIZE(2K),
+	},
+};
+
 static const struct mtk_soc_data rt3883_data = {
 	.reg_map = &rt2880_reg_map,
 	.caps = RT3883_CAPS,
@@ -5898,6 +5927,7 @@ const struct of_device_id of_mtk_match[] = {
 	{ .compatible = "mediatek,mt7981-eth", .data = &mt7981_data },
 	{ .compatible = "mediatek,mt7986-eth", .data = &mt7986_data },
 	{ .compatible = "mediatek,mt7988-eth", .data = &mt7988_data },
+	{ .compatible = "ralink,rt2880-eth", .data = &rt2880_data },
 	{ .compatible = "ralink,rt3883-eth", .data = &rt3883_data },
 	{ .compatible = "ralink,rt5350-eth", .data = &rt5350_data },
 	{},
diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.h b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
index 72d0a9566e..fbcdcbd849 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.h
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.h
@@ -55,6 +55,8 @@
 				 NETIF_F_HW_TC)
 #define MTK_HW_FEATURES_MT7628	(NETIF_F_SG | NETIF_F_RXCSUM)
 #define MTK_HW_FEATURES_RT3883	(NETIF_F_SG | NETIF_F_IP_CSUM | NETIF_F_RXCSUM)
+/* checksum offload doesn't work on RT2880 */
+#define MTK_HW_FEATURES_RT2880	(NETIF_F_SG)
 #define NEXT_DESP_IDX(X, Y)	(((X) + 1) & ((Y) - 1))
 
 #define MTK_PP_HEADROOM		XDP_PACKET_HEADROOM
@@ -665,6 +667,7 @@
 
 #define RT_PSE_FQ_CFG		0x40
 #define RT3883_PSE_FQ_256Q	0xff908000
+#define RT2880_PSE_FQ_128Q	0x80504000
 
 #define RT_CDMA_CSG_CFG		0x80
 #define RT_CSG_ICS_GEN_EN	BIT(2)
-- 
2.53.0


