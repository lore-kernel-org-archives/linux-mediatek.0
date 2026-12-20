Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C837606A683
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 10:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VvxPLoZb;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Eb+2Dc0K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bkjZHiQCytoPVG/dK1yjori3SIAyAoDLBL5qs8sgDY4=; b=VvxPLoZbMV88qBxNGDfYM7uS99
	askMjVtE+AWmNo1QSe6EE1DeF9VEC8sVuFSxUgiBCUcbMquSmSpk5r9G0vpPDSs2cEb0r77ionIjv
	FivctHSe1m/t++4dV9Bu41SPKB8zWEqcS9I5CX7MvY6IWtG+JvnuOCJL03qxSnJiIffDdV4BDIU2H
	UgbvV9GL0Up+wCh8UwvIRJUsTFSmHEGL0l8vp7j181kcFrcSrCNwj+NKXQl9PO9ksd/DvnnUpTyFn
	KvKZKFWZBhbMSakp3jUlrjYfgu4V4appUKfUM6qAZpARXJJ1wm2z23g9MJWAsL6vkGPRQulkGDMYP
	P/K8aSSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDlH-00000006120-3WoK;
	Sun, 20 Dec 2026 10:03:27 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDjd-00000005zaC-2J3D;
	Sun, 20 Dec 2026 10:01:56 +0000
X-UUID: 55732084fc5c11f1a170bf5142e12a73-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=bkjZHiQCytoPVG/dK1yjori3SIAyAoDLBL5qs8sgDY4=;
	b=Eb+2Dc0K8AiQAsLbHwS7yAhov5VtW+939oXiKttggIyYXkgG4a6iQMvGLxHzPSc7P7/Y3oX5mT9pXPQMnrViuAg2SPBwmIcMr1xAJURXGnLii8XUuu7qPDSrec78qvYiy3WbSBDbV7BkiCGqdc/kT6qvSRoC+iQMzmhkhXzng7s=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:9600fbf8-c6ab-49ff-ada9-11b4e72ddd08,IP:0,U
	RL:0,TC:0,Content:0,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:1ae09e5d-015b-4567-a751-877975c3a545,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 55732084fc5c11f1a170bf5142e12a73-20261220
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1418017560; Sun, 20 Dec 2026 03:01:32 -0700
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:29 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:28 +0800
From: Kyrie Wu <kyrie.wu@mediatek.com>
To: Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Sakari Ailus
	<sakari.ailus@linux.intel.com>, Laurent Pinchart
	<laurent.pinchart@ideasonboard.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Tiffany Lin <tiffany.lin@mediatek.com>, Andrew-CT Chen
	<andrew-ct.chen@mediatek.com>, Yunfei Dong <yunfei.dong@mediatek.com>,
	Minghsiu Tsai <minghsiu.tsai@mediatek.com>, Houlong Wei
	<houlong.wei@mediatek.com>, Nathan Chancellor <nathan@kernel.org>, "Nick
 Desaulniers" <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, Nicolas Dufresne
	<nicolas.dufresne@collabora.com>, Kyrie Wu <kyrie.wu@mediatek.com>, "Hans
 Verkuil" <hverkuil+cisco@kernel.org>, Sebastian Fricke
	<sebastian.fricke@collabora.com>, Guangshuo Li <lgs201920130244@gmail.com>,
	Michael Bommarito <michael.bommarito@gmail.com>, Haoxiang Li
	<lihaoxiang@isrc.iscas.ac.cn>, Qianfeng Rong <rongqianfeng@vivo.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>, Alexandre Courbot
	<acourbot@chromium.org>, Xiaoyong Lu <xiaoyong.lu@mediatek.com>, George Sun
	<george.sun@mediatek.com>, <linux-remoteproc@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-media@vger.kernel.org>,
	<llvm@lists.linux.dev>
