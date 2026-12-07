Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C774606A689
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ztyoZgJD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=c/aszb43;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L3//kTML
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FEIXieNt5xZhZ20n3FuZhf7hr46gvM9OHVUuGrOwJao=; b=ztyoZgJD3/Ou69
	cRdUC0DKn6ssvQuTRIzbvIB49TP1toixkdnn29uz6oSDRxtRdk7csSjzz3nugIHXuTaCJRDzL27VI
	oB7sM0r2ewGn1k3IVocytOj99dLwzhNBMOjVk8KpHzfpheMSL4X146qkftP2LuqH5wF+yfTL9PIih
	yz5lEHxT88q/+hHoMgI6Rn27d5yx2sjmZlFScRdQ0UbrL8qDvrQH59URbMoFHunv/jKnudv1zQSAa
	0HVXeLqeOXVUc/Ha/YoN/ArC3iMmKibN74Q0hU6GVn6lHrGzZfv516yO3ZoKONQrUdsq+L21oZjRH
	iylavTJuvFXy4rYMMA8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1P-00000006Zkx-1vUu;
	Mon, 07 Dec 2026 16:57:03 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1J-00000006Zcn-1zlq
	for linux-mediatek@bombadil.infradead.org;
	Mon, 07 Dec 2026 16:56:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=FEIXieNt5xZhZ20n3FuZhf7hr46gvM9OHVUuGrOwJao=; b=c/aszb43SwfDpo6RgA06JBh8MU
	nLfqCYrGAyh6nYhwqGpzfKE1keF5TmsDOA+e79RAXXGTfL7ILDTB/5NfJOc9UcRt1NLPZ8ad8SDV6
	MGDyxXzX24PMsFsRd98gboDGwbJlRWThhlaTPReKxbnPJJwv0gpiXazq6CdiSKTdlQL9Oxrq7bsR3
	XBTC7Kh/hXcc2b9cz2BJ9Jh1JJrUr0fWm5Zdm4/222Jbmmyoxueyrnqgjv2cQeZe7gPLPZshW6P4u
	48FEb+Qgc14RgyMK8ahGk1n2eczO21KGk36WGZaECGfLsyI36fzwFsQIX1CKcT0SwpiuqTnxQa8nt
	z3xsJgIw==;
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1C-0000000GdfN-1Xn2
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 16:56:54 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-491846221ffso3137126f8f.3
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 08:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662605; x=1797267405; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FEIXieNt5xZhZ20n3FuZhf7hr46gvM9OHVUuGrOwJao=;
        b=L3//kTMLd6a7mfDsHOYLml48cEyy4XOxZLhZVqRepJTA7vTR7AR9tTXloyfqc5yY7o
         YnWx60f8WxtAERZIzhfJwILZd6JMkN+W0s5ybDi7JA7bhBHm78hPfozxMoLWS9dkCa9M
         b63xbzG8da5r/UbEgxngrQPy9LFGsL6S6ReimDWLeaVhqbaS2OFlWO8ffrJbdD3JdUb+
         KWd3OTWLp3VQEgcLcxB73XXTxV0FD+fCfk/pFI1dkX81CgYvDT8PnvEXsC5mJwCyDm/e
         oMraYFvZT+2amFFujQclc1NjwZI3rhxSFJSj3p5vErfnVFqtHIErZFLbMfT/DAxtkxv4
         H8UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662605; x=1797267405;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FEIXieNt5xZhZ20n3FuZhf7hr46gvM9OHVUuGrOwJao=;
        b=XMopswgiVf8l2W2LkNn2BOeVyeyiBxcBvQe1pAgUYjlhhbKoBisllsFdIMTEgTXMAG
         v0qNsN/BwfKEmfcpG/vsocp3cj10unwFRh6et3OmllWfgYdMvS3gXQcGVj8aGTUUJC9N
         csu1T9i92XRSR8LYvyfBd7xAnvfICJe5g5KhfxF3rE1NNGYQDOeDOHWtJyev6QTt1QsL
         3UWmoimV6LH2qQZDkIMOgXEdmpKuNOMVjiJaTLZzaSQgX06qkM9hFgCx50A0gEk3CHVq
         Lq+Q5Qp4ZU8p26RHhsi6zT12dtiY35yL8OUKqrRjwTM0CQIsbGlPvhh2O3Yvft1xvPb1
         ZxdA==
