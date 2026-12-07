Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23895606A33C
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tCfCxyn6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lCoLUGuC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+3jX3dSoIctd9KqTYkDDHmCXYIFyb8SGsKhkQBgn/o0=; b=tCfCxyn6FpmC7B
	K5xaNCwZmzJJQZwtfm7Ril34875UZPFVtOqKNysOumrldSw0XSjJrPgp6txeg7uoah3Q0e3fB6R29
	CFHFJG/3PzoBXgtnJ/uiQQdSxFJHZqNgKhr0fCGk3gqinrTd0Czw343E17BPK4oF/cGwo/tKGE+wk
	fjcOOiL4pjUkCU1TCcxP2fQiWHLLiGmFojlQjYQTrS2//b/qI/qdYJovNdUR0wjN3726gRv/eI2GN
	1mCCOA4aGspB21tZNomk7/uXIJNM4fFWbsgpf2HU0s+/1ajqM+7/McSDJk6eoBs33HqJQYwsIH/aT
	ZoGenH3ZGjSR/HwNCY3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac16-00000006ZTF-3ek6;
	Mon, 07 Dec 2026 16:56:46 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0t-00000006Z9Y-36Us
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 16:56:40 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so31332155e9.2
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 08:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662588; x=1797267388; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3jX3dSoIctd9KqTYkDDHmCXYIFyb8SGsKhkQBgn/o0=;
        b=lCoLUGuCpDe9aBnQULIaWOoA8PONfs4B0YfRRw0kNPA8gSEu135afenXmwaZEW1Tvz
         4Twr8YRkSbgpUrOMt0Pv1qjUBa09Yyo49m/Cxdhxyv25dU3YymyvFEfg9homUZK+ODEN
         JM0jQ0VEYwV6sgI4aqSDtr9Q4ethf3dx13BIwFfwxtgzwdPDZukbUcmyR8M2WdrXGJEo
         3iIC0PEXXOSjWAqL3CRhk9RPTw866fVkIjOdD6T0Q78zkN15+/3sQ6d8zyv21LsH7QTD
         7P8TzC4gDmMReiZdNeoP+4qhtck5F5lQ3rBjtst44XheSGhSNLgsGuxPGvYtHhaN5+AP
         P2kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662588; x=1797267388;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+3jX3dSoIctd9KqTYkDDHmCXYIFyb8SGsKhkQBgn/o0=;
        b=vNBEd81xzxyL6U0asghSXSNxA+GDLiXRRy428PC2OMvOCn3t5PgHB1vCnb4ZUNuHHC
         jUGpMkgqMAenxIEyqwAs0TSB2JNKNtUyXssJLKc2fFSrsHX2sm+FN+n3IW0E6ghlQBXN
         9GHb9b+C1cYiYJD+Pq4/OArzn2SpwdM85jMbnbPiPh88Ai7YhXDnclK2RqD0qKWg/SXI
         mck+m50tF+y9LpWVfj4sMZvNIL3wLNoTm4yPaLbsjjxr7+vDNva83LGzdW5IgdLOPAdd
         wJ9VIaLduVP+JoKwhuxpZKRHvuTCt799Dj3U4jTnxh+m0xCuD2ggkytFKZ9o1hrDolwE
         Ntlw==
X-Forwarded-Encrypted: i=1; AL+hErE2i/Bj3MsNviCsTwDu2xgIJ3ZOWTPxf+eMwxmDsQbq8bFIfcJvxRiXKl0sPGb/QgEVCqAMMVnfTlZ2p/C9gw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+czd9nwbWH3VOp+FOXoA2F/sW/RW3QmZzJAf9TptcligZvBlNC
	+CXgwzQTRcWytWr81vV2TN8zggMRV9jGf/qdf0STfh9n2sAjKtIgeUDB
