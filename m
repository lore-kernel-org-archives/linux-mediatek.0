Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9E3606A32F
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 10:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cHga+NoY;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=gkdoN5AT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/3VY8f0BdpYyzOSi7UDhailWs3RJhgYvplN9yDBtBJw=; b=cHga+NoYXst0HvkorVluMOrEFL
	E6mK6lDfIxEZLwcUr42HLkG4IGF5cXx5Hqfo5pNJB+oCIiuKpdJ0QsFaT2BTd4xEm6xG9QqYowDXc
	xZCEmN1eYPgY1vMo3vFrfng3OaTmQaxv3Wxyw5bQpNL/VptMazKGWzNUUsO14+o65Zobk1Fnb+z3G
	IJe5CEV83qyJI6C3IXwCArIolNmb0jg61pLdh/719nFfuPljNt/msM7zm+B0leC8gl/hzm6BnlVxa
	OmeKNFIyq6ishUNvsXJMzVUlxusUMBWF/n/lji/RzFTXWpCGFj3aZUZK+g9qi0uBH6aKeRw8WrEL3
	lGDM9hCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDkZ-000000060MB-1yf0;
	Sun, 20 Dec 2026 10:02:43 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDj8-00000005z2w-1hmY;
	Sun, 20 Dec 2026 10:01:29 +0000
X-UUID: 46ec7308fc5c11f1a36277631523a8d6-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=/3VY8f0BdpYyzOSi7UDhailWs3RJhgYvplN9yDBtBJw=;
	b=gkdoN5ATL64LWcY15peDR7LXGLlUcrueGERlRA3EUbq3q1OMzxB/bzmqcwBPEKIftBpmLfjIJvZywOvPPDLDFOGKqx3sjw9OxnTeZv6bUEu/IqYgtGGsll0d+f/THW2kMRvu4fikacoOiAxP9Pn8RlDiK7aVsECXNKLbAjPJ1eI=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:ea06e987-143c-4b9c-b0f9-3198f9613766,IP:0,U
	RL:0,TC:0,Content:-25,EDM:-25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:-50
X-CID-META: VersionHash:d36851b,CLOUDID:b3f0aa54-9102-4070-9a67-1b2d072c6e82,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:2|44|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:
	nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,AR
	C:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_EDM_RNO,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 46ec7308fc5c11f1a36277631523a8d6-20261220
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw01.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1632866748; Sun, 20 Dec 2026 03:01:08 -0700
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:05 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:03 +0800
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
Subject: [PATCH 19/34] media: mediatek: vcodec: validate decoder IPI acknowledgements
Date: Sun, 20 Dec 2026 18:00:13 +0800
Message-ID: <20261220100028.2627682-20-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_020115_443464_A05236B9 
X-CRM114-Status: GOOD (  18.84  )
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

Reject decoder IPI messages for unknown instances before dereferencing or
modifying their context. Report invalid ACK IDs as failures and validate
the VSI mapping before using it.

Check each ACK's consumed fields against its received length. Keep
accepting the legacy VPU INIT ACK without firmware-version fields, while
requiring version and instance-ID fields for the newer ABI. These checks
prevent malformed acknowledgements from being accepted as successful
initialization.

Initialize the command result to -EINVAL before sending. The transport
can acknowledge a channel even when the codec callback discards its reply;
only an accepted codec ACK can report a successful command result.

Serialize result initialization, transport send and result readback with
a per-instance IPI mutex. LAT and CORE share the failure and signaled
fields; transport serialization alone leaves a window in which another
sender can overwrite an accepted ACK result with -EINVAL. Initialize
the mutex before INIT and release it on every transport-error path.
The receive callback completes ACKs without taking this mutex.

The corresponding sapphire backport was validated with decoder playback
and AV1 concurrent-instance CTS. The synchronization correction and this
explanation were prepared with AI assistance using a host reproducer and
device regression logs.

Fixes: 590577a4e525 ("[media] vcodec: mediatek: Add Mediatek V4L2 Video Decoder Driver")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 .../mediatek/vcodec/decoder/vdec_vpu_if.c     | 55 ++++++++++++++++---
 .../mediatek/vcodec/decoder/vdec_vpu_if.h     |  5 ++
 2 files changed, 52 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c b/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c
