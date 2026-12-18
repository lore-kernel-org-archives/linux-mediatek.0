Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33446606A31D
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 06:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=leaV49qU;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=KAJc2dFr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T9pMqGTpXYsnfSYgJg1fz7/FsKaN9VjhKKbEBkJINoI=; b=leaV49qU7Vg/GVPrLDDw5TbgBM
	NY9zpkoPkkREllU5pT/VAio6BZfwM/GLovBCbo0ybMpx4DXjGMHLZ+VIcE3sVJYSlHcPmxforiQ7W
	UpvYmepViw9Pb7/uKtXO6xA10i5adG/Tw1LMoEvJlUxkou/GenlxjwUdHmVU3jiIMupXGak4+yydn
	IEm+bmoDGa4HErdUCyqwZGelwQEVHtS+QehFrudHrPpOjHkiUCzw71gb8cDNOzZZzzK0bBa7qKBSQ
	rdUT7xQeXH6wSx7jiV3UE7MCVxzj6HcrmwN5pTlRAv+XMkj+xu8Rg2nF+QWHIrGBCduowR6n7sbAd
	31hV1hUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRHC-00000001Ize-2dml;
	Fri, 18 Dec 2026 06:17:15 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeREe-00000001IDL-07fi;
	Fri, 18 Dec 2026 06:14:52 +0000
X-UUID: 475c6bdafaaa11f1a170bf5142e12a73-20261217
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=T9pMqGTpXYsnfSYgJg1fz7/FsKaN9VjhKKbEBkJINoI=;
	b=KAJc2dFrUiot9W3NYjqATome134pb2ziwYi2bt836Xns14OcR4y1YW58Nu7Z8SSQsXeasPKsYnR4JMZWB+SRL45Ok79bOROcmzKy6E7lIqGpYseLb/R067dRSkrD/2o8OX6oP+imYT0acK7ywHQkHJtbM6MJY1SHVMLfGepcAwk=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:66384946-bdbe-442d-b81f-bbc5233e694c,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:1f4a2671-775f-4c07-b288-cd269ae27bde,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 475c6bdafaaa11f1a170bf5142e12a73-20261217
Received: from mtkmbs14n1.mediatek.inc [(172.21.101.75)] by mailgw02.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 354942463; Thu, 17 Dec 2026 23:14:27 -0700
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 14:14:25 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 18 Dec 2026 14:14:24 +0800
From: Chunfeng Yun <chunfeng.yun@mediatek.com>
To: Mika Westerberg <westeri@kernel.org>
CC: Andreas Noever <andreas.noever@gmail.com>, Konrad Dybcio
	<konrad.dybcio@oss.qualcomm.com>, Sven Peter <sven@kernel.org>, Yehezkel
 Bernat <YehezkelShB@gmail.com>, Matthias Brugger <matthias.bgg@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, <linux-kernel@vger.kernel.org>,
	<linux-usb@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-mediatek@lists.infradead.org>, Chunfeng Yun
	<chunfeng.yun@mediatek.com>
