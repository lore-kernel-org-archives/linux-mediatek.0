Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45D7606A323
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 10:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nr6yWbtO;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=SKX4q0T/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=By276oYct/u+TXb1fHrgasWVgDpBROqdqR6dYInSeMg=; b=nr6yWbtOcVQvvR
	5kwkkYugrkqCQsWsUTAGWjB5B20PDw3PtOvGxqu8TAwnO+RgzHndRLqUiVpumtX233cZBdqYQuZhs
	Qt/BxS1pWzWprRkGHaKjZoBdkuntJnSDOznODsDMMPTa7VTTOZyZbZ6hvdVU98k86ozOh91YJ3Su3
	kNZBzmako+8JvQByrO8NAdn4ReC+IQLjDAR10J7nxNaDxmthk6SJBUv6vujNvOon1OHf+TCFfsX4X
	/V7l73e++KRxVMAA4mec7LQ4dyBrT33Nq63Rf1uGSk8+Kft3iX4wFvAXbJFRNbCJwgIewoSlKudnj
	H/t14K/R+JqnOGBqgd4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbZR-0000000EbIb-1osJ;
	Thu, 10 Dec 2026 10:40:17 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbZJ-0000000EbCZ-09Xs;
	Thu, 10 Dec 2026 10:40:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796899206;
	bh=kVnOBbHnc0HGbA4kZX21JOlrmF+5UmhSvt+Hxw1E1UY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=SKX4q0T/3L+WaQHOSGNRqfVwQOfdYEGnflZFZDhAMrqtF1p2cwnkdR1yXyN/o5XOo
	 MI1hqoEafWrik9oYqRejlepD6j/Ov2qu76fGdNgVLf5Du4AkyakJUQTZ/Z5xcooPg+
	 5mge0rBaQpGmo8+NLGcdJ9Qngeh6OgrhY0cIysqHm2NhQRxgnljlQQa49KxogmMSq7
	 rTFtsKmWR5bzpVoKPbuHXRy5G90DB8Whg5pxYAh52WEYNVLzGbJnpkfsJMDJT2srmw
	 mN4shTN9KZ0RhFbFVyjyg7QfCNKtVrzbxolAlqRts4EIUpueg119ZkzAQV2FSXo9Qz
	 eeDRbPs/PFHmw==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 40F5B17E061F;
	Thu, 10 Dec 2026 11:40:06 +0100 (CET)
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: abelvesa@kernel.org
Cc: sboyd@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	nfraprado@collabora.com,
	gregkh@linuxfoundation.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	kernel@collabora.com
Subject: [PATCH 2/3] spmi: mtk-pmif: Convert RCS interrupt to threaded nested handler
Date: Thu, 10 Dec 2026 11:34:39 +0100
Message-ID: <20261210103440.11083-3-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
References: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_024009_270528_884D2C6E 
X-CRM114-Status: GOOD (  16.15  )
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

The MediaTek SPMI 2.0 Controller's Request Capable Slave (RCS)
IRQ serves to dispatch interrupt indications from devices under
the bus, and those may need to use threaded handlers to avoid
blocking for too much.

Convert the RCS interrupt dispatcher to request a threaded IRQ
by itself both as an improvement to avoid blocking in the second
level (where the first one is EINT or GIC, and the second one is
this driver), and for other drivers for devices sitting under
the SPMI bus to also be able to use threaded interrupts.

Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
---
 drivers/spmi/spmi-mtk-pmif.c | 46 ++++++++++++++++++++++--------------
 1 file changed, 28 insertions(+), 18 deletions(-)

diff --git a/drivers/spmi/spmi-mtk-pmif.c b/drivers/spmi/spmi-mtk-pmif.c
index bc36855eba91..d93a8da8c8d6 100644
--- a/drivers/spmi/spmi-mtk-pmif.c
+++ b/drivers/spmi/spmi-mtk-pmif.c
@@ -491,10 +491,9 @@ static int pmif_spmi_write_cmd(struct spmi_controller *ctrl, u8 opc, u8 sid,
 	return 0;
 }
 
