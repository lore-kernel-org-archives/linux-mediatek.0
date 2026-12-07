Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FD4606A31D
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p+5Jt4nV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=F4kvPO1U;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tii51bTp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IioeBhNxBTiqcicfPmY4GuQBUayT3cPDGNA3LiltnBI=; b=p+5Jt4nV7Cuiiv
	Y8apxXQbTcR2r2aYxkOIS478sz4277lvhcJEZMmWj5nRY9nuqPiEBAAXSzms+ggBLahr4IxArynUJ
	SaOlf3stIDeBeL8ehVMtEdvCCxUHKoxDcO+nuB+DVyk94Vq2rZCDx3JsMuOT7eHB7js+f+pbvsELM
	nTIusCsXaI+6nFLhwVh4X9NOOyJAfe5a8QgAhvDQshFvUhm0CUZKFteWl6aBYYlovhvWIbeO36/S1
	d/0OP9xEPczuX7TN9mfeoOfpJFllU/7Xhawvsa7msUKgDOeZzquHVV6TWlKyPq2F35BPuosBC/koK
	2rCj9D4WswWoNgXEHRZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1i-00000006a7g-3Wmn;
	Mon, 07 Dec 2026 16:57:22 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1W-00000006ZsT-446k
	for linux-mediatek@bombadil.infradead.org;
	Mon, 07 Dec 2026 16:57:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=IioeBhNxBTiqcicfPmY4GuQBUayT3cPDGNA3LiltnBI=; b=F4kvPO1UUrvrW1+c5JA8BsAq7T
	S134m9tTXmfF7G1mcqo1JkOSu4iT8Y0HPlqlg6s39fcsi+ZlDh35fdYAALvMsf7b3Skf+uQBWAKp3
	BfGhydd77P2kbgEATbfeeDJt2Ql7x6e4NjBQFJaY95FgeGkV4FY1OPsX0deBndm5ZF7dbAhrdo28L
	KSS3MWU4+XJUBtkAMKS0nHWMnF6euvBFStPdXC4CpYPNyuyV4NtUhXsK/t51vc1O2PnM2NJgNBSt9
	q/PQiRH1MOt5db8E38t4EDegpXvPk4I5DwyG1RpxUYV4qEx1TvCOdsxmt1QTMVRTq/R+txL/+W5gz
	TXDqVSCw==;
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1T-0000000GdkY-1zZY
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 16:57:09 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4b467581b98so28285185e9.0
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 08:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662624; x=1797267424; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IioeBhNxBTiqcicfPmY4GuQBUayT3cPDGNA3LiltnBI=;
        b=Tii51bTpT4NSLMm+NdyFN3jWn8M2V+UUA57AEzeH1W8uNnMq4voIHwe6x4jVCK+HmO
         uNhs95Nah1Q/M/ppqtDi9125Y8SuDBjfKkkhFPskLo/Mf8LWLSCTjopuLZ5U8Y7IpAiN
         uD5ziXPlYFacQQGMLq2qyI6Lm4YnS83OeuVmJmd7rCvvKIXGTfNfDJrtO5pCTYV19Pmx
         wT/GbEEAZq5hbooV64NjMfliRcJVbg9v4dyJt+9mFMBXDJB0hP7TmCuwzIJew6paLsOy
         8W/gk84OcJ06h9Sfm/gosn5N2eded+mD99kFd4ya66tZbhexAEeBeoYOaKb9GQbXIVyQ
         8YTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662624; x=1797267424;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IioeBhNxBTiqcicfPmY4GuQBUayT3cPDGNA3LiltnBI=;
        b=mDIW1krqcow3KIkAKy39nuHo9rCx+mX4feBuJQsKnulv6SrJOFnZEhIQT4LZhR/TYq
         LMM5h7vR1GDx+1tPMY4MgRihhpuRXFIoZBIw6AHbBDwVrRS1v5tkxnH2uK8iuPbTNabi
         qKJnL2R6teE7fd2kvqUkqKpW8h6e0CsipSZ4Apw2GgBymbfuuRwO/DTVnUX61cxef9Z/
         ZqR7jia4rNT1JgkqrAVwGQQxGMuJK65TL0DC0pWEHPFW5COxk7m5GcYoFs+QWCPKUCtK
         Aq1Z989mE6DfPHtkilBmX52cSOskLCKjbmTmBxdUvA/UCn/uF/no5IxYVNiezFxayhiK
         GWPg==
X-Forwarded-Encrypted: i=1; AL+hErHGMKM6J3BDpYKum1ExVRIf+gb1mD/aAWH4MLn1v3nMQ6EJuwkeZmY7uB6M2TsZVl237Q7XFjsuy7zuryK4SA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8ysZwHpA6R+8UPRy/PCaJzJ/h5fXPogqdlDMgE7Y5zJ9At9jXU
	D3jigMJdwhPDPJF19bypWvNXUk/sTijf7SiLZLM/ucQsx074XhoUTlHw