Subject: [PATCH v5 09/11] thunderbolt: Make nhi->ops optional
Date: Fri, 18 Dec 2026 14:13:45 +0800
Message-ID: <20261218061406.2269472-10-chunfeng.yun@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
References: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_221435_709241_5044225A 
X-CRM114-Status: GOOD (  18.56  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit dd60fb487e55 ("thunderbolt: Require nhi->ops be valid")
previously added a mandatory sanity-check in tb_nhi_probe() because
ops->init_interrupts() was required for all drivers.

Now that non-MSI-X interrupt handling has been internalized into
the NHI core, simple platform NHI drivers that use native software
Connection Manager may not need to supply any custom callbacks,
leaving nhi->ops as NULL. So make struct tb_nhi_ops optional again.

Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
v5: add reviewed-by
v4: new patch
---
 drivers/thunderbolt/nhi.c    | 27 ++++++++++++---------------
 drivers/thunderbolt/nhi.h    |  2 ++
 drivers/thunderbolt/switch.c |  6 +++---
 3 files changed, 17 insertions(+), 18 deletions(-)

diff --git a/drivers/thunderbolt/nhi.c b/drivers/thunderbolt/nhi.c
index cded5ef92bde..cd0cd66b4c46 100644
--- a/drivers/thunderbolt/nhi.c
+++ b/drivers/thunderbolt/nhi.c
@@ -675,7 +675,7 @@ static struct tb_ring *tb_ring_alloc(struct tb_nhi *nhi, u32 hop, int size,
 	if (!ring->descriptors)
 		goto err_free_ring;
 
-	if (!(flags & RING_FLAG_NO_INTERRUPT) && nhi->ops->request_ring_irq) {
+	if (!(flags & RING_FLAG_NO_INTERRUPT) && TB_NHI_HAS_OP(nhi, request_ring_irq)) {
 		if (nhi->ops->request_ring_irq(ring, flags & RING_FLAG_NO_SUSPEND))
 			goto err_free_descs;
 	}
@@ -686,7 +686,7 @@ static struct tb_ring *tb_ring_alloc(struct tb_nhi *nhi, u32 hop, int size,
 	return ring;
 
 err_release_msix:
-	if (nhi->ops->release_ring_irq)
+	if (TB_NHI_HAS_OP(nhi, release_ring_irq))
 		nhi->ops->release_ring_irq(ring);
 err_free_descs:
 	dma_free_coherent(ring->nhi->dev,
@@ -924,7 +924,7 @@ void tb_ring_free(struct tb_ring *ring)
 	}
 	spin_unlock_irq(&ring->nhi->lock);
 
-	if (nhi->ops->release_ring_irq)
+	if (TB_NHI_HAS_OP(nhi, release_ring_irq))
 		nhi->ops->release_ring_irq(ring);
 
 	dma_free_coherent(ring->nhi->dev,
@@ -1036,7 +1036,7 @@ static int __nhi_suspend_noirq(struct device *dev, bool wakeup)
 	if (ret)
 		return ret;
 
-	if (nhi->ops->suspend_noirq) {
+	if (TB_NHI_HAS_OP(nhi, suspend_noirq)) {
 		ret = nhi->ops->suspend_noirq(tb->nhi, wakeup);
 		if (ret)
 			return ret;
@@ -1097,9 +1097,9 @@ static int nhi_resume_noirq(struct device *dev)
 	 * unplugged last device which causes the host controller to go
 	 * away on PCs.
 	 */
-	if ((nhi->ops->is_present && !nhi->ops->is_present(nhi))) {
+	if (TB_NHI_HAS_OP(nhi, is_present) && !nhi->ops->is_present(nhi)) {
 		nhi->going_away = true;
-	} else if (nhi->ops->resume_noirq) {
+	} else if (TB_NHI_HAS_OP(nhi, resume_noirq)) {
 		ret = nhi->ops->resume_noirq(nhi);
 		if (ret)
 			return ret;
@@ -1140,7 +1140,7 @@ static int nhi_runtime_suspend(struct device *dev)
 	if (ret)
 		return ret;
 
-	if (nhi->ops->runtime_suspend) {
+	if (TB_NHI_HAS_OP(nhi, runtime_suspend)) {
 		ret = nhi->ops->runtime_suspend(tb->nhi);
 		if (ret)
 			return ret;
@@ -1154,7 +1154,7 @@ static int nhi_runtime_resume(struct device *dev)
 	struct tb_nhi *nhi = tb->nhi;
 	int ret;
 
-	if (nhi->ops->runtime_resume) {
+	if (TB_NHI_HAS_OP(nhi, runtime_resume)) {
 		ret = nhi->ops->runtime_resume(nhi);
 		if (ret)
 			return ret;
@@ -1188,7 +1188,7 @@ static void nhi_shutdown(struct tb_nhi *nhi)
 		flush_work(&nhi->interrupt_work);
 	}
 
-	if (nhi->ops->shutdown)
+	if (TB_NHI_HAS_OP(nhi, shutdown))
 		nhi->ops->shutdown(nhi);
 }
 
@@ -1232,7 +1232,7 @@ static struct tb *nhi_select_cm(struct tb_nhi *nhi)
 	 * USB4 case is simple. If we got control of any of the
 	 * capabilities, we use software CM.
 	 */
-	if (!tb_acpi_is_native() && nhi->ops->select_cm) {
+	if (!tb_acpi_is_native() && TB_NHI_HAS_OP(nhi, select_cm)) {
 		tb = nhi->ops->select_cm(nhi);
 		if (tb)
 			return tb;
@@ -1242,7 +1242,7 @@ static struct tb *nhi_select_cm(struct tb_nhi *nhi)
 	if (!tb)
 		return NULL;
 
-	if (nhi->ops->add_links)
+	if (TB_NHI_HAS_OP(nhi, add_links))
 		linked = nhi->ops->add_links(nhi);
 	if (!linked)
 		linked = tb_acpi_add_links(nhi);
@@ -1263,9 +1263,6 @@ int tb_nhi_probe(struct tb_nhi *nhi)
 	struct tb *tb;
 	int res;
 
-	if (!nhi->ops)
-		return dev_err_probe(dev, -EINVAL, "NHI ops not set\n");
-
 	res = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(64));
 	if (res)
 		return dev_err_probe(dev, res, "failed to set DMA mask\n");
@@ -1299,7 +1296,7 @@ int tb_nhi_probe(struct tb_nhi *nhi)
 			return res;
 	}
 
-	if (nhi->ops->init) {
+	if (TB_NHI_HAS_OP(nhi, init)) {
 		res = nhi->ops->init(nhi);
 		if (res) {
 			dev_err_probe(dev, res, "NHI specific init failed\n");
diff --git a/drivers/thunderbolt/nhi.h b/drivers/thunderbolt/nhi.h
index 6f9c902e1c14..bd769a55c289 100644
--- a/drivers/thunderbolt/nhi.h
+++ b/drivers/thunderbolt/nhi.h
@@ -50,6 +50,8 @@ struct tb_nhi_ops {
 	struct tb *(*select_cm)(struct tb_nhi *nhi);
 };
 
+#define TB_NHI_HAS_OP(nhi, op)	((nhi)->ops && (nhi)->ops->op)
+
 /*
  * PCI IDs used in this driver from Win Ridge forward. There is no
  * need for the PCI quirk anymore as we will use ICM also on Apple
diff --git a/drivers/thunderbolt/switch.c b/drivers/thunderbolt/switch.c
index 5b6f97ffb92d..eb35fe165b6d 100644
--- a/drivers/thunderbolt/switch.c
+++ b/drivers/thunderbolt/switch.c
@@ -255,7 +255,7 @@ static int nvm_authenticate(struct tb_switch *sw, bool auth_only)
 
 	sw->nvm->authenticating = true;
 	if (!tb_route(sw)) {
-		if (nhi->ops->pre_nvm_auth)
+		if (TB_NHI_HAS_OP(nhi, pre_nvm_auth))
 			nhi->ops->pre_nvm_auth(nhi);
 		ret = nvm_authenticate_host_dma_port(sw);
 	} else {
@@ -2826,7 +2826,7 @@ static int tb_switch_add_dma_port(struct tb_switch *sw)
 	nvm_get_auth_status(sw, &status);
 	if (status) {
 		if (!tb_route(sw)) {
-			if (nhi->ops->post_nvm_auth)
+			if (TB_NHI_HAS_OP(nhi, post_nvm_auth))
 				nhi->ops->post_nvm_auth(nhi);
 		}
 		return 0;
@@ -2843,7 +2843,7 @@ static int tb_switch_add_dma_port(struct tb_switch *sw)
 
 	/* Now we can allow root port to suspend again */
 	if (!tb_route(sw)) {
-		if (nhi->ops->post_nvm_auth)
+		if (TB_NHI_HAS_OP(nhi, post_nvm_auth))
 			nhi->ops->post_nvm_auth(nhi);
 	}
 
-- 
2.45.2


