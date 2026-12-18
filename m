Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89759606A32C
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 06:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k9NUWu20;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=I8xoAHjA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BUFYa97fV0TIZmGPB2a4z8kNI3sTBu3TPmDpc9/8cY0=; b=k9NUWu20GNNlZGwL1SDDynSyjC
	+DoPEHJCatWrOsW+JbWbJLToK7qNdlKtDahY8BeWyGEBdIxtit8hbvuuOhNZwW1QQyCg+eNybjcJ3
	cehWyRVcjVxs4f9IHOyiJrTxolhpBsXsLRvDb9pyBydLkyokg47vs1veM3285AeWOZop24RWQqi9e
	tsnU/18vjj01MC55OG3LC68N/HPT8S2UZHs87WTJ3OsVmYw1V43NuICwvFdQmzUN8/sj09eG5nkww
	ea+lt0XiX8Xc72zicKebQOczH8vC32mrQJ9vq1/4v+oLuB31ZQESpQBcyCj3DWPyLMM57XSq1bW32
	udRzgG9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRI0-00000001JCw-43ED;
	Fri, 18 Dec 2026 06:18:01 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeREd-00000001IDI-3aa9;
	Fri, 18 Dec 2026 06:14:49 +0000
X-UUID: 47d499fcfaaa11f1a36277631523a8d6-20261217
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=BUFYa97fV0TIZmGPB2a4z8kNI3sTBu3TPmDpc9/8cY0=;
	b=I8xoAHjAxEI7KgP8osWnnG2shFdL49XN/EoNh1Aa0R4EF9EPjjAS8OQxWP7veU7s9JicVYGFCTj6QdaqqwKdvOAGX/QRLqgPTR7dJQSogq5tYaNqBVQ70VwirbKHoAs3XtPAempK6VhVVMHf86rG11HnPEUjJTAPGwu2ds1/Sug=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:7149d9db-766c-45f4-877d-ae263034d679,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:eebbb74a-84be-47d5-8163-313ba852bcee,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 47d499fcfaaa11f1a36277631523a8d6-20261217
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw01.mediatek.com
	(envelope-from <chunfeng.yun@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 170077337; Thu, 17 Dec 2026 23:14:28 -0700
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 14:14:25 +0800
Received: from gcnsap21.gcn.mediatek.inc (10.17.81.22) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 18 Dec 2026 14:14:25 +0800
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
Subject: [PATCH v5 10/11] thunderbolt: Switch non-MSI-X interrupt to threaded IRQ
Date: Fri, 18 Dec 2026 14:13:46 +0800
Message-ID: <20261218061406.2269472-11-chunfeng.yun@mediatek.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
References: <20261218061406.2269472-1-chunfeng.yun@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_221435_683478_B38E06E7 
X-CRM114-Status: GOOD (  20.37  )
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

In the non-MSI-X path, the primary interrupt handler uses a hard-IRQ
top-half (nhi_isr) that simply schedules a work item (nhi_interrupt_work)
to inspect and clear the ring interrupt status registers.

While this works for edge-triggered interrupts (such as PCIe MSI),
platform-attached NHI controllers on ARM64 SoCs often use level-triggered
interrupts from the interrupt controller (such as ARM GIC). With a
level-triggered interrupt, returning IRQ_HANDLED from the top-half before
the hardware interrupt status is acknowledged and cleared in the work
item leaves the interrupt line asserted. The interrupt controller
immediately re-asserts the IRQ, may cause a interrupt storm that starves
the CPU before the work item ever has a chance to run.

Switch the interrupt handling to a threaded IRQ using
devm_request_threaded_irq() with IRQF_ONESHOT. The interrupt core will
keep the line masked until the threaded handler (nhi_interrupt_thread)
runs and clears the ring interrupt status.

Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
---
new patch.

Here is a rough comparison of the interrupt counts (averaged over 5 runs):

1. Driver probe / loading:
   - Top-half + workqueue: ~500
   - Threaded IRQ:         ~150

2. USB4 dock plug/unplug test:
   - Top-half + workqueue: ~33,000
   - Threaded IRQ:         ~4,000

Since I haven't run a heavy stress test yet, I did not encounter an
interrupt storm, though theoretically it could happen with the top-half
approach.

As shown above, using a threaded IRQ (with IRQF_ONESHOT) keeps the interrupt
masked until the thread finishes processing, which significantly reduces
the total interrupt count and prevents potential interrupt storms.

---
 drivers/thunderbolt/nhi.c   | 27 ++++++++-------------------
 include/linux/thunderbolt.h |  5 +----
 2 files changed, 9 insertions(+), 23 deletions(-)

diff --git a/drivers/thunderbolt/nhi.c b/drivers/thunderbolt/nhi.c
index cd0cd66b4c46..14e867ff65cf 100644
--- a/drivers/thunderbolt/nhi.c
+++ b/drivers/thunderbolt/nhi.c
@@ -911,7 +911,7 @@ void tb_ring_free(struct tb_ring *ring)
 	spin_lock_irq(&ring->nhi->lock);
 	/*
 	 * Dissociate the ring from the NHI. This also ensures that
-	 * nhi_interrupt_work cannot reschedule ring->work.
+	 * nhi_interrupt_thread cannot reschedule ring->work.
 	 */
 	if (ring->is_tx)
 		ring->nhi->tx_rings[ring->hop] = NULL;
@@ -940,7 +940,7 @@ void tb_ring_free(struct tb_ring *ring)
 
 	/*
 	 * ring->work can no longer be scheduled (it is scheduled only
-	 * by nhi_interrupt_work, ring_stop and tb_ring_msix). Wait for it
+	 * by nhi_interrupt_thread, ring_stop and tb_ring_msix). Wait for it
 	 * to finish before freeing the ring.
 	 */
 	flush_work(&ring->work);
@@ -969,9 +969,9 @@ int tb_ring_throttling(struct tb_ring *ring, unsigned int interval_nsec)
 }
 EXPORT_SYMBOL_GPL(tb_ring_throttling);
 
