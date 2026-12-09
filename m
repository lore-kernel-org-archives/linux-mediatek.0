Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E04F606A329
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 19:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rkk875bb;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=dEeMisUd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zGR/+N00LlRcwEW78x3RqBPAMrwxigTrFyDfuTP3sHw=; b=rkk875bbr45NCXSB5i8Po+2jFG
	0JwbV+WXCnbAOMZztJnfJgx6ev/MQbVidmRFg416XZlz14xxSfqMcCqR8yGfKJiCAncgJu72fHYCg
	+uWSzv01/qmblU78n3AtyyIRxcFOV4lWeTArUg4/buRKZi5eTMAIvdUau8WHiYBOCi/p/yHmb/zM9
	xVASXbvZHFWmMkLSqjYxNdkb4xPaS+Ge4xe3uNlckts3D4JfZodlhN0CXL/91CuqLdxbcdoiDQyIU
	iNiE9FZLfIQu91dwEHQbh2cvN8Y+OYu14iYCxxA+99gsYr9yHMKgGiUK3slrlZbRvfgJTVIGbUnzH
	gQIazPUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNL7-0000000D8h5-1KSJ;
	Wed, 09 Dec 2026 19:28:33 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNKp-0000000D8HU-2Sbr;
	Wed, 09 Dec 2026 19:28:32 +0000
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7057b64a5;
	Thu, 10 Dec 2026 03:28:04 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH] media: mediatek: mdp3: validate VPU IPI message pointers and lengths
Date: Thu, 10 Dec 2026 03:28:04 +0800
Message-ID: <20261209192804.65806-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa25c46f8d503a1kunm103b14e75aa60
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHhgfVkgeTB5CSR0ZSkJNQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=dEeMisUdAI/8Bo7ZZW9LXBhiieSdGjPNOZzPAMFlrTFAsz/i+sISRWpErlSQglGcQUyBEWNv/4tp9xBUrsDbnfi23uWGBOkPF4B8ychbWuIVCNkfFHUdsR/9omvufaGj+2Cuh9Q7Md7lz5U/nLP8DTkhfvx63JAHrik2r5PtFtE=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=zGR/+N00LlRcwEW78x3RqBPAMrwxigTrFyDfuTP3sHw=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112818_970516_35B0C938 
X-CRM114-Status: GOOD (  11.85  )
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

mdp_vpu_register() passes NULL as private data to scp_ipi_register() for
SCP_IPI_MDP_INIT, SCP_IPI_MDP_DEINIT, and SCP_IPI_MDP_FRAME. The three
ACK handlers then cast firmware-supplied 64-bit addresses directly to
kernel pointers without any validation:

- mdp_vpu_ipi_handle_init_ack() and mdp_vpu_ipi_handle_deinit_ack() cast
  msg->drv_data to struct mdp_vpu_dev * and write msg->status into
  vpu->status before calling complete(&vpu->ipi_acked).
- mdp_vpu_ipi_handle_frame_ack() casts addr->va to
  struct img_ipi_frameparam * and then casts param->drv_data to
  struct mdp_vpu_dev *.

A compromised or malfunctioning SCP firmware can supply an arbitrary
64-bit drv_data address together with a controlled 32-bit status value,
resulting in an arbitrary kernel write primitive and immediate kernel
panic in IPI context.

Initialize mdp->vpu.ipi_acked before registering the IPI handlers, pass
&mdp->vpu as the private data to scp_ipi_register(), validate incoming IPI
lengths, and verify msg->drv_data (or addr->va against vpu->param) before
accessing vpu or completing ipi_acked.