X-Gm-Gg: AZFdTZdMdeEoQLrKvTevQ0XI69IloVrtQhiQ61Z+IqtFpJTgeB20NEI8BmnFrbYd8Qh
	28gvb4tIiYfjEWrxPkJdY8kfI9rUXmO3+W6E3Bw5EsXqjD1SMvVCCt8EPs3aRSwv9yVdR01CQfb
	bjE/oDAuAwAg0PueCCO3jgSEU0FySCHxKLfhlNhpDOlNquSy/dX9borRD38ObgkVaFi3BIH1lMf
	aTjwf5y3fLG+4wN0+Nuwe5Qs74Cr5lvEF/xpsKVWp98YVCSkn/SPjZeRlLwhBf+ID0qpspaUbae
	A1sPvymgYcAZYc2tImc9VMb1W5Nnn6dPtU3Sqd2Rzk+x66nMQQubcHp0zI9B/iRw+8gg9an3k1E
	52kdXS86Zoyc9buoq8VBCyT908BHuwxH7qERT+sFoviXreXaCeoJzKcOxXJqeizn6PvFxFrlXoF
	946Ciq5BqwBq5HfcMj7G7WXr+mfjoCaZa1OOdP5eYLe12rMyczkCmsaa0ZsGWlgG1o/h3e2t3+8
	cTEa9y2RimUXNG2ibyTLIbI/QEwnAIRCBtnTCcujKNypInrmRLMnuzNzWd5EBtUDJvrPBPWcekH
	71Lb59pbzjAh8CSZMHid+uCiYu1Qx44+dBqnn5iBIW5kyK9nVy87z+nGNwZQL64UDEaNxHd6oA=
	=
X-Received: by 2002:a05:600c:a318:b0:4bc:696:ee68 with SMTP id 5b1f17b1804b1-4bc0696ef22mr4786125e9.7.1796662624173;
        Mon, 07 Dec 2026 08:57:04 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:57:03 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:56:05 +0300
Subject: [PATCH 17/19] clk: mediatek: Add MT6895 ccusys clock support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-17-50b3bea13c96@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_165707_690468_CD26FAFB 
X-CRM114-Status: GOOD (  18.62  )
X-Spam-Score: 0.1 (/)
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

Add support for the clock gates of the MT6895 camera control unit
(CCU). The block is in the CAM_MAIN power domain, and SCPSYS needs its
larb gate as a subsys clock to switch that domain, as the vendor driver
does, so the controller can not depend on it and does not use runtime
PM.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig          |  7 +++++
 drivers/clk/mediatek/Makefile         |  1 +
 drivers/clk/mediatek/clk-mt6895-ccu.c | 59 +++++++++++++++++++++++++++++++++++
 3 files changed, 67 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index 86a9b5d6253d..3cc889706693 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -390,6 +390,13 @@ config COMMON_CLK_MT6895_CAMSYS
 	help
 	  This driver supports MediaTek MT6895 camsys clocks.
 
+config COMMON_CLK_MT6895_CCUSYS
+	tristate "Clock driver for MediaTek MT6895 ccusys"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 ccusys clocks.
+
 config COMMON_CLK_MT6895_IMP_IIC_WRAP
 	tristate "Clock driver for MediaTek MT6895 imp_iic_wrap"
 	depends on COMMON_CLK_MT6895
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 1acc505fe9ff..f30346fb5a39 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -38,6 +38,7 @@ obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o
 				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o \
 				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_CAMSYS) += clk-mt6895-cam.o
+obj-$(CONFIG_COMMON_CLK_MT6895_CCUSYS) += clk-mt6895-ccu.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMGSYS) += clk-mt6895-img.o
 obj-$(CONFIG_COMMON_CLK_MT6895_MDPSYS) += clk-mt6895-mdpsys.o
diff --git a/drivers/clk/mediatek/clk-mt6895-ccu.c b/drivers/clk/mediatek/clk-mt6895-ccu.c
new file mode 100644
index 000000000000..21c83c7afb79
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-ccu.c
@@ -0,0 +1,59 @@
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
+static const struct mtk_gate_regs ccu_cg_regs = {
+	.set_ofs = 0x4,
+	.clr_ofs = 0x8,
+	.sta_ofs = 0x0,
+};
+
+#define GATE_CCU(_id, _name, _parent, _shift)				\
+	GATE_MTK_FLAGS(_id, _name, _parent, &ccu_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate ccu_clks[] = {
+	GATE_CCU(CLK_CCU_LARB19, "ccu_larb19", "ccusys_sel", 0),
+	GATE_CCU(CLK_CCU_AHB, "ccu_ahb", "ccusys_sel", 1),
+	GATE_CCU(CLK_CCUSYS_CCU0, "ccusys_ccu0", "ccusys_sel", 2),
+	GATE_CCU(CLK_CCUSYS_CCU1, "ccusys_ccu1", "ccusys_sel", 3),
+};
+
+/*
+ * SCPSYS needs the ccu larb gate to switch the CAM_MAIN domain, so this
+ * controller must not depend on that domain.
+ */
+static const struct mtk_clk_desc ccu_desc = {
+	.clks = ccu_clks,
+	.num_clks = ARRAY_SIZE(ccu_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_ccu[] = {
+	{ .compatible = "mediatek,mt6895-ccusys", .data = &ccu_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_ccu);
+
+static struct platform_driver clk_mt6895_ccu_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-ccu",
+		.of_match_table = of_match_clk_mt6895_ccu,
+	},
+};
+module_platform_driver(clk_mt6895_ccu_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 ccusys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


