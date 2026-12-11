Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCAA606A698
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 09:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BUta90lQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=NLzyIW/c;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=nprXbd57
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yUG5wivapk27Mtw2Sz0XGrDbE1vJ09zzWeQA3DboABc=; b=BUta90lQ9E9R3hE61zEvikIi96
	guZ6FdHguF/Q02T0T6nGamubdl2upqWT3XbapIhkTZi7TvqcFg9ziK16mr9AUdQw2JU9hX/8feRiI
	2/zs9LKZIs/i5gOD3T3dHQ8VEMp9AsEh2CDgKs8PAlXRkEJZSFBpLBnNe5nZeVLZOlXsZoJ7EnUXt
	PepUtEtCTQKyF1UJyQdMBkitOfC6bjovP/fZ4ma39Tg3uK+N7XIE71jtlgKaIiQm0RUfT9b9FhgJI
	+1C6mMZZ1mATnZgB9TbyPT+p4mr5GOheKCHUDU0rX1WF6yIasDNAzY3t9RGH1VwoANn0Mzs13Ouye
	D4wAeF9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwwH-00000000EHe-0hbn;
	Fri, 11 Dec 2026 09:29:17 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbww3-00000000Dwo-0wjF;
	Fri, 11 Dec 2026 09:29:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=yUG5wivapk27Mtw2Sz0XGrDbE1vJ09zzWeQA3DboABc=; b=NLzyIW/cCtrwQ3QER2qcZaPUam
	/+wyvSqW3aipuCixByC+3djTbx5zRZnSp83sTOvyLpNar5XOymu8eiqnFgg7suH57HAqKXau9+/82
	NtGlkhLYLdb9EtepWyLW5nvEnn8CF8khDa7mCMjVfRGO7fpZ/E255qkPRY4Dw0z10I02Z2Sy7OojM
	JXqzmtaG7vfRn9zkClx2xINZDHHY5bnxXwF0WNDtnHz8Hj7jF/URLEoLXWUoJJNtn6aVsxyUCdNQZ
	FRAbnRrhEteEGyKEv6hYFIfyAiHbCd55hmB4YYBmP+h6MzZCs68xym+nHOaLJ3nsmY4GcynqzVWS9
	YsXEJUjw==;
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwvx-00000002T8E-0Hos;
	Fri, 11 Dec 2026 09:29:01 +0000
X-UUID: 4108d030f54511f1a170bf5142e12a73-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=yUG5wivapk27Mtw2Sz0XGrDbE1vJ09zzWeQA3DboABc=;
	b=nprXbd57xd7AmDcKTj7mZ5TAWPLxRfynt7s6g62dX7nBLgznQtPvD/TJx1TEgOwSYeWR9jvqn2N2xDjihHlANBIeB+GX3yVqjD37ecpNxDY4R2kB/9astwOjGS/Z3D+zKtBqlnvcq1EF90DHrlmf4jt6QNzWRjibqbevliTCWQ4=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:84bb3bac-cbf4-42de-a4a5-2caa14f22701,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:fc43accc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4108d030f54511f1a170bf5142e12a73-20261211
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 129952012; Fri, 11 Dec 2026 02:28:41 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS14N2.mediatek.inc (172.21.101.76) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 17:28:38 +0800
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
Subject: [PATCH 02/12] soundwire: mediatek: add bus properties and port configuration
Date: Fri, 11 Dec 2026 17:27:36 +0800
Message-ID: <20261211092750.47819-3-trevor.wu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261211092750.47819-1-trevor.wu@mediatek.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_092857_488155_2FE532C7 
X-CRM114-Status: GOOD (  23.03  )
X-Spam-Score: -0.2 (/)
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

Add reading of the master properties from the firmware, the bus
configuration, the data port parameter programming and channel
enabling, a data port register dump, and the computation of the
bus parameters together with the PDI and port configuration.

The padded channel count of the master hides the mirror mode from the
bus and gives the peripheral ports wrong offsets. Compute the
peripheral offsets again with the real channel count.

Co-developed-by: David Cemin <dcemin@nvidia.com>
Signed-off-by: David Cemin <dcemin@nvidia.com>
Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 drivers/soundwire/mediatek/mtk-sdw-core.c | 605 ++++++++++++++++++++++
 drivers/soundwire/mediatek/mtk-sdw-core.h |  33 ++
 2 files changed, 638 insertions(+)

