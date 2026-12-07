Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE46606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sgn2B72D;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=RREHt88k;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H6w7Km6a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UDKA+5q1Ups97hZb1j6vpMr7Yxn2rfSbXgTFH7LA9Ds=; b=Sgn2B72D4qKHf8
	Dct5eqes+aITddbsyHrTF/8E1WFMOT9zXRvyAdv2m1voJQt9ULf3LvtODaEJcFp5+RA6SA/KBf/ND
	Ou5RTLHNL3Quf7YJRiWcb7Xh+TTLbMKl7VIAJBrWBvMnKX7G6o60PNb4hEYANWajn7syK1sJ6m95D
	jBsZY00CS/FU6oJ4l96r6X27W9Aqgf+IJczZcsAgTOkHnXSYFbEtCGtE/y7sZBee3SG+EugdByVpL
	Lzy9NrtIPiXll1DuRRUf4lWEReBZyNw+mnzUvZNC4wu8qiy4eal27pnx5qO//ZvQ8OpU4EC//yu9L
	0VPwVecEyq+r7fBs+9yA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac22-00000006aVK-20al;
	Mon, 07 Dec 2026 16:57:42 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1f-00000006a0Z-2QBr
	for linux-mediatek@bombadil.infradead.org;
	Mon, 07 Dec 2026 16:57:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=UDKA+5q1Ups97hZb1j6vpMr7Yxn2rfSbXgTFH7LA9Ds=; b=RREHt88k5R723RCkoBksU6fEKa
	AgaGUcWytUF2lSO5bB9Hq98YsAAEEyl/iFZS9QgMtd1Ys1CgMgjxPeb/YzWMzU2tfTDyZnv21iy4e
	auYxiqxabgui7BslKXrnGhxXmvaGVvGHs2219T0izy4CkC8q/ikxBNFBPavGvDE03TlUfeR+BVAEm
	JdeBYu7Zdhka9WS5P0v/L6kFmO9LOiq1mtAeSxCg0kOP3oKJ7WMmyAiwuDJt8neY8IFM4TjCy8yUc
	1zQ4gMP2gxofG4uFbFxyP+weQthUCTJQ+3nc0GzADn6lL25cyXqdTXIGC2o1ADD+B2KRlEAZ2tjmX
	NXM66b4Q==;
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1M-00000002jQ7-19DM
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 16:57:17 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo28942f8f.0
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 08:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662609; x=1797267409; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UDKA+5q1Ups97hZb1j6vpMr7Yxn2rfSbXgTFH7LA9Ds=;
        b=H6w7Km6aRMjG127+vyH9ctQyV/mQw8pTuvf+q2l8PwTAmb0m3lnmfz0asqXSahzq1z
         uNMQj2XHivgagSN+sLp8oZ0l0birWirAKEUDogTA5kRrfykAQwSnKqyl5J3IWjVLO8ho
         phkrITnNjRHZMqdJMkTLPXkZUbu1kulXEpnUzne6ZYgVqflb5Ww+VdUAyPFVMYkRG9zr
         //Rv9vlkXPrJ8fqUvBNAgp2k3/05XFQxIeqKpuj8DrIkHDIk3aTgMb/qwOaYsWl9laGn
         f9qKwPpmTIcdzSVlpASalrmR+0FiWgJ5Px9kMPSvfJDJftfCxiee7q0N9sM+uaY3xnhp
         tVuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662609; x=1797267409;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UDKA+5q1Ups97hZb1j6vpMr7Yxn2rfSbXgTFH7LA9Ds=;
        b=Lc39eYyioYMkj4NLIaGnPtZsPg4zFRqaKuPA+VAoPL25nTFbfJVjuhZOe8xA1S+c3y
         gTbL9FzLt0Z0i5HyjToNrOctbrVlQRz0xQbNLZiUf3o146B/CxjxQ0sgBgjfHZhUgPZr
         mEDvkMgboGzPYGCcOT/+uOqEZYUZOKwwA0Syw19fOxu3/Nvd8uJCA9688lZPUIxTPAMo
         Juh1ONtej3FWUxJVjPRgqAH3IuAAu4kO/RN/lf3TTCIB/FoACLCf8a3ylWohdImWJ/9w
         EQ4Ded56hKyNEDkcNe8ZszpDjzY4c1GFuKZVs0O+Ouc1B2wiXku9Zfm6Kaat9Hqj0L2i
         H+Qg==