X-Forwarded-Encrypted: i=1; AL+hErGEkykL//MjDqepTiZB9izVkTevGURhzaMAxIqtg9DWXpNHQN7h3H57yYirlwUr1uSe6cfKqINCNW0zKQ8hOw==@lists.infradead.org
X-Gm-Message-State: AB4q+uH0gJqs5bMSkMNlsdc1PCqrFCcxezRRvJ8T1wCbpv6FQ4qupY9S
	ZCBb2ATAqU+ZiTu2Yy4iOzm4jMLn4gnZQhUG0/k0t1Tks79zruB2grnm
X-Gm-Gg: AZFdTZcd8gIpZ6MXBPsPJHgih0pSaFnUtM4Pzp1P819vapUOD+h0RIOS1Xyerx6SABp
	/24AMCv98uVsGyQ7VMf7g8cK7Pf6FQ16rT1ueKv+rdnbx45XBJGO7O7Mf8UrX6QifxM+oMeCn/R
	/CBcwBPPb8fpLt0KcFzGxDWsYHmiEK0734Yw6JpB8vfv6+tIr8KSQU9YS6OasItATHP+0gSjAfV
	JPLrArGeTmXO+kxczPasMwmMl2AsY67XfhhKnXNn6a25w3XZ2P9Qm650Q4bfV2tb3Xm5e3L/yHJ
	E0Taop4OXei9Z8lyJgcDap88o0uJs+HFKEjfZMHs8vZOsuvKSgswUQzmACcSWojb44jOzjmIlgQ
	I6N3QfBBQgu11AlKR6qa4StKcn3i1v0Ei8xly2+MMO78yqYZ71Gbb1Caw/3Y8gpWcTGsG01Jzw9
	nlZ72aeVmICC9u0PgAdYqLx3ac3ZRQHWWdMrVHqZWfVBFUPO50IA5eaa7iAvzMm6BIiCojaz3NB
	NpamkTkhd9EiwCu8ImmtpWSJHqW4LDkVMWvQtXoDzwq5QryxlX4eh6vc6hvD8X71rorVREsI2go
	uZv8QxjUd33agK/sCNhnDO0Si1VVcEcv0m4wV1iQQLrILXZJpQ0lEI25kqzro18gJD2oNiXB
X-Received: by 2002:adf:f9c3:0:b0:4ab:f5b0:a7fa with SMTP id ffacd0b85a97d-4d1ea97daefmr16240009f8f.33.1796662604744;
        Mon, 07 Dec 2026 08:56:44 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:43 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:00 +0300
Subject: [PATCH 12/19] clk: mediatek: Add MT6895 UFS clock support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-12-50b3bea13c96@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_165650_639588_56501BCC 
X-CRM114-Status: GOOD (  21.24  )
X-Spam-Score: 1.1 (+)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the driver for the clock gates of the MT6895 UFS AO and PDN
configuration blocks, which also hold the reset lines of the UFS
controller: UniPro in the AO block, and crypto and UFSHCI in the PDN
block.

The gates are set at offset 0x4 and cleared at 0x8, and their state
reads back from both. The vendor driver reads the state at offset 0x0,
which always reads as zero, so every gate looked enabled. With the
vendor kernel, the gate bits are 0 while the UFS controller transfers
data and 1 while it idles with its clocks gated, at 0x4 and 0x8 alike.

The PDN block is in the UFS0 power domain: while the domain is off, it
reads as zero and writes to it are lost, and its gates come up open
each time the domain is powered on. Its gate registers can only be
accessed while the domain is on, so use runtime PM.

The vendor driver parents the UniPro sys and UFSHCI gates to
ufs_haxi_sel, the UFS AXI bus mux. Parent them to ufs_sel instead, as
on MT8189 and MT8196: with ufs_sel or the UFSHCI gate closed, the first
access to the UFSHCI registers hangs the bus, while closing any other
UFS gate or aes_ufsfde_sel does not, so ufs_sel reaches the controller
through that gate. The UniPro sys gate cannot be checked this way, as
the controller cannot be accessed without ufs_sel; it follows the other
MediaTek SoCs.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig          |   7 +++
 drivers/clk/mediatek/Makefile         |   1 +
 drivers/clk/mediatek/clk-mt6895-ufs.c | 104 ++++++++++++++++++++++++++++++++++
 3 files changed, 112 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index e16542cdef75..b0b850ca28f1 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -397,6 +397,13 @@ config COMMON_CLK_MT6895_MFGCFG
 	help
 	  This driver supports MediaTek MT6895 mfgcfg clocks.
 
+config COMMON_CLK_MT6895_UFSSYS
+	tristate "Clock driver for MediaTek MT6895 ufssys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 UFS clocks.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index c437368c7b30..a79950db9afc 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -39,6 +39,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
 				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MFGCFG) += clk-mt6895-mfg.o
