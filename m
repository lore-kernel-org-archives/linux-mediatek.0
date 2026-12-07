Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E414606A339
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sKvfPRE4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZa+HbEJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UzKTqxKwJIYlABgASOKG/deYRRp044TJlANnhJUGrzY=; b=sKvfPRE4SnKH7h
	NwWsCpKNgrBwpR8N5Ih8IcgHO8dKmVzGXb27G0uAfLs5NKlQc0o4yzikz2wOf7rBzhLdYAh69bN1d
	JSVnVdI5dy0r5Hy424AlLKPSEbLlKhjlg72O41El1D8B+7TE4CKB2AzO+ImDP8II1Bj+IwLFbKue4
	z9bXb2DSIcNgHdAfTMKCDp0T0KU92kql3Oc7h41FAPWWj7ifwywLPi2lt/0eHzRPO0/PJDMNkN1GO
	DrdZli/6Sfw87QWZcHfq5DX3SPCKG0E+O9ZlzL5PXL28YUXN3FPUum+HXvLKY3wjui8HsRlCvHcle
	3a+tuoBoOOfwWhbQV5ng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac16-00000006ZSu-2w4p;
	Mon, 07 Dec 2026 16:56:44 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0w-00000006ZCs-3NeY
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 16:56:40 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4c84abcb549so2999197f8f.1
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 08:56:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662592; x=1797267392; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UzKTqxKwJIYlABgASOKG/deYRRp044TJlANnhJUGrzY=;
        b=sZa+HbEJTaptGSVw10oKOJ9ooM5W0IS061msiO2WH9gQCfIPZYJJd2l6gyX+UaeOMo
         TesMCKLZO4CziepTxcdcGdDZ6ZLk+D2K92AQVmv8CZSPw+Ijd9KM9xeBIj+BPJeFwNQ+
         d4ZB5AbdxCCdfW3WWuvEfpBKwtYnP+CmwVG84vingmiswfKc+lsjxr4pPDcLQP6JFKIj
         9P/dj/Y72XCyNh5Zz7AjWCSJvnapy5gfWez+0k144Zst6gs5syULPmEtXlc8En3a3yii
         /pW7gj86c2AbVbUAyHLKBCVqD5i1AZttEz1N7tZ49gxi8gAUeFXcz9OlriexZyZV8MoC
         KN6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662592; x=1797267392;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UzKTqxKwJIYlABgASOKG/deYRRp044TJlANnhJUGrzY=;
        b=dKtPvde2LVYeHKaMsrGh/Qdi6JC7fuKayIvdYpnrMUHJIrd101HvIRg/2mc8cznRKk
         PhbA8c88iZ4CVjBwQuzzP93Zd3pHG85qCbig8lPSdzwKuQ/qiRr3rgygC41Csv/sScFS
         iR8eCZ7AeuyxVajEzxeYcHx36BVhG2iXrUyMZeM4J3Mflr5QAuSBI+BeBIkBB60iXr79
         K3Jnj2V9P5UD2+qe5ee26595ZwQwAsHCZFenoTR7zmOOExSe7bf5DA+iJrql71k+3Win
         BIw9K6tWGd+pHIO/vIDJCgrj499cR/5seKI34tuNOSkjLGKPujEV0UP12tsrEW+7hTar
         OmQw==
X-Forwarded-Encrypted: i=1; AL+hErHui98OhgqzPgSv1zoK2B0fzybtRypSDsh++Gai++KddAlsMlE2w6q2J6qVeqmpTR4UdoP4/qSWT6gqH6JIzg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFGrYc2Kdc1qfbx9DUmmzaVCNF2lHhbQ94NcM1FI87qAVe+/t9K
	uGmidC4wcpsw8HuHD7NZ4dc+TF92tycQfGt1JsOtKsFS0n4yeWVWhDtA
X-Gm-Gg: AZFdTZfj/dB9LOUI/FzfnbQFeQNQywAMBV09/pkp4R+NrtO0pruDxAUUr9Sy+waDNu6
	5KxC6ygY4T8omsgahcRJjxc+Xkq8bRMKIzcU+4KWLCZ4hyBu8usdPkhytKw292mqhq11Juox0fT
	49ae+ORpg0iTPjiiITxDUQk6SkLaVmTWS9qeopHmH/DPd5+oCGYFvySfjDYGtQ8A4kAQrwbdKRr
	IFKdcZWiAGLRjJA5Q0GaRtPLLc1tvNu+Jgy2zyx2MQNCvF2eKpUuZmClWdGtLFTaKjyE3v2ba4o
	6fGELKty8gNQnuNsPpcFPnJM+VUyh/drztCNjvwaegSY3SHaUKDuW/TlHDaUduUJkqkp/w8xXrk
	neUwLNA9WcMPcKCZVGtJKRtpZO8BomCtvCX8VaN6IVUX5kM23qoOpKWjGzk6zZfFVfsVv4gWGps
	7DMX8otGp/KKwaf4qjIwOmTaX1wnQm1IhNcf4CzYFn8SjTF+QxC9WjPosRNE7CliPGJBFsI+75O
	6v2Bjatn/kNUaFkYXJsu1Jd1AsCqrKx8QupDZrVmZd1xqUDc4isBDN7DOOdpnkFtTHXXd1TKPTy
	yXZBY2A0k+5ympB9cgx7vCqAnSBnkfbWLJSFunaXK9rJhdHxXPqFfnJfsHJ/bNyLtEHAkvZ6XLt
	/Z/3wuDunE7XjFlR6FA==
