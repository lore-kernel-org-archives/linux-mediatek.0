Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5A8606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 19:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zMKmoDWM;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=FsN/qS+1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6gTX4ZOifSLekW8QCHWBaBW1Ra2rVetQRqmwg8TpG04=; b=zMKmoDWMr1J//W
	adfdhaP4pXa1K5eQDyV2ak+XquWDtPq2fvJKpMQX4H+RaXsCBHDcrJPhwCkeTqANhk9UGmdF+LxAY
	UFOzjxQwFVz0FFbI8r96ACexzLi4fYNEEoheG1jdpnk74ljyeNIQDia6lcAnrRPpMnUo5rEhemiBX
	zVVb6z7xIoq2HAJBNItIty+cPs3BY3HfJMN410jbvV2YVpV0scWx6ss39uW8X7qkaJXN83gpRrxwW
	WUxzZwXjTNS6yXMF8XGYG9VYGDiw0ueMV9n02HLR4Vi02mbonRlUEq/C/NynioqPomYJey3RZL5u5
	jm8/bJdGNxIb7tf+opXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNPZ-0000000D9fq-05LH;
	Wed, 09 Dec 2026 19:33:09 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNPW-0000000D9bN-1DzF
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 19:33:07 +0000
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7057b71a7;
	Thu, 10 Dec 2026 03:28:03 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Tiffany Lin <tiffany.lin@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Yunfei Dong <yunfei.dong@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 1/2] media: mediatek: vcodec: decoder: avoid dereferencing invalid vpu in IPI handler
Date: Thu, 10 Dec 2026 03:28:01 +0800
Message-ID: <20261209192802.65789-2-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209192802.65789-1-hujt25@mail2.sysu.edu.cn>
References: <20261209192802.65789-1-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25c46f23e03a1kunm065d1e185aa5a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQkxOVkwZSE5IGkpNQhhIS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=FsN/qS+19ChNokzDvkXsUd5bTht22wrEBMT7SShmra55/xlAQeKfK5DnGuYGDtrgUUNzsK4DQAQmxH+eM/11sAFVLcVidmjXks4YK2U0fzxWjWyXD509+S0ntGKpacK0QR7Futk4xcaqCGyz0Wonwf8mgNrdn7LlibQRcoctEcg=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=6gTX4ZOifSLekW8QCHWBaBW1Ra2rVetQRqmwg8TpG04=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_113306_527479_A27CD867 
X-CRM114-Status: GOOD (  10.14  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vpu_dec_ipi_handler() validates the firmware-supplied ap_inst_addr pointer
against dec_dev->ctx_list using vpu_dec_check_ap_inst(), but combines that
check with the msg_id range check. When vpu_dec_check_ap_inst() fails, the
error branch still dereferences the untrusted vpu pointer via
mtk_v4l2_vdec_err(vpu->ctx, ...), writes vpu->failure = -EINVAL, and jumps
to error: to write vpu->signaled = 1.

A malicious or corrupted SCP/VPU firmware returning an invalid
ap_inst_addr therefore causes an immediate arbitrary-address dereference
and kernel panic in interrupt/IPI context.

Check the incoming IPI message length before reading msg->ap_inst_addr,
and return immediately via mtk_v4l2_err(dec_dev->plat_dev, ...) without
dereferencing vpu whenever vpu_dec_check_ap_inst() fails.

Fixes: 655b86e52eac ("media: mediatek: vcodec: Fix possible invalid memory access for decoder")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 .../mediatek/vcodec/decoder/vdec_vpu_if.c       | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c
index b35759a..3b1ad55 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c
@@ -106,14 +106,25 @@ static void vpu_dec_ipi_handler(void *data, unsigned int len, void *priv)
 	const struct vdec_vpu_ipi_ack *msg = data;
 	struct vdec_vpu_inst *vpu;
 
+	if (!priv || !data || len < sizeof(*msg)) {
+		pr_err(MTK_DBG_V4L2_STR "invalid decoder IPI message (len=%u)", len);
+		return;
+	}
+
 	dec_dev = (struct mtk_vcodec_dec_dev *)priv;
 	vpu = (struct vdec_vpu_inst *)(unsigned long)msg->ap_inst_addr;
-	if (!priv || !vpu) {
-		pr_err(MTK_DBG_V4L2_STR "ap_inst_addr is NULL, did the SCP hang or crash?");
+	if (!vpu) {
+		mtk_v4l2_err(dec_dev->plat_dev,
+			     "ap_inst_addr is NULL, did the SCP hang or crash?");
+		return;
+	}
+
+	if (!vpu_dec_check_ap_inst(dec_dev, vpu)) {
+		mtk_v4l2_err(dec_dev->plat_dev, "invalid ap_inst_addr %p", vpu);
 		return;
 	}
 
-	if (!vpu_dec_check_ap_inst(dec_dev, vpu) || msg->msg_id < VPU_IPIMSG_DEC_INIT_ACK ||
+	if (msg->msg_id < VPU_IPIMSG_DEC_INIT_ACK ||
 	    msg->msg_id > VPU_IPIMSG_DEC_GET_PARAM_ACK) {
 		mtk_v4l2_vdec_err(vpu->ctx, "vdec msg id not correctly => 0x%x", msg->msg_id);
 		vpu->failure = -EINVAL;
-- 
2.34.1


