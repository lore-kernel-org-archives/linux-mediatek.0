Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE3E60A261C
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 09:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ENJ1VOfs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Xny+4+ff;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=tIg84hX1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1s7+LBePi6mPyNT7lNuJrWZj76Wb1lHpVQTjN4rx/Js=; b=ENJ1VOfs8YkSdtg7/d87JhjTaH
	jZx8vL6p6wisnlsOSMygzxgAH/Xt8j4EFy/L3WSDTm2gF//Cr+hwvurC6ZwaCkLdIMrFg7cMPwUgO
	M9N5SzGkYh11TJism0ZkxiuawYNStXMtz8yrsnD5hFCZgHYHbDwPbwSKdlEksCL36lkzARcYXZO3p
	7/wCuGpC5oSRkCcvCBZcvhru145EfCrjx2QJBlm9HvOZ9rj3oi/pzE9GPQsSwGte/hYnTXbNsLucF
	L0ahHyDR5odA0OLM46ZLKSppHeBWay/7Abh8U/HiaBVyVzT1Jaja9wOlCDhg2FEhooaCUwt/Htm5q
	okgXizaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwwB-00000000EAE-2la8;
	Fri, 11 Dec 2026 09:29:11 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbww1-00000000DtP-3JNp;
	Fri, 11 Dec 2026 09:29:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=1s7+LBePi6mPyNT7lNuJrWZj76Wb1lHpVQTjN4rx/Js=; b=Xny+4+ff5i4Z0pMFqnQdnUt/A6
	oKF7hOjc1Jex83oVuELO2AlLaioNzib61/TIfmzIcnGzcUkWQyR5ES1yNYiTFiu+czJ9OXFWA3d14
	VtkmnZCJHeU4/YDbdn4C50w/KpaHvMd2rTZYcQe4wG1fz3Xj5804FcWpWgSPFZa4bxsa0PWUi0toq
	cJJSWT21GGfj3e2pkxnxacadzEK5bvdxqK+IYmX2AIBl14+i/OJav5kxANsVdiwbLPcdVOdJu6WIp
	Af5WvXGABqKqhEbNWxFnckZHa48fQn/fQ1cZvTnDeRFiKk9WZiGENoqRmAxkKuNkl5j2+9mT6566+
	Odtx1u0A==;
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwvx-00000002T8I-0tSB;
	Fri, 11 Dec 2026 09:29:00 +0000
X-UUID: 412580eaf54511f1a170bf5142e12a73-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=1s7+LBePi6mPyNT7lNuJrWZj76Wb1lHpVQTjN4rx/Js=;
	b=tIg84hX1B9tpL8pu4Nnd0IsuH++oXQ78l3F7oSCnocXSNAxf/EOxP1wmWZB9zYTsKUhHWC0fj+OKYQNy6z5TY87ylYujP65M03YWOiKkmXOFAThhhPkDjwIpmHN3Cl+N8PuNkayDPRiiorFpFoorl+Ic9B7+ESHtcZP82V7a+yk=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:80994693-920a-46d9-9799-ce5ff44d5b4e,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:2644accc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BE
	C:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 412580eaf54511f1a170bf5142e12a73-20261211
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw02.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1345952890; Fri, 11 Dec 2026 02:28:41 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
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
Subject: [PATCH 04/12] soundwire: mediatek: add hardware init and reset
Date: Fri, 11 Dec 2026 17:27:38 +0800
Message-ID: <20261211092750.47819-5-trevor.wu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261211092750.47819-1-trevor.wu@mediatek.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_092857_498359_BB4F2735 
X-CRM114-Status: GOOD (  16.38  )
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

Add the configuration update, clock and control setup, core and
hardware initialization, and the master operations tables that tie the
core to the SoundWire bus.

Co-developed-by: David Cemin <dcemin@nvidia.com>
Signed-off-by: David Cemin <dcemin@nvidia.com>
Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 drivers/soundwire/mediatek/mtk-sdw-core.c | 128 ++++++++++++++++++++++
 drivers/soundwire/mediatek/mtk-sdw-core.h |   3 +
 2 files changed, 131 insertions(+)