X-Received: by 2002:a05:6000:4513:b0:4aa:f8a3:3cf6 with SMTP id ffacd0b85a97d-4d1ea1d26c8mr15595727f8f.30.1796662592221;
        Mon, 07 Dec 2026 08:56:32 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:31 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:57 +0300
Subject: [PATCH 09/19] clk: mediatek: Add MT6895 I2C wrapper clock support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-9-50b3bea13c96@gmail.com>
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
X-CRM114-CacheID: sfid-20261207_085635_021131_CA777ADB 
X-CRM114-Status: GOOD (  16.23  )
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

Add the driver for the clock gates of the three MT6895 I2C wrappers.
As on the other SoCs, their registers can only be accessed while the
I2C clock is running, so the gates enable their parent around every
operation.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig                   |  7 +++
 drivers/clk/mediatek/Makefile                  |  1 +
 drivers/clk/mediatek/clk-mt6895-imp_iic_wrap.c | 80 ++++++++++++++++++++++++++
 3 files changed, 88 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index 8ea40f08a24f..84838e1f8c68 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -383,6 +383,13 @@ config COMMON_CLK_MT6895
 	help
 	  This driver supports MediaTek MT6895 basic clocks.
 
+config COMMON_CLK_MT6895_IMP_IIC_WRAP
+	tristate "Clock driver for MediaTek MT6895 imp_iic_wrap"
+	depends on COMMON_CLK_MT6895
+	default COMMON_CLK_MT6895
+	help
+	  This driver supports MediaTek MT6895 I2C clocks.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 06db20ffaac2..c902531fae24 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -36,6 +36,7 @@ obj-$(CONFIG_COMMON_CLK_MT6797_VDECSYS) += clk-mt6797-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
 obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o \
 				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o
+obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-imp_iic_wrap.c b/drivers/clk/mediatek/clk-mt6895-imp_iic_wrap.c
new file mode 100644
index 000000000000..ec9b8f8ff5cf
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-imp_iic_wrap.c
@@ -0,0 +1,80 @@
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
+static const struct mtk_gate_regs imp_cg_regs = {
+	.set_ofs = 0xe08,
+	.clr_ofs = 0xe04,
+	.sta_ofs = 0xe00,
+};
+
+/* The wrapper registers are only accessible while i2c_sel is running. */
+#define GATE_IMP(_id, _name, _shift)					\
+	GATE_MTK_FLAGS(_id, _name, "i2c_sel", &imp_cg_regs, _shift,	\
+		       &mtk_clk_gate_ops_setclr, CLK_OPS_PARENT_ENABLE)
+
+static const struct mtk_gate impc_clks[] = {
+	GATE_IMP(CLK_IMPC_I2C5, "impc_i2c5", 0),
+	GATE_IMP(CLK_IMPC_I2C6, "impc_i2c6", 1),
+};
+
+static const struct mtk_gate imps_clks[] = {
+	GATE_IMP(CLK_IMPS_I2C1, "imps_i2c1", 0),
+	GATE_IMP(CLK_IMPS_I2C2, "imps_i2c2", 1),
+	GATE_IMP(CLK_IMPS_I2C3, "imps_i2c3", 2),
+	GATE_IMP(CLK_IMPS_I2C4, "imps_i2c4", 3),
+	GATE_IMP(CLK_IMPS_I2C7, "imps_i2c7", 4),
+	GATE_IMP(CLK_IMPS_I2C8, "imps_i2c8", 5),
+	GATE_IMP(CLK_IMPS_I2C9, "imps_i2c9", 6),
+};
+
+static const struct mtk_gate impw_clks[] = {
+	GATE_IMP(CLK_IMPW_I2C0, "impw_i2c0", 0),
+};
+
+static const struct mtk_clk_desc impc_desc = {
+	.clks = impc_clks,
+	.num_clks = ARRAY_SIZE(impc_clks),
+};
+
+static const struct mtk_clk_desc imps_desc = {
+	.clks = imps_clks,
+	.num_clks = ARRAY_SIZE(imps_clks),
+};
+
+static const struct mtk_clk_desc impw_desc = {
+	.clks = impw_clks,
+	.num_clks = ARRAY_SIZE(impw_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_imp_iic_wrap[] = {
+	{ .compatible = "mediatek,mt6895-imp-iic-wrap-c", .data = &impc_desc },
+	{ .compatible = "mediatek,mt6895-imp-iic-wrap-s", .data = &imps_desc },
+	{ .compatible = "mediatek,mt6895-imp-iic-wrap-w", .data = &impw_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_imp_iic_wrap);
+
+static struct platform_driver clk_mt6895_imp_iic_wrap_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-imp_iic_wrap",
+		.of_match_table = of_match_clk_mt6895_imp_iic_wrap,
+	},
+};
+module_platform_driver(clk_mt6895_imp_iic_wrap_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 I2C wrapper clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