X-Forwarded-Encrypted: i=1; AL+hErF3Hct+ZC4HnpIOk3NpL/aQCGf3KyFJ7aCr75Z5aQRoYxgn6cgD42b9KTJiwZRnQYA/ZRWZqIebNc9jx2fTrA==@lists.infradead.org
X-Gm-Message-State: AB4q+uElJXxKYtQ1NpRtDo0iHF1Wn93IhFJu5c0LFcMhkQe/+7AZ37YO
	MJ5X3AntQ2/eo/wLpvT7F7YHqYpYYoQLVl2z5NpUeqNHRAEnOAhLPlEC
X-Gm-Gg: AZFdTZfyPTljlP0kkMGyytrO/327eRpfyUWe5NbZfKrD84bcb53hb2rwL/neLpp8VEZ
	43pFppRKo9Mgu9EAqkGXH5A3eHfEfhqOTdUZvfRVxpjSPRf6olOPRZEh0pQPSblEUWwSsKNsb00
	l+qcke4cTgkP58WY9idkEZ6U7/KJAHkiXUkfh+TZX9tsZ7o7y0gXncB1jKvgc2rNPkQ2tUQJN3C
	OElNYZcqMWWSYRmkf3b5xcPOmq+QwukE9FpyoAKtdZ6aC3LcimUkahB1uvWndYykxzi0RWDha7R
	4E7Qw8mlAHSxpqjTaZQddN2WPGMuQOZ1Iuyz8T8r6FshSzalnPBehlRHmZoGQnGj48aq/4RGbcL
	R6i930HHIcNRwQA8rv+E/Z4re36VHebXv+dZCU2nEL7bbllyqwRdfCdtVf3Nzr5AjQiXXR5dXwR
	rBK6KeGYgZE1nuj/9M3K7vKV3J+eBrzoX4Pmh9ido9WdhBUwRIZ/jV0aA/nayhHriSgsd6KaToI
	E/9qEj2sXOHYjz2qvrwtJNdeEgHQ0nzRIu1c0uDOVf38nzDgXYxf+m1+FofnNsxvPT3LCcksfL1
	nFuc6R9t6Ay2Upf6uagV/pmrX0ZyqGAc1h4maBLtIxiVCO2yha53rQQFSHG9PCi4BIgCgcN3
X-Received: by 2002:a05:6000:40e1:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4dd8325a840mr48405f8f.24.1796662608722;
        Mon, 07 Dec 2026 08:56:48 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:48 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:01 +0300
