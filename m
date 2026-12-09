Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D4E606A31A
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 19:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dc1Ne+Vk;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=XBsnqolv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AshteumwE9knXyeWvvbJVtUpuhbMwex7jHnVGch3IF0=; b=dc1Ne+Vkvp/HF1
	8wzsnlLuKJ3BKpaMbjdUY8mDJ4wiQmMMvKxrNUQoECvpCrcay4VdIRItg2bbPSn80CQFnVgRLorQ+
	5jnFznejukAXR3gJLmqnz28+rEES624viewXxT+ZxN0MDxx5Zs+lKPoVLQL1XRQbHzYDuUIaeV6Vx
	Zne+JnKV3ziItW8tqX/aXoOkEb1tUgTf0gYz2dPjs/3AnAQqd6wKQwXSi5gx89C19WM3YKFh5zlfF
	S4PX8kczet5iraUiM/WyjrhPvQE1TE1oawFrPfKeuDVMBlU+aaz0GB/BLYeQqV3VWbtckWrxT3TOd
	PF17Ky2MUT6QNSLT5rHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNPZ-0000000D9gE-0lMq;
	Wed, 09 Dec 2026 19:33:09 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNPW-0000000D9bb-2Hcd
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 19:33:08 +0000
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7057b649b;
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
Subject: [PATCH 2/2] media: mediatek: vcodec: encoder: avoid dereferencing invalid vpu in IPI handler
Date: Thu, 10 Dec 2026 03:28:02 +0800
Message-ID: <20261209192802.65789-3-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209192802.65789-1-hujt25@mail2.sysu.edu.cn>
References: <20261209192802.65789-1-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25c46f4c203a1kunm065d1e185aa5f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTU9PVkNMGU4ZHR4fTkJMGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=XBsnqolvWkTMg4Ml0jt6NIs5ZiaWTwvFl77qRQMkBVHFfl70pvCp1FcnkXeQEecK6Bneph1bM8XdE2A3vcNRfSN2+xoou6AWO2kRfbdLa0gba9pGtMVZ+7Ca7U+2PQEWHDMXrFM5bog9uDljvMFL4xQ/BVHFvnUsoP2WEhi+JG8=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=AshteumwE9knXyeWvvbJVtUpuhbMwex7jHnVGch3IF0=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_113306_818162_D5ED892A 
X-CRM114-Status: UNSURE (   9.36  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vpu_enc_ipi_handler() dereferences vpu->ctx in mtk_venc_debug() before
calling vpu_enc_check_ap_inst(enc_dev, vpu), and when
vpu_enc_check_ap_inst() fails its combined error branch still dereferences
vpu->ctx, writes vpu->failure = -EINVAL, and jumps to error: to write
vpu->signaled = 1.

A malicious or corrupted SCP/VPU firmware returning an invalid venc_inst
therefore triggers an arbitrary-address dereference and kernel panic in
IPI context.

Validate the IPI message length up front, check vpu_enc_check_ap_inst()
before any dereference of vpu, and return immediately via
mtk_v4l2_err(enc_dev->plat_dev, ...) when the lookup fails.

Fixes: 1972e32431ed ("media: mediatek: vcodec: Fix possible invalid memory access for encoder")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 .../mediatek/vcodec/encoder/venc_vpu_if.c       | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/encoder/venc_vpu_if.c b/drivers/media/platform/mediatek/vcodec/encoder/venc_vpu_if.c
index 0c825aa..20641a3 100644
--- a/drivers/media/platform/mediatek/vcodec/encoder/venc_vpu_if.c
+++ b/drivers/media/platform/mediatek/vcodec/encoder/venc_vpu_if.c
@@ -66,15 +66,26 @@ static void vpu_enc_ipi_handler(void *data, unsigned int len, void *priv)
 	const struct venc_vpu_ipi_msg_common *msg = data;
 	struct venc_vpu_inst *vpu;
 
+	if (!priv || !data || len < sizeof(*msg)) {
+		pr_err(MTK_DBG_V4L2_STR "invalid encoder IPI message (len=%u)", len);
+		return;
+	}
+
 	enc_dev = (struct mtk_vcodec_enc_dev *)priv;
 	vpu = (struct venc_vpu_inst *)(unsigned long)msg->venc_inst;
-	if (!priv || !vpu) {
-		pr_err(MTK_DBG_V4L2_STR "venc_inst is NULL, did the SCP hang or crash?");
+	if (!vpu) {
+		mtk_v4l2_err(enc_dev->plat_dev,
+			     "venc_inst is NULL, did the SCP hang or crash?");
+		return;
+	}
+
+	if (!vpu_enc_check_ap_inst(enc_dev, vpu)) {
+		mtk_v4l2_err(enc_dev->plat_dev, "invalid venc_inst %p", vpu);
 		return;
 	}
 
 	mtk_venc_debug(vpu->ctx, "msg_id %x inst %p status %d", msg->msg_id, vpu, msg->status);
-	if (!vpu_enc_check_ap_inst(enc_dev, vpu) || msg->msg_id < VPU_IPIMSG_ENC_INIT_DONE ||
+	if (msg->msg_id < VPU_IPIMSG_ENC_INIT_DONE ||
 	    msg->msg_id > VPU_IPIMSG_ENC_DEINIT_DONE) {
 		mtk_v4l2_venc_err(vpu->ctx, "venc msg id not correctly => 0x%x", msg->msg_id);
 		vpu->failure = -EINVAL;
-- 
2.34.1


