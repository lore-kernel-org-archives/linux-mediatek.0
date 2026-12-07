Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28314606A31D
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J4A7TaCh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9VQv4F6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Aj+Zq9wPT1DyBkUQ+RrJJbm1NP3JH35sa3DHBHrhpsM=; b=J4A7TaChkBe9zq
	7UzQe/EvGGMiskTmljbomyCuxU0WFFAARXinw5zNJ+iEXlnMgZWQ7oaBjo2JthwjqGZnaZ6e1XagT
	w1wOBzzdQVz/P3oy2xw8hhjQLX7Tev4Bqw6Vs8c8ozfwzk5DasqGvEKM6VhkAyp+t27W8bLEC5jV0
	hVZBI2tdKPGdC+efqNAtr/P2RarZIsKZ17BX0iECmv92hcSHC31wXfqwKbojs9wLLfUZlKufp9YSh
	ADjSZZgmPECq5Sp+UpXPN6DCSelfutuNXzTTu7VghOwKOdSpyEUktHhZEEszF2F2mu6KuvXAOZav5
	3B9zv8Bcm/HIH83h676w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1w-00000006aNZ-3Wq1;
	Mon, 07 Dec 2026 16:57:36 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1W-00000006ZqT-0Pvd
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 16:57:15 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4a32576da88so2182766f8f.3
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 08:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662628; x=1797267428; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Aj+Zq9wPT1DyBkUQ+RrJJbm1NP3JH35sa3DHBHrhpsM=;
        b=w9VQv4F68DsYOhd07lNlR/5l0eXObf8pGR2CwAQE2B5dEcAfY8BXQv7gpGcxZYtmnY
         PjSM5UqwPzwzjrvb3llFqc9ZRJSi9r0PLd847meygMzeQMOXeKhJm53/2UrewcG4jp79
         EE8ycm4mYA9Vy7zWjtohVBP5tByKQzn3+4G2gpUMq7xQ4PM5Naus2jZgcZqAyXfZwcNg
         j86G+NoUl4la8I2eHxqz75OVuKTdz6J0kE+nlQTRseEQvNL2HUmdRrLDhzuMsxVOWvr1
         gx3ugbnJ7HMtgnMW0z6YHvmHxPn+uhOrXmNmE2BeKh6MEfBYEtZoT26Kf8kTJ/dozFcm
         9Vug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662628; x=1797267428;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Aj+Zq9wPT1DyBkUQ+RrJJbm1NP3JH35sa3DHBHrhpsM=;
        b=wMayRXJQXNsC1kIo8uftcPXkks+onR1Yx76zFJwsdQKbeBjDE6yls+3AVsq/d4sjIm
         vKOSA1HAYDFGb+Hu8UwZMRfmgj3oq/WRAnTE7T0TyGbTTOb8iin25MhfY4YahKsiYZXM
         lTknoQsd/s1+++yddKTmaCWvWj9yyjHxCL39MXGaxft8xvMGMxcmQMXKOqdIcWk+eg3d
         EMe3FrvMa4l3P1T25fDs34m80RoYuxTRhn9APJ/s1vQNeyhJfJylsmRuJuqaZ7ILu8RB
         qDJ/qwnjgTmnDMGxRjvqy2MkDkTwANCnYJ9DcXMvB7ymRB6/X717UZ5SgSF7//Xz+nYi
         NfIw==
X-Forwarded-Encrypted: i=1; AL+hErFrLMWCCdtIK/Bj4fiG6YvCHy+A5uxQB9kiUEL12hmM3c1isNG9fZ5Y1GNgOBGAGP5XsDNrLK7a35hK2pCE2Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uFVjk04Xtotf8vvbk0Np5gONOZvXetdXOOvX+mABDglYONkoU4X
	00jEgrQGTltyWH64JLupsbCXi3xLz0BQa1K7VVY8uTcPfLWLM5+6Dc5E
