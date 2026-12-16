Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA150606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 15:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Aaxl81R8;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hgbTV/fX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=; b=Aaxl81R8m+X/wh
	/7r7VStfI4Hsmmf+8JVptqbgI6gr2Y7QG9o0WUiOG2eBzKjdcMiC7PHAKTMLBlg3ogaWOVPJUpLsy
	7uVf1loF/OfUvKVXiGW5aICrL9JLDgQM14gf7L6TUeYQELoIsGL7y3QhCNir+oI79qk4jc7OpSWMd
	GHzxeXxxj72HE+s46vM8MEgKaw0W+CF2g6lz7oNafur5Fr5/xJGFDkjZgoee8ZRiOR2gRnGaoNufF
	OZelmEs/PeDBUerPn+QguagQr8ikeKRZW69MYtgbeyAZ5dyjG2cN/vzs9zGureQD3fbVu65y/h8Lj
	J3g60cUTzC9Vmnm+oHhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrEc-0000000EE3z-1JDz;
	Wed, 16 Dec 2026 15:48:06 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrEK-0000000EDwj-1aaf
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 15:47:53 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo462470f8f.3
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 07:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797436067; x=1798040867; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
        b=hgbTV/fXMLMdzfx7uViGMWsbxWuBNRlBQMgMqP37fnfCYTex+6cVE6R6NNa3TwIdQp
         E1ldAtK8jGZzvIEczOVRITloj1SUZ6ZY04SFqB8UPaPELWdylFoP7A0AW0RMPm+oS0fF
         K/ebiE7QGtLKdzKJIdDrGUdoIx1rGAVkpwxe8DDkE2WpVKP1DUJ63+tJvPnpCR6H215U
         GDytC3EphQYxmLg+8xk1alGoGiQF3GzqyTdTsgTD1+6mqwKZxWaXoCsG9HERQpfsT76U
         aNparlhH4n9SRjkvZryTviULSy/YKngf81up1Bw1t9xosyj3nLO/BRQaA2avi5JOjdAb
         AjCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436067; x=1798040867;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mJJfYm8ISbZppAo1r/iyKGD8Rv7EAAdUZhPOxnctC+I=;
        b=mK8v7Mz6al/otxQ8DyBoKTa5mhfPKVIHcKEDw+/TqyVHvBxirUlky94DMHOVRtRvkx
         4UsI8sCWgZyqSY7D48f4mqx9kY6x/i35bYLgAOXMxIke+wCuIW74Ninb4Jw2vl17j9+x
         +RTnnzAgjgbownC1Zo34oaOWPiKCuRCrmEv1pslXyTjR+/B4BBTMgSfxpo66eHEHrrQV
         gze6Gmfwtds0CyYF6pQatfXimx3ZbrVbndjNjzgMsIbOx94wX/jP4O/zui3OsW7oRpMd
         BKTW3zpMDyJaMkBN2LY8pCPZVjFJnE3GoDKc+dTEOB9Xhv4zZ8sXeEN3ux3j/WFjKv2M
         +UVQ==
X-Forwarded-Encrypted: i=1; AL+hErGasa+LRMy01RHZCSNpXQHR1jd204vSJJRoZAo7+heCgy31wQ5VyE+E8kF8vTS+IAzZz7YZmQ7Zq4sqIdwm/g==@lists.infradead.org
X-Gm-Message-State: AB4q+uE6I3NUrj6DelFw4VJaeEgVdlNlXLQimlfnSUb12DJvJZT+CPOP
	qE/0n59SDiDZDJvZu2+RCR0LtKFNiglU/uUn5U3yyCV0sM3wZKHiE96oj3/IivevWek=
X-Gm-Gg: AZFdTZex7cxSxsWP/jRifj3ePN8XlUmRi7N5Dm3Bpbv2U0QoQhLPFTCkEum2z3fP5M1
	romD30EZ36+FDFIri9FBFaPmjUid4DmH6SJ7y98GSKn+EwLdEaJrxWnv7F3uTghsVuPGmyLrhQF
	ktHdrYWv/lkmGKcdkBUa+fVTwIhf9dwUonFOGhac1TCKZ0DpuvXV8zX3CGg54TSTXz2WPhof4h1
	pFW3kn8WUvxusk0Ew+ZmhtDNotvQOkIlwX2n7tWbfVoyVLA+/T9hNe2rigZhKxsg8hyoFBJOwC+
	8czYVBg2m96bfqlepmB3iv5JQ0810braOebvU3b4e9zfhX7gFRwpYqnJefi6d5Z0RjL0q7b10Z5
	owrg9ARZptJBRXtPhJI9wmyKGrnHVFRLVTXCx/Fwj03OOdZnsOVj8TXlYFXuOqWgKWhIV5ZngOo
	KCMYHxyDY7P8Hkr7iCmnIe6vOaOLe7okquZADMjlRYMv8ZzrncLJDKUWesM0v+65O7i1A4wJiu+
	h3d1kzO1JkaaouI7wGBDIIPqfHALXEwmieewK91jocAhO9p/j04fzFV4LYftumZZkUV3AgVGgN1
	YzuuFpakblhDTFXMXFTssq7YvQiOJJByFzjk2Pcg6C64lsHH3XAMJAaFitZqQFcryn4CxjQHI6N
	i5ZOVXbGlSOBAqBjcSdn5v/o=
