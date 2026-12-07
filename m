Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E368606A31D
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fkg4H8j3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pGfcFPCF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9XJl8Cl6y4PS+i++kGWksD9DnpvYsy3Q+gTm6D2bMMc=; b=Fkg4H8j3doiZ3J
	xTE4qYh4ooEnN8T+0nDt+rPa7Pm+ijjY7WD8tSJ9EbcsgumPvckSHXHg0T021udUbn4l25xt4KQlT
	PyWYZhjqlhdPcvoaoM7xm7zglaOYjmqNyit1PJdQ1KtVW5nLW0+NSoVeEFFBOV/Vs1oo7CzABIo6b
	2HIe356orw8Dafz7VvOH+KEeIkvJVp7pKeR9N6DmL9lWtXekeRJZGg7/TnFfpr0iO+8OUS4jS9/FL
	Nr6tAaoF3NJ65qfa3DazVrbfqh5XILgtCtONiRdxBCLiZ8IIFbnWrWHuYmrLdgO67b4VZCD4WPiyQ
	YcUtyMwS4oK2aRUkiiXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1o-00000006aDr-0e1Q;
	Mon, 07 Dec 2026 16:57:30 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1G-00000006Zcg-1jFN
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 16:57:10 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-48e3b22e971so1758850f8f.0
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 08:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662613; x=1797267413; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9XJl8Cl6y4PS+i++kGWksD9DnpvYsy3Q+gTm6D2bMMc=;
        b=pGfcFPCF1ZsuR05hn1dV+Fwi9yZIrsZMXi7OhOkp+xJA65HhUOrAA0MIDEtQN32CMq
         loORfTMRgKHdqGfAsCaxoejQgEpX4xRGgyhPVmtccB+XGoMT3TEYq63rEnF/9o6w8epZ
         QOOVHKaa8VNSEBHzSasjxdi6NtQ6x9DTKEAUmfcJuWVV513DDWzY6TQJItNtTP3hQjdo
         ViYS715to9vJmjUbyax0uzEk+tzcbjKl2F/7mle6o98le88pwdsQUDT3ZLaWoEaeZ+1B
         lKxZKJpX6rk3Bm6+4lHTANMtnPLQ/472NUuyHzvGKPYRIGTCBcifchitZHbaq+rJRaA8
         /stQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662613; x=1797267413;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9XJl8Cl6y4PS+i++kGWksD9DnpvYsy3Q+gTm6D2bMMc=;
        b=Y5250/L4V/a430gs2FswqLkrDOSjTMHBkDcG50AL6JqtXyqpwrvKxijCJVh96OwbOI
         2M2qypI6pvwCXnF1wypSzA5Q7cH5b8s0vL4D3QxXlwXu7dvbr4eOBd663pvp/GNHeHqG
         9K80NqtkternwrIDVFlhFtUWMurHYPyp6XjHcRXotpYiGxkYQr85CnIdtOwAVHWVxBZ+
         UR4h5NK6BEcPrMql4SXJ84NIpOfFa9Uyb5kogAQvoJG0xObVnYC/yoJwEjOOpLq5ty0E
         e4PBthkIGLvCj6IeBC02mrGotL8nxVNfoAKQ4MlKBFfHe+WYCMwIhbr29CMItM638lWc
         snDw==
X-Forwarded-Encrypted: i=1; AL+hErH+9PE9rYwR1QhtH4ABK1LwowHzP84b5QKfOJFj/jerbATY7jLNOs2xZ8fTXGIq1oOhCc/tfAmUy9XTu8CtVQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHt/PhgzSEV+CC1+4UxOMYGBka4orSfZYZLU4NmAonOzkrHHr8J
	z7YHBdC+g2qcK/csIkWMFgfPJcYPcCcXcta1FynJY7FtkvfC7I/cF/M7
