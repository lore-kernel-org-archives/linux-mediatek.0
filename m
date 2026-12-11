Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65ECB60A380A
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 09:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F7bagmAB;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=MRumDScN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tQgjP97unda5J6nlEOekbtf02n6trvVYUv48JpvqArg=; b=F7bagmAB/iyGPVIOPGjONYTh1n
	lwBJaDMnUMAj4S7QJIHJhB7o+dKX3nJjmvwMe1xQgKRQ9aXFnu+goYGGOFu5oxsOw4WhThJ8jjti0
	Q5aMa6F8mP6vdIFR3VtYTSqUTU3fjdEYB9RYkp05gXg6m6EmeBnfdUzaEOEVpJIf2TRaAsvbHefSa
	Jahzhx7Z271EyZnnti6yHmRf0yqcQV3LRPdWKQnMO+EDfouY6PmTxSq4ETTykO8QaY51CmsTUQCBY
	H+IFQKd4bg5lVr+16jX2iKwWDUMUNVZl+oLrtr5eanWrYNKNftgVRF0PONAM/JIqQlgM/bkcTOSvo
	Rjlt6klQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwvw-00000000DkY-0140;
	Fri, 11 Dec 2026 09:28:56 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwvq-00000000DbY-2g4c;
	Fri, 11 Dec 2026 09:28:53 +0000
X-UUID: 41408732f54511f1a36277631523a8d6-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=tQgjP97unda5J6nlEOekbtf02n6trvVYUv48JpvqArg=;
	b=MRumDScNHZZKdvNXP9v8eI2IUPkax1TdLH3BDr+JwD0Chgl3mGAMWYYBsvUWQ7kTSNy3Diu5b25TJxTtLnGxZYw80t8rIiXOBmRiqPL4OVPl+pcuowbEMPrzR8SGP2/Hgw/psnsUcgIGOmY/MbkbqsLeHyUfT07KOMdZVX2p7XE=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:495859a3-a47a-49bb-8e4b-34869702ce89,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:ce43ae65-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 41408732f54511f1a36277631523a8d6-20261211
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw01.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 710604771; Fri, 11 Dec 2026 02:28:42 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 17:28:39 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 17:28:39 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Vinod Koul <vkoul@kernel.org>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 05/12] soundwire: mediatek: add SoundWire top control
Date: Fri, 11 Dec 2026 17:27:39 +0800
Message-ID: <20261211092750.47819-6-trevor.wu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261211092750.47819-1-trevor.wu@mediatek.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_012850_746817_E1D4110F 
X-CRM114-Status: GOOD (  25.08  )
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

Add the control of the SoundWire top block: the register accessors
on the AFE regmap, the configuration selection, initial settings and
delay configuration, the PDI configuration and engine enabling, the
group sync handling, and the stream enabling and disabling.

Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 drivers/soundwire/mediatek/mtk-sdw-common.h |   2 +
 drivers/soundwire/mediatek/mtk-sdw-top.c    | 304 ++++++++++++++++++++
 drivers/soundwire/mediatek/mtk-sdw-top.h    | 137 +++++++++
 3 files changed, 443 insertions(+)
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-top.c
 create mode 100644 drivers/soundwire/mediatek/mtk-sdw-top.h

diff --git a/drivers/soundwire/mediatek/mtk-sdw-common.h b/drivers/soundwire/mediatek/mtk-sdw-common.h
index 9b9e7a0ec51c..45a518415541 100644
--- a/drivers/soundwire/mediatek/mtk-sdw-common.h
+++ b/drivers/soundwire/mediatek/mtk-sdw-common.h
@@ -10,6 +10,7 @@
 
 #include <linux/bitops.h>
 #include "mtk-sdw-core.h"
+#include "mtk-sdw-top.h"
 
 struct regmap;
 struct mtk_sdw;
