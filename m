Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88930606A6B6
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 14:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z33USziy;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=W83aruJv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fjureq0/S9Mjc6o9KFCmV/KGmOKiayHaO5NxqhnV6K8=; b=z33USziyeAUHGo
	+QiwQmfH9y+LpjE7mde8OkURzhruQiF9uH0rhPo4zPyJHbZlotZRyBYGc2GcAnZYYRsZXFeJreinK
	EEvr7W46WF3MkcWtIaWNxOT7ViRN9YRKUmVC+gylIuZvw3fZfjCpGYrWy+DocNmFdjw3rRDkUgtOs
	WVNu1t8ZZ8NcaqgkIGuHWtEmNIpgu5Vyjrnkt3IVmfCdMgqPdJUqgdpGXs5SUHYY084UzN337Nby6
	QnTN/I7Yb4Res7Snfr6FScf83TeR2l7xHJKSJ2mRRU/j/5JfSN6XZGh5lgAp3kKlQR/EjgjpCPbRq
	lXwxDNkZwu7LnpZRUmKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2ES-00000004qo5-185k;
	Mon, 30 Nov 2026 14:19:52 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2EL-00000004qiZ-0dw9
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 14:19:49 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4ac95761c85so81768335e9.2
        for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 06:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796048383; x=1796653183; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjureq0/S9Mjc6o9KFCmV/KGmOKiayHaO5NxqhnV6K8=;
        b=W83aruJvaMfLoV7fiHkhcko9xACEhtASwHwp+UzS4m3Hagw+J98HuQeqxqFr8txr3p
         5W4PcOwNu/UNnOM3nxbWeCNgw8n+XwUiilTcLCgD8WGMiNMU2Xnu8CWwIcrtSTzjRycc
         8ZBFprrjp2wB90NbsGyopDffApOPhu4/QURdjZYCKxigTlzlc/0Omn0EtveYDCHZCRt+
         nAx+bEpSrmDL2ukgJpy7axoIQ/T5weDiRfSfZRBVFoHaIZ00iGN7m85/R8nU49DNNyUh
         JkKdYvIQYQxqvSNQ8PrM7rAiGs9qLcxuAlSnZ+3F4nNtVgvRsEJ78Yic1hXjKzkbfV0z
         0tug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048383; x=1796653183;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fjureq0/S9Mjc6o9KFCmV/KGmOKiayHaO5NxqhnV6K8=;
        b=lt7w7sDiNe85pcJK7s+bT0gEdGsfHG8eKXdqIK+J/ZEKjnVjgql4jGZDR5mlC9QqF6
         uEZgjIVqnFGUyrjayf0JeFIqZU0ndOF55mi9qpzfDIW2Z6IXTYhbyJA/ANrGIsqclqyi
         F3gH8EGm4m3ZYrJ9WCIM8CV5Q4nXklm8MY/26Dn0O7M//u0SihaDrJuxbE/2xuQeDfoT
         hJutjxM3Zx34+5ogE78GpjJU4yxtvIG1NKoQovA38+mHSQkEWBaXxKhVv2ISS7bgY7CH
         p0litt4XJClb6XvU2xAfKVaoBo+SAwIf1FoLyg3RgvDqcwQPSa93O12b3X6hKuQrdVz+
         Nrow==
X-Forwarded-Encrypted: i=1; AL+hErFXKWuD7nnOIfirq7hRSp9m6tGo2E93/51UpUowQPhVn0V2M1dxTXm+1+dFFg6bumnGFeXwTX1a+b2gbqBLfA==@lists.infradead.org
X-Gm-Message-State: APuU4Z95N0pgNsmfSz3eT7AMCjYXN/yhTFWM2dEc9sQpnm2dIWgeJLs+
	NaxqZJKsnVsoQJvuHufO2WZD6FcksuQ5g4VzDK9ncpXkv8Q+lKbyBjFFJDYdqvUTQLAElLYqwjI
	rwzbYULA=
X-Gm-Gg: AZFdTZd75ZhmtF41Uvplr/Uo6EUHGT6W+UUtfan8sF7uLMJONUdi8+i4k18uNbuQ09o
	Q0hZ/lw3eEqYTh18m05eZJKBaKcmzKD4TPtl2RqgrFV3D3dHTO7l8zltWyLugbMktFCGs214Ue4
	D5Wvm2Uhu4euuGRgA1qP3FhhyseBYFa/njoRY/cG435CnOzeoaMYBLSl5BEziqNDbNRZN+XnJlz
	0cX7+E1UcJoGjxLDL1w2tOrPM7S5ruS/Saj4FTrpDNZ9GzTqb0aUHpADjin0sL5p1HheAp94pPQ
	EvxhWe/dz18x8m6VhIToYHG6RwGrKa63rmyuo4FDODbm/RVdnfTEUwk3yHWFjwbrgA3C96osuOb
	HY//nIfWo/QZRf6MlUgfuePo9Gs4JJzz3i0UJdIqmt+/PzbkV5/rsKNvVIm41zUqnTuQw0nq3Kh
	tsNnguwHJ5bV6X0tBXwh5IibUITO+kbh93fHrm1upstaJe9hADmossBoNT9fqzKlGm5Z9J0/UnY
	s92Cgvt5YJDbZww5ErCFD3DFm0aFEnxMBXVGqDrOxZDdJw0l1om+s4DPnOMrAOks3QdFimfJxKK
	II6Zwv/WJ1DE3s3xknhq7ZIFyafb88KbZpExdn729pUDqwf/aBjNat/F
X-Received: by 2002:a05:600c:5303:b0:4ba:495c:2f5d with SMTP id 5b1f17b1804b1-4bb8880767amr618760225e9.9.1796048383529;
        Mon, 30 Nov 2026 06:19:43 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm624295435e9.2.2026.11.30.06.19.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:43 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 30 Nov 2026 14:19:32 +0000
Subject: [PATCH 2/3] pmdomain: mediatek: mfg: Expose GPU temperature
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-mtk-mfg-thermal-v1-2-e0617e26f902@baylibre.com>
References: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
In-Reply-To: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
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
X-CRM114-CacheID: sfid-20261130_061945_220799_4D92E46E 
X-CRM114-Status: GOOD (  20.55  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 29 ++++++++++++++++++++++++++++
 include/linux/soc/mediatek/mtk-mfg.h         | 13 +++++++++++++
 3 files changed, 43 insertions(+)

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
index 1417ffc22b3e..28f6d84a2774 100644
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
@@ -908,6 +910,28 @@ static int mtk_mfg_init_nvmem_provider(struct mtk_mfg *mfg)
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
+	if (READ_ONCE(mfg->pd.status) != GENPD_STATE_ON)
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
@@ -1024,6 +1048,11 @@ static int mtk_mfg_probe(struct platform_device *pdev)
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


