Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737F5606A321
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 15:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cdVcq+4C;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OQs0SzPb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z3t2ILzzVb1mWA7nBzK2g62PfpTvi3XJkbKpxY1DPUA=; b=cdVcq+4Cf4qnM/
	XkgkWMnxCU1Q5FdC9iqH9EzE03U9q/DgKpTQzmlbyNofp7YVwjC/ABIMrX42bqAP0AvgOeWD4Mg+R
	22pyuoDAW45BGbjEydN20XftPopTwn0ux252IlW4BYVo9JlDar8GSUKutvC9/mprmmip1/P/+YfOE
	V5zquuAsn6gWyg2cfA+pBazo82eBXgMtlIe2i4WpPATLhoowwKOpBKWaQxf3lRiBtVSTddnanIzVu
	i/lMtAUKJ8AE2K+0k3YsKcErHahDOZeCY9kKFxjN0QBkkYOutKzDaOjz6kVR+k7CPfzLZT9MMz/0K
	WT0HXHIyXtw47kPtGAAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrEa-0000000EE26-0itO;
	Wed, 16 Dec 2026 15:48:04 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrEJ-0000000EDvY-0Zr8
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 15:47:51 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1702019f8f.1
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 07:47:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797436065; x=1798040865; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z3t2ILzzVb1mWA7nBzK2g62PfpTvi3XJkbKpxY1DPUA=;
        b=OQs0SzPboi7L5e9kaIf0rWyBZ77JpRKFpjSRfdnrZX2YpqYovW3XevFWMOBnzZQe5b
         H44LGPZaelwX/XLmHFhcNf0koZpHzcmQCUER9+JqJAz6UTn6jBOsVmB0w6BrS6dyUM7w
         aEyvONzL1PyVtlsJCu6L1eltOZVLJ+nnQqkBX1e7rog9/OspIzroQ7u/WXfcntJXzqsu
         ksb6aGPg+6t2Xr8w1rDhmjq0utHVkJvES4gX0M9hT3FbwcTK4Ecm2QuRfGw+zddyuxEO
         bJ6ptk8+6POxxly7Ob1wMKhOobuYrhUeWaWY7LARriqpg1c+Z2Jv+SG/OmARkMl3W4z7
         X0PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436065; x=1798040865;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3t2ILzzVb1mWA7nBzK2g62PfpTvi3XJkbKpxY1DPUA=;
        b=yIcOWixOctF8xJY4jwniuwh7wW8+n8UDjPUoxdrCst9UXYKqj34n4310TCTaebwTUN
         m/rTnZodF/DtKUr6mbptnSfGYAN0gBv5j2fENADMuNAHUJZcUJlQMOyNjdRI9VEZygz7
         TFiiSkXYuNy/M6ghTFusGXPIprwaL58fvPtKV0cmBuQfBfgNzioTGQH6KKjNKnRPMrGN
         4wAhEQEQbhwnxFotRBEJ9C/zA1NQWC1LEEb4nfglzG09V5TX3Zh2doiMmlpX8iNmLWZL
         EJcOIitD2KNVsXboCsh17FO4JbzvDMNIAaj6oXzkrn5/bDssf0bopVnBq71vr2YJKYrm
         WMWQ==
X-Forwarded-Encrypted: i=1; AL+hErGwhSd+RPenSLm17udb+rgeJ89Wvlt7TWRzlrt7lQXzAPJQoe9kvenFqh7TueQoW8POip2r+ZQAFM3zABk8mw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFwtB9BXyx/ssMz3rv/aP8E8mDfh/uiwc/AXWXckOd1JnDR9ttU
	425KJPrTrCcqFCsH6Ss6G8+/UUGXRTzK8X1BeTN2gnosf7+OFNhbuQR1h4hZ4oCfKnk=
X-Gm-Gg: AZFdTZeoLxeHvYGJ+a6LnxCo0MxUvNStcYXHZ+i6dQuKWONB81i4jEVKgvfRVSL5iRS
	C9+n/kBDv4rZ3eDGd8jtZ9TrRMCi3Rk/vvZhyJc2DJ+X+XdKmLmPnhqB/GQv614Qt6OTR8HvdpL
	v4F0vQz4mVQHVoZiUrM8jmMjhIH6JwkYoLoP7RK0iOMLQueO+rHXhmtxq12e3+0tlrjo4P8PpNf
	0BuYiRJF6VQhwy89s9irGlgW3PHAy65cUesVtn/SC0Nw8ogfSySLU0NYo5Rt4Jl1Jnz+e1dSOv1
	D1jTT3PrObInbQvGoiMhDR++0Ki9ZwYVv6Wy2Mjgu4BzuZ2mRbfZPexOIK02jXXOMMCYHvyj6xq
	GhJIQG5mqJVEPJJpZQnIQnGb5SA9QwW2zpdlC5xUBPM0FUntBIHfi+oRiCxhSwAUghjosZBRGR/
	YTrWbtIKziNty0gySgZ8yCE6HNeVTDL2oOawtFVOxc9SoFEnPcD0fE9FsL7WZnjTWzK+8HHm5jF
	roVUpLdkq6tTW7lgeq1I7Ew9oJpBBkj4WlcJZVsMlDcG7zF3RlZt+3l/qs7LqafxYlvb3hlGgo0
	5hovpUyN9Q80+6JYALry+oKU59Q2EI3lHkUbcs7csWvExqOhiE83PRJTpC9TwNE2bZOCGwSnJYh
	QXQ==
X-Received: by 2002:a05:6000:268a:b0:48f:bcdf:6f7d with SMTP id ffacd0b85a97d-4ea5c7f1da4mr5820636f8f.34.1797436065410;
        Wed, 16 Dec 2026 07:47:45 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm6529341f8f.49.2026.12.16.07.47.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:44 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Wed, 16 Dec 2026 15:47:39 +0000
