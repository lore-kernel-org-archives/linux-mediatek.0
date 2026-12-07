Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217CF606A685
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bj4qmlt4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZptqEGy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8VRXYxg8+05trzgW5tqDzmo5Gop5kxOGgez+OBATbUc=; b=Bj4qmlt40d+tQz
	tDF+Lp8GN3M2SFGr3MFwMTs7SJiIZWzP8kN4a8KTHrMSOHNIEYLTibWR72aMwBUEabyfQ6lJaVAo7
	TQm9buqnEsJ5qr85Ep81HkSUp4A3jPkql1pPZbTbir6QHNRRolUL4vqv7uhgmp28f4vqeWPmYe1XT
	b9PtDztXkqCtAfu+Z00y6VKGeP1EtiILzppYMfCRr+483nJ1/S0LpT6ODeYwOuAYFKeEjG+daG5jF
	tKSsHWrDiHI1dC9AoHIIbJjLDO63mfOzUDRua5Y3jS2fHYhG7gJpuLh2psg2B8m7m1N6MiveEfus6
	JTmsFoITdbWIcR3rJX4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0x-00000006ZFi-32R8;
	Mon, 07 Dec 2026 16:56:36 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0o-00000006Z4o-1an0
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 16:56:28 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so2163240f8f.0
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 08:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662584; x=1797267384; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8VRXYxg8+05trzgW5tqDzmo5Gop5kxOGgez+OBATbUc=;
        b=sZptqEGyv9Eg5ZuOR/NaGo3vY5w3MG27Fs5vpjeIXVOGZBNcH2IsfbOvtUaaNFqdXJ
         YGTtN4wQemFER6Wp9KVVt1la7P9PGUpaWQLhZYJbWhHPF0U8IrHEVrRcPHimBlQMstCd
         c4gadlylIZa06z8PHrfRJgqVkrPbHdtL2dTLd3aCIF9GH6cwKAW3Dmsf3PTKEceUxAXN
         mlbESR13JTHqGHxUpPEh6CARprYKVoGjlaL4xeWnYUox+vVY0dxvOHflRw4LJp+FXPya
         IunK0rAKICQcO+XjRANeKTOD7wHhjyuil2zSCf7dyUIWGMbQxyTJac5VrjHaO8F7EejG
         j11A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662584; x=1797267384;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8VRXYxg8+05trzgW5tqDzmo5Gop5kxOGgez+OBATbUc=;
        b=BS7RLWL0nADal2LnY+YjT2MVBhaRz0jgglBQSyWGjBxxLOQZzr6SysoH/dt6SqZpyd
         7VG3ii598ac6IzQI1FBoPWdSgDVZJyMPLd0VTfpQW4ADjEKMz236YGEfs6MdGa7BQxxu
         zx00a3Lvs0+hK4PV8PdBLPu9mTL0O66R9vPgfeza8qZlH23uKtABlhor8RS4afHuWXEh
         V8P4EIaK6616X8uV05uGmpRsQcJlote9JVMXmThSJPogaK4yBolHKZeBSPX3qaS2RHIo
         BSl7Wtvdf/V4CawWSuzmpU0C2NtSmkAy68lkrkoXKtHJFyShSvC7tMcqKHanq/BrzYKl
         a0Jw==
X-Forwarded-Encrypted: i=1; AL+hErH1LeAajodR/NNQFYKzBqj3zSWupkbFLfu6IUGLEnRcAXqIdmJ9zjvkuevNOXwpTXBYLeKbXLD0Of22b8rRWg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGVxUTQE84FwmtSgu+nN65PZyyqyXJdI2utAtUnjkF5l3ztTQeW
	ArlRQnfdbEfkcvJd2hDi94524B8qSCHgpPdCfRoUCJQE0xN5idrEKa4n