@@ -70,6 +71,7 @@ struct mtk_sdw {
 	int num_links;
 	u32 controller_list;
 	u32 controller_en_list;
+	struct mtk_sdw_top top;
 	u32 hw_ver;
 	struct mtk_sdw_dai *dais;
 	int num_dais;
diff --git a/drivers/soundwire/mediatek/mtk-sdw-top.c b/drivers/soundwire/mediatek/mtk-sdw-top.c
new file mode 100644
index 000000000000..b3177e50df26
--- /dev/null
+++ b/drivers/soundwire/mediatek/mtk-sdw-top.c
@@ -0,0 +1,304 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * MediaTek SoundWire master - top control
+ *
+ * Copyright (c) 2026 MediaTek Inc.
+ * Author: Trevor Wu <trevor.wu@mediatek.com>
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bitops.h>
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/mutex.h>
+#include <linux/regmap.h>
+#include "mtk-sdw-common.h"
+#include "mtk-sdw-top.h"
+
+static const struct mtk_sdw_top_cfg mtk_sdw_top_cfgs[MTK_SDW_TOP_VER_MAX] = {
+	[MTK_SDW_TOP_VER_0] = {
+		.name     = "hw_8901",
+		.reg = {
+			.tzd_delay_reg = SDW_TOP_CON0,
+			.tzd_delay_sel = GENMASK(5, 3),
+			.tzd_inverse = BIT(2),
+			.tzd_delay_en = BIT(1),
+			.phy_delay_reg = SDW_TOP_CON1,
+			.phy_delay_sel = GENMASK(3, 1),
+			.phy_double_delay_sel = GENMASK(6, 4),
+		},
+	},
+};
+
+static void topcon_updatel(struct mtk_sdw_top *top, u32 off, u32 mask, u32 val)
+{
+	int ret;
+
+	ret = regmap_write_bits(top->regmap, AFE_SDW_TOP_CON_REG_BASE + off,
+				mask, val);
+	if (ret)
+		dev_err(top->dev, "failed to update top con reg 0x%x: %d\n",
+			off, ret);
+}
+
+static void toppdi_updatel(struct mtk_sdw_top *top, u32 off, u32 mask, u32 val)
+{
+	int ret;
+
+	ret = regmap_write_bits(top->regmap, AFE_SDW_TOP_PDI_REG_BASE + off,
+				mask, val);
+	if (ret)
+		dev_err(top->dev, "failed to update top pdi reg 0x%x: %d\n",
+			off, ret);
+}
+
+static inline u32 mtk_field_prep(u32 mask, u32 val)
+{
+	if (!mask)
+		return 0;
+	return (val << __bf_shf(mask)) & mask;
+}
+
+static int mtk_sdw_top_config_select(struct mtk_sdw_top *top, int hw_ver)
+{
+	int ver_id;
+
+	switch (hw_ver) {
+	case MTK_SDW_HW_VER_MT8901:
+	case MTK_SDW_HW_VER_MT8971:
+		ver_id = MTK_SDW_TOP_VER_0;
+		break;
+	default:
+		dev_err(top->dev, "unsupported  hw-ver %d\n", hw_ver);
+		return -EINVAL;
+	}
+
+	top->cfg = &mtk_sdw_top_cfgs[ver_id];
+	dev_info(top->dev, "SoundWire top variant: %s (hw-ver %u)\n",
+		 top->cfg->name, hw_ver);
+	return 0;
+}
+
+static void mtk_sdw_top_init_settings(struct mtk_sdw_top *top)
+{
+	topcon_updatel(top, SDW_TOP_CON0, SDW_TOP_CON0_GSYNC_DIR_CTRL,
+		       SDW_TOP_CON0_GSYNC_DIR_CTRL);
+}
+
+static void mtk_sdw_top_configure_delays(struct mtk_sdw_top *top)
+{
+	u32 val = 0;
+	u32 mask;
+	const struct mtk_sdw_top_reg *top_reg = &top->cfg->reg;
+
+	mask = top_reg->tzd_delay_sel | top_reg->tzd_inverse |
+		top_reg->tzd_delay_en;
+	if (top->tzd_inverse)
+		val |= top_reg->tzd_inverse;
+	if (top->tzd_delay) {
+		val |= mtk_field_prep(top_reg->tzd_delay_sel,
+				      top->tzd_delay - 1);
+		val |= top_reg->tzd_delay_en;
+	}
+	topcon_updatel(top, top_reg->tzd_delay_reg, mask, val);
+
+	val = 0;
+	mask = top_reg->phy_delay_sel | top_reg->phy_double_delay_sel;
+	val |= mtk_field_prep(top_reg->phy_delay_sel, top->phy_delay);
+	val |= mtk_field_prep(top_reg->phy_double_delay_sel,
+			   top->phy_double_delay);
+
+	topcon_updatel(top, top_reg->phy_delay_reg, mask, val);
+}
+
+int mtk_sdw_top_init(struct mtk_sdw_top *top, struct device *dev,
+		     struct regmap *regmap, int hw_ver)
+{
+	int ret;
+
+	top->dev = dev;
+	top->regmap = regmap;
+	mutex_init(&top->group_lock);
+
+	ret = mtk_sdw_top_config_select(top, hw_ver);
+	if (ret)
+		return ret;
+
+	mtk_sdw_top_init_settings(top);
+	mtk_sdw_top_configure_delays(top);
+
+	return 0;
+}
+
+void mtk_sdw_top_configure_pdi(struct mtk_sdw_top *top, u32 pdi,
+			       struct mtk_sdw_top_pdi_params *param)
+{
+	u32 val = 0;
+	u32 mask = 0;
+
+	mask |= SDW_TOP_PDI_GROUP_SYNC;
+
+	val |= FIELD_PREP(SDW_TOP_PDI_SLAVE_MODE, param->slave_mode);
+	mask |= SDW_TOP_PDI_SLAVE_MODE;
+
+	val |= FIELD_PREP(SDW_TOP_PDI_BRA_SLAVE, param->bra_slave);
+	mask |= SDW_TOP_PDI_BRA_SLAVE;
+
+	val |= FIELD_PREP(SDW_TOP_PDI_BRA_EOP, param->bra_eop);
+	mask |= SDW_TOP_PDI_BRA_EOP;
+
+	val |= FIELD_PREP(SDW_TOP_PDI_BRA_MODE, param->bra_mode);
+	mask |= SDW_TOP_PDI_BRA_MODE;
+
+	val |= FIELD_PREP(SDW_TOP_PDI_DMIC_1XEN, param->dmic_1xen);
+	mask |= SDW_TOP_PDI_DMIC_1XEN;
+
+	val |= FIELD_PREP(SDW_TOP_PDI_PDM_ONE_WIRE, param->pdm_one_wire);
+	mask |= SDW_TOP_PDI_PDM_ONE_WIRE;
+
+	val |= FIELD_PREP(SDW_TOP_PDI_PDM_MODE, param->pdm_mode);
+	mask |= SDW_TOP_PDI_PDM_MODE;
+
+	val |= FIELD_PREP(SDW_TOP_PDI_HD_SEL, param->hd_sel);
+	mask |= SDW_TOP_PDI_HD_SEL;
+
+	val |= FIELD_PREP(SDW_TOP_PDI_CLOCK, param->clock);
+	mask |= SDW_TOP_PDI_CLOCK;
+
+	val |= FIELD_PREP(SDW_TOP_PDI_PDM2PCM, param->pdm2pcm);
+	mask |= SDW_TOP_PDI_PDM2PCM;
+
+	val |= FIELD_PREP(SDW_TOP_PDI_IP_SEL, param->sdw_ip_sel);
+	mask |= SDW_TOP_PDI_IP_SEL;
+
+	val |= FIELD_PREP(SDW_TOP_PDI_DOMAIN, param->domain);
+	mask |= SDW_TOP_PDI_DOMAIN;
+
+	val |= FIELD_PREP(SDW_TOP_PDI_FS, param->fs);
+	mask |= SDW_TOP_PDI_FS;
+
+	toppdi_updatel(top, SDW_TOP_PDIN_CON0(pdi), mask, val);
+}
+
+static void mtk_sdw_top_enable_pdi_engen(struct mtk_sdw_top *top, u32 pdi,
+					 bool enable)
+{
+	toppdi_updatel(top, SDW_TOP_PDIN_CON0(pdi), SDW_TOP_PDI_EN,
+		       enable ? SDW_TOP_PDI_EN : 0);
+}
+
+static void mtk_sdw_top_enable_group_sync(struct mtk_sdw_top *top, u32 pdi,
+					  bool enable)
+{
+	toppdi_updatel(top, SDW_TOP_PDIN_CON0(pdi), SDW_TOP_PDI_GROUP_SYNC_ON,
+		       enable ? SDW_TOP_PDI_GROUP_SYNC_ON : 0);
+}
+
+static void mtk_sdw_top_config_group_sync(struct mtk_sdw_top *top, u32 pdi,
+					  u32 group)
+{
+	toppdi_updatel(top, SDW_TOP_PDIN_CON0(pdi), SDW_TOP_PDI_GROUP_SYNC,
+		       FIELD_PREP(SDW_TOP_PDI_GROUP_SYNC, group));
+}
+
+int mtk_sdw_top_group_sync_config_get(struct mtk_sdw_top *top, u8 id, u32 *cfg)
+{
+	if (id > MTK_SDW_MAX_GROUP_SYNC)
+		return -EINVAL;
+	else if (id == GROUP_SYNC_NONE)
+		*cfg = 0;
+	else
+		*cfg = BIT(id - 1);
+
+	return 0;
+}
+
+int mtk_sdw_top_group_sync_acquire(struct mtk_sdw_top *top, bool is_tx)
+{
+	u8 min_id = is_tx ? TOP_GROUP_SYNC_TX_MIN_ID : TOP_GROUP_SYNC_RX_MIN_ID;
+	u8 max_id = is_tx ? TOP_GROUP_SYNC_TX_MAX_ID : TOP_GROUP_SYNC_RX_MAX_ID;
+	int best = -1;
+	int best_refcnt = INT_MAX;
+	int i, idx;
+
+	guard(mutex)(&top->group_lock);
+
+	for (i = 0; i < MTK_SDW_MAX_GROUP_SYNC; i++) {
+		idx = is_tx ? i : (MTK_SDW_MAX_GROUP_SYNC - 1 - i);
+
+		if (idx < min_id - 1 || idx > max_id - 1)
+			continue;
+		if (top->group_refcnt[idx] < best_refcnt) {
+			best = idx;
+			best_refcnt = top->group_refcnt[idx];
+		}
+	}
+	if (best < 0)
+		return -EINVAL;
+
+	top->group_refcnt[best]++;
+	return best + 1;        /* 1-based id */
+}
+
+void mtk_sdw_top_group_sync_release(struct mtk_sdw_top *top, u8 id)
+{
+	if (id == 0 || id > MTK_SDW_MAX_GROUP_SYNC)
+		return;
+
+	guard(mutex)(&top->group_lock);
+
+	if (top->group_refcnt[id - 1] <= 0) {
+		dev_err(top->dev, "unexpected refcnt %d\n",
+			top->group_refcnt[id - 1]);
+		return;
+	}
+	top->group_refcnt[id - 1]--;
+}
+
+int mtk_sdw_top_enable_stream(struct mtk_sdw_top *top,
+			      const struct mtk_sdw_top_stream *stream,
+			      const struct mtk_sdw_top_pdi_params *params,
+			      const struct mtk_sdw_pdi_params *pdi,
+			      unsigned int pdi_count)
+{
+	unsigned int i;
+
+	for (i = 0; i < pdi_count; i++)
+		mtk_sdw_top_enable_pdi_engen(top, pdi[i].pdi_num, true);
+
+	if (stream->need_enable_delay)
+		usleep_range(1000, 1100);
+
+	if (stream->use_group_sync) {
+		for (i = 0; i < pdi_count; i++)
+			mtk_sdw_top_config_group_sync(top, pdi[i].pdi_num,
+						      params[i].group_sync);
+		for (i = 0; i < pdi_count; i++)
+			mtk_sdw_top_enable_group_sync(top, pdi[i].pdi_num,
+						      true);
+	}
+
+	return 0;
+}
+
+int mtk_sdw_top_disable_stream(struct mtk_sdw_top *top,
+			       const struct mtk_sdw_top_stream *stream,
+			       const struct mtk_sdw_pdi_params *pdi,
+			       unsigned int pdi_count)
+{
+	unsigned int i;
+
+	for (i = 0; i < pdi_count; i++)
+		mtk_sdw_top_enable_pdi_engen(top, pdi[i].pdi_num, false);
+
+	if (stream->use_group_sync) {
+		for (i = 0; i < pdi_count; i++)
+			mtk_sdw_top_enable_group_sync(top, pdi[i].pdi_num,
+						      false);
+
+		for (i = 0; i < pdi_count; i++)
+			mtk_sdw_top_config_group_sync(top, pdi[i].pdi_num, 0);
+	}
+
+	return 0;
+}
diff --git a/drivers/soundwire/mediatek/mtk-sdw-top.h b/drivers/soundwire/mediatek/mtk-sdw-top.h
new file mode 100644
index 000000000000..477cbb00fe0c
--- /dev/null
+++ b/drivers/soundwire/mediatek/mtk-sdw-top.h
@@ -0,0 +1,137 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * MediaTek SoundWire master - top control.
+ *
+ * Copyright (c) 2026 MediaTek Inc.
+ * Author: Trevor Wu <trevor.wu@mediatek.com>
+ */
+#ifndef __MTK_SDW_TOP_H
+#define __MTK_SDW_TOP_H
+
+#include <linux/bits.h>
+#include <linux/mutex.h>
+#include <linux/types.h>
+#include "mtk-sdw-core.h"
+
+struct device;
+struct regmap;
+
+#define MTK_SDW_MAX_GROUP_SYNC  4
+
+enum mtk_sdw_group_sync_sel {
+	GROUP_SYNC_NONE = 0,
+	GROUP_1_SYNC,
+	GROUP_2_SYNC,
+	GROUP_3_SYNC,
+	GROUP_4_SYNC,
+};
+
+enum mtk_sdw_top_ver {
+	MTK_SDW_TOP_VER_0 = 0,
+	MTK_SDW_TOP_VER_MAX,
+};
+
+/* SoundWire top blocks inside the AFE register space */
+#define AFE_SDW_TOP_PDI_REG_BASE          0x9000
+#define AFE_SDW_TOP_CON_REG_BASE          0x9048
+
+/* ---- SoundWire top registers (offsets that DON'T vary stay as #defines) ----
+ */
+#define SDW_TOP_PDIN_CON0(n)              ((n) * 4)   /* rel. top_pdi */
+#define SDW_TOP_PDI_EN                    BIT(0)
+#define SDW_TOP_PDI_FS                    GENMASK(5, 1)
+#define SDW_TOP_PDI_DOMAIN                GENMASK(8, 6)
+#define SDW_TOP_PDI_IP_SEL                BIT(9)
+#define SDW_TOP_PDI_PDM2PCM               BIT(10)
+#define SDW_TOP_PDI_CLOCK                 BIT(11)
+#define SDW_TOP_PDI_HD_SEL                BIT(12)
+#define SDW_TOP_PDI_PDM_MODE              BIT(13)
+#define SDW_TOP_PDI_PDM_ONE_WIRE          BIT(14)
+#define SDW_TOP_PDI_DMIC_1XEN             BIT(16)
+#define SDW_TOP_PDI_BRA_MODE              BIT(17)
+#define SDW_TOP_PDI_BRA_EOP               BIT(18)
+#define SDW_TOP_PDI_BRA_SLAVE             BIT(19)
+#define SDW_TOP_PDI_SLAVE_MODE            GENMASK(21, 20)
+#define SDW_TOP_PDI_GROUP_SYNC_ON         BIT(22)
+#define SDW_TOP_PDI_GROUP_SYNC            GENMASK(26, 23)
+
+#define SDW_TOP_CON0                      0x0000      /* rel. top_con */
+#define SDW_TOP_CON0_GSYNC_DIR_CTRL       BIT(7)
+
+#define SDW_TOP_CON1                      0x0004
+
+#define TOP_GROUP_SYNC_TX_MIN_ID      1
+#define TOP_GROUP_SYNC_TX_MAX_ID      2
+#define TOP_GROUP_SYNC_RX_MIN_ID      1
+#define TOP_GROUP_SYNC_RX_MAX_ID      4
+
+struct mtk_sdw_top_pdi_params {
+	u32 group_sync;
+	u32 slave_mode;
+	u32 bra_slave;
+	u32 bra_eop;
+	u32 bra_mode;
+	u32 dmic_1xen;
+	u32 pdm_one_wire;
+	u32 pdm_mode;
+	u32 hd_sel;
+	u32 clock;
+	u32 pdm2pcm;
+	u32 sdw_ip_sel;
+	u32 domain;
+	u32 fs;
+};
+
+/* top control state of one stream, kept per DAI */
+struct mtk_sdw_top_stream {
+	unsigned int group_sync_id;
+	bool use_group_sync;
+	bool need_enable_delay;
+};
+
+struct mtk_sdw_top_reg {
+	u32 tzd_delay_reg;
+	u32 tzd_delay_sel;
+	u32 tzd_inverse;
+	u32 tzd_delay_en;
+	u32 phy_delay_reg;
+	u32 phy_delay_sel;
+	u32 phy_double_delay_sel;
+};
+
+struct mtk_sdw_top_cfg {
+	const char *name;
+	struct mtk_sdw_top_reg reg;
+};
+
+struct mtk_sdw_top {
+	struct device *dev;
+	struct regmap *regmap;
+	const struct mtk_sdw_top_cfg *cfg;
+	/* group_lock: serializes group_refcnt[] group-sync allocation */
+	struct mutex group_lock;
+	int group_refcnt[MTK_SDW_MAX_GROUP_SYNC];
+	u32 tzd_delay;
+	bool tzd_inverse;
+	u32 phy_delay;
+	u32 phy_double_delay;
+};
+
+int mtk_sdw_top_init(struct mtk_sdw_top *top, struct device *dev,
+		     struct regmap *regmap, int hw_ver);
+void mtk_sdw_top_configure_pdi(struct mtk_sdw_top *top, u32 pdi,
+			       struct mtk_sdw_top_pdi_params *param);
+int mtk_sdw_top_group_sync_config_get(struct mtk_sdw_top *top, u8 id, u32 *cfg);
+int mtk_sdw_top_group_sync_acquire(struct mtk_sdw_top *top, bool is_tx);
+void mtk_sdw_top_group_sync_release(struct mtk_sdw_top *top, u8 id);
+int mtk_sdw_top_enable_stream(struct mtk_sdw_top *top,
+			      const struct mtk_sdw_top_stream *stream,
+			      const struct mtk_sdw_top_pdi_params *params,
+			      const struct mtk_sdw_pdi_params *pdi,
+			      unsigned int pdi_count);
+int mtk_sdw_top_disable_stream(struct mtk_sdw_top *top,
+			       const struct mtk_sdw_top_stream *stream,
+			       const struct mtk_sdw_pdi_params *pdi,
+			       unsigned int pdi_count);
+
+#endif /* __MTK_SDW_TOP_H */
-- 
2.45.2


