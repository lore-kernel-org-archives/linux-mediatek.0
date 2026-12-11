Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB66960A2618
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 09:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aliwW6lU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=kq2mM4ix;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=o3i15vWt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zSQ/LYnc4ajcZT7JqQpYJT5nK4cPUhiv4hICGoGW0Eg=; b=aliwW6lUqyMbhdGNahbtsiqItf
	l6XhFSw/95fPgkyc7UBVERz0GO9hi0Uk3zEklNGi9hlcLALJG07s+5GreWPDQ7J+62TN0TpZfOHYi
	pMmsR0vTyQL179WiFM4htWLtESCW4316dZ65RZmvZVo4oCWD2O+leZ91zgp11u21ds+iMNdLpe7l1
	jGjzgKfGqo+rG7dLf39ubxlTvJdowjEgXRfL3k/FgdKhQGJ4KeQDII/BkJpnVEMe4LpRmj47hbKEk
	f3Kw3pZD5pI3/wL50pnuB32FiGWO0ZsMCg4+aYbT2OkFJRgAqMgOM5jN8/Kw4Ht5w1J+nMQ4TuiQJ
	3y9U7LQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwwB-00000000E9m-1sly;
	Fri, 11 Dec 2026 09:29:11 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbww1-00000000DtN-3Cvh;
	Fri, 11 Dec 2026 09:29:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=zSQ/LYnc4ajcZT7JqQpYJT5nK4cPUhiv4hICGoGW0Eg=; b=kq2mM4ixtZyMDIecwmOstkqWs1
	/2wHQ6NdLQ4IdM7hP0IhagavA2bJubxPcWKSnDiAEGb6kMz/lNj/hoBurtTUv9TJl5AN6ZE47Onns
	SpWHwySKyVOY9K/dcfZ0IxGljxN0iqKGcYez0pjeGz0CjTSwdaYE5kVaorlNLkBSyLq5J8fGZjn+8
	ZgErr3FT4Tf+ZNJf8hTShTxf2QWgxw6QNK20MOF1zpR2GHL6JNPnhuAzaEBdoNUml8YRxED58zWC2
	X7xpg3KxbcDLXHRhHrLDnhPg2XEDk3Q24vYQCZnc3qYOmWJb6P+RB1RVbr5ao9PJNP42aUBkfd/3A
	uyWi/qcw==;
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwvw-00000002T8Z-3EvC;
	Fri, 11 Dec 2026 09:29:00 +0000
X-UUID: 41e8b650f54511f1a170bf5142e12a73-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=zSQ/LYnc4ajcZT7JqQpYJT5nK4cPUhiv4hICGoGW0Eg=;
	b=o3i15vWt/a/LCHDCKTpRm7jOgGDSjBe8cg+5B+P7BDkx77pNHqE2d1QcqfmhNqQ3zy1sbpF1bPI8z9JOmw28e29FF47TSrrxUj4/PhbPP1dc6gANeI/Nxuu6UnrWa32DAIRLepHRGMV8af+bVTKCcJZbrhPKkFagWc1HGJPwgt4=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:2ec6bf3b-3691-4f77-8ad9-95301bd089e5,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:2444accc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 41e8b650f54511f1a170bf5142e12a73-20261211
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw02.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 772492864; Fri, 11 Dec 2026 02:28:43 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 17:28:40 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 17:28:40 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Vinod Koul <vkoul@kernel.org>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 11/12] soundwire: mediatek: add platform driver
Date: Fri, 11 Dec 2026 17:27:45 +0800
Message-ID: <20261211092750.47819-12-trevor.wu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261211092750.47819-1-trevor.wu@mediatek.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_092857_235942_5AB9C5B5 
X-CRM114-Status: GOOD (  26.59  )
X-Spam-Score: -0.2 (/)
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the probing of the controller from its ACPI description, its
removal, and the platform driver.

The SoundWire top registers are part of the AFE register space, so
the driver looks up the AFE device by its ACPI HID (NVDA9022) and uses
the regmap of the AFE driver rather than mapping the window a second
time. The probe is deferred until the AFE driver has bound and
registered its regmap.
The name of the AFE device is also passed to the machine driver as the
platform name.

NVDA9100 is the ACPI HID that the platform firmware uses for the
SoundWire manager.

Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 drivers/soundwire/mediatek/mtk-sdw.c | 227 +++++++++++++++++++++++++++
 drivers/soundwire/mediatek/mtk-sdw.h |   2 +
 2 files changed, 229 insertions(+)

