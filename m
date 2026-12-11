Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF6A60A2615
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 16:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YVHSWHEU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMk92yAg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WR4UM7fV3X3CCUylkhf/Wty9Rwv+zJXcts1C2cg0fCY=; b=YVHSWHEU5jz75K
	AeXVqRM6GL65DeZs6VnzcGTLdf4Vqle7ScEXaU9Zv/UhU4jBa2L0atFrPctnH4wz0U+BUFgtYUeYr
	Zfphk3D6+SkhnccwtyBX5EduKMkFJ37PQI4YV+jCEhi6HI3BszhseUpQZ6RfwAC9uEwBZmO8Qw3zt
	cOHlnYfbJQ3Vk6/ROS4fA11giLQ6APpGVv35lwoxhkSOQmMYnl5Sg7Q8P3ajkmrIamteMaWPOl1dt
	eHGuVLsvzsMleeK1yTXN71C6wcoDRzTjq9kJd5OSW/g5FI4HnzIDWTnMr67rEj/jHrdJCFJCuMHB2
	d7kZGixH/dZzBvrtFfVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Up-00000001KO7-47Wm;
	Fri, 11 Dec 2026 16:29:23 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Uo-00000001KLi-0dSF;
	Fri, 11 Dec 2026 16:29:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9861E6372F;
	Fri, 11 Dec 2026 16:29:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E98021F01563;
	Fri, 11 Dec 2026 16:29:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006561;
	bh=WR4UM7fV3X3CCUylkhf/Wty9Rwv+zJXcts1C2cg0fCY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QMk92yAgN9T1mqWtehouTSvNbeIfy4fGs4BFpNeu6n5cFYMzk+YCNdht2h/VN/LOP
	 CBCnoUS6pAJfVVVUo5wdVjivCtMQHVFSsuaA9UMeUJEXzCmatLXtl8q0+dAGCDX4X9
	 8jpn3Z+WBubdO3bN3qEda1xZwgSX0mGUnWfxmr++JkvhZPKEBqxsKA0ScI+9EaZ7D8
	 8l87+eF16c/4kLnM3DI8ImGnl1wIyF4y+C7NL58bQFTu7/6Oqj6pj4VbZMewT8lVwF
	 DVqcCVpfm18ANsdSYLW4JCsg0xDt4HHdCxDSl9JlLJyFRjcZxmPDR4xVkq0eBTPXKW
	 IqH0n6qRkLCcw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Ryder Lee <ryder.lee@mediatek.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Honghui Zhang <honghui.zhang@mediatek.com>,
	linux-pci@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: stable@vger.kernel.org
Subject: [PATCH 11/12] PCI: mediatek: Tear down port IRQs and domains on probe failure
Date: Fri, 11 Dec 2026 16:26:20 +0000
Message-ID: <20261211162734.32596-12-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211162734.32596-1-lee@kernel.org>
References: <20261211162734.32596-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

mtk_pcie_setup_irq() creates the INTx and MSI IRQ domains before
calling platform_get_irq(), leaking those domains if IRQ lookup fails,
and mtk_pcie_probe() omits mtk_pcie_irq_teardown() on the
put_resources error path, leaving chained handlers and IRQ domains
pointing to devm-freed port structures.

Fetch port->irq before creating the IRQ domains, guard port->irq > 0
with synchronize_rcu() between clearing the chained handler and handler
data in mtk_pcie_irq_teardown_port(), and invoke
mtk_pcie_irq_teardown() on the probe error path.

Fixes: b099631df160 ("PCI: mediatek: Add controller support for MT2712 and MT7622")
Closes: https://sashiko.dev/#/bug/linux-883b688b-ee6e-4096-8297-7bb6fe1df17b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/pci/controller/pcie-mediatek.c | 41 +++++++++++++++++---------
 1 file changed, 27 insertions(+), 14 deletions(-)

