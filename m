Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DFE606A33E
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 04:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xb3MeQlb;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lOBKloMt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=8/n4JK4vwHfHFmXDe1L+7MMRWEu7m4jAz8d3ULCDnJY=; b=xb3MeQlbeXVkL5TwQgPqCfMxGi
	KYbW78z+sFyWUVKDRcR5/03NGCrIeAFW7SrXauWlMG092+ArrSVsh/Ky5+YEbATWdhkmJIpGbldzS
	Oax6rxdoBoeL+UnQultgGVMI2DMQUY5MQVR0yxPGLitn3L4CeWibYTwO8/b0ZOOxf241UiCnpFB4x
	Z4c6MgZB8oGOTdf1fhSJ5+qDLSWA0qJdLNRnXen3UibIIDe0KvMzjSqoh29AmNMSfwByOuzRXhMoC
	t9Mnz+IG8NaKc0WgZaehbQAKYVVwR4ohBQEXN0I3Fs5mHo9mLpeHjYrLW5oOPeKX71WCAWjY6k9dG
	qMHGgsNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEKD-00000002RzT-0O6d;
	Sat, 12 Dec 2026 04:03:09 +0000
Received: from m16.mail.163.com ([220.197.31.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcEK9-00000002RxG-3Zqw;
	Sat, 12 Dec 2026 04:03:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=8/
	n4JK4vwHfHFmXDe1L+7MMRWEu7m4jAz8d3ULCDnJY=; b=lOBKloMtj6MDHgWfy/
	nVVgZ/efyPs2LRkhg1rk9RgtO/EGuWiempiJq7Dt7kiczCWdqKki8lwX2hxW5uyK
	pJJUPH+pfAd9AMfIVbjnv2U2J4L3ZBKwvUZaAfG4Ya4zGhWTCSNC7FB893WHsagZ
	IrawkEXs6EeDnFGmV4cyTDM6I=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgBHsYdhxxxr3816LQ--.59S2;
	Sat, 12 Dec 2026 12:02:42 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Yong Wu <yong.wu@mediatek.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: iommu@lists.linux.dev,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iommu/mediatek-v1: clear m4u_dom before freeing domain
Date: Sat, 12 Dec 2026 12:02:40 +0800
Message-ID: <20261212040240.44448-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PygvCgBHsYdhxxxr3816LQ--.59S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGw1rJw4kXFykXFy5try7KFg_yoWrZr4kpF
	WUGrsIvrWUtr18AF4DCr17u34FgFZ2yFy7Ww15Kws3Wry3KryDCanrXFyrGF9ayrWxCw47
	Ars0kr9rur4jyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jAHUDUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC2wLrf2scx2KFAgAA3Y
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_200306_402838_0F8AC1C4 
X-CRM114-Status: GOOD (  13.90  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_iommu_v1_domain_free() frees the page table and domain without
clearing data->m4u_dom or synchronizing with mtk_iommu_v1_isr(), leaving
a dangling pointer for fault interrupts. It also dereferences dom->data
for domains that were never finalized.

Attach publishes data->m4u_dom before finalisation succeeds, and resume
dereferences it unconditionally.

Publish m4u_dom only after finalisation, clear it and synchronize the IRQ
before freeing the domain, and add NULL checks in the free, ISR, and
resume paths.

LLM assistance was used for code review.
Compile-tested on x86_64; runtime testing was not performed due to lack
of the required hardware.

Fixes: b17336c55d89 ("iommu/mediatek: add support for mtk iommu generation one HW")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/iommu/mtk_iommu_v1.c | 35 ++++++++++++++++++++---------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/drivers/iommu/mtk_iommu_v1.c b/drivers/iommu/mtk_iommu_v1.c
index 66df5bb67..52572802e 100644
--- a/drivers/iommu/mtk_iommu_v1.c
+++ b/drivers/iommu/mtk_iommu_v1.c
@@ -204,7 +204,7 @@ static void mtk_iommu_v1_tlb_flush_range(struct mtk_iommu_v1_data *data,
 static irqreturn_t mtk_iommu_v1_isr(int irq, void *dev_id)
 {
 	struct mtk_iommu_v1_data *data = dev_id;
-	struct mtk_iommu_v1_domain *dom = data->m4u_dom;
+	struct mtk_iommu_v1_domain *dom = READ_ONCE(data->m4u_dom);
 	u32 int_state, regval, fault_iova, fault_pa;
 	unsigned int fault_larb, fault_port;
 
@@ -222,8 +222,8 @@ static irqreturn_t mtk_iommu_v1_isr(int irq, void *dev_id)
 	 * MTK v1 iommu HW could not determine whether the fault is read or
 	 * write fault, report as read fault.
 	 */
-	if (report_iommu_fault(&dom->domain, data->dev, fault_iova,
-			IOMMU_FAULT_READ))
+	if (!dom || report_iommu_fault(&dom->domain, data->dev, fault_iova,
+				       IOMMU_FAULT_READ))
 		dev_err_ratelimited(data->dev,
 			"fault type=0x%x iova=0x%x pa=0x%x larb=%d port=%d\n",
 			int_state, fault_iova, fault_pa,
@@ -262,10 +262,9 @@ static void mtk_iommu_v1_config(struct mtk_iommu_v1_data *data,
 	}
 }
 
-static int mtk_iommu_v1_domain_finalise(struct mtk_iommu_v1_data *data)
+static int mtk_iommu_v1_domain_finalise(struct mtk_iommu_v1_data *data,
+					struct mtk_iommu_v1_domain *dom)
 {
-	struct mtk_iommu_v1_domain *dom = data->m4u_dom;
-
 	spin_lock_init(&dom->pgtlock);
 
 	dom->pgt_va = dma_alloc_coherent(data->dev, M2701_IOMMU_PGT_SIZE,
@@ -298,9 +297,15 @@ static void mtk_iommu_v1_domain_free(struct iommu_domain *domain)
 	struct mtk_iommu_v1_domain *dom = to_mtk_domain(domain);
 	struct mtk_iommu_v1_data *data = dom->data;
 
-	dma_free_coherent(data->dev, M2701_IOMMU_PGT_SIZE,
-			dom->pgt_va, dom->pgt_pa);
-	kfree(to_mtk_domain(domain));
+	if (data) {
+		if (READ_ONCE(data->m4u_dom) == dom) {
+			WRITE_ONCE(data->m4u_dom, NULL);
+			synchronize_irq(data->irq);
+		}
+		dma_free_coherent(data->dev, M2701_IOMMU_PGT_SIZE,
+				  dom->pgt_va, dom->pgt_pa);
+	}
+	kfree(dom);
 }
 
 static int mtk_iommu_v1_attach_device(struct iommu_domain *domain,
@@ -318,12 +323,10 @@ static int mtk_iommu_v1_attach_device(struct iommu_domain *domain,
 		return 0;
 
 	if (!data->m4u_dom) {
-		data->m4u_dom = dom;
-		ret = mtk_iommu_v1_domain_finalise(data);
-		if (ret) {
-			data->m4u_dom = NULL;
+		ret = mtk_iommu_v1_domain_finalise(data, dom);
+		if (ret)
 			return ret;
-		}
+		WRITE_ONCE(data->m4u_dom, dom);
 	}
 
 	mtk_iommu_v1_config(data, dev, true);
@@ -748,10 +751,12 @@ static int __maybe_unused mtk_iommu_v1_suspend(struct device *dev)
 static int __maybe_unused mtk_iommu_v1_resume(struct device *dev)
 {
 	struct mtk_iommu_v1_data *data = dev_get_drvdata(dev);
+	struct mtk_iommu_v1_domain *dom = READ_ONCE(data->m4u_dom);
 	struct mtk_iommu_v1_suspend_reg *reg = &data->reg;
 	void __iomem *base = data->base;
 
-	writel_relaxed(data->m4u_dom->pgt_pa, base + REG_MMU_PT_BASE_ADDR);
+	if (dom)
+		writel_relaxed(dom->pgt_pa, base + REG_MMU_PT_BASE_ADDR);
 	writel_relaxed(reg->standard_axi_mode,
 		       base + REG_MMU_STANDARD_AXI_MODE);
 	writel_relaxed(reg->dcm_dis, base + REG_MMU_DCM);

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0