Subject: [PATCH 13/19] clk: mediatek: Add MT6895 mmsys clock support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-13-50b3bea13c96@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_165700_325573_9E00AD14 
X-CRM114-Status: GOOD (  17.50  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the clock gates of the MT6895 multimedia
infrastructure (mminfra_config: GCE and SMI) and of the two display
blocks, mmsys0 and mmsys1.

The mmsys0 and mmsys1 blocks also hold the display routing, so their
nodes are bound by the mmsys driver, which registers the clock driver
by name. As on MT8196, the display clock driver therefore only has a
platform_device_id table.

The vendor driver never gates the mminfra_config clocks. Describe them
as plain gates instead: the GCE gates belong to the GCE mailbox, and
the SMI gates of mminfra_config, mmsys0 and mmsys1 are needed by SCPSYS
to power their domains off, as the SMI acknowledges the bus
protection. SCPSYS gets them as subsys clocks at probe, so these
controllers can not be in the power domain they clock (SCPSYS would
wait for the controller and the controller for SCPSYS): like the mmsys
blocks of MT8192 and MT8195, they do not use runtime PM. Mark the gates
CLK_OPS_PARENT_ENABLE, as on MT8196, so that their state is not read
while the block mux is off.

The vendor driver parents mm1_sig_emi to an undefined hf_fdisp2_ck;
use disp1_sel, the parent of all other mmsys1 gates.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig              |   7 ++
 drivers/clk/mediatek/Makefile             |   1 +
 drivers/clk/mediatek/clk-mt6895-mminfra.c |  67 ++++++++++
 drivers/clk/mediatek/clk-mt6895-mmsys.c   | 200 ++++++++++++++++++++++++++++++
 4 files changed, 275 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index b0b850ca28f1..f02a2c9a91e5 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -397,6 +397,13 @@ config COMMON_CLK_MT6895_MFGCFG
 	help
 	  This driver supports MediaTek MT6895 mfgcfg clocks.
 
+config COMMON_CLK_MT6895_MMSYS
+	tristate "Clock driver for MediaTek MT6895 mmsys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 mminfra and display clocks.
+
 config COMMON_CLK_MT6895_UFSSYS
 	tristate "Clock driver for MediaTek MT6895 ufssys"
 	depends on COMMON_CLK_MT6895
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index a79950db9afc..002989d7ee0a 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -39,6 +39,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
 				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MFGCFG) += clk-mt6895-mfg.o
+obj-$(CONFIG_COMMON_CLK_MT6895_MMSYS) += clk-mt6895-mminfra.o clk-mt6895-mmsys.o
 obj-$(CONFIG_COMMON_CLK_MT6895_UFSSYS) += clk-mt6895-ufs.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
