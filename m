Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C84606A326
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 16:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n8LrKJ3A;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=oV4yptVo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OgldL7nOV1i+m9ZYEtEk7SvbtbuDSw5nLioXTBAofSc=; b=n8LrKJ3AMcEEiIA/HKV6dp7uvg
	qxLftxR2laJ/l7fE76A+6XsGAFSDbHPl8C70MyCxRMoPwg7lWgVSLV0ASmXZMXp0sWn6UkxPW3ceF
	YA05UWaUa/yPCa3pKL0xlTs2NPiFTG2dpYMmF+vBmxzuCZ9T5m0Zp5OYYpfJqZIfmnoiQPNklvlAC
	YhtXTikY/0eLIW3Z+h6UVeiAT7BlEHzVg3So4Kpou+nQ9KeVudnYwPWiF+R8Jckz8tkPb+ruFkO4v
	wVCtwroQmSYddnzJOSwwCBSIM7/WKS/uuUp+xmmZkVXxvKp7pdGSO6BDdUNDuMf12nuoDU6X60eFH
	3NxbaTaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUxD-0000000B68x-3Pfq;
	Tue, 15 Dec 2026 16:00:40 +0000
Received: from mail-m155101.qiye.163.com ([101.71.155.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUwc-0000000B5of-2LOY;
	Tue, 15 Dec 2026 16:00:17 +0000
Received: from localhost.localdomain (unknown [58.250.109.66])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71076ef69;
	Tue, 15 Dec 2026 23:59:54 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Minghsiu Tsai <minghsiu.tsai@mediatek.com>,
	Houlong Wei <houlong.wei@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH] media: mediatek: mdp: replace raw ap_inst pointer with XArray handle
Date: Tue, 15 Dec 2026 23:59:53 +0800
Message-ID: <20261215155953.95829-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa27a6e894003a1kunm3b3ff9691f28ef
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQk8YVklDGElISxhPQ0tPSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJTktVSktCVU1NWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=oV4yptVoH7PQzQnwooYuZWh8V/HsgmzXjYEsh2TFd1o5hj9u+uA0Zk012OjmkVcG6HnopZ7SpGlNKQ6S4INpsFUbFutohgEj22+Vce5cocoUSAf0NoEDDAUsvoFSygHKzbhwJlYC2cfaakhotB9mysE0uSbxdIYguvXLpk2WWls=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=OgldL7nOV1i+m9ZYEtEk7SvbtbuDSw5nLioXTBAofSc=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_080005_177900_E57895CC 
X-CRM114-Status: GOOD (  17.74  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In mtk_mdp_vpu_ipi_handler() and mtk_mdp_vpu_handle_init_ack(), the
driver casts the 64-bit msg->ap_inst field echoed back from the VPU
coprocessor directly to struct mtk_mdp_vpu * and dereferences it without
validating either the IPI payload length or the pointer itself. A
corrupted or malicious VPU response can supply an arbitrary kernel
address (leading to arbitrary kernel memory corruption or a paging
fault) or a stale pointer after context release.

Validate len >= sizeof(*msg) and replace the raw kernel virtual pointer
in msg->ap_inst with an opaque XArray handle allocated via
DEFINE_XARRAY_ALLOC1() during mtk_mdp_vpu_init() and erased on error or
mtk_mdp_vpu_deinit(), holding the XArray IRQ lock during callback lookup
and access.

Fixes: c8eb2d7e8202 ("[media] media: Add Mediatek MDP Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 .../media/platform/mediatek/mdp/mtk_mdp_vpu.c | 58 +++++++++++++++----
 .../media/platform/mediatek/mdp/mtk_mdp_vpu.h |  2 +
 2 files changed, 49 insertions(+), 11 deletions(-)

diff --git a/drivers/media/platform/mediatek/mdp/mtk_mdp_vpu.c b/drivers/media/platform/mediatek/mdp/mtk_mdp_vpu.c
index 378a1cba0..cfecf1134 100644
--- a/drivers/media/platform/mediatek/mdp/mtk_mdp_vpu.c
+++ b/drivers/media/platform/mediatek/mdp/mtk_mdp_vpu.c
@@ -5,21 +5,22 @@
  *         Ming Hsiu Tsai <minghsiu.tsai@mediatek.com>
  */
 
+#include <linux/xarray.h>
+
 #include "mtk_mdp_core.h"
 #include "mtk_mdp_vpu.h"
 #include "mtk_vpu.h"
 
+static DEFINE_XARRAY_ALLOC1(mtk_mdp_vpu_xa);
 
 static inline struct mtk_mdp_ctx *vpu_to_ctx(struct mtk_mdp_vpu *vpu)
 {
 	return container_of(vpu, struct mtk_mdp_ctx, vpu);
 }
 
-static void mtk_mdp_vpu_handle_init_ack(const struct mdp_ipi_comm_ack *msg)
+static void mtk_mdp_vpu_handle_init_ack(struct mtk_mdp_vpu *vpu,
+					const struct mdp_ipi_comm_ack *msg)
 {
-	struct mtk_mdp_vpu *vpu = (struct mtk_mdp_vpu *)
-					(unsigned long)msg->ap_inst;
-
 	/* mapping VPU address to kernel virtual address */
 	vpu->vsi = (struct mdp_process_vsi *)
 			vpu_mapping_dm_addr(vpu->pdev, msg->vpu_inst_addr);
@@ -30,16 +31,27 @@ static void mtk_mdp_vpu_ipi_handler(void *data, unsigned int len,
 				    void *priv)
 {
 	const struct mdp_ipi_comm_ack *msg = data;
-	unsigned int msg_id = msg->msg_id;
-	struct mtk_mdp_vpu *vpu = (struct mtk_mdp_vpu *)
-					(unsigned long)msg->ap_inst;
+	unsigned int msg_id;
+	struct mtk_mdp_vpu *vpu;
 	struct mtk_mdp_ctx *ctx;
+	unsigned long flags;
+
+	if (len < sizeof(*msg) || msg->ap_inst > U32_MAX)
+		return;
+
+	msg_id = msg->msg_id;
+	xa_lock_irqsave(&mtk_mdp_vpu_xa, flags);
+	vpu = xa_load(&mtk_mdp_vpu_xa, (unsigned long)msg->ap_inst);
+	if (!vpu) {
+		xa_unlock_irqrestore(&mtk_mdp_vpu_xa, flags);
+		return;
+	}
 
 	vpu->failure = msg->status;
 	if (!vpu->failure) {
 		switch (msg_id) {
 		case VPU_MDP_INIT_ACK:
-			mtk_mdp_vpu_handle_init_ack(data);
+			mtk_mdp_vpu_handle_init_ack(vpu, msg);
 			break;
 		case VPU_MDP_DEINIT_ACK:
 		case VPU_MDP_PROCESS_ACK:
@@ -56,6 +68,7 @@ static void mtk_mdp_vpu_ipi_handler(void *data, unsigned int len,
 		mtk_mdp_dbg(0, "[%d]:msg 0x%x, failure:%d", ctx->id,
 			    msg_id, vpu->failure);
 	}
+	xa_unlock_irqrestore(&mtk_mdp_vpu_xa, flags);
 }
 
 int mtk_mdp_vpu_register(struct platform_device *pdev)
@@ -98,10 +111,13 @@ static int mtk_mdp_vpu_send_ap_ipi(struct mtk_mdp_vpu *vpu, uint32_t msg_id)
 	int err;
 	struct mdp_ipi_comm msg;
 
+	if (!vpu->id)
+		return -EINVAL;
+
 	msg.msg_id = msg_id;
 	msg.ipi_id = IPI_MDP;
 	msg.vpu_inst_addr = vpu->inst_addr;
-	msg.ap_inst = (unsigned long)vpu;
+	msg.ap_inst = vpu->id;
 	err = mtk_mdp_vpu_send_msg((void *)&msg, sizeof(msg), vpu, IPI_MDP);
 	if (!err && vpu->failure)
 		err = -EINVAL;
@@ -112,24 +128,44 @@ static int mtk_mdp_vpu_send_ap_ipi(struct mtk_mdp_vpu *vpu, uint32_t msg_id)
 int mtk_mdp_vpu_init(struct mtk_mdp_vpu *vpu)
 {
 	int err;
+	u32 id;
 	struct mdp_ipi_init msg;
 	struct mtk_mdp_ctx *ctx = vpu_to_ctx(vpu);
 
 	vpu->pdev = ctx->mdp_dev->vpu_dev;
 
+	err = xa_alloc_irq(&mtk_mdp_vpu_xa, &id, vpu, XA_LIMIT(1, U32_MAX),
+			   GFP_KERNEL);
+	if (err)
+		return err;
+
+	vpu->id = id;
 	msg.msg_id = AP_MDP_INIT;
 	msg.ipi_id = IPI_MDP;
-	msg.ap_inst = (unsigned long)vpu;
+	msg.ap_inst = id;
 	err = mtk_mdp_vpu_send_msg((void *)&msg, sizeof(msg), vpu, IPI_MDP);
 	if (!err && vpu->failure)
 		err = -EINVAL;
 
+	if (err) {
+		xa_erase_irq(&mtk_mdp_vpu_xa, vpu->id);
+		vpu->id = 0;
+	}
+
 	return err;
 }
 
 int mtk_mdp_vpu_deinit(struct mtk_mdp_vpu *vpu)
 {
-	return mtk_mdp_vpu_send_ap_ipi(vpu, AP_MDP_DEINIT);
+	int err;
+
+	err = mtk_mdp_vpu_send_ap_ipi(vpu, AP_MDP_DEINIT);
+	if (vpu->id) {
+		xa_erase_irq(&mtk_mdp_vpu_xa, vpu->id);
+		vpu->id = 0;
+	}
+
+	return err;
 }
 
 int mtk_mdp_vpu_process(struct mtk_mdp_vpu *vpu)
diff --git a/drivers/media/platform/mediatek/mdp/mtk_mdp_vpu.h b/drivers/media/platform/mediatek/mdp/mtk_mdp_vpu.h
index 5a1020508..cdfa2efa2 100644
--- a/drivers/media/platform/mediatek/mdp/mtk_mdp_vpu.h
+++ b/drivers/media/platform/mediatek/mdp/mtk_mdp_vpu.h
@@ -14,12 +14,14 @@
 /**
  * struct mtk_mdp_vpu - VPU instance for MDP
  * @pdev	: pointer to the VPU platform device
+ * @id		: XArray handle passed to VPU in place of raw pointer
  * @inst_addr	: VPU MDP instance address
  * @failure	: VPU execution result status
  * @vsi		: VPU shared information
  */
 struct mtk_mdp_vpu {
 	struct platform_device	*pdev;
+	u32			id;
 	uint32_t		inst_addr;
 	int32_t			failure;
 	struct mdp_process_vsi	*vsi;
-- 
2.34.1