Subject: [PATCH v3 2/3] pmdomain: mediatek: mfg: Expose GPU temperature
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-mtk-mfg-thermal-v3-2-46e033a34aa2@baylibre.com>
References: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
In-Reply-To: <20261216-mtk-mfg-thermal-v3-0-46e033a34aa2@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_074747_248950_C8C64D5B 
X-CRM114-Status: GOOD (  22.67  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GPUEB reports the GPU temperature in the shared memory that
mtk-mfg maps, but mtk-mfg does not read it, so no thermal zone can
use it.

Create an auxiliary device for a thermal driver, and export to it
a function that returns the temperature reported by the GPUEB.

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 drivers/pmdomain/mediatek/Kconfig            |  1 +
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 35 ++++++++++++++++++++++++++++
 include/linux/soc/mediatek/mtk-mfg.h         | 13 +++++++++++
 3 files changed, 49 insertions(+)

diff --git a/drivers/pmdomain/mediatek/Kconfig b/drivers/pmdomain/mediatek/Kconfig
index a2eb704a773c..b7c0fa40b9cf 100644
--- a/drivers/pmdomain/mediatek/Kconfig
+++ b/drivers/pmdomain/mediatek/Kconfig
@@ -32,6 +32,7 @@ config MTK_MFG_PM_DOMAIN
 	depends on PM
 	depends on OF
 	depends on COMMON_CLK
+	select AUXILIARY_BUS
 	select MAILBOX
 	select PM_GENERIC_DOMAINS
 	imply MTK_GPUEB_MBOX
diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
index 1417ffc22b3e..13037ba0e2ec 100644
--- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
+++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
@@ -5,6 +5,7 @@
  * Copyright (C) 2025, Collabora Ltd.
  */
 
+#include <linux/auxiliary_bus.h>
 #include <linux/completion.h>
 #include <linux/clk.h>
 #include <linux/clk-provider.h>
@@ -22,6 +23,7 @@
 #include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
 #include <linux/regulator/consumer.h>
+#include <linux/soc/mediatek/mtk-mfg.h>
 #include <linux/units.h>
 
 #define GPR_LP_STATE		0x0028
@@ -275,6 +277,7 @@ struct mtk_mfg {
 	struct mtk_mfg_mbox *gf_mbox;
 	struct mtk_mfg_mbox *slp_mbox;
 	const struct mtk_mfg_variant *variant;
+	bool eb_running;
 };
 
 struct mtk_mfg_variant {
@@ -725,6 +728,8 @@ static int mtk_mfg_power_on(struct generic_pm_domain *pd)
 	if (ret)
 		goto err_eb_off;
 
+	WRITE_ONCE(mfg->eb_running, true);
+
 	/* Don't try to set a OPP in probe before OPPs have been read from EB */
 	if (mfg->gpu_opps) {
 		/* The aforementioned deferred setting of pmdomain's state */
@@ -753,8 +758,11 @@ static int mtk_mfg_power_off(struct generic_pm_domain *pd)
 	struct device *dev = &mfg->pdev->dev;
 	int ret;
 
+	WRITE_ONCE(mfg->eb_running, false);
+
 	ret = mtk_mfg_power_control(mfg, false);
 	if (ret) {
+		WRITE_ONCE(mfg->eb_running, true);
 		dev_err(dev, "power_control failed: %pe\n", ERR_PTR(ret));
 		return ret;
 	}
@@ -908,6 +916,28 @@ static int mtk_mfg_init_nvmem_provider(struct mtk_mfg *mfg)
 	return 0;
 }
 
+/**
+ * mtk_mfg_get_temp() - Get the GPU temperature reported by the GPUEB
+ * @adev: the auxiliary device created by mtk-mfg
+ * @temp: the temperature in millidegrees Celsius
+ *
+ * Return: 0 on success, -ENODATA while the GPU is off, as the GPUEB does not
+ * update the temperature then.
+ */
+int mtk_mfg_get_temp(struct auxiliary_device *adev, int *temp)
+{
+	struct mtk_mfg *mfg = dev_get_drvdata(adev->dev.parent);
+
+	if (!READ_ONCE(mfg->eb_running))
+		return -ENODATA;
+
+	*temp = (s32)readl(mfg->shared_mem + GF_REG_TEMP_RAW) *
+		MILLIDEGREE_PER_DEGREE;
+
+	return 0;
+}
+EXPORT_SYMBOL_NS_GPL(mtk_mfg_get_temp, "MTK_MFG_PM_DOMAIN");
+
 static int mtk_mfg_probe(struct platform_device *pdev)
 {
 	struct mtk_mfg *mfg;
@@ -1024,6 +1054,11 @@ static int mtk_mfg_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_power_off;
 
+	if (!devm_auxiliary_device_create(dev, "thermal", NULL)) {
+		ret = -ENODEV;
+		goto err_power_off;
+	}
+
 	ret = of_genpd_add_provider_simple(dev->of_node, &mfg->pd);
 	if (ret) {
 		dev_err_probe(dev, ret, "Failed to add pmdomain provider\n");
diff --git a/include/linux/soc/mediatek/mtk-mfg.h b/include/linux/soc/mediatek/mtk-mfg.h
new file mode 100644
index 000000000000..8ca41b7faffd
--- /dev/null
+++ b/include/linux/soc/mediatek/mtk-mfg.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (C) 2026 BayLibre, SAS
+ */
+
+#ifndef __MTK_MFG_H
+#define __MTK_MFG_H
+
+struct auxiliary_device;
+
+int mtk_mfg_get_temp(struct auxiliary_device *adev, int *temp);
+
+#endif /* __MTK_MFG_H */

-- 
2.43.0