diff --git a/drivers/clk/mediatek/clk-mt6895-mminfra.c b/drivers/clk/mediatek/clk-mt6895-mminfra.c
new file mode 100644
index 000000000000..62ed1440a5cc
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-mminfra.c
@@ -0,0 +1,67 @@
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
+static const struct mtk_gate_regs mminfra0_cg_regs = {
+	.set_ofs = 0x104,
+	.clr_ofs = 0x108,
+	.sta_ofs = 0x100,
+};
+
+static const struct mtk_gate_regs mminfra1_cg_regs = {
+	.set_ofs = 0x114,
+	.clr_ofs = 0x118,
+	.sta_ofs = 0x110,
+};
+
+#define GATE_MMINFRA0(_id, _name, _parent, _shift)			\
+	GATE_MTK_FLAGS(_id, _name, _parent, &mminfra0_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+#define GATE_MMINFRA1(_id, _name, _parent, _shift)			\
+	GATE_MTK_FLAGS(_id, _name, _parent, &mminfra1_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate mminfra_config_clks[] = {
+	GATE_MMINFRA0(CLK_MMINFRA_GCE_D, "mminfra_gce_d", "mminfra_sel", 0),
+	GATE_MMINFRA0(CLK_MMINFRA_GCE_M, "mminfra_gce_m", "mminfra_sel", 1),
+	GATE_MMINFRA0(CLK_MMINFRA_SMI, "mminfra_smi", "clk26m", 2),
+	GATE_MMINFRA1(CLK_MMINFRA_GCE_26M, "mminfra_gce_26m",
+		      "mminfra_sel", 17),
+};
+
+static const struct mtk_clk_desc mminfra_config_desc = {
+	.clks = mminfra_config_clks,
+	.num_clks = ARRAY_SIZE(mminfra_config_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_mminfra[] = {
+	{ .compatible = "mediatek,mt6895-mminfra-config",
+	  .data = &mminfra_config_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_mminfra);
+
+static struct platform_driver clk_mt6895_mminfra_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-mminfra",
+		.of_match_table = of_match_clk_mt6895_mminfra,
+	},
+};
+module_platform_driver(clk_mt6895_mminfra_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 mminfra_config clocks driver");
+MODULE_LICENSE("GPL");
diff --git a/drivers/clk/mediatek/clk-mt6895-mmsys.c b/drivers/clk/mediatek/clk-mt6895-mmsys.c
new file mode 100644
index 000000000000..2198bb70f34f
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-mmsys.c
@@ -0,0 +1,200 @@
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
+static const struct mtk_gate_regs mm0_cg_regs = {
+	.set_ofs = 0x104,
+	.clr_ofs = 0x108,
+	.sta_ofs = 0x100,
+};
+
+static const struct mtk_gate_regs mm1_cg_regs = {
+	.set_ofs = 0x114,
+	.clr_ofs = 0x118,
+	.sta_ofs = 0x110,
+};
+
+static const struct mtk_gate_regs mm2_cg_regs = {
+	.set_ofs = 0x1a4,
+	.clr_ofs = 0x1a8,
+	.sta_ofs = 0x1a0,
+};
+
+#define GATE_MM0(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &mm0_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+#define GATE_MM1(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &mm1_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+#define GATE_MM2(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &mm2_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate mmsys0_clks[] = {
+	GATE_MM0(CLK_MM0_DISP_MUTEX0, "mm0_disp_mutex0", "disp0_sel", 0),
+	GATE_MM0(CLK_MM0_DISP_OVL0, "mm0_disp_ovl0", "disp0_sel", 1),
+	GATE_MM0(CLK_MM0_DISP_MERGE0, "mm0_disp_merge0", "disp0_sel", 2),
+	GATE_MM0(CLK_MM0_DISP_FAKE_ENG0, "mm0_disp_fake_eng0", "disp0_sel", 3),
+	GATE_MM0(CLK_MM0_INLINEROT0, "mm0_inlinerot0", "disp0_sel", 4),
+	GATE_MM0(CLK_MM0_DISP_WDMA0, "mm0_disp_wdma0", "disp0_sel", 5),
+	GATE_MM0(CLK_MM0_DISP_FAKE_ENG1, "mm0_disp_fake_eng1", "disp0_sel", 6),
+	GATE_MM0(CLK_MM0_DISP_DPI0, "mm0_disp_dpi0", "disp0_sel", 7),
+	GATE_MM0(CLK_MM0_DISP_OVL0_2L_NW, "mm0_disp_ovl0_2l_nw",
+		 "disp0_sel", 8),
+	GATE_MM0(CLK_MM0_DISP_RDMA0, "mm0_disp_rdma0", "disp0_sel", 9),
+	GATE_MM0(CLK_MM0_DISP_RDMA1, "mm0_disp_rdma1", "disp0_sel", 10),
+	GATE_MM0(CLK_MM0_DISP_DLI_ASYNC0, "mm0_disp_dli_async0",
+		 "disp0_sel", 11),
+	GATE_MM0(CLK_MM0_DISP_DLI_ASYNC1, "mm0_disp_dli_async1",
+		 "disp0_sel", 12),
+	GATE_MM0(CLK_MM0_DISP_DLI_ASYNC2, "mm0_disp_dli_async2",
+		 "disp0_sel", 13),
+	GATE_MM0(CLK_MM0_DISP_DLO_ASYNC0, "mm0_disp_dlo_async0",
+		 "disp0_sel", 14),
+	GATE_MM0(CLK_MM0_DISP_DLO_ASYNC1, "mm0_disp_dlo_async1",
+		 "disp0_sel", 15),
+	GATE_MM0(CLK_MM0_DISP_DLO_ASYNC2, "mm0_disp_dlo_async2",
+		 "disp0_sel", 16),
+	GATE_MM0(CLK_MM0_DISP_RSZ0, "mm0_disp_rsz0", "disp0_sel", 17),
+	GATE_MM0(CLK_MM0_DISP_COLOR0, "mm0_disp_color0", "disp0_sel", 18),
+	GATE_MM0(CLK_MM0_DISP_CCORR0, "mm0_disp_ccorr0", "disp0_sel", 19),
+	GATE_MM0(CLK_MM0_DISP_CCORR1, "mm0_disp_ccorr1", "disp0_sel", 20),
+	GATE_MM0(CLK_MM0_DISP_AAL0, "mm0_disp_aal0", "disp0_sel", 21),
+	GATE_MM0(CLK_MM0_DISP_GAMMA0, "mm0_disp_gamma0", "disp0_sel", 22),
+	GATE_MM0(CLK_MM0_DISP_POSTMASK0, "mm0_disp_postmask0", "disp0_sel", 23),
+	GATE_MM0(CLK_MM0_DISP_DITHER0, "mm0_disp_dither0", "disp0_sel", 24),
+	GATE_MM0(CLK_MM0_DISP_CM0, "mm0_disp_cm0", "disp0_sel", 25),
+	GATE_MM0(CLK_MM0_DISP_SPR0, "mm0_disp_spr0", "disp0_sel", 26),
+	GATE_MM0(CLK_MM0_DISP_DSC_WRAP0, "mm0_disp_dsc_wrap0", "disp0_sel", 27),
+	GATE_MM0(CLK_MM0_FMM_DISP_DSI0, "mm0_fmm_clk0", "disp0_sel", 29),
+	GATE_MM0(CLK_MM0_DISP_UFBC_WDMA0, "mm0_disp_ufbc_wdma0",
+		 "disp0_sel", 30),
+	GATE_MM0(CLK_MM0_DISP_WDMA1, "mm0_disp_wdma1", "disp0_sel", 31),
+	GATE_MM1(CLK_MM0_FMM_DISP_DP_INTF0, "mm0_fmm_dp_clk", "disp0_sel", 0),
+	GATE_MM1(CLK_MM0_APB_BUS, "mm0_apb_bus", "disp0_sel", 1),
+	GATE_MM1(CLK_MM0_DISP_TDSHP0, "mm0_disp_tdshp0", "disp0_sel", 2),
+	GATE_MM1(CLK_MM0_DISP_C3D0, "mm0_disp_c3d0", "disp0_sel", 3),
+	GATE_MM1(CLK_MM0_DISP_Y2R0, "mm0_disp_y2r0", "disp0_sel", 4),
+	GATE_MM1(CLK_MM0_MDP_AAL0, "mm0_mdp_aal0", "disp0_sel", 5),
+	GATE_MM1(CLK_MM0_DISP_CHIST0, "mm0_disp_chist0", "disp0_sel", 6),
+	GATE_MM1(CLK_MM0_DISP_CHIST1, "mm0_disp_chist1", "disp0_sel", 7),
+	GATE_MM1(CLK_MM0_DISP_OVL0_2L, "mm0_disp_ovl0_2l", "disp0_sel", 8),
+	GATE_MM1(CLK_MM0_DISP_DLI_ASYNC3, "mm0_disp_dli_async3",
+		 "disp0_sel", 9),
+	GATE_MM1(CLK_MM0_DISP_DLO_ASYNC3, "mm0_disp_dlo_async3",
+		 "disp0_sel", 10),
+	GATE_MM1(CLK_MM0_DISP_OVL1_2L, "mm0_disp_ovl1_2l", "disp0_sel", 12),
+	GATE_MM1(CLK_MM0_DISP_OVL1_2L_NW, "mm0_disp_ovl1_2l_nw",
+		 "disp0_sel", 16),
+	GATE_MM1(CLK_MM0_SMI_COMMON, "mm0_smi_common", "disp0_sel", 20),
+	GATE_MM2(CLK_MM0_DISP_DSI, "mm0_clk", "disp0_sel", 0),
+	GATE_MM2(CLK_MM0_DISP_DP_INTF0, "mm0_dp_clk", "disp0_sel", 1),
+	GATE_MM2(CLK_MM0_SIG_EMI, "mm0_sig_emi", "disp0_sel", 11),
+};
+
+static const struct mtk_gate mmsys1_clks[] = {
+	GATE_MM0(CLK_MM1_DISP_MUTEX0, "mm1_disp_mutex0", "disp1_sel", 0),
+	GATE_MM0(CLK_MM1_DISP_OVL0, "mm1_disp_ovl0", "disp1_sel", 1),
+	GATE_MM0(CLK_MM1_DISP_MERGE0, "mm1_disp_merge0", "disp1_sel", 2),
+	GATE_MM0(CLK_MM1_DISP_FAKE_ENG0, "mm1_disp_fake_eng0", "disp1_sel", 3),
+	GATE_MM0(CLK_MM1_INLINEROT0, "mm1_inlinerot0", "disp1_sel", 4),
+	GATE_MM0(CLK_MM1_DISP_WDMA0, "mm1_disp_wdma0", "disp1_sel", 5),
+	GATE_MM0(CLK_MM1_DISP_FAKE_ENG1, "mm1_disp_fake_eng1", "disp1_sel", 6),
+	GATE_MM0(CLK_MM1_DISP_DPI0, "mm1_disp_dpi0", "disp1_sel", 7),
+	GATE_MM0(CLK_MM1_DISP_OVL0_2L_NW, "mm1_disp_ovl0_2l_nw",
+		 "disp1_sel", 8),
+	GATE_MM0(CLK_MM1_DISP_RDMA0, "mm1_disp_rdma0", "disp1_sel", 9),
+	GATE_MM0(CLK_MM1_DISP_RDMA1, "mm1_disp_rdma1", "disp1_sel", 10),
+	GATE_MM0(CLK_MM1_DISP_DLI_ASYNC0, "mm1_disp_dli_async0",
+		 "disp1_sel", 11),
+	GATE_MM0(CLK_MM1_DISP_DLI_ASYNC1, "mm1_disp_dli_async1",
+		 "disp1_sel", 12),
+	GATE_MM0(CLK_MM1_DISP_DLI_ASYNC2, "mm1_disp_dli_async2",
+		 "disp1_sel", 13),
+	GATE_MM0(CLK_MM1_DISP_DLO_ASYNC0, "mm1_disp_dlo_async0",
+		 "disp1_sel", 14),
+	GATE_MM0(CLK_MM1_DISP_DLO_ASYNC1, "mm1_disp_dlo_async1",
+		 "disp1_sel", 15),
+	GATE_MM0(CLK_MM1_DISP_DLO_ASYNC2, "mm1_disp_dlo_async2",
+		 "disp1_sel", 16),
+	GATE_MM0(CLK_MM1_DISP_RSZ0, "mm1_disp_rsz0", "disp1_sel", 17),
+	GATE_MM0(CLK_MM1_DISP_COLOR0, "mm1_disp_color0", "disp1_sel", 18),
+	GATE_MM0(CLK_MM1_DISP_CCORR0, "mm1_disp_ccorr0", "disp1_sel", 19),
+	GATE_MM0(CLK_MM1_DISP_CCORR1, "mm1_disp_ccorr1", "disp1_sel", 20),
+	GATE_MM0(CLK_MM1_DISP_AAL0, "mm1_disp_aal0", "disp1_sel", 21),
+	GATE_MM0(CLK_MM1_DISP_GAMMA0, "mm1_disp_gamma0", "disp1_sel", 22),
+	GATE_MM0(CLK_MM1_DISP_POSTMASK0, "mm1_disp_postmask0", "disp1_sel", 23),
+	GATE_MM0(CLK_MM1_DISP_DITHER0, "mm1_disp_dither0", "disp1_sel", 24),
+	GATE_MM0(CLK_MM1_DISP_CM0, "mm1_disp_cm0", "disp1_sel", 25),
+	GATE_MM0(CLK_MM1_DISP_SPR0, "mm1_disp_spr0", "disp1_sel", 26),
+	GATE_MM0(CLK_MM1_DISP_DSC_WRAP0, "mm1_disp_dsc_wrap0", "disp1_sel", 27),
+	GATE_MM0(CLK_MM1_FMM_DISP_DSI0, "mm1_fmm_clk0", "disp1_sel", 29),
+	GATE_MM0(CLK_MM1_DISP_UFBC_WDMA0, "mm1_disp_ufbc_wdma0",
+		 "disp1_sel", 30),
+	GATE_MM0(CLK_MM1_DISP_WDMA1, "mm1_disp_wdma1", "disp1_sel", 31),
+	GATE_MM1(CLK_MM1_FMM_DISP_DP_INTF0, "mm1_fmm_dp_clk", "disp1_sel", 0),
+	GATE_MM1(CLK_MM1_APB_BUS, "mm1_apb_bus", "disp1_sel", 1),
+	GATE_MM1(CLK_MM1_DISP_TDSHP0, "mm1_disp_tdshp0", "disp1_sel", 2),
+	GATE_MM1(CLK_MM1_DISP_C3D0, "mm1_disp_c3d0", "disp1_sel", 3),
+	GATE_MM1(CLK_MM1_DISP_Y2R0, "mm1_disp_y2r0", "disp1_sel", 4),
+	GATE_MM1(CLK_MM1_MDP_AAL0, "mm1_mdp_aal0", "disp1_sel", 5),
+	GATE_MM1(CLK_MM1_DISP_CHIST0, "mm1_disp_chist0", "disp1_sel", 6),
+	GATE_MM1(CLK_MM1_DISP_CHIST1, "mm1_disp_chist1", "disp1_sel", 7),
+	GATE_MM1(CLK_MM1_DISP_OVL0_2L, "mm1_disp_ovl0_2l", "disp1_sel", 8),
+	GATE_MM1(CLK_MM1_DISP_DLI_ASYNC3, "mm1_disp_dli_async3",
+		 "disp1_sel", 9),
+	GATE_MM1(CLK_MM1_DISP_DLO_ASYNC3, "mm1_disp_dlo_async3",
+		 "disp1_sel", 10),
+	GATE_MM1(CLK_MM1_DISP_OVL1_2L, "mm1_disp_ovl1_2l", "disp1_sel", 12),
+	GATE_MM1(CLK_MM1_DISP_OVL1_2L_NW, "mm1_disp_ovl1_2l_nw",
+		 "disp1_sel", 16),
+	GATE_MM1(CLK_MM1_SMI_COMMON, "mm1_smi_common", "disp1_sel", 20),
+	GATE_MM2(CLK_MM1_DISP_DSI, "mm1_clk", "disp1_sel", 0),
+	GATE_MM2(CLK_MM1_DISP_DP_INTF0, "mm1_dp_clk", "disp1_sel", 1),
+	GATE_MM2(CLK_MM1_SIG_EMI, "mm1_sig_emi", "disp1_sel", 11),
+};
+
+static const struct mtk_clk_desc mmsys0_desc = {
+	.clks = mmsys0_clks,
+	.num_clks = ARRAY_SIZE(mmsys0_clks),
+};
+
+static const struct mtk_clk_desc mmsys1_desc = {
+	.clks = mmsys1_clks,
+	.num_clks = ARRAY_SIZE(mmsys1_clks),
+};
+
+static const struct platform_device_id clk_mt6895_mmsys_id_table[] = {
+	{ .name = "clk-mt6895-mmsys0",
+	  .driver_data = (kernel_ulong_t)&mmsys0_desc },
+	{ .name = "clk-mt6895-mmsys1",
+	  .driver_data = (kernel_ulong_t)&mmsys1_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(platform, clk_mt6895_mmsys_id_table);
+
+static struct platform_driver clk_mt6895_mmsys_drv = {
+	.probe = mtk_clk_pdev_probe,
+	.remove = mtk_clk_pdev_remove,
+	.driver = {
+		.name = "clk-mt6895-mmsys",
+	},
+	.id_table = clk_mt6895_mmsys_id_table,
+};
+module_platform_driver(clk_mt6895_mmsys_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 mmsys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