index 50f1e1613b6b..e11aa0f8018b 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.c
@@ -19,7 +19,8 @@ static u32 vpu_dec_get_vsi_addr(struct vdec_vpu_inst *vpu, const struct vdec_vpu
 		return msg->vpu_inst_addr;
 }
 
-static void handle_init_ack_msg(const struct vdec_vpu_ipi_init_ack *msg)
+static void handle_init_ack_msg(const struct vdec_vpu_ipi_init_ack *msg,
+				unsigned int len)
 {
 	struct vdec_vpu_inst *vpu = (struct vdec_vpu_inst *)
 					(unsigned long)msg->ap_inst_addr;
@@ -30,6 +31,10 @@ static void handle_init_ack_msg(const struct vdec_vpu_ipi_init_ack *msg)
 	/* the content in vsi is initialized to 0 in VPU */
 	vpu->vsi = mtk_vcodec_fw_map_dm_addr(vpu->ctx->dev->fw_handler,
 					     vpu_dec_get_vsi_addr(vpu, msg));
+	if (IS_ERR_OR_NULL(vpu->vsi)) {
+		vpu->failure = -EINVAL;
+		return;
+	}
 	vpu->inst_addr = msg->vpu_inst_addr;
 
 	mtk_vdec_debug(vpu->ctx, "- vpu_inst_addr = 0x%x", vpu->inst_addr);
@@ -46,6 +51,11 @@ static void handle_init_ack_msg(const struct vdec_vpu_ipi_init_ack *msg)
 	if (mtk_vcodec_fw_get_type(vpu->ctx->dev->fw_handler) == VPU)
 		return;
 
+	if (len < offsetof(struct vdec_vpu_ipi_init_ack, inst_id)) {
+		vpu->failure = -EINVAL;
+		return;
+	}
+
 	/* Check firmware version. */
 	vpu->fw_abi_version = msg->vdec_abi_version;
 	mtk_vdec_debug(vpu->ctx, "firmware version 0x%x\n", vpu->fw_abi_version);
@@ -53,6 +63,11 @@ static void handle_init_ack_msg(const struct vdec_vpu_ipi_init_ack *msg)
 	case 1:
 		break;
 	case 2:
+		if (len < offsetof(struct vdec_vpu_ipi_init_ack, inst_id) +
+		    sizeof(msg->inst_id)) {
+			vpu->failure = -EINVAL;
+			return;
+		}
 		vpu->inst_id = msg->inst_id;
 		break;
 	default:
@@ -116,16 +131,25 @@ static void vpu_dec_ipi_handler(void *data, unsigned int len, void *priv)
 	const struct vdec_vpu_ipi_ack *msg = data;
 	struct vdec_vpu_inst *vpu;
 
+	if (!data || !priv || len < sizeof(*msg))
+		return;
+
 	dec_dev = (struct mtk_vcodec_dec_dev *)priv;
 	vpu = (struct vdec_vpu_inst *)(unsigned long)msg->ap_inst_addr;
 	if (!priv || !vpu) {
-		pr_err(MTK_DBG_V4L2_STR "ap_inst_addr is NULL, did the SCP hang or crash?");
+		pr_err(MTK_DBG_V4L2_STR "ap_inst_addr is NULL, did the SCP hang or crash?\n");
 		return;
 	}
 
-	if (!vpu_dec_check_ap_inst(dec_dev, vpu) || msg->msg_id < VPU_IPIMSG_DEC_INIT_ACK ||
+	if (!vpu_dec_check_ap_inst(dec_dev, vpu)) {
+		pr_err(MTK_DBG_V4L2_STR "invalid decoder instance for message id 0x%x\n",
+		       msg->msg_id);
+		return;
+	}
+
+	if (msg->msg_id < VPU_IPIMSG_DEC_INIT_ACK ||
 	    msg->msg_id > VPU_IPIMSG_DEC_GET_PARAM_ACK) {
-		mtk_v4l2_vdec_err(vpu->ctx, "vdec msg id not correctly => 0x%x", msg->msg_id);
+		mtk_vdec_err(vpu->ctx, "invalid msg=%X", msg->msg_id);
 		vpu->failure = -EINVAL;
 		goto error;
 	}
@@ -136,7 +160,11 @@ static void vpu_dec_ipi_handler(void *data, unsigned int len, void *priv)
 
 	switch (msg->msg_id) {
 	case VPU_IPIMSG_DEC_INIT_ACK:
-		handle_init_ack_msg(data);
+		if (len < offsetof(struct vdec_vpu_ipi_init_ack, vdec_abi_version)) {
+			vpu->failure = -EINVAL;
+			break;
+		}
+		handle_init_ack_msg(data, len);
 		break;
 
 	case VPU_IPIMSG_DEC_START_ACK:
@@ -148,10 +176,15 @@ static void vpu_dec_ipi_handler(void *data, unsigned int len, void *priv)
 		break;
 
 	case VPU_IPIMSG_DEC_GET_PARAM_ACK:
+		if (len < offsetof(struct vdec_vpu_ipi_get_param_ack, reserved)) {
+			vpu->failure = -EINVAL;
+			break;
+		}
 		handle_get_param_msg_ack(data);
 		break;
 	default:
 		mtk_vdec_err(vpu->ctx, "invalid msg=%X", msg->msg_id);
+		vpu->failure = -EINVAL;
 		break;
 	}
 
@@ -166,7 +199,9 @@ static int vcodec_vpu_send_msg(struct vdec_vpu_inst *vpu, void *msg, int len)
 	msgid = *(uint32_t *)msg;
 	mtk_vdec_debug(vpu->ctx, "id=%X", msgid);
 
-	vpu->failure = 0;
+	mutex_lock(&vpu->ipi_mutex);
+	/* A discarded reply must not make a successful send look acknowledged. */
+	vpu->failure = -EINVAL;
 	vpu->signaled = 0;
 
 	if (vpu->ctx->dev->vdec_pdata->hw_arch == MTK_VDEC_LAT_SINGLE_CORE) {
@@ -184,10 +219,13 @@ static int vcodec_vpu_send_msg(struct vdec_vpu_inst *vpu, void *msg, int len)
 	if (err) {
 		mtk_vdec_err(vpu->ctx, "send fail vpu_id=%d msg_id=%X status=%d",
 			     id, msgid, err);
-		return err;
+		goto unlock;
 	}
 
-	return vpu->failure;
+	err = vpu->failure;
+unlock:
+	mutex_unlock(&vpu->ipi_mutex);
+	return err;
 }
 
 static int vcodec_send_ap_ipi(struct vdec_vpu_inst *vpu, unsigned int msg_id)
@@ -215,6 +253,7 @@ int vpu_dec_init(struct vdec_vpu_inst *vpu)
 	size_t msg_size = offsetof(struct vdec_ap_ipi_init, shared_iova);
 	int err;
 
+	mutex_init(&vpu->ipi_mutex);
 	init_waitqueue_head(&vpu->wq);
 	vpu->handler = vpu_dec_ipi_handler;
 	vpu->ctx->vpu_inst = vpu;
diff --git a/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.h b/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.h
index 57ed9b1f5eaa..ef64bb5f677a 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.h
+++ b/drivers/media/platform/mediatek/vcodec/decoder/vdec_vpu_if.h
@@ -7,6 +7,8 @@
 #ifndef _VDEC_VPU_IF_H_
 #define _VDEC_VPU_IF_H_
 
+#include <linux/mutex.h>
+
 struct mtk_vcodec_dec_ctx;
 
 /**
@@ -21,6 +23,7 @@ struct mtk_vcodec_dec_ctx;
  * @inst_id	: if fw_abi_version >= 2, contains the instance ID to be given
  *                in place of inst_addr in messages.
  * @signaled    : 1 - Host has received ack message from VPU, 0 - not received
+ * @ipi_mutex   : serializes command status initialization, send and readback
  * @ctx         : context for v4l2 layer integration
  * @wq          : wait queue to wait VPU message ack
  * @handler     : ipi handler for each decoder
@@ -37,6 +40,8 @@ struct vdec_vpu_inst {
 	uint32_t fw_abi_version;
 	uint32_t inst_id;
 	unsigned int signaled;
+	/* Serializes senders sharing failure and signaled. */
+	struct mutex ipi_mutex;
 	struct mtk_vcodec_dec_ctx *ctx;
 	wait_queue_head_t wq;
 	mtk_vcodec_ipi_handler handler;

