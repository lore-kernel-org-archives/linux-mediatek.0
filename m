Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D015A60A5BE9
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 10:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xa2NirvX;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=OmmnkM9G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2QYS5fyinh5LWTOrVdHHIOpRS/DgOfs7rmP4208fVNM=; b=xa2NirvX0RWgFsSmLeF4tY5PF4
	zKs0scMrgRbsCdkKQGQS7DYD88kwSlMiqxg+M3bbxI/HiQ10YXeh8LcUrtiyplyxFFOeLwqImqZ+J
	a/IpoBzBCKdoJG5OP43t9PVrajH11rb3Mp9X50BzMH1E0O4VoX2fPDr0DWLy7TFZMTuFUenHLabi+
	bM0PMQxbGHas676BlkvhDQWsr+FJVuUYeT35slVjvG5K/spdTRmASvPL/lapQy33pa8QrP4U8p4x5
	UUznFh6TPIgPBX8rFNI6hHqoDTwM8LdP+WsFPl1f/4RKfJG8cmrA8AdIWRq42ll3ufZlDxSZRv5uw
	FAIrhyyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxTY-00000000LFf-2OR5;
	Fri, 11 Dec 2026 10:03:40 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxTP-00000000L5f-1sMI;
	Fri, 11 Dec 2026 10:03:32 +0000
X-UUID: 1b7f3deaf54a11f1a36277631523a8d6-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=2QYS5fyinh5LWTOrVdHHIOpRS/DgOfs7rmP4208fVNM=;
	b=OmmnkM9GIcxkJNAR5d2jj/PvtF7bgb3KQQ1nCU6tJqT5QWjAag5B9naEwcYreTF+E17Z2lkPCZ1nEe6pIYHGBRZZ6seJ9H7SEH4InlV+3O9HxuSnY46XhdEW/gfImkYRSBFcXsJ8JRGU0b4c0YHjNsi9nuvcDvIGU52bxaBexug=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:61f6997c-5a7b-401e-8426-6f0d5a54b4d8,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:6c97accc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BE
	C:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1b7f3deaf54a11f1a36277631523a8d6-20261211
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw01.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 490144399; Fri, 11 Dec 2026 03:03:26 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 18:03:23 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 18:03:23 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias
 Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 06/15] ASoC: mediatek: mt8901: add channel merge support
Date: Fri, 11 Dec 2026 18:03:11 +0800
Message-ID: <20261211100320.55882-7-trevor.wu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261211100320.55882-1-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_020331_492527_A2081EE7 
X-CRM114-Status: GOOD (  22.81  )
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

Start the AFE platform driver of the MediaTek MT8901 SoC, which is
described by ACPI. Add the sample rates and the selection of the
sample rate setting, the description of the channel merge (CM) blocks
used by the uplink memifs, and the functions that find the CM of a
stream, derive its update count, and configure and enable it.

Co-developed-by: Weiyi Hsieh <weiyi.hsieh@mediatek.com>
Signed-off-by: Weiyi Hsieh <weiyi.hsieh@mediatek.com>
Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 sound/soc/mediatek/mt8901/mt8901-afe-common.h |  49 ++++
 sound/soc/mediatek/mt8901/mt8901-afe-pcm.c    | 261 ++++++++++++++++++
 2 files changed, 310 insertions(+)
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-afe-common.h
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-afe-pcm.c