X-Received: by 2002:adf:e011:0:10b0:4eb:d1b:e51f with SMTP id ffacd0b85a97d-4eb0d1be7a1mr2607067f8f.23.1797436066741;
        Wed, 16 Dec 2026 07:47:46 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm6529341f8f.49.2026.12.16.07.47.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:47:46 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Wed, 16 Dec 2026 15:47:40 +0000
Subject: [PATCH v3 3/3] thermal/drivers/mediatek: Add GPUEB thermal driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-mtk-mfg-thermal-v3-3-46e033a34aa2@baylibre.com>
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
X-CRM114-CacheID: sfid-20261216_074751_199086_671443B0 
X-CRM114-Status: GOOD (  19.28  )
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

Add a driver for the auxiliary device that the mtk-mfg power domain
driver creates on MT8196. It registers the GPU temperature that the
GPUEB reports as a thermal sensor, so that a thermal zone can monitor
the GPU.

The auxiliary device shares the device tree node of the gpufreq device,
so a thermal zone selects this sensor by referring to that node.

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 drivers/thermal/mediatek/Kconfig         |  9 ++++++
 drivers/thermal/mediatek/Makefile        |  1 +
 drivers/thermal/mediatek/gpueb_thermal.c | 51 ++++++++++++++++++++++++++++++++
 3 files changed, 61 insertions(+)

diff --git a/drivers/thermal/mediatek/Kconfig b/drivers/thermal/mediatek/Kconfig
index d82c86d9be56..a721b75d0790 100644
--- a/drivers/thermal/mediatek/Kconfig
+++ b/drivers/thermal/mediatek/Kconfig
@@ -34,4 +34,13 @@ config MTK_LVTS_THERMAL_DEBUGFS
        help
          Enable this option to debug the internals of the device driver.
 
+config MTK_GPUEB_THERMAL
+	tristate "GPUEB GPU temperature driver for MediaTek SoCs"
+	depends on MTK_MFG_PM_DOMAIN
+	help
+	  Enable this option if you want to get GPU temperature
+	  information for MediaTek SoCs such as the MT8196.
+	  The temperature is reported by the GPUEB, the microcontroller
+	  that manages the GPU power and frequency.
+
 endif
diff --git a/drivers/thermal/mediatek/Makefile b/drivers/thermal/mediatek/Makefile
index 1c6daa1e644b..3ec5295e8514 100644
--- a/drivers/thermal/mediatek/Makefile
+++ b/drivers/thermal/mediatek/Makefile
@@ -1,2 +1,3 @@
 obj-$(CONFIG_MTK_SOC_THERMAL)	+= auxadc_thermal.o
 obj-$(CONFIG_MTK_LVTS_THERMAL)	+= lvts_thermal.o
+obj-$(CONFIG_MTK_GPUEB_THERMAL)	+= gpueb_thermal.o
diff --git a/drivers/thermal/mediatek/gpueb_thermal.c b/drivers/thermal/mediatek/gpueb_thermal.c
new file mode 100644
index 000000000000..076520968d05
--- /dev/null
+++ b/drivers/thermal/mediatek/gpueb_thermal.c
@@ -0,0 +1,51 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 BayLibre, SAS
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/err.h>
+#include <linux/module.h>
+#include <linux/soc/mediatek/mtk-mfg.h>
+#include <linux/thermal.h>
+
+static int gpueb_thermal_get_temp(struct thermal_zone_device *tz, int *temp)
+{
+	/* GPU off: -ENODATA would get the zone disabled by the thermal core */
+	if (mtk_mfg_get_temp(thermal_zone_device_priv(tz), temp))
+		*temp = THERMAL_TEMP_INVALID;
+
+	return 0;
+}
+
+static const struct thermal_zone_device_ops gpueb_thermal_ops = {
+	.get_temp = gpueb_thermal_get_temp,
+};
+
+static int gpueb_thermal_probe(struct auxiliary_device *adev,
+			       const struct auxiliary_device_id *id)
+{
+	struct thermal_zone_device *tz;
+
+	tz = devm_thermal_of_zone_register(&adev->dev, 0, adev,
+					   &gpueb_thermal_ops);
+
+	return PTR_ERR_OR_ZERO(tz);
+}
+
+static const struct auxiliary_device_id gpueb_thermal_id_table[] = {
+	{ .name = "mtk_mfg_pmdomain.thermal" },
+	{ }
+};
+MODULE_DEVICE_TABLE(auxiliary, gpueb_thermal_id_table);
+
+static struct auxiliary_driver gpueb_thermal_driver = {
+	.id_table = gpueb_thermal_id_table,
+	.probe = gpueb_thermal_probe,
+};
+module_auxiliary_driver(gpueb_thermal_driver);
+
+MODULE_AUTHOR("Alexandre Mergnat <amergnat@baylibre.com>");
+MODULE_DESCRIPTION("MediaTek GPUEB thermal sensor driver");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("MTK_MFG_PM_DOMAIN");

-- 
2.43.0