Subject: [PATCH 33/34] media: mediatek: vcodec: synchronize decoder hardware child publication and removal
Date: Sun, 20 Dec 2026 18:00:27 +0800
Message-ID: <20261220100028.2627682-34-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_020145_729139_5583BD60 
X-CRM114-Status: GOOD (  20.43  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Publish decoder child hardware only after register mapping, clock, runtime
PM and IRQ setup succeed. Pin the parent V4L2 state before setup, defer
until its lifetime reference is initialized and balance the reference on
every failure.

Serialize child publication with parent shutdown and reject publication
after removal or into an occupied slot. On child removal, quiesce all
decoder contexts, detach the hardware slot and bitmap, remove its IRQ
handler and then release the parent reference before child devres is freed.

Use the normal parent and child platform lifecycle without Android
component integration.

Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../vcodec/decoder/mtk_vcodec_dec_drv.c       |   1 +
 .../vcodec/decoder/mtk_vcodec_dec_drv.h       |   2 +
 .../vcodec/decoder/mtk_vcodec_dec_hw.c        | 107 +++++++++++-------
 3 files changed, 71 insertions(+), 39 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
index 68e445f7b62c..2d8752b7e81d 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
@@ -514,6 +514,7 @@ static int mtk_vcodec_probe(struct platform_device *pdev)
 	ret = v4l2_device_register(&pdev->dev, &dev->v4l2_dev);
 	if (ret)
 		goto err_fw;
+	WRITE_ONCE(dev->lifetime_initialized, true);
 	platform_set_drvdata(pdev, dev);
 
 	ret = mtk_vcodec_init_dec_resources(dev);
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.h b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.h
index 8a89fa588eb5..1dd498efda85 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.h
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.h
@@ -297,6 +297,7 @@ struct mtk_vcodec_dec_ctx {
  * @dbgfs_initialized: debugfs entries require removal
  * @pm_enabled: runtime PM requires disabling
  * @video_registered: video registration succeeded; release belongs to V4L2
+ * @lifetime_initialized: V4L2 reference initialized before child publication
  * @chip_model: used to distinguish platforms and select the correct codec configuration values
  */
 struct mtk_vcodec_dec_dev {
@@ -348,6 +349,7 @@ struct mtk_vcodec_dec_dev {
 	bool dbgfs_initialized;
 	bool pm_enabled;
 	bool video_registered;
+	bool lifetime_initialized;
 };
 
 static inline struct mtk_vcodec_dec_ctx *fh_to_dec_ctx(struct v4l2_fh *fh)
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_hw.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_hw.c
index 8fbc9289c795..91aac4829e1b 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_hw.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_hw.c
@@ -99,6 +99,8 @@ static irqreturn_t mtk_vdec_hw_irq_handler(int irq, void *priv)
 					VDEC_IRQ_CFG_REG;
 
 	ctx = mtk_vcodec_get_curr_ctx(dev->main_dev, dev->hw_idx);
+	if (!ctx)
+		return IRQ_HANDLED;
 
 	/* check if HW active or not */
 	cg_status = readl(dev->reg_base[VDEC_HW_SYS] + VDEC_HW_ACTIVE_ADDR);
@@ -153,74 +155,101 @@ static int mtk_vdec_hw_probe(struct platform_device *pdev)
 	struct mtk_vdec_hw_dev *subdev_dev;
 	struct mtk_vcodec_dec_dev *main_dev;
 	const struct of_device_id *of_id;
-	int hw_idx;
-	int ret;
+	int hw_idx, ret;
 
-	if (!dev->parent) {
-		dev_err(dev, "no parent for hardware devices.\n");
+	if (!dev->parent)
 		return -ENODEV;
-	}
-
 	main_dev = dev_get_drvdata(dev->parent);
-	if (!main_dev) {
-		dev_err(dev, "failed to get parent driver data");
-		return -EINVAL;
+	if (!main_dev || !READ_ONCE(main_dev->lifetime_initialized))
+		return -EPROBE_DEFER;
+	mutex_lock(&main_dev->dev_mutex);
+	if (main_dev->removed) {
+		mutex_unlock(&main_dev->dev_mutex);
+		return -ENODEV;
 	}
+	v4l2_device_get(&main_dev->v4l2_dev);
+	mutex_unlock(&main_dev->dev_mutex);
 
 	subdev_dev = devm_kzalloc_obj(dev, *subdev_dev);
-	if (!subdev_dev)
-		return -ENOMEM;
-
+	if (!subdev_dev) {
+		ret = -ENOMEM;
+		goto err_put;
+	}
 	subdev_dev->plat_dev = pdev;
-	ret = mtk_vcodec_init_dec_clk(pdev, &subdev_dev->pm);
-	if (ret)
-		return ret;
-
-	ret = devm_pm_runtime_enable(&pdev->dev);
-	if (ret)
-		return ret;
+	subdev_dev->main_dev = main_dev;
+	subdev_dev->dec_irq = -1;
 
 	of_id = of_match_device(mtk_vdec_hw_match, dev);
 	if (!of_id) {
-		dev_err(dev, "Can't get vdec subdev id.\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_put;
 	}
-
 	hw_idx = (enum mtk_vdec_hw_id)(uintptr_t)of_id->data;
 	if (hw_idx >= MTK_VDEC_HW_MAX) {
-		dev_err(dev, "Hardware index %d not correct.\n", hw_idx);
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_put;
 	}
-
-	main_dev->subdev_dev[hw_idx] = subdev_dev;
 	subdev_dev->hw_idx = hw_idx;
-	subdev_dev->main_dev = main_dev;
 	subdev_dev->reg_base[VDEC_HW_SYS] = main_dev->reg_base[VDEC_HW_SYS];
 	subdev_dev->reg_base[VDEC_HW_XPC] = main_dev->reg_base[VDEC_HW_MISC];
-	set_bit(subdev_dev->hw_idx, main_dev->subdev_bitmap);
-
+	subdev_dev->reg_base[VDEC_HW_MISC] =
+		devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(subdev_dev->reg_base[VDEC_HW_MISC])) {
+		ret = PTR_ERR(subdev_dev->reg_base[VDEC_HW_MISC]);
+		goto err_put;
+	}
+	ret = mtk_vcodec_init_dec_clk(pdev, &subdev_dev->pm);
+	if (ret)
+		goto err_put;
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		goto err_put;
 	if (IS_SUPPORT_VDEC_HW_IRQ(hw_idx)) {
 		ret = mtk_vdec_hw_init_irq(subdev_dev);
 		if (ret)
-			return ret;
+			goto err_put;
 	}
 
-	subdev_dev->reg_base[VDEC_HW_MISC] =
-		devm_platform_ioremap_resource(pdev, 0);
-	if (IS_ERR((__force void *)subdev_dev->reg_base[VDEC_HW_MISC])) {
-		ret = PTR_ERR((__force void *)subdev_dev->reg_base[VDEC_HW_MISC]);
-		return ret;
+	mutex_lock(&main_dev->dev_mutex);
+	if (main_dev->removed || main_dev->subdev_dev[hw_idx]) {
+		ret = main_dev->removed ? -ENODEV : -EBUSY;
+		mutex_unlock(&main_dev->dev_mutex);
+		goto err_put;
 	}
-
-	if (!main_dev->subdev_prob_done)
-		main_dev->subdev_prob_done = mtk_vdec_hw_prob_done;
-
+	main_dev->subdev_dev[hw_idx] = subdev_dev;
+	set_bit(hw_idx, main_dev->subdev_bitmap);
+	main_dev->subdev_prob_done = mtk_vdec_hw_prob_done;
 	platform_set_drvdata(pdev, subdev_dev);
+	mutex_unlock(&main_dev->dev_mutex);
 	return 0;
+
+err_put:
+	v4l2_device_put(&main_dev->v4l2_dev);
+	return ret;
+}
+
+static void mtk_vdec_hw_remove(struct platform_device *pdev)
+{
+	struct mtk_vdec_hw_dev *hw = platform_get_drvdata(pdev);
+	struct mtk_vcodec_dec_dev *main_dev = hw->main_dev;
+
+	/* All contexts share the child hardware and must stop before devres. */
+	mtk_vcodec_dec_shutdown(main_dev);
+	mutex_lock(&main_dev->dev_mutex);
+	main_dev->subdev_dev[hw->hw_idx] = NULL;
+	clear_bit(hw->hw_idx, main_dev->subdev_bitmap);
+	if (bitmap_empty(main_dev->subdev_bitmap, MTK_VDEC_HW_MAX))
+		main_dev->subdev_prob_done = NULL;
+	platform_set_drvdata(pdev, NULL);
+	mutex_unlock(&main_dev->dev_mutex);
+	if (IS_SUPPORT_VDEC_HW_IRQ(hw->hw_idx))
+		devm_free_irq(&pdev->dev, hw->dec_irq, hw);
+	v4l2_device_put(&main_dev->v4l2_dev);
 }
 
 static struct platform_driver mtk_vdec_driver = {
 	.probe	= mtk_vdec_hw_probe,
+	.remove = mtk_vdec_hw_remove,
 	.driver	= {
 		.name	= "mtk-vdec-comp",
 		.of_match_table = mtk_vdec_hw_match,

