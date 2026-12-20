Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B24606A335
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 10:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tTUKc9jU;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=GU6PAwHx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FHAF3PAFQEyKSwA8ADwmcyLEaEnXkk7GbHIXYOepEGY=; b=tTUKc9jUQNp1cCjQxpQGSI4K7A
	+r/dwlbfH8KjkhgLV0rbD26UOK+s+ecQUI3dPn1E9A4LgpJRL+rbX1qGCkXnqnytDMXm3kjTU+8jx
	w09S1DRetY0xSWsSt+JE6B4NHrllYnbKiL2pkr2jQER+sVmmrWnDKm38vEZbUQLC/psu69uHxJEH7
	CskpYZD+qbohkrMq1GfUZYh+PTWj8k08quhiFYswmtgaU64xZqnftVJ+zEKSAEnWiV5D4S7V2SMTd
	lo/934G3tMhlR56JR+bRG0YXx/wPkIRrJnyayh3ou/KfSEIr0SbhZTvG0yCFNv0dkTRGbomev+fe7
	a84rkkYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDjL-00000005zHG-2Jkb;
	Sun, 20 Dec 2026 10:01:27 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDit-00000005yaM-27p0;
	Sun, 20 Dec 2026 10:01:01 +0000
X-UUID: 3e669376fc5c11f1a170bf5142e12a73-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=FHAF3PAFQEyKSwA8ADwmcyLEaEnXkk7GbHIXYOepEGY=;
	b=GU6PAwHxGlAkcKAkuzLqRVdOlFxAsI0ji1LVGj6KXiMj1v1J2/V2Mj6gaQRAe5XeX4t2bbrT2BLQGuGrAl4YAG/y/lHH/V7mzT6RCrtDqiXTRPmq0vRBMRNrTyPSp+qrYmQnCVCtK/WWlCb7y6vbw3YDKvHVMzuehezVAPz+VAc=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:1fe0140d-61ff-4365-9fb0-4eb713b447eb,IP:0,U
	RL:0,TC:0,Content:0,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:afde9e5d-015b-4567-a751-877975c3a545,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3e669376fc5c11f1a170bf5142e12a73-20261220
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1950168177; Sun, 20 Dec 2026 03:00:53 -0700
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:00:51 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:00:49 +0800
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
Subject: [PATCH 11/34] media: mediatek: vcodec: reject missing active H264 references
Date: Sun, 20 Dec 2026 18:00:05 +0800
Message-ID: <20261220100028.2627682-12-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_020059_584473_8D008B82 
X-CRM114-Status: GOOD (  15.73  )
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

Clear every firmware DPB descriptor before filling H.264 references. The
decoder currently leaves stale address and field values in inactive entries
and continues when an active reference timestamp cannot be found.

Return -EINVAL for a missing active reference and propagate it through both
single-core parameter helpers and the LAT reference-list helper. Have both
CORE layouts use their existing error-completion path before submitting
firmware work. Preserve valid reference addresses, fields and
missing-reference diagnostics.

Validated with 100 extracted-path cases under ASan/UBSan: the baseline
fails 70 cases and the change passes all cases. Three AArch64 H.264 objects
compile without warning or error diagnostics. No hardware test was
performed.

Fixes: 06fa5f757dc5 ("media: mtk-vcodec: vdec: support stateless H.264 decoding")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../decoder/vdec/vdec_h264_req_common.c       | 16 +++++----
 .../decoder/vdec/vdec_h264_req_common.h       |  8 +++--
 .../vcodec/decoder/vdec/vdec_h264_req_if.c    |  7 ++--
 .../decoder/vdec/vdec_h264_req_multi_if.c     | 34 +++++++++++++------
 4 files changed, 42 insertions(+), 23 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.c
index 5ca20d75dc8e..887add366c14 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.c
@@ -43,9 +43,9 @@ void *mtk_vdec_h264_get_ctrl_ptr(struct mtk_vcodec_dec_ctx *ctx, int id)
 	return ctrl->p_cur.p;
 }
 
