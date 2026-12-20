Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A93C5606A332
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 10:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RKXrlmso;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=R3GXIwzB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dRYbPn2csXLM8vzhnzpynlaMaIpi9GSwsvyjnWRkRC0=; b=RKXrlmsowdW3aKMawzNiAwg508
	UpcK1Kzf+4P1eqzV9ScrH4XeO86p6G3ALuMlr28Htc0Wj4I7TuT8IFLjDPWajYlrWpSD1F+FvLuqW
	JBmtE5a8SSDHejyF3OcpgknETkZ7WUf4QQ3xM97L4E4O2PbDH3uGgZ9JX9ymdC0R8jS95MMTlg+A7
	4Uj6jmyl2/Zl3ZQhQT2rYJBN41VM4/XXn1yNl0z6BDZq4B7Ymwcwrj+pSvUJFnXcn1G5lNtianePl
	WONul7i7WFpuM8Uu/e4YjTzg72BqD8zx3y/VGA0xKpc0VUFgQMjzboL1krH9oSUwxeFZyxCKo9N3+
	RtN7Xhyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDy1-000000062Hb-1GSQ;
	Sun, 20 Dec 2026 10:16:37 +0000
Received: from [216.200.240.184] (helo=mailgw01.mediatek.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfDxy-000000062Fh-3JAy;
	Sun, 20 Dec 2026 10:16:35 +0000
X-UUID: 48f9e568fc5c11f1a36277631523a8d6-20261220
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From; bh=dRYbPn2csXLM8vzhnzpynlaMaIpi9GSwsvyjnWRkRC0=;
	b=R3GXIwzB5ey9zK2qiWXVrzw44ot93MYlTgeJydbqvcSmVKZT7kpPmeWQJLAvrJ2WHrMMkXIgD4bBuGvbhG0okdqHF3bz3kDRXQeQKKy3qRbmRQffovSKNs99rN/pjG+Rp4fligOenPf6mIFt3rRSoZOtyFtGKPQNHaQRsVvyolk=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:97091398-1cd1-455d-86db-f218a10e12d2,IP:0,U
	RL:0,TC:0,Content:0,EDM:-25,RT:1,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-24
X-CID-META: VersionHash:d36851b,CLOUDID:ccf0aa54-9102-4070-9a67-1b2d072c6e82,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:2,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,
	COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 48f9e568fc5c11f1a36277631523a8d6-20261220
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw01.mediatek.com
	(envelope-from <kyrie.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 563266440; Sun, 20 Dec 2026 03:01:11 -0700
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs13n1.mediatek.inc (172.21.101.193) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 20 Dec 2026 18:01:10 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Sun, 20 Dec 2026 18:01:08 +0800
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
Subject: [PATCH 22/34] media: mediatek: vpu: synchronize IPI and watchdog unregister
Date: Sun, 20 Dec 2026 18:00:16 +0800
Message-ID: <20261220100028.2627682-23-kyrie.wu@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
References: <20261220100028.2627682-1-kyrie.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_021634_833786_A692CA67 
X-CRM114-Status: GOOD (  16.35  )
X-Spam-Score: -1.3 (-)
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

Allow explicit VPU IPI and watchdog callback unregister and synchronize it
with receive and watchdog callback execution. Registration currently
rejects NULL callbacks and teardown cannot stop callbacks from using
released private data.

Use an IRQ-safe lock for IPI callbacks and the existing VPU mutex for
watchdog callbacks. Reject invalid callback IDs, including negative receive
IDs, and initialize the IPI lock before interrupt registration.

Fixes: 3003a180ef6b ("[media] VPU: mediatek: support Mediatek VPU")
Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
---
 drivers/media/platform/mediatek/vpu/mtk_vpu.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/mediatek/vpu/mtk_vpu.c b/drivers/media/platform/mediatek/vpu/mtk_vpu.c
index 5db903c28878..c4a9191a25fa 100644
--- a/drivers/media/platform/mediatek/vpu/mtk_vpu.c
+++ b/drivers/media/platform/mediatek/vpu/mtk_vpu.c
@@ -14,6 +14,7 @@
 #include <linux/of_reserved_mem.h>
 #include <linux/platform_device.h>
 #include <linux/sched.h>
+#include <linux/spinlock.h>
 #include <linux/sizes.h>
 #include <linux/dma-mapping.h>
 
@@ -202,6 +203,7 @@ struct share_obj {
  *			processes wake up, they will check the condition
  *			"ipi_id_ack" to run the corresponding action or
  *			go back to sleep.
+ * @ipi_lock: Protects IPI callback registration and lifetime
  * @ipi_id_ack:		The ACKs for registered IPI function sending
  *			interrupt to VPU
  *
@@ -212,6 +214,8 @@ struct mtk_vpu {
 	struct vpu_run run;
 	struct vpu_wdt wdt;
 	struct vpu_ipi_desc ipi_desc[IPI_VPU_MAX];
+	/* Protects registered IPI callbacks and their private data. */
+	spinlock_t ipi_lock;
 	struct share_obj __iomem *recv_buf;
 	struct share_obj __iomem *send_buf;
 	struct device *dev;
@@ -290,17 +294,20 @@ int vpu_ipi_register(struct platform_device *pdev,
 {
 	struct mtk_vpu *vpu = platform_get_drvdata(pdev);
 	struct vpu_ipi_desc *ipi_desc;
+	unsigned long flags;
 
 	if (!vpu) {
 		dev_err(&pdev->dev, "vpu device in not ready\n");
 		return -EPROBE_DEFER;
 	}
 
-	if (id < IPI_VPU_MAX && handler) {
+	if ((unsigned int)id < IPI_VPU_MAX) {
 		ipi_desc = vpu->ipi_desc;
+		spin_lock_irqsave(&vpu->ipi_lock, flags);
 		ipi_desc[id].name = name;
 		ipi_desc[id].handler = handler;
 		ipi_desc[id].priv = priv;
+		spin_unlock_irqrestore(&vpu->ipi_lock, flags);
 		return 0;
 	}
 
@@ -401,12 +408,14 @@ static void vpu_wdt_reset_func(struct work_struct *ws)
 	mutex_unlock(&vpu->vpu_mutex);
 	vpu_clock_disable(vpu);
 
+	mutex_lock(&vpu->vpu_mutex);
 	for (index = 0; index < VPU_RST_MAX; index++) {
 		if (handler[index].reset_func) {
 			handler[index].reset_func(handler[index].priv);
 			dev_dbg(vpu->dev, "wdt handler func %d\n", index);
 		}
 	}
+	mutex_unlock(&vpu->vpu_mutex);
 }
 
 int vpu_wdt_reg_handler(struct platform_device *pdev,
@@ -423,7 +432,7 @@ int vpu_wdt_reg_handler(struct platform_device *pdev,
 
 	handler = vpu->wdt.handler;
 
-	if (id < VPU_RST_MAX && wdt_reset) {
+	if ((unsigned int)id < VPU_RST_MAX) {
 		dev_dbg(vpu->dev, "wdt register id %d\n", id);
 		mutex_lock(&vpu->vpu_mutex);
 		handler[id].reset_func = wdt_reset;
@@ -746,9 +755,11 @@ static void vpu_ipi_handler(struct mtk_vpu *vpu)
 	struct vpu_ipi_desc *ipi_desc = vpu->ipi_desc;
 	unsigned char data[SHARE_BUF_SIZE];
 	s32 id = readl(&rcv_obj->id);
+	unsigned long flags;
 
 	memcpy_fromio(data, rcv_obj->share_buf, sizeof(data));
-	if (id < IPI_VPU_MAX && ipi_desc[id].handler) {
+	spin_lock_irqsave(&vpu->ipi_lock, flags);
+	if (id >= 0 && id < IPI_VPU_MAX && ipi_desc[id].handler) {
 		ipi_desc[id].handler(data, readl(&rcv_obj->len),
 				     ipi_desc[id].priv);
 		if (id > IPI_VPU_INIT) {
@@ -758,6 +769,7 @@ static void vpu_ipi_handler(struct mtk_vpu *vpu)
 	} else {
 		dev_err(vpu->dev, "No such ipi id = %d\n", id);
 	}
+	spin_unlock_irqrestore(&vpu->ipi_lock, flags);
 }
 
 static int vpu_ipi_init(struct mtk_vpu *vpu)
@@ -822,6 +834,7 @@ static int mtk_vpu_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	vpu->dev = &pdev->dev;
+	spin_lock_init(&vpu->ipi_lock);
 	vpu->reg.tcm = devm_platform_ioremap_resource_byname(pdev, "tcm");
 	if (IS_ERR((__force void *)vpu->reg.tcm))
 		return PTR_ERR((__force void *)vpu->reg.tcm);