X-Gm-Gg: AZFdTZeWkSE1t4Q4Jqras209cyxJpWztoMuP17WTgTQHZ6Eqsb7nlVzlhNYWNQ0y60f
	T8vB8SuWQG3C1IDQnmTAKHhf7iesLITAklp1CRE+R7FT0HivU46l2zvqTQZRGAxQqnA/HBTFRug
	UaQzGPjuNxGUjQ6UZwKPYlgbiOUqD9sHWsFQDJ/eSquqWGrWAzDuyej9Dp9YNmuyytnJFaU6XbF
	MSKZuwTS945uV4yQ748g28ob6bvBuIwBqCxMAWkW5HHsQ6q5VmdT/I3y4JZwfXFleGJzAJMJ1Fx
	EAF3T8ugM3pFaPQjol3Y0DIcf1+8uT4oYCcMgmZCfraivFzuRH8Eb/SUvhX5nDFtHu5nhu8pwrG
	XJiRDjAA0rIh+G2CZJzde91Ei9/rYN3gkglcYKM+IUbWfkBMXmxcW2H8mXvg5ApcMoW+RNC+S84
	vAU5oCdAtWQWFnQs4qt32Hh7u3DpgXfpHYvP3cDYY65hWoMk/Qi8XVumEGCoVWfLuW76uDsMZ0o
	qJzsK818mgUOhJLFBTxdbIE+CDxkn/XUFIIZGd/v51XU/HeTxoQbFJiuqMwN1TCbEZYf9P9c/Q3
	qSuk2zTJVG26eJbh95nTFsIP63wTvJ/ltBjdxebVGmwftYPsDeeBODOCwZUYBkVMI00dyQQmrtz
	R2GFhlIIdFZTUkYD6Cg==
X-Received: by 2002:a05:6000:24c3:b0:492:3176:3d6f with SMTP id ffacd0b85a97d-4d1ead4fb98mr22186295f8f.47.1796662612578;
        Mon, 07 Dec 2026 08:56:52 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:52 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:02 +0300
Subject: [PATCH 14/19] clk: mediatek: Add MT6895 mdpsys clock support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-14-50b3bea13c96@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_085657_142351_C0E7A12F 
X-CRM114-Status: GOOD (  16.84  )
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

Add support for the clock gates of the two MT6895 MDP blocks, mdpsys0
and mdpsys1.

The SMI gate of each block is needed by SCPSYS to power the MDP domain
off, as the SMI larb acknowledges the bus protection, and SCPSYS gets
it as a subsys clock at probe. As for mmsys, the controllers therefore
do not use runtime PM, and the gates are marked CLK_OPS_PARENT_ENABLE.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig             |   7 ++
 drivers/clk/mediatek/Makefile            |   1 +
 drivers/clk/mediatek/clk-mt6895-mdpsys.c | 122 +++++++++++++++++++++++++++++++
 3 files changed, 130 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index f02a2c9a91e5..5b299dacd7d1 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -390,6 +390,13 @@ config COMMON_CLK_MT6895_IMP_IIC_WRAP
 	help
 	  This driver supports MediaTek MT6895 I2C clocks.
 
+config COMMON_CLK_MT6895_MDPSYS
+	tristate "Clock driver for MediaTek MT6895 mdpsys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 mdpsys clocks.
+
 config COMMON_CLK_MT6895_MFGCFG
 	tristate "Clock driver for MediaTek MT6895 mfgcfg"
 	depends on COMMON_CLK_MT6895
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 002989d7ee0a..3446246c874c 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -38,6 +38,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
 				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o \
 				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
+obj-$(CONFIG_COMMON_CLK_MT6895_MDPSYS) += clk-mt6895-mdpsys.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MFGCFG) += clk-mt6895-mfg.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MMSYS) += clk-mt6895-mminfra.o clk-mt6895-mmsys.o
 obj-$(CONFIG_COMMON_CLK_MT6895_UFSSYS) += clk-mt6895-ufs.o
