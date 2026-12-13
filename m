Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42DAA606A329
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y1SZ416p;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+BZuleK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pYhbt80mg04ZtkHQvGltV8Aby4lQasGo9Gh5TVpob/g=; b=Y1SZ416pT0tMXsXLC7emAgglJk
	REWsmNTRGS4nksz3guHd9NU8uiTka7AAw9F5YTJxc161EmO2Byg7iG47NaYi9iVVTrHCr6u+Xvaq8
	1p6+Pe1UfFP1D4Wl94LoT3s7IP9w0x2zLIh+LVI3S9hMlIYFv9tO5R2TAjj6HQQqJZTla6DepWcyG
	CwqHEMtuHBCcqapCcuSNoRqWmUmTg2xj1TTEiieacNSo4xUk5MtIYX46sCHgOXddOAjcWT1XilxdO
	zwR7U2TBAZiOjTyKvwPHjysjcc0YiiINGaKREtr6NYDvsDQs9By4WP0X8xggs5G2f70t8dRq71OFI
	2+iS3Mbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf53-00000004FXj-2c1g;
	Sun, 13 Dec 2026 08:37:17 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf2A-00000004B9y-29QK;
	Sun, 13 Dec 2026 08:34:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3290E44EE9;
	Sun, 13 Dec 2026 08:34:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150858;
	b=vwzBw9ndvI80XPrkChJYcf63u/+WvVqzrpvs0XJAQrc0Ujru0cnyUwO31/oTBAUeeXeX
	 jyTBmyLjJyMe9RhrEGkk98t8JIwHEZH+GszG4EU8zybbuMLeZg4ys4SSayKVj1YaSumpv
	 5W3fwH1SM872ajHivhqlp8lOSqrcyXYZCqyDDIAy4qxQ64JgwOmcwaJHsim2Uehc+Mh2y
	 09ZBLrEhwy2wywI77RfrqqA4DmTYUlddFLXGCy9Gb06Jg0D3DnXZ2xs6BbbT3Kau0lb3k
	 S5ctNP0+R96XY/LzRgwkQansnJJFe2gKhzLmuQVtQoI5nz6R1vWTBSFulzi1v4mk0VA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150858;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pYhbt80mg04ZtkHQvGltV8Aby4lQasGo9Gh5TVpob/g=;
	b=j2fv4savYGyJwxNE0jCncqmNEC/frS++do0563bZcXhyZbNOHMdLhuq0WrwbkW05jWaW
	 +87BPp4W6PwzfdzmLGZfZop3IU/D0X5xOf2cDtWzEwt1GTRDKNnwJq3QnBIfonOBF/a+4
	 wi1DKKjZfcQ8b8I+3hB3jly8W3wiRG1uLLCv9COipG3fS42EFDT2IeYGLS4tL72M61o3L
	 1Jr6wl4wGGvfPMoz/THDj6Y9Wxd/uS8zT53ZpjKc3pJ0SCOVMYyMkichAa5WWFikKajbe
	 Dn3fWoCdJ+RREfFfd3Jz7a++oZxO0bq05F0/UuHLXBTVGd/Ba+Crv7HKWpWWzRguAWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D18111F01571;
	Sun, 13 Dec 2026 08:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150858;
	bh=pYhbt80mg04ZtkHQvGltV8Aby4lQasGo9Gh5TVpob/g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=G+BZuleKiyJ6xL6/VfYNCvLY+m7typPgwqJfmVMCgIWhd2Y88y0EcPBT8OyuX3i8y
	 57QIrLCX6X5B3qWswFqBBYmem9sAOvusl7wj8ByZMi5mkaj5xnp0+xJrpr2RsVKYYz
	 3vVKE7YEX167qnMHx9TGMAj2rjeGS44SHclzIDGATZ2zsy46FnRAz1SNfPac70EUTy
	 jNH93hG4yUUefac9wwIRpTxZzwYPwVZDfYvIdtiCR2cN+S71jdZ3USLipzG7BnzBnv
	 DKOC2mVQgrbYDUYxExLcZG72rnbI5qClhACo6k3hdRdA2gIelWkIm60xKirBNN6KGC
	 kKE/92pNbPGIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5CC8F5334C;
	Sun, 13 Dec 2026 08:34:16 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:18 +0530
