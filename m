Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B2460A261C
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 10:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MC/bWS+b;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=gUkC/Kgi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qbfvr8Pg+/JN7T8AcyDFa0F46sYqJ+I0/RvZ/1M3aW4=; b=MC/bWS+bEtMkdk53P6ZoecxYwh
	08jW0f6f2yNVy91BeX3owY79QgoKLEgC/7uqGwMTVKjHUW78DomJUR/Yx6L3xLDMNHbBpcYmjXzcG
	8fJZRkC0hk0LRHhFsYZ+2H2drGaLR0zAOhNMVWLEqmO/fGzYT01KL9XM4yNPfk2v9IJcrghcIs1MK
	Nhv6hhW9f8L5tmyHq2h0SO3ShIWEv2NWri7RHUKKO3QWENQTI0T4hrYO9VnVYKI0EEuK6oV1YhYD7
	4rAX/GxHWS3M03WdCByBeR7u+tJN/F3gmEODMQDEanZxQv6HwRCm1Jz3wc3gS40znfiKYHjnmIlUW
	MUFj880g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDiq-00000005yUG-3e7x;
	Sun, 20 Dec 2026 10:00:56 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDie-00000005yKt-30zT;
	Sun, 20 Dec 2026 10:00:45 +0000
X-UUID: 386455dafc5c11f1a36277631523a8d6-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=HE1m0cjrU4h3dLkvmoaw4IXo2JmLsdRiDaP+7PCR6s0=;
	b=gUkC/KgiyviMygDnmsyh1uiR+BGmDgTEKrqRTR5IRbRBjEw9csuxyfMS86OTKRSNChil8KGqBA5In7aljsbTSH4Qn607tohkyiqwry3W1fK1ETQNV2546jFmAFhlzRZTBn/VYBLVnqLRipveO2pL1v0YFDoOSU+Y2aqKRYO/Krk=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:fa20d757-d5fc-4b82-903b-ea5da272f04f,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:d36851b,CLOUDID:50de9e5d-015b-4567-a751-877975c3a545,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 386455dafc5c11f1a36277631523a8d6-20261220
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw01.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 994661263; Sun, 20 Dec 2026 03:00:43 -0700
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:00:40 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:00:39 +0800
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
Subject: [PATCH 05/34] media: mediatek: vcodec: validate AV1 tile DMA ranges
Date: Sun, 20 Dec 2026 17:59:59 +0800
Message-ID: <20261220100028.2627682-6-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_020044_786584_31429FA7 
X-CRM114-Status: GOOD (  15.65  )
X-Spam-Score: -1.7 (-)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AV1 tile-group controls provide the byte offset and size of each tile.
The decoder copies these values into the firmware tile group and uses
them to build DMA descriptors without validating the submitted bitstream
range or the descriptor's 32-bit bit count. Checking only the flattened
tile index also permits out-of-range row or column values to alias a
valid index.

Pass the submitted bitstream to tile-group setup. Validate row and column
independently, reject empty tiles and offsets outside the bitstream, and
compare the tile size against the remaining bytes by subtraction. Bound
the size before converting it to the descriptor's bit count.

Perform these checks for both the original and extended firmware layouts,
before working-buffer allocation and tile-descriptor publication.

Fixes: 2f5d0aef37c6 ("media: mediatek: vcodec: support stateless AV1 decoder")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../vcodec/decoder/vdec/vdec_av1_req_lat_if.c  | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_lat_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_lat_if.c
index ccd72deb3303..289fa3cf0531 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_lat_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec/vdec_av1_req_lat_if.c
@@ -4,6 +4,7 @@
  * Author: Xiaoyong Lu <xiaoyong.lu@mediatek.com>
  */
 
+#include <linux/limits.h>
 #include <linux/module.h>
 #include <linux/slab.h>
 #include <media/videobuf2-dma-contig.h>
@@ -1424,7 +1425,8 @@ struct vdec_av1_slice_tile_group *vdec_av1_get_tile_group(struct vdec_av1_slice_
 }
 
 static int vdec_av1_slice_setup_tile_group(struct vdec_av1_slice_instance *instance,
-					   struct vdec_av1_slice_vsi *vsi)
+					   struct vdec_av1_slice_vsi *vsi,
+					   const struct mtk_vcodec_mem *bs)
 {
 	struct v4l2_ctrl_av1_tile_group_entry *ctrl_tge;
 	struct vdec_av1_slice_tile_group *tile_group;
@@ -1453,13 +1455,23 @@ static int vdec_av1_slice_setup_tile_group(struct vdec_av1_slice_instance *insta
 	}
 
 	for (i = 0; i < tge_size; i++) {
-		if (i != ctrl_tge[i].tile_row * vsi->frame.uh.tile.tile_cols +
+		if (ctrl_tge[i].tile_row >= tile->tile_rows ||
+		    ctrl_tge[i].tile_col >= tile->tile_cols ||
+		    i != ctrl_tge[i].tile_row * vsi->frame.uh.tile.tile_cols +
 		    ctrl_tge[i].tile_col) {
 			mtk_vdec_err(instance->ctx, "invalid tge info %d, %d %d %d\n",
 				     i, ctrl_tge[i].tile_row, ctrl_tge[i].tile_col,
 				     vsi->frame.uh.tile.tile_rows);
 			return -EINVAL;
 		}
+		if (!ctrl_tge[i].tile_size || ctrl_tge[i].tile_offset >= bs->size ||
+		    ctrl_tge[i].tile_size > bs->size - ctrl_tge[i].tile_offset ||
+		    ctrl_tge[i].tile_size > (U32_MAX >> 3)) {
+			mtk_vdec_err(instance->ctx, "invalid tile %d offset %u size %u bs size %zu\n",
+				     i, ctrl_tge[i].tile_offset, ctrl_tge[i].tile_size,
+				     bs->size);
+			return -EINVAL;
+		}
 		tile_group->tile_size[i] = ctrl_tge[i].tile_size;
 		tile_group->tile_start_offset[i] = ctrl_tge[i].tile_offset;
 	}
@@ -1789,7 +1801,7 @@ static int vdec_av1_slice_setup_lat(struct vdec_av1_slice_instance *instance,
 	if (ret)
 		return ret;
 
-	ret = vdec_av1_slice_setup_tile_group(instance, vsi);
+	ret = vdec_av1_slice_setup_tile_group(instance, vsi, bs);
 	if (ret)
 		return ret;
 