diff --git a/drivers/clk/mediatek/clk-mt6895-mdpsys.c b/drivers/clk/mediatek/clk-mt6895-mdpsys.c
new file mode 100644
index 000000000000..55cf345a3e19
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-mdpsys.c
@@ -0,0 +1,122 @@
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
+static const struct mtk_gate_regs mdp_cg_regs = {
+	.set_ofs = 0x104,
+	.clr_ofs = 0x108,
+	.sta_ofs = 0x100,
+};
+
+#define GATE_MDP(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &mdp_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate mdp0_clks[] = {
+	GATE_MDP(CLK_MDP_MUTEX0, "mdp_mutex0", "mdp0_sel", 0),
+	GATE_MDP(CLK_MDP_APB_BUS, "mdp_apb_bus", "mdp0_sel", 1),
+	GATE_MDP(CLK_MDP_SMI0, "mdp_smi0", "mdp0_sel", 2),
+	GATE_MDP(CLK_MDP_RDMA0, "mdp_rdma0", "mdp0_sel", 3),
+	GATE_MDP(CLK_MDP_FG0, "mdp_fg0", "mdp0_sel", 4),
+	GATE_MDP(CLK_MDP_HDR0, "mdp_hdr0", "mdp0_sel", 5),
+	GATE_MDP(CLK_MDP_AAL0, "mdp_aal0", "mdp0_sel", 6),
+	GATE_MDP(CLK_MDP_RSZ0, "mdp_rsz0", "mdp0_sel", 7),
+	GATE_MDP(CLK_MDP_TDSHP0, "mdp_tdshp0", "mdp0_sel", 8),
+	GATE_MDP(CLK_MDP_COLOR0, "mdp_color0", "mdp0_sel", 9),
+	GATE_MDP(CLK_MDP_WROT0, "mdp_wrot0", "mdp0_sel", 10),
+	GATE_MDP(CLK_MDP_FAKE_ENG0, "mdp_fake_eng0", "mdp0_sel", 11),
+	GATE_MDP(CLK_MDP_DLI_ASYNC0, "mdp_dli_async0", "mdp0_sel", 12),
+	GATE_MDP(CLK_MDP_DLI_ASYNC1, "mdp_dli_async1", "mdp0_sel", 13),
+	GATE_MDP(CLK_MDP_RDMA1, "mdp_rdma1", "mdp0_sel", 15),
+	GATE_MDP(CLK_MDP_FG1, "mdp_fg1", "mdp0_sel", 16),
+	GATE_MDP(CLK_MDP_HDR1, "mdp_hdr1", "mdp0_sel", 17),
+	GATE_MDP(CLK_MDP_AAL1, "mdp_aal1", "mdp0_sel", 18),
+	GATE_MDP(CLK_MDP_RSZ1, "mdp_rsz1", "mdp0_sel", 19),
+	GATE_MDP(CLK_MDP_TDSHP1, "mdp_tdshp1", "mdp0_sel", 20),
+	GATE_MDP(CLK_MDP_COLOR1, "mdp_color1", "mdp0_sel", 21),
+	GATE_MDP(CLK_MDP_WROT1, "mdp_wrot1", "mdp0_sel", 22),
+	GATE_MDP(CLK_MDP_RSZ2, "mdp_rsz2", "mdp0_sel", 24),
+	GATE_MDP(CLK_MDP_WROT2, "mdp_wrot2", "mdp0_sel", 25),
+	GATE_MDP(CLK_MDP_DLO_ASYNC0, "mdp_dlo_async0", "mdp0_sel", 26),
+	GATE_MDP(CLK_MDP_RSZ3, "mdp_rsz3", "mdp0_sel", 28),
+	GATE_MDP(CLK_MDP_WROT3, "mdp_wrot3", "mdp0_sel", 29),
+	GATE_MDP(CLK_MDP_DLO_ASYNC1, "mdp_dlo_async1", "mdp0_sel", 30),
+	GATE_MDP(CLK_MDP_HRE_TOP_MDPSYS, "mdp_hre_mdpsys", "mdp0_sel", 31),
+};
+
+static const struct mtk_gate mdp1_clks[] = {
+	GATE_MDP(CLK_MDP1_MDP_MUTEX0, "mdp1_mdp_mutex0", "mdp1_sel", 0),
+	GATE_MDP(CLK_MDP1_APB_BUS, "mdp1_apb_bus", "mdp1_sel", 1),
+	GATE_MDP(CLK_MDP1_SMI0, "mdp1_smi0", "mdp1_sel", 2),
+	GATE_MDP(CLK_MDP1_MDP_RDMA0, "mdp1_mdp_rdma0", "mdp1_sel", 3),
+	GATE_MDP(CLK_MDP1_MDP_FG0, "mdp1_mdp_fg0", "mdp1_sel", 4),
+	GATE_MDP(CLK_MDP1_MDP_HDR0, "mdp1_mdp_hdr0", "mdp1_sel", 5),
+	GATE_MDP(CLK_MDP1_MDP_AAL0, "mdp1_mdp_aal0", "mdp1_sel", 6),
+	GATE_MDP(CLK_MDP1_MDP_RSZ0, "mdp1_mdp_rsz0", "mdp1_sel", 7),
+	GATE_MDP(CLK_MDP1_MDP_TDSHP0, "mdp1_mdp_tdshp0", "mdp1_sel", 8),
+	GATE_MDP(CLK_MDP1_MDP_COLOR0, "mdp1_mdp_color0", "mdp1_sel", 9),
+	GATE_MDP(CLK_MDP1_MDP_WROT0, "mdp1_mdp_wrot0", "mdp1_sel", 10),
+	GATE_MDP(CLK_MDP1_MDP_FAKE_ENG0, "mdp1_mdp_fake_eng0", "mdp1_sel", 11),
+	GATE_MDP(CLK_MDP1_MDP_DLI_ASYNC0, "mdp1_mdp_dli_async0",
+		 "mdp1_sel", 12),
+	GATE_MDP(CLK_MDP1_MDP_DLI_ASYNC1, "mdp1_mdp_dli_async1",
+		 "mdp1_sel", 13),
+	GATE_MDP(CLK_MDP1_MDP_RDMA1, "mdp1_mdp_rdma1", "mdp1_sel", 15),
+	GATE_MDP(CLK_MDP1_MDP_FG1, "mdp1_mdp_fg1", "mdp1_sel", 16),
+	GATE_MDP(CLK_MDP1_MDP_HDR1, "mdp1_mdp_hdr1", "mdp1_sel", 17),
+	GATE_MDP(CLK_MDP1_MDP_AAL1, "mdp1_mdp_aal1", "mdp1_sel", 18),
+	GATE_MDP(CLK_MDP1_MDP_RSZ1, "mdp1_mdp_rsz1", "mdp1_sel", 19),
+	GATE_MDP(CLK_MDP1_MDP_TDSHP1, "mdp1_mdp_tdshp1", "mdp1_sel", 20),
+	GATE_MDP(CLK_MDP1_MDP_COLOR1, "mdp1_mdp_color1", "mdp1_sel", 21),
+	GATE_MDP(CLK_MDP1_MDP_WROT1, "mdp1_mdp_wrot1", "mdp1_sel", 22),
+	GATE_MDP(CLK_MDP1_MDP_RSZ2, "mdp1_mdp_rsz2", "mdp1_sel", 24),
+	GATE_MDP(CLK_MDP1_MDP_WROT2, "mdp1_mdp_wrot2", "mdp1_sel", 25),
+	GATE_MDP(CLK_MDP1_MDP_DLO_ASYNC0, "mdp1_mdp_dlo_async0",
+		 "mdp1_sel", 26),
+	GATE_MDP(CLK_MDP1_MDP_RSZ3, "mdp1_mdp_rsz3", "mdp1_sel", 28),
+	GATE_MDP(CLK_MDP1_MDP_WROT3, "mdp1_mdp_wrot3", "mdp1_sel", 29),
+	GATE_MDP(CLK_MDP1_MDP_DLO_ASYNC1, "mdp1_mdp_dlo_async1",
+		 "mdp1_sel", 30),
+	GATE_MDP(CLK_MDP1_HRE_TOP_MDPSYS, "mdp1_hre_mdpsys", "mdp1_sel", 31),
+};
+
+static const struct mtk_clk_desc mdp0_desc = {
+	.clks = mdp0_clks,
+	.num_clks = ARRAY_SIZE(mdp0_clks),
+};
+
+static const struct mtk_clk_desc mdp1_desc = {
+	.clks = mdp1_clks,
+	.num_clks = ARRAY_SIZE(mdp1_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_mdpsys[] = {
+	{ .compatible = "mediatek,mt6895-mdpsys0", .data = &mdp0_desc },
+	{ .compatible = "mediatek,mt6895-mdpsys1", .data = &mdp1_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_mdpsys);
+
+static struct platform_driver clk_mt6895_mdpsys_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-mdpsys",
+		.of_match_table = of_match_clk_mt6895_mdpsys,
+	},
+};
+module_platform_driver(clk_mt6895_mdpsys_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 mdpsys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