Subject: [PATCH 4/4] rtc: mt6397: Add MT6685
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-rtc-v1-4-f47b95696e4f@yahoo.com>
References: <20261213-aries-rtc-v1-0-f47b95696e4f@yahoo.com>
In-Reply-To: <20261213-aries-rtc-v1-0-f47b95696e4f@yahoo.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Eddie Huang <eddie.huang@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Lee Jones <lee@kernel.org>
Cc: linux-rtc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150854; l=9402;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=orCHy+nJ7j4cOz8jLPydePuNUf9Wy+ioS/zgHlP5H4Q=;
 b=FYiZsmVtgEk3yAL0jy+4idNdVFmWBlYM8vV41tl+QXdXWl5TwtSQoSBK8zrxtGYJ0hceHC5+X
 T+2j15mQiSODsDGzQCIO+faVZd3VAL43xh8DqGlc0LhXn/fZ9B2aEh8
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the RTC of the MT6685 SPMI PMIC. Its registers are 16 bit wide but
the SPMI bus is 8 bit: access them through a 16 bit regmap on top of the
one of the PMIC. The RTC block needs its main clock ungated to be
accessed.

Its battery backed storage is two fuel gauge bytes, each unlocked by its
own key sequence. The alarm interrupt is optional.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/rtc/Kconfig            |   2 +-
 drivers/rtc/rtc-mt6397.c       | 176 +++++++++++++++++++++++++++++++++++------
 include/linux/mfd/mt6397/rtc.h |   5 ++
 3 files changed, 160 insertions(+), 23 deletions(-)

diff --git a/drivers/rtc/Kconfig b/drivers/rtc/Kconfig
index 4e5faa3a0a03..9d4e9c21fbf2 100644
--- a/drivers/rtc/Kconfig
+++ b/drivers/rtc/Kconfig
@@ -1970,7 +1970,7 @@ config RTC_DRV_MT2712
 
 config RTC_DRV_MT6397
 	tristate "MediaTek PMIC based RTC"
-	depends on MFD_MT6397 || COMPILE_TEST
+	depends on MFD_MT6397 || MFD_MTK_SPMI_PMIC || COMPILE_TEST
 	select IRQ_DOMAIN
 	help
 	  This selects the MediaTek(R) RTC driver. RTC is part of MediaTek
diff --git a/drivers/rtc/rtc-mt6397.c b/drivers/rtc/rtc-mt6397.c
index 840617635640..ddebfdd7e64e 100644
--- a/drivers/rtc/rtc-mt6397.c
+++ b/drivers/rtc/rtc-mt6397.c
@@ -17,6 +17,12 @@
 #include <linux/rtc.h>
 #include <linux/mfd/mt6397/rtc.h>
 
