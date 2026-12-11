Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB5F606A6A6
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 10:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OUksyO5W;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=G5xiEZeL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VujDPfqH6LRt/8jEeWdzXHxy/LHVAjgreyNifqv6dTE=; b=OUksyO5WgyNMzw/lKpFhDgkuha
	UWN4qbcz0rfvtm8+vR3c+f7kaPN116gb9W+ztnmmtbeECSYoraZ1oBv3XIneHNiW3mZrs+iOTZHl2
	nzffXHD+bwAhArIlAEn8k4zPbY3RiM7cd/wUtU8mFr0YbLFix2WLhifL3/V36+pwborb0b8k1QYIF
	yb4mTCPukoorYLhtU/947oFRwv4W+V4huuC/DozlPFqv+w2n/tQDklNA9ihsz0E9Gs+rfAqfsPSFy
	HdUbKbpQ07+af8HuHYw9mjZYHPrAdGZ4DxvLtwoVS8leLk5bq9dv83bQwZzJJTzPCCMtCbewrNAE7
	WH0vhcow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxTY-00000000LFL-0iQs;
	Fri, 11 Dec 2026 10:03:40 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxTO-00000000L4v-3iPZ;
	Fri, 11 Dec 2026 10:03:32 +0000
X-UUID: 1b965b42f54a11f1a170bf5142e12a73-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=VujDPfqH6LRt/8jEeWdzXHxy/LHVAjgreyNifqv6dTE=;
	b=G5xiEZeLKCiE9gu9yinHZfmHruiytTYbDlJx+UY5nuE+mRSvzMWWI9NSzJUMhFhsN8rc1Jdy2rVgf9MC+59iiFYfwiNDOeYvrH9ytdKPJRmPK6jJ3TtHm6JOAYKppV0HY6ztbt+5QEiSCxClcI6LBP1Agd+sBrhaGkVIJbLWvs8=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:1f32603a-8ae3-4205-a646-9cf948aa0a88,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:253e21c1-388d-4d42-8e10-c447c0712be5,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1b965b42f54a11f1a170bf5142e12a73-20261211
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw02.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 943913593; Fri, 11 Dec 2026 03:03:26 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 18:03:24 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 18:03:24 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias
 Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 07/15] ASoC: mediatek: mt8901: add memif and IRQ helpers
