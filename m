Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0517A606A33A
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 15:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cA/P1r4F;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoQyquxZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2EgEx6SKeIo/Tfzm1LKZ+fayZGcZiFljjHJfLC5TKK0=; b=cA/P1r4FN96xqC
	v4C437YKgImPOsh0BKe82gCJIpuYuisgqb7cF0bioiavnJ1ba8AySFcoHbGNWG40LB3gsHpxGM/02
	W+LK+SPG3p6Qe4x04C5fJb8e737bdGR8AiTiP5beAgAwIcQSp4sfqp/uRnls3/H+Yn+bvYO2lSOm4
	Qok1p07rL5/2PfdKMm0DMsmfXRubbJVoB2LmtgzYqghwpwAfgGwPXhFIAvFsgq3koi8AMZEWj5vLm
	u+qfaTXAXhqL23NTcfah8DPVQk2yfSFLC9ef9ch2Sj1wn3aBBm0Yw48LtbYco5Naz68ipEa17vIgQ
	h7vrYKbOKXE2EhsoF21Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xew0x-000000050eG-2pw4;
	Sat, 19 Dec 2026 15:06:27 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xew0Y-000000050Vx-0ild;
	Sat, 19 Dec 2026 15:06:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C25734139F;
	Sat, 19 Dec 2026 15:06:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797692761;
	b=CYfu1qGkYEArPLH4qldfO0wFz/3GNcQlS5UG9nQ5ZDpkfkS5cAA1csKGLMqOWTN9WOk1
	 5bX0RWCkyM3g0hx4ns4JtbcdrKU5Iy6UwS9XlCfjjOI6T3lvbo/0Md0sPQ/3hGxNBLGwu
	 RfSBx3nuEe+5qKgHpu7NrpeG9ED0mHlkAanPY424XSOdR/3llu9vqEnUqCY+qyOaG0pYx
	 fxRc1MipTnFHb5a8oH/mDF22kqKNFcKU60xf5/u1GBOL/gfFKKWV1hd9a0pGLeC0lC5jg
	 3HW+O06eUcDI2F67ZVsOJxzPQfsA3R7DHIzmvLDpOdUrrdvp29Ye/VWk/Nnxkhohhmw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797692761;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=2EgEx6SKeIo/Tfzm1LKZ+fayZGcZiFljjHJfLC5TKK0=;
	b=vz4OnFjp4K13D2h9dFdsgdrIRjXmPlRSFAAji4AaGQm7xMQQgCzIFr9oTmJ6Ci7rK2dr
	 oyoUrwaB+1ZRjBnZ2XbQWjgNfuDxYNHUDv6hwQbfD6HbpE3KEMZu7VGCSyY6i0LUXBCM5
	 Qt6ThgJjXi1azmpr9nW8tpdFEzmrmsF6w6WAcMsy91CO0GRx55WpmtCfoMUCTIPMToCsB
	 eEOFpvh/D457uIR3HItLTMTYJKBSUNGDca07VGV7qvwtGa4rw5rJgZIEsxDuIix4QRmat
	 jKh71f4mBqj5AaPfAC+dZlHQYQssiFRgVXaxLMZezZ95LDJ/8gylPEz7NBIpRHEXFHA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C592E1F000DE;
	Sat, 19 Dec 2026 15:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797692761;
	bh=2EgEx6SKeIo/Tfzm1LKZ+fayZGcZiFljjHJfLC5TKK0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CoQyquxZ5plvZwUI/0YEkKREbGwIBTrsfQ3XzsUqda5VDiOmvDfmSGvu9wGkYXsLe
	 oOn6mffdqqeYvvLxTEpur/UNxfj9zWElrhWrQBNzeRx9L8RgsD/GARAvQU/WVX90HS
	 3jg6FOwYOuGJQUYZK5QyXuVDv/rVFH1nZC7JB2nOLOE+zoKSQ5nVNSRrWgQwKd0NAr
	 8AVt6EWctDcz2RaRpiHbCdXctaReZrNXAtje/g/np33lWQQh6r/BmEV309ybYhOsxU
	 QxddP8CjNSxcPh2sh9s91JVVkz/xz6btXCa3+Ryq4Rt9mNsgEJkDmnEHBudQ9qVo3O
	 pk/d2kyClG1zg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4ED6C5590B;
	Sat, 19 Dec 2026 15:06:00 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 17:05:00 +0200
Subject: [PATCH 4/4] iio: adc: mt6577_auxadc: Add efuse calibration support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-6768-adc-v1-4-6f05e5eb6d37@protonmail.com>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
In-Reply-To: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Zhiyong Tao <zhiyong.tao@mediatek.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Roman Vivchar <rva333@protonmail.com>, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797692758; l=4362;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=Qp6auO9ieuEIe5sEFl8+Eo+e+XpxoPHrJi6bA+oCKHQ=;
 b=k3pgrfWNp006ZJuIAzgDbZ3a/OFhHzco81qYe7G7daYujCxUjvmAONqFMFDR71z5PZ2uZnEyd
 0GE4L4o5QgSC1nwfYmTo3h32DDRK3uf4ueMfIpstvCKWTNT4wWRNWDC
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: rva333@protonmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ben Grisdale <bengris32@protonmail.ch>