diff --git a/drivers/soundwire/mediatek/mtk-sdw-core.c b/drivers/soundwire/mediatek/mtk-sdw-core.c
index 4b2af13cd786..5702cd515817 100644
--- a/drivers/soundwire/mediatek/mtk-sdw-core.c
+++ b/drivers/soundwire/mediatek/mtk-sdw-core.c
@@ -6,8 +6,17 @@
  * Author: Trevor Wu <trevor.wu@mediatek.com>
  */
 
+#include <linux/bitfield.h>
+#include <linux/iopoll.h>
+#include <linux/overflow.h>
+#include <linux/soundwire/sdw.h>
+#include <linux/soundwire/sdw_registers.h>
+#include "bus.h"
 #include "mtk-sdw-core.h"
 
+#define CORE_CMD_TIMEOUT_US   50000
+#define CORE_CMD_POLL_US      10
+
 /* ---- register helpers ---- */
 static u32 core_readl(struct mtk_sdw_core *core, u32 off)
 {
@@ -25,3 +34,599 @@ static void core_updatel(struct mtk_sdw_core *core, u32 off, u32 mask, u32 val)
 
 	core_writel(core, off, (tmp & ~mask) | (val & mask));
 }
+
+static int core_send_cmd(struct mtk_sdw_core *core, u32 cmd, u8 *rdata)
+{
+	u32 resp;
+	int ret;
+
+	core_writel(core, MCP_COMMAND(0), cmd);
+
+	ret = readl_poll_timeout(core->regs + MCP_STAT, resp,
+				 resp & MCP_STAT_RX_NE,
+				 CORE_CMD_POLL_US, CORE_CMD_TIMEOUT_US);
+	if (ret) {
+		dev_err(core->dev, "cmd 0x%08x timeout\n", cmd);
+		return SDW_CMD_TIMEOUT;
+	}
+
+	resp = core_readl(core, MCP_COMMAND(0));
+	if (FIELD_GET(MCP_RESP_NAK, resp))
+		return SDW_CMD_FAIL;
+	if (!FIELD_GET(MCP_RESP_ACK, resp))
+		return SDW_CMD_IGNORED;
+	if (rdata)
+		*rdata = FIELD_GET(MCP_RESP_RDATA, resp);
+
+	return SDW_CMD_OK;
+}
+
+static enum sdw_command_response
+mtk_program_scp_addr(struct mtk_sdw_core *core, struct sdw_msg *msg)
+{
+	int ret;
+	u32 p1 = FIELD_PREP(MCP_CMD_FIELD,    MCP_CMD_WRITE)     |
+		 FIELD_PREP(MCP_CMD_DEV_ADDR, msg->dev_num)      |
+		 FIELD_PREP(MCP_CMD_REG_ADDR, SDW_SCP_ADDRPAGE1) |
+		 FIELD_PREP(MCP_CMD_REG_DATA, msg->addr_page1);
+	u32 p2 = FIELD_PREP(MCP_CMD_FIELD,    MCP_CMD_WRITE)     |
+		 FIELD_PREP(MCP_CMD_DEV_ADDR, msg->dev_num)      |
+		 FIELD_PREP(MCP_CMD_REG_ADDR, SDW_SCP_ADDRPAGE2) |
+		 FIELD_PREP(MCP_CMD_REG_DATA, msg->addr_page2);
+
+	ret = core_send_cmd(core, p1, NULL);
+	if (ret == SDW_CMD_OK)
+		ret = core_send_cmd(core, p2, NULL);
+
+	return ret;
+}
+
+static int mtk_core_prep_msg(struct mtk_sdw_core *core, struct sdw_msg *msg)
+{
+	int ret;
+
+	if (msg->page) {
+		ret = mtk_program_scp_addr(core, msg);
+		if (ret) {
+			msg->len = 0;
+			return ret;
+		}
+	}
+
+	switch (msg->flags) {
+	case SDW_MSG_FLAG_READ:
+	case SDW_MSG_FLAG_WRITE:
+		break;
+	default:
+		dev_err(core->dev, "Invalid msg cmd: %d\n", msg->flags);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
+/* =======================================================================
+ * sdw_master_ops
+ * =======================================================================
+ */
+static enum sdw_command_response
+mtk_sdw_xfer_msg(struct sdw_bus *bus, struct sdw_msg *msg)
+{
+	struct mtk_sdw_core *core = bus_to_core(bus);
+	int i, ret = 0;
+
+	ret = mtk_core_prep_msg(core, msg);
+	if (ret)
+		return SDW_CMD_FAIL_OTHER;
+
+	for (i = 0; i < msg->len; i++) {
+		u32 cmd = FIELD_PREP(MCP_CMD_DEV_ADDR, msg->dev_num) |
+			  FIELD_PREP(MCP_CMD_REG_ADDR, msg->addr + i) |
+			  FIELD_PREP(MCP_CMD_SSP_TAG, msg->ssp_sync);
+
+		if (msg->flags == SDW_MSG_FLAG_READ) {
+			cmd |= FIELD_PREP(MCP_CMD_FIELD, MCP_CMD_READ);
+			ret = core_send_cmd(core, cmd, &msg->buf[i]);
+		} else {
+			cmd |= FIELD_PREP(MCP_CMD_FIELD, MCP_CMD_WRITE) |
+			       FIELD_PREP(MCP_CMD_REG_DATA, msg->buf[i]);
+			ret = core_send_cmd(core, cmd, NULL);
+		}
+		if (ret)
+			break;
+	}
+
+	return ret;
+}
+
+static u32 mtk_sdw_read_ping_status(struct sdw_bus *bus)
+{
+	struct mtk_sdw_core *core = bus_to_core(bus);
+
+	return core_readl(core, MCP_SLAVESTAT);
+}
+
+static bool mipi_fwnode_property_read_bool(const struct fwnode_handle *fwnode,
+					   const char *propname)
+{
+	int ret;
+	u8 val;
+
+	if (!fwnode_property_present(fwnode, propname))
+		return false;
+	ret = fwnode_property_read_u8_array(fwnode, propname, &val, 1);
+	if (ret < 0)
+		return false;
+	return !!val;
+}
+
+static int mtk_sdw_read_prop(struct sdw_bus *bus)
+{
+	struct sdw_master_prop *prop = &bus->prop;
+	struct fwnode_handle *link;
+	char name[64];
+	int nval;
+	int ret;
+	int i;
+	int id = 0;
+
+	snprintf(name, sizeof(name), "mipi-sdw-%d-sw-interface-revision",
+		 bus->link_id);
+
+	device_property_read_u32(bus->dev, name, &prop->revision);
+
+	/* Find master handle */
+	snprintf(name, sizeof(name),
+		 "mipi-sdw-%d-link-%d-subproperties", bus->link_id, id);
+
+	link = device_get_named_child_node(bus->dev, name);
+	if (!link) {
+		dev_err(bus->dev, "Master node %s not found\n", name);
+		return -EIO;
+	}
+
+	for (i = SDW_CLK_STOP_MODE0; i <= SDW_CLK_STOP_MODE1; i++) {
+		snprintf(name, sizeof(name),
+			 "mipi-sdw-clock-stop-mode%d-supported", i);
+		if (mipi_fwnode_property_read_bool(link, name))
+			prop->clk_stop_modes |= BIT(i);
+	}
+
+	fwnode_property_read_u32(link,
+				 "mipi-sdw-max-clock-frequency",
+				 &prop->max_clk_freq);
+
+	nval = fwnode_property_count_u32(link,
+					 "mipi-sdw-clock-frequencies-supported");
+	if (nval > 0) {
+		prop->num_clk_freq = nval;
+		prop->clk_freq = devm_kcalloc(bus->dev, prop->num_clk_freq,
+					      sizeof(*prop->clk_freq),
+					      GFP_KERNEL);
+		if (!prop->clk_freq) {
+			fwnode_handle_put(link);
+			return -ENOMEM;
+		}
+
+		ret = fwnode_property_read_u32_array(link,
+						     "mipi-sdw-clock-frequencies-supported",
+						     prop->clk_freq,
+						     prop->num_clk_freq);
+		if (ret < 0) {
+			fwnode_handle_put(link);
+			return ret;
+		}
+	}
+
+	/*
+	 * Check the frequencies supported. If FW doesn't provide max
+	 * freq, then populate here by checking values.
+	 */
+	if (!prop->max_clk_freq && prop->clk_freq) {
+		prop->max_clk_freq = prop->clk_freq[0];
+		for (i = 1; i < prop->num_clk_freq; i++) {
+			if (prop->clk_freq[i] > prop->max_clk_freq)
+				prop->max_clk_freq = prop->clk_freq[i];
+		}
+	}
+
+	fwnode_property_read_u32(link, "mipi-sdw-default-frame-rate",
+				 &prop->default_frame_rate);
+
+	fwnode_property_read_u32(link, "mipi-sdw-default-frame-row-size",
+				 &prop->default_row);
+
+	fwnode_property_read_u32(link, "mipi-sdw-default-frame-col-size",
+				 &prop->default_col);
+
+	fwnode_handle_put(link);
+
+	/* property ready here. */
+	if (!prop->max_clk_freq)
+		prop->max_clk_freq = SDW_DEFAULT_MAX_BUS_CLK_FREQ;
+	if (!prop->default_frame_rate)
+		prop->default_frame_rate = SDW_DEFAULT_FRAME_RATE;
+	if (!prop->default_row)
+		prop->default_row = SDW_DEFAULT_FRAME_SHAPE_ROW;
+	if (!prop->default_col)
+		prop->default_col = SDW_DEFAULT_FRAME_SHAPE_COL;
+
+	return 0;
+}
+
+static int mtk_sdw_set_bus_conf(struct sdw_bus *bus,
+				struct sdw_bus_params *params)
+{
+	struct mtk_sdw_core *core = bus_to_core(bus);
+	struct sdw_master_prop *prop = &bus->prop;
+	u8 next = params->next_bank ? 1 : 0;
+	u32 mclkd;
+
+	/* curr_dr_freq is the *double* rate; halve it to get the bus clock. */
+	if (params->curr_dr_freq && prop->mclk_freq) {
+		mclkd = (prop->mclk_freq / params->curr_dr_freq);
+		if (mclkd > 0)
+			mclkd--;
+		core_updatel(core, MCP_CLOCKCTRL(next), MCP_CLOCKCTRL_MCLKD,
+			     FIELD_PREP(MCP_CLOCKCTRL_MCLKD, mclkd));
+	}
+	return 0;
+}
+
+/* =======================================================================
+ * Port ops
+ * =======================================================================
+ */
+
+/* Source: word length, flow mode, data mode */
+static int mtk_sdw_dpn_set_port_params(struct sdw_bus *bus,
+				       struct sdw_port_params *params,
+				       unsigned int bank)
+{
+	struct mtk_sdw_core *core = bus_to_core(bus);
+	unsigned int p = params->num;
+	u32 cfg;
+
+	cfg = core_readl(core, MCP_DPN_CONFIG(p, bank));
+
+	/* Bits per sample: encoded as (bps - 1). */
+	u32p_replace_bits(&cfg, params->bps - 1, MCP_DPN_CONFIG_WL);
+	/* Port flow mode (isochronous=0 / async=1).*/
+	u32p_replace_bits(&cfg, params->flow_mode, MCP_DPN_CONFIG_PFM);
+	/* Test/normal data mode. */
+	u32p_replace_bits(&cfg, params->data_mode, MCP_DPN_CONFIG_PDM);
+
+	core_writel(core, MCP_DPN_CONFIG(p, bank), cfg);
+
+	dev_dbg(core->dev, "[%u]port %u bank%u: bps %u flow %u data %u\n",
+		bus->link_id, p, bank, params->bps, params->flow_mode,
+		params->data_mode);
+
+	return 0;
+}
+
+/* sample interval, block offsets, h-ctrl, BGC/BPM */
+static int
+mtk_sdw_dpn_set_port_transport_params(struct sdw_bus *bus,
+				      struct sdw_transport_params *params,
+				      enum sdw_reg_bank bank)
+{
+	struct mtk_sdw_core *core = bus_to_core(bus);
+	unsigned int p  = params->port_num;
+	u8 bk = (bank == SDW_BANK1) ? 1 : 0;
+	u32 cfg, offsetctrl, hctrl;
+
+	/* BGC and BPM live in DPN_CONFIG alongside WL/PFM/PDM. */
+	cfg = core_readl(core, MCP_DPN_CONFIG(p, bk));
+	u32p_replace_bits(&cfg, params->blk_grp_ctrl, MCP_DPN_CONFIG_BGC);
+	u32p_replace_bits(&cfg, params->blk_pkg_mode, MCP_DPN_CONFIG_BPM);
+	core_writel(core, MCP_DPN_CONFIG(p, bk), cfg);
+
+	/* Sample interval: encoded as (interval - 1). */
+	core_writel(core, MCP_DPN_SAMPLECTRL(p, bk),
+		    FIELD_PREP(MCP_DPN_SAMPLECTRL_INTERVAL,
+			       params->sample_interval - 1));
+
+	/* Block offsets 1 and 2. */
+	offsetctrl = FIELD_PREP(MCP_DPN_OFFSETCTRL_OFFSET1, params->offset1) |
+		     FIELD_PREP(MCP_DPN_OFFSETCTRL_OFFSET2, params->offset2);
+	core_writel(core, MCP_DPN_OFFSETCTRL(p, bk), offsetctrl);
+
+	/* Horizontal start/stop and lane control. */
+	hctrl = FIELD_PREP(MCP_DPN_HCTRL_HSTART,   params->hstart)  |
+		FIELD_PREP(MCP_DPN_HCTRL_HSTOP,    params->hstop)   |
+		FIELD_PREP(MCP_DPN_HCTRL_LANECTRL, params->lane_ctrl);
+	core_writel(core, MCP_DPN_HCTRL(p, bk), hctrl);
+
+	dev_dbg(core->dev,
+		"[%u]port %u bank%u: bgc %u bpm %u interval %u offset1 %u offset2 %u hstart %u hstop %u lane %u\n",
+		bus->link_id, p, bk, params->blk_grp_ctrl,
+		params->blk_pkg_mode, params->sample_interval, params->offset1,
+		params->offset2, params->hstart, params->hstop,
+		params->lane_ctrl);
+
+	return 0;
+}
+
+static int mtk_sdw_dpn_port_enable_ch(struct sdw_bus *bus,
+				      struct sdw_enable_ch *enable_ch,
+				      unsigned int bank)
+{
+	struct mtk_sdw_core *core = bus_to_core(bus);
+	unsigned int p = enable_ch->port_num;
+	u32 val = 0;
+
+	if (enable_ch->enable)
+		val = FIELD_PREP(MCP_DPN_CHANNELEN_EN, enable_ch->ch_mask);
+
+	core_writel(core, MCP_DPN_CHANNELEN(p, bank), val);
+
+	dev_dbg(core->dev, "[%u]port %u bank%u: %s ch_mask 0x%x\n",
+		bus->link_id, p, bank, enable_ch->enable ? "enable" : "disable",
+		enable_ch->ch_mask);
+
+	return 0;
+}
+
+const struct sdw_master_port_ops mtk_sdw_core_port_ops = {
+	.dpn_set_port_params           = mtk_sdw_dpn_set_port_params,
+	.dpn_set_port_transport_params = mtk_sdw_dpn_set_port_transport_params,
+	.dpn_port_enable_ch = mtk_sdw_dpn_port_enable_ch,
+};
+
+const struct sdw_master_ops mtk_sdw_core_ops = {
+	.read_prop        = mtk_sdw_read_prop,
+	.read_ping_status = mtk_sdw_read_ping_status,
+	.xfer_msg         = mtk_sdw_xfer_msg,
+	.set_bus_conf     = mtk_sdw_set_bus_conf,
+};
+
+static void mtk_sdw_recalc_block_offset(struct sdw_port_runtime *p_rt)
+{
+	struct sdw_transport_params *tp = &p_rt->transport_params;
+	int offset;
+
+	offset = (tp->offset2 << 8) + tp->offset1;
+	offset -= 1;
+
+	tp->offset1 = offset & 0xFF;
+	tp->offset2 = offset >> 8;
+}
+
+/* Caller holds stream_ctx_lock. */
+static void mtk_sdw_remove_stream_ctx(struct mtk_sdw_core *core,
+				      struct sdw_stream_runtime *stream)
+{
+	int i;
+
+	for (i = 0; i < MTK_SDW_MAX_STREAM; i++)
+		if (core->stream_ctx[i].stream == stream)
+			core->stream_ctx[i].stream = NULL;
+}
+
+void mtk_sdw_clear_stream_ctx(struct mtk_sdw_core *core,
+			      struct sdw_stream_runtime *stream)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&core->stream_ctx_lock, flags);
+	mtk_sdw_remove_stream_ctx(core, stream);
+	spin_unlock_irqrestore(&core->stream_ctx_lock, flags);
+}
+
+/* Replaces any entry already saved for @ctx->stream, in one lock hold. */
+void mtk_sdw_set_stream_ctx(struct mtk_sdw_core *core,
+			    const struct mtk_sdw_stream_ctx *ctx)
+{
+	unsigned long flags;
+	int i;
+
+	spin_lock_irqsave(&core->stream_ctx_lock, flags);
+	mtk_sdw_remove_stream_ctx(core, ctx->stream);
+	for (i = 0; i < MTK_SDW_MAX_STREAM; i++)
+		if (!core->stream_ctx[i].stream) {
+			core->stream_ctx[i] = *ctx;
+			break;
+		}
+	spin_unlock_irqrestore(&core->stream_ctx_lock, flags);
+
+	if (i == MTK_SDW_MAX_STREAM)
+		dev_warn(core->dev, "no free stream ctx slot for %s\n",
+			 ctx->stream->name);
+}
+
+static unsigned int mtk_sdw_get_pcm_ch(struct mtk_sdw_core *core,
+				       struct sdw_stream_runtime *stream)
+{
+	unsigned long flags;
+	unsigned int ch = 0;
+	int i;
+
+	spin_lock_irqsave(&core->stream_ctx_lock, flags);
+	for (i = 0; i < MTK_SDW_MAX_STREAM; i++)
+		if (core->stream_ctx[i].stream == stream)
+			ch = core->stream_ctx[i].pcm_ch;
+	spin_unlock_irqrestore(&core->stream_ctx_lock, flags);
+
+	return ch;
+}
+
+/*
+ * The master runs an even channel count (odd PCM counts are padded up) so
+ * that the bus reserves the right bandwidth, but sdw_compute_slave_ports()
+ * then compares the channels of each peripheral with the padded master count
+ * and never detects "mirror mode" (every peripheral reads the same slots).
+ * Replay its offset loop with the PCM channel count instead, so that the
+ * decision is the one the bus would have made without the padding.
+ */
+static void mtk_sdw_recompute_slave_ports(struct mtk_sdw_core *core,
+					  struct sdw_master_runtime *m_rt)
+{
+	struct sdw_port_runtime *m_p, *p_rt;
+	struct sdw_slave_runtime *s_rt;
+	unsigned int pcm_ch, slave_ch, ch, bps, lane;
+	u32 start, bo, step;
+
+	/* only handle mirror mode for Tx */
+	if (m_rt->direction != SDW_DATA_DIR_TX)
+		return;
+
+	/* no saved context, or the master count was not padded: the bus was right */
+	pcm_ch = mtk_sdw_get_pcm_ch(core, m_rt->stream);
+	if (!pcm_ch || pcm_ch == m_rt->ch_count)
+		return;
+
+	bps = m_rt->stream->params.bps;
+
+	for (lane = 0; lane < SDW_MAX_LANES; lane++) {
+		m_p = NULL;
+		list_for_each_entry(p_rt, &m_rt->port_list, port_node)
+			if (p_rt->lane == lane) {
+				m_p = p_rt;
+				break;
+			}
+		if (!m_p)
+			continue;
+
+		start = m_p->transport_params.offset1 |
+			m_p->transport_params.offset2 << 8;
+		bo = start;
+
+		list_for_each_entry(s_rt, &m_rt->slave_rt_list, m_rt_node) {
+			slave_ch = 0;
+			list_for_each_entry(p_rt, &s_rt->port_list, port_node) {
+				if (p_rt->lane != lane)
+					continue;
+
+				/* ch_mask is an int in the bus, a mask is never negative */
+				if (p_rt->ch_mask < 0) {
+					dev_warn(core->dev, "%s DP%d: invalid ch_mask 0x%x\n",
+						 dev_name(&s_rt->slave->dev), p_rt->num,
+						 p_rt->ch_mask);
+					continue;
+				}
+
+				ch = hweight32(p_rt->ch_mask);
+				p_rt->transport_params.offset1 = bo & 0xff;
+				p_rt->transport_params.offset2 = bo >> 8;
+				if (check_mul_overflow(bps, ch, &step) ||
+				    check_add_overflow(bo, step, &bo)) {
+					dev_warn(core->dev, "%s DP%d: slave offset overflow\n",
+						 dev_name(&s_rt->slave->dev), p_rt->num);
+					return;
+				}
+				slave_ch += ch;
+			}
+
+			if (slave_ch == pcm_ch)
+				bo = start;
+		}
+	}
+}
+
+static int mtk_sdw_compute_params(struct sdw_bus *bus,
+				  struct sdw_stream_runtime *stream)
+{
+	struct sdw_master_runtime *m_rt;
+	struct sdw_slave_runtime *s_rt;
+	struct sdw_port_runtime *p_rt;
+	int ret;
+
+	ret = sdw_compute_params(bus, stream);
+	if (ret)
+		return ret;
+
+	/*
+	 * The block offset should begin from 0. Only shift the runtimes whose
+	 * offsets were just computed by sdw_compute_params(), which starts
+	 * them from 1. The others keep the offsets that were already shifted
+	 * when they were computed.
+	 */
+	list_for_each_entry(m_rt, &bus->m_rt_list, bus_node) {
+		if (m_rt->stream->state < SDW_STREAM_CONFIGURED ||
+		    m_rt->stream->state > SDW_STREAM_DISABLED)
+			continue;
+
+		/* redo the peripheral offsets with the PCM channel count */
+		mtk_sdw_recompute_slave_ports(bus_to_core(bus), m_rt);
+
+		list_for_each_entry(p_rt, &m_rt->port_list, port_node)
+			mtk_sdw_recalc_block_offset(p_rt);
+
+		list_for_each_entry(s_rt, &m_rt->slave_rt_list, m_rt_node)
+			list_for_each_entry(p_rt, &s_rt->port_list, port_node)
+				mtk_sdw_recalc_block_offset(p_rt);
+	}
+
+	return 0;
+}
+
+void mtk_sdw_configure_pdi_params(struct mtk_sdw_core *core,
+				  struct mtk_sdw_pdi_params *params)
+{
+	u32 offset;
+	u32 val;
+	u32 mask;
+
+	offset = MCP_PDIN_CONFIG(params->pdi_num);
+
+	mask = MCP_PDIN_CONFIG_CHANNELMASK | MCP_PDIN_CONFIG_PORTNUM;
+
+	val = FIELD_PREP(MCP_PDIN_CONFIG_CHANNELMASK, params->ch_mask) |
+	      FIELD_PREP(MCP_PDIN_CONFIG_PORTNUM, params->port_num);
+
+	core_updatel(core, offset, mask, val);
+}
+
+void mtk_sdw_clear_pdi_fifo(struct mtk_sdw_core *core,
+			    struct mtk_sdw_pdi_params *pdi)
+{
+	u32 offset;
+	u32 val;
+	u32 mask;
+
+	offset = MCP_PDIN_CONFIG(pdi->pdi_num);
+
+	/* clear pdi fifo */
+	mask = MCP_PDIN_CONFIG_SOFTRST;
+	val = MCP_PDIN_CONFIG_SOFTRST;
+	core_updatel(core, offset, mask, val);
+}
+
+void mtk_sdw_clear_pdi_settings(struct mtk_sdw_core *core,
+				struct mtk_sdw_pdi_params *pdi)
+{
+	u32 offset;
+	u32 val;
+	u32 mask;
+
+	/* clear pdi fifo */
+	mtk_sdw_clear_pdi_fifo(core, pdi);
+
+	/* clear pdi channel mask */
+	offset = MCP_PDIN_CONFIG(pdi->pdi_num);
+	mask = MCP_PDIN_CONFIG_CHANNELMASK;
+	val = FIELD_PREP(MCP_PDIN_CONFIG_CHANNELMASK, 0);
+	core_updatel(core, offset, mask, val);
+}
+
+void mtk_sdw_configure_port_params(struct mtk_sdw_core *core,
+				   struct mtk_sdw_port_params *params, u32 dir)
+{
+	u32 offset;
+	u32 val = 0;
+	u32 mask;
+
+	offset = MCP_DPN_PORTCTRL(params->port_num);
+	mask = MCP_DPN_PORTCTRL_DIR | MCP_DPN_PORTCTRL_BPT_EN |
+	       MCP_DPN_PORTCTRL_BPT_TYPE;
+	if (dir == SDW_DATA_DIR_RX)
+		val |= MCP_DPN_PORTCTRL_DIR;
+
+	if (params->port_num == 0) /* bpt rx? */
+		val |= FIELD_PREP(MCP_DPN_PORTCTRL_BPT_EN, params->bpt_en) |
+		       FIELD_PREP(MCP_DPN_PORTCTRL_BPT_TYPE,
+				  params->bpt_payload_type);
+
+	core_updatel(core, offset, mask, val);
+}
diff --git a/drivers/soundwire/mediatek/mtk-sdw-core.h b/drivers/soundwire/mediatek/mtk-sdw-core.h
index e65a0f309132..9730a01ce8ca 100644
--- a/drivers/soundwire/mediatek/mtk-sdw-core.h
+++ b/drivers/soundwire/mediatek/mtk-sdw-core.h
@@ -23,6 +23,10 @@ enum {
 
 #define SDW_GSYNC_HZ (8000)
 #define SDW_DEFAULT_MAX_CMD_RETRY (5)
+#define SDW_DEFAULT_MAX_BUS_CLK_FREQ    (6144000)
+#define SDW_DEFAULT_FRAME_RATE          (24000)
+#define SDW_DEFAULT_FRAME_SHAPE_ROW     (64)
+#define SDW_DEFAULT_FRAME_SHAPE_COL     (8)
 /* =======================================================================
  * MCP (Master Control Port) registers
  * =======================================================================
@@ -194,12 +198,22 @@ struct mtk_sdw_slv_status_ctx {
 	enum sdw_slave_status status;
 };
 
+#define MTK_SDW_MAX_STREAM (8)
+
+struct mtk_sdw_stream_ctx {
+	struct sdw_stream_runtime *stream;
+	unsigned int pcm_ch;	/* PCM channels before the even padding */
+};
+
 struct mtk_sdw_core {
 	struct sdw_bus bus;
 	struct device *dev;
 	void __iomem *regs;
 	bool interrupt_enabled;
 	struct work_struct status_work;
+	/* stream_ctx_lock: protects stream_ctx[], see mtk_sdw_recompute_slave_ports() */
+	spinlock_t stream_ctx_lock;
+	struct mtk_sdw_stream_ctx stream_ctx[MTK_SDW_MAX_STREAM];
 	struct mtk_sdw_slv_status_ctx slv_ctx[SDW_MAX_DEVICES + 1];
 };
 
