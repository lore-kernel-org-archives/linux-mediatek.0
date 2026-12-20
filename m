Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF9460A261A
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 10:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uhQfo1Xk;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=NX77fozv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/EhM+bzatyBm9lrWHWouunW6LBB17Tj55WxnORWNYkQ=; b=uhQfo1Xkfpx1gmpJcVQvBn5Kc6
	/qi8KU0jwRT6SFU/eCMgX5FlqixDlud2bScoROJKc9RAunp1SY+ACaM+Tc/BvAuvDWYOdaBxvIOwA
	9iB6F5aUwAmr/CVqCJ4ANF3XsJszRqMN0VxQQeyp2Lxg8bib2z4a8QHMLEQY9/Xtgsu1hNqU0X7aY
	e+cAIS6+mjD+geJCTvBy0LZ3ypQxm99Hs5Q1nxmd5MRk1FN06TXVrsd0uDiAsu3s1KA6D0vWmIVp1
	R/EbB2hX7n5eRMpw2X/4RWufdMI1hI0eW4leVt4icRY2zh+PaXZCAMASnq6OCs7b/v3RiFovVtYzt
	DM9BIxGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDj0-00000005yrU-2p1u;
	Sun, 20 Dec 2026 10:01:06 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDio-00000005yRQ-1dtt;
	Sun, 20 Dec 2026 10:00:55 +0000
X-UUID: 3d94ea06fc5c11f1a36277631523a8d6-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=/EhM+bzatyBm9lrWHWouunW6LBB17Tj55WxnORWNYkQ=;
	b=NX77fozv/O2leAWr2OCZ6jGXSm4TibXqyfkoSPjoX4651byT9/vA1QSClGACkwWtlPzJJq00DlcQlBLjzmIyz/XTt7fSuP4I6ieqJvthU4AvMBJCilp9noLLh+ALBHUDw7R7wDfZf6tpneiDWb5Mi1+V9xq1rF7uaj3A7hEW+fo=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:644c8cf3-0924-401f-b5d6-9dc35edcd940,IP:0,U
	RL:0,TC:0,Content:-25,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:-50
X-CID-META: VersionHash:d36851b,CLOUDID:9b162b22-bdbe-4947-90a2-b6d10ffcbddc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3d94ea06fc5c11f1a36277631523a8d6-20261220
Received: from mtkmbs13n1.mediatek.inc [(172.21.101.193)] by mailgw01.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1304664992; Sun, 20 Dec 2026 03:00:52 -0700
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:00:49 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:00:47 +0800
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
Subject: [PATCH 10/34] media: mediatek: vcodec: validate H264 SPS dimensions
Date: Sun, 20 Dec 2026 18:00:04 +0800
Message-ID: <20261220100028.2627682-11-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_020054_591900_0427ACFF 
X-CRM114-Status: GOOD (  11.86  )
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

H.264 SPS controls describe the coded width in macroblocks and height in
map units. The decoder copies these values into firmware parameters and
builds reference lists without checking that the coded dimensions fit the
configured CAPTURE geometry.

Add a shared SPS geometry check and use it in the legacy single-core,
multi-core single and LAT parameter paths before copying parameters or
updating the DPB and reference lists. Compare the minus-one control fields
against the CAPTURE dimensions divided by the macroblock size. Account
for the doubled map-unit height when FRAME_MBS_ONLY is clear.

Preserve valid SPS parameters, the existing field-picture policy and
CAPTURE buffer address and offset calculations.

Fixes: 06fa5f757dc5 ("media: mtk-vcodec: vdec: support stateless H.264 decoding")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../vcodec/decoder/vdec/vdec_h264_req_common.h         | 10 ++++++++++
 .../mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c    |  2 ++
 .../vcodec/decoder/vdec/vdec_h264_req_multi_if.c       |  4 ++++
 3 files changed, 16 insertions(+)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.h b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.h
index 31ffa13160a3..a6d3adc3f958 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.h
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_common.h
@@ -27,6 +27,16 @@
 
 #define H264_MAX_MV_NUM				32
 
+static inline bool mtk_vdec_h264_is_valid_sps(const struct mtk_vcodec_dec_ctx *ctx,
+					      const struct v4l2_ctrl_h264_sps *sps)
+{
+	unsigned int mb_height = sps->flags & V4L2_H264_SPS_FLAG_FRAME_MBS_ONLY ?
+				 MB_UNIT_LEN : 2 * MB_UNIT_LEN;
+
+	return sps->pic_width_in_mbs_minus1 < ctx->picinfo.buf_w / MB_UNIT_LEN &&
+	       sps->pic_height_in_map_units_minus1 < ctx->picinfo.buf_h / mb_height;
+}
+
 /**
  * struct mtk_h264_dpb_info  - h264 dpb information
  *
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c
index 1f691cd2f4c3..2cefe8d0916b 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_if.c
@@ -116,6 +116,8 @@ static int get_vdec_decode_parameters(struct vdec_h264_slice_inst *inst)
 	sps = mtk_vdec_h264_get_ctrl_ptr(inst->ctx, V4L2_CID_STATELESS_H264_SPS);
 	if (IS_ERR(sps))
 		return PTR_ERR(sps);
+	if (!mtk_vdec_h264_is_valid_sps(inst->ctx, sps))
+		return -EINVAL;
 
 	pps = mtk_vdec_h264_get_ctrl_ptr(inst->ctx, V4L2_CID_STATELESS_H264_PPS);
 	if (IS_ERR(pps))
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_multi_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_multi_if.c
index e50bb0f4c3bc..ea3678e8b19a 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_multi_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_h264_req_multi_if.c
@@ -287,6 +287,8 @@ static int vdec_h264_slice_fill_decode_parameters(struct vdec_h264_slice_inst *i
 	sps = mtk_vdec_h264_get_ctrl_ptr(inst->ctx, V4L2_CID_STATELESS_H264_SPS);
 	if (IS_ERR(sps))
 		return PTR_ERR(sps);
+	if (!mtk_vdec_h264_is_valid_sps(inst->ctx, sps))
+		return -EINVAL;
 
 	pps = mtk_vdec_h264_get_ctrl_ptr(inst->ctx, V4L2_CID_STATELESS_H264_PPS);
 	if (IS_ERR(pps))
@@ -331,6 +333,8 @@ static int get_vdec_sig_decode_parameters(struct vdec_h264_slice_inst *inst)
 	sps = mtk_vdec_h264_get_ctrl_ptr(inst->ctx, V4L2_CID_STATELESS_H264_SPS);
 	if (IS_ERR(sps))
 		return PTR_ERR(sps);
+	if (!mtk_vdec_h264_is_valid_sps(inst->ctx, sps))
+		return -EINVAL;
 
 	pps = mtk_vdec_h264_get_ctrl_ptr(inst->ctx, V4L2_CID_STATELESS_H264_PPS);
 	if (IS_ERR(pps))