+obj-$(CONFIG_COMMON_CLK_MT6895_UFSSYS) += clk-mt6895-ufs.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-ufs.c b/drivers/clk/mediatek/clk-mt6895-ufs.c
new file mode 100644
index 000000000000..3b279234b169
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-ufs.c
@@ -0,0 +1,104 @@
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
+#define MT6895_UFS_RST0_SET_OFFSET	0x44
+
+static const struct mtk_gate_regs ufs_cg_regs = {
+	.set_ofs = 0x4,
+	.clr_ofs = 0x8,
+	.sta_ofs = 0x4,
+};
+
+#define GATE_UFS(_id, _name, _parent, _shift)				\
+	GATE_MTK(_id, _name, _parent, &ufs_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_setclr)
+
+static const struct mtk_gate ufsao_clks[] = {
+	GATE_UFS(CLK_UFSAO_UNIPRO_TX_SYM, "ufsao_unipro_tx_sym", "clk26m", 0),
+	GATE_UFS(CLK_UFSAO_UNIPRO_RX_SYM0, "ufsao_unipro_rx_sym0", "clk26m", 1),
+	GATE_UFS(CLK_UFSAO_UNIPRO_RX_SYM1, "ufsao_unipro_rx_sym1", "clk26m", 2),
+	GATE_UFS(CLK_UFSAO_UNIPRO_SYS, "ufsao_unipro_sys", "ufs_sel", 3),
+	GATE_UFS(CLK_UFSAO_UNIPRO_SAP, "ufsao_unipro_sap", "clk26m", 4),
+	GATE_UFS(CLK_UFSAO_PHY_SAP, "ufsao_phy_sap", "clk26m", 8),
+};
+
+static const struct mtk_gate ufspdn_clks[] = {
+	GATE_UFS(CLK_UFSPDN_UFSHCI_UFS, "ufspdn_ufshci_ufs", "ufs_sel", 0),
+	GATE_UFS(CLK_UFSPDN_UFSHCI_AES, "ufspdn_ufshci_aes",
+		 "aes_ufsfde_sel", 1),
+};
+
+static u16 ufs_rst_ofs[] = {
+	MT6895_UFS_RST0_SET_OFFSET,
+};
+
+static u16 ufsao_rst_idx_map[] = {
+	[MT6895_UFSAO_RST0_UFS_UNIPRO] = 1,
+};
+
+static u16 ufspdn_rst_idx_map[] = {
+	[MT6895_UFSPDN_RST0_UFS_CRYPTO] = 0,
+	[MT6895_UFSPDN_RST0_UFSHCI] = 1,
+};
+
+static const struct mtk_clk_rst_desc ufsao_rst_desc = {
+	.version = MTK_RST_SET_CLR,
+	.rst_bank_ofs = ufs_rst_ofs,
+	.rst_bank_nr = ARRAY_SIZE(ufs_rst_ofs),
+	.rst_idx_map = ufsao_rst_idx_map,
+	.rst_idx_map_nr = ARRAY_SIZE(ufsao_rst_idx_map),
+};
+
+static const struct mtk_clk_rst_desc ufspdn_rst_desc = {
+	.version = MTK_RST_SET_CLR,
+	.rst_bank_ofs = ufs_rst_ofs,
+	.rst_bank_nr = ARRAY_SIZE(ufs_rst_ofs),
+	.rst_idx_map = ufspdn_rst_idx_map,
+	.rst_idx_map_nr = ARRAY_SIZE(ufspdn_rst_idx_map),
+};
+
+static const struct mtk_clk_desc ufsao_desc = {
+	.clks = ufsao_clks,
+	.num_clks = ARRAY_SIZE(ufsao_clks),
+	.rst_desc = &ufsao_rst_desc,
+};
+
+static const struct mtk_clk_desc ufspdn_desc = {
+	.clks = ufspdn_clks,
+	.num_clks = ARRAY_SIZE(ufspdn_clks),
+	.rst_desc = &ufspdn_rst_desc,
+	.need_runtime_pm = true,
+};
+
+static const struct of_device_id of_match_clk_mt6895_ufs[] = {
+	{ .compatible = "mediatek,mt6895-ufscfg-ao", .data = &ufsao_desc },
+	{ .compatible = "mediatek,mt6895-ufscfg-pdn", .data = &ufspdn_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_ufs);
+
+static struct platform_driver clk_mt6895_ufs_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-ufs",
+		.of_match_table = of_match_clk_mt6895_ufs,
+	},
+};
+module_platform_driver(clk_mt6895_ufs_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 UFS clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


