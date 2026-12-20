Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C87E6606A32F
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 10:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hbQL97Gs;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=u+jAQy9O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=L+mX2Xl8KIUgRAXYE8a+93Grhu/SF3w3ya8Cg+VLsQ8=; b=hbQL97Gset1G97Z0lh8LBNXu3p
	8n0h1OHduXyEPCedPvmdlxXGGR1H84zo+BiUlEzLxJ0tS9utKdWFuTYOMq6Cj2Ynv+NcqqumDeBC5
	+HEQDbFtwzfXlS3fYftXvJQp4WUUL37fOQ2ROfQ0u6DowBqTvUVpSSDtK0s67/lthbAT7AOJQPftw
	ojDGLhS64a5N0AXSSAREzPO8cfSiplmKRUt0HbQcc8HlQ3bZoXs0NwmVQtjawZqxy0LmqZQzF/i6q
	PTcSdx82U0y+SQrq5cY0HGzZtVy6aXTKe1Z6QC3h0xsNJyBFRVYtkEtmd+ShxUMXqeNAxPXbqf/6f
	O9izESNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDyJ-000000062VD-2FgD;
	Sun, 20 Dec 2026 10:16:55 +0000
Received: from [216.200.240.185] (helo=mailgw02.mediatek.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDy7-000000062FP-3R66;
	Sun, 20 Dec 2026 10:16:45 +0000
X-UUID: 4af37ff0fc5c11f1a170bf5142e12a73-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=L+mX2Xl8KIUgRAXYE8a+93Grhu/SF3w3ya8Cg+VLsQ8=;
	b=u+jAQy9OV1dt70XY7CiF90WqVNOHkfoaL8q5vZti0QUGEy6NtgXdSgemzJp9sookFY8DmvZH9PG6O0lmtIkuCsox0oTHqqdtnL+I76gwbPGnsvvhhHmxQHy+deIniSjTcM5LqgKeulL4gmu3WVdBYTB6KtCT8wPHHs+17sMf4OA=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:069fbf9e-8aec-450b-b97f-5821a069d74d,IP:0,U
	RL:0,TC:0,Content:-25,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:-50
X-CID-META: VersionHash:d36851b,CLOUDID:7d172b22-bdbe-4947-90a2-b6d10ffcbddc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4af37ff0fc5c11f1a170bf5142e12a73-20261220
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 142078515; Sun, 20 Dec 2026 03:01:14 -0700
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:11 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:10 +0800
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
Subject: [PATCH 23/34] media: mediatek: vcodec: separate runtime firmware release from final teardown
Date: Sun, 20 Dec 2026 18:00:17 +0800
Message-ID: <20261220100028.2627682-24-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_021643_877513_4EE08E8F 
X-CRM114-Status: GOOD (  19.73  )
X-Spam-Score: -1.3 (-)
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

Separate decoder last-context runtime release from final firmware provider
teardown. Preserve the existing final-release API and firmware-selection
callback while adding an optional runtime operation for adapters.

Track successful decoder loads, skip duplicate loads while legacy adapters
retain firmware, and reject operations after final teardown. Record
successfully registered IPI IDs for adapter cleanup. Use runtime release
after the last decoder context closes and final teardown on probe unwind
and device removal.

Adapters without the new operations retain their previous final-release
behavior until their follow-up patches add balanced runtime cleanup.
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../mediatek/vcodec/common/mtk_vcodec_fw.c    | 68 +++++++++++++++++--
 .../mediatek/vcodec/common/mtk_vcodec_fw.h    |  2 +
 .../vcodec/common/mtk_vcodec_fw_priv.h        |  9 +++
 .../vcodec/decoder/mtk_vcodec_dec_drv.c       |  6 +-
 4 files changed, 79 insertions(+), 6 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw.c b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw.c
index 962fb2a776f9..7eda25ee04fa 100644
--- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw.c
+++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw.c
@@ -21,6 +21,8 @@ EXPORT_SYMBOL_GPL(mtk_vcodec_fw_get_ipi);
 struct mtk_vcodec_fw *mtk_vcodec_fw_select(void *priv, enum mtk_vcodec_fw_use fw_use,
 					   mtk_vcodec_fw_init_func fw_init)
 {
+	struct mtk_vcodec_fw *fw;
+
 	if (!fw_init)
 		return ERR_PTR(-EINVAL);
 
@@ -29,19 +31,63 @@ struct mtk_vcodec_fw *mtk_vcodec_fw_select(void *priv, enum mtk_vcodec_fw_use fw
 		return ERR_PTR(-EINVAL);
 	}
 
-	return fw_init(priv, fw_use);
+	fw = fw_init(priv, fw_use);
+	if (!IS_ERR(fw))
+		fw->fw_use = fw_use;
+	return fw;
 }
 EXPORT_SYMBOL_GPL(mtk_vcodec_fw_select);
 
+void mtk_vcodec_fw_runtime_release(struct mtk_vcodec_fw *fw)
+{
+	if (IS_ERR_OR_NULL(fw) || fw->deinitialized ||
+	    fw->fw_use != DECODER || !fw->loaded)
+		return;
+
+	/* Legacy adapters retain firmware until their final release. */
+	if (!fw->ops->runtime_release)
+		return;
+
+	fw->ops->runtime_release(fw);
+	fw->loaded = false;
+}
+EXPORT_SYMBOL_GPL(mtk_vcodec_fw_runtime_release);
+
+void mtk_vcodec_fw_deinit(struct mtk_vcodec_fw *fw)
+{
+	if (IS_ERR_OR_NULL(fw) || fw->deinitialized)
+		return;
+
+	if (fw->ops->deinit) {
+		fw->ops->deinit(fw);
+	} else {
+		mtk_vcodec_fw_runtime_release(fw);
+		fw->ops->release(fw);
+	}
+	fw->loaded = false;
+	fw->deinitialized = true;
+}
+EXPORT_SYMBOL_GPL(mtk_vcodec_fw_deinit);
+
 void mtk_vcodec_fw_release(struct mtk_vcodec_fw *fw)
 {
-	fw->ops->release(fw);
+	mtk_vcodec_fw_deinit(fw);
 }
 EXPORT_SYMBOL_GPL(mtk_vcodec_fw_release);
 
 int mtk_vcodec_fw_load_firmware(struct mtk_vcodec_fw *fw)
 {
-	return fw->ops->load_firmware(fw);
+	int ret;
+
+	if (IS_ERR_OR_NULL(fw) || fw->deinitialized)
+		return -ENODEV;
+	if (fw->fw_use == DECODER && fw->loaded)
+		return 0;
+
+	ret = fw->ops->load_firmware(fw);
+	if (!ret)
+		fw->loaded = true;
+	return ret;
 }
 EXPORT_SYMBOL_GPL(mtk_vcodec_fw_load_firmware);
 
@@ -67,7 +113,21 @@ int mtk_vcodec_fw_ipi_register(struct mtk_vcodec_fw *fw, int id,
 			       mtk_vcodec_ipi_handler handler,
 			       const char *name, void *priv)
 {
-	return fw->ops->ipi_register(fw, id, handler, name, priv);
+	int ret;
+
+	if (IS_ERR_OR_NULL(fw) || fw->deinitialized)
+		return -ENODEV;
+	if (id < 0 || id >= MTK_VCODEC_MAX_IPIS)
+		return -EINVAL;
+
+	ret = fw->ops->ipi_register(fw, id, handler, name, priv);
+	if (!ret) {
+		if (handler)
+			set_bit(id, fw->registered_ipis);
+		else
+			clear_bit(id, fw->registered_ipis);
+	}
+	return ret;
 }
 EXPORT_SYMBOL_GPL(mtk_vcodec_fw_ipi_register);
 
diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw.h b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw.h
index 7428b5d6fe3c..4e4abdc9e3a0 100644
--- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw.h
+++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw.h
@@ -32,6 +32,8 @@ typedef void (*mtk_vcodec_ipi_handler) (void *data,
 struct mtk_vcodec_fw *mtk_vcodec_fw_select(void *priv, enum mtk_vcodec_fw_use fw_use,
 					   mtk_vcodec_fw_init_func fw_init);
 void mtk_vcodec_fw_release(struct mtk_vcodec_fw *fw);
+void mtk_vcodec_fw_runtime_release(struct mtk_vcodec_fw *fw);
+void mtk_vcodec_fw_deinit(struct mtk_vcodec_fw *fw);
 
 int mtk_vcodec_fw_load_firmware(struct mtk_vcodec_fw *fw);
 unsigned int mtk_vcodec_fw_get_vdec_capa(struct mtk_vcodec_fw *fw);
diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_priv.h b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_priv.h
index 710c83c871f4..8a0a778f88b6 100644
--- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_priv.h
+++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_fw_priv.h
@@ -3,7 +3,11 @@
 #ifndef _MTK_VCODEC_FW_PRIV_H_
 #define _MTK_VCODEC_FW_PRIV_H_
 
+#include <linux/bitmap.h>
+
 #include "mtk_vcodec_fw.h"
+
+#define MTK_VCODEC_MAX_IPIS 64
 #include "mtk_vcodec_fw_vcp.h"
 
 struct mtk_vcodec_dec_dev;
@@ -16,6 +20,9 @@ struct mtk_vcodec_fw {
 	struct mtk_scp *scp;
 	struct mtk_vcp *vcp;
 	enum mtk_vcodec_fw_use fw_use;
+	bool loaded;
+	bool deinitialized;
+	DECLARE_BITMAP(registered_ipis, MTK_VCODEC_MAX_IPIS);
 };
 
 struct mtk_vcodec_fw_ops {
@@ -29,6 +36,8 @@ struct mtk_vcodec_fw_ops {
 	int (*ipi_send)(struct mtk_vcodec_fw *fw, int id, void *buf,
 			unsigned int len, unsigned int wait);
 	void (*release)(struct mtk_vcodec_fw *fw);
+	void (*runtime_release)(struct mtk_vcodec_fw *fw);
+	void (*deinit)(struct mtk_vcodec_fw *fw);
 	struct device *(*get_fw_dev)(struct mtk_vcodec_fw *fw);
 };
 
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
index 83f7cd19cead..c18ea95595b5 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
@@ -317,6 +317,8 @@ static int fops_vcodec_release(struct file *file)
 	spin_lock_irqsave(&dev->dev_ctx_lock, flags);
 	list_del_init(&ctx->list);
 	spin_unlock_irqrestore(&dev->dev_ctx_lock, flags);
+	if (list_empty(&dev->ctx_list))
+		mtk_vcodec_fw_runtime_release(dev->fw_handler);
 	kfree(ctx);
 	mutex_unlock(&dev->dev_mutex);
 	return 0;
@@ -508,7 +510,7 @@ static int mtk_vcodec_probe(struct platform_device *pdev)
 	if (!dev->vdec_pdata->is_subdev_supported)
 		pm_runtime_disable(dev->pm.dev);
 err_dec_pm:
-	mtk_vcodec_fw_release(dev->fw_handler);
+	mtk_vcodec_fw_deinit(dev->fw_handler);
 	return ret;
 }
 
@@ -574,7 +576,7 @@ static void mtk_vcodec_dec_remove(struct platform_device *pdev)
 	v4l2_device_unregister(&dev->v4l2_dev);
 	if (!dev->vdec_pdata->is_subdev_supported)
 		pm_runtime_disable(dev->pm.dev);
-	mtk_vcodec_fw_release(dev->fw_handler);
+	mtk_vcodec_fw_deinit(dev->fw_handler);
 }
 
 static struct platform_driver mtk_vcodec_dec_driver = {

