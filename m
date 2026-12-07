Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0AA7606A321
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aRSEh9D7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cvkjOtnr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HLAgc3GLf7QElPu4sZwicVa3tP+LYbNS6v1FEg8+HlY=; b=aRSEh9D7cptggv
	VWGpHhzC7kekeU2sbGRZp5RqexTpiv9GzO+o1BC3T6+jQk66XZnry1Tcb2LdO+gIRGO9ixakByxEf
	y++a/eS9kcdfbhgvGWXyNwPn8zaLGz/jS/CAjnzVPNtbrX5Vt2uyRnOLF9CZxNAKPA2BzigxfT0Lx
	rud7Y2MhZpgXmd6T2sFuUbgavTl1jn3Gv/xYf58FbKqZDKv+VLg3iaW/fRCGUk3ZegKDhFdJ7Sa48
	j8c9ujxfE5/fCoMWWt5F7zUvcXSkCf3howynTe3NiK6buTQK/hA/2Uky6xNCvuotYcqxgkNySMrkv
	UehjY8wWrDhS+bXnlmEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0j-00000006Yy9-1Fnk;
	Mon, 07 Dec 2026 16:56:21 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0f-00000006Ys9-47Pn
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 16:56:20 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4a357b1c649so2112011f8f.3
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 08:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662576; x=1797267376; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HLAgc3GLf7QElPu4sZwicVa3tP+LYbNS6v1FEg8+HlY=;
        b=cvkjOtnrYgNkVbE8iM7fiUBmPK4Hpqmrtoyx6VaoCKSt8c7mxRBU8O/iqARgKOz96s
         LalVkTJSJf/SKU7L+6GR2XoZL8Cq9WyhsD1KycKExgwtBWXE+roYMOk0+si9ZEOTM9lO
         bNWP5tnSKnsEsMYLYGOrRLCoORGWh9AeOmbEJvMjU+SofxfCIqQ3Dfd4DHHCZeU0g4J+
         qu8BNkz11nHa58oFpltsm89VfQRf43TNTjd8GBZiwu+RPt9n39z7XzlnDuyEte5gXffS
         6ypGmt9D/5CNFI2XQSdFXZxN6Hoz3MiavUrIRMQOh4fV4tuxX4pqJdeemNLOSe002y0j
         iO2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662576; x=1797267376;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HLAgc3GLf7QElPu4sZwicVa3tP+LYbNS6v1FEg8+HlY=;
        b=PgS8MFnVWEtI2sM20HYhT9tiL+tyd+GvIi3+hFAYG+f60uIfyxyqBxaEe5/A+PtsKz
         YPvJ6cog6LuELvD1rtyEKoDqnafp9+OHSzkJy3e8rH/DhbeYbX267ejn86aTyq8MS4+d
         1y6dmf0xwvp+cRRzAghL3NJTU/pQRNfqrmOR5EDg4CW04BKNww3RK1Ap0shdchgxWQft
         NYQNiHRYwyo+I4OWqtBqgcGCMjkxSSrIJPu2AipqRzeiyAClH98xsYaJGAZsA6zC6Kjw
         Hp7n4kZ36AL6zUvPQrwIGZDwvWiCYr+5uD9Rd4ssll4XFnFTjfTInJo+n5zzIDB/FlnS
         6xKw==
X-Forwarded-Encrypted: i=1; AL+hErFcMI3jupGef9ilD5vXtI6K8yg0nKB/ClFJU82c/GIZqdHWAt00z6gksqDGZUm3V6fTqRGW8hkRylWPFTJyXg==@lists.infradead.org
X-Gm-Message-State: AB4q+uGxsPW7FVStWyrUL/Ns1gToN7MFDgQfYKHaqNu8OXupJcnARc9W
	E//++D33YK4GpnaPWUZ1yKnpnkQfAFV80Mqn4eV1rOWa7gAsQX6ILB5ABezE+f37
X-Gm-Gg: AZFdTZfJys1v3NdulUCRNKRMfaGPyOXIuKWDx1M9Q/3QD9Dc9Mr6VLxkxoh9+++uCrA
	fimpKB6XifhYep4KM73vv+0+ciLwa7/0Cjr3Enx0UXfXAfq7vLm/KTL4bMBJtDpS+Vkx32e0lT4
	rTXMWI/fHJDojHFiRfUtFvFD2P3TQimXO/eUaqUV/rc1EGwvBUwjifRnQVgVuro1WpPvfFcSoik
	6XHDkG90TWUnLSlRX1J2Wme7v5N5cN4upRNPYOIVYevETf5eyeFiKfQIJgUiheqoh0uQf0CsQuK
	5j/QpMZDVFssIC30dXlUffi3G+gtzkUL0COz5yVaJTcZsWhomYyx9xzx40GCrGTJB8svBjctXYp
	3JTWwWw8mbyt1Z6tCq6GX126k0UWUMO7htAnny1BHq8GJXRpz1n6l8mLfvqTMBsCqRL5gOagaoQ
	F5Y+EvFjS9o9EMBzrslS/A7rETrT+CZAbeVjKrhuVlPl4iBD7AdWooj/zr29JtSe3+3t9a/IeuF
	vpLFAPpSd6dEyLshbqhH910NS27kuOMqjr1dE+7lWNt86ms379sub5OtLg1UkP9dAxnghsCu7Vn
	/sqhyQzroGwtEcgtE9I+ONg77YRXXzUuxIQEc0MdeuzynxVw+QQ+zc1xcENkUa4w/cndY3/d