X-Gm-Gg: AZFdTZdHTFS8AmPw1vIYon+vYK4n0D9BHrE0SfnS33NRaxONaoXFwKMPrbKxt1V2uwl
	0MghS4J9S5ti0MCrxYm+w3BTCz2X8+DZy5mgPsV8c2EJdF1yiaooym3oyHk+i4SmaU/skiE3EbM
	YNNB9rqWrTUF9wJ6aI9f05r9jQj53rsCY5vmtBee8kl6pvNNltBOC+4XGv58wRWEOcc7H/d4F+8
	W8oJFs2FD8JU2tHa0SO1m+f1j4wN6a/7s0MOdQqIv8fwnRh/OFruO332lziyxDoMnHF7+J/vkTu
	jwKvGOhJs75lz7xoIab/a27pW/6LJ41EHM1smsBOx86r/6+g/Rmh6HWp2l05C2Ic1DOWOoNqrbT
	f+dgmjD6BR/SpSJ/ObHTYYtjbAKs0GyFjg5IuOpFNefuCPmvlkGf9KFX7CqRd4iISMYYzqILXM3
	AhFPogk+SQy+2JDaSdV/mmHDl2FRkC04lEEJxqa32p9eu8i81lyCRPOzQ6K3tNo1iT4lJs1OqHh
	JA5V+9R+is4s2ulmTwhBEue7Y4PyTVDQPzLDliqdlSZyZOVsWpIjkrbmEoZxoPmrMhreTmFFi4L
	Jb7EVToVnYrbo64F5UXEf+81s/NvKMDyItg/a8+GX8G1Gs6LuRAVVUUfC7O2J4JRV7coIFFU
X-Received: by 2002:a05:600c:670d:b0:4a2:5ca:767f with SMTP id 5b1f17b1804b1-4bbeb6ef3a8mr222911545e9.4.1796662588220;
        Mon, 07 Dec 2026 08:56:28 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:27 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:56 +0300
Subject: [PATCH 08/19] clk: mediatek: Add MT6895 pericfg_ao clock support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-8-50b3bea13c96@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_085634_979170_8839CF9F 
X-CRM114-Status: GOOD (  17.15  )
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

Add the driver for the MT6895 pericfg_ao clock gates. Unlike the
pericfg_ao of other recent MediaTek SoCs, each gate group has no
separate set and clear registers: a single register gates the clocks
whose bits are set.

The vendor driver parents the gates of the second USB port to the muxes
of the first one, usb_sel and ssusb_xhci_sel. Parent them to usb_1p_sel
and ssusb_xhci_1p_sel instead: the second port does not release its sys
clock domain from reset while usb_1p_sel is gated, nor its xhci clock
domain while ssusb_xhci_1p_sel is gated, whatever the state of usb_sel
and ssusb_xhci_sel.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Makefile             |   2 +-
 drivers/clk/mediatek/clk-mt6895-peri_ao.c | 107 ++++++++++++++++++++++++++++++
 2 files changed, 108 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 9a280915976f..06db20ffaac2 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -35,7 +35,7 @@ obj-$(CONFIG_COMMON_CLK_MT6797_MMSYS) += clk-mt6797-mm.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VDECSYS) += clk-mt6797-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
 obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o \