-static void nhi_interrupt_work(struct work_struct *work)
+static irqreturn_t nhi_interrupt_thread(int irq, void *data)
 {
-	struct tb_nhi *nhi = container_of(work, typeof(*nhi), interrupt_work);
+	struct tb_nhi *nhi = data;
 	int value = 0; /* Suppress uninitialized usage warning. */
 	int bit;
 	int hop = -1;
@@ -1017,12 +1017,6 @@ static void nhi_interrupt_work(struct work_struct *work)
 		spin_unlock(&ring->lock);
 	}
 	spin_unlock_irq(&nhi->lock);
-}
-
-static irqreturn_t nhi_isr(int irq, void *data)
-{
-	struct tb_nhi *nhi = data;
-	schedule_work(&nhi->interrupt_work);
 	return IRQ_HANDLED;
 }
 
@@ -1179,13 +1173,8 @@ static void nhi_shutdown(struct tb_nhi *nhi)
 	}
 	nhi_disable_interrupts(nhi);
 
-	/*
-	 * We have to release the irq before calling flush_work. Otherwise an
-	 * already executing IRQ handler could call schedule_work again.
-	 */
 	if (nhi->irq > 0) {
 		devm_free_irq(nhi->dev, nhi->irq, nhi);
-		flush_work(&nhi->interrupt_work);
 	}
 
 	if (TB_NHI_HAS_OP(nhi, shutdown))
@@ -1282,16 +1271,16 @@ int tb_nhi_probe(struct tb_nhi *nhi)
 
 	spin_lock_init(&nhi->lock);
 
-	INIT_WORK(&nhi->interrupt_work, nhi_interrupt_work);
-
 	nhi_reset(nhi);
 
 	/* In case someone left them on. */
 	nhi_disable_interrupts(nhi);
 
 	if (nhi->irq > 0) {
-		res = devm_request_irq(dev, nhi->irq, nhi_isr, IRQF_NO_SUSPEND,
-				       "thunderbolt", nhi);
+		res = devm_request_threaded_irq(dev, nhi->irq, NULL,
+						nhi_interrupt_thread,
+						IRQF_NO_SUSPEND | IRQF_ONESHOT,
+						"thunderbolt", nhi);
 		if (res)
 			return res;
 	}
diff --git a/include/linux/thunderbolt.h b/include/linux/thunderbolt.h
index d12f0b0dd146..b56d5d528dba 100644
--- a/include/linux/thunderbolt.h
+++ b/include/linux/thunderbolt.h
@@ -500,7 +500,7 @@ void tb_service_properties_changed(struct tb_service *svc);
 /**
  * struct tb_nhi - thunderbolt native host interface
  * @lock: Must be held during ring creation/destruction. Is acquired by
- *	  interrupt_work when dispatching interrupts to individual rings.
+ *	  interrupt handler when dispatching interrupts to individual rings.
  * @dev: Device associated with this NHI instance
  * @ops: NHI specific optional ops
  * @iobase: MMIO space of the NHI
@@ -510,8 +510,6 @@ void tb_service_properties_changed(struct tb_service *svc);
  * @going_away: The host controller device is about to disappear so when
  *		this flag is set, avoid touching the hardware anymore.
  * @iommu_dma_protection: An IOMMU will isolate external-facing ports.
- * @interrupt_work: Work scheduled to handle ring interrupt when no
- *		    MSI-X is used.
  * @irq: Interrupt number of NHI when MSI-X is not used.
  * @hop_count: Number of rings (end point hops) supported by NHI.
  * @quirks: NHI specific quirks if any
@@ -532,7 +530,6 @@ struct tb_nhi {
 	u32 *interrupt_mask;
 	bool going_away;
 	bool iommu_dma_protection;
-	struct work_struct interrupt_work;
 	int irq;
 	u32 hop_count;
 	unsigned long quirks;
-- 
2.45.2