X-Received: by 2002:a05:6000:384:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4d1eae4563bmr20661832f8f.45.1796662576268;
        Mon, 07 Dec 2026 08:56:16 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:15 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:53 +0300
Subject: [PATCH 05/19] clk: mediatek: Add MT6895 apmixedsys clock support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-5-50b3bea13c96@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_085618_353800_31D6AFBB 
X-CRM114-Status: GOOD (  16.50  )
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

Add the driver for the MT6895 apmixedsys PLLs. univpll, mmpll, tvdpll
and imgpll are shared with other masters and are voted through the
hardware voter.

MFD_SYSCON is selected because the hardware voter is looked up as a
syscon.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig                 |  10 +++
 drivers/clk/mediatek/Makefile                |   1 +
 drivers/clk/mediatek/clk-mt6895-apmixedsys.c | 128 +++++++++++++++++++++++++++
 3 files changed, 139 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index def289c1d8c1..8ea40f08a24f 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -373,6 +373,16 @@ config COMMON_CLK_MT6797_VENCSYS
 	help
 	  This driver supports MediaTek MT6797 vencsys clocks.
 
+config COMMON_CLK_MT6895
+	tristate "Clock driver for MediaTek MT6895"
+	depends on ARM64 || COMPILE_TEST
+	select COMMON_CLK_MEDIATEK
+	select MFD_SYSCON
+	select REGMAP_MMIO
+	default ARCH_MEDIATEK
+	help
+	  This driver supports MediaTek MT6895 basic clocks.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index a0bba466bb93..5e66dae32a41 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -34,6 +34,7 @@ obj-$(CONFIG_COMMON_CLK_MT6797_IMGSYS) += clk-mt6797-img.o
 obj-$(CONFIG_COMMON_CLK_MT6797_MMSYS) += clk-mt6797-mm.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VDECSYS) += clk-mt6797-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
+obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-apmixedsys.c b/drivers/clk/mediatek/clk-mt6895-apmixedsys.c
new file mode 100644
index 000000000000..753650e17fda
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-apmixedsys.c
@@ -0,0 +1,128 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-mtk.h"
+#include "clk-pll.h"
+
+#define MT6895_PLL_FMAX		(3800UL * MHZ)
+#define MT6895_PLL_FMIN		(1500UL * MHZ)
+#define MT6895_INTEGER_BITS	8
+
+/* PLL voting registers in the hardware voter */
+static const struct mtk_pll_hwv_regs pll_hwv_regs = {
+	.set_ofs = 0x190,
+	.clr_ofs = 0x194,
+	.done_ofs = 0x140c,
+	.set_sta_ofs = 0x1464,
+	.clr_sta_ofs = 0x1468,
+};
+
+#define PLL_FULL(_id, _name, _reg, _pwr_reg, _en_mask, _flags,		\
+		 _rst_bar_mask, _pcwbits, _pd_reg, _pd_shift,		\
+		 _tuner_reg, _tuner_en_reg, _tuner_en_bit,		\
+		 _pcw_reg, _pcw_shift, _ops, _hwv_regs, _hwv_bit) {	\
+		.id = _id,						\
+		.name = _name,						\
+		.reg = _reg,						\
+		.pwr_reg = _pwr_reg,					\
+		.en_mask = _en_mask,					\
+		.flags = _flags,					\
+		.rst_bar_mask = _rst_bar_mask,				\
+		.fmax = MT6895_PLL_FMAX,				\
+		.fmin = MT6895_PLL_FMIN,				\
+		.pcwbits = _pcwbits,					\
+		.pcwibits = MT6895_INTEGER_BITS,			\
+		.pd_reg = _pd_reg,					\
+		.pd_shift = _pd_shift,					\
+		.tuner_reg = _tuner_reg,				\
+		.tuner_en_reg = _tuner_en_reg,				\
+		.tuner_en_bit = _tuner_en_bit,				\
+		.pcw_reg = _pcw_reg,					\
+		.pcw_shift = _pcw_shift,				\
+		.ops = _ops,						\
+		.hwv_regs = _hwv_regs,					\
+		.hwv_bit = _hwv_bit,					\
+	}
+
+#define PLL(_id, _name, _reg, _pwr_reg, _en_mask, _flags,		\
+	    _rst_bar_mask, _pcwbits, _pd_reg, _pd_shift,		\
+	    _tuner_reg, _tuner_en_reg, _tuner_en_bit,			\
+	    _pcw_reg, _pcw_shift)					\
+		PLL_FULL(_id, _name, _reg, _pwr_reg, _en_mask, _flags,	\
+			 _rst_bar_mask, _pcwbits, _pd_reg, _pd_shift,	\
+			 _tuner_reg, _tuner_en_reg, _tuner_en_bit,	\
+			 _pcw_reg, _pcw_shift, NULL, NULL, 0)
+
+#define PLL_HWV(_id, _name, _reg, _pwr_reg, _en_mask, _flags,		\
+		_rst_bar_mask, _pcwbits, _pd_reg, _pd_shift,		\
+		_tuner_reg, _tuner_en_reg, _tuner_en_bit,		\
+		_pcw_reg, _pcw_shift, _hwv_bit)				\
+		PLL_FULL(_id, _name, _reg, _pwr_reg, _en_mask, _flags,	\
+			 _rst_bar_mask, _pcwbits, _pd_reg, _pd_shift,	\
+			 _tuner_reg, _tuner_en_reg, _tuner_en_bit,	\
+			 _pcw_reg, _pcw_shift, &mtk_pll_hwv_ops,	\
+			 &pll_hwv_regs, _hwv_bit)
+
+static const struct mtk_pll_data plls[] = {
+	PLL(CLK_APMIXED_ARMPLL_LL, "armpll_ll", 0x208, 0x214, 0, PLL_AO, BIT(0),
+	    22, 0x20c, 24, 0, 0, 0, 0x20c, 0),
+	PLL(CLK_APMIXED_ARMPLL_BL, "armpll_bl", 0x218, 0x224, 0, PLL_AO, BIT(0),
+	    22, 0x21c, 24, 0, 0, 0, 0x21c, 0),
+	PLL(CLK_APMIXED_ARMPLL_B, "armpll_b", 0x228, 0x234, 0, PLL_AO, BIT(0),
+	    22, 0x22c, 24, 0, 0, 0, 0x22c, 0),
+	PLL(CLK_APMIXED_CCIPLL, "ccipll", 0x238, 0x244, 0, PLL_AO, BIT(0),
+	    22, 0x23c, 24, 0, 0, 0, 0x23c, 0),
+	PLL(CLK_APMIXED_MAINPLL, "mainpll", 0x350, 0x35c, 0xff000000,
+	    HAVE_RST_BAR | PLL_AO, BIT(23), 22, 0x354, 24, 0, 0, 0, 0x354, 0),
+	PLL_HWV(CLK_APMIXED_UNIVPLL, "univpll", 0x308, 0x314, 0xff000000,
+		HAVE_RST_BAR, BIT(23), 22, 0x30c, 24, 0, 0, 0, 0x30c, 0, 5),
+	PLL(CLK_APMIXED_MSDCPLL, "msdcpll", 0x360, 0x36c, 0, 0, BIT(0),
+	    22, 0x364, 24, 0, 0, 0, 0x364, 0),
+	PLL_HWV(CLK_APMIXED_MMPLL, "mmpll", 0x3a0, 0x3ac, 0xff000000,
+		HAVE_RST_BAR, BIT(23), 22, 0x3a4, 24, 0, 0, 0, 0x3a4, 0, 7),
+	PLL(CLK_APMIXED_ADSPPLL, "adsppll", 0x380, 0x38c, 0, 0, BIT(0),
+	    22, 0x384, 24, 0, 0, 0, 0x384, 0),
+	PLL_HWV(CLK_APMIXED_TVDPLL, "tvdpll", 0x248, 0x254, 0, 0, BIT(0),
+		22, 0x24c, 24, 0, 0, 0, 0x24c, 0, 9),
+	PLL(CLK_APMIXED_APLL1, "apll1", 0x328, 0x338, 0, 0, BIT(0), 32,
+	    0x32c, 24, 0x40, 0xc, 0, 0x330, 0),
+	PLL(CLK_APMIXED_APLL2, "apll2", 0x33c, 0x34c, 0, 0, BIT(0), 32,
+	    0x340, 24, 0x44, 0xc, 5, 0x344, 0),
+	PLL(CLK_APMIXED_MPLL, "mpll", 0x390, 0x39c, 0, PLL_AO, BIT(0),
+	    22, 0x394, 24, 0, 0, 0, 0x394, 0),
+	PLL_HWV(CLK_APMIXED_IMGPLL, "imgpll", 0x370, 0x37c, 0, 0, BIT(0),
+		22, 0x374, 24, 0, 0, 0, 0x374, 0, 13),
+};
+
+static const struct mtk_clk_desc apmixed_desc = {
+	.plls = plls,
+	.num_plls = ARRAY_SIZE(plls),
+};
+
+static const struct of_device_id of_match_clk_mt6895_apmixed[] = {
+	{ .compatible = "mediatek,mt6895-apmixedsys", .data = &apmixed_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_apmixed);
+
+static struct platform_driver clk_mt6895_apmixed_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-apmixed",
+		.of_match_table = of_match_clk_mt6895_apmixed,
+	},
+};
+module_platform_driver(clk_mt6895_apmixed_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 apmixedsys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