-static void mtk_spmi_handle_chained_irq(struct irq_desc *desc)
+static irqreturn_t mtk_spmi_irq_thread(int irq, void *data)
 {
-	struct pmif_bus *pbus = irq_desc_get_handler_data(desc);
-	struct irq_chip *chip = irq_desc_get_chip(desc);
+	struct pmif_bus *pbus = data;
 	struct pmif *arb = to_mtk_pmif(pbus->ctrl);
 	u8 regidx_min, regidx_max;
 	bool irq_handled = false;
@@ -506,31 +505,35 @@ static void mtk_spmi_handle_chained_irq(struct irq_desc *desc)
 	regidx_max = pbus->irq_max_sid / 4;
 	regidx_max += SPMI_SLV_3_0_EINT;
 
-	chained_irq_enter(chip, desc);
-
 	for (i = regidx_min; i <= regidx_max; i++) {
 		u32 val = mtk_spmi_readl(arb, pbus, i);
 
 		while (val) {
+			unsigned int virq;
 			u8 bit = __ffs(val);
 			u8 bank = bit / 8;
 			u8 sid = ((i - SPMI_SLV_3_0_EINT) * 4) + bank;
+			u32 bank_mask = PMIF_RCS_IRQ_MASK << (8 * bank);
+
+			val &= ~bank_mask;
 
-			val &= ~(PMIF_RCS_IRQ_MASK << (8 * bank));
+			virq = irq_find_mapping(pbus->dom, sid);
 
-			/* Check if IRQs for this SID are enabled */
-			if (!(pbus->irq_en & BIT(sid)))
+			/*
+			 * Check if IRQs for this SID are enabled and mapped; if not,
+			 * mask the unhandled SIDs to avoid interrupt storms.
+			 */
+			if (!virq || !(pbus->irq_en & BIT(sid))) {
+				mtk_spmi_writel(arb, pbus, bank_mask, i);
 				continue;
+			}
 
-			generic_handle_domain_irq_safe(pbus->dom, sid);
+			handle_nested_irq(virq);
 			irq_handled = true;
 		}
 	}
 
-	if (!irq_handled)
-		handle_bad_irq(desc);
-
-	chained_irq_exit(chip, desc);
+	return irq_handled ? IRQ_HANDLED : IRQ_NONE;
 }
 
 static void mtk_spmi_rcs_irq_eoi(struct irq_data *d)
@@ -632,7 +635,9 @@ static int mtk_spmi_rcs_irq_alloc(struct irq_domain *d, unsigned int virq,
 		irq_set_lockdep_class(virq, &mtk_spmi_rcs_irqlock_class,
 				      &mtk_spmi_rcs_irqreq_class);
 		irq_domain_set_info(d, virq, hwirq, &mtk_spmi_rcs_irq_chip,
-				    pbus, handle_level_irq, NULL, NULL);
+				    pbus, handle_simple_irq, NULL, NULL);
+		irq_set_parent(virq, pbus->irq);
+		irq_set_nested_thread(virq, true);
 	}
 
 	return 0;
@@ -698,8 +703,8 @@ static void mtk_spmi_irq_remove(struct pmif_bus *pbus)
 	if (!pbus->dom)
 		return;
 
-	irq_set_chained_handler_and_data(pbus->irq, NULL, NULL);
 	irq_domain_remove(pbus->dom);
+	irq_dispose_mapping(pbus->irq);
 }
 
 static int mtk_spmi_bus_probe(struct platform_device *pdev,
@@ -773,13 +778,18 @@ static int mtk_spmi_bus_probe(struct platform_device *pdev,
 
 	raw_spin_lock_init(&pbus->lock);
 
+	if (pbus->dom) {
+		err = devm_request_threaded_irq(&pdev->dev, pbus->irq,
+						NULL, mtk_spmi_irq_thread,
+						IRQF_ONESHOT, dev_name(&ctrl->dev), pbus);
+		if (err)
+			goto err_remove_irq;
+	}
+
 	err = spmi_controller_add(ctrl);
 	if (err)
 		goto err_remove_irq;
 
-	if (pbus->dom)
-		irq_set_chained_handler_and_data(pbus->irq, mtk_spmi_handle_chained_irq, pbus);
-
 	return 0;
 
 err_remove_irq:
-- 
2.56.1


