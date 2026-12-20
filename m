Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5DF606A686
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 10:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mgMeOEaw;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=KdAS5+I0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=XgI6Nwme
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CyQnUliCngHaquq4a6HTi4Jz4RllQbNZRxz+LXRWizI=; b=mgMeOEawFp8IUU4bBNTQPotFVm
	1ouPXPUkryoTw03jTv1wrm/36zH7e+6SFiIQnrPxJ9a956HXIr0mfEhotZvf0fjjw5IWlD/mqEcbR
	4OeNobyVhn6YDW6HsgoVzY6bKBOqCOMG2YNlqMPXVjMX2q77xA+BbzLGGysCkwY6kMg/6vHxZZ/u4
	mnDSXCwSz43/jWJTY67v5NF+zbDr2/ph3K6uTxPaKaiu8hN1poHFW/plPwMRtlUjzPNqaBVOcjsaM
	Fe5X1uK1HKi842yvnbC7JEnsYMQQ4Bdp73vo3spRdzwvUhdemjfUWWK6lUqMk1F8tr7oz4Pujpb/6
	b7sJOF2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDlF-000000060xz-48hM;
	Sun, 20 Dec 2026 10:03:25 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDjY-00000005zV8-396j
	for linux-mediatek@bombadil.infradead.org;
	Sun, 20 Dec 2026 10:01:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Sender:
	Reply-To:Cc:Content-ID:Content-Description;
	bh=CyQnUliCngHaquq4a6HTi4Jz4RllQbNZRxz+LXRWizI=; b=KdAS5+I0XbgDPTpo5llDJB+V3T
	zkJxhJ641/Ehn/kKXZ3HYbdeQG5YfDDCYgb4RrVlESZDsx4IkNk1tmoKq3DAPoBzhbLDLLbmBwVY4
	XBYxR9VP3nC5KEul8HnTBXhRd06rbCJrfUB/pXMy9L2U856j4+Cz2Gf/PeCbLVlmUHJ3dwV+jjiTO
	cKFayHNa981Jr1C5EuOd67AV5rdQKjhv5/BqNAhEqbfLNyNWgoID3j5IGZAaoiZxm6msRYPnxo4fW
	HDznsTrXiUkNGNJeZxWjWIwuW63i93Xsk+5lAqgA1rc4bYl0UW3b3LnJ4H2b7n9ZLqT2tTweVsTba
	GReJDA+A==;
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDjU-0000000CQVh-3Nmy
	for linux-mediatek@lists.infradead.org;
	Sun, 20 Dec 2026 10:01:39 +0000
X-UUID: 503b490cfc5c11f1a170bf5142e12a73-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=0rbAuWU8lVmyByHf+e8JsBATQthXCxdfAe07hk5cQzw=;
	b=XgI6NwmeaMg6WwM79DZmStZbAbc0w1Phb8qZoiL8gLvvWiILYmWde5I+CTW9+wjX1YHv+APz1T18iivJVPaN1wMEhsraFWPtL7lB7tijXv8cAGXBGFEcj10AtQKKjon/jScYR6pWZ49MIioDLRiBgbIIGuM9jqj/PY1iAvxhj5A=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:006db3d6-bcf6-48f3-803a-87f9738eaa4b,IP:0,U
	RL:0,TC:0,Content:0,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:bcdf9e5d-015b-4567-a751-877975c3a545,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 503b490cfc5c11f1a170bf5142e12a73-20261220
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw02.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1543312509; Sun, 20 Dec 2026 03:01:23 -0700
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:20 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:19 +0800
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
Subject: [PATCH 28/34] media: mediatek: vcodec: bound debugfs output lengths
Date: Sun, 20 Dec 2026 18:00:22 +0800
Message-ID: <20261220100028.2627682-29-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_100137_496910_CB073472 
X-CRM114-Status: UNSURE (   8.69  )
X-CRM114-Notice: Please train this message.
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

Use scnprintf for debugfs output so the accumulated offset counts bytes
actually stored. snprintf returns the untruncated length, which can advance
the offset past the allocation and make subsequent writes and the userspace
copy exceed the buffer.

Keep the offset and copied length inside the allocation even when format
strings or instance information exhaust the output space.

Fixes: 07b7e505ff13 ("media: mediatek: vcodec: Get each context resolution information")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../mediatek/vcodec/common/mtk_vcodec_dbgfs.c | 76 +++++++++----------
 1 file changed, 38 insertions(+), 38 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
