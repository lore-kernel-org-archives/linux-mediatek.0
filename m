Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FAA860A2637
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 10:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fuVI68Hb;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=qmz6QO3j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1FTU+fJjTSGuGv+/f+mYgPKT8u6SLquC7V0UOc6wxzY=; b=fuVI68Hb4kLnSSUBJoeUEzVzJq
	+M9NZbvWzYhSiZx/aBKbQrtAc8oH4GcnVwJMeFMO8Kt37tWRHsHC5MDpb0z/ZSeVJA3J91Er3NI3H
	eDtLkIDX91Rg+/jxjyhHVl85jbwfxWj/1pHgjuWIbdBm9nKkbMkOGdty6e3UySOKUR3Abxl+OLCes
	dNlvup52RehBOWCBr97MQaotaES+uE+rBPy1X3WjzoHhsjO70JZzUmxAzMrHb1dA037GoBrZZz38k
	vsqoqW39Ivq9y4sBrkra0f31br3dTicts+eL4iDl+l7Fa6e+ijON++YMlE5fOnTKpkfYfOVE4Tw9m
	t0KSrpeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDis-00000005yYb-3BB6;
	Sun, 20 Dec 2026 10:00:58 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDii-00000005yOI-1dMc;
	Sun, 20 Dec 2026 10:00:49 +0000
X-UUID: 394cfd62fc5c11f1a36277631523a8d6-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=1FTU+fJjTSGuGv+/f+mYgPKT8u6SLquC7V0UOc6wxzY=;
	b=qmz6QO3jmIfHAizrDLWT63IsT2Csr8su386NuGqRv7Zy19fwwUSvUIxXjkq92mAqWlzqOZBgcpCAkI/PraBHmP8EzXalSG7VfYDIIgsHMtx439YRbUaQmOSkdY7ykSAq+1M/oVwWCirrsL1mMMPc5ayfxXAjWvAZKtf8v2KHwv0=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:34598621-cd70-4c45-ab88-a30d2f90d1b7,IP:0,U
	RL:0,TC:0,Content:-5,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTI
	ON:release,TS:-30
X-CID-META: VersionHash:d36851b,CLOUDID:61162b22-bdbe-4947-90a2-b6d10ffcbddc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 394cfd62fc5c11f1a36277631523a8d6-20261220
Received: from mtkmbs09n2.mediatek.inc [(172.21.101.94)] by mailgw01.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 800754861; Sun, 20 Dec 2026 03:00:45 -0700
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:00:42 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:00:41 +0800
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
Subject: [PATCH 06/34] media: mediatek: vcodec: bound AV1 frame geometry
Date: Sun, 20 Dec 2026 18:00:00 +0800
Message-ID: <20261220100028.2627682-7-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_020048_437922_44CB68C8 
X-CRM114-Status: UNSURE (   9.69  )
X-CRM114-Notice: Please train this message.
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

AV1 frame controls carry coded dimensions and a super-resolution width
independently of the CAPTURE layout. The decoder copies these dimensions
into its firmware parameters without checking them against the negotiated
CAPTURE geometry. An oversized frame can therefore reach the firmware
with CAPTURE buffers sized for a smaller image.

Reject frame widths and heights exceeding picinfo.buf_w and picinfo.buf_h,
and reject zero or oversized upscaled widths. Compare the minus-one frame
fields directly against the buffer dimensions to avoid overflow when
converting them to pixel counts.

Validate immediately after obtaining the frame control, before updating
frame state, allocating working buffers or publishing DMA descriptors.
Keep valid frame parameters and CAPTURE addresses and offsets unchanged.

Fixes: 2f5d0aef37c6 ("media: mediatek: vcodec: support stateless AV1 decoder")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../mediatek/vcodec/decoder/vdec/vdec_av1_req_lat_if.c       | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_lat_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_lat_if.c
index 289fa3cf0531..c87ee3224429 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_lat_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_lat_if.c
@@ -1619,6 +1619,11 @@ static int vdec_av1_slice_setup_pfc(struct vdec_av1_slice_instance *instance,
 					V4L2_CID_STATELESS_AV1_FRAME);
 	if (IS_ERR(ctrl_fh))
 		return PTR_ERR(ctrl_fh);
+	if (ctrl_fh->frame_width_minus_1 >= instance->ctx->picinfo.buf_w ||
+	    ctrl_fh->frame_height_minus_1 >= instance->ctx->picinfo.buf_h ||
+	    !ctrl_fh->upscaled_width ||
+	    ctrl_fh->upscaled_width > instance->ctx->picinfo.buf_w)
+		return -EINVAL;
 
 	ctrl_seq = (struct v4l2_ctrl_av1_sequence *)
 		   vdec_av1_get_ctrl_ptr(instance->ctx,