-void mtk_vdec_h264_fill_dpb_info(struct mtk_vcodec_dec_ctx *ctx,
-				 struct slice_api_h264_decode_param *decode_params,
-				 struct mtk_h264_dpb_info *h264_dpb_info)
+int mtk_vdec_h264_fill_dpb_info(struct mtk_vcodec_dec_ctx *ctx,
+				struct slice_api_h264_decode_param *decode_params,
+				struct mtk_h264_dpb_info *h264_dpb_info)
 {
 	const struct slice_h264_dpb_entry *dpb;
 	struct vb2_queue *vq;
@@ -55,19 +55,19 @@ void mtk_vdec_h264_fill_dpb_info(struct mtk_vcodec_dec_ctx *ctx,
 
 	vq = v4l2_m2m_get_vq(ctx->m2m_ctx, V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE);
 
+	memset(h264_dpb_info, 0, sizeof(*h264_dpb_info) * V4L2_H264_NUM_DPB_ENTRIES);
+
 	for (index = 0; index < V4L2_H264_NUM_DPB_ENTRIES; index++) {
 		dpb = &decode_params->dpb[index];
-		if (!(dpb->flags & V4L2_H264_DPB_ENTRY_FLAG_ACTIVE)) {
-			h264_dpb_info[index].reference_flag = 0;
+		if (!(dpb->flags & V4L2_H264_DPB_ENTRY_FLAG_ACTIVE))
 			continue;
-		}
 
 		vb = vb2_find_buffer(vq, dpb->reference_ts);
 		if (!vb) {
 			dev_err(&ctx->dev->plat_dev->dev,
 				"Reference invalid: dpb_index(%d) reference_ts(%lld)",
 				index, dpb->reference_ts);
-			continue;
+			return -EINVAL;
 		}
 
 		/* 1 for short term reference, 2 for long term reference */
@@ -89,6 +89,8 @@ void mtk_vdec_h264_fill_dpb_info(struct mtk_vcodec_dec_ctx *ctx,
 				h264_dpb_info[index].y_dma_addr +
 				ctx->picinfo.fb_sz[0];
 	}
+
+	return 0;
 }
 
 void mtk_vdec_h264_copy_sps_params(struct mtk_h264_sps_param *dst_param,
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.h b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.h
index a6d3adc3f958..ee90122a28b8 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.h
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.h
@@ -200,10 +200,12 @@ void *mtk_vdec_h264_get_ctrl_ptr(struct mtk_vcodec_dec_ctx *ctx, int id);
  * @ctx:		v4l2 ctx
  * @decode_params:	slice decode params
  * @h264_dpb_info:	dpb buffer information
+ *
+ * Return: 0 on success, -EINVAL if an active reference buffer is missing.
  */
-void mtk_vdec_h264_fill_dpb_info(struct mtk_vcodec_dec_ctx *ctx,
-				 struct slice_api_h264_decode_param *decode_params,
-				 struct mtk_h264_dpb_info *h264_dpb_info);
+int mtk_vdec_h264_fill_dpb_info(struct mtk_vcodec_dec_ctx *ctx,
+				struct slice_api_h264_decode_param *decode_params,
+				struct mtk_h264_dpb_info *h264_dpb_info);
 
 /**
  * mtk_vdec_h264_copy_sps_params - get sps params.
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c
index 2cefe8d0916b..0e69228a3e7f 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c
@@ -107,6 +107,7 @@ static int get_vdec_decode_parameters(struct vdec_h264_slice_inst *inst)
 	u8 *p0_reflist = slice_param->decode_params.ref_pic_list_p0;
 	u8 *b0_reflist = slice_param->decode_params.ref_pic_list_b0;
 	u8 *b1_reflist = slice_param->decode_params.ref_pic_list_b1;
+	int ret;
 
 	dec_params =
 		mtk_vdec_h264_get_ctrl_ptr(inst->ctx, V4L2_CID_STATELESS_H264_DECODE_PARAMS);
@@ -135,8 +136,10 @@ static int get_vdec_decode_parameters(struct vdec_h264_slice_inst *inst)
 	mtk_vdec_h264_copy_scaling_matrix(&slice_param->scaling_matrix, scaling_matrix);
 	mtk_vdec_h264_copy_decode_params(&slice_param->decode_params,
 					 dec_params, inst->dpb);
-	mtk_vdec_h264_fill_dpb_info(inst->ctx, &slice_param->decode_params,
-				    slice_param->h264_dpb_info);
+	ret = mtk_vdec_h264_fill_dpb_info(inst->ctx, &slice_param->decode_params,
+					  slice_param->h264_dpb_info);
+	if (ret)
+		return ret;
 
 	/* Build the reference lists */
 	v4l2_h264_init_reflist_builder(&reflist_builder, dec_params, sps,
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_multi_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_multi_if.c
index ea3678e8b19a..1bc2a1410fa7 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_multi_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_multi_if.c
@@ -324,6 +324,7 @@ static int get_vdec_sig_decode_parameters(struct vdec_h264_slice_inst *inst)
 	u8 *p0_reflist = slice_param->decode_params.ref_pic_list_p0;
 	u8 *b0_reflist = slice_param->decode_params.ref_pic_list_b0;
 	u8 *b1_reflist = slice_param->decode_params.ref_pic_list_b1;
+	int ret;
 
 	dec_params =
 		mtk_vdec_h264_get_ctrl_ptr(inst->ctx, V4L2_CID_STATELESS_H264_DECODE_PARAMS);
@@ -352,8 +353,10 @@ static int get_vdec_sig_decode_parameters(struct vdec_h264_slice_inst *inst)
 	mtk_vdec_h264_copy_scaling_matrix(&slice_param->scaling_matrix, scaling_matrix);
 
 	mtk_vdec_h264_copy_decode_params(&slice_param->decode_params, dec_params, inst->dpb);
-	mtk_vdec_h264_fill_dpb_info(inst->ctx, &slice_param->decode_params,
-				    slice_param->h264_dpb_info);
+	ret = mtk_vdec_h264_fill_dpb_info(inst->ctx, &slice_param->decode_params,
+					  slice_param->h264_dpb_info);
+	if (ret)
+		return ret;
 
 	/* Build the reference lists */
 	v4l2_h264_init_reflist_builder(&reflist_builder, dec_params, sps, inst->dpb);
@@ -368,9 +371,9 @@ static int get_vdec_sig_decode_parameters(struct vdec_h264_slice_inst *inst)
 	return 0;
 }
 
-static void vdec_h264_slice_fill_decode_reflist(struct vdec_h264_slice_inst *inst,
-						struct vdec_h264_slice_lat_dec_param *slice_param,
-						struct vdec_h264_slice_share_info *share_info)
+static int vdec_h264_slice_fill_decode_reflist(struct vdec_h264_slice_inst *inst,
+					       struct vdec_h264_slice_lat_dec_param *slice_param,
+					       struct vdec_h264_slice_share_info *share_info)
 {
 	struct v4l2_ctrl_h264_decode_params *dec_params = &share_info->dec_params;
 	struct v4l2_ctrl_h264_sps *sps = &share_info->sps;
@@ -381,13 +384,16 @@ static void vdec_h264_slice_fill_decode_reflist(struct vdec_h264_slice_inst *ins
 	u8 *p0_reflist = slice_param->decode_params.ref_pic_list_p0;
 	u8 *b0_reflist = slice_param->decode_params.ref_pic_list_b0;
 	u8 *b1_reflist = slice_param->decode_params.ref_pic_list_b1;
+	int ret;
 
 	mtk_vdec_h264_update_dpb(dec_params, inst->dpb);
 
 	mtk_vdec_h264_copy_decode_params(&slice_param->decode_params, dec_params,
 					 inst->dpb);
-	mtk_vdec_h264_fill_dpb_info(inst->ctx, &slice_param->decode_params,
-				    slice_param->h264_dpb_info);
+	ret = mtk_vdec_h264_fill_dpb_info(inst->ctx, &slice_param->decode_params,
+					  slice_param->h264_dpb_info);
+	if (ret)
+		return ret;
 
 	mtk_v4l2_vdec_dbg(3, inst->ctx, "cur poc = %d\n", dec_params->bottom_field_order_cnt);
 	/* Build the reference lists */
@@ -400,6 +406,8 @@ static void vdec_h264_slice_fill_decode_reflist(struct vdec_h264_slice_inst *ins
 	mtk_vdec_h264_get_ref_list(p0_reflist, v4l2_p0_reflist, reflist_builder.num_valid);
 	mtk_vdec_h264_get_ref_list(b0_reflist, v4l2_b0_reflist, reflist_builder.num_valid);
 	mtk_vdec_h264_get_ref_list(b1_reflist, v4l2_b1_reflist, reflist_builder.num_valid);
+
+	return 0;
 }
 
 static int vdec_h264_slice_alloc_mv_buf(struct vdec_h264_slice_inst *inst,
@@ -594,8 +602,10 @@ static int vdec_h264_slice_core_decode_ext(struct vdec_lat_buf *lat_buf)
 	if (err)
 		goto vdec_dec_end;
 
-	vdec_h264_slice_fill_decode_reflist(inst, &inst->vsi_core_ext->h264_slice_params,
-					    share_info);
+	err = vdec_h264_slice_fill_decode_reflist(inst, &inst->vsi_core_ext->h264_slice_params,
+						  share_info);
+	if (err)
+		goto vdec_dec_end;
 	err = vpu_dec_core(vpu);
 	if (err) {
 		mtk_vdec_err(ctx, "core decode err=%d", err);
@@ -680,8 +690,10 @@ static int vdec_h264_slice_core_decode(struct vdec_lat_buf *lat_buf)
 	vb2_v4l2 = v4l2_m2m_next_dst_buf(ctx->m2m_ctx);
 	v4l2_m2m_buf_copy_metadata(&lat_buf->ts_info, vb2_v4l2);
 
-	vdec_h264_slice_fill_decode_reflist(inst, &inst->vsi_core->h264_slice_params,
-					    share_info);
+	err = vdec_h264_slice_fill_decode_reflist(inst, &inst->vsi_core->h264_slice_params,
+						  share_info);
+	if (err)
+		goto vdec_dec_end;
 
 	err = vpu_dec_core(vpu);
 	if (err) {