X-Gm-Gg: AZFdTZdiq564yqj6PgSWhGgER3Xk9OL36hmnTd2AKztdYAw5nTdV+yHJ0vh6xWURxD+
	w8LcT0an7tP8ZahfD/oa1svNgq0bmr+JbZdMMlbi04Q+oe9gJeu4m7jFZ5IynHViNTzvgH1MLRk
	blYdHSegRDnhZE1Y4AUep2IPEH6g0vA4yNrJwcmoctp+DxKy+CwO7I0oNTm3aH1u4TyyUoywiJb
	YZPC9MlxSo97MkGuYchUdzx3hnbLdMLcGDpEYXDqUFnKFGaIi+HFqZHMhGqwsdfWR0MSmbL9Y2p
	X9cvZ9aZ+OImiThAZhXSajdCfvoRETR5v+fqmDztJ7Oc4Sz1gf8YISYoRP6c+nfjxVR22QvRiN9
	+7XZcx8GwEkAZA0JuZL4MfmZfyQvK9ngsLsK1+MqZqOEreYDLukP2ok/f9EMMRb6uovlOX0GuSu
	EYXqPyF6ygoC54fwUeV9ruGY4YDtbQ96JY14rQUWbItdQDTdbdfCro0fqE4f4yAwiTm5aEWIbde
	DWYyd1ZGMfPcc6m1GKDPj7tXHKADXhnpGjlbfzGXIejoAo/22gtjFirN9jlFP7fuKNfOxP5JEHV
	NWaIoH7zCD15DFsdHWGGIAHh8aseRL70wiVyOXAxeZ48FZxs+oPE9e2/K9l1auZiKvT173g0
X-Received: by 2002:a05:6000:4009:b0:49b:587:121a with SMTP id ffacd0b85a97d-4d1e7999401mr24030665f8f.16.1796662627979;
        Mon, 07 Dec 2026 08:57:07 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:57:07 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:06 +0300
Subject: [PATCH 18/19] clk: mediatek: Add MT6895 vdecsys clock support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-18-50b3bea13c96@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_085710_210203_469BE64F 
X-CRM114-Status: GOOD (  18.17  )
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

Add support for the clock gates of the two MT6895 video decoder blocks,
vdecsys_soc and vdecsys. These gates enable their clock when the bit
is set.

The gate registers can only be accessed while the VDE power domain of
the block is on. The larb gate of each block is on after reset, and
powering VDE0 or VDE1 off times out once it is closed: SCPSYS needs it
as a subsys clock, as the vendor driver does. So these controllers can
not depend on those domains and do not use runtime PM.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig           |   7 +++
 drivers/clk/mediatek/Makefile          |   1 +
 drivers/clk/mediatek/clk-mt6895-vdec.c | 110 +++++++++++++++++++++++++++++++++
 3 files changed, 118 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index 3cc889706693..f451d5a713af 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -439,6 +439,13 @@ config COMMON_CLK_MT6895_UFSSYS
 	help
 	  This driver supports MediaTek MT6895 UFS clocks.
 
+config COMMON_CLK_MT6895_VDECSYS
+	tristate "Clock driver for MediaTek MT6895 vdecsys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 video decoder clocks.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index f30346fb5a39..504f1be13768 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -45,6 +45,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895_MDPSYS) += clk-mt6895-mdpsys.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MFGCFG) += clk-mt6895-mfg.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MMSYS) += clk-mt6895-mminfra.o clk-mt6895-mmsys.o
 obj-$(CONFIG_COMMON_CLK_MT6895_UFSSYS) += clk-mt6895-ufs.o
