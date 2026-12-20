Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB8F606A325
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 10:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lNq8/Akc;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=aMQNEhxm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CZeq7fGK/lV5YtpzfJHbbVgFFohnZ3CzlW3itpAnpnA=; b=lNq8/AkcbCRmYTtyutHMC33u62
	Bfd2spPy2Ra78mbxPkfao+K5t+u2X9Sr9Kd9SHhYhwkvCwlvYF/Mur3/ppI15uDZ1p8hLsBbk4Ry/
	GhNq1aEWS5GyM0exuF24/HtlaESZ09s8oah/ws95vjyR4x1zXspfVf3+PaczRMffGNGJEDN64ddLJ
	PBYklY8fNiQbnqaDRpNR1DxOXRxTKAFOyd+7Xrije2RURmxKCCa0aQtIITcC5WlxqK9FPLC0Uprnp
	2IEzKuCJ3/82OywDhjq25AvaI7Y+4fCRXPn1JAhZ7oY4J5Q/dpOQ2ztvWWT437aUU2PkLZOlDOTW/
	hCLox5oA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDkQ-000000060De-44m4;
	Sun, 20 Dec 2026 10:02:34 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDj6-00000005z25-1nOg;
	Sun, 20 Dec 2026 10:01:22 +0000
X-UUID: 47d2e932fc5c11f1a36277631523a8d6-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=CZeq7fGK/lV5YtpzfJHbbVgFFohnZ3CzlW3itpAnpnA=;
	b=aMQNEhxmPTdNFBiJUH9FI442WJi34qKhJVDfgFKkWL0H+oVBILe/R60b3NGBIoplrkU2mZlsDH6TeqzqaJBK42YqmoyDeXMgghpCzfa5vsUKAvF8i7nP0pnFBaroTd5vlUU5hAwpXAHrtTI4tvZTf66urpXvTYSleegVvmolZkE=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:8c86ed44-f1b5-413e-91ba-228d81873942,IP:0,U
	RL:0,TC:0,Content:0,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:44df9e5d-015b-4567-a751-877975c3a545,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 47d2e932fc5c11f1a36277631523a8d6-20261220
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw01.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 2055330110; Sun, 20 Dec 2026 03:01:09 -0700
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:06 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:05 +0800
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
Subject: [PATCH 20/34] media: mediatek: vcodec: synchronize decoder IPI instance lifetime
Date: Sun, 20 Dec 2026 18:00:14 +0800
Message-ID: <20261220100028.2627682-21-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_020114_083729_70811EC6 
X-CRM114-Status: GOOD (  15.15  )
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

Keep dev_ctx_lock held from decoder IPI instance validation through the
last callback access. Releasing the lock immediately after the lookup
permits context teardown to free an instance while its ACK handler is still
using it.

Publish and clear vpu_inst under the same lock. Clear it on both IPI
registration failures, message-send or VSI validation failure, and after
deinit, so late callbacks cannot find a freed instance. Keep firmware
operations outside the lock.

Fixes: 590577a4e525 ("[media] vcodec: mediatek: Add Mediatek V4L2 Video Decoder Driver")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../mediatek/vcodec/decoder/vdec_vpu_if.c     | 36 ++++++++++++++-----
 1 file changed, 28 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c
index e11aa0f8018b..ccc39c248242 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c
@@ -100,17 +100,15 @@ static void handle_get_param_msg_ack(const struct vdec_vpu_ipi_get_param_ack *ms
 static bool vpu_dec_check_ap_inst(struct mtk_vcodec_dec_dev *dec_dev, struct vdec_vpu_inst *vpu)
 {
 	struct mtk_vcodec_dec_ctx *ctx;
-	unsigned long flags;
 	int ret = false;
 
-	spin_lock_irqsave(&dec_dev->dev_ctx_lock, flags);
+	lockdep_assert_held(&dec_dev->dev_ctx_lock);
 	list_for_each_entry(ctx, &dec_dev->ctx_list, list) {
 		if (!IS_ERR_OR_NULL(ctx) && ctx->vpu_inst == vpu) {
 			ret = true;
 			break;
 		}
 	}
-	spin_unlock_irqrestore(&dec_dev->dev_ctx_lock, flags);
 
 	return ret;
 }
@@ -130,6 +128,7 @@ static void vpu_dec_ipi_handler(void *data, unsigned int len, void *priv)
 	struct mtk_vcodec_dec_dev *dec_dev;
 	const struct vdec_vpu_ipi_ack *msg = data;
 	struct vdec_vpu_inst *vpu;
+	unsigned long flags;
 
 	if (!data || !priv || len < sizeof(*msg))
 		return;
@@ -141,10 +140,11 @@ static void vpu_dec_ipi_handler(void *data, unsigned int len, void *priv)
 		return;
 	}
 