X-Gm-Gg: AZFdTZfN6iTmTVQjfNeAuCVwPPCWh84io2Zuv4Gq+v/lPasZWGvyAIYBIV0giCGQL3D
	cWrTTvd45w6PQsD8zdWNWmyF80SRgDb32PqoqvRm8Zir/vGjtrKcZOHnaU0zdJsB4WaNlcH3iYZ
	O5H25IYw0MV7MthwRRkSScLq3rhpyQDoFqEqOqyGkWWIApE5A+YUPO6cr8pAgDFFkYtn+FFCcGm
	Z5T1Q+aF44FQyWOUlJMVSzUkGA9OT77AEG1RSnEChVP3ip3GPyEfCtdcveXFfynxdWAqz5xQYyf
	yHm89m7UyIgPnFjEdnVwTlN0YcjXLgm6VGehK/m1VkX27ag+zV5D+uy6e3Moma66lp5TNmMFgjK
	hi71POxtmyuZSn9hq4bmUlsVM4lx8OaXSo7svhEBbhNV57uWdUyPYRnAvy3nzrvaOGZldKFi44D
	g8ApvXIrL+BGCnSTDa1yx9tSHS6osqBzRXUxsENPH2QVNA0cCjRUH7Gg86k8q/DVQyjFNlkqbyN
	7LUUUUY2L8uHstgofkEnn5mhTHZRkfMc174DmJFJX99GYGzj/KQvATPXxKvw+mCGxm2Th7BjXop
	4dVX2a0QihzTg4BdI2gmQ70n8bqZM946GDEq9LiyPPZwL/+FbWsOK+IfSypg52l/twCDBm2z
X-Received: by 2002:a05:6000:2281:b0:4d3:292:215e with SMTP id ffacd0b85a97d-4d3029221a4mr21654451f8f.13.1796662584198;
        Mon, 07 Dec 2026 08:56:24 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:23 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:55 +0300
Subject: [PATCH 07/19] clk: mediatek: Add MT6895 infracfg_ao clock support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-7-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_085626_788037_CF417256 
X-CRM114-Status: GOOD (  15.75  )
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

Add the driver for the MT6895 infracfg_ao clock gates and for its
resets of the thermal controller.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Makefile              |   3 +-
 drivers/clk/mediatek/clk-mt6895-infra_ao.c | 131 +++++++++++++++++++++++++++++
 2 files changed, 133 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 1a7edafe622a..9a280915976f 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -34,7 +34,8 @@ obj-$(CONFIG_COMMON_CLK_MT6797_IMGSYS) += clk-mt6797-img.o
 obj-$(CONFIG_COMMON_CLK_MT6797_MMSYS) += clk-mt6797-mm.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VDECSYS) += clk-mt6797-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
-obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
+obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o \
+				   clk-mt6895-infra_ao.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-infra_ao.c b/drivers/clk/mediatek/clk-mt6895-infra_ao.c
new file mode 100644
index 000000000000..947eae383201
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-infra_ao.c
@@ -0,0 +1,131 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+#include <dt-bindings/reset/mediatek,mt6895-resets.h>
+
+#include <linux/clk-provider.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-gate.h"
+#include "clk-mtk.h"
+
+static const struct mtk_gate_regs ifrao0_cg_regs = {
+	.set_ofs = 0x80,
+	.clr_ofs = 0x84,
+	.sta_ofs = 0x90,
+};
+
+static const struct mtk_gate_regs ifrao1_cg_regs = {
+	.set_ofs = 0x88,
+	.clr_ofs = 0x8c,
+	.sta_ofs = 0x94,
+};
+
+static const struct mtk_gate_regs ifrao2_cg_regs = {
+	.set_ofs = 0xa4,
+	.clr_ofs = 0xa8,
+	.sta_ofs = 0xac,
+};
+
+static const struct mtk_gate_regs ifrao3_cg_regs = {
+	.set_ofs = 0xc0,
+	.clr_ofs = 0xc4,
+	.sta_ofs = 0xc8,
+};
+
+static const struct mtk_gate_regs ifrao4_cg_regs = {
+	.set_ofs = 0xe0,
+	.clr_ofs = 0xe4,
+	.sta_ofs = 0xe8,
+};
+
+#define GATE_IFRAO0(_id, _name, _parent, _shift)			\
+	GATE_MTK(_id, _name, _parent, &ifrao0_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_setclr)
+
+#define GATE_IFRAO1(_id, _name, _parent, _shift)			\
+	GATE_MTK(_id, _name, _parent, &ifrao1_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_setclr)
+
+#define GATE_IFRAO2(_id, _name, _parent, _shift)			\
+	GATE_MTK(_id, _name, _parent, &ifrao2_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_setclr)
+
+#define GATE_IFRAO3(_id, _name, _parent, _shift)			\
+	GATE_MTK(_id, _name, _parent, &ifrao3_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_setclr)
+
+#define GATE_IFRAO4(_id, _name, _parent, _shift)			\
+	GATE_MTK(_id, _name, _parent, &ifrao4_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_setclr)
+
+static const struct mtk_gate ifrao_clks[] = {
+	/* IFRAO0 */
+	GATE_IFRAO0(CLK_IFRAO_THERM, "ifrao_therm", "axi_sel", 10),
+	/* IFRAO1 */
+	GATE_IFRAO1(CLK_IFRAO_CCIF1_AP, "ifrao_ccif1_ap", "axi_sel", 12),
+	GATE_IFRAO1(CLK_IFRAO_CCIF1_MD, "ifrao_ccif1_md", "axi_sel", 13),
+	GATE_IFRAO1(CLK_IFRAO_CCIF_AP, "ifrao_ccif_ap", "axi_sel", 23),
+	GATE_IFRAO1(CLK_IFRAO_CCIF_MD, "ifrao_ccif_md", "axi_sel", 26),
+	/* IFRAO2 */
+	GATE_IFRAO2(CLK_IFRAO_CLDMA_BCLK, "ifrao_cldma_bclk", "axi_sel", 3),
+	GATE_IFRAO2(CLK_IFRAO_CQ_DMA, "ifrao_cq_dma", "axi_sel", 27),
+	/* IFRAO3 */
+	GATE_IFRAO3(CLK_IFRAO_CCIF5_MD, "ifrao_ccif5_md", "axi_sel", 10),
+	GATE_IFRAO3(CLK_IFRAO_CCIF2_AP, "ifrao_ccif2_ap", "axi_sel", 16),
+	GATE_IFRAO3(CLK_IFRAO_CCIF2_MD, "ifrao_ccif2_md", "axi_sel", 17),
+	GATE_IFRAO3(CLK_IFRAO_FBIST2FPC, "ifrao_fbist2fpc", "msdc30_1_sel", 24),
+	GATE_IFRAO3(CLK_IFRAO_DPMAIF_MAIN, "ifrao_dpmaif_main",
+		    "dpmaif_main_sel", 26),
+	GATE_IFRAO3(CLK_IFRAO_CCIF4_MD, "ifrao_ccif4_md", "axi_sel", 29),
+	/* IFRAO4 */
+	GATE_IFRAO4(CLK_IFRAO_DPMAIF_26M, "ifrao_dpmaif_26m", "clk26m", 17),
+};
+
+static u16 ifrao_rst_ofs[] = {
+	INFRA_RST0_SET_OFFSET,
+	INFRA_RST4_SET_OFFSET,
+};
+
+static u16 ifrao_rst_idx_map[] = {
+	[MT6895_INFRA_RST0_THERM_CTRL_SWRST] = 0 * RST_NR_PER_BANK + 0,
+	[MT6895_INFRA_RST4_THERM_CTRL_MCU_SWRST] = 1 * RST_NR_PER_BANK + 12,
+};
+
+static const struct mtk_clk_rst_desc ifrao_rst_desc = {
+	.version = MTK_RST_SET_CLR,
+	.rst_bank_ofs = ifrao_rst_ofs,
+	.rst_bank_nr = ARRAY_SIZE(ifrao_rst_ofs),
+	.rst_idx_map = ifrao_rst_idx_map,
+	.rst_idx_map_nr = ARRAY_SIZE(ifrao_rst_idx_map),
+};
+
+static const struct mtk_clk_desc ifrao_desc = {
+	.clks = ifrao_clks,
+	.num_clks = ARRAY_SIZE(ifrao_clks),
+	.rst_desc = &ifrao_rst_desc,
+};
+
+static const struct of_device_id of_match_clk_mt6895_infra_ao[] = {
+	{ .compatible = "mediatek,mt6895-infracfg-ao", .data = &ifrao_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_infra_ao);
+
+static struct platform_driver clk_mt6895_infra_ao_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-infra_ao",
+		.of_match_table = of_match_clk_mt6895_infra_ao,
+	},
+};
+module_platform_driver(clk_mt6895_infra_ao_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 infrastructure clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


