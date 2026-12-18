Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1687B606A32F
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 03:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IlNBR+Zt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ym49Bjdl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=sFnjvOphHpoeK2u8s3VapMOpA0LR1Lz8H8jbTkUMU8E=; b=IlNBR+ZtkrkitQ
	O4AOHLP2V7DJ1sLVKoeF1LRIdXxzlQXnITA+Tv0xFKtEN9nUunX+jseO+47zfRak0u+lOF8W5zg5Y
	HuLh1Nvq8RZtQn6emtx5S6Ocm7Q8IeHG3OnqvxFrAxD4pjCJOfD43lsA0jSG56qj1krGbVgRnCx9T
	TH44D7jzENvRI5/R4guJY54FX9/lU1h0Sd6SCrb/LXYyjBRj0uOMoimr9y2CyHt+NVgytPoythsIt
	P3R9Er/96PnESzRBp4PPR45QR6AIdVrrDBEJAPdSTf5ufG+5gUmA8vBDnlPs46u6oOb1qZ2BgsPt0
	MxUOT0ubNfd2nfKJ+dvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeOUe-000000016gy-3Mun;
	Fri, 18 Dec 2026 03:18:52 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeOUc-000000016fu-0bUg
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 03:18:52 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38a43c0b706so2231066eec.0
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 19:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797563929; x=1798168729; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sFnjvOphHpoeK2u8s3VapMOpA0LR1Lz8H8jbTkUMU8E=;
        b=Ym49BjdlbUV1Am+l0hWAAVFOIaXfM3oG5GG9i+3V1/iZ2tn4fXaUvMPVtHtbQnaJ30
         vLKhLOcj42mYhUIkfBn7E3Tv2gAaxoQ41JxjQVXyMPY0o9VB56tsqN4cYAeSGkm2Qu3E
         Ma8FU6dtrIKuVFZlEaiFEmBfyO6Eb+cEPGU7nCLK4gx8RoQPkaXQ9ZAl/1DUbXRJQ6Ry
         42HiAvGzLtBKTd25LpjkQ6uSMPxOJ8GoXdudScEOQA8nZmz59TU30fMPh1o4JXQuGph4
         UdQWBmLEJW8GH+4XJpRBUcngl1XlvihilR0nAsUfloh+jMCIAp79oWAdobOq4GpfeOUH
         DIUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563929; x=1798168729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sFnjvOphHpoeK2u8s3VapMOpA0LR1Lz8H8jbTkUMU8E=;
        b=KHwx5UjLt3RYLvCbS5cCxpZOaY3xwm3poupGLk+yWr+3MaLs5heOezfA1LP8LKG/PR
         BxyFiejPEskS0RCz8fw0C8K4Dj4hJ3mmyQYrAI2d9Rxj0ce1hjvCnNUzknC1mfJznKOf
         JK4RA3X59x6Wk4l3RLEDSvWdWr/BrHT4tn8olWNhaAFblpou8JKroFd8t5FtiZi5OPMT
         K/X80Cw3weAFzHBInGnJ34njpFK8Mx/z1K3Xr9qFh1Vhfen+7l7QAcnsmjPUFWjk2o9H
         FbhBjvCvUQbC4/70LazWDvdZfJejWOyWmDmEiOlrnEKmpYoa9J5XrG0uchAQLYlEO42m
         YN5A==
X-Forwarded-Encrypted: i=1; AL+hErGBfk2G9gxjGc5de2caGasEUCXhG9DDQzNU46rLQHJDT+ilcVkzooqvL043FAMBEu/aQe7dr7p7Jbv1G9Z8TQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uF5vGztdToSqNAjbcG3Shjilc72jifsQ/u74mIXPCJ/LtMijh/x
	C18ukvXpD8NrXsNG3Hcq2+kgADfM+m2nK2YwIb2u5w8R3SDxPsZspK0k
X-Gm-Gg: AZFdTZen8MlE//RDuag7w2ARmJLKljKFgc3pPz61zubiFf9UGx1iubZT2zGA3OmFAhS
	cFVFgO76udDtjDwjPWXYW9pSyF7NwlvDR8O77jw2XT2l4M/7w7IoiZjBstH6tFtUaIcu7LBdFj2
	IbDXA/pptSUXl+zrOaxuOLMc3/yXrCrxhWa87KQ1cXwB1eGSHyOhbBwYS0cYF9ftTCHc6DOMH3K
	ymsA/aOUIBI+LgyXv1HsAQxoJG1PLDCAbW2zUYBrNhEwwliqFpAgbx4YmRHXqC5VwdGp7GRD5mX
	u8KnZQXHWhCVQswd/Pf2iTPZ3JL0nwA+0csomE2KLhd6NaF3zn77akZn5h//jXuN50TjITCkoPC
	tiv73KGCA65fWXSVKOaIkMhMxnqPnW4ixdSqY1fc2FhE2f4HrAKcj1ldTYbtz2PT3dRlh8FaE7L
	IgH79U4AVpr3Otl87aC7sHsSeksMrJatKxIQCQigZPcxCBQP30kXqxBzKGhAqx/bdrv3nnL3zDT
	kDypPRNJvo7W9iNGIIXGk9O5+SLNAHcT7UUl2XAm1sD88dlbAonVvIP74jUe7id5A69wOv1Fls9
	QstZnsZWswl/Ucp/aijwj3N3fXdlBXjxjeBOdcNEOcxibT0GL+arjLE=