diff --git a/sound/soc/mediatek/mt8901/mt8901-afe-common.h b/sound/soc/mediatek/mt8901/mt8901-afe-common.h
new file mode 100644
index 000000000000..041dee44bda2
--- /dev/null
+++ b/sound/soc/mediatek/mt8901/mt8901-afe-common.h
@@ -0,0 +1,49 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * mt8901-afe-common.h  --  MediaTek 8901 audio driver definitions
+ *
+ * Copyright (c) 2026 MediaTek Inc.
+ * Author: Trevor Wu <trevor.wu@mediatek.com>
+ *         Weiyi Hsieh <weiyi.hsieh@mediatek.com>
+ */
+#ifndef _MT_8901_AFE_COMMON_H_
+#define _MT_8901_AFE_COMMON_H_
+
+#include <linux/list.h>
+#include <linux/regmap.h>
+#include <sound/soc.h>
+#include "../common/mtk-base-afe.h"
+
+enum {
+	MT8901_DAI_START,
+	MT8901_AFE_MEMIF_START = MT8901_DAI_START,
+	MT8901_AFE_MEMIF_DL0 = MT8901_AFE_MEMIF_START,
+	MT8901_AFE_MEMIF_DL1,
+	MT8901_AFE_MEMIF_DL2,
+	MT8901_AFE_MEMIF_DL3,
+	MT8901_AFE_MEMIF_DL4,
+	MT8901_AFE_MEMIF_DL5,
+	MT8901_AFE_MEMIF_DL_24CH_0,
+	MT8901_AFE_MEMIF_UL_START,
+	MT8901_AFE_MEMIF_UL0 = MT8901_AFE_MEMIF_UL_START,
+	MT8901_AFE_MEMIF_UL1,
+	MT8901_AFE_MEMIF_UL2,
+	MT8901_AFE_MEMIF_UL3,
+	MT8901_AFE_MEMIF_UL4,
+	MT8901_AFE_MEMIF_UL5,
+	MT8901_AFE_MEMIF_VUL_CM0,
+	MT8901_AFE_MEMIF_VUL_CM1,
+	MT8901_AFE_MEMIF_VUL_CM2,
+	MT8901_AFE_MEMIF_END,
+	MT8901_AFE_MEMIF_NUM = (MT8901_AFE_MEMIF_END - MT8901_AFE_MEMIF_START),
+	MT8901_DAI_END = MT8901_AFE_MEMIF_END,
+	MT8901_DAI_NUM = (MT8901_DAI_END - MT8901_DAI_START),
+};
+
+struct mtk_dai_memif_irq_priv {
+	unsigned int asys_timing_sel;
+};
+
+int mt8901_afe_fs_timing(struct device *dev, unsigned int rate);
+
+#endif
diff --git a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
new file mode 100644
index 000000000000..f82fa6ba233a
--- /dev/null
+++ b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
@@ -0,0 +1,261 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * MediaTek ALSA SoC AFE platform driver for 8901
+ *
+ * Copyright (c) 2026 MediaTek Inc.
+ * Author: Trevor Wu <trevor.wu@mediatek.com>
+ *         Weiyi Hsieh <weiyi.hsieh@mediatek.com>
+ */
+
+#include "mt8901-afe-common.h"
+#include "mt8901-reg.h"
+
+#define CLK_RATE_26M		26000000
+#define CM_UPDATE_CNT_OFFSET	10
+
+struct mt8901_afe_rate {
+	unsigned int rate;
+	unsigned int reg_value;
+};
+
+static const struct mt8901_afe_rate mt8901_afe_rates[] = {
+	{ .rate = 8000, .reg_value = 0, },
+	{ .rate = 11025, .reg_value = 1, },
+	{ .rate = 12000, .reg_value = 2, },
+	{ .rate = 16000, .reg_value = 4, },
+	{ .rate = 22050, .reg_value = 5, },
+	{ .rate = 24000, .reg_value = 6, },
+	{ .rate = 32000, .reg_value = 8, },
+	{ .rate = 44100, .reg_value = 9, },
+	{ .rate = 48000, .reg_value = 10, },
+	{ .rate = 88200, .reg_value = 13, },
+	{ .rate = 96000, .reg_value = 14, },
+	{ .rate = 176400, .reg_value = 17, },
+	{ .rate = 192000, .reg_value = 18, },
+	{ .rate = 352800, .reg_value = 21, },
+	{ .rate = 384000, .reg_value = 22, },
+};
+
+int mt8901_afe_fs_timing(struct device *dev, unsigned int rate)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(mt8901_afe_rates); i++)
+		if (mt8901_afe_rates[i].rate == rate)
+			return mt8901_afe_rates[i].reg_value;
+
+	dev_err(dev, "rate %u invalid!!!\n", rate);
+
+	return -EINVAL;
+}
+
+enum {
+	MT8901_AFE_CM0,
+	MT8901_AFE_CM1,
+	MT8901_AFE_CM2,
+	MT8901_AFE_CM_NUM,
+};
+
+struct mt8901_afe_channel_merge {
+	int id;
+	int reg;
+	unsigned int sel_shift;
+	unsigned int sel_maskbit;
+	unsigned int sel_default;
+	unsigned int ch_num_shift;
+	unsigned int ch_num_maskbit;
+	unsigned int en_shift;
+	unsigned int en_maskbit;
+	unsigned int update_cnt_shift;
+	unsigned int update_cnt_maskbit;
+	unsigned int update_cnt_default;
+	unsigned int domain_shift;
+	unsigned int domain_maskbit;
+	unsigned int fs_shift;
+	unsigned int fs_maskbit;
+	unsigned int output_mux_shift;
+	unsigned int output_mux_maskbit;
+};
+
+static const struct mt8901_afe_channel_merge
+	mt8901_afe_cm[MT8901_AFE_CM_NUM] = {
+	[MT8901_AFE_CM0] = {
+		.id = MT8901_AFE_CM0,
+		.reg = AFE_CM0_CON0,
+		.sel_shift = 31,
+		.sel_maskbit = 0x1,
+		.sel_default = 0,
+		.ch_num_shift = 2,
+		.ch_num_maskbit = 0x1f,
+		.en_shift = 0,
+		.en_maskbit = 0x1,
+		.update_cnt_shift = 16,
+		.update_cnt_maskbit = 0x7fff,
+		.update_cnt_default = 0x6,
+		.domain_shift = 13,
+		.domain_maskbit = 0x7,
+		.fs_shift = 8,
+		.fs_maskbit = 0x1f,
+		.output_mux_shift = 7,
+		.output_mux_maskbit = 0x1,
+	},
+	[MT8901_AFE_CM1] = {
+		.id = MT8901_AFE_CM1,
+		.reg = AFE_CM1_CON0,
+		.sel_shift = 31,
+		.sel_maskbit = 0x1,
+		.sel_default = 0,
+		.ch_num_shift = 2,
+		.ch_num_maskbit = 0x1f,
+		.en_shift = 0,
+		.en_maskbit = 0x1,
+		.update_cnt_shift = 16,
+		.update_cnt_maskbit = 0x7fff,
+		.update_cnt_default = 0x6,
+		.domain_shift = 13,
+		.domain_maskbit = 0x7,
+		.fs_shift = 8,
+		.fs_maskbit = 0x1f,
+		.output_mux_shift = 7,
+		.output_mux_maskbit = 0x1,
+	},
+	[MT8901_AFE_CM2] = {
+		.id = MT8901_AFE_CM2,
+		.reg = AFE_CM2_CON0,
+		.sel_shift = 31,
+		.sel_maskbit = 0x1,
+		.sel_default = 0,
+		.ch_num_shift = 2,
+		.ch_num_maskbit = 0x1f,
+		.en_shift = 0,
+		.en_maskbit = 0x1,
+		.update_cnt_shift = 16,
+		.update_cnt_maskbit = 0x7fff,
+		.update_cnt_default = 0x6,
+		.domain_shift = 13,
+		.domain_maskbit = 0x7,
+		.fs_shift = 8,
+		.fs_maskbit = 0x1f,
+		.output_mux_shift = 7,
+		.output_mux_maskbit = 0x1,
+	},
+};
+
+static int mt8901_afe_memif_is_ul(int id)
+{
+	if (id >= MT8901_AFE_MEMIF_UL_START && id < MT8901_AFE_MEMIF_END)
+		return 1;
+	else
+		return 0;
+}
+
+static const struct mt8901_afe_channel_merge *
+	mt8901_afe_found_cm(struct snd_soc_dai *dai)
+{
+	struct mtk_base_afe *afe = snd_soc_dai_get_drvdata(dai);
+	int id = -EINVAL;
+
+	if (mt8901_afe_memif_is_ul(dai->id) == 0)
+		return NULL;
+
+	switch (dai->id) {
+	case MT8901_AFE_MEMIF_VUL_CM0:
+		id = MT8901_AFE_CM0;
+		break;
+	case MT8901_AFE_MEMIF_VUL_CM1:
+		id = MT8901_AFE_CM1;
+		break;
+	case MT8901_AFE_MEMIF_VUL_CM2:
+		id = MT8901_AFE_CM2;
+		break;
+	default:
+		break;
+	}
+
+	if (id < 0) {
+		dev_dbg(afe->dev, "%s, memif %d cannot find CM!\n",
+			__func__, dai->id);
+		return NULL;
+	}
+
+	return &mt8901_afe_cm[id];
+}
+
+static unsigned int mt8901_afe_cm_derive_update_cnt(unsigned int rate,
+						    unsigned int channels)
+{
+	unsigned int cnt;
+
+	if (!rate || !channels)
+		return 0;
+
+	/* ((26M/fs) - 10) / ceil(ch/2) - 1 */
+	cnt = CLK_RATE_26M / rate;
+	if (cnt <= CM_UPDATE_CNT_OFFSET)
+		return 0;
+
+	cnt = (cnt - CM_UPDATE_CNT_OFFSET) / ((channels + 1) / 2);
+	if (cnt <= 1)
+		return 0;
+
+	return cnt - 1;
+}
+
+static int mt8901_afe_config_cm(struct mtk_base_afe *afe,
+				const struct mt8901_afe_channel_merge *cm,
+				unsigned int channels, unsigned int rate,
+				unsigned int domain)
+{
+	unsigned int update_cnt;
+	int fs_index;
+
+	if (!cm)
+		return -EINVAL;
+
+	fs_index = mt8901_afe_fs_timing(afe->dev, rate);
+	if (fs_index < 0)
+		return fs_index;
+
+	regmap_update_bits(afe->regmap,
+			   cm->reg,
+			   cm->sel_maskbit << cm->sel_shift,
+			   cm->sel_default << cm->sel_shift);
+
+	regmap_update_bits(afe->regmap,
+			   cm->reg,
+			   cm->ch_num_maskbit << cm->ch_num_shift,
+			   (channels - 1) << cm->ch_num_shift);
+
+	update_cnt = mt8901_afe_cm_derive_update_cnt(rate, channels);
+	regmap_update_bits(afe->regmap,
+			   cm->reg,
+			   cm->update_cnt_maskbit << cm->update_cnt_shift,
+			   update_cnt << cm->update_cnt_shift);
+
+	regmap_update_bits(afe->regmap,
+			   cm->reg,
+			   cm->domain_maskbit << cm->domain_shift,
+			   domain << cm->domain_shift);
+
+	regmap_update_bits(afe->regmap,
+			   cm->reg,
+			   cm->fs_maskbit << cm->fs_shift,
+			   (unsigned int)fs_index << cm->fs_shift);
+
+	return 0;
+}
+
+static int mt8901_afe_enable_cm(struct mtk_base_afe *afe,
+				const struct mt8901_afe_channel_merge *cm,
+				bool enable)
+{
+	if (!cm)
+		return -EINVAL;
+
+	regmap_update_bits(afe->regmap,
+			   cm->reg,
+			   cm->en_maskbit << cm->en_shift,
+			   enable << cm->en_shift);
+
+	return 0;
+}
-- 
2.45.2