Date: Fri, 11 Dec 2026 18:03:12 +0800
Message-ID: <20261211100320.55882-8-trevor.wu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261211100320.55882-1-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_020330_940422_4039D5FE 
X-CRM114-Status: GOOD (  18.95  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the configuration of the minimum and maximum burst length and of
the clock domain of a memif, the IRQ clear, enable, disable and
configure helpers, and the calculation of the prefetch delay.

Co-developed-by: Weiyi Hsieh <weiyi.hsieh@mediatek.com>
Signed-off-by: Weiyi Hsieh <weiyi.hsieh@mediatek.com>
Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 sound/soc/mediatek/mt8901/mt8901-afe-pcm.c | 182 +++++++++++++++++++++
 1 file changed, 182 insertions(+)

diff --git a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
index f82fa6ba233a..3b20c02e58f3 100644
--- a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
+++ b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
@@ -10,9 +10,16 @@
 #include "mt8901-afe-common.h"
 #include "mt8901-reg.h"
 
+#define MICROSECONDS_PER_SECOND (1000000UL)
 #define CLK_RATE_26M		26000000
 #define CM_UPDATE_CNT_OFFSET	10
 
+/* experience values */
+#define IO_INTF_DELAY_IN_SAMPLES 3
+#define SERIAL_TO_PARALLEL_DELAY_IN_SAMPLES 1
+#define CHANNEL_MERGE_DELAY_IN_SAMPLES 1
+#define INTERCONN_DELAY_IN_SAMPLES 1
+
 struct mt8901_afe_rate {
 	unsigned int rate;
 	unsigned int reg_value;
@@ -259,3 +266,178 @@ static int mt8901_afe_enable_cm(struct mtk_base_afe *afe,
 
 	return 0;
 }
+
+struct mt8901_afe_memif_minlen {
+	unsigned int len;
+	unsigned int reg_value;
+};
+
+static const struct mt8901_afe_memif_minlen mt8901_memif_minlen[] = {
+	{ .len = 0, .reg_value = 0, },
+	{ .len = 16, .reg_value = 1, },
+	{ .len = 32, .reg_value = 2, },
+	{ .len = 64, .reg_value = 3, },
+};
+
+static int mt8901_memif_set_minlen(struct mtk_base_afe *afe,
+				   int id, unsigned int len)
+{
+	int i, value = 0;
+	struct mtk_base_afe_memif *memif = &afe->memif[id];
+	const struct mtk_base_memif_data *data = memif->data;
+
+	if (data->minlen_reg < 0)
+		return 0;
+
+	for (i = 0; i < ARRAY_SIZE(mt8901_memif_minlen); i++)
+		if (mt8901_memif_minlen[i].len == len)
+			value = mt8901_memif_minlen[i].reg_value;
+
+	regmap_update_bits(afe->regmap, data->minlen_reg,
+			   data->minlen_mask << data->minlen_shift,
+			   value << data->minlen_shift);
+	return 0;
+}
+
+struct mt8901_afe_memif_maxlen {
+	unsigned int len;
+	unsigned int reg_value;
+};
+
+static const struct mt8901_afe_memif_maxlen mt8901_memif_maxlen[] = {
+	{ .len = 4, .reg_value = 0, },
+	{ .len = 16, .reg_value = 1, },
+	{ .len = 32, .reg_value = 2, },
+	{ .len = 64, .reg_value = 3, },
+};
+
+static int mt8901_memif_set_maxlen(struct mtk_base_afe *afe,
+				   int id, unsigned int len)
+{
+	int i, value = 0;
+	struct mtk_base_afe_memif *memif = &afe->memif[id];
+	const struct mtk_base_memif_data *data = memif->data;
+
+	if (data->maxlen_reg < 0)
+		return 0;
+
+	for (i = 0; i < ARRAY_SIZE(mt8901_memif_maxlen); i++)
+		if (mt8901_memif_maxlen[i].len == len)
+			value = mt8901_memif_maxlen[i].reg_value;
+
+	regmap_update_bits(afe->regmap, data->maxlen_reg,
+			   data->maxlen_mask << data->maxlen_shift,
+			   value << data->maxlen_shift);
+
+	return 0;
+}
+
+static int mt8901_memif_set_domain(struct mtk_base_afe *afe,
+				   int id, unsigned int domain)
+{
+	struct mtk_base_afe_memif *memif = &afe->memif[id];
+	const struct mtk_base_memif_data *data = memif->data;
+
+	if (data->domain_reg >= 0)
+		regmap_update_bits(afe->regmap, data->domain_reg,
+				   data->domain_mask << data->domain_shift,
+				   domain << data->domain_shift);
+
+	return 0;
+}
+
+static void mt8901_afe_irq_clear(struct mtk_base_afe *afe,
+				 const struct mtk_base_irq_data *irq_data)
+{
+	unsigned int val = 0;
+
+	regmap_read(afe->regmap, irq_data->irq_clr_reg, &val);
+	regmap_update_bits(afe->regmap, irq_data->irq_clr_reg,
+			   BIT(irq_data->irq_clr_shift),
+			   ~val & BIT(irq_data->irq_clr_shift));
+}
+
+static void mt8901_afe_irq_enable(struct mtk_base_afe *afe,
+				  const struct mtk_base_irq_data *irq_data)
+{
+	if (irq_data->irq_mask_reg >= 0)
+		regmap_set_bits(afe->regmap, irq_data->irq_mask_reg,
+				BIT(irq_data->irq_mask_shift));
+
+	if (irq_data->irq_en_reg >= 0)
+		regmap_set_bits(afe->regmap, irq_data->irq_en_reg,
+				BIT(irq_data->irq_en_shift));
+}
+
+static void mt8901_afe_irq_disable(struct mtk_base_afe *afe,
+				   const struct mtk_base_irq_data *irq_data)
+{
+	if (irq_data->irq_en_reg >= 0)
+		regmap_clear_bits(afe->regmap, irq_data->irq_en_reg,
+				  BIT(irq_data->irq_en_shift));
+
+	/* clear pending IRQ */
+	mt8901_afe_irq_clear(afe, irq_data);
+
+	if (irq_data->irq_mask_reg >= 0)
+		regmap_clear_bits(afe->regmap, irq_data->irq_mask_reg,
+				  BIT(irq_data->irq_mask_shift));
+}
+
+static void mt8901_afe_irq_configure(struct mtk_base_afe *afe, int id,
+				     int fs, unsigned int domain,
+				     unsigned int counter)
+{
+	struct mtk_base_afe_memif *memif = &afe->memif[id];
+	struct mtk_base_afe_irq *irqs = &afe->irqs[memif->irq_usage];
+	const struct mtk_base_irq_data *irq_data = irqs->irq_data;
+	int msk, shift;
+
+	/* set irq counter */
+	msk = irq_data->irq_cnt_maskbit;
+	shift = irq_data->irq_cnt_shift;
+	regmap_update_bits(afe->regmap, irq_data->irq_cnt_reg,
+			   msk << shift, counter << shift);
+
+	if (irq_data->irq_fs_reg >= 0) {
+		msk = irq_data->irq_fs_maskbit;
+		shift = irq_data->irq_fs_shift;
+		regmap_update_bits(afe->regmap, irq_data->irq_fs_reg,
+				   msk << shift, fs << shift);
+	}
+
+	if (irq_data->irq_domain_reg >= 0) {
+		msk = irq_data->irq_domain_maskbit;
+		shift = irq_data->irq_domain_shift;
+		regmap_update_bits(afe->regmap, irq_data->irq_domain_reg,
+				   msk << shift, domain << shift);
+	}
+}
+
+static unsigned long mt8901_get_prefetch_delay(struct mtk_base_afe *afe,
+					       int id, unsigned int minlen,
+					       unsigned int rate,
+					       unsigned int channel,
+					       unsigned int bitwidth)
+{
+	unsigned long delay_us = 0;
+	unsigned long pbuf_delay;
+
+	if (rate == 0 || channel == 0 || bitwidth == 0) {
+		dev_warn(afe->dev,
+			 "%s(), unexpected parameter rate %u, ch %u, bit %u\n",
+			 __func__, rate, channel, bitwidth);
+		return 0;
+	}
+
+	delay_us = IO_INTF_DELAY_IN_SAMPLES +
+		   SERIAL_TO_PARALLEL_DELAY_IN_SAMPLES +
+		   CHANNEL_MERGE_DELAY_IN_SAMPLES +
+		   INTERCONN_DELAY_IN_SAMPLES;
+
+	pbuf_delay = minlen * BITS_PER_BYTE / (channel * bitwidth);
+	delay_us += pbuf_delay;
+	delay_us = delay_us * MICROSECONDS_PER_SECOND / rate;
+
+	return delay_us;
+}
-- 
2.45.2


