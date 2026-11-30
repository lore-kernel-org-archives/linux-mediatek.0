Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00408606A69C
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 14:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ewe0tCsS;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Grx06YBv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VFZS8NaaLgYryUwmL7kHDe5z8C7d8BX2ObN93iatOTU=; b=ewe0tCsS8sMBug
	qNVV7cw9FqdkX6Itul6gPqsCduVEQ49JVqVfRgEp2gG7481sDT8BNcaQ1imGc8mnsrwY5Mv3S/CNM
	IDo9AvVL4l4RdeEKmtwSKA+voeq+TGvhbf5tgAhcHTIjQPVGSnFHnpA7SIhAQ6+ig9VuN+zG1vlcO
	HqlqKoA5zcGc45bGrzkAkj3G1qkOeFx51lY4UNZWFvAeSUxCYD4BcUUz/6xxThSCU2AzywaK4d1HO
	RV3ynBP5JlYwCj3pF859DsTsBqglivzuEw/UfY4DcMM/UsMnjA5+AZQZKZNEI1QGHnuG4rRfdh6nC
	QX9cqtjULBLZQ25Ur/Rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2Ec-00000004qtX-2wwY;
	Mon, 30 Nov 2026 14:20:02 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY2EM-00000004qjC-1qnZ
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 14:19:51 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so108203275e9.3
        for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 06:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796048385; x=1796653185; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFZS8NaaLgYryUwmL7kHDe5z8C7d8BX2ObN93iatOTU=;
        b=Grx06YBvkMVWnXKYci+bjlbWqyFbZo1tkq8mPTgbxl0A+z300rqzXDGt5UDSu2YiaJ
         RVWvkpyhIKLJVFfN2W4feKL2g7JV6pwwTQx7USFX58xBOvKoYCjnBjCcLHjOTGY+zNWG
         qyUf+EpWwB/TCZEvbwN0YDmZdDBPn4LGaGyV0nE0b+pr3Fr2oEMrOikVpKZFNOdbPn+R
         P3Qkm712RvowMMaOjpKRgWOuMYh5F6tO6yMvQ6Lj+O89vO2+EN4cawrv0bA84sWtBwxy
         a4pRVgd+FKFFyGtnUrsmXVuZ1CCYXoFOolYnE1opuNXbPQdCvMUuRvm2byS4RHeFRyq8
         01pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048385; x=1796653185;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VFZS8NaaLgYryUwmL7kHDe5z8C7d8BX2ObN93iatOTU=;
        b=HZLadYzQxAUKZxWxqc3jcu9RSEuieWDeV+wsbjdTG2sxAvzShMXlyBl0th2eV1rDSo
         XQwc8W96ViufeGcWBjnmsxJJxy/ryjKA0yw5bU9+fCbA0FNnPKfbAXmR8WkUoBowR4MT
         jG7TztPzh6S7LYB/GIZXKb79gkWByynDJEPAmvzFqPq7JiZiiIm7I6DxVqJrcMruBNIY
         gYLiLWklyAZmGltqX3uLgSaeVVRySTg2iVytcFWyiV31NIrFWjq4W0vXIEbFjK28+VbJ
         B+vZyb3MT54stIMddZCNmUE0YNI3IS5cSGT49nXr92hdstSll/oQ+zpPrfJiLtL0w3aT
         mH9g==
X-Forwarded-Encrypted: i=1; AL+hErFGfISfhnht8KmQuEmyXYZ5Sd8E0q9E6KYc2gPr/NK0gcWZaJ94sKP0smTXkVhSw3i1VwAXesLXsy4wHlv39Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z9Pw50mG8ZhVStSH/sygKA5jlGX//oCzOoktDRX0YYnVjEFiW23
	9zfhhS2rBZXNiu6QZTJT+ixNCPZDGVUKgfglVxs2CcbFuvSYasCUTyITy/mUkaGbdh177bY1gL4
	fXgxaoZ8=
X-Gm-Gg: AZFdTZfhJpO+QF0rGFLJLU/BfTTrVEkKPZk4FlPPNcj4yVuD0vWUSzhLdQ38GnWoCeD
	ugrscIh1ANtvB6Aix+lwLqdzIAbvUZzajl+KFJ65y9At8UxEM8l2wMbbPDuQ2MX+oTScK+x8m6E
	ISIjCMiR67XI832/pnmU1QZZa3efjJBD32PggZ8ntCVwLKrzzyxgrK92PPydWiOaI9rG9ZR9y76
	g6MxajL0cYC4dKMtps2byO14Vp8s0//czhwa5qvW7J/JIsVrDKtrJIx2r9P01ixbj8XCmXJzrvy
	+bFbnxw/JleahDjTFIahiDMsQzOb/H3Pt4xPKNSk2WeUkT2Y0C2KyCa5MbtRIb25fZsH76qxCMK
	YqbZyxCYEBvRhnG8XTt6vs8cTZ8YtzsCVZyJdA6UDnRAbx9vZ/3qIRSKkPkKD3aW7neTff4xBaM
	SaR0GgofRt7FnRnp4w11AnYM8UL2FUs3SahbxnV/OBxsVmlENPXNtt+6WT0yTnO8PLAplwtFk18
	vm2JpxNIQ1jB3kpzAoeuxIZle6wvaqh0xX/TY9YEv0/JpUccCyZAtbt6RoLFBN4cm7rtBQ3Z/R7
	S19PviQyHbB3N4UnRGqBgTUccb4CRUN6Q7qAHASeOHwkmjfeUKmWtIRD
X-Received: by 2002:a05:600c:46d3:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bb888097b0mr704268235e9.9.1796048384843;
        Mon, 30 Nov 2026 06:19:44 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm624295435e9.2.2026.11.30.06.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:44 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 30 Nov 2026 14:19:33 +0000
Subject: [PATCH 3/3] thermal/drivers/mediatek: Add GPUEB thermal driver
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-mtk-mfg-thermal-v1-3-e0617e26f902@baylibre.com>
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
X-CRM114-CacheID: sfid-20261130_061946_507734_16C29E63 
X-CRM114-Status: GOOD (  19.82  )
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
 drivers/thermal/mediatek/gpueb_thermal.c | 52 ++++++++++++++++++++++++++++++++
 3 files changed, 62 insertions(+)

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
index 000000000000..f63b5751a0c0
--- /dev/null
+++ b/drivers/thermal/mediatek/gpueb_thermal.c
@@ -0,0 +1,52 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 BayLibre, SAS
+ */
+
+#include <linux/auxiliary_bus.h>
+#include <linux/err.h>
+#include <linux/mod_devicetable.h>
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


