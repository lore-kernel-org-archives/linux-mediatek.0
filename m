Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52EF606A31D
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 11:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ky6HVlNw;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=kKwcrw2I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4XJZtgGg31IV+BlTO692C4PkpSoIKeijJF+HmEUmk84=; b=Ky6HVlNwbXXfFm
	llKbmhPNAqXtbbZNzg9PsB7QnoPt2mNyHRJBy8jckZiwv+RF2l4OLfg3+6BwynFtVUES5RdpQsYkW
	040u88pvGkAQ+wAjEjntPmQmNQD5wTdgBX9alNk82CTnAHA09IIAnz3TCgXMsYKDk1+GlPDoeOjUC
	u1lAKt3CWNNH6+BFt+hHlH1nbOzWs5v8dI/SVaO98VbYSiefTM9XMRu3tkWWKzDlZ6moWsveHuTU3
	9+9W5MIh917MC3orNPOdSe52oyZWePRMcoLdsGbQxxRRFlVBfzu3LNGG1O7aoPmQrxMx1eFW3rzOa
	I0EBvtX0j1Z9YUhpdSVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4i7-00000007RLP-26Qj;
	Mon, 14 Dec 2026 11:59:19 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4hy-00000007RDw-2bXk;
	Mon, 14 Dec 2026 11:59:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797249548;
	bh=A7E2S4DEuQ2EdHv8h0/jTvdY78Xhtd5noJ+4QkRAsT4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=kKwcrw2ITR3DZDMxhOaAn/Y3WkxbbWTd8NfaG0Jibw76/djYlbS2V32twMuC8oHqf
	 Fb7AdHFoM7rxZVR5t9Lq49I6ZcfMi5Sxev4FcZkupmVTWTmVw30uOFsb8I1tpoH5Kj
	 4zENda/+dhFETO+fODiKXP2ZxHVJ+kwPnGk0o75Hbav3g8baixObFzO2+Y43nyyqDZ
	 3+qyqqK4Ei0EgK4/CnXXWpXSIM1pSiNYteijL0jlA1sIbd02W9h3kjlzuOJ27D8TE5
	 /3sZMq4/tZK3T9mnqkXvJn62tWy8Y0xgc2cYwoIQXpqqXNRAcq0/sXZ7M904N5Cm29
	 SXfJw9c/2SsQA==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 12DC717E09F0;
	Mon, 14 Dec 2026 12:59:08 +0100 (CET)
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: tglx@kernel.org
Cc: radu@rendec.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	kernel@collabora.com
Subject: [PATCH v2 2/2] irqchip: Add support for the MediaTek VDisp Interrupt Crossbar
Date: Mon, 14 Dec 2026 12:59:02 +0100
Message-ID: <20261214115902.1974147-3-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214115902.1974147-1-angelogioacchino.delregno@collabora.com>
References: <20261214115902.1974147-1-angelogioacchino.delregno@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_035911_010208_13E961E2 
X-CRM114-Status: GOOD (  35.04  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a new driver for the Interrupt Crossbar found inside of the
MediaTek VDisp Controller, located in the Multimedia Subsystem
block of various MediaTek SoCs of which MT8196 is the only one
that is supported in this first version of the driver.

This is used to route the Multimedia Subsystem peripheral hardware
interrupts to free interrupt lines on the SoC (...usually to GIC).

Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
---
 drivers/irqchip/Kconfig         |  15 ++
 drivers/irqchip/Makefile        |   1 +
 drivers/irqchip/irq-mtk-vdisp.c | 398 ++++++++++++++++++++++++++++++++
 3 files changed, 414 insertions(+)
 create mode 100644 drivers/irqchip/irq-mtk-vdisp.c

diff --git a/drivers/irqchip/Kconfig b/drivers/irqchip/Kconfig
index 2ac43c21170e..2971a3f35b3e 100644
--- a/drivers/irqchip/Kconfig
+++ b/drivers/irqchip/Kconfig
@@ -452,6 +452,21 @@ config IRQ_MXS
 	select IRQ_DOMAIN
 	select STMP_DEVICE
 
+config MEDIATEK_VDISP_IRQ
+	tristate "MediaTek VDisp Interrupt Crossbar"
+	depends on ARCH_MEDIATEK || COMPILE_TEST
+	default ARCH_MEDIATEK && MTK_MMSYS
+	select IRQ_DOMAIN_HIERARCHY
+	help
+	  Say yes here to enable support for the Interrupt Crossbar of
+	  the VDisp controller, used to route the Multimedia Subsystem
+	  peripheral interrupts to free interrupt lines on MediaTek SoCs.
+
+	  To compile this driver as a module, choose M here: the module
+	  will be called irq-mtk-vdisp.
+
+	  If unsure, say N.
+
 config MSCC_OCELOT_IRQ
 	bool
 	select IRQ_DOMAIN
diff --git a/drivers/irqchip/Makefile b/drivers/irqchip/Makefile
index b37a55d7f75d..51bf86400fa5 100644
--- a/drivers/irqchip/Makefile
+++ b/drivers/irqchip/Makefile
@@ -79,6 +79,7 @@ obj-$(CONFIG_INGENIC_IRQ)		+= irq-ingenic.o
 obj-$(CONFIG_INGENIC_TCU_IRQ)		+= irq-ingenic-tcu.o
 obj-$(CONFIG_IMX_GPCV2)			+= irq-imx-gpcv2.o
 obj-$(CONFIG_PIC32_EVIC)		+= irq-pic32-evic.o
+obj-$(CONFIG_MEDIATEK_VDISP_IRQ)	+= irq-mtk-vdisp.o
 obj-$(CONFIG_MSCC_OCELOT_IRQ)		+= irq-mscc-ocelot.o
 obj-$(CONFIG_MVEBU_GICP)		+= irq-mvebu-gicp.o
 obj-$(CONFIG_MVEBU_ICU)			+= irq-mvebu-icu.o
diff --git a/drivers/irqchip/irq-mtk-vdisp.c b/drivers/irqchip/irq-mtk-vdisp.c
new file mode 100644
index 000000000000..734f3ddde56e
--- /dev/null
+++ b/drivers/irqchip/irq-mtk-vdisp.c
@@ -0,0 +1,398 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * MediaTek VideoDisplay Controller Interrupt Crossbar
+ *
+ * Copyright (C) 2026 Collabora Ltd.
+ * Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
+ */
+
+#include <linux/interrupt.h>
+#include <linux/io.h>
+#include <linux/irqchip.h>
+#include <linux/irqdomain.h>
+#include <linux/minmax.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_irq.h>
+#include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
+#include <linux/syscore_ops.h>
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+
+#define REG_VDISP_AO_INT_EN		0x0
+#  define VDISP_AO_CPU_INT_EN		BIT(0)
+#define REG_VDISP_AO_INT_SEL_G0		0x20
+
+#define REG_SLOT_MASK			GENMASK(7, 0)
+#define SLOTS_PER_REG			4
+#define BITS_PER_SLOT			8
+
+/**
+ * struct irq_mtk_vdisp_slot - Interrupt crossbar slot
+ * @hw_src_id: Identifier of the routed Hardware Interrupt
+ * @in_use:    Tracks whether this slot is used
+ */
+struct irq_mtk_vdisp_slot {
+	u8	hw_src_id;
+	bool	in_use;
+};
+
+/**
+ * struct irq_mtk_vdisp_pdata - SoC specific data
+ * @num_regs:        Number of registers available for this crossbar
+ * @num_irqs:        Total number of programmable interrupts in crossbar
+ * @gic_hwirq_start: First GIC interrupt of the crossbar
+ */
+struct irq_mtk_vdisp_pdata {
+	u8	num_regs;
+	u8	num_irqs;
+	u16	gic_hwirq_start;
+};
+
+/**
+ * struct irq_mtk_vdisp - Main driver structure
+ * @dev:         Pointer to struct device
+ * @base:        MMIO for this controller
+ * @hwdata:      SoC specific data
+ * @syscore:     Syscore structure for suspend/resume hooks
+ * @num_slots:   Number of total interrupt crossbar slots
+ * @slots:       Linear array of interrupt crossbar slots
+ */
+struct irq_mtk_vdisp {
+	struct device			 *dev;
+	void __iomem			 *base;
+	const struct irq_mtk_vdisp_pdata *hwdata;
+	struct syscore			 syscore;
+
+	size_t				 num_slots;
+	struct irq_mtk_vdisp_slot	 slots[] __counted_by(num_slots);
+};
+
+/**
+ * irq_mtk_vdisp_find_free_slot() - Find a free crossbar slot in controller
+ * @vdisp: Main driver structure
+ *
+ * Return: Index of a free crossbar slot, or -ENOENT if not found
+ */
+static int irq_mtk_vdisp_find_free_slot(struct irq_mtk_vdisp *vdisp)
+{
+	for (int i = 0; i < vdisp->num_slots; i++) {
+		if (!vdisp->slots[i].in_use)
+			return i;
+	}
+
+	return -ENOENT;
+}
+
+/**
+ * irq_mtk_vdisp_program_hw_slot() - Set interrupt routing for slot
+ * @vdisp:    Main driver structure
+ * @irq_slot: Interrupt slot to program
+ * @src_id:   Hardware interrupt to set in slot
+ */
+static void irq_mtk_vdisp_program_hw_slot(struct irq_mtk_vdisp *vdisp,
+					  int irq_slot, u32 src_id)
+{
+	unsigned int bit = (irq_slot % SLOTS_PER_REG) * BITS_PER_SLOT;
+	unsigned int reg = irq_slot / SLOTS_PER_REG;
+	unsigned int offset = reg * SLOTS_PER_REG;
+	u32 val;
+
+	val = readl(vdisp->base + REG_VDISP_AO_INT_SEL_G0 + offset);
+	val &= ~(REG_SLOT_MASK << bit);
+	val |= (src_id << bit);
+	writel(val, vdisp->base + REG_VDISP_AO_INT_SEL_G0 + offset);
+}
+
+static struct irq_chip mtk_vdisp_irqchip = {
+	.name		= "mediatek-vdisp",
+	.irq_startup	= irq_chip_startup_parent,
+	.irq_mask	= irq_chip_mask_parent,
+	.irq_unmask	= irq_chip_unmask_parent,
+	.irq_eoi	= irq_chip_eoi_parent,
+	.irq_retrigger	= irq_chip_retrigger_hierarchy,
+	.irq_set_type	= irq_chip_set_type_parent,
+	.irq_set_affinity = IS_ENABLED(CONFIG_SMP) ? irq_chip_set_affinity_parent : NULL,
+};
+
+static int irq_mtk_vdisp_domain_translate(struct irq_domain *d, struct irq_fwspec *fwspec,
+					  unsigned long *out_hwirq, unsigned int *out_type)
+{
+	/* Only SPI supported, PPIs cannot be routed by crossbar */
+	if (fwspec->param_count == 3 && fwspec->param[0] != GIC_SPI)
+		return -EINVAL;
+
+	return irq_domain_translate_twothreecell(d, fwspec, out_hwirq, out_type);
+}
+
+static int irq_mtk_vdisp_domain_alloc(struct irq_domain *domain, unsigned int virq,
+				      unsigned int nr_irqs, void *arg)
+{
+	struct irq_mtk_vdisp *vdisp = domain->host_data;
+	struct device *dev = vdisp->dev;
+	struct irq_fwspec *fwspec = arg;
+	struct irq_fwspec parent_fwspec;
+	unsigned long hw_src_id;
+	unsigned int hw_irq;
+	unsigned int type;
+	int slot_idx, ret;
+
+	if (WARN_ON_ONCE(nr_irqs != 1))
+		return -EINVAL;
+
+	ret = irq_mtk_vdisp_domain_translate(domain, fwspec, &hw_src_id, &type);
+	if (ret) {
+		dev_err(dev, "IRQ Translate failed\n");
+		return ret;
+	}
+
+	if (hw_src_id == 0 || hw_src_id > REG_SLOT_MASK) {
+		dev_err(dev, "Invalid source ID %lu.\n", hw_src_id);
+		return -EINVAL;
+	}
+
+	/* Find a free slot in the crossbar */
+	slot_idx = irq_mtk_vdisp_find_free_slot(vdisp);
+	if (slot_idx < 0) {
+		dev_err(dev, "All IRQ slots are full!\n");
+		return slot_idx;
+	}
+
+	/* Calculate the irq number to allocate on the parent */
+	hw_irq = vdisp->hwdata->gic_hwirq_start + slot_idx;
+
+	/* Crossbar successfully set to route the interrupt, wire it up! */
+	parent_fwspec.fwnode = domain->parent->fwnode;
+	parent_fwspec.param_count = 3;
+	parent_fwspec.param[0] = GIC_SPI;
+	parent_fwspec.param[1] = hw_irq;
+	parent_fwspec.param[2] = type;
+
+	ret = irq_domain_alloc_irqs_parent(domain, virq, nr_irqs, &parent_fwspec);
+	if (ret)
+		return ret;
+
+	ret = irq_domain_set_hwirq_and_chip(domain, virq, slot_idx,
+					    &mtk_vdisp_irqchip, vdisp);
+	if (ret) {
+		irq_domain_free_irqs_parent(domain, virq, nr_irqs);
+		return ret;
+	}
+
+	/* Set the crossbar registers to route the HW interrupt to GIC */
+	irq_mtk_vdisp_program_hw_slot(vdisp, slot_idx, (u32)hw_src_id);
+
+	vdisp->slots[slot_idx].hw_src_id = hw_src_id;
+	vdisp->slots[slot_idx].in_use = true;
+
+	return 0;
+}
+
+static void irq_mtk_vdisp_domain_free(struct irq_domain *domain,
+				      unsigned int virq, unsigned int nr_irqs)
+{
+	struct irq_mtk_vdisp *vdisp = domain->host_data;
+	struct irq_data *data = irq_domain_get_irq_data(domain, virq);
+	unsigned int slot_idx = data->hwirq;
+
+	if (WARN_ON_ONCE(nr_irqs != 1))
+		return;
+
+	irq_mtk_vdisp_program_hw_slot(vdisp, slot_idx, 0);
+
+	vdisp->slots[slot_idx].in_use = false;
+	vdisp->slots[slot_idx].hw_src_id = 0;
+
+	irq_domain_free_irqs_common(domain, virq, nr_irqs);
+}
+
+static const struct irq_domain_ops irq_mtk_vdisp_domain_ops = {
+	.alloc     = irq_mtk_vdisp_domain_alloc,
+	.free      = irq_mtk_vdisp_domain_free,
+	.translate = irq_mtk_vdisp_domain_translate,
+};
+
+static int irq_mtk_vdisp_suspend(void *data)
+{
+	struct irq_mtk_vdisp *vdisp = data;
+
+	/* Disable the crossbar to allow power saving */
+	writel(0, vdisp->base + REG_VDISP_AO_INT_EN);
+
+	return 0;
+}
+
+static void irq_mtk_vdisp_resume(void *data)
+{
+	struct irq_mtk_vdisp *vdisp = data;
+
+	/*
+	 * If power to VDISP was cut, its registers will be reset to defaults:
+	 * program the crossbar again based on the interrupts slots state from
+	 * before entering suspend.
+	 *
+	 * Note that it is not always granted that the registers are zeroed at
+	 * resume, as that depends both on SoC revision and firmware of the MCUs
+	 * integrated into the SoC itself so, for safety, here all registers are
+	 * restored to the driver's expected state: it's not a big deal either,
+	 * as those are MMIO writes to few registers, with negligible overhead.
+	 */
+	for (unsigned int i = 0; i < vdisp->hwdata->num_regs; i++) {
+		unsigned int base_reg_slot = i * SLOTS_PER_REG;
+		unsigned int num_reg_slots;
+		u32 val;
+
+		/* The last register may have less than four slots */
+		num_reg_slots = min_t(size_t, SLOTS_PER_REG,
+				      vdisp->num_slots - base_reg_slot);
+		val = 0;
+		for (unsigned int j = 0; j < num_reg_slots; j++) {
+			struct irq_mtk_vdisp_slot *slot = &vdisp->slots[base_reg_slot + j];
+
+			if (slot->in_use)
+				val |= slot->hw_src_id << (j * BITS_PER_SLOT);
+		}
+
+		writel(val, vdisp->base + REG_VDISP_AO_INT_SEL_G0 + (i * 4));
+	}
+
+	/* Enable dispatching interrupts to the CPU */
+	writel(VDISP_AO_CPU_INT_EN, vdisp->base + REG_VDISP_AO_INT_EN);
+}
+
+static const struct syscore_ops irq_mtk_vdisp_syscore_ops = {
+	.suspend = irq_mtk_vdisp_suspend,
+	.resume = irq_mtk_vdisp_resume,
+};
+
+static int irq_mtk_vdisp_domain_init(struct irq_domain *d)
+{
+	struct irq_mtk_vdisp *vdisp = d->host_data;
+
+	/*
+	 * Zero out all of the interrupt selection registers to avoid any
+	 * potentially unhandled irq to fire as the bootloader may configure
+	 * a different set of interrupts for basic functionality.
+	 */
+	for (int i = 0; i < vdisp->hwdata->num_regs; i++)
+		writel(0, vdisp->base + REG_VDISP_AO_INT_SEL_G0 + (i * 4));
+
+	vdisp->syscore.ops = &irq_mtk_vdisp_syscore_ops;
+	vdisp->syscore.data = vdisp;
+	register_syscore(&vdisp->syscore);
+
+	/* Starting the crossbar is safe now */
+	writel(VDISP_AO_CPU_INT_EN, vdisp->base + REG_VDISP_AO_INT_EN);
+
+	return 0;
+}
+
+static void irq_mtk_vdisp_domain_exit(struct irq_domain *d)
+{
+	struct irq_mtk_vdisp *vdisp = d->host_data;
+
+	writel(0, vdisp->base + REG_VDISP_AO_INT_EN);
+	unregister_syscore(&vdisp->syscore);
+}
+
+static int irq_mtk_vdisp_probe(struct platform_device *pdev)
+{
+	struct irq_domain_info domain_info = {
+		.fwnode	= dev_fwnode(&pdev->dev),
+		.ops	= &irq_mtk_vdisp_domain_ops,
+		.init	= irq_mtk_vdisp_domain_init,
+		.exit	= irq_mtk_vdisp_domain_exit,
+	};
+	const struct irq_mtk_vdisp_pdata *hwdata;
+	struct device *dev = &pdev->dev;
+	struct device_node *parent_node;
+	struct irq_mtk_vdisp *vdisp;
+	struct irq_domain *domain;
+	int ret;
+
+	/*
+	 * Find the parent IRQ domain: this is a crossbar and its working
+	 * prerogative is to fire an interrupt on the parent controller.
+	 */
+	parent_node = of_irq_find_parent(dev_of_node(&pdev->dev));
+	if (!parent_node)
+		return dev_err_probe(dev, -ENODEV, "Failed to get IRQ parent node\n");
+
+	domain_info.parent = irq_find_host(parent_node);
+	of_node_put(parent_node);
+	if (!domain_info.parent)
+		return dev_err_probe(dev, -ENODEV, "Cannot find IRQ parent domain\n");
+
+	hwdata = device_get_match_data(dev);
+	vdisp = devm_kzalloc(dev, struct_size(vdisp, slots, hwdata->num_irqs), GFP_KERNEL);
+	if (!vdisp)
+		return -ENOMEM;
+
+	vdisp->num_slots = hwdata->num_irqs;
+	vdisp->hwdata = hwdata;
+	vdisp->dev = dev;
+
+	vdisp->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(vdisp->base))
+		return dev_err_probe(dev, PTR_ERR(vdisp->base),
+				     "Cannot ioremap registers\n");
+
+	/* Make sure the crossbar registers are accessible */
+	ret = devm_pm_runtime_set_active_enabled(dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "Cannot enable Runtime PM\n");
+
+	/*
+	 * The bootloader may have left the crossbar enabled: disable it
+	 * before clearing the configuration to ensure a fresh start
+	 */
+	writel(0, vdisp->base + REG_VDISP_AO_INT_EN);
+
+	domain_info.host_data = vdisp;
+	domain_info.hwirq_max = hwdata->num_irqs;
+	domain = devm_irq_domain_instantiate(dev, &domain_info);
+	if (IS_ERR(domain))
+		return dev_err_probe(dev, PTR_ERR(domain), "Cannot instantiate IRQ domain\n");
+
+	return 0;
+}
+
+/*
+ * The registers are laid out like follows:
+ *
+ *             [24-31]   [16-23]   [8-15]     [0-7]
+ *           ----------.---------.---------.---------.
+ *           | HWIRQ-n | HWIRQ-2 | HWIRQ-1 | HWIRQ-0 |
+ *           ----------'---------'---------'---------'
+ *
+ * Each register in the crossbar carries four interrupts, each of which is
+ * separately routed to GIC as (gic_irq_start_number + vdisp_hwirq_index).
+ *
+ * For example, on MT8196, HWIRQ-0 routes the HW IP interrupt to GIC 450,
+ * HWIRQ-1 to GIC 451, and so on.
+ */
+static const struct irq_mtk_vdisp_pdata irq_mtk_vdisp_mt8196 = {
+	/* Each register has four interrupt slots, last one has only two */
+	.num_regs = 7,
+	.num_irqs = (6 * SLOTS_PER_REG) + 2,
+	.gic_hwirq_start = 450,
+};
+
+static const struct of_device_id irq_mtk_vdisp_of_match[] = {
+	{ .compatible = "mediatek,mt8196-vdisp-irq", .data = &irq_mtk_vdisp_mt8196 },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, irq_mtk_vdisp_of_match);
+
+static struct platform_driver irq_mtk_vdisp_driver = {
+	.probe = irq_mtk_vdisp_probe,
+	.driver = {
+		.name = "irq-mtk-vdisp",
+		.of_match_table = irq_mtk_vdisp_of_match,
+	},
+};
+module_platform_driver(irq_mtk_vdisp_driver);
+
+MODULE_AUTHOR("AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>");
+MODULE_DESCRIPTION("MediaTek VDisp Interrupt Crossbar Driver");
+MODULE_LICENSE("GPL");
-- 
2.56.1