diff --git a/drivers/pci/controller/pcie-mediatek.c b/drivers/pci/controller/pcie-mediatek.c
index 788396fe9c43..c205737fe419 100644
--- a/drivers/pci/controller/pcie-mediatek.c
+++ b/drivers/pci/controller/pcie-mediatek.c
@@ -542,7 +542,11 @@ static void mtk_pcie_enable_msi(struct mtk_pcie_port *port)
 
 static void mtk_pcie_irq_teardown_port(struct mtk_pcie_port *port)
 {
-	irq_set_chained_handler_and_data(port->irq, NULL, NULL);
+	if (port->irq > 0) {
+		irq_set_chained_handler(port->irq, NULL);
+		synchronize_rcu();
+		irq_set_handler_data(port->irq, NULL);
+	}
 
 	if (port->irq_domain)
 		irq_domain_remove(port->irq_domain);
@@ -552,7 +556,8 @@ static void mtk_pcie_irq_teardown_port(struct mtk_pcie_port *port)
 			irq_domain_remove(port->inner_domain);
 	}
 
-	irq_dispose_mapping(port->irq);
+	if (port->irq > 0)
+		irq_dispose_mapping(port->irq);
 }
 
 static void mtk_pcie_irq_teardown(struct mtk_pcie *pcie)
@@ -658,12 +663,6 @@ static int mtk_pcie_setup_irq(struct mtk_pcie_port *port,
 	struct platform_device *pdev = to_platform_device(dev);
 	int err;
 
-	err = mtk_pcie_init_irq_domain(port, node);
-	if (err) {
-		dev_err(dev, "failed to init PCIe IRQ domain\n");
-		return err;
-	}
-
 	if (of_property_present(dev->of_node, "interrupt-names"))
 		port->irq = platform_get_irq_byname(pdev, "pcie_irq");
 	else
@@ -672,6 +671,12 @@ static int mtk_pcie_setup_irq(struct mtk_pcie_port *port,
 	if (port->irq < 0)
 		return port->irq;
 
+	err = mtk_pcie_init_irq_domain(port, node);
+	if (err) {
+		dev_err(dev, "failed to init PCIe IRQ domain\n");
+		return err;
+	}
+
 	irq_set_chained_handler_and_data(port->irq,
 					 mtk_pcie_intr_handler, port);
 
@@ -1262,24 +1267,26 @@ static int mtk_pcie_setup(struct mtk_pcie *pcie)
 	if (slot < 0) {
 		for_each_available_child_of_node_scoped(node, child) {
 			err = of_pci_get_devfn(child);
-			if (err < 0)
-				return dev_err_probe(dev, err, "failed to get devfn\n");
+			if (err < 0) {
+				err = dev_err_probe(dev, err, "failed to get devfn\n");
+				goto err_irq_teardown;
+			}
 
 			slot = PCI_SLOT(err);
 
 			err = mtk_pcie_parse_port(pcie, child, slot);
 			if (err)
-				return err;
+				goto err_irq_teardown;
 		}
 	} else {
 		err = mtk_pcie_parse_port(pcie, node, slot);
 		if (err)
-			return err;
+			goto err_irq_teardown;
 	}
 
 	err = mtk_pcie_subsys_powerup(pcie);
 	if (err)
-		return err;
+		goto err_irq_teardown;
 
 	/* enable each port, and then check link status */
 	list_for_each_entry_safe(port, tmp, &pcie->ports, list) {
@@ -1295,6 +1302,10 @@ static int mtk_pcie_setup(struct mtk_pcie *pcie)
 		mtk_pcie_subsys_powerdown(pcie);
 
 	return 0;
+
+err_irq_teardown:
+	mtk_pcie_irq_teardown(pcie);
+	return err;
 }
 
 static int mtk_pcie_probe(struct platform_device *pdev)
@@ -1337,8 +1348,10 @@ static int mtk_pcie_probe(struct platform_device *pdev)
 	return 0;
 
 put_resources:
-	if (!list_empty(&pcie->ports))
+	if (!list_empty(&pcie->ports)) {
+		mtk_pcie_irq_teardown(pcie);
 		mtk_pcie_put_resources(pcie);
+	}
 
 	return err;
 }
-- 
2.56.1.987.g2ec0ab4260-goog