Commit 6d97024dce23 ("iio: adc: mediatek: mt6577-auxadc, add mt6765
support") added mt6765 support with mt_auxadc_get_cali_data() that
returned passed parameter as-is, without any processing. However, SoCs
compatible with the mt6765 auxadc support calibration for better voltage
reporting. Add support for efuse calibration in the auxadc driver.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
Tested-by: Roman Vivchar <rva333@protonmail.com> # mt6768
[rva333: reword commit, clamp result to 0, use FIELD_* APIs]
Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
 drivers/iio/adc/mt6577_auxadc.c | 66 ++++++++++++++++++++++++++++++++++++++---
 1 file changed, 62 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/adc/mt6577_auxadc.c b/drivers/iio/adc/mt6577_auxadc.c
index bd856c6b8bbb..adb46bd8fa92 100644
--- a/drivers/iio/adc/mt6577_auxadc.c
+++ b/drivers/iio/adc/mt6577_auxadc.c
@@ -4,13 +4,17 @@
  * Author: Zhiyong Tao <zhiyong.tao@mediatek.com>
  */
 
+#include <linux/bitfield.h>
+#include <linux/bits.h>
 #include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/kernel.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/nvmem-consumer.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
 #include <linux/iopoll.h>
@@ -40,10 +44,17 @@ struct mtk_auxadc_compatible {
 	bool check_global_idle;
 };
 
+struct mt6577_adc_cali_info {
+	bool cali_en;
+	s32 cali_ge;
+	s32 cali_oe;
+};
+
 struct mt6577_auxadc_device {
 	void __iomem *reg_base;
 	struct clk *adc_clk;
 	struct mutex lock;
+	struct mt6577_adc_cali_info cali;
 	const struct mtk_auxadc_compatible *dev_comp;
 };
 
@@ -92,9 +103,50 @@ static const struct iio_chan_spec mt6577_auxadc_iio_channels[] = {
 #define VOLTAGE_FULL_RANGE  1500	/* VA voltage */
 #define AUXADC_PRECISE      4096	/* 12 bits */
 
-static int mt_auxadc_get_cali_data(int rawdata, bool enable_cali)
+/* For calibration */
+#define MT6765_AUXADC_CALI_OE_MASK	GENMASK(9, 0)
+#define MT6765_AUXADC_CALI_GE_MASK	GENMASK(19, 10)
+#define MT6765_AUXADC_CALI_EN_MASK	BIT(20)
+#define MT6765_AUXADC_CALI_OFFSET	512
+
+static int mt6577_auxadc_update_cali(struct device *dev,
+				     struct mt6577_auxadc_device *adc_dev)
+{
+	struct mt6577_adc_cali_info *adc_cali = &adc_dev->cali;
+	u32 val;
+	int ret;
+
+	if (!device_property_present(dev, "nvmem-cells"))
+		return 0;
+
+	ret = nvmem_cell_read_u32(dev, NULL, &val);
+	if (ret) {
+		if (ret == -EOPNOTSUPP)
+			return 0;
+
+		return dev_err_probe(dev, ret, "failed to read calibration data\n");
+	}
+
+	adc_cali->cali_en = FIELD_GET(MT6765_AUXADC_CALI_EN_MASK, val);
+	if (adc_cali->cali_en) {
+		adc_cali->cali_oe = (s32)FIELD_GET(MT6765_AUXADC_CALI_OE_MASK, val) -
+				    MT6765_AUXADC_CALI_OFFSET;
+		adc_cali->cali_ge = (s32)FIELD_GET(MT6765_AUXADC_CALI_GE_MASK, val) -
+				    MT6765_AUXADC_CALI_OFFSET;
+	} else {
+		dev_info(dev, "Device not calibrated, using default calibration values\n");
+	}
+
+	return 0;
+}
+
+static int mt6577_auxadc_get_cali_data(const struct mt6577_adc_cali_info *adc_cali,
+				       int rawdata)
 {
-	return rawdata;
+	int val = (AUXADC_PRECISE * (rawdata - adc_cali->cali_oe)) /
+		  (AUXADC_PRECISE + adc_cali->cali_ge);
+
+	return max(0, val);
 }
 
 static inline void mt6577_auxadc_mod_reg(void __iomem *reg,
@@ -190,8 +242,8 @@ static int mt6577_auxadc_read_raw(struct iio_dev *indio_dev,
 				chan->channel);
 			return *val;
 		}
-		if (adc_dev->dev_comp->sample_data_cali)
-			*val = mt_auxadc_get_cali_data(*val, true);
+		if (adc_dev->dev_comp->sample_data_cali && adc_dev->cali.cali_en)
+			*val = mt6577_auxadc_get_cali_data(&adc_dev->cali, *val);
 
 		/* Convert adc raw data to voltage: 0 - 1500 mV */
 		*val = *val * VOLTAGE_FULL_RANGE / AUXADC_PRECISE;
@@ -285,6 +337,12 @@ static int mt6577_auxadc_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	if (adc_dev->dev_comp->sample_data_cali) {
+		ret = mt6577_auxadc_update_cali(dev, adc_dev);
+		if (ret)
+			return ret;
+	}
+
 	mt6577_auxadc_mod_reg(adc_dev->reg_base + MT6577_AUXADC_MISC,
 			      MT6577_AUXADC_PDN_EN, 0);
 	mdelay(MT6577_AUXADC_POWER_READY_MS);

-- 
2.56.1