-				   clk-mt6895-infra_ao.o
+				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-peri_ao.c b/drivers/clk/mediatek/clk-mt6895-peri_ao.c
new file mode 100644
index 000000000000..4b0e86e118f1
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-peri_ao.c
@@ -0,0 +1,107 @@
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
+static const struct mtk_gate_regs perao0_cg_regs = {
+	.set_ofs = 0x3c,
+	.clr_ofs = 0x3c,
+	.sta_ofs = 0x3c,
+};
+
+static const struct mtk_gate_regs perao1_cg_regs = {
+	.set_ofs = 0x40,
+	.clr_ofs = 0x40,
+	.sta_ofs = 0x40,
+};
+
+#define GATE_PERAO0(_id, _name, _parent, _shift)			\
+	GATE_MTK(_id, _name, _parent, &perao0_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_no_setclr)
+
+#define GATE_PERAO1(_id, _name, _parent, _shift)			\
+	GATE_MTK(_id, _name, _parent, &perao1_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_no_setclr)
+
+static const struct mtk_gate perao_clks[] = {
+	/* PERAO0 */
+	GATE_PERAO0(CLK_PERI_AO_UART0, "peri_ao_uart0", "uart_sel", 0),
+	GATE_PERAO0(CLK_PERI_AO_UART1, "peri_ao_uart1", "uart_sel", 1),
+	GATE_PERAO0(CLK_PERI_AO_UART2, "peri_ao_uart2", "uart_sel", 2),
+	GATE_PERAO0(CLK_PERI_AO_PWM_HCLK, "peri_ao_pwm_hclk",
+		    "peri_axi_sel", 8),
+	GATE_PERAO0(CLK_PERI_AO_PWM_BCLK, "peri_ao_pwm_bclk", "pwm_sel", 9),
+	GATE_PERAO0(CLK_PERI_AO_PWM_FBCLK1, "peri_ao_pwm_fbclk1",
+		    "pwm_sel", 10),
+	GATE_PERAO0(CLK_PERI_AO_PWM_FBCLK2, "peri_ao_pwm_fbclk2",
+		    "pwm_sel", 11),
+	GATE_PERAO0(CLK_PERI_AO_PWM_FBCLK3, "peri_ao_pwm_fbclk3",
+		    "pwm_sel", 12),
+	GATE_PERAO0(CLK_PERI_AO_PWM_FBCLK4, "peri_ao_pwm_fbclk4",
+		    "pwm_sel", 13),
+	GATE_PERAO0(CLK_PERI_AO_BTIF, "peri_ao_btif", "peri_axi_sel", 14),
+	GATE_PERAO0(CLK_PERI_AO_DISP, "peri_ao_disp", "disp_pwm_sel", 15),
+	GATE_PERAO0(CLK_PERI_AO_DISP_H, "peri_ao_disp_h", "disp_pwm_sel", 16),
+	GATE_PERAO0(CLK_PERI_AO_SPI0_BCLK, "peri_ao_spi0_bclk", "spi_sel", 17),
+	GATE_PERAO0(CLK_PERI_AO_SPI1_BCLK, "peri_ao_spi1_bclk", "spi_sel", 18),
+	GATE_PERAO0(CLK_PERI_AO_SPI2_BCLK, "peri_ao_spi2_bclk", "spi_sel", 19),
+	GATE_PERAO0(CLK_PERI_AO_SPI3_BCLK, "peri_ao_spi3_bclk", "spi_sel", 20),
+	GATE_PERAO0(CLK_PERI_AO_SPI4_BCLK, "peri_ao_spi4_bclk", "spi_sel", 21),
+	GATE_PERAO0(CLK_PERI_AO_SPI5_BCLK, "peri_ao_spi5_bclk", "spi_sel", 22),
+	GATE_PERAO0(CLK_PERI_AO_SPI6_BCLK, "peri_ao_spi6_bclk", "spi_sel", 23),
+	GATE_PERAO0(CLK_PERI_AO_SPI7_BCLK, "peri_ao_spi7_bclk", "spi_sel", 24),
+	/* PERAO1 */
+	GATE_PERAO1(CLK_PERI_AO_DMA_BCLK, "peri_ao_dma_bclk",
+		    "peri_axi_sel", 5),
+	GATE_PERAO1(CLK_PERI_AO_USB_FRMC, "peri_ao_usb_frmc",
+		    "univpll_192m_d4", 8),
+	GATE_PERAO1(CLK_PERI_AO_USB_SYS, "peri_ao_usb_sys", "usb_sel", 10),
+	GATE_PERAO1(CLK_PERI_AO_USB_XHCI, "peri_ao_usb_xhci",
+		    "ssusb_xhci_sel", 11),
+	GATE_PERAO1(CLK_PERI_AO_USB1P_FRMC, "peri_ao_usb1p_frmc",
+		    "univpll_192m_d4", 15),
+	GATE_PERAO1(CLK_PERI_AO_USB1P_SYS, "peri_ao_usb1p_sys",
+		    "usb_1p_sel", 17),
+	GATE_PERAO1(CLK_PERI_AO_USB1P_XHCI, "peri_ao_usb1p_xhci",
+		    "ssusb_xhci_1p_sel", 18),
+	GATE_PERAO1(CLK_PERI_AO_MSDC1, "peri_ao_msdc1", "msdc30_1_sel", 21),
+	GATE_PERAO1(CLK_PERI_AO_MSDC1_HCLK, "peri_ao_msdc1_hclk",
+		    "peri_axi_sel", 22),
+	GATE_PERAO1(CLK_PERI_AO_MSDC2, "peri_ao_msdc2", "msdc30_2_sel", 23),
+	GATE_PERAO1(CLK_PERI_AO_MSDC2_HCLK, "peri_ao_msdc2_hclk",
+		    "peri_axi_sel", 24),
+};
+
+static const struct mtk_clk_desc perao_desc = {
+	.clks = perao_clks,
+	.num_clks = ARRAY_SIZE(perao_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_peri_ao[] = {
+	{ .compatible = "mediatek,mt6895-pericfg-ao", .data = &perao_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_peri_ao);
+
+static struct platform_driver clk_mt6895_peri_ao_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-peri_ao",
+		.of_match_table = of_match_clk_mt6895_peri_ao,
+	},
+};
+module_platform_driver(clk_mt6895_peri_ao_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 peripheral clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