diff --git a/drivers/soundwire/mediatek/mtk-sdw-core.c b/drivers/soundwire/mediatek/mtk-sdw-core.c
index e61004e3f925..4b4bed443bcc 100644
--- a/drivers/soundwire/mediatek/mtk-sdw-core.c
+++ b/drivers/soundwire/mediatek/mtk-sdw-core.c
@@ -17,6 +17,8 @@
 
 #define CORE_CMD_TIMEOUT_US   50000
 #define CORE_CMD_POLL_US      10
+#define MTK_SDW_CONFIG_UPDATE_POLL_DELAY_US   100
+#define MTK_SDW_CONFIG_UPDATE_POLL_TIMEOUT_US 2000
 
 /* ---- register helpers ---- */
 static u32 core_readl(struct mtk_sdw_core *core, u32 off)
@@ -396,6 +398,102 @@ const struct sdw_master_ops mtk_sdw_core_ops = {
 	.set_bus_conf     = mtk_sdw_set_bus_conf,
 };
 
+static int mtk_do_config_update(struct mtk_sdw_core *core)
+{
+	u32 val;
+	int ret;
+
+	core_updatel(core, MCP_CONFIGUPDATE, MCP_CONFIGUPDATE_CU,
+		     MCP_CONFIGUPDATE_CU);
+	ret = readl_poll_timeout(core->regs + MCP_CONFIGUPDATE, val,
+				 !(val & MCP_CONFIGUPDATE_CU),
+				 MTK_SDW_CONFIG_UPDATE_POLL_DELAY_US,
+				 MTK_SDW_CONFIG_UPDATE_POLL_TIMEOUT_US);
+	if (ret) {
+		dev_err(core->dev, "[%u]config update timeout\n",
+			core->bus.link_id);
+		return ret;
+	}
+	return 0;
+}
+
+static int mtk_init_clock_ctrl(struct mtk_sdw_core *core)
+{
+	struct sdw_bus *bus = &core->bus;
+	struct sdw_master_prop *prop = &bus->prop;
+	int c;
+	int r;
+	u32 val;
+
+	dev_dbg(core->dev, "[%u]mclk %d max %d row %d col %d\n",
+		bus->link_id, prop->mclk_freq, prop->max_clk_freq,
+		prop->default_row, prop->default_col);
+
+	/* Set clock divider */
+	if (bus->params.curr_dr_freq && prop->mclk_freq) {
+		u32 mclkd = (prop->mclk_freq / bus->params.curr_dr_freq);
+
+		if (mclkd > 0)
+			mclkd--;
+		core_updatel(core, MCP_CLOCKCTRL_B0, MCP_CLOCKCTRL_MCLKD,
+			     FIELD_PREP(MCP_CLOCKCTRL_MCLKD, mclkd));
+		core_updatel(core, MCP_CLOCKCTRL_B1, MCP_CLOCKCTRL_MCLKD,
+			     FIELD_PREP(MCP_CLOCKCTRL_MCLKD, mclkd));
+	}
+
+	r = sdw_find_row_index(prop->default_row);
+	c = sdw_find_col_index(prop->default_col);
+	val = FIELD_PREP(MCP_FRAMESHAPE_NC, c) |
+	      FIELD_PREP(MCP_FRAMESHAPE_NR, r);
+
+	core_updatel(core, MCP_FRAMESHAPEINIT,
+		     (MCP_FRAMESHAPE_NC | MCP_FRAMESHAPE_NR), val);
+
+	if (prop->default_frame_rate % SDW_GSYNC_HZ) {
+		dev_warn(core->dev,
+			 "[%u]FrameRate:%u not aligned with GSYNC:%d",
+			 bus->link_id, prop->default_frame_rate, SDW_GSYNC_HZ);
+	}
+
+	val = prop->default_frame_rate / SDW_GSYNC_HZ;
+	val = FIELD_PREP(MCP_SSP_CTRL_SSP_INTERVAL, val);
+
+	core_updatel(core, MCP_SSP_CTRL_B0, MCP_SSP_CTRL_SSP_INTERVAL, val);
+	core_updatel(core, MCP_SSP_CTRL_B1, MCP_SSP_CTRL_SSP_INTERVAL, val);
+
+	return 0;
+}
+
+static int mtk_init_control_setting(struct mtk_sdw_core *core)
+{
+	u32 val;
+	u32 mask;
+
+	mask = MCP_CONTROL_RST_DELAY | MCP_CONTROL_CMD_RST |
+	       MCP_CONTROL_CMD_ACCEPT_MODE;
+
+	val = FIELD_PREP(MCP_CONTROL_RST_DELAY, 1) | MCP_CONTROL_CMD_RST;
+
+	core_updatel(core, MCP_CONTROL, mask, val);
+
+	return mtk_do_config_update(core);
+}
+
+static int mtk_init_config_setting(struct mtk_sdw_core *core)
+{
+	u32 val;
+	u32 mask;
+
+	mask = MCP_CONFIG_MCR | MCP_CONFIG_OP_MODE;
+
+	val = FIELD_PREP(MCP_CONFIG_MCR, SDW_DEFAULT_MAX_CMD_RETRY) |
+	      FIELD_PREP(MCP_CONFIG_OP_MODE, SDWC_OM_NORMAL);
+
+	core_updatel(core, MCP_CONFIG, mask, val);
+
+	return mtk_do_config_update(core);
+}
+
 static void mtk_sdw_enable_master_irq(struct mtk_sdw_core *core, bool enable)
 {
 	u32 mask = MCP_INT_MST_ERR_MASK;
@@ -757,6 +855,36 @@ static int mtk_sdw_compute_params(struct sdw_bus *bus,
 	return 0;
 }
 
+int mtk_sdw_core_init(struct mtk_sdw_core *core)
+{
+	core->bus.ops            = &mtk_sdw_core_ops;
+	core->bus.port_ops       = &mtk_sdw_core_port_ops;
+	core->bus.compute_params = mtk_sdw_compute_params;
+
+	spin_lock_init(&core->stream_ctx_lock);
+	INIT_WORK(&core->status_work, mtk_sdw_slave_status_work);
+	return 0;
+}
+
+int mtk_sdw_core_hw_init(struct mtk_sdw_core *core)
+{
+	int ret;
+
+	ret = mtk_init_clock_ctrl(core);
+	if (ret)
+		return ret;
+
+	ret = mtk_init_control_setting(core);
+	if (ret)
+		return ret;
+
+	ret = mtk_init_config_setting(core);
+	if (ret)
+		return ret;
+
+	return 0;
+}
+
 irqreturn_t mtk_sdw_core_irq(int irq, void *data)
 {
 	struct mtk_sdw_core *core = data;
diff --git a/drivers/soundwire/mediatek/mtk-sdw-core.h b/drivers/soundwire/mediatek/mtk-sdw-core.h
index d71b2faf26dc..5ee57df4f3a0 100644
--- a/drivers/soundwire/mediatek/mtk-sdw-core.h
+++ b/drivers/soundwire/mediatek/mtk-sdw-core.h
@@ -240,6 +240,9 @@ static inline struct mtk_sdw_core *bus_to_core(struct sdw_bus *bus)
  */
 extern const struct sdw_master_ops      mtk_sdw_core_ops;
 extern const struct sdw_master_port_ops mtk_sdw_core_port_ops;
+
+int mtk_sdw_core_init(struct mtk_sdw_core *core);
+int mtk_sdw_core_hw_init(struct mtk_sdw_core *core);
 void mtk_sdw_enable_irq(struct mtk_sdw_core *core, bool enable);
 void mtk_sdw_enable_slave_irq(struct mtk_sdw_core *core, bool enable);
 irqreturn_t mtk_sdw_core_irq(int irq, void *data);
-- 
2.45.2