index 30ee9815d06f..77f1f5eecf86 100644
--- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
+++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
@@ -18,53 +18,53 @@ static void mtk_vdec_dbgfs_get_format_type(struct mtk_vcodec_dec_ctx *ctx, char
 
 	switch (ctx->current_codec) {
 	case V4L2_PIX_FMT_H264_SLICE:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\toutput format: h264 slice\n");
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\toutput format: h264 slice\n");
 		break;
 	case V4L2_PIX_FMT_VP8_FRAME:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\toutput format: vp8 slice\n");
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\toutput format: vp8 slice\n");
 		break;
 	case V4L2_PIX_FMT_VP9_FRAME:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\toutput format: vp9 slice\n");
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\toutput format: vp9 slice\n");
 		break;
 	case V4L2_PIX_FMT_HEVC_SLICE:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\toutput format: hevc slice\n");
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\toutput format: hevc slice\n");
 		break;
 	case V4L2_PIX_FMT_AV1_FRAME:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\toutput format: av1 slice\n");
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\toutput format: av1 slice\n");
 		break;
 	default:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\tunsupported output format: 0x%x\n",
-				    ctx->current_codec);
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\tunsupported output format: 0x%x\n",
+				     ctx->current_codec);
 	}
 	*used += curr_len;
 
 	switch (ctx->capture_fourcc) {
 	case V4L2_PIX_FMT_MM21:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\tcapture format: MM21\n");
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\tcapture format: MM21\n");
 		break;
 	case V4L2_PIX_FMT_MT21C:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\tcapture format: MT21C\n");
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\tcapture format: MT21C\n");
 		break;
 	case V4L2_PIX_FMT_MT2110T:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\tcapture format: MT2110T (10bit tile mode)\n");
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\tcapture format: MT2110T (10bit tile mode)\n");
 		break;
 	case V4L2_PIX_FMT_MT2110R:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\tcapture format: MT2110R (10bit raster mode)\n");
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\tcapture format: MT2110R (10bit raster mode)\n");
 		break;
 	default:
-		curr_len = snprintf(buf + *used, total - *used,
-				    "\tunsupported capture format: 0x%x\n",
-				    ctx->capture_fourcc);
+		curr_len = scnprintf(buf + *used, total - *used,
+				     "\tunsupported capture format: 0x%x\n",
+				     ctx->capture_fourcc);
 	}
 	*used += curr_len;
 }
@@ -73,21 +73,21 @@ static void mtk_vdec_dbgfs_get_help(char *buf, int *used, int total)
 {
 	int curr_len;
 
-	curr_len = snprintf(buf + *used, total - *used,
-			    "help: (1: echo -'info' > vdec 2: cat vdec)\n");
+	curr_len = scnprintf(buf + *used, total - *used,
+			     "help: (1: echo -'info' > vdec 2: cat vdec)\n");
 	*used += curr_len;
 
-	curr_len = snprintf(buf + *used, total - *used,
-			    "\t-picinfo: get resolution\n");
+	curr_len = scnprintf(buf + *used, total - *used,
+			     "\t-picinfo: get resolution\n");
 	*used += curr_len;
 
-	curr_len = snprintf(buf + *used, total - *used,
-			    "\t-format: get output & capture queue format\n");
+	curr_len = scnprintf(buf + *used, total - *used,
+			     "\t-format: get output & capture queue format\n");
 	*used += curr_len;
 }
 
 static ssize_t mtk_vdec_dbgfs_write(struct file *filp, const char __user *ubuf,
-				    size_t count, loff_t *ppos)
+				     size_t count, loff_t *ppos)
 {
 	struct mtk_vcodec_dec_dev *vcodec_dev = filp->private_data;
 	struct mtk_vcodec_dbgfs *dbgfs = &vcodec_dev->dbgfs;
@@ -132,16 +132,16 @@ static ssize_t mtk_vdec_dbgfs_read(struct file *filp, char __user *ubuf,
 	list_for_each_entry(dbgfs_inst, &dbgfs->dbgfs_head, node) {
 		ctx = dbgfs_inst->vcodec_ctx;
 
-		curr_len = snprintf(buf + used_len, total_len - used_len,
-				    "inst[%d]:\n ", ctx->id);
+		curr_len = scnprintf(buf + used_len, total_len - used_len,
+				     "inst[%d]:\n ", ctx->id);
 		used_len += curr_len;
 
 		if (dbgfs_index[MTK_VDEC_DBGFS_PICINFO]) {
-			curr_len = snprintf(buf + used_len, total_len - used_len,
-					    "\treal(%dx%d)=>align(%dx%d) 10bit(%d)\n",
-					    ctx->picinfo.pic_w, ctx->picinfo.pic_h,
-					    ctx->picinfo.buf_w, ctx->picinfo.buf_h,
-					    ctx->is_10bit_bitstream);
+			curr_len = scnprintf(buf + used_len, total_len - used_len,
+					     "\treal(%dx%d)=>align(%dx%d) 10bit(%d)\n",
+					     ctx->picinfo.pic_w, ctx->picinfo.pic_h,
+					     ctx->picinfo.buf_w, ctx->picinfo.buf_h,
+					     ctx->is_10bit_bitstream);
 			used_len += curr_len;
 		}
 

