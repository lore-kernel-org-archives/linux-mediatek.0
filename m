Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF7A4606A32F
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 15:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kVVbVvMr;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lovM/vWL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fjureq0/S9Mjc6o9KFCmV/KGmOKiayHaO5NxqhnV6K8=; b=kVVbVvMr9xA1Lz
	rILbPtEZN3gMFlvw31JoqfyS94y003ZUHIHB7cg1PBzbtUeChOL5vYgEbQCtpnwiWfA/w/dxjiRxS
	y1EtYYsgZU2h+Iawhy0B7yxJZaBbLL8LUq2isgIcUEPINd456dR6oUap7tvWy/PMfIgAYWMJihvPw
	PqPVzeT+DZtYqloA2aPQIj0C6fy9STHq1v5WWO9OE66hkoLc4VhxevKoavDgzqPsqDFqAUFApqi+2
	v+LIAbfp0oiPE6ChsHXKpV2hbXu+cv8n9U/FZBzAFQ6bDdRUxLhFZ/+XmZ+e0wJ2RzMS6vM/3i6er
	HoymJQ1hyuh6goC2cAbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaavH-00000006Hqk-1fHz;
	Mon, 07 Dec 2026 15:46:39 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaavB-00000006Hm8-44mR
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 15:46:38 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso33522845e9.3
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 07:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796658392; x=1797263192; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjureq0/S9Mjc6o9KFCmV/KGmOKiayHaO5NxqhnV6K8=;
        b=lovM/vWLULDm1ypiehH3i4YodkuETYUwu1v3onWNkjeGlnwb7YvtAbrH1avqpthuwd
         7QVeZjn5bsWfsSDv0XHcykFfTdEypks7pyBpetjTHW8Rek3Q93W15+igRhMf7hHQpF92
         KF9qFJ1EwjALi2X6J3XokaVeTBe9P5I+FTlj/YNQf0hJouDq2KdqHOULZB8BNRFUawTs
         kfZECtAJqAkIamFZoOXfCV/k/HT6CbevfozLwqJDYa1mjKHTfrsCwrGdfLErIkMFGeq6
         hyHvub9X8EGnD3Z2/X2EYCT4oAj3jRh1aqQryBzqESmn1IcAhRbwVfs+J+T+znrgjeJT
         ChGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658392; x=1797263192;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fjureq0/S9Mjc6o9KFCmV/KGmOKiayHaO5NxqhnV6K8=;
        b=DqU7462xuIEXC/F6BePv4otagPbs4XaBNTXDhwhdr4AwerY3C2ypwkh5AFa3yBM+Xz
         eqMT+sPKk76JN9go8BjBuZg8ca++XHtvb8nbrGJ7mMxBgZ0YvIX5pZLK2uyKNoDuCxRQ
         UH/jFl67px4Mccf/d+7/mBvgod1qI8zor5ktw80/ki3Y9bSFh+aLV1B0k2WWwASp4CL6
         wqJY/aOFP8RAD4jUd3Fu4LZXhSylRSgAonnd7jJMXhqbbH5BSpkQI1gU3YFp+ppdfjXg
         s0nwyuUPEA3moEogfPJH4XUWIsvwmJ+fBIUC78Dfok3+u+COO9bVCK3BcNXQ3i7s00RZ
         FP1g==
X-Forwarded-Encrypted: i=1; AL+hErHu/wk+oGRskd0qURNBlRHkxkXOPcPYl/kzZXEkGpy+m6/UEeVxZnRzgbyTpypReHDOXmcb96CK7cB+MW/5Hg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8jN07AmB7OE7OFMs1K1NOEbJ5jk9gfTdR1B/Dtjhm3yJ11RvP1
	TCWAu+fdptkNehTEeccukxSuAvcoyA3cIsBT3P/i0PQTymJln0Nd3GqfM/N3JS1B7I4=
X-Gm-Gg: AZFdTZf19HqWG9JoTa8bpyBiZ5ScEEkCoT6QnbonWsuxf1MHPzh/HGhegVZZ7HOjhPV
	gtCk+8BEjOc0EA1h4zSFfy8n0mWT3ru0RSr2VS1J3jbIpwx6DjoTwe2tVvYfDcLm3tWWgy00UrR
	X3KdLdhX5LPJmkisPgxQpEud5KyWOlPuyXh7DOOR3g6N/lMlNVIXFOl3gmmeNZP6f/gWmhtb2rS
	WeQPdnAKW6/8AOKf1e7qe0mR7Pjos3rJ/TqBE/LEdhrRHea1AU5Stn4h+6ryJ3tTAovMxzu+szh
	sBGodOSV+IXIfENnYEmVY5uqzorq4wbKs1hOSSqxTeMcstbJdBgshpTTfEoZ5tC5tDYkY5wOgR3
	WlK64c2Rmk33mQvR8OJwKgil0yVoxtWq369fyAwuChHeH/Y9zB6y5Tm8+QrX0wMyIU5jC4sJ37R
	xMbeTUOf5oI6fYas2NbrVaZZXxMjpo17WtTCdbrHLa1Z06uWzmZm06OAcvkCBcas7KyRKKCvnFa
	0AR2/DVEMQS+58z9GXsW5DDLEEb38WnSI+UiXTu5QS8CVHy1LH8g4uo9msKGYSwKco2iF/1ZVNb
	C9hLb4+L+TlZYvBzj3tksPClyBbDKG6RcQ4qigu6xA==
X-Received: by 2002:a05:600c:1f92:b0:4a2:c2b:a91b with SMTP id 5b1f17b1804b1-4bbeb850f9cmr225314135e9.10.1796658392151;
        Mon, 07 Dec 2026 07:46:32 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm306915845e9.11.2026.12.07.07.46.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:46:31 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 07 Dec 2026 15:46:21 +0000
Subject: [PATCH v2 2/3] pmdomain: mediatek: mfg: Expose GPU temperature
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-mtk-mfg-thermal-v2-2-794816882aa8@baylibre.com>
References: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
In-Reply-To: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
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
X-CRM114-CacheID: sfid-20261207_074634_037855_781F8A64 
X-CRM114-Status: GOOD (  19.76  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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


