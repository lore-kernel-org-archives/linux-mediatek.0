Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72A3606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 03:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vmw2sABl;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Bb3huaHz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zxucQxKV8/TYRJaYLRA9+ryNybyfR2GMeZNqi6Tg698=; b=vmw2sABlh4QjNJUeQLASVoY/te
	i88fxMSTwaCBByVGrjbCFFL6hQqvnpQ8m5lLOl+BIrUEaz6e3erNedcJ7PyxkDsWeAyo+CzCgU4jU
	vIb+0/hZ6DykIOwDwEH3vAoazbSd2GL+/mleDYLvQFjgSLe4Uy4LC9B2iq8BwlCU4AWGdqU6FTLT8
	NIwT+qqdSCEj9BKZ8+Gy6P8JHonOdqK+nP0VJESm6R+S2yrA/2BU6+eCTSZ84uqC+lGyslTUtqXaY
	E4C5ALAyYphNm1+lGm+omRzomlSvdWA04hpuBE+XqIhdMcLnALGuyDvwUvuvLtRT25BlTlVtMKz1p
	9eo7CYxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIvC-00000009VcN-1yUJ;
	Tue, 15 Dec 2026 03:09:46 +0000
Received: from m16.mail.163.com ([220.197.31.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdIv8-00000009VbV-3DsT;
	Tue, 15 Dec 2026 03:09:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=zx
	ucQxKV8/TYRJaYLRA9+ryNybyfR2GMeZNqi6Tg698=; b=Bb3huaHzkOhbGXb1p8
	G5g8F2TNRleVjDG2vXvF4ceMXfD5ridRoWkbhv7/M5TSuHUNJ6MLyFoC6g84fP0g
	TPjFZ/Plcmq2MMCv2mOwGKgG8EpDfCV4bMLvrGqCniyEko70zNJpIh8E7CiIiVr1
	a4CgYGHc8+baoN7KAspOTB/6E=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3V6FbryBrWWIZPw--.43074S2;
	Tue, 15 Dec 2026 11:09:16 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Yong Wu <yong.wu@mediatek.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: iommu@lists.linux.dev,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH v2] iommu/mediatek-v1: clear m4u_dom before freeing domain
Date: Tue, 15 Dec 2026 11:09:15 +0800
Message-ID: <20261215030915.276361-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3V6FbryBrWWIZPw--.43074S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtFWUGF1DAw17uF1xArW3GFg_yoWxJF13pF
	WUGFsxtr4UJr18AFnrur47u34Fqrs2vFy7Ww15Kan3Wry3KryqkanrAFyFkFyIyrWxCw42
	qr45CrZxur1jyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jACztUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC9x3leWsgr10jNwAA3b
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_190943_178689_8BEDA5E7 
X-CRM114-Status: GOOD (  18.80  )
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
a dangling pointer for fault interrupts.  It also dereferences
dom->data for domains that were never finalized.  In addition,
mtk_iommu_v1_attach_device() modifies and publishes data->m4u_dom
without serialization across client devices sharing the IOMMU, and
mtk_iommu_v1_resume() dereferences data->m4u_dom unconditionally.

Add a mutex in struct mtk_iommu_v1_data to serialize
mtk_iommu_v1_domain_finalise(), domain publication via
smp_store_release(), resume register restore, and clearing of
data->m4u_dom in mtk_iommu_v1_domain_free().  Call synchronize_irq()
after clearing data->m4u_dom before freeing the page table and domain,
and guard the ISR and free paths against NULL pointers.

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: b17336c55d89 ("iommu/mediatek: add support for mtk iommu generation one HW")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
v1 -> v2:
- Add mutex data->lock in struct mtk_iommu_v1_data to serialize
  mtk_iommu_v1_domain_finalise(), data->m4u_dom publication via
  smp_store_release(), resume restore, and teardown clearing.
- Pair smp_load_acquire(&data->m4u_dom) in mtk_iommu_v1_isr() with
  smp_store_release() in attach.

v1: https://lore.kernel.org/r/20261212040240.44448-1-junlin_0118@163.com
 drivers/iommu/mtk_iommu_v1.c | 49 +++++++++++++++++++++++++++---------
 1 file changed, 37 insertions(+), 12 deletions(-)

diff --git a/drivers/iommu/mtk_iommu_v1.c b/drivers/iommu/mtk_iommu_v1.c
index 66df5bb67..6dd374a50 100644
--- a/drivers/iommu/mtk_iommu_v1.c
+++ b/drivers/iommu/mtk_iommu_v1.c
@@ -19,6 +19,7 @@
 #include <linux/iopoll.h>
 #include <linux/list.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/of_address.h>
 #include <linux/of_irq.h>
 #include <linux/of_platform.h>
@@ -109,6 +110,8 @@ struct mtk_iommu_v1_data {
 	struct device			*dev;
 	struct clk			*bclk;
 	phys_addr_t			protect_base; /* protect memory base */
+	/* Serializes m4u_dom finalisation, resume, and teardown */
+	struct mutex			lock;
 	struct mtk_iommu_v1_domain	*m4u_dom;
 
 	struct iommu_device		iommu;
@@ -204,7 +207,8 @@ static void mtk_iommu_v1_tlb_flush_range(struct mtk_iommu_v1_data *data,
 static irqreturn_t mtk_iommu_v1_isr(int irq, void *dev_id)
 {
 	struct mtk_iommu_v1_data *data = dev_id;
-	struct mtk_iommu_v1_domain *dom = data->m4u_dom;
+	/* Pairs with smp_store_release() in mtk_iommu_v1_attach_device() */
+	struct mtk_iommu_v1_domain *dom = smp_load_acquire(&data->m4u_dom);
 	u32 int_state, regval, fault_iova, fault_pa;
 	unsigned int fault_larb, fault_port;
 
@@ -222,8 +226,8 @@ static irqreturn_t mtk_iommu_v1_isr(int irq, void *dev_id)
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
@@ -262,9 +266,9 @@ static void mtk_iommu_v1_config(struct mtk_iommu_v1_data *data,
 	}
 }
 
-static int mtk_iommu_v1_domain_finalise(struct mtk_iommu_v1_data *data)
+static int mtk_iommu_v1_domain_finalise(struct mtk_iommu_v1_data *data,
+					struct mtk_iommu_v1_domain *dom)
 {
-	struct mtk_iommu_v1_domain *dom = data->m4u_dom;
 
 	spin_lock_init(&dom->pgtlock);
 
@@ -298,9 +302,22 @@ static void mtk_iommu_v1_domain_free(struct iommu_domain *domain)
 	struct mtk_iommu_v1_domain *dom = to_mtk_domain(domain);
 	struct mtk_iommu_v1_data *data = dom->data;
 
-	dma_free_coherent(data->dev, M2701_IOMMU_PGT_SIZE,
-			dom->pgt_va, dom->pgt_pa);
-	kfree(to_mtk_domain(domain));
+	if (data) {
+		bool need_sync = false;
+
+		mutex_lock(&data->lock);
+		if (data->m4u_dom == dom) {
+			WRITE_ONCE(data->m4u_dom, NULL);
+			need_sync = true;
+		}
+		mutex_unlock(&data->lock);
+
+		if (need_sync)
+			synchronize_irq(data->irq);
+		dma_free_coherent(data->dev, M2701_IOMMU_PGT_SIZE,
+				  dom->pgt_va, dom->pgt_pa);
+	}
+	kfree(dom);
 }
 
 static int mtk_iommu_v1_attach_device(struct iommu_domain *domain,
@@ -317,14 +334,17 @@ static int mtk_iommu_v1_attach_device(struct iommu_domain *domain,
 	if (mtk_mapping->domain != domain)
 		return 0;
 
+	mutex_lock(&data->lock);
 	if (!data->m4u_dom) {
-		data->m4u_dom = dom;
-		ret = mtk_iommu_v1_domain_finalise(data);
+		ret = mtk_iommu_v1_domain_finalise(data, dom);
 		if (ret) {
-			data->m4u_dom = NULL;
+			mutex_unlock(&data->lock);
 			return ret;
 		}
+		/* Publish domain after pgt_va/pgt_pa init for ISR readers */
+		smp_store_release(&data->m4u_dom, dom);
 	}
+	mutex_unlock(&data->lock);
 
 	mtk_iommu_v1_config(data, dev, true);
 	return 0;
@@ -620,6 +640,7 @@ static int mtk_iommu_v1_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	data->dev = dev;
+	mutex_init(&data->lock);
 
 	/* Protect memory. HW will access here while translation fault.*/
 	protect = devm_kcalloc(dev, 2, MTK_PROTECT_PA_ALIGN,
@@ -751,7 +772,11 @@ static int __maybe_unused mtk_iommu_v1_resume(struct device *dev)
 	struct mtk_iommu_v1_suspend_reg *reg = &data->reg;
 	void __iomem *base = data->base;
 
-	writel_relaxed(data->m4u_dom->pgt_pa, base + REG_MMU_PT_BASE_ADDR);
+	mutex_lock(&data->lock);
+	if (data->m4u_dom)
+		writel_relaxed(data->m4u_dom->pgt_pa,
+			       base + REG_MMU_PT_BASE_ADDR);
+	mutex_unlock(&data->lock);
 	writel_relaxed(reg->standard_axi_mode,
 		       base + REG_MMU_STANDARD_AXI_MODE);
 	writel_relaxed(reg->dcm_dis, base + REG_MMU_DCM);

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0