@@ -220,4 +234,23 @@ static inline struct mtk_sdw_core *bus_to_core(struct sdw_bus *bus)
 	return container_of(bus, struct mtk_sdw_core, bus);
 }
 
+/* =======================================================================
+ * Core API - called by the glue
+ * =======================================================================
+ */
+extern const struct sdw_master_ops      mtk_sdw_core_ops;
+extern const struct sdw_master_port_ops mtk_sdw_core_port_ops;
+void mtk_sdw_configure_port_params(struct mtk_sdw_core *core,
+				   struct mtk_sdw_port_params *params, u32 dir);
+void mtk_sdw_configure_pdi_params(struct mtk_sdw_core *core,
+				  struct mtk_sdw_pdi_params *params);
+void mtk_sdw_clear_pdi_fifo(struct mtk_sdw_core *core,
+			    struct mtk_sdw_pdi_params *pdi);
+void mtk_sdw_set_stream_ctx(struct mtk_sdw_core *core,
+			    const struct mtk_sdw_stream_ctx *ctx);
+void mtk_sdw_clear_stream_ctx(struct mtk_sdw_core *core,
+			      struct sdw_stream_runtime *stream);
+void mtk_sdw_clear_pdi_settings(struct mtk_sdw_core *core,
+				struct mtk_sdw_pdi_params *pdi);
+
 #endif /* __MTK_SDW_CORE_H */
-- 
2.45.2