Fixes: 61890ccaefaf ("media: platform: mtk-mdp3: add MediaTek MDP3 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 .../platform/mediatek/mdp3/mtk-mdp3-vpu.c     | 55 ++++++++++++++-----
 1 file changed, 41 insertions(+), 14 deletions(-)

diff --git a/drivers/media/platform/mediatek/mdp3/mtk-mdp3-vpu.c b/drivers/media/platform/mediatek/mdp3/mtk-mdp3-vpu.c
index 67f3001..4d66a89 100644
--- a/drivers/media/platform/mediatek/mdp3/mtk-mdp3-vpu.c
+++ b/drivers/media/platform/mediatek/mdp3/mtk-mdp3-vpu.c
@@ -81,8 +81,17 @@ static void mdp_vpu_ipi_handle_init_ack(void *data, unsigned int len,
 					void *priv)
 {
 	struct mdp_ipi_init_msg *msg = (struct mdp_ipi_init_msg *)data;
-	struct mdp_vpu_dev *vpu =
-		(struct mdp_vpu_dev *)(unsigned long)msg->drv_data;
+	struct mdp_vpu_dev *vpu = priv;
+	struct mdp_dev *mdp;
+
+	if (!vpu || !msg || len < sizeof(*msg))
+		return;
+
+	mdp = vpu_to_mdp(vpu);
+	if (msg->drv_data != (unsigned long)vpu) {
+		dev_err(&mdp->pdev->dev, "invalid init ack drv_data\n");
+		return;
+	}
 
 	if (!vpu->work_size)
 		vpu->work_size = msg->work_size;
@@ -95,8 +104,17 @@ static void mdp_vpu_ipi_handle_deinit_ack(void *data, unsigned int len,
 					  void *priv)
 {
 	struct mdp_ipi_deinit_msg *msg = (struct mdp_ipi_deinit_msg *)data;
-	struct mdp_vpu_dev *vpu =
-		(struct mdp_vpu_dev *)(unsigned long)msg->drv_data;
+	struct mdp_vpu_dev *vpu = priv;
+	struct mdp_dev *mdp;
+
+	if (!vpu || !msg || len < sizeof(*msg))
+		return;
+
+	mdp = vpu_to_mdp(vpu);
+	if (msg->drv_data != (unsigned long)vpu) {
+		dev_err(&mdp->pdev->dev, "invalid deinit ack drv_data\n");
+		return;
+	}
 
 	vpu->status = msg->status;
 	complete(&vpu->ipi_acked);
@@ -106,16 +124,23 @@ static void mdp_vpu_ipi_handle_frame_ack(void *data, unsigned int len,
 					 void *priv)
 {
 	struct img_sw_addr *addr = (struct img_sw_addr *)data;
-	struct img_ipi_frameparam *param =
-		(struct img_ipi_frameparam *)(unsigned long)addr->va;
-	struct mdp_vpu_dev *vpu =
-		(struct mdp_vpu_dev *)(unsigned long)param->drv_data;
+	struct mdp_vpu_dev *vpu = priv;
+	struct img_ipi_frameparam *param;
+	struct mdp_dev *mdp;
 
-	if (param->state) {
-		struct mdp_dev *mdp = vpu_to_mdp(vpu);
+	if (!vpu || !addr || len < sizeof(*addr))
+		return;
 
-		dev_err(&mdp->pdev->dev, "VPU MDP failure:%d\n", param->state);
+	mdp = vpu_to_mdp(vpu);
+	param = vpu->param;
+	if (!param || addr->va != (unsigned long)param) {
+		dev_err(&mdp->pdev->dev, "invalid frame ack addr\n");
+		return;
 	}
+
+	if (param->state)
+		dev_err(&mdp->pdev->dev, "VPU MDP failure:%d\n", param->state);
+
 	vpu->status = param->state;
 	complete(&vpu->ipi_acked);
 }
@@ -126,20 +151,22 @@ int mdp_vpu_register(struct mdp_dev *mdp)
 	struct mtk_scp *scp = mdp->scp;
 	struct device *dev = &mdp->pdev->dev;
 
+	init_completion(&mdp->vpu.ipi_acked);
+
 	err = scp_ipi_register(scp, SCP_IPI_MDP_INIT,
-			       mdp_vpu_ipi_handle_init_ack, NULL);
+			       mdp_vpu_ipi_handle_init_ack, &mdp->vpu);
 	if (err) {
 		dev_err(dev, "scp_ipi_register failed %d\n", err);
 		goto err_ipi_init;
 	}
 	err = scp_ipi_register(scp, SCP_IPI_MDP_DEINIT,
-			       mdp_vpu_ipi_handle_deinit_ack, NULL);
+			       mdp_vpu_ipi_handle_deinit_ack, &mdp->vpu);
 	if (err) {
 		dev_err(dev, "scp_ipi_register failed %d\n", err);
 		goto err_ipi_deinit;
 	}
 	err = scp_ipi_register(scp, SCP_IPI_MDP_FRAME,
-			       mdp_vpu_ipi_handle_frame_ack, NULL);
+			       mdp_vpu_ipi_handle_frame_ack, &mdp->vpu);
 	if (err) {
 		dev_err(dev, "scp_ipi_register failed %d\n", err);
 		goto err_ipi_frame;
-- 
2.34.1