X-Received: by 2002:a05:7300:cb85:b0:384:3123:a0cb with SMTP id 5a478bee46e88-38a7263ac51mr5260997eec.27.1797563929192;
        Thu, 17 Dec 2026 19:18:49 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm18099640eec.18.2026.12.17.19.18.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:18:48 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Ryder Lee <ryder.lee@mediatek.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Hans Zhang <18255117159@163.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH 2/2] PCI: mediatek-gen3: Clarify DT max-link-speed handling
Date: Thu, 17 Dec 2026 19:18:34 -0800
Message-ID: <20261218031834.2719139-3-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218031834.2719139-1-yyh94306@gmail.com>
References: <20261218031834.2719139-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_191850_931853_31921B38 
X-CRM114-Status: GOOD (  13.32  )
X-Spam-Score: -1.9 (-)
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In mtk_pcie_setup(), the return value of of_pci_get_max_link_speed()
was stored in `err` and passed directly to pcie_get_link_speed(), which
relied implicitly on negative error codes wrapping to large unsigned
values >= ARRAY_SIZE(pcie_link_speed).

Use a descriptive `dt_speed` variable, check `dt_speed > 0` explicitly
before calling pcie_get_link_speed(), tighten `max_speed >= 0` to
`max_speed > 0`, add the missing trailing newline to the dev_info()
message (reworded so equal DT and controller speeds do not log
"overriding"), and document that pcie->max_link_speed holds the DT
speed limit (or 0 for hardware defaults).

Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/pci/controller/pcie-mediatek-gen3.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/controller/pcie-mediatek-gen3.c
index 82199be284..2ac2a45a23 100644
--- a/drivers/pci/controller/pcie-mediatek-gen3.c
+++ b/drivers/pci/controller/pcie-mediatek-gen3.c
@@ -197,7 +197,7 @@ struct mtk_msi_set {
  * @phy: PHY controller block
  * @clks: PCIe clocks
  * @num_clks: PCIe clocks count for this port
- * @max_link_speed: Maximum link speed (PCIe Gen) for this port
+ * @max_link_speed: DT link speed limit (PCIe Gen), or 0 for hardware defaults
  * @num_lanes: Number of PCIe lanes for this port
  * @irq: PCIe controller interrupt number
  * @saved_irq_state: IRQ enable state saved at suspend time
@@ -1185,7 +1185,7 @@ static void mtk_pcie_power_down(struct mtk_gen3_pcie *pcie)
 
 static int mtk_pcie_setup(struct mtk_gen3_pcie *pcie)
 {
-	int err, max_speed;
+	int dt_speed, max_speed, err;
 
 	err = mtk_pcie_parse_port(pcie);
 	if (err)
@@ -1203,16 +1203,17 @@ static int mtk_pcie_setup(struct mtk_gen3_pcie *pcie)
 	if (err)
 		return err;
 
-	err = of_pci_get_max_link_speed(pcie->dev->of_node);
-	if (pcie_get_link_speed(err) != PCI_SPEED_UNKNOWN) {
+	dt_speed = of_pci_get_max_link_speed(pcie->dev->of_node);
+	if (dt_speed > 0 &&
+	    pcie_get_link_speed(dt_speed) != PCI_SPEED_UNKNOWN) {
 		/* Get the maximum speed supported by the controller */
 		max_speed = mtk_pcie_get_controller_max_link_speed(pcie);
 
 		/* Set max_link_speed only if the controller supports it */
-		if (max_speed >= 0 && err <= max_speed) {
-			pcie->max_link_speed = err;
+		if (max_speed > 0 && dt_speed <= max_speed) {
+			pcie->max_link_speed = dt_speed;
 			dev_info(pcie->dev,
-				 "maximum controller link speed Gen%d, overriding to Gen%u",
+				 "controller supports Gen%d, setting link speed limit to Gen%u\n",
 				 max_speed, pcie->max_link_speed);
 		}
 	}
-- 
2.43.0