+obj-$(CONFIG_COMMON_CLK_MT6895_VDECSYS) += clk-mt6895-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-vdec.c b/drivers/clk/mediatek/clk-mt6895-vdec.c
new file mode 100644
index 000000000000..3cb47249ed77
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-vdec.c
@@ -0,0 +1,110 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/clk-provider.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-gate.h"
+#include "clk-mtk.h"
+
+static const struct mtk_gate_regs vdec0_cg_regs = {
+	.set_ofs = 0x0,
+	.clr_ofs = 0x4,
+	.sta_ofs = 0x0,
+};
+
+static const struct mtk_gate_regs vdec1_cg_regs = {
+	.set_ofs = 0x190,
+	.clr_ofs = 0x190,
+	.sta_ofs = 0x190,
+};
+
+static const struct mtk_gate_regs vdec2_cg_regs = {
+	.set_ofs = 0x200,
+	.clr_ofs = 0x204,
+	.sta_ofs = 0x200,
+};
+
+static const struct mtk_gate_regs vdec3_cg_regs = {
+	.set_ofs = 0x8,
+	.clr_ofs = 0xc,
+	.sta_ofs = 0x8,
+};
+
+#define GATE_VDEC0(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &vdec0_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr_inv, CLK_OPS_PARENT_ENABLE)
+
+#define GATE_VDEC1(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &vdec1_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_no_setclr_inv, CLK_OPS_PARENT_ENABLE)
+
+#define GATE_VDEC2(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &vdec2_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr_inv, CLK_OPS_PARENT_ENABLE)
+
+#define GATE_VDEC3(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &vdec3_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr_inv, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate vdec_soc_clks[] = {
+	GATE_VDEC0(CLK_VDE1_VDEC_CKEN, "vde1_vdec_cken", "vdec_sel", 0),
+	GATE_VDEC0(CLK_VDE1_VDEC_ACTIVE, "vde1_vdec_active", "vdec_sel", 4),
+	GATE_VDEC0(CLK_VDE1_VDEC_CKEN_ENG, "vde1_vdec_cken_eng", "vdec_sel", 8),
+	GATE_VDEC1(CLK_VDE1_MINI_MDP_CKEN_CFG_RG, "vde1_mini_mdp_cken",
+		   "vdec_sel", 0),
+	GATE_VDEC2(CLK_VDE1_LAT_CKEN, "vde1_lat_cken", "vdec_sel", 0),
+	GATE_VDEC2(CLK_VDE1_LAT_ACTIVE, "vde1_lat_active", "vdec_sel", 4),
+	GATE_VDEC2(CLK_VDE1_LAT_CKEN_ENG, "vde1_lat_cken_eng", "vdec_sel", 8),
+	GATE_VDEC3(CLK_VDE1_LARB1_CKEN, "vde1_larb1_cken", "vdec_sel", 0),
+};
+
+static const struct mtk_gate vdec_clks[] = {
+	GATE_VDEC0(CLK_VDE2_VDEC_CKEN, "vde2_vdec_cken", "vdec_sel", 0),
+	GATE_VDEC0(CLK_VDE2_VDEC_ACTIVE, "vde2_vdec_active", "vdec_sel", 4),
+	GATE_VDEC0(CLK_VDE2_VDEC_CKEN_ENG, "vde2_vdec_cken_eng", "vdec_sel", 8),
+	GATE_VDEC2(CLK_VDE2_LAT_CKEN, "vde2_lat_cken", "vdec_sel", 0),
+	GATE_VDEC2(CLK_VDE2_LAT_ACTIVE, "vde2_lat_active", "vdec_sel", 4),
+	GATE_VDEC2(CLK_VDE2_LAT_CKEN_ENG, "vde2_lat_cken_eng", "vdec_sel", 8),
+	GATE_VDEC3(CLK_VDE2_LARB1_CKEN, "vde2_larb1_cken", "vdec_sel", 0),
+};
+
+/*
+ * SCPSYS needs the larb gate of each block to power VDE0 and VDE1 off, so
+ * these controllers must not depend on those domains.
+ */
+static const struct mtk_clk_desc vdec_soc_desc = {
+	.clks = vdec_soc_clks,
+	.num_clks = ARRAY_SIZE(vdec_soc_clks),
+};
+
+static const struct mtk_clk_desc vdec_desc = {
+	.clks = vdec_clks,
+	.num_clks = ARRAY_SIZE(vdec_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_vdec[] = {
+	{ .compatible = "mediatek,mt6895-vdecsys-soc", .data = &vdec_soc_desc },
+	{ .compatible = "mediatek,mt6895-vdecsys", .data = &vdec_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_vdec);
+
+static struct platform_driver clk_mt6895_vdec_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-vdec",
+		.of_match_table = of_match_clk_mt6895_vdec,
+	},
+};
+module_platform_driver(clk_mt6895_vdec_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 vdecsys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