diff --git a/drivers/soundwire/mediatek/mtk-sdw.c b/drivers/soundwire/mediatek/mtk-sdw.c
index fb564f89768f..3c879b28ac64 100644
--- a/drivers/soundwire/mediatek/mtk-sdw.c
+++ b/drivers/soundwire/mediatek/mtk-sdw.c
@@ -6,9 +6,13 @@
  * Author: Trevor Wu <trevor.wu@mediatek.com>
  */
 
+#include <linux/acpi.h>
 #include <linux/bitops.h>
+#include <linux/interrupt.h>
+#include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
+#include <linux/regmap.h>
 #include <linux/soundwire/sdw.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
@@ -915,3 +919,226 @@ static int mtk_sdw_parse_acpi_scd_props(struct mtk_sdw *mst)
 
 	return 0;
 }
+
+static void mtk_sdw_put_afe(void *data)
+{
+	put_device(data);
+}
+
+/*
+ * The SoundWire top registers live in the AFE register space, so share the
+ * regmap of the AFE driver instead of mapping the same window a second time.
+ */
+static int mtk_sdw_get_afe(struct mtk_sdw *mst)
+{
+	struct device *dev = mst->dev;
+	struct acpi_device *adev;
+	struct device *afe_dev;
+
+	adev = acpi_dev_get_first_match_dev(MTK_SDW_AFE_HID, NULL, -1);
+	if (!adev)
+		return dev_err_probe(dev, -ENODEV, "AFE %s not found\n",
+				     MTK_SDW_AFE_HID);
+
+	afe_dev = bus_find_device_by_acpi_dev(&platform_bus_type, adev);
+	acpi_dev_put(adev);
+	if (!afe_dev)
+		return dev_err_probe(dev, -EPROBE_DEFER,
+				     "AFE device not created yet\n");
+
+	if (devm_add_action_or_reset(dev, mtk_sdw_put_afe, afe_dev))
+		return -ENOMEM;
+
+	/* The regmap exists before the AFE driver has finished its probe */
+	if (!device_is_bound(afe_dev))
+		return dev_err_probe(dev, -EPROBE_DEFER,
+				     "AFE driver not bound yet\n");
+
+	mst->afe_regmap = dev_get_regmap(afe_dev, "afe");
+	if (!mst->afe_regmap)
+		return dev_err_probe(dev, -EPROBE_DEFER,
+				     "AFE regmap not ready\n");
+
+	if (!device_link_add(dev, afe_dev, DL_FLAG_AUTOREMOVE_CONSUMER))
+		return dev_err_probe(dev, -EINVAL,
+				     "failed to link to AFE\n");
+
+	mst->afe_dev = afe_dev;
+
+	return 0;
+}
+
+static int mtk_sdw_probe_controller(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct mtk_sdw *mst;
+	int enabled_links = 0;
+	int i = 0;
+	int ret;
+
+	mst = devm_kzalloc(dev, sizeof(*mst), GFP_KERNEL);
+	if (!mst)
+		return -ENOMEM;
+
+	mtk_init_sdw_master(mst);
+
+	mst->dev = dev;
+	mutex_init(&mst->afe_lock);
+	platform_set_drvdata(pdev, mst);
+
+	ret = mtk_sdw_get_afe(mst);
+	if (ret)
+		return ret;
+
+	ret = mtk_sdw_parse_acpi_scd_props(mst);
+	if (ret)
+		return ret;
+
+	ret = mtk_sdw_clk_ops_select(mst, mst->hw_ver);
+	if (ret)
+		return ret;
+
+	ret = mtk_sdw_top_init(&mst->top, dev, mst->afe_regmap,
+			       mst->hw_ver);
+	if (ret) {
+		dev_err(dev, "failed to init sdw top, ret %d\n", ret);
+		goto err;
+	}
+
+	for (i = 0; i < mst->num_links; i++) {
+		int irq;
+		struct mtk_sdw_core *core = &mst->links[i].core;
+
+		if (!(mst->controller_list & BIT(i))) {
+			dev_dbg(dev, "link %d: not described, skipping\n", i);
+			mst->controller_en_list &= ~BIT(i);
+			continue;
+		}
+
+		irq = platform_get_irq(pdev, i);
+		if (irq < 0) {
+			ret = irq;
+			goto err;
+		}
+		mst->links[i].ip_idx = i;
+
+		ret = mtk_sdw_parse_link_subprops(mst, i);
+		if (ret)
+			goto err;
+
+		/*
+		 * mtk_sdw_link_enabled() already checks dev_count, so a
+		 * described controller with no peripherals in its
+		 * acpi-scd-dev-list is skipped here too.
+		 */
+		if (!mtk_sdw_link_enabled(mst, i)) {
+			dev_dbg(dev,
+				"link %d: disabled or no devices, skipping bring-up\n",
+				i);
+			continue;
+		}
+
+		core->regs = devm_platform_ioremap_resource(pdev, i);
+		if (IS_ERR(core->regs)) {
+			ret = PTR_ERR(core->regs);
+			goto err;
+		}
+
+		ret = devm_request_irq(dev, irq, mtk_sdw_core_irq, 0,
+				       dev_name(dev), core);
+		if (ret) {
+			dev_err(dev, "IP%d: request_irq failed: %d\n", i, ret);
+			goto err;
+		}
+
+		ret = mtk_sdw_link_init(mst, i);
+		if (ret)
+			goto err;
+	}
+
+	ret = mtk_sdw_register_dais(mst);
+	if (ret) {
+		dev_err(dev, "failed to register DAIs: %d\n", ret);
+		goto err;
+	}
+
+	for (i = 0; i < mst->num_links; i++)
+		if (mtk_sdw_link_enabled(mst, i))
+			enabled_links++;
+
+	dev_info(dev, "MediaTek SoundWire ready, %d link(s), %d DAI(s)\n",
+		 enabled_links, mst->num_dais);
+
+	return 0;
+
+err:
+	while (--i >= 0) {
+		if (!mtk_sdw_link_enabled(mst, i))
+			continue;
+		mtk_sdw_link_deinit(mst, i);
+	}
+
+	return ret;
+}
+
+static int mtk_sdw_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct mtk_sdw *mst;
+	int i, ret;
+
+	ret = mtk_sdw_probe_controller(pdev);
+	if (ret) {
+		dev_err(dev, "failed to probe_controller %d\n", ret);
+		return ret;
+	}
+
+	mst = platform_get_drvdata(pdev);
+
+	ret = mtk_sdw_register_machine(mst);
+	if (ret) {
+		for (i = mst->num_links - 1; i >= 0; i--) {
+			if (!mtk_sdw_link_enabled(mst, i))
+				continue;
+			mtk_sdw_link_deinit(mst, i);
+		}
+
+		return ret;
+	}
+
+	return 0;
+}
+
+static void mtk_sdw_remove(struct platform_device *pdev)
+{
+	struct mtk_sdw *mst = platform_get_drvdata(pdev);
+	int i;
+
+	if (mst->mach_dev)
+		platform_device_unregister(mst->mach_dev);
+	for (i = mst->num_links - 1; i >= 0; i--) {
+		if (!mtk_sdw_link_enabled(mst, i))
+			continue;
+		mtk_sdw_link_deinit(mst, i);
+	}
+}
+
+static const struct acpi_device_id mtk_sdw_acpi_match[] = {
+	{ "NVDA9100", 0 },
+	{ }
+};
+MODULE_DEVICE_TABLE(acpi, mtk_sdw_acpi_match);
+
+static struct platform_driver mtk_sdw_driver = {
+	.probe  = mtk_sdw_probe,
+	.remove = mtk_sdw_remove,
+	.driver = {
+		.name             = "mtk-soundwire",
+		.acpi_match_table = mtk_sdw_acpi_match,
+	},
+};
+module_platform_driver(mtk_sdw_driver);
+
+MODULE_DESCRIPTION("MediaTek SoundWire master");
+MODULE_AUTHOR("Trevor Wu <trevor.wu@mediatek.com>");
+MODULE_LICENSE("GPL");
diff --git a/drivers/soundwire/mediatek/mtk-sdw.h b/drivers/soundwire/mediatek/mtk-sdw.h
index 7ccb3101d234..cf90b8b28fd0 100644
--- a/drivers/soundwire/mediatek/mtk-sdw.h
+++ b/drivers/soundwire/mediatek/mtk-sdw.h
@@ -19,6 +19,8 @@ enum mtk_sdw_clk_domain {
 
 #define SDW_DEFAULT_CH_PER_PDI 2
 
+#define MTK_SDW_AFE_HID "NVDA9022"
+
 #define SDW_DEFAULT_MCLK_CLK_FREQ       (24576000)
 
 struct mtk_sdw_dai {
-- 
2.45.2