+/* MT6685 top registers */
+#define MT6685_TOP_DIG_WPK		0x3a8
+#define MT6685_TOP_DIG_WPK_H		0x3a9
+#define MT6685_SCK_TOP_CKPDN_CON0_CLR	0x516
+#define MT6685_RTC_MCLK_PDN		BIT(4)
+
 static int mtk_rtc_write_trigger(struct mt6397_rtc *rtc)
 {
 	int ret;
@@ -275,6 +281,14 @@ static const struct mtk_rtc_spare mtk_rtc_alarm_spares[] = {
 	{ .reg = RTC_AL_MTH, .mask = RTC_SPARE_MASK },
 };
 
+/* Fuel gauge bytes of the MT6685, each unlocked by its own key sequence */
+static const struct mtk_rtc_spare mt6685_rtc_spares[] = {
+	{ .reg = RTC_RG_FG2_MT6685, .mask = GENMASK(7, 0),
+	  .key = { 0xaf, 0xaf, 0x5e } },
+	{ .reg = RTC_RG_FG3_MT6685, .mask = GENMASK(7, 0),
+	  .key = { 0x66, 0x66, 0xf1 } },
+};
+
 static const struct mtk_rtc_spare *mtk_rtc_spares(struct mt6397_rtc *rtc,
 						  unsigned int *num)
 {
@@ -370,10 +384,103 @@ static int mtk_rtc_nvram_write(void *priv, unsigned int offset, void *val,
 	return ret;
 }
 
+/*
+ * On PMICs connected over SPMI the RTC registers are 16 bit wide but the
+ * bus is 8 bit: access them through a 16 bit regmap on top of the one of
+ * the PMIC, covering only the RTC block.
+ */
+#define MTK_RTC_SPMI_MAX_REG	0x50
+
+struct mtk_rtc_spmi {
+	struct regmap *pmic;
+	u32 base;
+};
+
+static int mtk_rtc_spmi_reg_read(void *context, unsigned int reg,
+				 unsigned int *val)
+{
+	struct mtk_rtc_spmi *spmi = context;
+	u8 buf[2];
+	int ret;
+
+	ret = regmap_bulk_read(spmi->pmic, spmi->base + reg, buf, sizeof(buf));
+	if (ret)
+		return ret;
+
+	*val = buf[0] | buf[1] << 8;
+
+	return 0;
+}
+
+static int mtk_rtc_spmi_reg_write(void *context, unsigned int reg,
+				  unsigned int val)
+{
+	struct mtk_rtc_spmi *spmi = context;
+	u8 buf[2] = { val & 0xff, val >> 8 };
+
+	return regmap_bulk_write(spmi->pmic, spmi->base + reg, buf, sizeof(buf));
+}
+
+static const struct regmap_config mtk_rtc_spmi_regmap_config = {
+	.name = "rtc",
+	.reg_bits = 16,
+	.val_bits = 16,
+	.reg_stride = 2,
+	.max_register = MTK_RTC_SPMI_MAX_REG,
+	.reg_read = mtk_rtc_spmi_reg_read,
+	.reg_write = mtk_rtc_spmi_reg_write,
+};
+
+static int mtk_rtc_spmi_init(struct platform_device *pdev,
+			     struct mt6397_rtc *rtc)
+{
+	struct device *dev = &pdev->dev;
+	struct mtk_rtc_spmi *spmi;
+	struct regmap *pmic;
+	int ret;
+
+	spmi = devm_kzalloc(dev, sizeof(*spmi), GFP_KERNEL);
+	if (!spmi)
+		return -ENOMEM;
+
+	pmic = dev_get_regmap(dev->parent, NULL);
+	if (!pmic)
+		return -ENODEV;
+
+	ret = of_property_read_u32(dev->of_node, "reg", &spmi->base);
+	if (ret)
+		return ret;
+
+	spmi->pmic = pmic;
+	/* The regmap below is relative to the RTC block */
+	rtc->addr_base = 0;
+
+	/* The RTC needs its main clock to be accessed */
+	ret = regmap_write(pmic, MT6685_TOP_DIG_WPK, 0x15);
+	if (!ret)
+		ret = regmap_write(pmic, MT6685_TOP_DIG_WPK_H, 0x63);
+	if (!ret)
+		ret = regmap_write(pmic, MT6685_SCK_TOP_CKPDN_CON0_CLR,
+				   MT6685_RTC_MCLK_PDN);
+	if (ret)
+		return ret;
+
+	rtc->regmap = devm_regmap_init(dev, NULL, spmi,
+				       &mtk_rtc_spmi_regmap_config);
+	if (IS_ERR(rtc->regmap))
+		return PTR_ERR(rtc->regmap);
+
+	rtc->irq = platform_get_irq_optional(pdev, 0);
+	if (rtc->irq < 0 && rtc->irq != -ENXIO)
+		return rtc->irq;
+
+	return 0;
+}
+
 static int mtk_rtc_probe(struct platform_device *pdev)
 {
 	struct resource *res;
-	struct mt6397_chip *mt6397_chip = dev_get_drvdata(pdev->dev.parent);
+	struct mt6397_chip *mt6397_chip;
 	struct nvmem_config nvmem_cfg = {
 		.name = "mt6397_rtc_spare",
 		.word_size = 1,
@@ -390,18 +497,28 @@ static int mtk_rtc_probe(struct platform_device *pdev)
 	if (!rtc)
 		return -ENOMEM;
 
-	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
-	if (!res)
-		return -EINVAL;
-	rtc->addr_base = res->start;
-
 	rtc->data = of_device_get_match_data(&pdev->dev);
 
-	rtc->irq = platform_get_irq(pdev, 0);
-	if (rtc->irq < 0)
-		return rtc->irq;
+	if (rtc->data->spmi) {
+		ret = mtk_rtc_spmi_init(pdev, rtc);
+		if (ret)
+			return dev_err_probe(&pdev->dev, ret,
+					     "Failed to set up the SPMI RTC\n");
+	} else {
+		mt6397_chip = dev_get_drvdata(pdev->dev.parent);
+
+		res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+		if (!res)
+			return -EINVAL;
+		rtc->addr_base = res->start;
+
+		rtc->irq = platform_get_irq(pdev, 0);
+		if (rtc->irq < 0)
+			return rtc->irq;
+
+		rtc->regmap = mt6397_chip->regmap;
+	}
 
-	rtc->regmap = mt6397_chip->regmap;
 	mutex_init(&rtc->lock);
 
 	ret = mtk_rtc_reset_alarm_status(rtc);
@@ -414,19 +531,22 @@ static int mtk_rtc_probe(struct platform_device *pdev)
 	if (IS_ERR(rtc->rtc_dev))
 		return PTR_ERR(rtc->rtc_dev);
 
-	ret = devm_request_threaded_irq(&pdev->dev, rtc->irq, NULL,
-					mtk_rtc_irq_handler_thread,
-					IRQF_ONESHOT | IRQF_TRIGGER_HIGH,
-					"mt6397-rtc", rtc);
+	if (rtc->irq > 0) {
+		ret = devm_request_threaded_irq(&pdev->dev, rtc->irq, NULL,
+						mtk_rtc_irq_handler_thread,
+						IRQF_ONESHOT | IRQF_TRIGGER_HIGH,
+						"mt6397-rtc", rtc);
+		if (ret) {
+			dev_err(&pdev->dev, "Failed to request alarm IRQ: %d: %d\n",
+				rtc->irq, ret);
+			return ret;
+		}
 
-	if (ret) {
-		dev_err(&pdev->dev, "Failed to request alarm IRQ: %d: %d\n",
-			rtc->irq, ret);
-		return ret;
+		device_init_wakeup(&pdev->dev, true);
+	} else {
+		clear_bit(RTC_FEATURE_ALARM, rtc->rtc_dev->features);
 	}
 
-	device_init_wakeup(&pdev->dev, true);
-
 	rtc->rtc_dev->ops = &mtk_rtc_ops;
 	if (rtc->data->year_offset) {
 		/* 7 bit year counter starting in 1900 + year_offset */
@@ -457,7 +577,7 @@ static int mt6397_rtc_suspend(struct device *dev)
 {
 	struct mt6397_rtc *rtc = dev_get_drvdata(dev);
 
-	if (device_may_wakeup(dev))
+	if (rtc->irq > 0 && device_may_wakeup(dev))
 		enable_irq_wake(rtc->irq);
 
 	return 0;
@@ -467,7 +587,7 @@ static int mt6397_rtc_resume(struct device *dev)
 {
 	struct mt6397_rtc *rtc = dev_get_drvdata(dev);
 
-	if (device_may_wakeup(dev))
+	if (rtc->irq > 0 && device_may_wakeup(dev))
 		disable_irq_wake(rtc->irq);
 
 	return 0;
@@ -481,6 +601,17 @@ static const struct mtk_rtc_data mt6358_rtc_data = {
 	.wrtgr = RTC_WRTGR_MT6358,
 };
 
+static const struct mtk_rtc_data mt6685_rtc_data = {
+	.wrtgr = RTC_WRTGR_MT6358,
+	.spmi = true,
+	/* Same year 0 as the vendor kernel, which may share the RTC */
+	.year_offset = 68,
+	.reset_alarm_status = true,
+	.alarm_no_oneshot = true,
+	.spares = mt6685_rtc_spares,
+	.num_spares = ARRAY_SIZE(mt6685_rtc_spares),
+};
+
 static const struct mtk_rtc_data mt6397_rtc_data = {
 	.wrtgr = RTC_WRTGR_MT6397,
 };
@@ -490,6 +621,7 @@ static const struct of_device_id mt6397_rtc_of_match[] = {
 	{ .compatible = "mediatek,mt6357-rtc", .data = &mt6358_rtc_data },
 	{ .compatible = "mediatek,mt6358-rtc", .data = &mt6358_rtc_data },
 	{ .compatible = "mediatek,mt6397-rtc", .data = &mt6397_rtc_data },
+	{ .compatible = "mediatek,mt6685-rtc", .data = &mt6685_rtc_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, mt6397_rtc_of_match);
diff --git a/include/linux/mfd/mt6397/rtc.h b/include/linux/mfd/mt6397/rtc.h
index 019e473d6b09..aa917761e4d6 100644
--- a/include/linux/mfd/mt6397/rtc.h
+++ b/include/linux/mfd/mt6397/rtc.h
@@ -58,6 +58,10 @@
 #define RTC_AL_MTH             0x0022
 #define RTC_SPARE_MASK         GENMASK(15, 8)
 
+/* MT6685 fuel gauge bytes (vendor RTC_RG_FG2/3, relative to BBPU) */
+#define RTC_RG_FG2_MT6685      0x004c
+#define RTC_RG_FG3_MT6685      0x004e
+
 #define RTC_AL_SEC_MASK        0x003f
 #define RTC_AL_MIN_MASK        0x003f
 #define RTC_AL_HOU_MASK        0x001f
@@ -82,6 +86,7 @@ struct mtk_rtc_spare {
 
 struct mtk_rtc_data {
 	u32                     wrtgr;
+	bool                    spmi;
 	/* Years between 1900 and the year 0 of the hardware, if not handled by the core */
 	int                     year_offset;
 	/* The alarm status in BBPU must be reset before the next alarm */

-- 
2.56.1