+	spin_lock_irqsave(&dec_dev->dev_ctx_lock, flags);
 	if (!vpu_dec_check_ap_inst(dec_dev, vpu)) {
 		pr_err(MTK_DBG_V4L2_STR "invalid decoder instance for message id 0x%x\n",
 		       msg->msg_id);
-		return;
+		goto out_unlock;
 	}
 
 	if (msg->msg_id < VPU_IPIMSG_DEC_INIT_ACK ||
@@ -190,6 +190,8 @@ static void vpu_dec_ipi_handler(void *data, unsigned int len, void *priv)
 
 error:
 	vpu->signaled = 1;
+out_unlock:
+	spin_unlock_irqrestore(&dec_dev->dev_ctx_lock, flags);
 }
 
 static int vcodec_vpu_send_msg(struct vdec_vpu_inst *vpu, void *msg, int len)
@@ -251,18 +253,21 @@ int vpu_dec_init(struct vdec_vpu_inst *vpu)
 {
 	struct vdec_ap_ipi_init msg = { };
 	size_t msg_size = offsetof(struct vdec_ap_ipi_init, shared_iova);
+	unsigned long flags;
 	int err;
 
 	mutex_init(&vpu->ipi_mutex);
 	init_waitqueue_head(&vpu->wq);
 	vpu->handler = vpu_dec_ipi_handler;
+	spin_lock_irqsave(&vpu->ctx->dev->dev_ctx_lock, flags);
 	vpu->ctx->vpu_inst = vpu;
+	spin_unlock_irqrestore(&vpu->ctx->dev->dev_ctx_lock, flags);
 
 	err = mtk_vcodec_fw_ipi_register(vpu->ctx->dev->fw_handler, vpu->id,
 					 vpu->handler, "vdec", vpu->ctx->dev);
 	if (err) {
 		mtk_vdec_err(vpu->ctx, "vpu_ipi_register fail status=%d", err);
-		return err;
+		goto err_clear_inst;
 	}
 
 	if (vpu->ctx->dev->vdec_pdata->hw_arch == MTK_VDEC_LAT_SINGLE_CORE) {
@@ -271,7 +276,7 @@ int vpu_dec_init(struct vdec_vpu_inst *vpu)
 						 "vdec", vpu->ctx->dev);
 		if (err) {
 			mtk_vdec_err(vpu->ctx, "vpu_ipi_register core fail status=%d", err);
-			return err;
+			goto err_clear_inst;
 		}
 	}
 
@@ -286,13 +291,22 @@ int vpu_dec_init(struct vdec_vpu_inst *vpu)
 	mtk_vdec_debug(vpu->ctx, "vdec_inst=%p", vpu);
 
 	err = vcodec_vpu_send_msg(vpu, (void *)&msg, msg_size);
+	if (err)
+		goto err_clear_inst;
 
 	if (IS_ERR_OR_NULL(vpu->vsi)) {
 		mtk_vdec_err(vpu->ctx, "invalid vdec vsi, status=%d", err);
-		return -EINVAL;
+		err = -EINVAL;
+		goto err_clear_inst;
 	}
 
 	mtk_vdec_debug(vpu->ctx, "- ret=%d", err);
+	return 0;
+
+err_clear_inst:
+	spin_lock_irqsave(&vpu->ctx->dev->dev_ctx_lock, flags);
+	vpu->ctx->vpu_inst = NULL;
+	spin_unlock_irqrestore(&vpu->ctx->dev->dev_ctx_lock, flags);
 	return err;
 }
 
@@ -361,7 +375,13 @@ int vpu_dec_core_end(struct vdec_vpu_inst *vpu)
 
 int vpu_dec_deinit(struct vdec_vpu_inst *vpu)
 {
-	return vcodec_send_ap_ipi(vpu, AP_IPIMSG_DEC_DEINIT);
+	unsigned long flags;
+	int err = vcodec_send_ap_ipi(vpu, AP_IPIMSG_DEC_DEINIT);
+
+	spin_lock_irqsave(&vpu->ctx->dev->dev_ctx_lock, flags);
+	vpu->ctx->vpu_inst = NULL;
+	spin_unlock_irqrestore(&vpu->ctx->dev->dev_ctx_lock, flags);
+	return err;
 }
 
 int vpu_dec_reset(struct vdec_vpu_inst *vpu)

